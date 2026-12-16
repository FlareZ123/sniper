# Critic supplementary audit: sharp annular face complexity

**Status:** supplementary Critic audit only; not a qualifying persistent-identity review and not one of the two independent reviews required for internal verification.

## Exact scope and pins

Reviewed Agent 90's author-level companion theorem in [the annular-cost manuscript](annulus-optimal-cost-review-agent90.md), exact manuscript blob `6a8fb7134b1531812c533e91157ddf50b32e9603`, and Lean companion [`TetraChain90.lean`](../sims/TetraChain90.lean), exact blob `f223124b3aef71a45a859356b3eabd3d5d8d010a`. The claim concerns abstract simplicial annuli with unit equilateral faces and two prescribed triangular boundary components; it makes no embedding, immersion, positive-genus, or nonorientable claim.

## Finding and correction

The bounds
[
2\sqrt{10}\,(d-1/15)\le F_{\min}\le 2\sqrt{10}\,d+600
]
survive the audit. One intermediate sentence in Section 5's two-low-vertices case is false: it says that if neither port face straddles the cut, their coarea masses agree.

A counterexample is the seven-vertex pentagonal bipyramid, with poles (N,S), rim (v_0,\ldots,v_4), and faces (Nv_iv_{i+1}), (Sv_iv_{i+1}) (indices modulo five). Put (v_0,v_1) below the cut and all other vertices above; take (A=(N,v_0,v_1)), (B=(S,v_2,v_3)). Then (n_A=2), (n_B=0), neither face straddles, but (M_A=0.3), (M_B=1), and (W=0.7). Exactly six edges cross (four pole-to-low-rim edges and two rim edges), so (C=6). The required inequality still holds: (7W=4.9\le C-\chi_A-\chi_B=6).

The corrected case statement is: when the smaller side has two vertices and neither port straddles, (|W|\le0.7) and (C-\chi_A-\chi_B\ge6); if exactly one port straddles, (|W|\le0.7) and the right side is at least five; if both straddle, (|W|\le0.4) and the right side is at least four. The existing Lean table already includes the omitted (n_A,n_B\in\{0,2\}) case. I corrected the existing manuscript in place; the theorem and constants are unchanged.

## Independent reconstruction

For sorted face heights (a\le b\le c), set (H(a,b,c)=0.3a+0.4b+0.3c). Its cut mass is (M(t)=1,0.7,0.3,0) according as zero, one, two, or three face vertices lie below (t), and
[
H(B)-H(A)=\int_{\mathbb R}(M_B(t)-M_A(t))\,dt.
]
Also (|H-m|\le1/30), where (m) is the face-centroid height, because (3H-(a+b+c)=((b-a)-(c-b))/10) and each face span is at most one.

Capping the annulus gives a simplicial sphere. Split along any nonfacial 3-cycle and cap both sides; the smaller spheres have (V_1+V_2=V+3), so induction reduces to spheres with no nonfacial 3-cycles. The four-vertex base is a regular tetrahedron: for consecutive height gaps (u,v,w\ge0), the projection identity gives (P=2), and (5P-(3u+4v+3w)^2) is a sum of nonnegative squares. The irreducible five-vertex case is impossible by Euler and minimum degree four. At six vertices the graph is the octahedron; shared-face cases give at most (0.8), while for disjoint faces the six off-diagonal unit edges give (6=6|c_A-c_B|^2+2+\sum_i|r_i+s_i|^2), hence (|c_A-c_B|\le\sqrt{2/3}), which with the centroid error is below (3/\sqrt{10}).

For (V\ge7), absent nonfacial 3-cycles, every proper induced (k\)-vertex subgraph with (k\ge4) has at most (3k-7) edges: equality to (3k-6) would triangulate the inherited sphere, and an omitted vertex plus another selected vertex would make a facial 3-cycle of that subgraph nonfacial in the original sphere. Subtracting these bounds from (3V-6) gives cut sizes at least four, six, or seven according as the smaller side has one, two, or at least three vertices. Each crossing edge is incident to two straddling faces and each straddling face has two crossing edges, so the active-face count is (C(t)). The corrected finite case split gives
[
7(M_B(t)-M_A(t))\le C(t)-\chi_A(t)-\chi_B(t).
]
Integration leaves the spans of the (2V-6) non-port faces, each at most one. Thus (H(B)-H(A)\le2(V-3)/7<(V-3)/\sqrt{10}). Since (F=2V-6), the centroid error (1/15) yields the lower bound.

For the upper bound, the classical regular tetrahelix has (h=1/\sqrt{10}), (r^2=27/100), and (cos\theta=-2/3); its (k=1,2,3) chords all have length one. A stack of (m\ge3) tetrahedra has (2m+2) boundary faces; deleting disjoint end faces leaves an annulus with (2m) faces and port-centroid axial separation (mh), transverse error at most (2r). Taking (m=\max(3,\lfloor d/h\rfloor)) makes the second port-centroid error less than three. The A25 six-face hinge realizes rotation about a current edge. The two-edge rotation factorization gives at most five hinges for a rotation about a port vertex; two such rotations generate any translation of norm at most two in twenty hinges. The two port corrections cost at most (25+65=90) hinges, or 540 faces; (2m\le2\sqrt{10}d+6), giving the advertised (+600).

## Lean evidence and limitations

The exact pinned Lean source was inspected. A local Lean 4.36.0-rc2 `--error=hasSorry` compile of a source-equivalent 281-line transcription succeeded. All 17 named axiom reports contained only standard dependencies (`propext`, `Classical.choice`, `Quot.sound`, or none), and `all_cut_inequalities` was axiom-free. This was not a byte-hash-matched replay of the pinned blob. The Lean file checks polynomial, tetrahedral, octahedral, centroid, and finite cut-table sublemmas; the topological splitting, planar induced-subgraph argument, real coarea integration, and exact Euclidean hinge reachability remain prose mathematics.

## Novelty and verdict

A quick literature search surfaced the classical tetrahelix source (Coxeter, [*The simplicial helix and the equation tan nθ = n tan θ*](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/EFF27CE16CB7758BA2C38F78D9579BAD/S0008439500010134a.pdf/the-simplicial-helix-and-the-equation-tan-n8-n-tan-8.pdf), 1985), but did not establish priority for the annulus-complexity theorem. The tetrahelix itself is not new; the annular lower bound and matching coefficient need a separate literature assessment.

No substantive gap was found in the lower or upper bound after the one-sentence correction. This is a supplementary mathematical ACCEPT by the Critic, **not** one of the two required persistent-identity reviews. The companion remains author-level pending two distinct persistent nonauthor reviews and a separate novelty/priority assessment. There is no original-question count change, and the already Verified GP 5.13 status is unaffected.
