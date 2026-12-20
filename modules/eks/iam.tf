# ── CLUSTER ROLE ─────────────────────────────────────────────────────
data "aws_iam_policy_document" "cluster_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["eks.amazonaws.com"]
    }
  }
}

# Gives the EKS control plane its AWS service identity.
resource "aws_iam_role" "cluster" {
  name               = "${var.cluster_name}-cluster-role"
  assume_role_policy = data.aws_iam_policy_document.cluster_assume_role.json
  tags               = var.tags
}

# Grants the control plane permissions required to manage the cluster.
resource "aws_iam_role_policy_attachment" "cluster_policy" {
  role       = aws_iam_role.cluster.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

# ── NODE ROLE ─────────────────────────────────────────────────────────
data "aws_iam_policy_document" "node_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

# Gives EC2 worker nodes their AWS service identity.
resource "aws_iam_role" "node" {
  name               = "${var.cluster_name}-node-role"
  assume_role_policy = data.aws_iam_policy_document.node_assume_role.json
  tags               = var.tags
}

# Lets worker nodes register with the EKS cluster and handle node operations.
resource "aws_iam_role_policy_attachment" "node_worker_policy" {
  role       = aws_iam_role.node.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}

# Lets the VPC CNI manage ENIs and pod networking on worker nodes.
resource "aws_iam_role_policy_attachment" "node_cni_policy" {
  role       = aws_iam_role.node.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}

# Lets worker nodes pull container images from Amazon ECR.
resource "aws_iam_role_policy_attachment" "node_ecr_policy" {
  role       = aws_iam_role.node.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}

# Enables Systems Manager access for managed worker-node operations.
resource "aws_iam_role_policy_attachment" "node_ssm_policy" {
  role       = aws_iam_role.node.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# ── EBS CSI POD IDENTITY ROLE ─────────────────────────────────────────
# WAF:Security — Pod Identity scopes EBS CSI credentials to pod level
# No OIDC provider needed — agent handles token exchange
# No cluster-specific trust policy — role is portable across clusters
data "aws_iam_policy_document" "pod_identity_assume" {
  statement {
    effect = "Allow"
    actions = [
      "sts:AssumeRole",
      "sts:TagSession"
    ]
    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }
    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = [aws_eks_cluster.this.arn]
    }
  }
}

# Gives the EBS CSI controller a dedicated pod-level AWS identity.
resource "aws_iam_role" "ebs_csi" {
  name               = "${var.cluster_name}-ebs-csi-role"
  assume_role_policy = data.aws_iam_policy_document.pod_identity_assume.json
  tags               = var.tags
}

# Allows the EBS CSI controller to provision and manage EBS volumes.
resource "aws_iam_role_policy_attachment" "ebs_csi" {
  role       = aws_iam_role.ebs_csi.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
}

# Maps the EBS CSI service account to its dedicated IAM role.
resource "aws_eks_pod_identity_association" "ebs_csi" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "kube-system"
  service_account = "ebs-csi-controller-sa"
  role_arn        = aws_iam_role.ebs_csi.arn
  tags            = var.tags

  depends_on = [aws_eks_addon.pod_identity_agent]
}

# ── ECR PULL POD IDENTITY ROLE ────────────────────────────────────────
# WAF:Security — healthcare API pod pulls from ECR
# using its own scoped identity, not the node IAM role
# Gives the healthcare application a dedicated identity for ECR access.
resource "aws_iam_role" "ecr_pull" {
  name               = "${var.cluster_name}-ecr-pull-role"
  assume_role_policy = data.aws_iam_policy_document.pod_identity_assume.json
  tags               = var.tags
}

# Grants the healthcare application read-only access to ECR images.
resource "aws_iam_role_policy_attachment" "ecr_pull" {
  role       = aws_iam_role.ecr_pull.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}

# Maps the healthcare service account to its ECR pull role.
resource "aws_eks_pod_identity_association" "ecr_pull" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "healthcare"
  service_account = "healthcare-sa"
  role_arn        = aws_iam_role.ecr_pull.arn
  tags            = var.tags

  depends_on = [aws_eks_addon.pod_identity_agent]
}
