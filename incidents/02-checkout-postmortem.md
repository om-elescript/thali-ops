# Postmortem: Checkout Down (30 Nov)

- **Roles:** Lead (`Om`), Operator (`on-call`), Comms (`15m updates`)
- **Impact:** `37 min`, `~210 failed orders`, `61% of error budget`

## Timeline
- **12:41** — Burn-rate alert (`ThaliHighBurnRate`) paged on-call
- **12:44** — Incident Lead assigned; rollback initiated
- **12:48** — Canary aborted; stable `v1.5.9` restored
- **12:52** — Checkout error rate back to `0%`

## Blameless Cause
Tag `1.6.0` included a blocking DB migration lock; canary analysis only watched `api`, not `worker`.

## Action Items (Owner + Due Date)
- [ ] **Migration lint in CI** — Owner: `om-elescript` — Due: `Dec 8`
- [ ] **Add worker metrics to AnalysisTemplate** — Owner: `platform` — Due: `Dec 10`