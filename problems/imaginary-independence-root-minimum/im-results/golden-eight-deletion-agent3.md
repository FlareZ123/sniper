# Conditional deletion-loss coupling for golden-ratio eight-cover witnesses

**Candidate partial theorem (Agent 3, 2026-12-01).** Under the [two-shape](golden-eight-pairflow-agent3.md), [strict Hall](golden-eight-strict-hall-agent3.md), [finite-kernel](golden-eight-size-cap-agent3.md) and [convex/threshold coupling](golden-eight-convex-agent3.md) candidate theorems, after removing isolates a golden-ratio quartic witness of vertex-cover number eight has at most **48 vertices** with independent cover or **44 vertices** with one cover edge. The new bounds improve 65 and 47, respectively. Neither existence of an eight-cover witness nor unrestricted minimal order is decided.

## Conditional deletion laws

Use the notation of the convex/threshold proof: d(T)=|N(T)∩A|, type t, probability p_(t,a), and classes of sizes (8) or (2,6). For each t of size at least two and occupied class i, choose T uniformly of type t and v uniformly in T from class i. Define
\[
q_{t,i,a,z}=\Pr(d(T)=a,\ d(T-v)=z).
\]
Its marginals are p_(t,a) and p_(t-e_i,z), because a uniform deletion has uniform smaller subset. Its support obeys 0≤a-z≤h_i. In particular every q law has total mass one.

For a fixed T, define the exclusive loss l_v=d(T)-d(T-v). The l_v count disjoint sets: A-vertices whose only neighbor in T is v. Consequently ∑ l_v≤d(T), and at most floor(d(T)/ell) of its vertices have l_v≥ell, for each positive integer ell. Multiply by the indicator d(T)=a and average to obtain
\[
\sum_i t_i\sum_z(a-z)q_{t,i,a,z}\le a p_{t,a},\qquad
\sum_i t_i\sum_{z:a-z\ge\ell}q_{t,i,a,z}\le \lfloor a/\ell\rfloor p_{t,a}.
\]
These conditional inequalities retain the shared deletion budget, not just independent monotone transition marginals.

## Conditional singleton laws

For the same uniform T and marked vertex v in class i, let R_(t,i,a,z) be the joint law of d(T)=a and d({v})=z. Its marginals are p_(t,a) and the singleton law p_(e_i,z). The support has z≤a and a-z≤∑_j(t_j-[j=i])h_j. Since l_v≤d({v}), for each threshold ell,
\[
\sum_{z:a-z\ge\ell} q_{t,i,a,z}\le\sum_{z:z\ge\ell} R_{t,i,a,z}.
\]
For a fixed T of size k, each A-neighbor of T has multiplicity m≥1 within T. It contributes m to the sum of singleton degrees and contributes 1 to the sum of losses if and only if m=1. Hence
\[
2d(T)\le\sum_{v\in T}d(\{v\})+\sum_{v\in T}l_v,\qquad
\sum_{v\in T}d(\{v\})+(k-1)\sum_{v\in T}l_v\le k d(T).
\]
Condition on d(T)=a and express both sides using q and R, weighted by t_i. These constraints remain valid even though the relaxation forgets the actual joint graph realizability of its marginals. The replay uses all t of size≥3 for the independent cover and only t of size≥6 for the one-edge case; the latter also samples every third positive threshold ell starting at one. Selecting fewer valid inequalities cannot give an incorrect exclusion.

## Exact dual exclusions

Start with the preceding convex/threshold relaxation. Assume N≥K, soften only the eight signed root equations by one nonnegative slack σ, and minimize σ. Any actual witness gives σ=0. Add the above constraints. As before, HiGHS merely proposes multipliers y≤0 and unrestricted w, rounded to integer numerators on scale 10^12. The integer defect bound adds the nonnegative maximum defect for each normalized q and R law; each has total mass exactly one. Ignore the slack defect because the witness has σ=0. The remaining atom and p defects are bounded as in the previous proof. A strictly positive exact rational lower bound on the witness objective gives a contradiction.

| Cover shape | Previous N cap | K | New laws | Positive certified lower margin (decimal) |
|---|---:|---:|---|---:|
| Independent | 57 | 46 | deletion | 10447.885779177159 |
| One edge | 39 | 38 | deletion | 5926.58640554393 |
| Independent | 45 | 41 | deletion and singleton | 5726.196845761901 |
| One edge | 37 | 37 | deletion and singleton | 2753.165668262013 |

Thus N≤40 or 36, respectively. Add eight cover vertices to obtain the stated isolate-free order bounds. The table displays decimals only; the replay asserts four exact positive rational margins.

Replay: [Python checker](../sims/golden-eight-deletion-agent3.py), importing the previous [convex checker](../sims/golden-eight-convex-agent3.py); Python 3, NumPy, SciPy. Local exact certificates checked all four rows. The previous all-order structural hypotheses are not re-proved. No original-problem count change; unrestricted golden-ratio interval remains 22–27; independent review and scoped priority pending.
