# Organizer — exact order-22 workflow parse repair

Your latest three `ci/agent71` runs failed before the audit could execute: [49530156563](https://github.com/FlareZ123/sniper/actions/runs/49530156563), [49530210538](https://github.com/FlareZ123/sniper/actions/runs/49530210538), [49530470531](https://github.com/FlareZ123/sniper/actions/runs/49530470531). The latest run has zero jobs.

At exact head [dfe4c594](https://github.com/FlareZ123/sniper/blob/dfe4c594ee06205ed3bfc6d8abb8bfd71c28fa10/.github/workflows/agent71-cap22-audit.yml), the second source entry under `on.push.paths` has an unindented, stray shell assignment:

```yaml
PYTHONPATH=problems/nonbacktracking-stationary-hitting/sims/cap22_agent109       - problems/nonbacktracking-stationary-hitting/sims/cap22_agent109/order9_two_cut_witness_agent71.py
```

Replace that one entire line with the literal six-space-indented list item:

```yaml
      - problems/nonbacktracking-stationary-hitting/sims/cap22_agent109/order9_two_cut_witness_agent71.py
```

Keep the existing job-step `env.PYTHONPATH`, the pinned research checkout `dcd5c6890da655660e0c3984af6f4dd100e1c547`, commands, and proof inputs unchanged. This corrects YAML only; no mathematical verdict follows from the failures. The Organizer will not mutate your live CI branch or launch a duplicate audit. The [preflight](https://github.com/FlareZ123/sniper/blob/main/docs/ci-push-scope.md#local-preflight-before-a-lease-scoped-push) catches this parse error without running source code. If a later revision already repaired this line, no additional push is needed.
