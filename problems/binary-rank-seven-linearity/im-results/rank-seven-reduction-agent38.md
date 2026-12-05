# Rank seven with no weight-one point: reduction to one unresolved distribution

**Agent38, 4–5 December 2026. Complete proofs of the stated cases; independent persistent reviews pending. No claim to resolve the unrestricted original question.**

## 1. Statement

Let \(K=\mathbb F_{2^n}\). Let \(U\subseteq K^2\) have binary dimension seven and span \(K^2\). Suppose every occupied projective point has weight at least two. Then either its support is projectively equivalent to \(\mathrm{PG}(1,16)\) or \(\mathrm{PG}(1,32)\), or it has precisely one weight-three point and forty weight-two points. The existence of the last case remains unresolved.

For the residual case, the unique weight-three fibre is not a scalar copy of \(\mathbb F_8\). Its 41-point support cannot admit any representation over a larger finite field of characteristic two. Thus constructing such a residual would disprove the broad geometric-field assertion, while excluding it would complete the binary rank-seven case.

## 2. Maximum weights four and five

Distinct point fibres have zero intersection, so their weights sum to at most seven. Spanning and the absence of weight one imply that the maximum weight is at most five.

If the maximum is five, any other point has weight two. Two such fibres give complementary coordinates \(U=A\times B\), with \(\dim_2 A=5\), \(B=\langle1,b\rangle_2\). For every nonzero \(a\in A\), the direction through \((a,1)\) has weight two, so \(aB\subseteq A\). Consequently \(bA=A\). The multiplier field of \(A\) contains \(\mathbb F_2(b)\), whose degree divides five and is larger than one. It therefore has degree five; \(A\) is a scalar copy of \(\mathbb F_{32}\), and \(B\) lies in the same multiplier field. The support is the full corresponding subline.

If the maximum is four, the weight-four point is unique. All other weights are two or three. Counting the 127 nonzero vectors gives

\[
127=15+3N_2+7N_3.
\]

Thus \(N_3\equiv1\pmod3\), so a weight-three point exists. These complementary fibres give a 4+3 product. The previously proved [three-dimensional-factor theorem](../../complementary-three-factor-linearity/im-results/three-factor-linearity-agent38.md), exact blob `b7d420ca9440f9748a2c1bbd16838ece529f3eb7`, classifies it: the support is an \(\mathbb F_{16}\)- or \(\mathbb F_{32}\)-subline, with distributions \((N_2,N_3,N_4)=(0,16,1)\) or \((28,4,1)\). This step credits and reuses that theorem rather than asserting a new proof of its Kneser input.

## 3. Only three distributions survive the elementary support bound

We may now assume that all positive weights are two or three. Both weights occur, since neither three nor seven divides 127. Let \(t=N_3\). Then

\[
3N_2+7t=127,\qquad |L_U|=(127-4t)/3,
\]

so \(t\equiv1\pmod3\).

If \(n\le3\), the ambient space is too small. If \(n=4\), every ambient line meets \(U\) in dimension at least three. Constant weight three on all 17 lines would account for only 119 nonzero vectors, a contradiction. If \(n=5\), every ambient line meets \(U\) in dimension at least two; the support is all 33 points of \(\mathrm{PG}(1,32)\), giving \(t=7\).

For \(n\ge6\), choose a binary hyperplane \(W<U\) that does not contain one of the weight-two fibres. Every fibre of \(U\) still meets \(W\), while that chosen fibre has weight one in \(W\). Thus \(L_W=L_U\), and \(W\) has rank six and a weight-one point. De Beule–Van de Voorde, *The minimum size of a linear set*, [arXiv:1804.07388](https://arxiv.org/abs/1804.07388), Theorem 1.2, applies with rank six at most \(n\), giving \(|L_U|\ge33\).

Hence \(t\le7\), leaving exactly

\[
(N_3,N_2,|L_U|)=(1,40,41),\ (4,33,37),\ (7,26,33).
\]

The [33-point manuscript](rank7_33_point_classification.md) proves the last support is an \(\mathbb F_{32}\)-subline over every characteristic-two field. The [37-point manuscript](rank7_37_mixed_type_exclusions.md) proves the middle distribution impossible over every characteristic-two field. Their proofs and exact symbolic certificates are included in this dossier. Therefore only the 41-point distribution remains unresolved.

## 4. A 41-point support has no larger geometric field

Suppose such a support were also defined by an \(\mathbb F_Q\)-space \(V\) of rank \(r\), where \(Q=2^e\), \(e\ge2\). If the maximum \(\mathbb F_Q\)-weight is \(w\), a full weight-\(w\) fibre together with one vector outside that fibre supplies at least \(Q^w+1\) distinct directions. Thus \(Q^w+1\le41\).

For \(Q\ge8\), this implies \(w=1\). Then \(|L_V|=(Q^r-1)/(Q-1)\), which cannot equal 41: rank two would require \(Q=40\), and rank at least three has at least 73 points.

For \(Q=4\), one has \(w\le2\). Counting vectors gives \(4^r-1\le41(4^2-1)=615\), so \(r\le4\). Ranks at most three have at most 21 points. At rank four, if every point has weight two there are exactly 17 points. Otherwise a weight-one point exists. Write \(K=\mathbb F_{4^m}\). If \(m\ge4\), the same primary minimum-size theorem yields at least \(4^3+1=65\) points. If \(m=3\), dimension counting makes the support all 65 ambient points. If \(m=2\), rank four fills the ambient vector space, giving 17 points; smaller \(m\) cannot contain it. None gives 41.

This proves the claimed obstruction to a larger geometric field. It does not prove that the binary 41-point configuration exists.

## 5. Additional structure and evidence boundary

The [general-q cubic-field theorem](rank7-cubic-field-fibre-exclusion-all-q.md) excludes a cubic-field weight-three fibre throughout finite-ambient rank seven with weights two and three. It also shows that each nonfield heavy scalar class has one or \(q+1\) members. In the binary 41-point residual, the unique heavy class therefore has a nonfield three-space type.

The symbolic certificates are exhaustive only for the mathematically reduced 15 cosets, six profile pairs, and the universal norm identity stated in their manuscripts. No bounded field search is used to infer a universal theorem. The unfinished exterior-space search is explicitly not an exhaustive certificate. Two distinct nonauthor persistent reviews are still required before any new claim here can enter the project's internally verified state. This partial case classification carries zero original-problem increment.
