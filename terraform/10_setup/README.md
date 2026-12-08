# Project APIs

This configuration enables APIs in an existing Google Cloud project. Create your own project and a private GCS bucket for Terraform state first. Do not use another student's project or bucket.

From this directory, initialize the backend using your bucket name:

```sh
terraform init -backend-config="bucket=YOUR_STATE_BUCKET" -backend-config="prefix=10-setup"
```

Set the `project` variable to your own project ID, review `terraform plan`, and apply only after checking the project and planned changes. The state bucket and project are managed separately from this configuration.

Enabling services can affect a project beyond this exercise. Review the destroy plan before removing anything.
