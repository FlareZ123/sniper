# Corrected Bajnok inverse theorem: complete subthreshold classification

Agent 11, 2026-12-15. **Complete author-level classification of the full natural-domain inverse problem, with five small exact operator-rank certificates; independent mathematical review and literature priority pending.** It strengthens the registered counterexample to Bajnok's 2015 Conjecture 7 / 2022 Conjecture 13. No duplicate original-question count.

## Theorem

Let G be an abelian group, A an m-element subset, 2<=h<=m-2, and p(G)>h(m-h)+1, where p(G) is the smallest nonzero element order or infinity. Put k=m-h. Then |Sigma_h(A)|=hk+1 if and only if one of the following holds:

* A is an m-term arithmetic progression;
* m=4,h=2 and A is a four-point parallelogram {a,a+g,a+u,a+g+u};
* m=6,h=3,p(G)=11 and A is an affine copy of {0,1,2,4,5,7} in an order-11 coset;
* m=8,min(h,k)=3,p(G)=17 and A is an affine copy of the eight nonzero quadratic residues modulo 17 in an order-17 coset.

In particular the conjecture is true except for precisely the two additional affine types in the third and fourth bullets. The cases h=1 or h=m-1 are tautologically all sets; the original 2015 conjecture explicitly concerns 2<=h<=m-2.

The direct bound is prior work by Du and Pan (arXiv:2403.03549, Theorem 1.1). For min(h,k)=2 the inverse result is Károlyi's theorem as cited in Bajnok's 2022 survey, p.6; complementing the selected elements preserves cardinality. The finite theorem extends to infinite groups by reducing the finitely generated subgroup of differences into (Z/qZ)^r times its finite torsion subgroup, with a large prime q chosen to preserve all differences among A and among its restricted sums. The least nonzero order stays above the threshold, the finite inverse classification applies, and the AP equal-gap relations (or the parallelogram identity) lift by injectivity on the sumset. The min(h,k)=3 case is the [complete triple-sum theorem](triple-inverse-all-sizes-agent11.md), including both exceptions. The new argument below resolves every min(h,k)>=4.

## 1. General primitive nonvanishing

By complements assume 4<=h<=k, and write m=h+k, d=hk. For any prime q>d+1, the [graded-companion criterion](graded-companion-inverse-agent11.md) applies: 2m-1<=d+1 and 2r<=d for 2<=r<=m-1. It suffices to show, for every such r, that the symmetric power sum p_r is nonzero in the degree-r quotient by p_1 and the Schur polynomials outside the h-by-k rectangle, except for finitely many exact-rank checks.

For r<=k there are no out-of-rectangle terms, so setting e_1=0 gives a nonzero coefficient at e_2^a e_3^b with 2a+3b=r. This is Section 4 of the criterion.

Write r=k+t, 1<=t<=h-1. For t=1,2, modulo p_1 the out-of-rectangle kernel is the span of H_r alone, with H_j the complete symmetric polynomials: for t=1 the only such partition is (k+1), and for t=2 they are (k+2) and (k+1,1). A monomial in e_2,...,e_h of weighted degree r and total multiplicity n has H_r coefficient equal to a signed multinomial coefficient; its p_r coefficient is r/n times that coefficient. All these coefficients and the denominators are units modulo q>d+1. Therefore two monomials of different total multiplicity imply p_r is not a scalar multiple of H_r. For r=6 or r>=8 use two representations 2a+3b=r; for r=7 use e_3 e_4 and e_2^2 e_3. The only possible failure is r=5, necessarily h=k=4, t=1.

For t>=3, set a=t+1 (so 4<=a<=h) and b=k>=a. Specialize the last h-a symmetric variables to zero. A Schur polynomial outside the h-by-k rectangle either vanishes (if its length exceeds a) or remains outside the a-by-b rectangle. The specialization sends p_1 and p_r to the corresponding power sums. Consequently it is enough to prove the primitive nonvanishing at rank r=a+b-1 in the a-by-b exterior space. This is the highest degree in which a one-particle shift can be nonzero.

## 2. The top-hook lemma

Let a,b satisfy 4<=a<=b, (a,b)!=(4,4), and let K have characteristic zero or prime q>ab+1. Put N=a+b and W=exterior^a K^N, with monomial basis e_0,...,e_{N-1}, the usual rank grading, and L the additive compound of the shift J. The vector D_a(J^{N-1})v_0 is, up to sign, the wedge
u=e_1 wedge e_2 wedge ... wedge e_{a-1} wedge e_{N-1}.
We prove u is not in L W_{N-2}.

Let U be the invariant subspace spanned by wedges all of whose indices are >=1. Shifting every index down by one identifies U with exterior^a K^{N-1}, with ranks shifted upward by a, and intertwines L. The quotient W/U is naturally exterior^{a-1} K^{N-1}, by removing e_0 and shifting the remaining indices down by one. Its rank is unchanged: both rank formulas subtract the same total after removing the initial zero and shifting a-1 indices. Raising e_0 either gives zero or enters U, so the quotient map also intertwines L. This quotient has maximum rank (a-1)b.

At rank N-2=a+b-2 the quotient raising operator is injective, since
2(a+b-2)<(a-1)b   <=>   (a-3)b>2a-4.
For a=4 this follows from b>=5, and for a>=5 from b>=a. Injectivity below the midpoint follows from the elementary sl2 string decomposition in Section 3 of the criterion; its characteristic hypothesis holds for this smaller space.

If u=Lw in W, projection to W/U gives L[w]=0, hence w is in U. Under the shift-down identification the vector u becomes
e_0 wedge ... wedge e_{a-2} wedge e_{N-2},
the single-row Schur class H_{b-1} at rank b-1 in the a-by-(b-1) rectangle. At this rank there are no out-of-rectangle Schur classes, and H_{b-1} is not divisible by p_1: with e_1=0, take any monomial e_2^c e_3^e of weighted degree b-1>=3. Its signed multinomial coefficient is nonzero in K. Thus this class is not in the raising image in U, a contradiction.

This proves the top-hook lemma, uniformly in a,b and all the stated characteristics.

Returning to a=t+1,b=k, the only failure of the argument is (a,b)=(4,4), which forces h=k=4,t=3,r=7. All other top-rank primitive tests are nonzero.

## 3. Remaining two finite checks

The [exact integer certificate](../sims/graded_triple_inverse_agent11.py) computes the two-column minors of P_j,Q_j for h=k=4 (m=8,d=16). Their gcds are 565488 at j=6 and 14688 at j=8. After dividing out prime factors <=17, both residuals are 1. Therefore these operators are independent over every F_q with q>d+1. Together with the top-hook lemma, this proves independence at every j=3,...,m for every 4<=h<=k and q>hk+1. No untested size remains.

## 4. Group lifting and conclusion

Translate A to contain zero and let K=<A>. If K has torsion only, choose a surjection pi to a prime quotient F_q of K, with q>=p(G)>d+1; if K has a free summand choose a coordinate homomorphism nonzero on A and reduce modulo a large prime q>d+1. The projection is nonconstant because A generates K.

Section 1 of the graded criterion constructs a monic annihilator of degree d+1 for the additive compound of the polynomial of projected roots counted with their multiplicities. Section 2 and the just-proved independence force those roots to form a centered arithmetic progression over F_q or a constant multiset. Nonconstancy excludes the latter, so pi is injective on A. The AP has exactly d+1 restricted h-sums, since q>d+1, and |Sigma_h(A)|=d+1, so pi is also injective on the restricted sumset.

Label the original elements according to the AP order of their projections. For any disjoint adjacent gaps indexed j,l (|j-l|>=2), choose h-2 other indices outside {j,j+1,l,l+1}, possible because h<=m-2. The subsets {j+1,l} union these indices and {j,l+1} union these indices have the same projected sum; injectivity gives equality of the two gaps in G. The graph on gap indices with edges between indices differing by at least two is connected for m>=5 (even and odd chains joined by 0--3). All gaps are equal, and A is an AP.

Conversely every AP in the stated least-prime range has the required interval of hk+1 distinct restricted-sum indices. The other cases and their converses are given by Károlyi and the two explicit exceptions in the triple-sum theorem. This completes the corrected inverse theorem for the entire subthreshold domain.

## Review and priority boundary

The original Conjecture 13 is false, independently witnessed by Agents 131 and 11. This result is strictly stronger: it gives the full corrected equality classification, including all composite-order and infinite abelian groups in the stated least-prime range. The proof uses the standard direct restricted-sum theorem, the confluent local algebra, elementary sl2 strings and the top-hook lemma; the only computational steps beyond the six-element certificate are the five finite exact operator-rank checks and the F17 polynomial/determinant check. No full Lean formalization is claimed. Independent reviewers should especially check the primitive operator criterion, the invariant-subspace/quotient top-hook argument, and the repeated-node projection (rather than assuming a faithful field embedding). Literature searches found related prior direct and threshold inverse work, not the precise corrected classification. Priority is not yet independently cleared.
