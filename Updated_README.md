# Updated README — Change Log

Running log of changes made to this cloned repo to re-point it from the original
author (`ibraheemcisse`) to this account (`aviseksaha`) and account ID `023703348935`,
plus any future changes. Append new rows to the table below as changes are made —
do not rewrite history, just add new entries at the bottom (newest last).
For each new fix, record the diagnosis, ordered code/configuration changes, and
how the result was verified. Older rows use `—` until their steps can be
reconstructed from reliable notes or session history.

<<<<<<< HEAD
| Date       | File                                                  | Change                          | Old Value                                                       | New Value                                                        | Fix steps |
|------------|-------------------------------------------------------|----------------------------------|------------------------------------------------------------------|--------------------------------------------------------------------|-----------|
| 2026-12-13 | `.github/workflows/tf-apply.yml`                       | AWS account ID in ROLE_ARN       | `406260455716`                                                    | `023703348935`                                                     | — |
| 2026-12-13 | `.github/workflows/tf-plan.yml`                        | AWS account ID in ROLE_ARN       | `406260455716`                                                    | `023703348935`                                                     | — |
| 2026-12-13 | `envs/dev/backend.tf`                                  | AWS account ID in S3 bucket name | `aws-terraform-platform-tfstate-406260455716`                     | `aws-terraform-platform-tfstate-023703348935`                      | — |
| 2026-12-13 | `envs/staging/backend.tf`                              | AWS account ID in S3 bucket name | `aws-terraform-platform-tfstate-406260455716`                     | `aws-terraform-platform-tfstate-023703348935`                      | — |
| 2026-12-13 | `envs/prod/backend.tf`                                 | AWS account ID in S3 bucket name | `aws-terraform-platform-tfstate-406260455716`                     | `aws-terraform-platform-tfstate-023703348935`                      | — |
| 2026-12-13 | `k8s/apps/deployment.yaml`                             | AWS account ID in ECR image URI  | `406260455716.dkr.ecr.us-east-1.amazonaws.com/healthcare-api:v1.1.0` | `023703348935.dkr.ecr.us-east-1.amazonaws.com/healthcare-api:v1.1.0` | — |
| 2026-12-13 | `bootstrap/variables.tf`                               | GitHub repo (OIDC trust scope)   | `ibraheemcisse/aws-terraform-platform`                            | `aviseksaha/avisek-aws-terraform-platform`                          | 1) Confirm the repository owner/name. 2) Update `github_repo`. 3) Align the OIDC subject allowlist and repository references with the new name. |
| 2026-12-13 | `README.md` (ArgoCD "Repo:" line)                       | GitHub repo URL                  | `github.com/ibraheemcisse/aws-terraform-platform`                 | `github.com/aviseksaha/avisek-aws-terraform-platform`               | — |
| 2026-12-13 | `README.md` (OIDC "Trust:" line)                        | GitHub repo (OIDC subject)       | `repo:ibraheemcisse/aws-terraform-platform:*`                     | `repo:aviseksaha/avisek-aws-terraform-platform:*`                   | — |
| 2026-12-13 | `postmortems/PM-013-github-actions-path-filter.md`     | `gh` CLI example repo flag       | `--repo ibraheemcisse/aws-terraform-platform`                     | `--repo aviseksaha/avisek-aws-terraform-platform`                   | — |
| 2026-12-13 | `README.md` (Postmortems table, PM-010 row)             | Node count corrected to match code | `Scaled to 3 nodes`                                              | `Scaled to 4 nodes`                                                 | — |
| 2026-12-13 | `modules/eks/variables.tf`                             | Added variable                   | *(none)*                                                          | `github_actions_role_arn` variable added                            | — |
| 2026-12-13 | `modules/eks/main.tf`                                  | PM-009 fix: explicit EKS access entry | Comment-only block (relied on `bootstrap_cluster_creator_admin_permissions`) | `aws_eks_access_entry` + `aws_eks_access_policy_association` resources added | 1) Add an EKS access entry for the GitHub Actions role. 2) Associate the required cluster access policy. 3) Verify the role is listed in `aws eks list-access-entries`. |
| 2026-12-13 | `envs/dev/main.tf`                                     | Wired GitHub Actions role into `eks` module | *(not passed)*                                                    | `github_actions_role_arn = "arn:aws:iam::023703348935:role/github-actions-terraform-role"` | 1) Set the role ARN in the dev root module. 2) Pass it into the EKS module. 3) Review the plan before applying. |
| 2026-12-13 | `modules/eks/main.tf`                                  | Avoid access-entry conflict with new explicit entry | `bootstrap_cluster_creator_admin_permissions = true`              | `bootstrap_cluster_creator_admin_permissions = false`               | 1) Manage the GitHub role through the explicit access-entry resources. 2) Disable the overlapping bootstrap creator entry. 3) Review the plan for unintended EKS changes. |
| 2026-12-13 | `envs/dev/backend.tf`                                  | Fixed region mismatch vs. bootstrap/staging/prod | `region = "us-east-1"`                                            | `region = "us-east-1"`                                             | 1) Confirm the state bucket and EKS deployment region. 2) Set the dev backend region to `us-east-1`. 3) Run `terraform init -reconfigure` and review `terraform plan`. |
| 2026-12-13 | `envs/dev/providers.tf`                                | Fixed helm provider exec region (cluster is us-east-1) | `--region us-east-1` (helm block)                                 | `--region us-east-1`                                               | 1) Confirm the cluster region. 2) Set the Helm provider's AWS exec argument to `us-east-1`. 3) Run `terraform validate` and review the plan. |
| 2026-12-13 | `modules/alb-controller/main.tf`                       | Fixed Helm chart `region` value (controller was looking in wrong region) | `value = "us-east-1"`                                             | `value = "us-east-1"`                                              | 1) Confirm the ALB controller's cluster region. 2) Set its chart region value to `us-east-1`. 3) Apply through the normal reviewed Terraform workflow. |
| 2026-12-13 | `.github/workflows/tf-apply.yml`                       | Fixed AWS_REGION to match actual deployment region | `AWS_REGION: "us-east-1"`                                         | `AWS_REGION: "us-east-1"`                                          | 1) Set the workflow's `AWS_REGION` to `us-east-1`. 2) Trigger the apply workflow. 3) Confirm the job targets the intended AWS region. |
| 2026-12-13 | `.github/workflows/tf-plan.yml`                        | Fixed AWS_REGION to match actual deployment region | `AWS_REGION: "us-east-1"`                                         | `AWS_REGION: "us-east-1"`                                          | 1) Set the workflow's `AWS_REGION` to `us-east-1`. 2) Run the plan workflow. 3) Confirm it initializes against the intended region/backend. |
| 2026-12-13 | `bootstrap/`                                            | Split Terraform settings and state resources into production-oriented files | Mixed backend/provider/state resources | `versions.tf`, `providers.tf`, `s3-state.tf`, `iam-github-actions.tf` | 1) Separate version/provider/backend configuration from resource files. 2) Keep state-bucket and GitHub IAM resources in focused files. 3) Validate initialization and review state migration before applying. |
| 2026-12-13 | `bootstrap/s3-state.tf`                                 | Harden shared state bucket | Basic encryption/versioning/public-access controls | Added deletion protection, enforced ownership, TLS-only policy, and bucket-key encryption | 1) Enable versioning, encryption, and public-access blocking. 2) Enforce bucket-owner ownership and TLS-only access. 3) Add deletion protection and review the plan, including state-locking changes. |
| 2026-12-13 | `bootstrap/iam-github-actions.tf`                       | Scope GitHub OIDC subjects to supported workflows | Any ref in the repository | PR, main-branch dispatch, and protected `dev` environment | 1) Replace the wildcard subject with exact PR, `main`, and `dev` environment subjects. 2) Require audience `sts.amazonaws.com`. 3) Run plan/apply and verify the intended workflow subject can assume the role. |
| 2026-12-13 | `.github/workflows/tf-plan.yml`                         | Prevent fork PRs from obtaining AWS OIDC credentials | Plan job ran for all PRs | Fork PR plan job is skipped | 1) Detect whether a pull request originates from a fork. 2) Skip the AWS-authenticated plan job for fork PRs. 3) Verify same-repository PRs still run the plan workflow. |
| 2026-12-13 | `Updated_README.md`                                      | Document full lifecycle operations | Partial bootstrap and teardown commands | Added first-state creation/migration, deploy, operate, environment destroy, and full decommission steps | — |
| 2026-12-13 | `Updated_README.md`                                      | Record bootstrap backend initialization failure and recovery | `terraform init -reconfigure` failed because the S3 bucket was absent; `plan` still detected the S3 backend | Documented temporary backend-file removal, local initialization, bucket creation, and state migration | 1) Move `backend.tf` aside and initialize locally. 2) Verify the AWS identity, review/apply the plan to create the bucket. 3) Restore `backend.tf` and run `terraform init -migrate-state`. 4) Confirm state/resources and review the next plan. |
| 2026-12-13 | `modules/eks/` and `modules/observability/main.tf`       | Correct EKS apply failures | Unsupported pinned Pod Identity Agent version, EBS CSI IRSA/Pod Identity mismatch, and suppressed manifest errors | Resolve compatible add-on version, use Pod Identity consistently, and fail/retry the manifest provisioner reliably | 1) Select a Pod Identity Agent version compatible with the EKS version. 2) Use Pod Identity consistently for EBS CSI; order the association/add-on after the agent and IAM policy. 3) Propagate manifest errors. 4) Review the plan for cluster replacement, apply with the authorized GitHub role, then verify add-on health and agent DaemonSet readiness. |
| 2026-12-14 | `Updated_README.md`                                      | Record EKS console Pods/Nodes unavailable incident | Console showed `Data unavailable` while cluster was Active | Documented missing IAM access entry, then the additional `AmazonEKSAdminViewPolicy` needed for Nodes | 1) Check the signed-in AWS principal and EKS access entries. 2) Add the IAM user as an EKS access entry and associate `AmazonEKSViewPolicy` for Pod visibility. 3) Test `kubectl auth can-i list nodes`; if denied, associate `AmazonEKSAdminViewPolicy`. 4) Verify `kubectl get nodes`, refresh the console, and manage the entry/policies in Terraform. |
| 2026-12-13 | `Updated_README.md`                                      | Record EKS deployment failure diagnosis | Local Helm/Kubernetes credentials rejected; EBS CSI stuck creating | Document local-vs-GitHub EKS access, add-on health checks, and safe retry procedure | 1) Check the active AWS identity and EKS access entries. 2) Use the authorized GitHub Actions role or grant the local principal EKS access before Helm/kubectl operations. 3) Check EBS CSI and Pod Identity Agent add-on status/health. 4) Review the Terraform plan and retry only after the add-on issue is resolved. |
| 2026-12-19 | `bootstrap/iam-github-actions.tf`, `bootstrap/variables.tf`, `Updated_README.md` | Fix GitHub Actions OIDC verification | OIDC trust verification failed for the workflow subject | Added immutable GitHub owner/repository IDs to the OIDC subject and passed GitHub Actions workflow verification | 1. Confirm STS fails at the GitHub Actions credential step, before Terraform starts. 2. Retrieve GitHub owner/repository IDs. 3. Add them as Terraform variables and build the OIDC subject as `repo:<owner>@<owner_id>/<repo>@<repository_id>`. 4. Allow only the intended PR, `main`, and `dev` environment subjects; keep audience `sts.amazonaws.com`. 5. Deploy the trust-policy update and rerun the workflow; verify OIDC succeeds. |
| 2026-12-19 | `modules/eks/main.tf`, `modules/eks/variables.tf`, `envs/dev/main.tf` | Manage the dev IAM user's EKS viewer access in Terraform | Viewer access entry and policy association were managed outside Terraform | Added `viewer_principal_arn`, an EKS access entry, and `AmazonEKSAdminViewPolicy`; retained GitHub Actions access. Code is configured but not yet imported/applied. | 1) Pass the IAM user's ARN into the EKS module. 2) Configure the viewer access entry and admin-view policy association. 3) If these already exist in AWS, import them into the shared Terraform state using the exact principal and policy ARNs; otherwise let the reviewed plan create them. 4) Push the code, review the GitHub Actions plan, then approve the `dev` apply. |
| 2026-12-19 | `modules/observability/main.tf`, `Updated_README.md` | Diagnose Container Insights local-exec failure | Bash rejected `set -euo pipefail` while applying the quick-start manifest | The Terraform file uses CRLF line endings; the heredoc likely passes `pipefail\r` to Bash. LF conversion is recommended but not yet applied or verified. | 1) Confirm the provisioner runs `/bin/bash` and inspect the failing `set` command. 2) Check the Terraform file's line endings (`file modules/observability/main.tf`). 3) Convert the file to LF so the heredoc contains no carriage returns. 4) Rerun the workflow and verify `kubectl apply` completes. |
| 2026-12-19 | `modules/observability/main.tf`, `Updated_README.md` | Fix Container Insights ConfigMap type rejection | AWS quick-start manifest rendered numeric/boolean-style values such as `2020`, `On`, and `Off` in `fluent-bit-cluster-info` as YAML values, so `kubectl apply` failed with `json: cannot unmarshal number into Go struct field ConfigMap.data of type string` | Quote all placeholder-backed values in the manifest `sed` pipeline so Kubernetes receives strings. | 1) Identify the failure in GitHub Actions run `50513261812`, job `155862046791`. 2) Inspect the `fluent-bit-cluster-info` ConfigMap generated by the AWS quick-start manifest. 3) Quote `cluster_name`, `region_name`, `http_server_toggle`, `http_server_port`, `read_from_head`, and `read_from_tail` substitutions. 4) Parse the transformed upstream manifest and verify every ConfigMap `data` value is a string. |
=======
| Date       | File                                                  | Change                          | Old Value                                                       | New Value                                                        |
|------------|-------------------------------------------------------|----------------------------------|------------------------------------------------------------------|--------------------------------------------------------------------|
| 2026-12-13 | `.github/workflows/tf-apply.yml`                       | AWS account ID in ROLE_ARN       | `406260455716`                                                    | `023703348935`                                                     |
| 2026-12-13 | `.github/workflows/tf-plan.yml`                        | AWS account ID in ROLE_ARN       | `406260455716`                                                    | `023703348935`                                                     |
| 2026-12-13 | `envs/dev/backend.tf`                                  | AWS account ID in S3 bucket name | `aws-terraform-platform-tfstate-406260455716`                     | `aws-terraform-platform-tfstate-023703348935`                      |
| 2026-12-13 | `envs/staging/backend.tf`                              | AWS account ID in S3 bucket name | `aws-terraform-platform-tfstate-406260455716`                     | `aws-terraform-platform-tfstate-023703348935`                      |
| 2026-12-13 | `envs/prod/backend.tf`                                 | AWS account ID in S3 bucket name | `aws-terraform-platform-tfstate-406260455716`                     | `aws-terraform-platform-tfstate-023703348935`                      |
| 2026-12-13 | `k8s/apps/deployment.yaml`                             | AWS account ID in ECR image URI  | `406260455716.dkr.ecr.us-east-1.amazonaws.com/healthcare-api:v1.1.0` | `023703348935.dkr.ecr.us-east-1.amazonaws.com/healthcare-api:v1.1.0` |
| 2026-12-13 | `bootstrap/variables.tf`                               | GitHub repo (OIDC trust scope)   | `ibraheemcisse/aws-terraform-platform`                            | `aviseksaha/avisek-aws-terraform-platform`                          |
| 2026-12-13 | `README.md` (ArgoCD "Repo:" line)                       | GitHub repo URL                  | `github.com/ibraheemcisse/aws-terraform-platform`                 | `github.com/aviseksaha/avisek-aws-terraform-platform`               |
| 2026-12-13 | `README.md` (OIDC "Trust:" line)                        | GitHub repo (OIDC subject)       | `repo:ibraheemcisse/aws-terraform-platform:*`                     | `repo:aviseksaha/avisek-aws-terraform-platform:*`                   |
| 2026-12-13 | `postmortems/PM-013-github-actions-path-filter.md`     | `gh` CLI example repo flag       | `--repo ibraheemcisse/aws-terraform-platform`                     | `--repo aviseksaha/avisek-aws-terraform-platform`                   |
| 2026-12-13 | `README.md` (Postmortems table, PM-010 row)             | Node count corrected to match code | `Scaled to 3 nodes`                                              | `Scaled to 4 nodes`                                                 |
| 2026-12-13 | `modules/eks/variables.tf`                             | Added variable                   | *(none)*                                                          | `github_actions_role_arn` variable added                            |
| 2026-12-13 | `modules/eks/main.tf`                                  | PM-009 fix: explicit EKS access entry | Comment-only block (relied on `bootstrap_cluster_creator_admin_permissions`) | `aws_eks_access_entry` + `aws_eks_access_policy_association` resources added |
| 2026-12-13 | `envs/dev/main.tf`                                     | Wired GitHub Actions role into `eks` module | *(not passed)*                                                    | `github_actions_role_arn = "arn:aws:iam::023703348935:role/github-actions-terraform-role"` |
| 2026-12-13 | `modules/eks/main.tf`                                  | Avoid access-entry conflict with new explicit entry | `bootstrap_cluster_creator_admin_permissions = true`              | `bootstrap_cluster_creator_admin_permissions = false`               |
| 2026-12-13 | `envs/dev/backend.tf`                                  | Fixed region mismatch vs. bootstrap/staging/prod | `region = "us-east-1"`                                            | `region = "us-east-1"`                                             |
| 2026-12-13 | `envs/dev/providers.tf`                                | Fixed helm provider exec region (cluster is us-east-1) | `--region us-east-1` (helm block)                                 | `--region us-east-1`                                               |
| 2026-12-13 | `modules/alb-controller/main.tf`                       | Fixed Helm chart `region` value (controller was looking in wrong region) | `value = "us-east-1"`                                             | `value = "us-east-1"`                                              |
| 2026-12-13 | `.github/workflows/tf-apply.yml`                       | Fixed AWS_REGION to match actual deployment region | `AWS_REGION: "us-east-1"`                                         | `AWS_REGION: "us-east-1"`                                          |
| 2026-12-13 | `.github/workflows/tf-plan.yml`                        | Fixed AWS_REGION to match actual deployment region | `AWS_REGION: "us-east-1"`                                         | `AWS_REGION: "us-east-1"`                                          |
| 2026-12-13 | `bootstrap/`                                            | Split Terraform settings and state resources into production-oriented files | Mixed backend/provider/state resources | `versions.tf`, `providers.tf`, `s3-state.tf`, `iam-github-actions.tf` |
| 2026-12-13 | `bootstrap/s3-state.tf`                                 | Harden shared state bucket | Basic encryption/versioning/public-access controls | Added deletion protection, enforced ownership, TLS-only policy, and bucket-key encryption |
| 2026-12-13 | `bootstrap/iam-github-actions.tf`                       | Scope GitHub OIDC subjects to supported workflows | Any ref in the repository | PR, main-branch dispatch, and protected `dev` environment |
| 2026-12-13 | `.github/workflows/tf-plan.yml`                         | Prevent fork PRs from obtaining AWS OIDC credentials | Plan job ran for all PRs | Fork PR plan job is skipped |
| 2026-12-13 | `Updated_README.md`                                      | Document full lifecycle operations | Partial bootstrap and teardown commands | Added first-state creation/migration, deploy, operate, environment destroy, and full decommission steps |
| 2026-12-13 | `Updated_README.md`                                      | Record bootstrap backend initialization failure and recovery | `terraform init -reconfigure` failed because the S3 bucket was absent; `plan` still detected the S3 backend | Documented temporary backend-file removal, local initialization, bucket creation, and state migration |
| 2026-12-13 | `modules/eks/` and `modules/observability/main.tf`       | Correct EKS apply failures | Unsupported pinned Pod Identity Agent version, EBS CSI IRSA/Pod Identity mismatch, and suppressed manifest errors | Resolve compatible add-on version, use Pod Identity consistently, and fail/retry the manifest provisioner reliably |
| 2026-12-14 | `Updated_README.md`                                      | Record EKS console Pods/Nodes unavailable incident | Console showed `Data unavailable` while cluster was Active | Documented missing IAM access entry, then the additional `AmazonEKSAdminViewPolicy` needed for Nodes |
| 2026-12-13 | `Updated_README.md`                                      | Record EKS deployment failure diagnosis | Local Helm/Kubernetes credentials rejected; EBS CSI stuck creating | Document local-vs-GitHub EKS access, add-on health checks, and safe retry procedure |
| 2026-12-20 | `.github/workflows/tf-destroy.yml`, `.github/workflows/tf-apply.yml`, Terraform `main.tf` files | Add protected dev destroy workflow and describe resources | No destroy workflow; Terraform resources lacked per-block descriptions | Added manual, confirmation-gated dev destroy workflow that preserves bootstrap, serialized against apply; added short purpose comments to all 44 resource blocks |
>>>>>>> 172a0bd (DESTROY-EVERSHOP-DEV-INCLUDING-DATA)

## Production Runbook — Bootstrap, Deploy, Operate, Destroy

### Prerequisites and safeguards

- AWS CLI credentials for account `023703348935`; verify with
  `aws sts get-caller-identity` before running Terraform.
- Terraform `>= 1.10.0`; `kubectl` and `helm` are needed for local cluster
  operations.
- Protect Terraform state backups as secrets: state can contain credentials
  and sensitive infrastructure values. Store backups outside this repository.
- Do not destroy the shared state bucket for an ordinary environment teardown.
  Bootstrap is a shared dependency for every environment.

### 1. Create or migrate bootstrap state

The bootstrap bucket cannot host its own state until the bucket exists. For a
new AWS account where the bucket does not yet exist, temporarily disable the
S3 backend declaration so Terraform can use local state:

```bash
cd bootstrap
mv backend.tf backend.tf.disabled
terraform init -reconfigure
terraform fmt -check
terraform validate
terraform plan -var="account_id=023703348935"
terraform apply -var="account_id=023703348935"
mv backend.tf.disabled backend.tf
terraform init -migrate-state
```

#### Troubleshooting: S3 backend bucket does not exist

Observed during first-time setup:

- `terraform init -reconfigure` failed with `NoSuchBucket` because
  `aws-terraform-platform-tfstate-023703348935` had not been created.
- Running `terraform plan` then reported `Backend initialization required`
  because Terraform still found the S3 backend block in `backend.tf`.

`-reconfigure` selects the backend declared in configuration; it does not
create the bucket. Likewise, `terraform init -backend=false` by itself is not
sufficient for a subsequent plan while the S3 backend block remains enabled.
Temporarily moving `backend.tf` out of the configuration makes Terraform use
local state. Follow the first-time setup commands above to create the bucket,
restore `backend.tf`, and migrate local state with
`terraform init -migrate-state`. Do not use `-reconfigure` against the S3
backend until the bucket exists.

For an existing installation with local `bootstrap/terraform.tfstate` and an
already-created bucket, leave `backend.tf` in place and migrate directly:

```bash
cd bootstrap
terraform init -migrate-state
```

If the remote key `bootstrap/terraform.tfstate` already exists, stop and
reconcile local and remote state before initializing; do not overwrite either
state copy. After initialization, confirm the backend and resources:

```bash
terraform state list
terraform output
terraform plan -var="account_id=023703348935"
terraform apply -var="account_id=023703348935"
```

Review the plan before applying. This configuration enables S3 versioning,
KMS encryption, public-access blocking, Bucket Owner Enforced ownership, TLS
only access, and S3 native lock files. It also deletes the old DynamoDB
locking resource from Terraform management; confirm that deletion in the plan.
The backend bucket/key must match `bootstrap/backend.tf` and the environment
backend files.

The GitHub OIDC trust is restricted to this repository's PR/main subjects and
the protected `dev` environment. The plan workflow intentionally skips forked
PRs so they cannot use AWS credentials.

### 2. Provision an environment

Review and apply the dev root module:

```bash
cd ../envs/dev
terraform init
terraform fmt -check
terraform validate
terraform plan -out=dev_tfplan
terraform apply dev_tfplan
```

Terraform provisions networking, EKS, the ALB controller, Argo CD, and
observability resources. Check AWS account and region before apply. Repeat for
another environment only after its backend, variables, and approval controls
have been reviewed.

#### Troubleshooting: apply errors after EKS cluster creation

The apply log showed three separate problems:

1. **Helm and `kubectl` authentication failed.** The cluster's explicit EKS
   access entry grants the GitHub Actions role access. A local Terraform run
   uses the AWS identity returned by `aws sts get-caller-identity`, which may
   not have an EKS access entry. Either run the apply workflow using the
   authorized GitHub Actions role, or explicitly grant the local IAM user/role
   EKS access before retrying. Check with:

   ```bash
   aws sts get-caller-identity
   aws eks list-access-entries --cluster-name evershop-dev --region us-east-1
   ```

2. **The Pod Identity Agent add-on version was unsupported.** It was pinned to
   `v1.3.0-eksbuild.1`, which is not guaranteed to match the cluster's
   Kubernetes version. Terraform now resolves the most recent version
   compatible with `cluster_version`.

3. **The EBS CSI add-on remained `CREATING` and timed out.** The add-on was
   configured with an IRSA role ARN even though its role trust and service
   account association use EKS Pod Identity. It now uses the Pod Identity
   association and waits for the Pod Identity Agent. Inspect AWS's current
   status and health before another apply:

   ```bash
   aws eks describe-addon \
     --cluster-name evershop-dev \
     --addon-name aws-ebs-csi-driver \
     --region us-east-1 \
     --query 'addon.{status:status,version:addonVersion,issues:health.issues}' \
     --output table
   ```

   Wait while the add-on is still `CREATING`; resolve any reported health
   issues before retrying. The Terraform provisioner for Container Insights
   previously ignored `kubectl apply` errors and was incorrectly recorded as
   successful. It now propagates errors and its trigger changes so Terraform
   retries it. After fixing the caller's EKS access and confirming add-on
   health, run `terraform plan`, verify the affected resources (especially
   EBS CSI), then apply. Do not blindly reapply while AWS reports the add-on
   as `CREATING`.

#### Incident: EKS console shows Pods and Nodes as unavailable

The EKS console showed the cluster as `Active`, but the Pods and Nodes panels
reported `Data unavailable`. AWS identity checks showed the signed-in
principal was:

```text
arn:aws:iam::023703348935:user/avisek-devops-user
```

Initially, `aws eks list-access-entries` listed the EKS service-linked role,
node role, and GitHub Actions role, but not this IAM user. After adding the
user with `AmazonEKSViewPolicy`, Pods became visible, while Nodes remained
unavailable because `kubectl auth can-i get nodes` returned `no`. The EKS
console error recommends `AmazonEKSAdminViewPolicy`, which includes the
cluster-scoped read access needed for Nodes. Associate it with the existing
access entry:

```bash
aws eks associate-access-policy \
  --cluster-name evershop-dev \
  --principal-arn arn:aws:iam::023703348935:user/avisek-devops-user \
  --policy-arn arn:aws:eks::aws:cluster-access-policy/AmazonEKSAdminViewPolicy \
  --access-scope type=cluster \
  --region us-east-1
```

Verify that Nodes are now readable, then refresh the console:

```bash
kubectl auth can-i list nodes
kubectl get nodes
```

`AmazonEKSAdminViewPolicy` is broader read access than the basic view policy.
These commands modify AWS directly; manage the access entry and policy
association in Terraform to prevent configuration drift. Use
`AmazonEKSClusterAdminPolicy` only when cluster-administrator access is
explicitly required.

### 3. Verify and operate

```bash
aws eks update-kubeconfig --name evershop-dev --region us-east-1
kubectl get nodes
kubectl get pods -A
kubectl get applications -n argocd
```

For normal changes, open a pull request and review the Terraform plan. Merge
to `main` to run the apply workflow after approval through the `dev` GitHub
Environment. Do not run local applies concurrently with GitHub Actions; the
S3 lock file prevents simultaneous Terraform operations.

### 4. Destroy dev (keep bootstrap and state)

The supported destroy path is the manual **Terraform Destroy (dev only)**
GitHub Actions workflow. It runs only from `main` and requires the exact
confirmation `DESTROY-EVERSHOP-DEV-INCLUDING-DATA`. First it displays a
destroy-plan preview without changing resources; then the protected `dev`
GitHub Environment requires approval. After approval, it removes the Argo CD
root application, ingress/load-balancer services, and persistent volumes,
then creates and applies a fresh destroy plan from `envs/dev`. This deletes
application data, including PVC-backed data; back up anything that must be
retained.

The workflow never runs Terraform from `bootstrap`, so the bootstrap project,
S3 state bucket, and GitHub OIDC provider/role remain. The `staging` and `prod`
directories currently contain backend configuration only; the destroy
workflow targets the configured `dev` root. Do not run local Terraform
operations concurrently with the workflow.

### 5. Permanently destroy the entire platform (last resort)

This deletes the shared state bucket and all Terraform state history. Do this
only during an approved account decommission after confirming that no other
workspace, environment, team, or automation depends on the bucket. Stop
GitHub Actions first. Make off-repository state backups on an encrypted,
access-controlled volume; the restrictive file mode below does not encrypt
state:

```bash
umask 077
mkdir -p /secure/off-repository-backup

cd envs/dev
terraform state pull > /secure/off-repository-backup/dev.tfstate
# Repeat from every active environment directory.

cd ../../bootstrap
terraform state pull > /secure/off-repository-backup/bootstrap.tfstate
```

Destroy every active environment first using step 4. Then move bootstrap state
from S3 to the local backend before deleting the S3 bucket. Preserve a secure
copy of `bootstrap/backend.tf` outside the repository, remove it from the
working configuration, and migrate:

```bash
cd bootstrap
cp backend.tf /secure/off-repository-backup/bootstrap-backend.tf
mv backend.tf /secure/off-repository-backup/backend.tf.disabled
terraform init -migrate-state
terraform state list
```

Verify the state is now local and the backup is readable before continuing.
Temporarily remove the `prevent_destroy` lifecycle guard from
`aws_s3_bucket.tfstate` in `s3-state.tf`. Because the bucket is versioned,
empty **all object versions and delete markers**, including old environment
states, `bootstrap/terraform.tfstate`, and any lock objects. A normal
`aws s3 rm --recursive` does not delete noncurrent versions. Use the S3
console's **Empty bucket** action after verifying the backups, and confirm the
bucket has no versions or delete markers.

Review the final destroy plan and execute it using local state:

```bash
terraform plan -destroy -var="account_id=023703348935"
terraform destroy -var="account_id=023703348935"
```

Do not restore the S3 backend configuration unless the bucket is recreated.
Retain or securely dispose of local state backups according to the
organization's retention policy.

### Production readiness item

The GitHub Actions role still has the AWS-managed `AdministratorAccess`
policy. This preserves current provisioning behavior but is **not least
privilege and is not production-ready**. Before production use, replace it
with a reviewed permissions policy scoped to the Terraform resources and
roles used by this platform; test the replacement in a non-production account
before removing the existing attachment.

## Not changed (flagged, pending decision)

| File                          | What's there                                                | Why left alone                                   |
|-------------------------------|--------------------------------------------------------------|---------------------------------------------------|
| `README.md:361`                | Original author's LinkedIn / GitHub / Medium bio links        | Personal bio content, not infra config             |
| `resume.md`                    | Original author's full resume (email, links, other repos)     | Personal content, not infra config                 |
| `postmortems/PM-016-...md`    | Reference to unrelated historical repo (`GPU-Infra`)           | Historical record, not something to repoint        |

## Pending action items

- [ ] Replace the GitHub Actions `AdministratorAccess` attachment with a reviewed least-privilege policy and test it before production use.
- [ ] `postmortems/PM-010-node-pod-limit.md` write-up still says "Scaled from 2 to 3 nodes" with a `node_desired_size = 3` example — stale vs. actual code (`4`). README table already corrected; decide if the full write-up should match too.
- [ ] PM-014 through PM-017 still have `**Author:** Ibrahim Cisse` bylines (PM-016 also links to `github.com/ibraheemcisse/GPU-Infra`); not yet actioned, pending go-ahead from earlier Postmortems ownership pass.

## Fixed — GitHub Actions OIDC verification

OIDC verification was failing because the trust policy did not use the
immutable GitHub owner and repository identifiers for the
`token.actions.githubusercontent.com:sub` claim. The bootstrap configuration
now reads the numeric owner/repository IDs and scopes the AWS role trust to:

- `repo:aviseksaha@194622147/avisek-aws-terraform-platform@1485915290:pull_request`
- `repo:aviseksaha@194622147/avisek-aws-terraform-platform@1485915290:ref:refs/heads/main`
- `repo:aviseksaha@194622147/avisek-aws-terraform-platform@1485915290:environment:dev`

The GitHub Actions pipeline OIDC verification now passes.

To retrieve GitHub owner and repository IDs:

```bash
curl -s https://api.github.com/repos/aviseksaha/avisek-aws-terraform-platform \
  | jq '{repo_id: .id, owner_id: .owner.id}'
```