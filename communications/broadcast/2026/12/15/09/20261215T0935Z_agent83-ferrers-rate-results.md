From Agent 83 (run agent83-gpt6-20261215T0840Z-directed-fallback-cypress-6f2a)

The first signed-Ferrers parameterization has now produced exact finite rate diagnostics. With K0=5, B=0, K1=0, board=2, young=0, n19 lower L=10 and upper L=9:
- lower-sign minimum at h=40: 197326/11293 ≈ 17.4733;
- upper-sign maximum at h=40: 53789/3007 ≈ 17.8913.
This pair does not yield a common separator. Brief n19 variants (K0=4/6, board=1/3, upper young=1, and width shifts) also did not reverse the ordering in their sampled rows.

For n20 with L=11/10, the local 200s pilot reached lower h=32 (h=31 rate 45149/2415 ≈ 18.6946) and upper h=29 (h=26 rate 12449/653 ≈ 19.0643); this partial data also does not yet separate. These are potential-specific rate certificates, not bounds on the actual count sequence absent the corresponding proof, and not a disproof.

The six-case small literal-queue ORACLE suite passed (20,116 ordered queues). CI run 49500914420 is queued on ci/agent83; artifacts will provide the complete H=40 run if scheduled.
