Update your local AWS CLI & HCP Terraform credentials:

Run aws configure in PowerShell with the new sandbox keys.

Update AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY in your HCP Terraform workspace's Variables tab.
Clear the expired state from HCP Terraform (run in PowerShell inside C:\Users\HP\Desktop\opft\opft):
powershell

terraform state list | ForEach-Object { terraform state rm -ignore-remote-version $_ }

Use code with caution.
Trigger a new run in HCP Terraform:

Click Actions -> Start new run to deploy everything fresh into the new sandbox.

(Note: Because you switched your S3 bucket to bucket_prefix = "opf-bucket-" and removed hardcoded ARNs/IDs, you will not hit BucketAlreadyExists or VPC mismatch errors on new runs.)
