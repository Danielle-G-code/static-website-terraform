# state.tf       ← state management (remote state, locking) where first S3 bucket will save the state to 
# https://developer.hashicorp.com/terraform/language/backend/s3

# S3 bucket with use_lockfile = true for state locking - dynamodb_table no longer best 

terraform {
    backend "s3"{                                               # store in s3 bucket 
        bucket = "nextjs-terraform-state-dg"                    # s3 bucket name - create in AWS console before running code for the first time as state.tf will not create it unlike in main.tf
        key = "global/s3/terraform.tfstate"                     # create s3 via AWS console and then this is the path to state file in the bucket
        region = "eu-north-1"                                   # dynamodb_table = "s3-tf-table" was the lock table name, however depreacted since v.10, now use_lockfile for native handling 
        use_lockfile = true                                     # prevents two people making changes at same time, simplified version of DB table
        encrypt = true                                          # encrypt at rest
    }
}