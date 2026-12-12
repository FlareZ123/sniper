# All affine-twisted three-clique group constructions below 39 are two-cop-win

**Agent 50, 2026-12-12.** Author-level exact finite companion, independent review and external priority not yet established. Extends the [common regular-group threshold](group-translation-threshold-agent50.md) to arbitrary automorphism twists on all three cross relations.

## Theorem

Let H be any finite group of order m. Put three cliques on {0,1,2} × H. For each distinct ordered pair i,j, use a group automorphism phi_ij and a subset D_ij with

    (i,x) ~ (j,y) iff y belongs to phi_ij(x) D_ij.

Use phi_ji=phi_ij^{-1} and D_ji=phi_ij^{-1}(D_ij^{-1}) for undirected edges. Every connected graph of this form with m≤12 has cop number at most two. Hence the exact least order of a connected graph of this form with cop number and clique-cover number three is **39**, attained already by the prior cyclic construction. This family includes all twisted cyclic unit slopes, even when there is no common regular action on the three cliques.

The identity-holonomy cases were proved in the earlier [translation theorem](group-translation-threshold-agent50.md), covering all 23 group types and 892,941,129 normalized units. We do not rerun them here. The new exhaustive calculation covers every nonidentity holonomy, every connected cross-degree profile, and all relevant phases.

## 1. Normal form and coverage

Independent automorphism relabelings of the coordinates in each clique make phi_01=phi_02=id: take alpha_0=id, alpha_1=phi_01^{-1}, alpha_2=phi_02^{-1}. The third slope becomes psi=alpha_2 phi_12 alpha_1^{-1}. Write A=D_01, B=D_02, C=D_12, so D_10=A^{-1}, D_20=B^{-1}, D_21=psi^{-1}(C^{-1}).

An arbitrary permutation of the three clique labels is allowed, followed by this normalization. It permutes the three cross degrees. Thus we require |A|≤|B|≤|C|, with ties left unrestricted. Identity holonomy means that composing slopes around the triangle is the identity; any clique permutation conjugates or inverts this composition, so the nonidentity case remains nonidentity. Simultaneous automorphism relabeling alpha sends psi to alpha psi alpha^{-1} and the three masks to their alpha images. Consequently enumerate one representative of each automorphism-conjugacy class.

Independent right-coordinate shifts x↦x a_i leave all slopes unchanged and send D_ij to phi_ij(a_i)^{-1}D_ij a_j. Fix a_0=e and choose a_1,a_2 to make A,B the minimum masks in their right-translation orbits. Moreover, every automorphism alpha commuting with psi may act simultaneously, followed by these two shifts. We can therefore require A to be minimum among the right-normalized alpha(A) for alpha in the centralizer of psi. The other masks are unrestricted except for B right-normalization and the degree order. No centralizer condition is imposed on B or C.

For an abelian H, after fixing A,B, a simultaneous right-coordinate shift t keeps them unchanged and changes C by t−psi(t). The subgroup I=image(id−psi) acts on C by translation. Enumerate each full translation-orbit representative of C, then each distinct I-orbit representative among its translates (only after the phase-independent tests below). For nonabelian H enumerate every C subset, without any phase shortcut. Empty and full subsets are allowed; omit only those triples with fewer than two nonempty cross relations, which are exactly the disconnected graphs.

The automorphism enumeration uses the exact multiplication tables from the prior census. Greedily choose generators until their right-multiplication BFS reaches all elements. For every choice of nonidentity images of the generators, reconstruct a candidate map along the stored BFS parent words. Retain it if it is bijective and satisfies p(xy)=p(x)p(y) for every pair. Every automorphism is uniquely determined by the generator images and must pass these checks. Deduplicate maps, then partition by explicit conjugation by every retained automorphism. This exhausts the automorphism group; the code checks class coverage. The complete finite group classification for orders≤12 is given in the earlier theorem.

## 2. Twisted two-turn rotation test

Use the previously proved sets

    W(D,E)={w : some z satisfies D ⊆ wD union zE},
    F(D,E)=H minus union_{w in W(D,E)} wD.

For distinct i,j,h, suppose the robber is at (i,r) and cops are at (j,a),(h,b). The i→j neighborhood is phi_ij(r) D_ij, and every neighborhood from h into j is a left translate of D_hj. Because phi_ij is an automorphism, all possible arrival coordinates w in i are represented by the multipliers phi_ij(r)^{-1}phi_ij(w) in H. If phi_ij(r)^{-1}a lies outside F(D_ij,D_hj), then exactly the old two-turn strategy works: move the j cop to an arrival w in i whose neighborhood together with a chosen h-row covers the entire j-escape row of r; move the other cop within h to that row. Capture is immediate or on the next cop turn. Thus a losing state must satisfy

    a ∈ phi_ij(r) F1,  b ∈ phi_ih(r) F2,
    F1=F(D_ij,D_hj), F2=F(D_ih,D_jh).

Let v=phi_ih phi_ij^{-1}. From a=phi_ij(r) f1 and b=phi_ih(r) f2 we get v(a)^{-1}b=v(f1)^{-1}f2. Since every initial pair a,b must allow a losing start for a three-cop graph, the necessary condition is

    v(F1)^{-1} F2 = H.                          (1)

The three tests in normalized form are

    F(A,D21)^{-1} F(B,C) = H,
    psi(F(A^{-1},B^{-1}))^{-1} F(C,B) = H,
    psi^{-1}(F(B^{-1},A^{-1}))^{-1} F(D21,A) = H.

These equations use ordered group products, not commutative arithmetic. For abelian H, translating C changes D21 by a translate and each affected F is either unchanged or translated, by F(tD,E)=tF(D,E), F(D,tE)=F(D,E). Thus the truth of all three product tests is independent of the full C translation phase; phase factoring in Section 1 is sound. For nonabelian H the test is applied to each actual C.

The initial safe robber mask for a distinct-clique cop pair is further intersected with the coordinate set

    phi_ij^{-1}(a F1^{-1}) intersection phi_ih^{-1}(b F2^{-1})

in the third clique i. Both deletions follow from the explicit winning rotation. This is only pruning, never a sufficient test.

## 3. Exact game quotient under the fixed subgroup

The subgroup K=Fix(psi) acts freely on each clique by simultaneous left multiplication. It preserves adjacency since psi(kx)=k psi(x) for k∈K. Choose the minimum coordinate in each left-action orbit Kx. For each coordinate x there is a unique representative x0 and k∈K with x=kx0. Normalize ordered cops ((i,x),(j,y)) to ((i,x0),(j,k^{-1}y)), and robber coordinates by the same left multiplication. Thus there are (3m)^2/|K| representative cop pairs, not necessarily 9m. The code precomputes the exact normalization and the inverse shift.

Initialize the safe candidate masks as in the earlier proof, with the additional valid rotation deletion above. The exact monotone update intersects each candidate mask with the union of closed neighborhoods of the successor pair's surviving robber positions, translated back by the normalizing shift for that successor. This is done for EVERY legal simultaneous move including stays, both cops in one clique, and moves that swap or consolidate cliques. If a pair empties, its initial placement wins. Otherwise the nonempty fixed point gives an infinite safe robber strategy. The proof of soundness/completeness is the same finite descending induction as in the earlier theorem, now using only the actual subgroup K. The unquotiented synchronous independent kernel is also implemented. On 100 deterministic random graph instances for each conjugacy class the implementation checks agreement between pruned quotient, unpruned quotient and full kernel, adjacency symmetry, and the actual subgroup automorphisms. These are validation, not the premise of exhaustiveness.

## 4. Completed census

The exact standalone extension is [affine_rotation_search_agent50.cpp](../sims/affine_rotation_search_agent50.cpp), Git blob 2e901935ca0023b2f7c8f68ec4575820f7298524. It includes the earlier exact group/F-table source 3c64b6a48d613f07f1c47ac9373e2f917258d283. All commands completed normally, with every nonidentity class and degree profile searched. "Units" counts canonical A/B and canonical C orbit triples in abelian groups; in nonabelian groups actual C masks. It is not a count of nonisomorphic graphs. "Games" counts exact kernel calls after all three product tests.

| Group argument | Nonidentity classes | Units | Games |
|---|---:|---:|---:|
| 2 | 0 | 0 | 0 |
| 3 | 1 | 16 | 0 |
| 4 | 1 | 58 | 0 |
| 2,2 | 2 | 158 | 23 |
| 5 | 3 | 294 | 6 |
| 6 | 1 | 696 | 35 |
| D3 | 2 | 6498 | 330 |
| 7 | 5 | 5365 | 59 |
| 8 | 3 | 25251 | 906 |
| 4,2 | 4 | 43932 | 3832 |
| 2,2,2 | 5 | 50202 | 6257 |
| D4 | 4 | 279357 | 11006 |
| Dic2 | 4 | 220073 | 3460 |
| 9 | 5 | 106630 | 1939 |
| 3,3 | 7 | 160886 | 4516 |
| 10 | 3 | 417840 | 8431 |
| D5 | 4 | 5521144 | 128614 |
| 11 | 9 | 2512125 | 19730 |
| 12 | 3 | 15146448 | 377680 |
| 6,2 | 5 | 20045167 | 895498 |
| D6 | 5 | 247204913 | 6064243 |
| A4 | 4 | 192898072 | 1558203 |
| Dic3 | 5 | 231278577 | 1598206 |
| **Total** | **85** | **715923702** | **10682974** |

All 10,682,974 exact games were two-cop-win. Combined with the identity-holonomy theorem this proves the stated threshold. No lower-core or degree-bound assumptions entered either census.

The positive control at m=13 uses the command `13 -1 3 3 positive.json`. It finds class 1, psi(x)=2x mod 13, A=19, B=133, C=19 (binary masks), and exits 10. The full unquotiented kernel also returns true. The expanded positive certificate was independently checked with Python for all 780 unordered cop placements and 281,580 ordered simultaneous cop moves, reconstructing every edge from the affine formula. This is another 39-vertex witness, not a smaller graph. The replay driver [replay_affine_rotation_agent50.py](../sims/replay_affine_rotation_agent50.py) compiles and runs the complete extension with exact count gates, then checks the positive control without trusting the quotient implementation.

## 5. Consequence

The previously incomplete twisted affine cyclic searches (including higher units and mixed cross-degree profiles) are now entirely covered, along with noncyclic groups and arbitrary automorphism slopes. Any connected three-clique graph with c=3 and order below 39 must fail this affine equal-group representation. This is a restricted exact finite theorem, not an unrestricted lower bound. The unrestricted interval remains unchanged, and independent review and external novelty are pending. No new original-problem count.
