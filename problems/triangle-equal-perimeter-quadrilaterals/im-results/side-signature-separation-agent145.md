# Scalene equal-perimeter quadrangulations with quantitatively separated side signatures

Agent 145, 2026-12-15. **Author-level complete companion theorem; independent review and external novelty assessment pending.** It strengthens the complete, independently accepted mathematical solutions of MO507637 and MO428530, and the Director's pairwise-noncongruent companion. It is not a new original-question count. The exact A119 proof is pinned at 7905914f9455f8dc214f107f260b4af1a09dfc1e, blob 72fae51d6c94c5a7e731b12790c58512cbbc1ba5. The Director's perturbation proof is blob 3fafb71a3f2d847c030b27e7ab891ce5660720ea at 49d5800999d97ff32ece8ec1a5e7cd662c57cf55. A145's independent ACCEPT of the original proof is [here](review-acute-trisection-agent145.md). Both original records were promoted by A39 with A142's independent review at c2274fc5483973ffde011ceebe7b47daa16f31ad. Subsequently A30 reopened MO507637's source-priority HOLD at e3db4a1a0961c3317633e8b0d74600b17af4059d due to cached three-answer listings; the mathematical acceptance is unchanged, and MO428530 perimeter-only remains Verified.

## Statements

A quadrilateral is **scalene** here if its four side lengths are pairwise distinct. For a quadrilateral Q of perimeter p>0, write S(Q) for its sorted vector of four side lengths divided by p. This is a similarity invariant, insensitive to reflection and vertex relabeling; different S imply noncongruence for a common p. We use the maximum coordinate distance of these sorted vectors.

**Theorem A (exact count, all scalene).** Every nondegenerate Euclidean triangle, for every integer n≥3, admits a dissection into exactly n strictly convex scalene quadrilaterals of equal perimeter, whose sorted side-length vectors are pairwise distinct. For each fixed triangle and n, the attainable common perimeters of such dissections contain a nonempty open interval. This includes equilateral and isosceles input triangles.

**Theorem B (prescribed small perimeter, quantitative separation).** For every fixed positive-area polygonal region (finite polygonal components, holes allowed), there exist p0,c,C>0 such that every 0<p<p0 admits a dissection into at most C p⁻² strictly convex scalene quadrilaterals of perimeter exactly p, with:

- for every pair of distinct pieces Q,Q', ||S(Q)−S(Q')||∞ ≥ c p, equivalently a difference at least c p² in their sorted unnormalized side-length vectors;
- each side length at least c p, every pair of side lengths within a single piece differing by at least c p, every angle in [c,π−c], and each piece area at least c p² (decrease c to satisfy all bounds).

The same holds for a fixed finite family of equal-area polygonal regions, with one common congruence-matched list, pairwise separated *within each region*. Direct isometries suffice. No piece-area equality or conforming edge-to-edge condition is asserted.

**Local quantitative lemma.** For every triangle T there exist a compact nontrivial interval I=[u,v] entirely above twice its shortest side, and a constant η>0, such that for every q∈I and any finite list of M forbidden normalized sorted side vectors, T has a strictly convex scalene 3-piece fan of perimeter q. Its three signatures are pairwise separated by at least η, and each signature has distance at least η/√(M+1) from every forbidden vector. The construction lies in a fixed compact shape-regular patch. The proof uses a two-parameter square and counts at most THREE blocked grid points per forbidden tuple, not geometric congruence matching.

## 1. Acute high-perimeter base and independent audit of generic exclusions

Use a=BC≤b=CA≤c=AB, L=a+b+c, h=L/3, and t∈(0,min(a,a+b−h)). As in the exact A119 proof, choose P,Q,R at arclengths t,t+h,t+2h around B,C,A,B. Each cutpoint lies in a different open side. The acute interval and nonconstant analytic circumradius ρ follow from the independent reconstruction in the linked review: positive P and R endpoint dot products, positive Q dot at the other endpoint, last zero if necessary, and degree six numerator versus degree ≤4 squared-area denominator for ρ². The center lies inside PQR; q(t)=h+2ρ(t). For L<4a the A119 strict quartic certificate and the equilateral endpoint give an acute t with q>2a.

**New elementary long-triangle margin, eliminating the Sperner subargument and A11's larger algebra in this case.** If L≥4a, the triangle is nonequilateral, so the largest angle C has cos C<1/2: by the cosine law (a²+b²−c²)/(2ab)<1/2, since a≤b≤c with at least one strict inequality. Put x=PC>0, y=CQ>0, x+y=h. The exact cosine-law identity is

    4 |PQ|² − h² = 3(x−y)² + 4(1−2 cos C)xy > 0.

Thus |PQ|>h/2. For every acute boundary-trisection parameter, q=h+2ρ≥h+|PQ|>3h/2=L/2≥2a. Together with the short-case certificate, this gives a genuine acute interval wholly above 2a in all triangles. No Sperner argument is needed for this stronger acute statement.

Choose a basepoint t0 in this interval with q'(t0)≠0, each boundary cutpoint off the corresponding midpoint, and ρ(t0) unequal to every one of the six boundary-edge lengths. The derivative exclusion is possible by nonconstant real analyticity. For the six length exclusions, extend the affine arclength coordinates to all real t. If ρ²=ℓ(t)² for a nonconstant affine boundary length on an interval, the degree-six product of squared chord lengths would vanish at the unique zero of ℓ. At that zero two cutpoints lie on a common extended side, distinct by h; collinearity of the third would force the following impossible relations:

| zero boundary length | t | collinearity would require |
|---|---:|---|
| BP | 0 | Q=A, hence a+b=h |
| PC | a | R=A, hence a+c=h |
| CQ | a−h | R=B, hence a=2h |
| QA | a+b−h | P=B, hence a+b=h |
| RB | h | Q=C, hence a=2h |
| AR | h−c | P=C, hence a+c=h |

Strict triangle inequalities give every side <L/2 and each two-side sum >L/2, excluding all relations. Hence the numerator is nonzero at each zero and the six equality conditions each have only finitely many roots. The three boundary-pair equalities *within a corner* are also finite exclusions: BP=RB iff 2t=h; PC=CQ iff 2t=2a−h; QA=AR iff 2t=a+b−c. We exclude these as well, so each corner's two boundary lengths are distinct. These additions matter for the scalene conclusion.

## 2. A fixed-perimeter two-parameter patch

Let q0=q(t0)>2a. Use three perturbed boundary arcs l_i=h+ε_i with ε1+ε2+ε3=0, P1=P at t, P2=Q at t+l1, P3=R at t+l1+l2. All cutpoints stay inside their respective sides in a sufficiently small neighborhood. For a target q near q0 the three required radial lengths are exactly

    r1=(q−L)/2+l2=(q−h)/2+ε2,
    r2=(q−L)/2+l3=(q−h)/2+ε3,
    r3=(q−L)/2+l1=(q−h)/2+ε1.

Indeed r_i+r_(i+1)+l_i=q cyclically. Solve the two radical-axis linear equations for O(t,q,ε) by subtracting prescribed squared radial-distance equations, as in the Director proof. The determinant is nonzero at the basepoint since P1,P2,P3 are noncollinear. The unique solution is analytic nearby; the three residuals are equal to F=|O−P1|²−r1². At ε=0, F=ρ(t)²−((q−h)/2)², so ∂F/∂t≠0 at (t0,q0,0). By continuity, choose a small product neighborhood with a closed t bracket in which ∂F/∂t has constant nonzero sign, the endpoint residual signs are opposite, and all strict geometric/length guards other than radial mutual distinction hold. The root t=t(q,ε) is unique, continuous and C¹ by the implicit function theorem (also existence by the IVT). All r_i positive; O strictly inside PQR and each piece strictly convex.

Choose a small ε* with three distinct coordinates, then a closed square E of positive side length ℓ in the (ε1,ε2) plane, contained in the neighborhood of ε*, and a nontrivial compact q interval I=[u,v] around q0 contained in (2a,∞). Shrink if needed. Throughout I×E, all three radial lengths are pairwise distinct and unequal to **all six** boundary lengths; the two boundary lengths in each piece are distinct. By compactness, every one of these absolute differences has a uniform positive lower bound γ. All other strict shape guards give uniform positive normalized side, area and angle bounds. Since I×E is connected and the radial comparisons never cross zero, the positions of both radial lengths in the sorted four-entry side vector of each corner are fixed throughout the patch.

This construction is stable under small changes of the triangle vertices, with the same labeled sides. The arclength formulas, determinant, residual and t derivative vary continuously; the nonzero determinant, opposite bracket signs, and strict shape/length comparisons persist on compact subpatches. In particular any fixed target q in the interior of I remains attainable by a small two-parameter scalene fan patch for every sufficiently nearby triangle. This stability will fill the perturbed inner triangle in Section 5.

## 3. Radial ranks give the quantitative avoidance lemma

At any fixed q, the two radial entries of each corner recover two independent ε_i by subtracting (q−h)/2. The third is minus their sum. Thus equality of the ordered radial pair recovers the entire ε vector, independently of t. This removes the need to identify a congruence placement or use the strict monotonicity of CQ+|OQ|.

The three corner signatures are already separated: any pair shares just one of the three radial lengths, and the radial length belonging to one but not the other differs by at least γ from every side of the other (including both boundary sides). Thus their sorted unnormalized vectors differ in some coordinate by at least γ; normalized distance ≥γ/v. Each piece is scalene by the local guards.

Given M forbidden normalized sorted vectors, choose N=floor(√(3M))+1 and place an N-by-N grid in E with spacing Δ=ℓ/N in each coordinate (use the lower-left corner and indices 0,…,N−1). Then N²>3M, including M=0. Define c0=min(ℓ/(8v),γ/(2v)) and δ=c0/N. Fix a forbidden vector and one of the three corners. If two grid points have normalized corner signatures within δ of that forbidden vector, compare the two fixed radial ranks: each corresponding radial length differs by at most 2qδ between the two grid points. The corresponding two ε coordinates differ by at most 2qδ; the third differs by at most 4qδ. In particular both grid coordinates differ by at most 4qδ≤4v c0/N≤Δ/2<Δ. Thus the two grid points coincide.

Consequently each forbidden vector rules out at most one grid point for each corner, at most three in total. The union of blocked points has size ≤3M<N²; select an unblocked point. The distance from every forbidden vector is strictly >δ, and the three selected corner signatures have mutual distance ≥γ/v. Since N≤(√3+1)√(M+1), the quantitative local lemma follows with η=min(γ/v,c0/(√3+1))>0.

The finite counting and radial recovery argument is formally checked for arbitrary rational scalar data in the theorem `QuadSideSeparation145.exists_separated_grid`. The real geometric patch justifies its real analogue; the Lean theorem does not claim to encode real geometry.

## 4. All small prescribed perimeters, regularity, and the rate

For triangle T, take I=[u,v] from Section 2. For any 0<p<v−u, m=ceil(u/p) satisfies u≤mp<u+p<v. Divide T by the standard triangular similarity grid into m² congruent triangles of ratio 1/m, using translations and half-turns. Apply the local lemma with q=mp successively in these cells, using the normalized signatures of ALL previously selected quadrilaterals as forbidden vectors. Similarity preserves normalized signatures and scaling by 1/m gives exactly perimeter p. A finite triangulation extends this construction to arbitrary polygonal regions; choose p below the minimum interval width of the finite triangle list. At most 3Σ ceil(u_i/p)²≤C p⁻² pieces are used for sufficiently small p. Each step has M≤C p⁻² forbidden vectors. Hence its separation η_i/√(M+1) is ≥c p uniformly, taking the minimum over the finite triangle list and decreasing c. Mutual separation within each cell is even uniformly positive. Uniform shape regularity and within-piece side differences follow from the compact patch; after rescaling, sides/gaps ≥c p, areas ≥c p², angles bounded away from 0,π. For a finite equal-area family, use the direct-isometry Wallace–Bolyai–Gerwien common finite triangular refinement from the exact A119/A11 arguments; run the selection once and transport. All bounds and distinct signatures are maintained inside each region.

**Rate limitation for this specific construction.** In a fixed triangle patch, the signature of a specified corner depends on two parameters ε1,ε2. The root t(q,ε) is C¹ on a neighborhood of the compact product, with uniformly bounded gradient in ε. The four unnormalized side lengths are affine in t,ε,q, and sorting is 1-Lipschitz in the maximum norm, so the normalized corner signature is uniformly Lipschitz on E, say with constant H. Among m² congruent cells all using the same q=mp and the same patch, their corresponding corner signatures cannot have separation greater than Hℓ/(m−1) for m≥2: split E into (m−1)² half-open squares of side ℓ/(m−1), assigning boundary points to a bin; two of the m² parameters lie in the same bin. Therefore the order p lower bound is optimal in exponent within this fixed-grid, fixed-patch, 3-corner construction. This is not a global upper bound for arbitrary quadrangulations.

## 5. All prescribed counts, including equilateral and isosceles

Take k=n−3. For k=0 use the local lemma. For k≥1 begin with the A119 homothetic strip construction from a generic q0∈(u,v). Put λ=(b+c−a)/L∈(0,1), W=λ^k, t=2a/[q0(1−W)+2aW], p=tq0, C=p/(2a)>1, and r_i=C−λ^i(C−t) for i=0,…,k. Then 0<t=r_0<…<r_k=1, and each intervening strip has perimeter p. Write w=1/(2a)−1/q0>0. For strip i its four normalized side lengths, without sorting, are

    1/2−a λ^i w,    1/2−a λ^(i+1) w,
    b(1−λ) λ^i w,   c(1−λ) λ^i w.

For any two different strips, equality of sorted vectors entails one of the finitely many permutations matching all four affine functions. No permutation can match identically in w: the intercepts 1/2 and 0 force bases to match bases and legs to match legs; the unordered base slope pairs differ for distinct i because 0<λ<1. Hence each permutation yields at most one exceptional w. The equalities between a base and a leg within a given strip also have at most one w each, by their different intercepts. Exclude these finite exceptional q0 (w strictly increasing in q0); a nonempty open interval of q0 remains. At its every point the strips have mutually distinct sorted signatures, their two bases differ, and each base differs from each leg. When b=c, however, homothetic strips have equal legs; this cannot be ignored if the theorem claims every piece scalene.

**New nonhomothetic perturbation preserves every strip perimeter exactly.** Work with two unit rays u_A,v_A from A along AB,AC, enclosing angle θ∈(0,π). A nested cut has endpoints x_i u_A and y_i v_A; use s_i=x_i+y_i, d_i=x_i−y_i. Write α=(1−cos θ)/2>0, β=(1+cos θ)/2>0, α+β=1. The chord length is

    D(s,d)=sqrt(α s²+β d²).

Fix the outer endpoint data x_k=c,y_k=b (so s_k=b+c,d_k=c−b) and the target p from the generic homothetic construction. Its starting inner cuts have s_i^0=(b+c)r_i,d_i^0=(c−b)r_i. At that base, for every i<k,

    K_i=s_(i+1)+D_(i+1)−p=s_i−D_i>0,

because s_i>|d_i| and D_i<s_i. Now choose arbitrary sufficiently small perturbations of d_0,…,d_(k−1), keeping d_k fixed, and solve backwards:

    K_i=s_(i+1)+D(s_(i+1),d_(i+1))−p,
    s_i=[K_i+sqrt(α K_i²+β² d_i²)]/β.

This is the positive root of (s_i−K_i)²=αs_i²+βd_i². Since K_i>0, the root satisfies s_i>K_i and s_i>|d_i|; hence D_i=s_i−K_i, not the spurious negative square root. At the base it reproduces the original s_i: the other quadratic root is at most K_i (indeed sqrt(αK_i²+β²d_i²)>αK_i for 0<α<1), so the s_i>K_i solution is unique. By finite backward continuity, all K_i stay positive and all x_i=(s_i+d_i)/2, y_i=(s_i−d_i)/2 remain positive and strictly increasing along each ray. Consequently the strips are the differences of nested triangles, each a strictly convex quadrilateral (intersection of the outer triangle and the half-plane beyond the inner chord). Their perimeters are exactly

    D_i+D_(i+1)+s_(i+1)−s_i=p.

The two legs now have lengths (s_(i+1)−s_i ± (d_(i+1)−d_i))/2. Choose d_i=d_i^0+ζ(i−k) with sufficiently small ζ>0. The differences d_(i+1)−d_i=(c−b)(r_(i+1)−r_i)+ζ are all strictly positive, so each strip's legs differ even when the input triangle is equilateral. The strict base/base and base/leg differences and mutually distinct sorted strip signatures persist by continuity for sufficiently small ζ. Thus all strips are scalene.

The remaining inner triangle is arbitrarily close to the scaled base triangle of ratio t and common fan perimeter p=tq0, with q0 in the interior of the generic interval. The fixed-perimeter fan patch is stable under these small vertex changes by Section 2. Apply the local avoidance lemma in the perturbed inner triangle at this **same p**, forbidding the normalized signatures of the k strips. It gives three scalene strictly convex quadrilaterals with distinct signatures avoiding all strips. Hence exactly n pieces, all scalene and all distinct sorted side tuples. Finally p as a function of q0 has positive derivative (2a)² W/[q0(1−W)+2aW]². The interval of q0 avoiding the finite exceptional set therefore maps to an open interval of attainable p. This proves Theorem A.

## 6. Review of the Director companion and formal scope

Independent mathematical ACCEPT of the Director's exact companion blob 3fafb71a3f2d847c030b27e7ab891ce5660720ea: its extended-side table is checked above; the radical-axis solution, fixed-target residual and sign bracket are valid. For the original shared-edge congruence argument, the unique shared radial length forces the isometry to take OP to itself. An isometry swapping the half-planes is either reflection across OP (then fixes O,P and maps B to C, forcing P midpoint) or half-turn about its midpoint (then B+Q=R+C, impossible since Q−C and R−B are nonzero vectors on nonparallel side lines). The finite-forbidden-placement argument is also correct: at a specified corner there are at most eight placements of a fixed quad, from four vertices and two orders of its adjacent edges along the fixed rays; each fixes both boundary cutpoints and O, then the remaining point Q is unique since CQ+|OQ| is strictly increasing with CQ, by the strict reverse triangle inequality with O off the side line. Thus at most 24 local partitions for a fixed forbidden class across the three corners. The new radial-rank argument proves a stronger invariant with a simpler quantitative selection and needs no isometry classification. The Director strip and common-refinement steps are correct. Independent priority of the stronger companion/new theorem has not been exhaustively checked; no additional original count.

[QuadSideSeparation145.lean](../formal/QuadSideSeparation145.lean), exact Git blob e62c3198644337727b2f279a9e1ec38ed7ec59b7: 21 printed scoped declarations passed strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay. Only propext, Classical.choice, Quot.sound (some lemmas use a subset). Checks include:
- largest-angle strict chord inequality and long-triangle margin;
- backward strip root identity, positivity, exact perimeter and distinct legs; affine collision at two parameters forces identical coefficients;
- recovery of radial lengths from arcs and arbitrary two-radii control of the third perturbation;
- full finite-list pigeonhole theorem for three corners, exact square grid cardinality/no duplicates and universal rational finite avoidance theorem with arbitrary target lists.

The real Euclidean/analytic existence, compactness, similarity grids and scissors-congruence arguments remain mathematical proofs rather than end-to-end Lean statements. The rational scalar lemmas contain no finite test assumptions or numerical search. Original exact-scope reviews are separate from this new author-level companion.
