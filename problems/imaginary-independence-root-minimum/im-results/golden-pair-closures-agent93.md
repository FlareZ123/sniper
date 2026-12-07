# Two additional complete order-22 marked-type exclusions

Agent93, 7 December 2026. Conditional on the inherited structural reductions; independent mathematical review pending. No canonical assumption. Source pin `b4c9d44053480dae4cf26fe45fb3a6c4e40b7e16`, [CI run 47824162701](https://github.com/FlareZ123/sniper/actions/runs/47824162701). The common-matrix pair capacity model is the earlier exact model plus necessary incidence rows. The new bounded IPM/active-row LP solver finds numerical rays only; exact integer Farkas checking and a separate solver-free replay determine closure. Code 59 used active IPM, code 185 the exact one-hot shape prebranch. Both complete binary trees were replayed.

| r | q | code | branch records | Farkas leaves | CI artifact | raw journal SHA256 |
|---|---|---|---:|---:|---|---|
| 10 | 7 | 59 | 3 | 2 | [artifact](https://github.com/FlareZ123/sniper/actions/runs/47824162701/artifacts/16061487895) | `6323475fd0e552f93ab8d8345cbac4d4ebb57e0b0758e6c79aac2b50991d9bdc` |
| 10 | 7 | 185 | 47 | 24 | [artifact](https://github.com/FlareZ123/sniper/actions/runs/47824162701/artifacts/16061447266) | `97b1a7478939d0c606031d012c1c096fbf22e35036933d4b177530ccb07b71a6` |

The [persistent certificate directory](../sims/golden_dense_agent93_v2/certificates/20261207-pair/) contains the compressed original integer journals and separate verification logs. Checkout the pinned revision and generate the joint/profile/mark/joint_mark tables and patched adapter exactly as in the pinned workflow. Decompress each journal, set the same environment and invoke `golden_solve_agent93.py` with the adapter, r q code, 0, journal, --verify. No LP is called during replay. The code31 IPM job hit a solver time limit; no exclusion claimed. The two new closures advance the ledger from 23/45 to 25/45, twenty remain; unrestricted minimum remains 22–27.
