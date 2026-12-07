# Metered parking: permutation invariance

**Complete candidate, Problem 1 of Daugherty–Harris–Klein–McClinton (2025), independent review and priority pending.** No verified count increment.

[Original paper, §6 p.31](https://math.colgate.edu/~integers/z73/z73.pdf), *Metered Parking Functions*, INTEGERS 25, A73. An arriving car parks at the first free spot at or above its preference, then the car t arrivals earlier departs; all permutations of the preference multiset are required to succeed.

[A102 sorted-suffix theorem](im-results/sorted-suffix-agent102.md): with n street spots, descending preferences b_i indexed from zero, d_i=n+1−i−b_i, and j the first zero deficit, universal success is equivalent to no j or t<max_{i<j}d_i. Otherwise reversing b_0,...,b_j gives a shortest failing prefix of length j+1. The proof extracts a suffix of ever-occupied spots from an arbitrary failing trace, derives cumulative rank inequalities, and replays the extremal suffix. All n,m,t≥1. [Exact Python diagnostic](sims/check_permutation_agent102.py) 18,991 multiset/meter cases PASS; [Lean core](sims/MeteredPermutation102.lean) ten standard-only reports, analytic operational bridge.

Liu's [2026 follow-up](https://zenodo.org/records/23081770) publicly describes lucky-car polynomials and enumeration; no claim to those questions. Problem 1 novelty requires independent full-source assessment. Next obligation: two distinct nonauthor reviews of the exact theorem, original definition and scoped priority. The larger-meter count conjecture is not resolved by this theorem.
