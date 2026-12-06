# static-website-terraform

This is a personal project I built to learn how to deploy a static website on AWS using S3, CloudFront and Terraform with Next.js.

## Overview
This project deploys a static Next.js website to AWS using S3 for storage and CloudFront for content delivery. By default Next.js is a dynamic framework that requires a server to run, which means it can't be hosted directly on S3. The `next.config.js` file configures Next.js to export the site as plain static files at build time, making it compatible with S3 hosting.

## Architecture
- **Next.js** — frontend framework exported as static files
- **S3** — stores the static website files
- **CloudFront** — delivers content globally with caching to reduce latency and S3 traffic
- **Terraform** — manages all AWS infrastructure as code

## Project Structure
```
static-website-terraform/
├── nextjs-blog/        # Next.js source code
│   ├── pages/          # Website pages
│   ├── public/         # Static assets
│   ├── styles/         # CSS styling
│   ├── out/            # Generated static files (uploaded to S3)
│   └── next.config.js  # Configures static export
└── terraform-nextjs/   # Terraform configuration
    ├── main.tf         # AWS resources (S3, CloudFront)
    ├── state.tf        # Remote state configuration
    └── outputs.tf      # Output values
```

## Prerequisites
- AWS CLI configured
- Terraform installed
- Node.js installed

## Getting Started
1. Clone the repository:
   ```
   git clone https://github.com/Danielle-G-code/static-website-terraform.git
   ```
2. Navigate to the project:
   ```
   cd static-website-terraform
   ```

## Setting Up Next.js
1. Navigate to the Next.js app:
   ```
   cd nextjs-blog
   ```
2. Install dependencies:
   ```
   npm install
   ```
3. Run locally and view at `http://localhost:3000`:
   ```
   npm run dev
   ```
4. Build static files:
   ```
   npm run build
   ```

## Deployment
1. Create an S3 bucket for Terraform state in AWS console
2. Run `npm run build` from `nextjs-blog/` to generate static files
3. Navigate to `terraform-nextjs/` and run `terraform init`, `terraform plan`, `terraform apply`
4. Upload static files from `nextjs-blog/`: `aws s3 sync ./out s3://<your-bucket-name>`
5. Get CloudFront URL from `terraform-nextjs/`: `terraform output cloudfront_url`
