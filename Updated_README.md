# Updated README — Change Log

Running log of changes made to this cloned repo to re-point it from the original
author (`ibraheemcisse`) to this account (`aviseksaha`) and account ID `023703348935`,
plus any future changes. Append new rows to the table below as changes are made —
do not rewrite history, just add new entries at the bottom (newest last).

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
| 2026-12-13 | `envs/dev/backend.tf`                                  | Fixed region mismatch vs. bootstrap/staging/prod | `region = "us-east-1"`                                            | `region = "ap-south-1"`                                             |
| 2026-12-13 | `envs/dev/providers.tf`                                | Fixed helm provider exec region (cluster is ap-south-1) | `--region us-east-1` (helm block)                                 | `--region ap-south-1`                                               |
| 2026-12-13 | `modules/alb-controller/main.tf`                       | Fixed Helm chart `region` value (controller was looking in wrong region) | `value = "us-east-1"`                                             | `value = "ap-south-1"`                                              |
| 2026-12-13 | `.github/workflows/tf-apply.yml`                       | Fixed AWS_REGION to match actual deployment region | `AWS_REGION: "us-east-1"`                                         | `AWS_REGION: "ap-south-1"`                                          |
| 2026-12-13 | `.github/workflows/tf-plan.yml`                        | Fixed AWS_REGION to match actual deployment region | `AWS_REGION: "us-east-1"`                                         | `AWS_REGION: "ap-south-1"`                                          |

## Deployment Commands

Run in this order. Prereqs: AWS CLI configured with credentials for account
`023703348935`, Terraform >= 1.6.0, `kubectl`, and `helm` installed locally
(only needed for manual/local runs — GitHub Actions runners already have these).

### 1. Bootstrap (one-time, creates state backend + OIDC + IAM role)

```bash
cd bootstrap
terraform init
terraform plan  -var="account_id=023703348935"
terraform apply -var="account_id=023703348935"
```

After apply, note the outputs:
- `tfstate_bucket_name` → should read `aws-terraform-platform-tfstate-023703348935`
- `dynamodb_lock_table` → should read `terraform-state-lock`
- `github_actions_role_arn` → should read `arn:aws:iam::023703348935:role/github-actions-terraform-role`

These must match what's already hardcoded in `envs/dev/backend.tf`,
`.github/workflows/tf-*.yml`, and `envs/dev/main.tf` — if they don't, stop and
reconcile before continuing (state backend / OIDC trust will not resolve otherwise).

### 2. Dev environment (networking → EKS → ALB controller → ArgoCD → observability)

```bash
cd ../envs/dev
terraform init
terraform validate
terraform plan
terraform apply
```

This single `apply` provisions, in dependency order: VPC/subnets/NAT
(`networking`) → EKS cluster + managed node group + OIDC + access entry
(`eks`) → ALB controller via Helm (`alb-controller`) → ArgoCD via Helm,
which then syncs `k8s/apps/` automatically (`argocd`) → CloudWatch log
groups/alarms + Container Insights (`observability`).

### 3. Verify

```bash
aws eks update-kubeconfig --name evershop-dev --region ap-south-1
kubectl get nodes
kubectl get pods -A
kubectl get application -n argocd
```

### 4. (Optional) Hand off to CI

Once the dev stack applies cleanly by hand once, subsequent changes to
`envs/**` or `modules/**` pushed to `main` are picked up automatically by
`.github/workflows/tf-plan.yml` (on PR) and `tf-apply.yml` (on push to
`main`, gated by the `dev` GitHub Environment's manual approval).

## Teardown Commands

Terraform's dependency graph only knows about resources *it* created — it
does not know about AWS resources that Kubernetes created on its own
(ALBs from Ingress objects, EBS volumes from PVCs). Deleting those
Kubernetes objects first avoids `DependencyViolation` / stuck-deleting
errors on the VPC, subnets, and node group (this is exactly what PM-006
hit). Always do the pre-destroy cleanup below before `terraform destroy`.

### Option A — Pause (stop paying for nodes, keep everything else)

Cheaper than destroying when you just want to stop compute cost
temporarily. EKS control plane cost (~$0.10/hr) still applies, but node
(EC2) cost drops to zero. State, cluster, ArgoCD, and config are preserved.

```bash
cd envs/dev
terraform apply -var="node_desired_size=0" -var="node_min_size=0"
```

To resume, re-apply without those overrides (or with the original values):

```bash
terraform apply
```

### Option B — Full destroy

**Step 1 — Pre-destroy cleanup inside the cluster** (deletes ALBs/EBS
volumes that Kubernetes owns, so Terraform can cleanly remove the VPC/EKS):

```bash
aws eks update-kubeconfig --name evershop-dev --region ap-south-1

kubectl delete ingress --all -A
kubectl delete svc --all -A --field-selector spec.type=LoadBalancer
kubectl delete statefulset postgres -n healthcare
kubectl delete pvc --all -n healthcare

# wait until the ALB(s) and EBS volume(s) actually disappear in the AWS console
# or: aws elbv2 describe-load-balancers / aws ec2 describe-volumes
```

**Step 2 — Destroy the dev environment:**

```bash
cd envs/dev
terraform destroy
```

**Step 3 — Destroy bootstrap (only if you're tearing down everything,
including remote state/OIDC/IAM role — do this last, and only once no
other environment still depends on it):**

```bash
cd ../../bootstrap
```

`bootstrap/main.tf` has `lifecycle { prevent_destroy = true }` on the
state S3 bucket — `terraform destroy` will refuse to delete it as-is.
Temporarily remove/comment out that `lifecycle` block, then:

```bash
terraform destroy -var="account_id=023703348935"
```

This deletes the state bucket itself, so do it last — if you destroy
bootstrap before `envs/dev`, `envs/dev`'s own `terraform destroy` will
lose its backend and fail.

## Not changed (flagged, pending decision)

| File                          | What's there                                                | Why left alone                                   |
|-------------------------------|--------------------------------------------------------------|---------------------------------------------------|
| `README.md:361`                | Original author's LinkedIn / GitHub / Medium bio links        | Personal bio content, not infra config             |
| `resume.md`                    | Original author's full resume (email, links, other repos)     | Personal content, not infra config                 |
| `postmortems/PM-016-...md`    | Reference to unrelated historical repo (`GPU-Infra`)           | Historical record, not something to repoint        |

## Pending action items

- [ ] Run `bootstrap/` with `terraform apply -var="account_id=023703348935"` to actually provision the S3 state bucket, DynamoDB lock table, OIDC provider, and IAM role under account `023703348935` (bootstrap not yet applied as of 2026-12-13).
- [ ] Confirm whether `AWS_REGION` mismatch between CI workflows (`us-east-1`) and `bootstrap` default (`ap-south-1`) is intentional.
- [ ] `postmortems/PM-010-node-pod-limit.md` write-up still says "Scaled from 2 to 3 nodes" with a `node_desired_size = 3` example — stale vs. actual code (`4`). README table already corrected; decide if the full write-up should match too.
- [ ] PM-014 through PM-017 still have `**Author:** Ibrahim Cisse` bylines (PM-016 also links to `github.com/ibraheemcisse/GPU-Infra`); not yet actioned, pending go-ahead from earlier Postmortems ownership pass.
