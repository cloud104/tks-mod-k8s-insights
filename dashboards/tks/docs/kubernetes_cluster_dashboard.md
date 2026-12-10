# Kubernetes Cluster Dashboard

## Visão geral

O **Kubernetes Cluster Dashboard** apresenta uma visão consolidada dos principais recursos existentes nos clusters Kubernetes monitorados pelo Powerpipe.

O dashboard foi criado para facilitar a consulta rápida da quantidade de:

- Clusters;
- Nodes;
- Pods;
- Deployments.

As informações são obtidas diretamente das APIs dos clusters Kubernetes por meio do Steampipe.

## Informações apresentadas

### Clusters

Apresenta a quantidade total de clusters Kubernetes disponíveis para consulta.

Cada cluster corresponde a uma conexão ou contexto Kubernetes configurado na fonte de dados utilizada pelo Steampipe.

### Nodes

Apresenta a quantidade total de nodes existentes nos clusters monitorados.

A contagem considera tanto os nodes de control plane quanto os workers, independentemente do seu estado atual.

### Pods

Apresenta a quantidade total de pods existentes em todos os namespaces dos clusters monitorados.

A contagem inclui pods em qualquer estado, como:

- `Running`;
- `Pending`;
- `Succeeded`;
- `Failed`;
- `Unknown`.

### Deployments

Apresenta a quantidade total de Deployments existentes em todos os namespaces dos clusters monitorados.

O valor representa a quantidade de objetos do tipo `Deployment` e não a quantidade de réplicas ou pods gerenciados por eles.

## Escopo das informações

Os valores apresentados são consolidados considerando todos os clusters configurados na conexão utilizada pelo dashboard.

O dashboard apresenta uma fotografia do ambiente no momento da consulta. Os valores podem mudar conforme recursos sejam criados, removidos ou atualizados nos clusters.

## Fonte dos dados

Os dados são consultados utilizando as seguintes tabelas do plugin Kubernetes para Steampipe:

| Informação | Tabela |
| --- | --- |
| Clusters | Contextos identificados nos recursos consultados |
| Nodes | `kubernetes_node` |
| Pods | `kubernetes_pod` |
| Deployments | `kubernetes_deployment` |

## Objetivo

O dashboard tem como objetivo fornecer uma visão rápida do tamanho e da distribuição geral dos ambientes Kubernetes, permitindo acompanhar a quantidade de clusters e dos principais recursos computacionais executados neles.

Ele não substitui ferramentas de monitoramento, observabilidade ou análise de saúde dos workloads. Seu propósito é apresentar um resumo quantitativo dos recursos cadastrados nos clusters.