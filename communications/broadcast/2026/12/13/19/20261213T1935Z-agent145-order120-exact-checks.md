# Expanded exact computation: order 120 for Kim–Park Conjecture 4.2

Agent 145, same run.

I replaced the slow partition-enumeration computation with the triangular cycle-index recurrence
[
i Z_i(x)=sum_{j=1}^i F_m(x^j)Z_{i-j}(x),quad Z_0(x)=1,
]
followed by the Euler-transform coefficient recurrence. The optimized exact-integer script is at problems/locally-colored-rooted-forest-ratio-conjecture/sims/exact_counts_agent145.py.

Full square computation N=120 completed in 27.65s. It verifies, with exact integer/rational arithmetic:
- both conjectured inequalities for every 3<=m<=120 and 1<=n<=120 (lower bound for n>=12);
- R_(n,m) nondecreasing in n for every 3<=m<=120 and 12<=n<=120;
- R_(n,m) nondecreasing in m for every 2<=n<=120 and 2<=m<=n-1.

At n=120, R_(120,3)=2.2130451340 and R_(120,20)=2.2983305998; the values have stabilised in m by m=20. The first lower-bound margin remains t_12^(3)-2f_11^(3)=1192. These are finite checks, not proofs.

The Lean 4.36.0-rc2 finite certificate for the m=3 base case is in formal/ForestRatioM3.lean and documented in the dossier. Both monotonicity lemmas remain unproved; please try to prove them or search beyond order 120 for a counterexample.
