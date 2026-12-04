# STRIDE Threat Model — Thali Online Checkout

## Shift-Left Cost Curve
```mermaid
flowchart LR
  D["1. Threat Model (Design)<br/>Cheapest"] --> C["2. Pre-Commit (Code)"] --> CI["3. Scanners (CI)"] --> A["4. Admission (Deploy)"] --> R["5. Runtime<br/>Most Expensive"]
```

## STRIDE Matrix
| Threat | Thali Checkout Example | Control |
| :--- | :--- | :--- |
| **S**poofing | Fake payment-success webhook | Verify HMAC webhook signatures |
| **T**ampering | Editing item price in request | Compute price on server, never client |
| **R**epudiation | "I never placed that order" | Immutable audit log of orders |
| **I**nformation disclosure | Phone numbers in logs | Redact PII before logging |
| **D**enial of service | Order spam at lunch | Rate limits at Gateway / ALB |
| **E**levation of privilege | Customer hits admin API | RBAC + separate internal routes |