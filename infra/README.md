# Thali Infrastructure as Code (Terraform)

## Why Click-Ops Fails → Declarative IaC Fixes
| Click-Ops Problem | Declarative IaC Fix |
| :--- | :--- |
| "Who changed this?" | Every change is a reviewed Git commit |
| Staging != Production | Same `.tf` code, different `.tfvars` |
| Rebuild takes days from memory | Rebuild takes minutes from repo |
| Changes go live instantly | `terraform plan` previews every diff first |
| Drift goes unnoticed | `terraform plan` detects drift automatically |

## The 3-Part Loop
```mermaid
flowchart LR
  Code["1. Code (.tf)<br/>What should exist"] --> Plan["3. Plan<br/>The diff"]
  State["2. State (.tfstate)<br/>What Terraform built"] --> Plan
  Plan -->|"terraform apply"| State
```