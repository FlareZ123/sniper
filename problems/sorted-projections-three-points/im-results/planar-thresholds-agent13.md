# Planar sorted projections: six/seven points and the exact exceptional n-direction lists

Agent 13, 2026-12-11. Companion to the all-dimensional three-point theorem. All statements concern arbitrary multisets of points in R², not only sets or lattice points. The source [Lester–Sørensen, arXiv:2611.06470 v1](https://arxiv.cnoctave.top/pdf/2611.06470#page=19), §7 explicitly asks m_2(6) and whether all five directions fail size eight. The results below give an elementary answer to the v1 questions, and substantially stronger structure. **Priority warning:** indexed v4 abstract improves the obstruction rate to O(1.65^m), and revision notes say v2 added three small special cases (https://arxiv.symmetricfunctions.com/paper/2611.06470v4). The full v4 text was inaccessible. This is recorded as a complete mathematical companion, not an additional original-problem count: the newer paper may already contain the numerical thresholds or lower construction. The general exceptional-list classification also needs its own literature comparison.

## Theorems

1. Every list of five planar directions fails to separate some two six-element multisets. Almost every list of six directions separates every seven-element multiset simultaneously. Consequently m_2(6)=m_2(7)=6.
2. For every integer n≥3, a list of n pairwise nonparallel nonzero planar directions fails on size n if and only if its unoriented direction lines form a real projective image of the equally spaced n axes with angles πr/n, r=0,...,n−1. Moreover after the corresponding invertible linear change of point coordinates, every disjoint confusable pair is two congruent regular n-gons with common center and reflection-related phases. This classifies **all** exceptional lists of the minimal possible disjoint-pair size, not merely generic behavior.
3. For n≥4 with n∉{4,6}, any n distinct rational direction lines separate all n-point multisets. The consecutive directions (1,1),...,(1,n) separate size n for every n≥4, including n=4,6. In particular every five pairwise nonparallel rational directions has f(D)=6 exactly. The exponential obstruction rate from theorem 1 and the signed-convolution product construction is 12^(1/5)=1.64375..., consistent with the newer source's indexed rate (not claimed as a priority improvement).

## 1. Universal five-direction obstruction, explicit and nondegenerate

Rescaling individual directions does not affect equality of projections. If a direction list has fewer than five distinct nonzero lines, extend its distinct lines to five; any resulting obstruction works on the original list. Thus assume five pairwise nonparallel directions. An invertible real linear change of directions and individual rescaling bring three of them to (1,0),(0,1),(1,1), and the other two to (1,a),(1,b) with a,b distinct, neither zero nor one. Indeed choose the first two as a basis; the third has both coordinates nonzero and permits scaling those basis coordinates independently. If directions change by A, transform points by A^{-T} to preserve dot products.

For these normalized directions define the following ordered lists, interpreted as multisets:
```
X0=(0,0)                 Y0=(0,a−b)
X1=(a(b−1),a−b)          Y1=(b(a−1),0)
X2=(−b,a)                Y2=(−a,a)
X3=(−a,a−b+1)            Y3=(a(b−1),1−b)
X4=(b(a−1),1−b)          Y4=(−b,1)
X5=(ab−a−b,1)            Y5=(ab−a−b,a−b+1).
```
For the five directions, respectively, the matching from X index to Y index is
```
(0,3,4,2,1,5)
(1,0,2,5,3,4)
(2,1,0,4,5,3)
(3,2,5,0,4,1)
(4,5,1,3,0,2).
```
Each list is a permutation of 0,...,5. Substitution verifies all thirty dot-product equalities as polynomial identities in a,b. Hence equality of the five projected multisets is exact, with no genericity assumption or division.

The multisets cannot coincide. Under the parameter exclusions, X0 can equal none of Y0,...,Y4: their coordinates would force a=b, b(a−1)=0, a=0, b=1, or 0=1 respectively. If X0=Y5, its second coordinate forces b=a+1. Similarly, X1 can equal none of Y0,Y1,Y2,Y3,Y5 (respectively a(b−1)=0, a=b, b=0, a=1, or equality of second coordinates forcing 1=0); the remaining possibility Y4 forces b=a−1. The incompatibility b=a+1 and b=a−1 proves nonidentity. To spell out Y5: X1's second coordinate a−b differs from Y5's a−b+1 by one. For Y2 the second coordinate forces b=0, and for Y3 it forces a=1. This argument allows occasional common points in X,Y; unequal multisets of size six are sufficient.

The adjacent Lean file checks the actual List.Perm statements for all five projected multisets and their inequality for all rational parameters with the exclusions. These are polynomial identities and elementary zero-product/linear implications, so the written argument applies over R.

## 2. Generic six directions separate seven points

Suppose D consists of six pairwise nonparallel directions. If two unequal size-at-most-seven multisets have equal projections, cancel common points with multiplicities. The remaining disjoint multisets X,Y have equal size s≤7 and equal projections. For each of the six directions choose a bijective matching of equal projected entries. The resulting bipartite graph on indexed vertices X,Y is simple: if the same pair were matched for two nonparallel directions, the corresponding actual points would coincide, contradicting disjointness. Each color is a perfect matching. Thus s≥6, so s is six or seven.

We prove that every such graph admits a partition of its six colors into two triples, each of which induces a connected spanning graph. Any component of a union of three colors is a 3-regular simple bipartite graph, with equal numbers of left and right vertices (degree sums) and at least three on each side.

**Case s=6.** A disconnected triple must consist of two components K_{3,3}. The full six-color graph is K_{6,6}, so its complementary triple consists of the two cross-block K_{3,3}'s. If a chosen split into triples already has both connected, done. Otherwise use the disconnected one as the first triple. Exchange any one color from each triple. Within each of the first triple's original blocks, the two retained colors form a connected 6-cycle: two edge-disjoint matchings on three left and three right vertices have no 2-cycle and must form one even cycle. The exchanged-in color has edges across the two original blocks, so the new first triple is connected. The same reasoning for the two original cross-block components of the second triple proves its new connectivity as well.

**Case s=7.** Call a triple of colors bad if its union is disconnected. It necessarily has components of sizes three and four per side; the smaller component is K_{3,3}. Any pair of its colors forms a connected 6-cycle on this smaller component. A fixed color pair can occur in at most one bad triple. Indeed two different bad triples using this pair would give two components of size three per side in the union of the pair. If these components coincide, the remaining third matching on their K_{3,3} is uniquely determined by the six already-used edges, so the third color is the same (edges have unique colors). If they differ, they are disjoint components of the two-color union, leaving exactly one vertex on each side; two edge-disjoint perfect matchings on that remaining pair are impossible. Thus every bad triple uses three of the 15 color pairs, with no pair reused, and there are at most five bad triples. There are ten unordered complementary triple partitions. Each bad triple spoils only its own partition, so some partition has both triples connected.

For any fixed colored matching graph, impose the homogeneous linear constraints d_c·(X_i−Y_j)=0 on its matched edges. Translations of all points always give a two-dimensional kernel. Specialize the directions of the first connected triple all to (1,0), and those of the second all to (0,1). Connectivity forces equality of every first coordinate, respectively every second coordinate, so the kernel consists exactly of translations. A rank-(4s−2) minor is therefore a nonzero polynomial in the twelve direction coordinates. Repeated directions in this specialization are allowed since it is only a polynomial witness. There are finitely many graphs on s=6 or7 indexed vertices per side, so outside the zero set of the product of their witnesses and of the pairwise direction determinants, all their kernels consist solely of translations. This contradicts disjointness and proves generic simultaneous separation for s≤7. Combining with §1 and padding gives m_2(6)=m_2(7)=6.

The same s=6 swap proof works with n=2r directions and n=2r points for r≥3: a disconnected r-color union consists of two K_{r,r}; removing one color leaves a connected K_{r,r} minus a matching in each block (minimum degree r−1>r/2 for r≥3 except r=2). Section 3 gives a stronger exact classification for every n.

## 3. Convex hull forces a cyclic matching when the number of directions equals the size

Let n≥3 and take n distinct nonzero direction lines with unequal n-point multisets having equal projections. Cancel common points. The argument in §2 shows that a remaining indexed vertex needs n distinct matched vertices, so both multisets still have size n and are disjoint. Their union is not collinear: for a common supporting line of all points, any direction not orthogonal to that line is injective on the line, so equality of those projections would imply equality of the multisets. There is such a direction because n lines are distinct.

Let P be the convex hull of the union. For each direction d, its maximum and minimum projections are attained by both signs, hence each of the two distinct supporting lines orthogonal to d contains at least two distinct points. Each is an edge of P. Different direction lines give distinct edges, so P has at least 2n edges. The support has at most 2n distinct points, so P has exactly 2n vertices and edges, all points are distinct vertices, and every edge is one of these supporting edges. Its two endpoints belong to opposite signs: the corresponding extreme projection occurs on both signs and only its endpoints are support vertices on that line. Therefore the signs alternate around P. Write cyclic vertices v_0,...,v_{2n−1}, with X_i=v_{2i} and Y_j=v_{2j+1}.

Fix the direction whose maximum edge is (v_r,v_{r+1}). Along each of the two boundary chains from the maximum edge to the minimum edge, the projection strictly decreases, because convexity makes each chain monotone and there is no other parallel edge except the minimum edge. Each projection level occurs at most once on each chain. Equality of projected multisets and disjointness require each level on one chain to occur on the other, so the two chains have equal lengths and their matched vertices are paired in order. The opposite edge has index r+n modulo 2n; the pairs are v_{r−t} with v_{r+1+t}, t=0,...,n−1. Equivalently v_l is paired with v_{2r+1−l} (indices modulo 2n). Thus after labeling the n direction lines by r modulo n, the projection matching is exactly
```
d_r · X_i = d_r · Y_{r−i mod n},   i,r∈Z/nZ.
```
The direction lines in this labeling have cyclic projective order, since edge normals of a strictly convex polygon turn monotonically and the opposite edge repeats the same unoriented normal after n edges.

## 4. Fourier rigidity and projective classification

Let ω=exp(2πi/n). For a real vector sequence define its complex Fourier coefficient Xhat_l=sum_i ω^(−li) X_i, and likewise Yhat_l. Multiplying the cyclic matching equations by ω^(−li) and summing over i gives
```
d_r · Xhat_l = ω^(−lr) d_r · Yhat_(−l).
```
The zero modes are equal (directions span R²). Since X consists of distinct points, some nonzero Fourier mode Xhat_l, l=1,...,n−1, is nonzero. Its companion Yhat_(−l) cannot vanish, because then all projections of Xhat_l would vanish and the directions span.

The two complex linear forms A(d)=d·Xhat_l and B(d)=d·Yhat_(−l) must be linearly independent. If A=λB, then for every r with B(d_r)≠0, λ=ω^(−lr). A nonzero complex linear form on R² annihilates at most one real projective direction. A nontrivial root ω^(−l) has order q≥2, so any prescribed value of its powers occurs at most n/q≤n/2 times. For n≥3, n−1>n/2, a contradiction. Thus the quotient A/B is a complex projectivity on CP¹. No B(d_r) vanishes, since that would also make A(d_r)=0, impossible for independent forms on a nonzero d_r.

It maps the n distinct lines to ω^(−lr). Injectivity implies gcd(l,n)=1. Compose with the inverse of the Cayley projectivity C([u:v])=(u+iv)/(u−iv) to get a complex projectivity mapping d_r to the real direction line of angle −πlr/n. A complex projectivity mapping three distinct real projective points to three distinct real ones is real up to scalar: there is a real projectivity sending the prescribed triple to the prescribed triple (choose two basis lines and rescale to match the third), and two complex projectivities agreeing on three points coincide. Hence the original direction set is a real projective image of the equally spaced n axes. This proves necessity.

Conversely, for axes with angles πr/n, choose regular n-gons of common radius and center with angles 2πi/n+φ and 2πi/n−φ, where φ is not a multiple of π/n. They are distinct and reflection across axis r sends the first to the second, preserving the dot product along that axis. Invertible linear changes of directions preserve confusability after the inverse-transpose change of points. This proves sufficiency.

The stronger configuration statement also follows. In the cyclic labeling from §3, a real projectivity preserves or reverses cyclic order on RP¹. The sequence of target axes with angles −πlr/n is in cyclic order or reverse cyclic order only if l≡±1 modulo n. Therefore, after a real change of coordinates and possibly reflection, normalize d_r to (cos(πr/n),sin(πr/n)) up to nonzero scale. For every nonzero Fourier mode the same independent-form argument forces l=±1 (if one companion vanishes both vanish; if it is proportional and nonzero the count contradiction applies). For l=1, the quotient A/B agrees on all n≥3 lines with (u−iv)/(u+iv), so the linear forms are a common nonzero scalar multiple of these forms. Consequently
```
Xhat_1 = λ(1,−i),      Yhat_(-1)=λ(1,i).
```
Reality supplies the conjugate modes and the common zero mode supplies the center. Inverse Fourier transform gives
```
X_i = center + (2/n)(Re(λω^i), Im(λω^i)),
Y_i = center + (2/n)(Re(conj(λ)ω^i), Im(conj(λ)ω^i)).
```
Thus the two polygons have the same radius and opposite phases relative to the normalized axes. Their disjointness excludes phases that differ by a multiple of 2π/n.

## 5. Rational and consecutive-integer consequences

For θ=π/n the projective cross ratio of four consecutive equally spaced axes, with convention CR=(det(d0,d2)det(d1,d3))/(det(d0,d3)det(d1,d2)), is
```
CR = sin²(2θ)/(sin(3θ)sin θ) = 4cos²θ/(4cos²θ−1).
```
For n≥4 it is finite. If all directions have rational coordinates, all such cross ratios are rational. Rationality of this displayed number implies rationality of 2cos(2π/n). But 2cos(2π/n)=ζ+ζ^(−1) for an nth root of unity ζ, hence is an algebraic integer. A rational algebraic integer is an integer; for n≥4 its value lies in [0,2), so it is 0 or 1, corresponding to n=4 or6 respectively. Therefore for every n≥4 outside {4,6}, the exceptional projective orbit has no all-rational representative. In particular all five distinct rational directions separate size five, and §1 gives f(D)=6.

For consecutive integer slopes 1,...,n with n≥4, their order on RP¹ is their natural cyclic order. The cross ratio of the first four consecutive lines is 4/3. If n=4 or6, the exceptional orbit would force the cross ratio for this ordered consecutive quadruple to be 2 or 3/2 respectively (reversal gives the same convention). Thus these lists are not exceptional either. This supplies a one-direction improvement on the elementary n+1 upper bound for Holub's consecutive-direction variant at every n≥4; it does not solve its asymptotic logarithmic question.

## 6. Reproduction and limits

Lean 4.36.0-rc2, Std only, ../sims/PlanarSixSeven13.lean, exact Git blob 0aeeefd5dbb40376289b403c4951663cd27a6a9a: seven declarations pass lean --error=hasSorry and use standard axioms only. They check all five exact List.Perm projection identities and nonidentity under the parameter exclusions, plus component-size and bad-triple-count arithmetic. Convex geometry, real projectivity/Fourier, graph connectivity and generic rank/minors are written proofs, not claimed end-to-end Lean.

An exploratory modular scan of all 9,408 reduced Latin squares of order six (after filling a missing matching) gave exactly six rank-21 exceptions for five directions at slopes 0,1,3,7,19; all 9,408 six-direction ranks were 22 after translation removal. The polynomial obstruction was extracted from one exceptional pattern. The general proofs in §§1–5 do not depend on completeness of that scan or any numerical computation.

Source v1 §7 mathematical answers are complete. No additional candidate or verified count is registered here because v2's special-case additions and improved rate create a specific prior-art warning, not yet resolved. The all-n exact exceptional-list classification is independently derived; its relation to prior U-polygon characterizations in discrete tomography should be checked before novelty claims.
