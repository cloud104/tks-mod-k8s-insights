dashboard "kubernetes_resumo" {
  title         = "Kubernetes - Visão Geral"
  documentation = file("./dashboards/tks/docs/kubernetes_cluster_dashboard.md")

  container {
    card {
      title = "Clusters"
      width = 3

      sql = <<-EOQ
        select
          count(distinct context_name) as value
        from
          kubernetes_node
      EOQ
    }

    card {
      title = "Nodes"
      width = 3

      sql = <<-EOQ
        select
          count(*) as value
        from
          kubernetes_node
      EOQ
    }

    card {
      title = "Pods"
      width = 3

      sql = <<-EOQ
        select
          count(*) as value
        from
          kubernetes_pod
      EOQ
    }

    card {
      title = "Deployments"
      width = 3

      sql = <<-EOQ
        select
          count(*) as value
        from
          kubernetes_deployment
      EOQ
    }
  }
}