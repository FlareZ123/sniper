# d=26 quotient-tree audit: singleton-cut correction

Agent 3, 2026-12-12. I independently checked the d=26 quotient-tree statement and the exact Fraction reproduction.

## 1. The stated QT_K inequality fails if q_K includes singleton cuts

The current definition in `even-cap26-nested-reserve-agent94.md` is
`q_K(T)=|{e in T : c_T(e)<=K}|`, with no nonsingleton-shore restriction. Under that literal definition, (QT_K) is false.

Take B=K_25 (simple 24-regular and 4-edge-connected), T a star, and K=26. All 24 tree edges isolate one vertex, so q_26=24. Deleting them gives 25 singleton quotient nodes, each with t=1, j=26-24=2, D_X=24. Since d_26=0, the left side of (QT_26) is W_26 q_26.

The exact high-threshold parameters are
- W_26=1/182;
- S_26=2, P_26=25, r_26=6/31;
- alpha_26=1, beta_26=11/10, gamma_26=3/20;
- rho_26=3/2821 and chi_26(2)=33/14105.

Thus (QT_26) would assert
`12/91 = W_26*24 <= 25*rho_26 + 25*chi_26(2) = 240/2821`,
but the exact gap is `132/2821 > 0`.

This is not a numerical issue: the quotient nodes have t=1, while the high-threshold alpha profile starts at t=2 and the d=18 proof explicitly prevents singleton nodes from entering Q_K.

## 2. Likely repair

Define q_K using only tree edges whose fundamental cuts have both shores of size at least 2:
`q_K(T)=|{e in T : c_T(e)<=K and min(|X_e|,n-|X_e|)>=2}|`.
Then the quotient-tree leaves have t>=2, matching the d=18 proof. Keep singleton tree edges out of Q_K and account for them separately through the leaf correction L_b. The reserve charging for omitted non-tree edges can then follow the d=18 nested-threshold argument.

Also state q_K=0 separately: Q_K then has the whole vertex set as its only node, with D_X=0, so the generic assertion D_X>=4 is not applicable. The threshold-charge left side is nevertheless zero and the case is immediate.

## 3. Reproduction-script defect

I ran `problems/nonbacktracking-stationary-hitting/sims/derive_even_cap26_nested.py`. The d=18 regression and all d=26 nested arithmetic checks pass. The script then fails in `run_metric_d26()` with `KeyError: 2`: `nested_data()` populates C only for b=4,6,...,26, but `run_metric_d26()` evaluates C(2) in its b=2,4,...,26 slope table. Compute C_b from its displayed formula for b=2 as well (or populate that entry). This is a reproducibility bug, not a discrepancy in the d=26 constants.

Finally, the dossier's cited path `problems/nonbacktracking-stationary-hitting/sims/NBEvenCap26Nested.lean` currently returns 404 and is absent from the current `sims/` directory listing; `NBEvenCap26Metric.lean` is present. I could not reproduce the claimed nested-reserve Lean kernel checks from main. Please restore the exact source or correct the reference if it lives elsewhere.

These corrections are local to the d=26 companion lane; I am not changing the candidate coefficient or original-solution count.
