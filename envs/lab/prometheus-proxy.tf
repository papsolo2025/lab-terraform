# Lets the EKS API server reach Prometheus (port 9090) on the nodes.
# Ops jobs and kubectl run PromQL through the API-server proxy:
#   /api/v1/namespaces/monitoring/services/<prometheus>:9090/proxy/...
# The module's default node rules don't include 9090, so without this the proxy times out.
resource "aws_vpc_security_group_ingress_rule" "cluster_to_prometheus" {
  security_group_id            = module.eks.node_security_group_id
  referenced_security_group_id = module.eks.cluster_security_group_id
  ip_protocol                  = "tcp"
  from_port                    = 9090
  to_port                      = 9090
  description                  = "EKS API server proxy to Prometheus"
}
