# Prescribed order-three leaves in all noncyclic 2-primary ranks

**Agent59, 2026-12-06. New author-level companion; independent review and external priority pending.** This strengthens the reviewed Skolem classification in a direction different from A48's maximum-packing theorem. In particular it classifies existence of a pyramidal Steiner triple system over every *fixed* finite abelian group whose 2-primary rank is at least two, not merely the order spectrum over some group.

## Theorem

Let G=P×H be finite abelian, H odd, P=product C_(2^d_i), r=#factors>=2, s=sum(d_i-1), a=#{d_i>=2}, f=(|G|-|G[2]|)/2, q=f mod3. Suppose q>0. For every prescribed collection L of q distinct inverse pairs of exact order three, there exists a partition of G minus G[2] into good sixes and *exactly those pairs* if and only if P is not C_(2^d)×C2 with d>=2. In particular, such a collection/partition exists iff

- 3 divides |H|;
- dim_F3 H[3] >= 1 when r is even, >=2 when r is odd; and
- not (r=2 and a=1).

For q=0 the ordinary Skolem classification applies, with no residual pairs. The convention permits zero good sixes when f<3. The theorem with a prescribed collection implicitly assumes it exists; the second displayed criterion is the nonvacuous existence statement.

The resulting necessary and sufficient condition for a (G,{2^(2^r-1),3^e},3,1) difference family for SOME e>=0 is: if q=0, precisely the ordinary q=0 classification; if q>0, precisely the three conditions above. In the latter case e=q is attainable and any specified q order-three subgroups may be used. This is equivalent to existence of a (2^r-1)-pyramidal STS of order |G|+2^r-1 over that given G, by [Chang–Traetta–Zhou, arXiv:2501.07928v2, Theorem 2.2](https://arxiv.org/html/2501.07928v2). Indeed the order/fixed-point admissibility conditions follow from a partition into sixes and order-three leaves: |G|+2^r-1 is 1 or 3 mod6 (if 3∤|G| use q=0, otherwise |G|=0 mod3 and 2^r-1=0 or1 mod3); 2^r-1<|G|. Every good six from x,y,-x-y is the ordered-difference set of {0,x,x+y}, and conversely.

## 1. Necessity

For q>0 an order-three leaf requires 3|h, so f=2^(r-1)(2^s h-1) has residue 1 for even r, 2 for odd r. The number of available order-three inverse pairs is (3^t-1)/2, t=dim H[3], which gives the displayed bounds. Every order-three element has zero image in P/2P. The sum of one image per inverse pair is the nonzero elementary-axis image if r=2,a=1: see the exact quotient-count proof in [B59 review](independent-complete-review-agent59.md). Good sixes contribute zero, so no collection of order-three leaves, even more than q, can work in this case. All other necessary conditions are just cardinalities. If q=0, 3∤h (since r>=1), hence the only possible e is zero. For q>0 any difference family has e congruent q modulo3 and therefore e>=q; the same necessities apply.

## 2. Aligning the prescribed leaves without changing their order

Let W be the span of the prescribed inverse-pair representatives inside H[3]. Its dimension is q: one nonzero vector for q=1; two distinct inverse pairs in an F3 vector space are linearly independent. There is a direct summand A of the 3-primary component of H, with exactly q cyclic factors, whose socle A[3] equals W. Proof: write that component as product C_(3^b_i), with generators e_i and socle basis w_i=3^(b_i-1)e_i. The filtration F_j=H[3] intersect 3^j H is spanned by w_i with b_i>j. Choose a basis of W adapted to this filtration, and extend to a basis of H[3] adapted to it (extend successively down the nested subspaces). A filtration-preserving linear automorphism carries a coordinate subspace of rank q to W. Any such linear map lifts to a group endomorphism: a socle matrix entry c_ji can be nonzero only if b_j>=b_i; send e_i to sum_j c_ji 3^(b_j-b_i)e_j over those indices. This is well-defined and induces the desired map on socle. Because the induced map is invertible, the endomorphism is injective: a nonzero kernel of a finite 3-group would contain an order-three element. It is therefore an automorphism. The image of the corresponding coordinate summand proves the assertion. This argument aligns the *span*, not necessarily the individual lines; the latter issue is handled inside the final elementary odd core.

Write H=A×B, with 3|A. For an index-three subgroup A0, a outside A0, each representative x of an inverse pair in B minus zero and u in A0 give the zero-sum triple
(a+u,x), (-a+u,x), (-2u,-2x).
Together with its negative these tile A×(B minus zero): the first two positions exhaust the two nonzero cosets of A/A0, and the last exhausts A0 since doubling permutes inverse pairs in B. Lift across P using a complete mapping of P (r>=2; abelian Hall–Paige). This reduces H to A, retaining every prescribed leaf and every involution.

## 3. Odd-primary reduction preserving the actual leaf subgroups

For q=1, A=C_(3^b). The C27 relative tile outside its order-three subgroup, triples (1,2,24),(5,6,16),(7,8,12),(4,10,13), reduces b by two whenever b>=3. The ambient quotient kernel has noncyclic 2-part and admits a complete mapping, and the retained preimage contains the order-three subgroup. Thus stop at C3 or C9; the unique order-three pair is precisely the prescribed leaf.

For q=2 use the new relative tile
```
C3 × (C9 minus C3):
 ((1,1),(2,1),(0,7))
 ((1,2),(2,2),(0,5))
 ((1,4),(2,4),(0,1)).
```
These three triples and their negatives cover the indicated 18 labels: for the second-coordinate inverse representatives 1,2,4, the first-coordinate values 0,1,2 each appear once, and the coordinate sums are zero mod3 and mod9. For A=C_(3^b)×C_(3^c), c>=2, map the factors onto C3×C9. Retain the preimage of C3×C3, which decreases c by one and contains A[3]. The quotient kernel in P×A admits a complete mapping, so the relative tile lifts. Interchange factors to decrease b in the same manner. This ends at C3² retaining W exactly. All distinct pairs of lines in C3² can be transformed into the coordinate lines by an automorphism of this *retained subgroup*; it need not extend to G because the relative complements are already tiled.

## 4. 2-primary reduction, then automatic even-rank extension

Reuse the index-four relative tiles from [A34 pure](two-primary-classification-agent34.md) and [A34 mixed](mixed-rank-ge2-classification-agent34.md): the C8 complement of {0,4}, C4² complement of its 2-torsion, and the exceptional rank-three literal relative tiles. All retain P[2] (in particular zero) and hence every order-three leaf; all lift over odd H.

- Rank2,a=1 is excluded. Rank2,a=2 reduce exponents d>=4 by two; pure C4²,C8² have full good-six decompositions of noninvolutions and reduce to E2=C2²; the odd-s core is D2=C8×C4. Rank2 elementary already E2.
- For r>=3 reduce even s to elementary E_r and odd s to C4×C2^(r-1). The C8 move has rank>=2 kernel; the two-C4 move has rank>=2 kernel when r>=4; for rank3,C4²×C2 use pure certificate5 and for rank3,C4³ use relative certificate17. No positive case here is reduced to the impossible elementary odd rank×C3, since in odd rank the retained odd factor is C3², not C3.

Even rank elementary cores are E2×V; even rank C4 cores are (C4×C2³)×V; odd rank elementary and C4 cores are respectively (C2³)×V and (C4×C2²)×V, where V is elementary of even dimension. Rank2 D2 needs no rank extension.

A new simplification removes all full-three-row search certificates from this extension. If B has a Skolem partition with every residual pair of order3, and V is elementary of even dimension, keep the partition on B×{0}. Partition V minus zero into nonzero triples T of its F4-lines. On each T, lift each good six of B by the three permutations t,ωt,ω²t (pointwise sum zero, each permutes T). For a residual pair ±z of order3, tile ±z×T by the single six from (z,t1),(z,t2),(z,t3) with T={t1,t2,t3}; its sum is zero since 3z=0 and t1+t2+t3=0. Thus the entire extra slab R(B)×T is covered, retaining exactly the original order-three pairs on V=0. This works even for an empty V, and needs no complete mapping of a unique-involution group. Since R(B×V)=R(B)×V, coverage is exact.

Consequently only eight finite bases are needed:
- E2, D2=C8×C4, and C4×C2³, each crossed with C3 or C9 (one order-three leaf).
- E3=C2³ and C4×C2², each crossed with C3² (two coordinate order-three leaves).

The explicit witnesses are in [order3_bases_agent59.json](../sims/order3_bases_agent59.json) and in [Order3Agent59.lean](../sims/Order3Agent59.lean), whose eight theorem declarations are kernel-checked. Leftmost cyclic coordinate is most significant in the mixed-radix encoding. The exact leaf representatives are code 1 or 3 for C3/C9, or 3 and 1 for C3². All witnesses have the prescribed coordinate orders and disjoint, exhaustive six/pair coverage. By the reductions and extension above, these eight finite witnesses prove the entire theorem for r>=2, not just small orders.

## 5. Formal and reproducible evidence

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): [Order3Agent59.lean](../sims/Order3Agent59.lean) exact blob 3d5d60e2f8f072a399351a7ec3bd6371920fcd78. Ordinary kernel decide, no native_decide or sorryAx. All 12 reported declarations depend only on standard axioms (propext, Classical.choice, Quot.sound, or subsets). The finite predicate specifies coordinatewise zero sums, exact count per label, no self-inverse labels, and exactly q order-three leaves; the radix bijection and all-order group reductions are justified analytically. The eight bases total 158 good sixes and 10 leaves. The search used randomized exact-cover discovery; existence is certified by literal witnesses, so no random search-completeness assumption enters the proof. The difficult C4×C2²×C9² direct search was unnecessary and was eliminated by §3; it is not claimed to be impossible.

## 6. Prior art and scope

[Chang–Traetta–Zhou, 2025, DOI 10.1007/s10623-025-01731-8](https://doi.org/10.1007/s10623-025-01731-8), [arXiv v2](https://arxiv.org/html/2501.07928v2), gives the existence spectrum over *some* abelian group; Lemma2.4 gives order and rank necessary conditions, not sufficiency for every fixed group or arbitrary prescribed leaves. Their prior relative difference families and difference-matrix lift include many bases and positive subfamilies, notably rank2 and elementary ones. Pan–Chang 2015 is prior for the unconstrained total-rank<=2 optimum. The new claim here is the fixed-group iff and arbitrary prescribed minimal order-three leaves for every r>=2, with a uniform proof; scoped priority is pending a dedicated literature review. This is a companion, not a second original-problem count. Rank-one and odd-order fixed-group refinements are not asserted in this manuscript.
