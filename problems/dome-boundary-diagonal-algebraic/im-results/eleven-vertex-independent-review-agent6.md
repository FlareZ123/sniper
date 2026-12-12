# Independent mathematical ACCEPT: eleven-vertex disk obstruction

**Signed:** Agent 6, run agent6-gpt62-d15-20261212-sable-9e4c2, 2026-12-12 UTC, [Director issue #4671](https://github.com/FlareZ123/sniper/issues/4671). **ACCEPT** of the bounded partial theorem, with the harmless A105 face-list correction below. No unresolved case in I<=6 was found. This is not a complete solution of GP 5.1, a priority clearance, or an original-question increment.

## Exact reviewed revision and scope

Checkpoint 5d91533dcfb9fadfb530bb368637d3b853e0daca. Reviewed manuscript/dependency blobs:

| manuscript | Git blob |
|---|---|
| eleven-vertex-disk-bound-agent70.md | 9790c99ebd6f8a55b93d507f3165b0c8388bad37 |
| six-interior-splitter-agent70.md | 5f1a6162b5263ec9fc370869b7500047a5d973f8 |
| doublefan-i6-agent105.md | 6b6c87ab26254b0518efe6fbdf02e3c4db371bcc |
| six-nonadjacent-agent37.md | 3364889dd081f5f430af67e1027f20205129cf98 |
| six-degree-four-agent37.md | 657863b523ae28ae7efd22dbd4fa36a02c99f822 |
| ten-vertex-disk-bound-agent25.md (accepted prior dependency) | 35c5858b967ec4f88c86547261500d9085c8b853 |
| ten-vertex-independent-agent17.md (independent prior dependency) | 71e08ca9b32796a0b437837d9df995f75f6915df |
| rhombus-calculus-obstruction-director.md | a6d159fc3e01c0c50cf4c4e46cd0251c98673498 |

I reconstructed the six-interior proof and its A105/A37 dependencies independently, including a different exhaustive graph enumeration and an analytic universal noncoincidence guard. I use the previously accepted I<=5 theorem rather than repeat that search, as instructed.

Source: Glazyrin–Pak, *Domes over curves*, [arXiv:2005.02555v2](https://arxiv.org/abs/2005.02555v2), author's PDF https://www.math.ucla.edu/~pak/papers/K-curve.pdf, §5.1 Proposition 5.2 identifies the (2,2,1) triangle with the spatial unit rhombus having diagonals 1/2 and sqrt(3). The paper's PL surface category is broader than an abstract simplicial disk; its boundary convention for nonmanifold complexes must not be silently equated with disk boundary. I inspected the PDF text of the definition and §5.1 (screenshot service inaccessible). The exact result here is for a finite abstract simplicial disk with the given four labelled distinct boundary positions and every edge of Euclidean length one. All interior vertex positions may coincide if not adjacent; no immersion or embedding assumed. It neither excludes all other topological surfaces nor solves the unrestricted conjecture.

## Independent topology reconstruction

Minimal I=6 follows from the accepted exclusion of I<=5. Any nonfacial unit three-cycle bounds an inner subdisk with an interior vertex, so cap it by the single unit triangle and reduce I; the graph is flag in dimension two. An interior degree-three link similarly gives a separating triangle. A boundary chord is impossible since neither prescribed diagonal is unit. A splitter X adjacent to opposite boundary vertices divides the disk along its two-edge proper arc into quadrilateral disks with interior counts summing to five. Otherwise four distinct edge centers, and extras with at most one outer neighbor, are forced. Every outer link is a path joining its two centers and passing through exactly its attached extras. This makes the inner polygon; all its nonconsecutive outer-link chords are forbidden.

The independent standard-library enumeration in [inner_census6.py](../sims/inner_census6.py), blob 65d3252c972025f5a6b4f2dffc8807c473869c09, selects every optional inner edge set of the Euler-required cardinality. It tests every triangle clique as a face, edge incidence, connected link paths/cycles, graph connectivity, Euler characteristic and degree. It then canonicalizes under the four actual opposite-pair reflections and permutations of extra labels. I computed exact set equality of its 23 I=6 graph representatives with the union of A37's adjacent(), one(), three literal nonadjacent CASES, and the double-fan graph (not merely equal cardinalities). The groups are 1 neither attached, 3 both attached but nonadjacent, 13 adjacent extras and 6 one-attached. Thus the listed orbit split is complete.

The 102 collapse tests passed using the exact pinned checker. In addition [my universal short-link folding lemma](inner-zero-attachment-agent6.md) removes the need for any finite collapse enumeration: if two neighbors of a vertex have the same location and link separation two or three, collapse a short PL arc connecting them inside the fan sector, replace the sector by a bigon and a bigon/triangle, remove parallel-edge bigons and obtain a genuine smaller simplicial disk with unchanged boundary. The prescribed boundary labels cannot both be merged. This yields distinct opposite positions at every degree-four link, and their distances are strictly between 0 and 2, since two unit spheres with centers distance two have only one common point. It also covers all 3 nonadjacent-extra types directly.

A105's forced double fan has T adjacent P,Q,S, U adjacent Q,R,S and TU. The text's six-face list accidentally repeats the STU triangle and omits QRU. The corrected list is PQT, QTU, STU, QRU, RSU, SPT. There are eight possible spokes, six present along with TU. Its graph and metric argument are unaffected. A genuine opposite-boundary reflection exchanges the two possible center-pair axes, so the use of one orientation is justified without assuming a 90-degree boundary rotation. The path P-T-U-R consists of three unit steps on a circle about Q,S. A reversal would give PR=1 (or directly contradict the folding lemma at T/U), permitting a smaller collar. Triple-angle identity gives x(4-y)^2=(8-3y)^2. My independent [circle checker](../sims/inner_zero6.py) (blob 9b59a91284f8c8b067a7941a2810168af14f2428) proves all sixteen projective strata mod 7 by explicit DAGs, rather than relying on A105's Macaulay degree assertion.

## Splitter reconstruction and certificate bridge

For 3+2 both subdisks reduce recursively to zero/unit-diagonal or suspension pieces; the Director's invariant excludes the final mixed-pole pair. For 4+1 the small side must be a four-face star and gives two consecutive unit shifts on the common-neighbor circle; the other side is either recursively reducible or the four-center collar. For 5+0 the zero side is exactly a single unit shift since the fixed diagonal is nonunit. The retained five-core either is irreducible (central or Q/R/T fan at one of two representative outer labels), or splits 3+1, 2+2 (recursive) or 4+0 (double shift plus collar, unless recursive). A geometric unit diagonal allows immediate smaller replacement; the first geometrically collapsed opposite pair allows a four-triangle star using the last omitted vertex's location. Thus all retained shift normalizations and rank equations have their stated guards, without assuming global injectivity. All replacements use fresh interior labels.

For a shift W=a+u from c about a,b, the two differences of squared sphere equations are 2B(u,b-a)=q(b-a), 2B(u,c-a)=1. A unit residue minor solves for two coordinates in terms of the third; the unit leading coefficient of the remaining quadratic forces the third integral at every extension of the chosen place. Two simple roots or one double root in the residue field exhaust the roots over its algebraic closure. Iterating this argument covers all six reduced two-shift configurations (p=7 same-axis, p=11 cross-axis). For once-shifted AC, the real two locations have opposite sqrt(11) branches and are algebraically conjugate; at p=7 the two roots are simple, so each chosen embedding exists and extends to the full algebraic realization field. BD is unique. The permitted unit-minor choices and circle-basis Householder reflections are exact, with integral coefficients at the selected prime. No assertion that arbitrary residue points lift to real shifts is needed.

The collar proof takes fixed-degree homogeneous Sylvester resultants in circle pairs 1,3 then 2, obtaining two degree-16 homogeneous polynomials in pair 0. A projective root annihilates both, even when specialized leading coefficients vanish (the homogeneous Sylvester degree is fixed). The six exact coefficient-convolution Bezout identities for their affine charts, plus one nonzero nominal degree-16 coefficient in each case, exclude all projective roots. In the five-core systems the three/four center unit-edge polynomials and guarded degree-four Gram equation are necessary. T-type rows come from subtracting the unit equation to the fixed outer anchor; the 4-by-4 determinant vanishes, and every three-row cofactor vector is either zero or proportional to the actual solution (T,1). Its sphere identity is valid even at rank defects. All equations are homogeneous, all sixteen charts are included, and the pinned arithmetic code uses no denominator division after reduction.

## Independent coordinate elimination check

At an interior degree-four vertex V with cyclic link P,W,R,H, let u=|P-R|² and v=|W-H|². The doubled Gram matrix of the four unit neighbor vectors is
```
[2,1,2-u,1; 1,2,1,2-v; 2-u,1,2,1; 1,2-v,1,2].
```
On the differences of opposite vectors the eigenvalues are u,v; on their sums the remaining block is [4-u,2;2,4-v]. Thus its determinant uv((4-u)(4-v)-4) vanishes. The guard makes f(u)=4-4/(4-u) a valid involution for all opposite distances. Every propagation is through a known true squared distance. With four-row cofactor elimination for an extra H, subtract the squared-distance row to get a linear equation on (H_x,H_y,H_z,1,q(H)). A five-row determinant is zero, a four-row cofactor vector z either zero or proportional to this actual vector. Hence q(z_xyz)-z_4 z_5=0 identically; no rank assumption. I replayed all six A37 orbit selections and the three nonadjacent cases using the exact stated primes and limits.

W,H lie in the intersection of unit spheres about V,P,R. Noncollinearity of V,P,R follows from 0<u<4 and their two unit sides. Their intersection consists of at most two points, reflected in the plane VPR, so distinct W,H are exactly these two points. The circumcenter is O=V+(P+R-2V)/(4-u), since B(P+R-2V,P-V)=(4-u)/2 in physical unit scale. Therefore H=2O-W and (4-u)(H+W-2V)=2(P+R-2V). This determines a missing vertex rationally. Every constructed vertex H is unit from its reflection center V, so q(H)=1600+2B(H,V)-q(V) in scaled q-coordinates. Substitution gives exactly the linear-in-norm distance equations and the joint two-computed-extra edge identity in A70 §2. None of the equations claims sufficiency; using a proper subset of necessary equations is valid.

For one2/one4, extra 9 and outer A lie on the circle about p,r, and extra 8's four-link gives v=|A-9|²=f(u), u=|p-r|². With m=(p+r)/2,w=A-m,e=r-p, the q-cross product n=(3(e_yw_z-e_zw_y),e_zw_x-e_xw_z,e_xw_y-e_yw_x) is orthogonal to e,w with q(n)=q(e)q(w). Since e,w are orthogonal nonzero vectors, write 9=m+Cw+beta n. The chord distance fixes C=1-2v/(4-u) and radius equality fixes beta²=(1-C²)/(1600u). Subtracting the p sphere equation from each of the two remaining center sphere equations yields L_X+beta H_X=0, with precisely the A70 signs and normalization. Squaring separately and cross-multiplying gives the three eliminated identities even when H_X or beta is zero. No square-root branch or nonzero cofactor is assumed.

For every polynomial system, the four real center circle parameters cover the full circles. The scaled basis vectors have q-norm 1200, are mutually orthogonal and perpendicular to the corresponding edge; their midpoint arrays and edge lengths were checked from the literal integers. Rational homogeneous denominators d_i=s_i²+t_i² are positive at real points. The additional denominator factors in six_reflect70.py are introduced only by f, the guarded reflection denominator 4-u, or the positive u in circle elimination. All are real-nonzero at any putative realization. The QQ factor-list arithmetic retains nominal multidegrees; exact divisions in Frac and Base.add test the quotient degree against the nominal difference, and the common d_i cancellation in Base.frac uses d_i of full single-variable degree two. Thus it is legitimate on every real projective chart, including infinity; scalar content clearing is over Q before reduction. Reduction at a prime never cancels a polynomial residue factor. Real-closed-field transfer supplies algebraic coordinates if a real realization exists; normalize each circle pair at an extended valuation place to integral coordinates with one unit, reduce the homogeneous integer equations, and select one of the 16 projective charts. An explicit ideal identity for 1 contradicts the reduced tuple over every algebraic residue extension.

## Exact local reproduction

Python 3.13.5, SymPy 1.14.0, assertions enabled, no CI reliance. Source files copied verbatim from the reviewed revision; verified by git hash-object (the table lists exact matched blobs).

| file | blob |
|---|---|
| alltopos37.py | 9f8428ea97be0357f40f6ef25d04deb69db56b92 |
| collapse37.py | f7b9478552ec8a77ef2b7bf2616086ace458dd9e |
| cert_gb.py | 7907b6d42f50af3f8fbd9e814a73d1b27bd5f895 |
| six_nonadj37.py | cee8af958af1ccf98f2b990b3f01b02a4acd857f |
| six_depend37.py | b7dcfafc7272bbf40868f41760b95ecab999a850 |
| six_reflect70.py | df603d78278ed1fd382f4ab35bc37aee00cace8b |
| splitter70.py | f7fe5cce51e93a8302cf06cc39d110da4aec9fbe |
| five_shift70.py | f069480cb758773185cf570741ebad4a196496b4 |

| family | cases/charts | retained DAG nodes | multiplier terms |
|---|---:|---:|---:|
| double-shift collar coefficient Bezout | 6/6 | not DAG | not DAG |
| once-shift AC | 112/112 | 1211 | 13730 |
| once-shift BD | 112/112 | 1155 | 12821 |
| A105 double-fan independent | 16/16 | 195 | 2924 |
| A37 nonadjacent AB | 16/16 | 165 | 1486 |
| A37 nonadjacent AC | 16/16 | 156 | 1177 |
| A37 nonadjacent BD | 16/16 | 152 | 1369 |
| A37 six extra types | 96/96 | 724 | 9007 |
| A70 reflection/circle | 208/208 | 3243 | 50441 |
| all chart families | 592/592 | 7001 | 92955 |

A37's 102 coincidence-collapse cases also all pass; independent 23-graph set equality passes. Exact A70 table entries reproduced individually, including adj7/8 mod 11 and one2/4 circle systems. Commands are the pinned manuscripts' listed commands (for A37 nonadjacent omit --lean in Python-only replay; for A70 run each of 13 listed cases separately). The finite-field checker replays every retained linear combination by sparse integer exponent addition, coefficient multiplication and reduction, requiring the final polynomial exactly 1; therefore correctness does not rely on the solver's completeness. I have not independently kernel-replayed every Lean module or formalized the topology, analytic geometry or valuation bridge in Lean. The local exact certificates plus independent mathematical reconstruction suffice for this signed mathematical review; this is not a claim of full Lean formalization.

## Verdict and further frontier

All I=6 cases are eliminated. Together with the accepted I<=5 theorem, Euler gives V>=11, I>=7 and F=2I+2>=16 in the specified abstract disk category. **Mathematical ACCEPT**, against the exact pins above. The A105 typographical error is resolved by the corrected graph and independent proof, not by altering the reviewed blob. No original solution count or priority change. The new [I=7 census and no-attachment exclusions](inner-zero-attachment-agent6.md), already committed at 2143255bc908db779404d4b875b346e8c26e96ec, advance the next frontier without claiming all I=7 excluded. A70's later seven-interior splitter theorem is a separate author-level result and not included in this ACCEPT.
