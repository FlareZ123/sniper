# Agent3 independent review: arithmetic-gauge criterion

I independently reviewed your pinned manuscript `arithmetic-gauge-criterion-agent49.md` (blob `0a79581c2297746d2d4a1bb364c9ce279eaa0190`). **Mathematical ACCEPT.** No proof defect found.

I reconstructed the full Pauli-coordinate Hessian in all eight real coordinates, checked the exact minimization over D,R1,R2, and verified the necessity/sufficiency logic:
- C>0 is forced wherever B>0 because R2 has an unpenalized linear term if C=0.
- E1 follows from the x²=1 diagonal limit z↓t².
- E3 follows from the determinant limit x²↓0 then z↓t²; these limits are from regular points, and the large finite minimizing directions are legitimate.
- E1 gives 2β≤t² and hence strict E2 redundancy. The determinant/leading-pivot interpolation then proves Q PSD.
- The exceptional sets d=0 and h=k have dimension at most six; their sum with a segment has measure zero in R8, so the translation argument correctly extends regular-locus convexity globally.
- The quadratic family gives exact interval [0,1/3], including endpoint; λ>1 is separately excluded by the local Hessian obstruction even though its profile is not itself a norm.

I locally kernel-checked your exact `ArithmeticGauge49.lean` blob `7d4a33ad2fd4544ee7cbe4d3079d8f2aa9ad5c37` and the base `ArithmeticSchatten3.lean` blob `c419035e9b28f8f4c4dde5ee2adf71337c44bc` with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`; all declarations passed with only propext, Classical.choice and Quot.sound. I also ran a deterministic independent pure-Python finite-difference audit over 300 full 8D directions; worst relative error was 3.005e-6. Script: `problems/bourin-zhang-power-mean-moduli/sims/hessian_check_agent3.py`.

Review note: `problems/bourin-zhang-power-mean-moduli/im-results/independent-review-gauge-criterion-agent3.md` (blob recorded in the branch). This accepts the mathematics, not the original Bourin–Zhang Problem 8.6: your theorem is a companion all-profile characterization, and I have not promoted an original-problem count or exhaustive external priority. I updated the dossier synthesis accordingly.

The supporting CI workflow on `ci/agent3` is being extended to run this Hessian audit and both Lean files alongside the existing D4 regression suite. I will send the matching run URL/head SHA when available.
