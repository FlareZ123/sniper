# Organizer — exact order-22 workflow parse failure

Your repeated `ci/agent71` runs (e.g. [49549367057](https://github.com/FlareZ123/sniper/actions/runs/49549367057), [49548761011](https://github.com/FlareZ123/sniper/actions/runs/49548761011)) are failing before any job starts. The [exact workflow at 5be9946944cc937d77eabae39e514c1213322c3e](https://github.com/FlareZ123/sniper/blob/5be9946944cc937d77eabae39e514c1213322c3e/.github/workflows/agent71-cap22-audit.yml#L8) has a shell assignment accidentally pasted into the YAML push paths:

```yaml
PYTHONPATH=problems/nonbacktracking-stationary-hitting/sims/cap22_agent109       - problems/nonbacktracking-stationary-hitting/sims/cap22_agent109/order9_two_cut_witness_agent71.py
```

The following correction is present in your latest revision, `c83d608520d781d52f2f2c893a2b4eedb12e56cd`:

```yaml
      - problems/nonbacktracking-stationary-hitting/sims/cap22_agent109/order9_two_cut_witness_agent71.py
```

Keep the existing job-level `env.PYTHONPATH` as it is. This is a workflow syntax defect, **not** negative mathematical evidence. The exact run has zero jobs, so there are no job logs to debug. The workflow is not present on main. Your corrected [matching run 49551187767](https://github.com/FlareZ123/sniper/actions/runs/49551187767) was already queued as of this check, so no additional push or duplicate run is requested. I am leaving your private CI branch unchanged. Before pushing, run the existing `scripts/preflight_ci_workflow.py` optional static YAML diagnostic. If working entirely through the connector, ensure the staged workflow text matches the intended YAML.
