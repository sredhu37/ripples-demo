# Artifact Registry, GitHub identity and GKE

> **Warning:** This practice configuration names Sunny's Google Cloud project and GCS state bucket. Do not use his project or the same state for your own work. Before initializing, replace the project, provider settings, bucket and state prefix with your own. Never use an existing state without first reviewing a plan and understanding its resources.

Enable the APIs in `../10_setup` first. The provider has a hard-coded project as well as a project variable, so update both to match. The WIF condition and registry writer binding are specific to Sunny's GitHub owner and repository IDs. Review and change them for your own repository before use. The `creation_suffix` changes when identity pools are deleted and recreated, not merely for appearance. Changing it changes the pool identity.

The GKE module uses the default network and subnet in `europe-west1`. Confirm the network, subnet and zones exist in your project before planning. The node pool spans two zones and can scale. GKE and its nodes may incur charges.

Review the plan before applying or destroying resources. This state includes the registry, identity and cluster: an unqualified destroy can remove all of them. Registry images can incur storage charges and are deleted if their repository is destroyed. This checkpoint has not been cloud-tested.
