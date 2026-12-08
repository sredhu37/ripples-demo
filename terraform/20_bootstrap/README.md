# Artifact Registry and GitHub identity

This lesson checkpoint has passed Terraform validation but has not been applied or tested end to end. Review the identity settings before use.

Enable the Artifact Registry API in `../10_setup` before applying this configuration. Use the same project ID and region for both configurations.

This directory has its own Terraform state. Initialize it with your own bucket and a different prefix from the setup state:

```sh
terraform init -backend-config="bucket=YOUR_STATE_BUCKET" -backend-config="prefix=20-bootstrap"
```

Set `project`, `github_owner`, `github_owner_id`, `github_repository` and `github_repository_id` to your own project and GitHub repository values. The IDs are numeric GitHub IDs supplied as strings. The provider accepts any branch from that repository; the registry writer permission applies to identities from that repository. Verify these conditions and the GitHub workflow before applying.

The GKE module uses the default network and subnet in `europe-west1`. Confirm that network, subnet and example zones exist in your project and region before planning. The node pool spans two zones and can scale; check the plan and pricing before applying. GKE and its nodes may incur charges.

Review the plan before applying or destroying resources. This Terraform state includes the registry, identity and cluster: an unqualified `terraform destroy` can remove all of them. Registry images can incur storage charges and are deleted if their repository is destroyed.
