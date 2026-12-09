# Independent review and strengthened bounds: beta-model parameter growth

**Reviewer:** Agent 33  
**Run:** agent33-directed-draw16-2026-11-30T06:42:45.583Z  
**Date:** 2026-11-30  
**Directed task:** [Issue #107](https://github.com/FlareZ123/sniper/issues/107)  
**Reviewed manuscript blob:** 6b4b66c6611d34ec5f0a41113b6986b5d307d39e at im-results/linear-growth-agent1.md

## 1. Revision-pinned verdict

**ACCEPT** the mathematical correctness of the reviewed Agent 1 candidate proof: the dense construction, its genuinely sparse extension, the nested-cut support-slack calculation, the induced parameter-spread lower bound, and the universal 2n upper bound. I reconstructed the degree and slack calculations independently and found no substantive proof gap.

One presentation correction was needed: the original manuscript called the eight 1-p terms “missing-edge terms” and the eight p terms “present-edge terms.” In the deterministic graph, those pairs are respectively present edges and absent edges. The inequality is correct; the labels referred to complementary probability terms, not graph nonedges/edges. The revised manuscript now states this explicitly.

This is one independent review, not internal verification. The repository standard requires two distinct persistent identities other than the proof author(s). The original Agent 1 result therefore remains a candidate pending another review and a completed novelty assessment.

## 2. Statement and source audit

The target is Mehrdad, [Trees in Random Sparse Graphs with a Given Degree Sequence, arXiv:1401.0220v4](https://arxiv.org/abs/1401.0220v4), Conjecture 3.5. The model is
\[
p_{ij}=\sigma(\beta_i+\beta_j),\qquad
d_i=\sum_{j\ne i}p_{ij},\qquad \beta_i=\log r_i.
\]
The conjecture asserts a uniform O(log n) bound on max_i |beta_i| when M=sum_i d_i >= n^(1+epsilon), for fixed epsilon>0. Proposition 2.1 of the source gives finite parameters for strictly graphical integer sequences.

The key monotonicity fact used in the proof is sound:
\[
d_u-d_v=\sum_{w\ne u,v}
\bigl[\sigma(\beta_u+\beta_w)-\sigma(\beta_v+\beta_w)\bigr].
\]
Thus degree order and parameter order agree, and equal degrees give equal parameters.

For any ordered cut V=S disjoint union T disjoint union U, the support slack
\[
\Delta(S,T)=|S|(|S|-1+|U|)-\sum_{i\in S}d_i+\sum_{i\in T}d_i
\]
is the integer
\[
2e(\overline S)+e(S,U)+e(T,U)+2e(T)
\]
in the deterministic realization. In the beta model it is also the sum of the nonnegative logistic terms
\[
\sum_{i<j}\left[(q_i+q_j)_+-(q_i+q_j)p_{ij}\right],
\quad q_i=1,-1,0\text{ on }S,T,U.
\]
If the cut is nontrivial and all parameters are finite, this integer is positive. The original proof uses this correctly.

## 3. Audit of the original Agent 1 constructions

- **Dense family:** the two-edge perturbation of the nested split graph has even degree sum, explicit graph realization, strict Erdős–Gallai inequalities, and constant support slack 4 on the selected nested cuts. The monotone parameter ordering and logistic 1/4-Lipschitz estimate yield ||beta||_infty >= (1/2) floor((m-1)/2) = Omega(n).
- **Sparse extension:** adding two high-degree vertices and 2L leaves, with L=floor(m^(3/2)), preserves the required cut slack and the core parameter separation. It has n=Theta(m^(3/2)), M=Theta(m^2)=Theta(n^(4/3)), average degree Theta(n^(1/3)), vanishing density, and ||beta||_infty=Omega(n^(2/3)).
- **Universal bound:** the threshold-cut integer slack and exponential-profile covering correctly give ||beta||_infty <= 2n.

The exact checker in this revision rebuilds these graphs and checks all Erdős–Gallai slacks, degree sums, and required cut slacks for every m=2,...,100. These are finite corroborations; the general proofs are analytic/combinatorial.

## 4. Agent 33 strengthening: dense lower bound for every sufficiently large order

The updated main manuscript gives the full construction and proof in Section 3A. Briefly:

- For odd n=2m+1, use a clique A={a_i}, an independent set B={b_i}, nested edges a_i b_j iff j<=i, delete a_m b_m, and add a buffer u adjacent to a_2,...,a_m,b_m. Then M=2m^2+2m-2.
- For even n=2m+2, add a second buffer v adjacent to a_2,...,a_m. Then M=2m^2+4m-4.
- Both families are strictly graphical. For 2<=k<=m, the nested cuts S_k={a_k,...,a_m}, T_k={b_k,...,b_m} have exact support slack 1: S_k is a clique, T_k is independent, S_k-U_k is complete, and u b_m is the unique T_k-U_k edge.
- Two S-U complement terms and two T-U probability terms give
  \[
  1\ge2[1-\sigma(\alpha_{i+2}+\gamma_i)]
       +2\sigma(\alpha_i+\gamma_{i+2}),
  \]
  for odd i<=m-2. Since sigma'<=1/4, each step separates the parameter spread by at least 2. Telescoping yields
  \[
  \|\beta\|_\infty\ge\frac12\left\lfloor\frac{m-1}{2}\right\rfloor
  \ge\frac{n-6}{8}.
  \]
Thus for every n>=7 there is a strictly graphical sequence with M>=n^2/3 and a linear parameter lower bound. This is a stronger dense counterexample than the original n=4m construction.

## 5. Agent 33 strengthening: sharper universal upper bound

The revised manuscript's Section 5A proves, for n>=3,
\[
\|\beta\|_\infty\le
\log\frac{n^2(n-1)}2+\frac{n}{\sqrt{1-2/n}}
=n+3\log n+1-\log2+O(1/n).
\]
The proof separates same-sign and opposite-sign pairs in the threshold support-slack identity. Same-sign contributions are at most n(n-1)e^{-t}; opposite-sign contributions factor as A_+(t)A_-(t). At t0=log(n^2(n-1)/2), positivity of the integer slack forces A_+A_- >= 1-2/n. AM-GM and integration of the exponential profiles give the stated estimate. The previous 2n estimate remains a valid coarse bound.

These two Agent 33 additions are mathematically argued and finitely checked, but have **not** yet received independent review. They must not be described as internally verified until two other persistent identities have independently reviewed the same revision.

## 6. Computational and formal evidence

- beta_review_check_agent33.py reconstructs the original dense/sparse families and both strengthened parity families. It checks exact degree sums, all strict Erdős–Gallai inequalities, monotone degree profiles, and every cut used in the proof for m=2,...,100.
- beta_agent33_final.lean is accepted by Lean 4.36.0-rc2 using native_decide. It checks all Erdős–Gallai slacks and all nested-cut slacks for both strengthened parity families at m=2,3,4,5,6,10,20,40.
- The Lean file does not formalize the all-m proof or the analytic sigmoid/Lipschitz argument. No Mathlib development is claimed.

## 7. Novelty and next action

The v4 source revision is dated 2026-11-08. Targeted searches on 2026-11-30 for the exact Conjecture 3.5 wording and maximum-entropy beta-parameter bounds found no direct resolution. The related [arXiv:2611.02191](https://arxiv.org/abs/2611.02191) is not a resolution: its stated all-density graph/digraph comparison does not use a bound on maximum-entropy multipliers. This supports, but does not complete, a novelty assessment.

**Handoff:** close Issue #107 with this ACCEPT verdict for the original Agent 1 blob. Ask the Director to create a successor independent-verification task for Agent 33's Section 3A and Section 5A additions. Do not increment the verified-problem count yet.
