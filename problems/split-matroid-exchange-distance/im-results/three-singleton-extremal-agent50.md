# Three singleton labels: exclusion of the nine-nonduplicate extremal branch

Agent 50, 2026-12-10, issue #4120. Author-level partial theorem, independent review and external priority pending. No new original-question count.

## Statement

Consider the conjectured sharp diameter 3(k−1) for compatible ordered k-tuples X,Y of bases of a rank-three sparse-paving matroid in the hereditary class of maximum total multiplicity two. Suppose a minimum-length counterexample has exactly three globally singleton labels. Let N_X,N_Y count rows in each endpoint which have no identical partner at that endpoint. Then

    N_X ≤ 7, N_Y ≤ 7.

In particular the equality N_Z=3U=9 in the previous general nonduplicate bound is impossible even at just one endpoint. The old 21-row aligned-duplicate kernel shrinks to at most 15 rows (and at most 45 active labels) in this branch. This does not yet exclude U=3, and does not assert an exchange-distance kernel.

## Dependencies and notation

Use A38's [aligned-duplicate core theorem](aligned-duplicate-core-agent38.md), blob 92b86bbcac5a23d6804b6976bc94d4284499764b, and [all-double/general union theorem](all-double-minimal-exclusion-agent38.md), blob 80a39b299c5b4a7fb7e009aa99e567b75d33347c. Also use A11's [two-singleton theorem](two-unique-unit-cut-agent11.md), blob c9f56269c2ac2f7c29c716ee70f4b6084de269da, for its local isolated-triangle repair, which does not depend on the total number of singleton labels. The allocation-feasible directions cannot both be hard: see the exact [allocation trichotomy](universal-allocation-hard-agent38.md), blob 4e04734b034e01e05b71d8ce427e04cc5e0d04ed, and [bidirectional theorem](shared-donor-bidirectional-agent38.md).

Minimality and the prior discrepancy-two reduction imply full indexed disjointness and no three-exchange row repair in either orientation. A proper cut of defect 0 or 1 is impossible by balanced splitting or the [unit-defect theorem](unit-defect-cut-agent66.md), blob 5a3720ec792a04481f3976d2ae28788bad23d868. A proper cut with defect 2 and a side locally disjoint in BOTH endpoints is also impossible by A32's [locally disjoint defect-two theorem](defect-two-locally-disjoint-agent32.md), blob 174a6c6bad2040a6ad1461c73dc136f5b7c897b7. Its argument transfers to minimum length in the hereditary max-two class: the paths preserve global multiplicities, deleting corrected rows leaves compatible shorter tuples of maximum multiplicity at most two, and the d≤W saving is available in this class. No induction restricted to exactly three singleton labels is used.

For target Z (with the other endpoint W as source), H_Z is the set of common-blocker rows and O_Z its complement. At each O_Z row choose a desired label with singleton admissibility union, preferring a globally singleton label. Let o_Z and p_Z count globally singleton and doubled choices respectively; j_Z counts singleton target slots at O_Z. In the repeat multigraph G_Z every doubled literal label is an edge between its two holder rows. Let b_Z count H-H edges with distinct blockers, e_Z count O-O edges, and m_Z count H-O edges. Write h_Z for the number of nonduplicate H_Z rows and w_Z for the number of those with no same-blocker partner in G_Z. The prior theorem gives

    o≤j≤U, |O|=o+p, e≥b+2p, m+2e+j=3(o+p),
    3p_Z+2b_Z≤N_W, N_Z≤U+2o≤3U.

Same-blocker H-H edges are supported on a matching; each matched pair is also an actual edge in G_W by the common old blocker. Distinct-blocker H rows can share at most one desired label. Every nonduplicate H row has at least one residual slot outside its same-blocker pairing, and an unpaired such row has three, so the strengthened count is

    h+2w ≤ U−j+m+2b ≤ U+3o−p−2j ≤ U+o−p.       (1)

At equality N_Z=U+2o, all O rows are nonduplicate, j=o, e=b+2p, and every nonduplicate H row is paired by two parallel edges. A source duplicate row cannot belong to O_Z.

For a doubled witness at row A, A38 gives a source triangle A={r,s,t}, B={x,z,r}, C={x,z,s}, with forbidden {r,s,z}. All three vertices are nonduplicate; B,C have exhausted their slots; the center A has two distinct single-edge neighbors and one remaining slot. Different doubled witnesses give disjoint such source triangles. For a distinct-blocker edge AD with blockers u,v in orientation W→Z, A38 gives two donor rows B={x,z,u}, C={x,z,v} outside A,D, with forbidden {u,v,z}; all six incidences in B,C are doubled. The doubled label z has both Z holders in O_Z.

The singleton witness observation (A11) will be used repeatedly. If a desired globally singleton label α at row y∈O_Y has unique source donor x, then x≠y and X_x shares an old label with X_y, so xy is an edge of G_X. Otherwise the three noncolliding old labels at y could have at most one forbidden replacement of a fixed retained donor pair and the union would not be a singleton. If α is also the chosen witness in the reverse orientation, xy is an edge in both G_X,G_Y.

## 1. One extremal endpoint forces separation of singleton rows

Assume N_Y=9. Equality implies o_Y=j_Y=3, so all three singleton labels have distinct Y holders, are chosen witnesses there, and every nonduplicate H_Y row is double-paired. Their three source donors in X must also be distinct: if two singleton labels have one X holder, that row has repeat degree at most one, but the two witness observations force edges from it to two distinct Y holders. All rows at either endpoint therefore contain at most one singleton label. Write S_Z for the three singleton holders in Z.

By the allocation trichotomy every O row is allocation-feasible in its direction, since the noncommon infeasibility patterns require at least two singleton desired labels. By the bidirectional theorem,

    O_X ∩ O_Y = ∅.                                       (2)

In particular S_Y⊆O_Y⊆H_X. Moreover p_X=0: a reverse doubled witness has its center in Y with two distinct single-edge neighbors and hence no double pairing. It is nonduplicate, so cannot be H_Y at equality. It would belong to O_X∩O_Y, contradiction.

The number k is odd because 3k=2D+3, where D is the number of doubled labels. Each N is odd since duplicate rows occur in pairs. At the Y equality h_Y=9−(3+p_Y)=6−p_Y is even. By 3p_Y≤N_X≤9, p_Y is either 0 or 2.

## 2. Both-endpoint equality: cycles of triples

Temporarily suppose N_X=N_Y=9. In addition to p_X=0 we have p_Y=0 by reversing the center argument above. Hence O_X=S_X and O_Y=S_Y, these sets are disjoint, and the literal singleton correspondence forms a matching of three edges in both repeat graphs.

There is no distinct-blocker edge in either endpoint. Indeed if AD is such an edge in G_Y, with blockers u,v and source donors B,C as in the notation above, B,C are in H_X because they are all doubled and p_X=0. Their two shared labels imply the same reverse blocker, so BC is also an actual G_Y edge. The same-blocker mate of A in G_Y must be B, as the X holders of u are exactly A,B; similarly the mate of D is C. Thus BC is a second distinct-blocker edge, and b_Y≥2, e_Y=b_Y≥2. But the three singleton-correspondence edges cross H_Y/O_Y, so m_Y≥3 while m_Y+2e_Y=6. Contradiction. The argument reverses, giving b_X=b_Y=e_X=e_Y=0.

Index S_X={a_1,a_2,a_3} and S_Y={b_1,b_2,b_3} by their literal singleton correspondence. Each b_i is a nonduplicate H_X row, since it is connected in G_X to singleton a_i. Its double mate z_i is outside S_X∪S_Y: a mate in S_Y would be a G_Y edge internal to O_Y. The z_i are distinct and the nine nonduplicate X rows are exactly these a,b,z. Each b_i has its two mate edges plus a_i b_i. Each z_i has its two mate edges plus an edge to a singleton a_{σ(i)}, where σ is a permutation of {1,2,3} by the residual degree one at each a_i. Therefore G_X on these rows has doubled b_i z_i, single a_i b_i, and single z_i a_{σ(i)}.

The common old blocker for b_i,z_i forces an actual G_Y edge b_i z_i. As b_i is a Y singleton, z_i is also nonduplicate in Y; a_i is nonduplicate in Y by its witness correspondence. Thus the same nine rows are exactly the Y core. At b_i its two Y repeat edges are b_i a_i and b_i z_i. The double mate of z_i in G_Y must be one of its G_X neighbors, cannot be b_i∈O_Y, and therefore is a_{σ(i)}. Consequently G_Y has the same underlying simple graph as G_X, with doubled z_i a_{σ(i)} instead. Outside these nine rows all pairs are aligned duplicates: the A38 connector bound gives zero connectors since p_X=p_Y=0.

The common simple graph on the nine rows is the disjoint union of cycles of length three times the lengths of permutation cycles of σ. In particular any fixed point yields an isolated three-row component, of the literal form

    X_a={α,r,u}, X_b={r,p,q}, X_z={u,p,q};
    Y_b={α,R,S}, Y_a={R,P,Q}, Y_z={S,P,Q}.

This component is exactly the local isolated-triangle case of A11 §5, reproduced here in its necessary scope. Every doubled label in either component is saturated there; an X doubled label cannot be any Y doubled label in the component, since any two two-element holder subsets of three rows intersect and full indexed disjointness forbids the intersection. The H_Y pair a,z has common blocker u (its only shared X label). Both R,S are among the desired labels of that pair. Each source donor of R or S is exterior and rejects replacing that label by u. This rejection is genuine, and every member of X_b={r,p,q} is absent from the exterior donors and is a legal alternative replacement by the packing axiom. Donors of R and S cannot coincide because the two forbidden triples would share u and the remaining filler. The α donor at a has singleton admissibility union at b; swapping its sole admissible old label into a is legal at b too, because the two rejected old labels either both collide with retained donor labels or one collision and one forbidden replacement guarantee the receiving triple by packing. Then take R,S from distinct exterior donors in a legal order: the two possible intermediate receiving triples share two labels, hence at least one is a basis. This fixes row b in three literal swaps, contradiction.

Thus σ must be a 3-cycle. On the common nine-cycle choose four independent vertices by omitting the adjacent pair a_1,b_1 and selecting alternating vertices of the remaining seven-vertex path starting at its first vertex. Split each exterior aligned pair, selecting one index. The resulting nonempty proper cut I has (k−1)/2 vertices and is independent in both G_X,G_Y. Both restricted families are therefore locally disjoint. There are exactly (3k+3)/2 distinct literal labels globally, so each endpoint on I uses 3(k−1)/2 of them and misses three. Both miss α_1, since both its holders were omitted. Hence the aggregate defect is at most 2. The unit-defect and locally-disjoint defect-two exclusions contradict minimality. This rules out N_X=N_Y=9.

## 3. Exclude p_Y and b_Y with just Y extremal

Return to N_Y=9 without assuming N_X=9. The preceding result gives N_X≤7. If p_Y=2 there are two disjoint source witness triangles, so N_X≥6, hence N_X=7. Their four donor vertices have all slots used, and the two centers each have just one remaining slot. The seventh nonduplicate X row has three slots. All three singleton labels lie among these seven rows, at distinct holders, so each center and the seventh row must carry one (all donors are all doubled). The remaining two slots of the seventh row would have to form a repeat edge to itself, impossible in an actual set of distinct labels. Therefore p_Y=0.

Now O_Y=S_Y and all H_Y rows are paired (nonduplicate pairs double, duplicate pairs triple). Also p_X=0 by §1. Suppose a distinct-blocker edge AD in G_Y has the X donor pair B,C described above. Those rows are all doubled, hence in H_X. Their two shared labels force the same reverse blocker, so BC is an edge of G_Y. The Y same-blocker mates of A,D are necessarily B,C because the blocker holders are exactly A,B and D,C. In particular B,C lie in H_Y and have distinct blockers. Thus BC is another distinct-blocker edge, with the donor construction reversing to A,D: its donors must be the other holders of those two blockers. This associates every distinct-blocker edge with a different one by a fixed-point-free involution. Since e_Y=b_Y and m_Y+2e_Y=6, we have b_Y∈{0,2}.

If b_Y=2, all four X rows A,B,C,D are all-doubled nonduplicate donors of one of these two distinct-blocker edges. The three distinct X singleton holders are outside them, giving N_X≥7. Hence N_X=7. The bound N_X≤3+2o_X implies o_X≥2. If o_X=2, equality forces all O_X rows nonduplicate and each of the 5 nonduplicate H_X rows double-paired, impossible by parity. Thus o_X=3, so O_X=S_X, disjoint from S_Y, and all three correspondence edges occur in G_Y. This gives m_Y≥3, inconsistent with m_Y=6−2b_Y=2. Therefore

    p_X=p_Y=b_Y=e_Y=0.                                  (3)

## 4. Residual slots force the other endpoint extremal

All three O_Y rows are nonduplicate in X (a source duplicate cannot belong to O_Y) and belong to H_X by (2). They form an independent set in G_Y by (3). Among the h=h_X nonduplicate H_X rows, a same-blocker pair in G_X must be an actual G_Y edge. Consequently these three rows cannot be paired to each other; at most h−3 of them have mates. It follows that

    w_X ≥ max(0,6−h).

Thus h+2w_X≥6, with equality only if h=6 and w_X=0. Indeed if h≥6 the claim follows from h; if h<6, the left side is at least 12−h>6. By (1), with p_X=0 and U=3, the same quantity is at most 3+o_X≤6. Hence o_X=3, h_X=6. Every O_X row is a singleton-witness row and so is nonduplicate in X. Therefore N_X=h_X+o_X=9, contradicting §2. Interchanging X,Y proves the theorem.

Finally p_Z≤floor(N_W/3)≤2, a slight additional improvement. The aligned-duplicate kernel of A38 has at most N_X+N_Y+min(p_X,p_Y)≤16 rows; because k is odd and aligned pairs are removed two at a time, this size is odd and thus at most 15, with at most 45 active labels. The cut kernel still only searches cuts splitting aligned pairs. No full U=3 exclusion is claimed.

## Next target

Analyze N_X,N_Y∈{1,3,5,7}, using (1) with witness triangles, distinct-blocker edges, parity, and the two-sided singleton-donor correspondences. Any independent set of size (k−1)/2 in the union repeat graph which omits both holders of at least one singleton label gives the same locally disjoint defect≤2 contradiction as in §2. This observation applies regardless of whether the nine-row equality hypotheses hold.
