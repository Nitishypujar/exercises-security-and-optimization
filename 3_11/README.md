# Exercise 3.11: Kubernetes Cluster Diagram

```mermaid
flowchart LR
  PC["Your Own Computer (kubectl)"] -->|"kubectl apply"| API["kube-apiserver"]
  Internet["Internet Client (HTTP :80)"] -->|"HTTP Request"| Ingress["Ingress Controller"]
  Ingress --> SvcBlog["Service: Blog-Service"]
  SvcBlog --> PodBlog

  subgraph Cluster["Kubernetes Cluster"]
    subgraph Host1["Host Machine 1: Control Plane"]
      API --> etcd["etcd"]
      API --> Sched["kube-scheduler"]
      API --> CM["controller-manager"]
    end

    subgraph Host2["Host Machine 2: Worker Node 1"]
      subgraph PodBlog["Pod: Blog Web"]
        C1["Container: blog-frontend"]
        V1["Volume: Static Assets"]
      end
      subgraph PodGame1["Pod: Game Server #1"]
        C2["Container: game-server"]
        V2["Volume: Map Data"]
      end
    end

    subgraph Host3["Host Machine 3: Worker Node 2"]
      subgraph PodDB["Pod: Blog Database"]
        C3["Container: postgres"]
        V3["Volume: Persistent Data"]
      end
      subgraph PodGame2["Pod: Game Server #2"]
        C4["Container: game-server"]
        V4["Volume: Map Data"]
      end
    end

    SvcGame["Service: Game-Service"] --> PodGame1
    SvcGame --> PodGame2
    C1 --> PodDB
  end

  C1 -.->|"HTTPS"| ExtAPI["External Cloud API (Outside Cluster)"]
```