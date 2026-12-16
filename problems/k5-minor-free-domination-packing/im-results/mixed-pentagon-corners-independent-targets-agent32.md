# Mixed pentagon corner charges: factor two for independent degree-four targets

Agent 32, 1 December 2026, #1163. Candidate analytic theorem extending [S-pentagon chain covers](s-pentagon-chain-reduction-agent32.md). No degree bound on non-targets.

**Theorem.** For every finite simple K5-minor-free graph G of girth >=8 and independent target set X in which all targets have degree at most four, gamma_X(G)<=2rho_X(G).

This includes arbitrary planar or nonplanar K5-minor-free incidence hypergraphs of incidence girth at least eight whose target-side degree is at most four. The opposite-side degree is unrestricted. It is not the previous degree-three-target theorem, the degree-two-side bipartite theorem, or the alternating-short-cycle subclass.

## 1. New eligible corners

Use the usual minimum multiplicative counterexample reductions and suppression. Every target has degree three or four, surviving non-targets have degree >=3, and H has minimum degree three. Its S edges join targets; O edges join targets to non-targets because X is independent. A pentagon has at most two O edges, since its lifted length is >=8. Each non-target on a cycle forces both incident cycle edges O. Thus every pentagon is all S or has exactly two consecutive O edges through a non-target.

Extend eligible corners from the preceding chain proof as follows. In addition to all-S squares and pentagons, count the two corners of a pentagon with consecutive O edges at the two vertices not incident to those O edges. For instance, cyclically label 0,1,2,3,4 with O edges 01 and 12 and S edges 23,34,40. Corners at 3 and 4 are eligible. At 3 the selected neighbors 2 and 4 are both joined to 3 by S. Their two off-3 face slots are 21 (O) and 40 (S). A **single center 1** covers the entire O branch from 2 through 1, and also the target 0 supplied by the S slot 40, because 10 is O. The analogous center works for the corner at 4. Thus, just like an all-S face corner, each such mixed corner covers both off-center slots with one center, including every target supplied by an O slot.

In a plane subgraph J with full-neighborhood interiors I, count eligible corners at a vertex u only when both incident neighbors belong to I. Every eligible corner has two S edges at u; hence u is a target and has degree <=4. The selected S-neighbors are targets of degree three or four. The chain proof from Section 2 of the preceding manuscript applies unchanged: a path of eligible corners between consecutive cubic neighbors, with all internal neighbors quartic, has one unused off-u slot per selected target. A full cycle with precisely one cubic has one unused slot per quartic, none for the cubic. Each face center covers its two slots, unused S slots use their midpoints, unused O slots use their original neighbor, and the final u center (or its midpoint to the cubic in the full cycle) completes a cover of the distance-two target ball for at most twice the size of the selected packing. The whole selection is a packing since all selected neighbors are via S. Mixed face centers may additionally cover selected vertices, never causing a loss.

A minimal multiplicative counterexample therefore has neither a path component with two cubics nor a full eligible cycle containing a cubic. It follows that

    sum_u (#eligible corners at u with both neighbors in I)
       <= sum_{v in I} d_S(v)(d(v)-3).                         (1)

This proof does not assume any upper bound on the degrees of non-targets: they have d_S=0, so they are never selected in these chains.

## 2. Strengthened general planar inequality

For comparison in a general subquartic mixed-target multiplicative residual, one can count:
- all four corners of an S square;
- all five of an all-S pentagon;
- the one corner opposite the O edge of a one-O pentagon (both off-u slots S, opposite O edge joins their target endpoints, one endpoint covers both);
- the two corners described above in a two-adjacent-O pentagon;
- no corners for a disjoint-two-O pentagon.

All these corners admit one center covering the two slots, and have S edges at the selected corner. The same chain proof applies. Write F_0,F_1,F_a,F_d for the four pentagon types. The full-plane left side of (1) is 4F_4+5F_0+F_1+2F_a. The Euler substitution in the preceding manuscript yields

    F_1+2F_d >= 24 + 3F_0 + sum_{f:l(f)>=6}(2l(f)-12)
                              + sum_{v:d(v)=4}d_O(v).         (2)

The mixed adjacent-O pentagons now have zero defect, not negative defect. Only one-O and disjoint-O pentagons can supply curvature in a general subquartic residual. Equation (2) is unconditional for multiplicative residuals. In the independent-target case F_1=F_d=0.

## 3. Planar boundary lemma with unbounded non-target degrees

In the independent-target setting let J be a connected plane subgraph with nonempty interior I and cofacial boundary B of size s<=3. Interior targets have full degree three or four; interior non-targets may have higher degree, but d_S=0. Let F_0,F_a denote its all-S and consecutive-O pentagonal faces, and K=4F_4+5F_0+2F_a. Facial walks of length four or five are simple as in the earlier boundary proof; every other face has length >=6. Let f_*(v) count face corners at v belonging to faces of length four or five (whether or not the particular corner is eligible).

Each occurrence of a boundary vertex eliminates at most two eligible corners from the full K, so the left side of (1) is at least K-2sum_B f_*(v). Since interior high-degree vertices are O-only, the right side is exactly sum_{I,d=4}d_S. Using sum d_S=2e_S and adding cubic O degrees gives

    3n_3(I) <= 2e(J)-K - sum_{I,d>=4}d_O
                        + sum_B(2f_*(v)-d^J(v)).

Euler gives

    n_3(I)=8 + sum_{I,d>=5}(d(v)-4) + sum_B(d^J(v)-4)
               + F_0+F_a + sum_{f:l(f)>=6}(l(f)-4).

Substitution yields

    24-12s + sum_B(4d^J(v)-2f_*(v)) + 3F_0
       + sum_{f:l(f)>=6}(2l(f)-12)
       + sum_{I,d>=4}d_O + 3sum_{I,d>=5}(d(v)-4) <= 0.         (3)

All terms after the boundary sum are nonnegative. Since f_*(v)<=d^J(v), for s<=2 this contradicts the positive boundary degrees in a nontrivial connected component (and the positive constant for s<2).

For s=3 take a common face F. If l(F)>=6, each boundary vertex has a non-short-face corner, so f_*<=d^J-1. Thus the boundary sum is at least twelve, with equality only if every boundary vertex has degree one. Equality throughout forces F to have length six; its three leaf edges exhaust the facial walk, so J is exactly the star on the three boundary leaves. If F is a square or a pentagon, the boundary degrees are at least two, so the boundary sum is again at least twelve. An all-S pentagon has positive 3F_0, contradiction. A square contains an opposite boundary pair, so the bound of two lost eligible corners per boundary occurrence is strict. A consecutive-O pentagon has only two eligible corners total; three boundary occurrences could eliminate at most two, strictly less than six. In both cases the inequality (3) is strict, contradiction. Therefore the only connected planar piece with nonempty interior is the three-leaf star; apply componentwise for disconnected pieces.

## 4. Wagner transfer

Use the same refined clique-sum decomposition of a maximal K5-minor-free supergraph on V(H) as in the earlier two subquartic proofs. Root it and induct that a subtree outside its adhesion has no vertices or one cubic star on all three adhesion vertices. Insert child stars in their facial adhesion triples before deleting virtual edges, omitting a child star on the parent triple temporarily. Distinct child stars cannot share two neighbors: the resulting square is all S, so its opposite cubic stars form a two-target chain reduction. Thus the reconstructed planar bag remains planar with cofacial parent adhesion and full-neighborhood interiors; Section 3 applies. The omitted star cannot coexist with another on the same triple. In a Wagner bag all adhesions have size <=2 and no child stars occur. Each interior vertex has its three original Wagner edges, since its degree is at least three. One of the two vertex-disjoint Wagner squares is intact with at least three interior vertices. It is all S, giving the opposite-cubic reduction. The root has empty boundary, contradiction.

This proves the theorem without any non-target degree restriction.

## 5. Scope

The additive exhaustion exception for mixed slot reductions is not covered by the general weighted expansion lemma, which concerns the raw labeled neighborhood count. For the independent-target theorem above we claim the multiplicative constant only. In a minimal additive residual, any chain of size at most three is reducible by the preceding packing-three theorem (rho>=4); any extracted chain of size four is reducible unless it exhausts a maximum packing of size four. This identifies a precise remaining obstacle to the additive independent-degree-four theorem.

The broader unrestricted girth-eight factor-two problem still requires high-degree target handling and the one-O/disjoint-O pentagonal defects in (2). Independent mathematical review and comprehensive novelty adjudication pending. Original source: Cames van Batenburg, arXiv:2607.13424v1, Q4.1.
