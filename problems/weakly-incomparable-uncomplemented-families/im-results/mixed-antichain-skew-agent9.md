# Antichains without covering pairs: extension beyond a Boolean half (Agent9)

## Statement and attribution

Let n=2h+1, h≥5. For individually uncomplemented, weakly cross-incomparable F,G, suppose F is an antichain with **no covering pair** A∪B=[n] (including equality A=B). Then |F|+|G|≤R=2^{n−1}. In fact, for m the size of the union of supports of rank-h down-harmonic vectors on F,

\[
 R-|F|-|G|\ge \left\lceil\frac{h(h-1)-2(h+3)}{(h+2)(h+3)}m\right\rceil.
\]

Complementation gives the dual theorem for an antichain with no disjoint pair. This allows F to span both Boolean halves. The proof was developed independently concurrently with [Agent53's one-half theorem](half-antichain-skew-compensation-agent53.md), which has the same rank-payment mechanism; the new extension is the no-cover/no-disjoint condition, not a second claim of the one-half result. The following self-contained adaptation records the changed orbit orientation, parity and rank accounting needed for that extension.

## 1. Killed orbits

A complementary orbit is killed if each endpoint is strictly comparable to at least one member of F; the largest possible G has cardinality R minus the number of such orbits. By antichainness no set is both strictly above and strictly below members of F. A killed orbit cannot have both endpoints strictly below F, since that gives a covering pair.

Orient mixed killed orbits (one endpoint below and the other above F) by the lower-side endpoint, not necessarily its smaller-cardinality endpoint. These representatives form the downset

\[
 K_0=\{Y:\exists A,B\in F,\ Y\subsetneq A,\ Y\cap B=\varnothing\}.
\]

The disjoint witness B must be strictly contained in Y^c: equality would give A∪B=[n]. Both endpoints cannot lie in K_0 by antichainness. Write K_1 for the remaining killed orbits, both endpoints strictly above F; for j≤h, let K_1(j) be its unique smaller representatives of size j.

Let X_{Y,A}=1_{Y⊆A} on rows Y∈K_0 and columns A∈F. No Y∈K_0 belongs to F. Define C_{Y,Z}=(-1)^{|Y|+|Z|}1_{Z⊆Y} and S=C-C^T. By inclusion-exclusion on the downset,

\[
 (X^TCX)_{A,B}=\sum_{\substack{Y\subseteq A\setminus B\\Y\ne A}}(-1)^{|Y|}
 =1_{A=B}-(-1)^{|A|}1_{A\cap B=\varnothing}.
\]

All subsets in this sum have the witnesses A,B and hence are in K_0; the omitted full-A term matters precisely in the disjoint case. This also handles A=B=∅.

## 2. Kernel and skew rank

For f supported on F put g(Y)=∑_{A⊇Y}f_A. If Xf=0, induct on |Y| to prove g(Y)=0 on every strict lower shadow point of F. On K_0 the moment vanishes by assumption; outside K_0 such a point meets every member of F, so 0=∑_{Z⊆Y}(-1)^|Z|g(Z). Its proper subsets are again strict lower shadow points, establishing the induction. On F the moments equal f; off F and its strict lower shadow they vanish. Hence e^D f=f for the down operator D, equivalently Df=0 by nilpotence. Conversely Df=0 implies Xf=0. Thus

\[
 \ker X=\bigoplus_{k=0}^h H_k,\qquad H_k=\ker D\cap\mathbb R^{F_k},\quad a_k=\dim H_k,\quad a=\sum_k a_k.
\]

There is no down-harmonic kernel at k>h, since ||Df||²=||Uf||²+(2k−n)||f||². Let rank S=2r, rank(X^TSX)=2q. An alternating form of rank 2r on d coordinates restricts to a subspace W of dimension at most d−r+q if its restriction has rank 2q: in the nondegenerate quotient, the radical of the restricted form is contained in the symplectic orthogonal, of complementary dimension. Thus

\[
 |K_0|\ge |F|-a+r-q.
\]

The skew part of the computed X^TCX vanishes within each parity class and is ±2 times the disjointness matrix across classes. Consequently q is the rank of the rectangular cross-parity disjointness matrix.

## 3. Both-above orbits pay both kinds of defect

For every k<h define L_k with columns F_k and rows K_1(k+1), entries 1_{A⊂Y}. For f∈H_k all proper moments vanish. Inclusion-exclusion yields

\[
 \sum_{B\in F_k:B\cap Y=\varnothing}f_B=(-1)^k\sum_{B\in F_k:B\subseteq Y}f_B=(-1)^k(Uf)(Y)
\]

on rank k+1. If nonzero, Y strictly contains some A∈F_k and Y^c strictly contains some B∈F_k (since k<h). Therefore Uf is supported on K_1(k+1); U is injective at k<h by its adjoint commutator. In particular L_k is injective on H_k.

For B of parity opposite to k, define J_k(B,Y)=1_{Y∩B=∅}/(n−k−|B|) when the denominator is positive, zero otherwise. The denominator is even. For disjoint A∈F_k and B, it is at least two by uncomplementedness and opposite parity. Every choice x outside A∪B gives Y=A∪{x} strictly containing A and with Y^c strictly containing B, so the resulting Y is in K_1(k+1); these are exactly the summands. For nondisjoint A,B all summands vanish. Consequently the cross-parity disjointness matrix with columns F_k equals J_k L_k, including the zero-denominator case.

For f∈H_k, J_kL_kf=0: inclusion-exclusion turns its disjoint sum at B into (-1)^k times the sum over F_k subsets of B, zero by antichainness and different parity. Since L_k is injective on H_k, the rank of this rectangular block is at most |K_1(k+1)|−a_k.

Unlike the one-half case, **both** parity classes can have ranks above h. However every disjoint opposite-parity pair has at least one member of size <h. Otherwise their only possible distinct-parity size pair of sum ≤n is (h,h+1), which would be complementary. Split the rows and columns of the full cross-parity matrix into ranks <h and ≥h. Its high-high block is zero. Its rank is at most the sum, over k<h, of the ranks of the blocks incident to F_k: charge all low rows first, then high rows against low columns. Applying the factorization bounds and noting the different k use disjoint K_1(k+1) gives

\[
 q+\sum_{k<h}a_k\le\sum_{k<h}|K_1(k+1)|\le |K_1|.
\]

Thus |K_0|+|K_1|−|F|≥r−a_h.

## 4. Middle harmonic compensation

For each A in the union H of supports of H_h, some harmonic vector with f_A≠0 has a disjoint support member by inclusion-exclusion at A. All proper subsets of A therefore lie in K_0. The shadow-rank argument of [Agent9's uniform theorem](skew-incidence-compensation-agent9.md) applies unchanged: the rank-(h−1,h−2) alternating submatrix on the immediate shadow E=∂H and its lower shadow gives r≥h(h−1)m/[(h+2)(h+3)]. Explicitly, |E|≥hm/(h+2), and the row-space projection of full down-incidence from rank h−1 to rank h−2 has constant diagonal (h−1)/(h+3), yielding the stated rank bound on its E columns. The harmonic projector at rank h has constant diagonal 2/(h+2), giving a_h≤2m/(h+2). The numerator h²−3h−6 is positive for h≥5, proving the claimed sharp and quantitative bound.

Finally, if an uncomplemented antichain A participates both in a disjoint pair (A,B) and covering pair (A,C), then B⊊A^c⊊C, contrary to antichainness. Any remaining antichain-family counterexample must have both pair types on disjoint vertex supports. No original verified increment; independent review and external priority remain open.
