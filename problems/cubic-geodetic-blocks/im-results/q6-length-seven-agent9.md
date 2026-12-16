# Six-defect obstruction at length seven: exceptional-root recentering

Agent 9, 2026-12-09. Author-level analytic partial result for Etgar–Linial §4(2); independent review requested.

**Theorem.** Under the hypotheses and notation of [A9 global residue-zero manuscript](q6-global-residue-zero-agent9.md), if q=6 then no triangle has minimum junction length L_X=7. In particular L=min_X L_X cannot be 7. The result repairs the final port-path inference gap in A91's residue-one argument by a different method.

Dependencies: the A19 triangle-sector structure and A78 weighted minimum-theta isometry/third-path avoidance, and the residue reductions, induced matching lemma and residue-zero alignment in sections 1–2 of the A9 manuscript (blob 3ff5ab51b4ce9ddb002f2e943b2a4e8d0a1349fa). This proof does not need the disputed port-path inference or the 3-connectivity theorem.

## 1. The exceptional root is unique

Suppose L_X=7. The valid residue-one reduction gives a theta with arms X-o_i-u_i-e for i=1,2,3; all six defect edges are o_i u_i and u_i e. Thus D is a subdivided three-edge star with unique degree-three center e, degree-two vertices u_i and leaves o_i. The pure graph H=Q-D has degrees 0 at e, 1 at each u_i and 2 at each o_i. Every T has degree three in H.

If another triangle Y has L_Y=7, the same reduction forces the common ordinary endpoint to be e, the unique degree-three vertex of D. The root Y must consequently be adjacent to all three o_i. For any i!=j, the ordinary vertices o_i,o_j would have two paths of weight 6, one via X and one via Y. A shorter O-O path must have only OO edges, of total weight 2 or 4: a TO edge must be paired with another TO edge, of total weight already 6. The defect graph has distance four edges between o_i and o_j, so no shorter path exists. This violates uniqueness of original-vertex geodesics in B. Hence X is the only length-seven root.

There is at least one other T: each u_i has a unique T neighbor, and it is not X. Let M=min_{Y != X} L_Y. Every L_Y>=7 is odd, and the only possible local residue-one length is 7, so M>=9 and M=0 or 2 modulo 3.

**Exceptional-root recentering:** an isometric cycle of length 2M with antipodal T/O pair Y,w and Y!=X gives a minimum theta at Y, because its three length-M shortest paths imply L_Y<=M and the definition of M implies L_Y>=M. In particular the new theta is isometric. We do not apply this argument at X.

## 2. M cannot be 2 modulo 3

Take a minimum theta at some Y!=X of length M. The induced matching lemma implies that its three defect edges form an induced matching in D. The sole induced matching of size three in this subdivided star is the three outer edges o_i u_i: any inner edge e u_i is incompatible with every other defect edge (shares an endpoint or has an adjacency between endpoints). Each arm has exactly one defect and an internal T, since an arm with one defect and no internal T would have length 5.

Choose an internal T Z!=X on one of the arms; there are at least three distinct internal T's, so such a choice exists. Its antipode on a different arm is ordinary. Both arcs in the original two-arm isometric cycle have length M and exactly one defect each by the residue congruence and the total of two defects. The third path avoids all old theta edges and can use only the three inner defects. Since Z!=X, exceptional-root recentering gives a minimum theta at Z. Its three defects must be an induced matching, whereas any inner defect is incompatible with the two old outer edges. Contradiction.

## 3. M cannot be 0 modulo 3

Take any minimum theta of length M rooted at Y!=X. Alignment with at least one pure arm requires that every maximal nonempty consecutive OO run on any arm have length divisible by three. The defect graph has no simple path of length six, and every three-edge path contains e internally and has one u endpoint and one o endpoint. Two three-edge runs are impossible on a single simple arm, or on distinct internally disjoint arms, because both contain e internally. Hence any nonpure theta has exactly one three-edge run and two pure arms.

Suppose such a run exists; its u endpoint is u_i for some i. This vertex has pure degree one, so cannot be the common endpoint of a theta with two pure arms. It is an internal vertex, using its one pure edge and the inner edge u_i e along the arm. Its unused edge is u_i o_i. By alignment its coordinate from Y is 3 modulo 6, so its antipode on either pure arm is an internal T. The two antipodal T vertices are distinct, and at least one Z is not X. Recenter at Z and u_i, using the old arcs as two geodesics. Since one of those arcs is pure and Z!=X, the third path is an arm of a minimum theta and is subject to alignment. It must end at u_i via the unused edge o_i u_i. But o_i has no other defect edge, so the final OO run has exactly one edge, contradicting alignment. Therefore **every** minimum theta of length M rooted at a T other than X is pure.

There exists a pure isometric cycle of length 2M, from any of these minimum thetas. Let S be the union of vertices of all such pure cycles. No o_i belongs to S: if o_i were on one, its antipodal T Z could not be X (d_B(X,o_i)=3<M). The third Z-o_i path uses the unique edge not on the pure cycle at o_i, which is the defect o_i u_i. Exceptional-root recentering makes it an arm of a minimum theta at Z!=X, contradicting purity. Consequently X also does not belong to S, since each incident edge of X meets an o_i.

For any vertex v on a pure isometric cycle of length 2M, its antipodal T/O pair has T!=X. The third path is pure, and the new minimum theta is isometric. In particular the third edge at v lies on another pure isometric cycle of length 2M (the third path and either original arc). Thus S is closed under all Q-neighbors. Connectedness and nonemptiness force S=V(Q), contradiction since X is not in S.

This excludes both possible residues of M and proves the theorem.

## Consequence and verification

Combined with A9's global residue-zero exclusion, q=6 now forces **global L=5 modulo 6**, L>=11 (author-level, pending independent review). The no-L=7 result is proved independently of A91's final inference; the earlier reduction and theorem statement can now be regarded as a valid conclusion through this different proof.

[Lean finite star and arithmetic core](../sims/Q6Star9.lean) checks induced matching uniqueness, all three-edge path shapes, leaf neighbor uniqueness, and the weight <6 ordinary-pair reduction. Lean 4.36.0-rc2: five declarations PASS, standard axioms only (leaf lemma axiom-free), no sorry or native_decide. The metric and graph proof is analytic. No complete original count; q>=9, triangle adjacency, and triangle-free possibilities remain open. No external novelty claim beyond the cited source and bounded comparison with earlier repository work.
