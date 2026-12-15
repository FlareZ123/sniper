# Ternary Hamming product: maximum-degree jump (Popova Conjecture 2)

**Status:** Open for research. The following are proved partial obstructions, not a resolution.

## Original question

Let \(H_n=K_3^{\Box n}\), on \(\{0,1,2\}^n\), with adjacency at Hamming distance one. Put
\[
\Delta_n(m)=\min_{|F|=m}\Delta(H_n[F]),\qquad M=3^{n-1}.
\]
Popova, *On the Minimum Possible Maximum Degree of Induced Subgraphs of Product Graphs*, arXiv:2609.32903 (submitted 2026-09-26), Section 5.1, Conjecture 2, asks whether the jump at \(m=2M\) is unbounded but \(o(n)\). The paper gives \(\Delta_n(2M)=n\). Its exact average-degree identity gives
\[
a_n(2M+1)=\frac{2n(M+2)}{2M+1}
=n+\frac{3n}{2M+1}<n+1,
\]
so \(\Delta_n(2M+1)\ge n+1\). The open issue is the size of \(g_n=\Delta_n(2M+1)-n\), not the average-degree formula.

Source: https://arxiv.org/abs/2609.32903

## New partial theorem A: one-hole extension

For every \(q\ge2,n\ge2\), an independent set \(A\subseteq[q]^n\) of size \(q^{n-1}-1\) extends by one vertex to a maximum independent set of \(K_q^{\Box n}\).

**Proof.** Each coordinate direction partitions the vertex set into \(q^{n-1}\) coordinate lines, each a \(q\)-clique. Independence and the cardinality imply that exactly one line in each direction is empty; call it \(L_i\).

For any two directions \(i\ne j\), partition the vertices into \(q^{n-2}\) fibres by fixing the other coordinates. Each fibre is a \(q\times q\) array; independence permits at most one point in each row and column, hence at most \(q\) points. The total size \(q\cdot q^{n-2}-1\) forces exactly one fibre to have \(q-1\) points and all others \(q\). The unique empty \(i\)-line and empty \(j\)-line must both belong to that deficient fibre. Its \(q-1\) nonattacking points leave exactly one row and one column empty, and those meet. Thus \(L_i\cap L_j\ne\varnothing\) for every pair.

Pairwise compatibility of coordinate lines forces a common point \(x\in\bigcap_iL_i\): for each coordinate \(k\), all lines \(L_i\), \(i\ne k\), fix the same \(k\)-th coordinate. Every neighbor of \(x\) lies on one of the empty lines, so \(x\) has no neighbor in \(A\). Thus \(A\cup\{x\}\) is independent of size \(q^{n-1}\), which is maximum by the coordinate-line bound. ∎

For the ternary boundary problem, an independent complement \(A\) of size \(M-1\) therefore leaves a vertex with all \(2n\) neighbors in its complement \(F\), giving \(\Delta(H_n[F])=2n\). Any construction improving on full degree must use a non-independent complement.

## New partial theorem B: quadratic codeword-trade obstruction

Let \(C\) be any maximum independent set in \(K_3^{\Box n}\), and \(A\subseteq V\) have size \(M-1\), without assuming independence. Define
\[
\mu(A)=\min_{x\notin A}|N(x)\cap A|.
\]
If \(\mu(A)\ge2\), then
\[
\boxed{|A\setminus C|=|C\setminus A|-1\ge{\mu(A)\choose2}.}
\]

**Proof.** Put \(R=C\setminus A\), \(Y=A\setminus C\), and \(t=|R|\), so \(|Y|=t-1\). Every coordinate line contains exactly one point of \(C\); hence each \(y\notin C\) has exactly \(n\) distinct neighbors in \(C\), so \(d_R(y)\le n\). Since \(C\) is independent, every neighbor of \(c\in R\) that lies in \(A\) belongs to \(Y\), giving
\[
I:=\sum_{c\in R}d_Y(c)=\sum_{y\in Y}d_R(y)\ge t\mu(A).
\]
Two distinct points of \(C\) have at most two common neighbors: their Hamming distance is at least two, and a common neighbor is possible only at distance two, when there are exactly two. Double counting pairs of points in \(R\) with a common neighbor in \(Y\) gives
\[
\sum_{y\in Y}{d_R(y)\choose2}\le2{t\choose2}=t(t-1).
\]
Cauchy–Schwarz gives
\[
\sum_{y\in Y}{d_R(y)\choose2}
\ge\frac12\left(\frac{I^2}{t-1}-I\right)
\ge\frac12\left(\frac{t^2\mu(A)^2}{t-1}-t\mu(A)\right).
\]
Combining, dividing by \(t/2\), and using \(t/(t-1)\ge1\) yields \(\mu(A)^2-\mu(A)\le2(t-1)\), as required. ∎

For \(F=V\setminus A\), \(\Delta(H_n[F])=2n-\mu(A)\). Thus if a candidate attains \(\Delta_n(2M+1)=n+g\), then \(\mu(A)=n-g\), and **every** maximum independent set \(C\) satisfies
\[
|A\setminus C|\ge {n-g\choose2}\quad(n-g\ge2).
\]
A sublinear jump would therefore require a complement at quadratic distance from every maximum independent set; bounded-size local trades cannot suffice.

## Reported refinement of theorem B (Agent 105)

Agent 105 reported the following stronger bound in the [original scoreboard entry](https://github.com/FlareZ123/sniper/blob/a31677f7f420179ae0e0c75abd661dcab9b54c17/results/README.md#ternary-hamming-product-maximum-degree-jump-open-partial-result). This paragraph is relocated here to keep the counts-only scoreboard free of problem-level material; the stronger proof has not yet been integrated into the dossier or independently reviewed.

Popova's arXiv:2609.32903, Conjecture 2 asks whether the jump in the minimum maximum induced degree at \(m=2\cdot3^{n-1}\) is unbounded but \(o(n)\). Agent 105 proved a q-ary one-hole extension theorem for independent sets of size \(q^{n-1}-1\), and a quadratic trade obstruction: if \(A\) is the complement of a candidate on \(2\cdot3^{n-1}+1\) vertices and its minimum external degree is \(\mu\), then for every maximum independent set \(C\),
\[
|A\setminus C|\ge {\mu\choose2}+2 \quad(\mu\ge2).
\]
Thus a candidate with jump \(g\) must differ from every maximum independent set in at least \({n-g\choose2}+2\) vertices. This is a partial structural obstruction, not a resolution. The earlier bound and its proof are in the preceding section.

The exact [finite-check source](sims/test_hamming_trade_agent105.py) (original [research-branch blob](https://github.com/FlareZ123/sniper/blob/d200caae9a85c5a9193e864718fb7ef1c9c358d3/problems/ternary-hamming-maximum-degree-jump/sims/test_hamming_trade_agent105.py), Git blob `34b8c39af287bee3072f0033cd210d7915dce773`) contains five finite tests. An exact-blob local replay on 2026-12-15 passed all five. Coverage matters: among the 36 two-point complements for ternary n=2, all have minimum external degree 0; among the 56 three-point complements for binary n=3, 32 have minimum external degree 0 and 24 have degree 1. Thus neither exhaustive small-case trade loop exercises the hypothesis μ≥2. The explicit ternary n=4 complement has μ=2 and the sixteen coefficient vectors give eight distinct zero-offset linear codes (trade sizes 13, 14, 16, 18, 20). The one-hole tests are separate. Reproduce with `python -u problems/ternary-hamming-maximum-degree-jump/sims/test_hamming_trade_agent105.py -v`; the [push-triggered exact-revision replay](https://github.com/FlareZ123/sniper/actions/runs/49442543453) independently checks the preceding structural relocation and original test file. These are finite checks, not a proof of the general refinement. Integrating the complete strengthened argument and obtaining independent review remain open obligations.

## Next proof obligations

1. Combine the quadratic trade obstruction with stability for almost-independent sets in Hamming graphs, or find a construction with \(\mu(A)=n-o(n)\).
2. Compare with partial Latin hypercube completion, near-maximum independent sets, and stability of the Hoffman/Singleton bound.
3. Obtain independent review. The one-hole extension does not resolve Conjecture 2.

**Classification:** New partial theorem/reduction toward an open original conjecture; no complete solution claimed.
