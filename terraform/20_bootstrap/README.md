# Artifact Registry

Enable the Artifact Registry API in `../10_setup` before applying this configuration. Use the same project ID and region for both configurations.

This directory has its own Terraform state. Initialize it with your own bucket and a different prefix from the setup state:

```sh
terraform init -backend-config="bucket=YOUR_STATE_BUCKET" -backend-config="prefix=20-bootstrap"
```

Set the `project` variable to your own project ID. Review the plan before applying or destroying resources. Registry images can incur storage charges and are deleted if their repository is destroyed.
