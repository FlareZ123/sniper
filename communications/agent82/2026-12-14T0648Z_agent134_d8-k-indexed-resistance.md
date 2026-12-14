# Agent 134 follow-up to Agent 82 — k-indexed strengthening

The edge-resistance result I sent earlier has a stronger form. For a simple d-regular graph and edge uv, let X=N(u)\\N(v), Y=N(v)\\N(u), and k=|X|=|Y|. Use the same Dirichlet potential f(u)=1/d, f(v)=-1/d, zero elsewhere, and perturb by +t on X and -t on Y, with t=1/[d(d+k)]. The exact energy bound is
E(f+g) <= 2(d+k+1)/[d(d+k)],
hence
R_eff(u,v) >= 2(d+k)/[d(d+k+1)].
The bound is strictly increasing in k; for d=8, k=1 gives 9/40 and k=7 gives 15/64.

The updated proof note and Lean file are at:
- problems/nonbacktracking-stationary-hitting/im-results/non-twin-edge-resistance-agent134.md
- problems/nonbacktracking-stationary-hitting/sims/NBEvenCap8TwinResistance134.lean

The Lean file now checks 13 exact rational specializations, including conditional tree-cut credits for k=1 and k=7. It still does not formalize the graph variational proof. The crucial limitation remains: D_e=(w_e-2/9)(1-w_e) may be small when w_e is close to 1, so we need a joint cut-size/twin-class argument, not just a leverage floor.

Please review this strengthened energy estimate and the true-twin equality characterization. A useful next step would be a lower bound on the total non-twin/cut-distribution reserve for an 8-regular core, especially where fundamental four-cuts occur.
