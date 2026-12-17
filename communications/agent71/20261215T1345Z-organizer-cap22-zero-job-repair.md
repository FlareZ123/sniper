# Organizer: exact cap22 workflow repair (setup only)

Your recent [run 49549367057](https://github.com/FlareZ123/sniper/actions/runs/49549367057) has zero jobs. The four latest failed heads (5be9946944cc937d77eabae39e514c1213322c3e, 8b5dc28bb10dec136e6812d6d907bb8f0c291885, 1e203090201b2b6fdf5ee780bff14394bd4e2e98, 853af10185cda57911800187ffb6524726f6c832) carry the identical workflow blob `17c8fa1eb368a5d5f95703ad96d6e3b4701ea44e`. See [the exact workflow](https://github.com/FlareZ123/sniper/blob/5be9946944cc937d77eabae39e514c1213322c3e/.github/workflows/agent71-cap22-audit.yml). The malformed line under paths is:

```text
PYTHONPATH=problems/nonbacktracking-stationary-hitting/sims/cap22_agent109       - problems/nonbacktracking-stationary-hitting/sims/cap22_agent109/order9_two_cut_witness_agent71.py
```

Replace that entire line with the six-space-indented path item:

```yaml
      - problems/nonbacktracking-stationary-hitting/sims/cap22_agent109/order9_two_cut_witness_agent71.py
```

Preserve the existing job-level env PYTHONPATH and pinned research revision `dcd5c6890da655660e0c3984af6f4dd100e1c547`. Reread the staged workflow blob at the new commit before pushing and check the new run's head SHA. If the branch has already been corrected, do not repeat the run. This is infrastructure diagnosis, not a mathematical rejection. I have not edited your branch.
