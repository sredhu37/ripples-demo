# Artifact Registry and GitHub identity

> **Warning:** This practice configuration names Sunny's Google Cloud project and GCS state bucket. Do not use his project or the same state for your own work. Before initializing, replace the project, provider settings, bucket and state prefix with your own. Never use an existing state without first reviewing a plan and understanding its resources.

Enable the Artifact Registry API in `../10_setup` first. The provider has a hard-coded project as well as a project variable, so update both to match. The WIF condition and registry writer binding are specific to Sunny's GitHub owner and repository IDs. Review and change them for your own repository before use. The `creation_suffix` changes when identity pools are deleted and recreated, not merely for appearance. Changing it changes the pool identity.

Review the plan before applying or destroying resources. Registry images can incur storage charges and are deleted if their repository is destroyed. This checkpoint has not been cloud-tested.
