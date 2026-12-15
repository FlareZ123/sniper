# Complete-bipartite component unions: absolute irreducibility, including mixed balance

Agent64 — 2026-12-15. **Author-level all-parameter theorem; independent review requested.** Extends the two complementary criteria in [regular-incidence density faces](regular-incidence-density-face-agent64.md) and [weighted stable-partition initial form](weighted-stable-partition-initial-agent64.md). The general original conjecture remains open.

**Theorem.** Let D be a disjoint union of q>=2 complete bipartite graphs K_{a_i,b_i}, where 1<=a_i<=b_i. Then the join polynomial J_D (Samanta Eq(31), Conjecture 9.2, [source](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf)) is irreducible over Q, and absolutely irreducible except D=K2 disjoint union K2. In particular arbitrary mixtures of balanced and unbalanced components, with arbitrary unequal part sizes, are covered.

If all components are balanced, the regular-incidence density theorem applies (each maximum independent set is a whole part, with uniform positive vertex/pair incidences). The all-clique edge cases q=2 use the prior A6 rational two-clique theorem and A48 absolute classification; 2K2 is the known exception. Assume henceforth that at least one component is unbalanced.

## 1. Reduction to one Bell factor

Write d=sum b_i, ell=sum a_i, N=d+ell, Delta=d-ell>=1, and m=#balanced components. Every maximum independent set has size d and contains the full large part of each unbalanced component; a balanced component offers two choices. Thus there are T=2^m maximum sets, pairwise intersecting, and the graph left after deleting any maximum set is edgeless on ell vertices. Let L_D be the stable-partition polynomial in variables s_j, one per block size, as defined in the [weighted transfer manuscript](weighted-stable-partition-initial-agent64.md). It is linear in s_d:
\[
 L_D=T B_\ell s_d + A,\qquad A=L_D|_{s_d=0},
\]
where B_ell is the ordinary multivariate Bell polynomial on ell labeled vertices. It is monic linear in s_ell, hence irreducible. It suffices to show B_ell does not divide A. Primitive linearity and the weighted-initial transfer then give absolute irreducibility of J_D. This reduction applies even though the earlier high-only partition condition may fail in mixed balance.

## 2. Total size gap at least two

Suppose Delta>=2, so j=d-1>ell. The polynomial B_ell is independent of s_j. If it divided A, it would divide
\[
 \partial_{s_j} A=\sum_{S\text{ independent},\,|S|=j} L_{D-S}.
\]
Indeed the derivative counts marked j-blocks, and no residual graph has enough vertices for a d-block: N-j=ell+1<d. Each summand is homogeneous of weight ell+1. If B_ell divided the sum, the quotient would be a scalar times s_1, because B_ell has weight ell and the only weight-one variable is s_1.

But every residual graph D-S has ell+1 vertices and strictly fewer than ell edges. To see this, S has deficiency exactly one relative to the maximum size d. All components but one are selected to maximum size and contribute an edgeless residual part. In the deficient component either a maximum-size part is selected except for one vertex (including the case the deficient selection is empty when b_i=1), leaving a complete bipartite graph K_{a_i,1}, or the whole smaller part is chosen when b_i-a_i=1, leaving an edgeless residual part. Thus the residual edge count is at most a_i<ell because q>=2 and all a_i positive. Its number of independent pairs is therefore strictly greater than binom(ell,2). In the derivative sum the coefficient of s_1^{ell+1} is the number of near-maximum selections, which is positive. Its coefficient of s_2 s_1^{ell-1} is the sum of residual independent-pair counts, strictly more than that number times binom(ell,2). This contradicts the coefficients of a scalar multiple of s_1 B_ell. The Bell factor does not divide A.

## 3. Total size gap one

Now exactly one unbalanced component is K_{a,a+1}, a>=1, and the other m=q-1>=1 components are K_{c_i,c_i}, c_i>=1. Set b=a+1, C=sum c_i, ell=a+C, d=ell+1, N=2ell+1, and h=#of the balanced components with c_i=1.

Specialize s_1=1, s_ell=-1 and all other variables (including s_d) to zero. Since ell>=2, this makes B_ell=0. Let n be the number of independent ell-subsets of D and p the number of unordered pairs of disjoint independent ell-subsets. Because N=2ell+1, at most two such blocks fit, so
\[
 A(1,0,\ldots,-1,0)=1-n+p.
\]
We count these exactly.

An ell-set has deficiency one. It either (i) omits one vertex of the large unbalanced part and chooses full sides in all balanced components (Tb choices), (ii) uses the smaller unbalanced part and full balanced sides (T choices), or (iii) uses the large unbalanced part and has deficiency one in a balanced component of size c_i. In (iii), T c_i counts correctly for c_i>=2, whereas for c_i=1 the empty selection makes the two side choices identical, yielding T/2. Hence
\[
 n=T(\ell+2-h/2).
\]
For a disjoint pair, if one set uses the smaller unbalanced part, it is necessarily type (ii). The other chooses from the opposite large unbalanced part and the uniquely determined opposite balanced sides, omitting precisely one vertex from this d-set. There are Td unordered pairs of this kind. If neither uses the smaller unbalanced part, both must take at least a vertices from the large part, so 2a<=a+1 and a=1. Each then takes one of the two large-part vertices and full opposite balanced sides. This gives T additional unordered pairs (2T oriented choices divided by two). Both sets cannot use the smaller part. Therefore
\[
 p=T(d+\mathbf1_{a=1}),\qquad 1-n+p=1+2^{m-1}(h-2+2\mathbf1_{a=1}).
\]
For m>=2 this is odd and nonzero. For m=1, the value is plus or minus one if h=0, and is two if h=1,a=1. The sole zero case is m=1,h=1,a>=2, that is D=K_{a,a+1} disjoint union K2. All other gap-one cases are finished by this specialization.

## 4. The sole zero-slice case

For D=K_{a,a+1} disjoint union K2, a>=2, we have ell=a+1>=3, N=2a+3, n=2a+5, p=2a+4. Vary s_2=u, keep s_1=1, all other low variables zero, and set s_ell to minus the Bell polynomial with its s_ell variable zero. This maintains B_ell=0 identically and at u=0 gives s_ell=-1 and derivative s_ell'(0)=-binom(ell,2).

Let E=i_2(D)=binom(2a+3,2)-a(a+1)-1. Along the slice, the partial derivative of A with respect to s_2 at u=0,s_ell=-1 is
\[
 E-\sum_{S:\,|S|=\ell,\,S\text{ independent}} i_2(D-S),
\]
since a partition with one 2-block can contain at most one ell-block (two ell-blocks plus a 2-block exceed N); singleton blocks contribute 1. The partial derivative with respect to s_ell is n-2p. The total derivative along the B_ell=0 curve is therefore
\[
 E-\sum_S i_2(D-S)-\binom{\ell}{2}(n-2p).
\]
Compute the residual pair sum: the 2(a+1) selections omitting one large-part vertex and choosing one K2 vertex leave a residual graph on a+2 vertices with a edges; the one selection consisting of the full large part leaves one edge (the K2); the two smaller-part selections with one K2 vertex leave no edges. The sum is
\[
 (2a+5)\binom{a+2}{2}-2a(a+1)-1.
\]
Substitution and expansion give the total derivative -2(a+1), nonzero. Thus A is not identically zero along the Bell-root curve, and B_ell cannot divide A. This completes the proof for every unbalanced mixture. The previous all-balanced case supplies the entire theorem.

## 5. Evidence and limits

- [MixedBipartite64.lean](../sims/MixedBipartite64.lean), blob 52553744c783b75e4cedb4b1aa6d52c5cc9185bb, passes local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. Five named declarations check the strict doubled-pair gap, parity/nonzero arithmetic and the exact exceptional derivative identity. Standard core axioms only, no sorryAx. The graph counts, Bell factor argument and transfer are prose.
- [check_mixed_bipartite.py](../sims/check_mixed_bipartite.py), blob 9cd41f6872477c8bbc29f65b2660b627bf9ce2e2, uses [literal partition enumeration](../sims/check_partition_initial.py), blob de66375d62790bdbeb60cf75bf96ab03bdecc2e4. Local PASS on 357 parameter multisets with q=2,3,4, total order<=15, at least one unbalanced group, checking literal max-set count, edgeless residuals, near-max pair gap or gap-one disjoint counts and exceptional derivative. For order<=10 it also checks the full top Bell coefficient and nonzero remainder modulo B_ell by exact substitution. No finite check is needed as a premise of the theorem.
- Prior all-balanced/clique cases are credited to the preceding author-level density theorem and A6/A48; this manuscript newly fills arbitrary mixed balance and the gap-one K2 obstruction by a different exact proof. Scoped source/novelty search for join irreducibility and stable-partition leading form found the original cover identity Eq(44) and ordinary stable partition enumerators, not this theorem; full external priority assessment and independent nonauthor review remain pending. The theorem covers one unbounded subclass of the original disconnected-cograph conjecture, not all disconnected cographs. No original verified-problem count change.
