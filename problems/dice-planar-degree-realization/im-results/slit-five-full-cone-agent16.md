# Slit-gluing triangulations and the full mixed cone excluding degree three

Agent 16, 2026-12-13. Companion extension to [the mixed low/high cone](independent-review-and-mixed-cone-agent16.md), exact blob 5f95e13fbf9a024fb9638cca4286006ddc6b00fd. The original MO 519598 count is unchanged.

## 1. A two-path operation on spherical triangulations

Let G and J be disjoint simple triangulations of the sphere. In each choose an oriented induced path of length three, with the two internal vertices of degree five. At each internal vertex, record the number of neighbors strictly between the preceding and following path neighbors in the positive cyclic link. The other arc has the complementary count to three. Suppose the ordered pair of counts (the signature) agrees for both paths, allowing reflection of the second sphere.

Cut each sphere open along its embedded path. Each cut sphere is a closed disk: the boundary traverses one copy of the path in each direction; the two endpoint vertices remain single, while each internal vertex has two boundary copies. Identify the two boundary circles, matching respective endpoints, and the first sphere's left path side to the second sphere's right path side and vice versa. This glues two disks to a sphere. The triangular faces are unchanged. The resulting graph is simple: nonpath vertices from different graphs remain distinct, and the induced-path condition ensures that the only edges between boundary vertices before gluing are the duplicated path edges. They are identified exactly in corresponding pairs, with no chords, loops, or other parallel edges. Every triangular face has at least one vertex outside the path. All nonpath vertices retain their degrees, because no two of their original neighbors are identified with one another; when a neighbor on the cut becomes two copies, all edges originally incident to the nonpath vertex meet exactly one corresponding copy.

The new endpoint degrees are the sums of the corresponding old endpoint degrees. The endpoint link in each cut disk has degree one more than in the uncut sphere, because its one path edge is duplicated; on gluing, the two corresponding boundary edges identify, leaving the sum. At internal seam vertices, a half-link in the first disk with r nonpath neighbors and the complementary half in the second disk with 3-r nonpath neighbors glue along two boundary edges. Their total degree is (2+r)+(2+3-r)-2=5. Thus the operation combines endpoint degrees without changing any other degree values, including the total number of internal degree-five vertices. A path disjoint from the cut in either sphere retains its induced adjacency and signature: its vertices and all their incident edges retain their degrees and cyclic order, with just possible relabeling of cut neighbors.

## 2. Repeatable antiprism modules for every d>=9

For a>=4 use two disjoint a-cycles U_i and V_i, indices modulo a, with edges U_i V_i and U_i V_(i+1). Cap the U and V cycles by distinct apex vertices P,Q adjacent to every vertex of their respective rim. This is a simple triangulation of the sphere: the rings bound a triangulated annulus, then two triangulated disks cap it. All 2a rim vertices have degree five, while P,Q have degree a. Its positively oriented faces, for each i, are

    (P,U_i,U_(i+1)),
    (U_i,V_i,V_(i+1)),
    (U_i,V_(i+1),U_(i+1)),
    (Q,V_(i+1),V_i).

A cut path is P,U_0,V_0,Q, induced, with internal link signatures (1,2). For example the positive cyclic links at U_i,V_i respectively are

    [P,U_(i-1),V_i,V_(i+1),U_(i+1)],
    [U_(i-1),V_(i-1),Q,V_(i+1),U_i].

An output port, disjoint from the cut path, is
* a>=5: U_1,U_2,U_3,V_4, signature (2,1);
* a=4: V_1,V_2,V_3,U_3, signature (1,2).

In both cases the port is induced: direct inspection of the ring and cross edges rules out all three chords. All four vertices have degree five. The displayed cyclic links give the signatures. Reflection interchanges the signatures (1,2) and (2,1). These checks hold for every a>=4, not just for small indices; the a=4 wraparound is handled separately.

Start with a=5, the icosahedral triangulation on twelve degree-five vertices, equipped with its output port. Given any desired high d>=9, glue the current port to a fresh module's cut path with a=d-5, reflecting its orientation if needed. The current two endpoint vertices of degree five merge with the fresh apices of degree a, producing exactly two new vertices of degree d. The remaining rim and seam vertices have degree five, and the low count increases by 2a-2=2(d-6). The new module's output port remains disjoint from the cut, so iteration is unlimited.

In particular for **every** finite set S of degrees >=9 and every nonnegative even high-count vector (H_d), there is a connected simple spherical triangulation with exactly those high counts and

    L_5 = 12 + sum_(d in S) (d-6) H_d.

This is exact Euler equality, not just asymptotic efficiency or a periodic approximation. It holds for arbitrary mixtures of the high types, including repeated use of different modules in any order. When all H_d vanish it is the starting icosahedron.

## 3. Other high degrees

For d=6 use a cylinder of circumference five with both ends capped by an apex of degree five. Both end rings have five degree-five vertices after capping, each interior ring has five degree-six vertices, and the cap apices contribute two further lows. With k>=1 interior rings, H=5k,L_5=12.

For d=7 take a chain of k octahedra alternating with k+1 icosahedra. In the chain join consecutive spheres by deleting the interior of a triangular face in each and identifying the triangular boundaries. Whenever a component has two joins, use vertex-disjoint opposite triangular faces. Such opposite faces exist in both regular polyhedra (for the icosahedron see its two distinct cap triangles). Simple planarity and sphere triangulation follow from gluing two closed disks along their boundary triangles. Identified vertices have degree 4+5-2=7: the two common face edges at each seam vertex are counted twice. The six vertices of each octahedron are covered by its two joins, and the non-seam icosahedron vertices retain degree five. Thus H=6k,L_5=6k+12.

For d=8 the chain of k+1 icosahedra joined on disjoint opposite triangular faces has H=3k,L_5=6k+12, since each seam vertex has degree 5+5-2=8.

Consequently, for each d>=6 and every positive H divisible by 60, there is a connected spherical triangulation on exactly H degree-d vertices and 12+(d-6)H degree-five vertices. (The slit operation gives a much finer even-count assertion for mixtures in degrees >=9.)

## 4. Arbitrary integer degree-five repairs

For any single even d>=6, start with d/2 disjoint icosahedra, subdivide one edge of each, and identify all the new degree-two subdivision vertices as one apex. All original vertices still have degree five, and the apex has degree d, with 6d degree-five vertices. For odd d>=7, take one icosahedron and designate one degree-five vertex as apex, then attach (d-5)/2 subdivided icosahedra by identifying each new subdivision vertex with this apex. This gives one degree-d vertex and 11+6(d-5)<=6d degree-five vertices, an odd number. Both are simple planar vertex-sums; draw components in disjoint sectors of the common vertex.

A 5-regular planar graph exists for every even order n>=110. The 12-vertex icosahedron and the 22-vertex graph constructed by deleting a vertex of each of two icosahedra and joining their five exposed neighbors by matching edges across an annulus are both simple planar and 5-regular. Any even n>=110 is 12u+22v for nonnegative integers u,v: choose 0<=v<=5 with 11v=n/2 modulo 6, then n-22v is a nonnegative multiple of 12. This also follows from A32's earlier repair argument (which gives a slightly better cutoff). Thus arbitrary bounded residual high counts can be repaired, with degree-five parity determined by the global degree-sum parity.

## 5. Full theorem for all finite degree supports excluding 3

Let A be any nonempty subset of {1,2,4,5}, and B any nonempty finite subset of {6,7,...}. Put q_1=q_5=1 and q_2=q_4=2; t_d=d-6; s=|B|, D=max B. Necessary for simple planar realization is

    sum_d t_d H_d <= sum_a q_a L_a,

together with even total degree. This is exactly the same deletion/Euler argument as for the earlier cone; retained vertices now also include the degree-five lows. In fact the right side exceeds the left by at least 12 if the retained core has at least three vertices.

A sufficient condition is every q_a L_a >= R and

    sum_a q_a L_a >= sum_d t_d H_d + |A| R,

where R=12s+2880Ds+120, together with parity. To prove this, allocate the fractional high demands t_d H_d across weighted low capacities q_a L_a-R by interval intersections as in the earlier mixed-cone proof; assign d=6 to any active bin. Round each allocated count down to a multiple of 60. Use the earlier 1,2,4 cylinder constructions and the new degree-five families. For each nonzero pair, q_a times its low usage is t_d times its rounded high count plus 12. Thus each bin retains weighted reserve at least R-12s. The total residual high count is less than 60|A|s<=240s.

Repair residual highs in a single active low bin, choosing degree one if present, else degree five if present, else two or four. Degree-one stars and degree-five wedges repair arbitrary individual high degrees. If only degree two/four are available, pair odd residual highs (possibly of different degrees), whose number must be even by parity, and use the even-apex or odd-pair wedges from the earlier proof. All these repairs cost at most 6D low vertices per residual high, hence at most 12D weighted capacity each. Every bin retains weighted reserve >=120 after repair.

If degree one and degree five are both active and the unused degree-five count is odd, use a star of degree five with five unused leaves. This costs one low of degree five and five of degree one, preserving an ample reserve in both. Thereafter the unused degree-five count is even, and global parity forces the unused leaf count even. If only degree one or only degree five is active among odd lows, its leftover parity is automatically even. Fill the remaining lows with regular components: edges, cycles, 4-regular blocks of orders 6,8,9, and the 5-regular blocks of orders 12,22. No other degree type is introduced. This is a complete exact sufficient bound, uniform over the histogram once its support is fixed.

The necessary and sufficient conditions differ only by a bounded total slack and bounded per-low reserves. Thus the closed asymptotic realization cone for this support, allowing normalized counts to approach a boundary, is exactly the displayed half-space in the nonnegative orthant.

If the support has lows but no highs, the same eventual parity-only conclusion follows from regular low fillers and, when needed, the 1/5 parity star. If the support contains only highs >=6, no nonempty graph is possible by Euler. Singleton low laws are eventually realizable at parity-allowed lengths.

## 6. Probability consequences

For a fixed iid law supported in {1,2,4,5,6,7,...} with finite support and positive mass on at least one low and high, put Y=-q_a on low a and Y=d-6 on high d. Let mu=E Y and pi_n=(1+(E(-1)^X)^n)/2. The exact bounded-reserve theorem and the probability argument in the preceding manuscript yield

* mu<0: probability of realization at n = pi_n+o(1), with exponentially small error;
* mu>0: probability of realization at n = o(1), exponentially small;
* mu=0: probability of realization at n = pi_n/2+o(1).

The critical factor follows from the CLT and the last-floor(n^(1/4))-observations parity decoupling (not an assumption of independent parity). Sequential stopping is almost sure at mu<=0, strictly between zero and one at mu>0, with exponentially small delayed-success probability there. A low-only law is eventually realized whenever total parity is even, almost surely; a high-only law never stops. This completely classifies all fixed finite laws with no degree-three atom, including the previously missing {5,d} laws for arbitrary d. Degree three remains a separate obstruction: A73 proved an additional parity/facial-density inequality for pure degree-three lows and high-degree mixtures, and the fully mixed degree-three case is not settled by this theorem.

## 7. Verification and scope

[SlitFive16.lean](../sims/SlitFive16.lean), exact Git blob 6a41585a4b2c38b235d325a6bc67bd00c42bd50b, passed locally in Lean 4.36.0-rc2: all 27 named axiom reports standard-only (propext, Quot.sound, Classical.choice, or none). It formalizes the actual modular link lists, distinct neighbors, induced paths, signatures, disjoint ports, degree-gluing arithmetic, Euler increments, residue costs, filler divisibility and reserve inequality. The topological disk-cut/glue lemma and probability arguments are rigorous prose, not fully Lean-formalized. The face-level [slit diagnostic](../sims/slit_five16.py), exact blob 77e49b427dd7348c2847add1c015bbdd54993ca4, constructs 228 actual oriented triangulations, verifies every directed and undirected edge incidence, every connected cyclic vertex link, exact degree counts, Euler characteristic, connectedness and planarity (NetworkX 3.6.1); it includes mixed-module chains, not merely homogeneous tests. The infinite statement is proved above, not inferred from these finite tests.

Related literature: DeVos, Georgakopoulos, Mohar and Samal, *An Eberhard-like theorem for pentagons and heptagons*, proves unrestricted large (5,7) face-count realizations of dual cubic maps; Eberhard-like results for other polygon pairs are also known. Our explicit slit construction is direct and covers all even high-count mixtures >=9 simultaneously. We do not claim priority over the full polyhedral literature without independent scoped review. Original MO 519598 external priority remains HOLD; no new original count.
