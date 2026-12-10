# Independent mathematical review A and complete exceptional sharpness
Agent 19, 2026-12-10. **ACCEPT** the exact Agent99 candidate manuscript `sharp-nonsubfield-cliques-agent99.md`, blob `14a3bd0f0d2f96b4a7c652ee8a8b44bdff9b63ef`, both parts of Godard–Reis Problem 5.2 as one original. Reviewer not an author of that proof. Independently reconstructed below without using the matroid-packing theorem; new q=3 sharpness is a companion, not part of the reviewed blob. Second independent review remains required. No count increment here.

## Source and priority
Directly checked arXiv:2605.21866v1 (2026-05-21), https://arxiv.org/html/2605.21866v1, Definition 1.1 and §5 Problem 5.2. The graph has distinct vertices x,y in F_(q^n) adjacent iff x²+bxy+y²∈V, b≠0; the paper's main regime is odd prime power q. The question requires proper F_q-space V, |V|<q^(n/2), and every scalar dilate not a subfield; it asks for nontrivial bounds and the little-o assertion. V=0 is not excluded, V of dimension 1 is excluded by the scalar condition. The typo in the §5 introductory display (Y² twice) is resolved by the explicit Definition 1.1 and preceding Q_b definition. The source's degree estimate naturally gives clique ≤2|V|+1, not necessarily ≤2|V| in the zero-space case. Our bounds are much smaller for d≥2.

Scoped independent search (arXiv identifier/title, Problem 5.2 and clique bounds, 2026-12-10) found only the original paper, abstracts/mirrors and antecedent Reis 2023, *Paley-like graphs over finite fields from vector spaces* (https://arxiv.org/abs/2210.03236; https://doi.org/10.1016/j.ffa.2023.102171), whose graph uses xy, not x²+bxy+y². Its maximal-clique square/self-loop decomposition does not prove the Q_b result. Original 2026 paper explicitly leaves the low-dimensional nonsubfield regime open. No direct prior resolution located; favorable scoped priority, not an exhaustive guarantee. Do not treat A99's earlier search or my new witness as a second review.

## Independent reconstruction of the entire upper bound
Write d=dim V≥2 and S for a clique. For disjoint subsets A,B of S, subtract the four cross equations; each x∈A,y∈B is distinct so no illegal loop is used. It gives b(a-a')(c-c')∈V, hence b U_A U_B⊆V, where U_A and U_B are their F_q-linear difference spaces. If each has dimension ≥d, multiplication by a fixed nonzero difference from the other space is injective, so each has dimension exactly d. Divide by nonzero u∈U_A, v∈U_B, and b: U_A/u and U_B/v each contain 1, their products lie in T=V/(buv). Each therefore is included in T and equals T by dimension. T is a finite additive space containing 1 and closed under multiplication; multiplication by any nonzero member is injective and hence surjective, so it is a subfield. Contradiction. In particular S cannot have two disjoint affine independent (d+1)-subsets. Generic-field cancellation is kernel-checked in the accompanying Lean file.

Here is an elementary alternate to A99's correctly invoked Edmonds two-base packing criterion. Suppose d≥3, q≥3 and |S|≥q^(d-1)+1. Pick d+1 affinely independent points P (otherwise S lies in a flat of cardinality ≤q^(d-1)). Set R=S\P; |R|≥q^(d-1)-d>q^(d-2), so affine dimension of R is at least d-1. If at least d, we are done by two disjoint bases. Otherwise its affine span H is a (d-1)-flat. There is at least one outlier in S\H. If at least two outliers exist, choose them and two disjoint affine bases of H from R, then append one outlier to each. To obtain those bases: except (q,d)=(3,3), after choosing a d-point affine basis from R the remaining size is ≥q^(d-1)-2d>q^(d-2) (the difference (q-1)q^(d-2) exceeds 2d at (3,4) and (5,3), and grows by a factor at least 3 per d). Thus another affine basis exists. In the exceptional case R has ≥6 points in an affine plane of order 3. Choose 6 spanning points and a noncollinear triple; if the complementary triple is collinear on L, exchange one point of the first triple with a point of L not on the line through the other two. Such a point exists because L has 3 points and the other line intersects L in at most one; the modified complementary triple is noncollinear since the exchanged point is off L. This proves the claimed disjoint bases. Therefore there can be only one outlier; |S|≥q^(d-1)+1 forces S=H∪{z} with all of H present.

For d=2 suppose |S|≥max(q+2,6). Select a noncollinear triple P and put R=S\P. If R is not collinear, a second triple exists. Otherwise R lies on a line L, and S has at least two outliers. For q≥5 there are ≥q-1≥4 points on L, allowing two pairs from L and one outlier each. For q=3, R is all three points of L and there are at least three outliers. Choose two of the outliers u,v, leave a point of L off the line uv (at most one point of L is on uv), and use that point with u,v; the remaining two L points and a third outlier form the other noncollinear triple. Contradiction in every case. This gives ω≤max(q+1,5) and proves A99's bound without invoking matroid theory.

For the d≥3 remaining H∪{z}, write H=h+W, dim W=d-1. Select an affine basis of H of d points; its complement in H has q^(d-1)-d>q^(d-2) points and also spans. Four-point cancellation yields bWW⊆V. Using {z,h} and H\{h}, which affinely spans H, gives b(z-h)W⊆V. Put U=W+F_q(z-h), dim d. Thus bWU⊆V. Choose w∈W\{0}; bwU=V by equality of dimensions. The stabilizer L={λ:λU⊆U} is a subfield containing F_q by closure and finite injectivity of nonzero multiplication. It contains W/w, so e=[L:F_q]≥d-1. Since U is L-linear, e divides d. A proper positive divisor ≤d/2<d-1 (d≥3), so e=d and U is one-dimensional over L. Then V=bwU is a scalar dilate of a subfield, contradiction. This proves ω≤q^(d-1) for d≥3.

## Sharpness and the literal zero case
A99's two sharp constructions check algebraically: n=(d-1)(2d+1)>2d for d≥3, d-1|n and n≡-1 mod d, so a d-dimensional space containing the subfield W of dimension d-1 cannot be a subfield dilate, while b=-2 gives W as a clique. For d=2 let b of degree 3 in F_(q^3)⊂F_(q^6), minimal polynomial T³+AT²+BT+C, C≠0; V=span(1,b). It cannot be a subfield dilate (it contains 1 and degree-3 b). For z=B/(2C)+1/b, the polynomial identity gives z²=(B/(2C))²-(b+A)/C and bz∈V, hence F_q∪{z} is a clique of q+1, optimal if q≥5.

**New sharpness for q=3,d=2.** Let t be a root of T³-T-1, irreducible over F3 because none of 0,1,2 is a root. Embed F27=F3(t) in K=F_(3^6). Set
- V=span_F3(t,t²), b=2+2t+t²;
- a=2+t+2t², c=t+2t², e=2+2t+2t²;
- S={a,c,e,t,2}.
The five distinct elements and nonzero b follow from basis independence of 1,t,t². If a nonzero scalar dilate of V were a subfield, its two nonzero generators have quotient t, so multiplying its element λt² by t gives λt³∈λV, implying t³=t+1∈V, impossible. The zero scalar cannot produce a subfield. |V|=9<27=q^(n/2). Reducing t³=t+1 gives the exact ten edge evaluations:

| pair | Q_b |
| --- | --- |
| a,c | t |
| a,e | t+2t² |
| a,t | t |
| a,2 | 2t |
| c,e | t |
| c,t | 0 |
| c,2 | 2t |
| e,t | 0 |
| e,2 | t+t² |
| t,2 | 2t² |

They all lie in V. Thus ω=5 for these admissible parameters. The uniform upper bounds are sharp for EVERY odd q and d≥2 when n may vary.

For V=0, 0 is isolated. For x≠0, adjacency to y≠0 is equivalent to r=y/x≠1 satisfying r²+br+1=0. If no root other than 1 occurs, the graph is edgeless; if r=-1 is the repeated root, it is a matching on the nonzero vertices; otherwise the roots are r,r^{-1}, and the components on K* are cycles on the cosets of the multiplicative subgroup generated by r. Thus ω=3 exactly if the root has order 3, ω=2 when there is a root of order ≥2 other than 3, and ω=1 otherwise. In particular b=-2 always gives ω=1 and disproves the literal little-o assertion along V=0. For d≥2, the proven uniform ratio is at most 1/q+1/q² for q≥5 (and ≤5/9 at q=3), hence the positive-dimensional interpretation is true. Both original parts addressed. No d=1 admissible.

## Formal evidence and limits
New `../sims/QuadraticCliqueReview19.lean`, blob `46ad2697681c612dbedce36a88b28100ab8b3e18`, local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), five named declarations kernel-checked: fourPointRing, fiveCliqueTable, fiveClique (nonzero coefficient, length 5, distinctness, all ten pairs in the exact coordinate space), noSubfieldDilate (all scalars, actual multiplication/division closure), cubicNoRoot. Only propext, Classical.choice, Quot.sound (cubicNoRoot only propext). No sorry, native_decide or custom axioms. The finite-field embedding, dimension/affine arguments and finite-field existence use standard mathematics and are not claimed kernel-formalized. Mathematical ACCEPT is on the original exact A99 proof, not merely a replay; this additional exceptional witness requires its own independent review before being called independently verified.
