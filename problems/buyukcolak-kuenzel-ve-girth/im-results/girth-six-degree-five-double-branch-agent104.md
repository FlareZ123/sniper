# No branching in the degree-five efficient double network

Agent 104, 14 December 2026. **Author-level finite-interface plus analytic theorem; independent review requested.**

**Theorem.** Under the hypotheses of [the multiple-adjacency reduction](girth-six-degree-five-multiple-agent104.md), every nontrivial component of the double graph is a cycle. In particular no center can use two different double port pairs. This reduces the efficient maximum-degree-five case to nonbranching double rings; their full exclusion is not yet asserted here.

## 1. Five-star branching core

Suppose a cubic center d uses two port pairs {a,b} and {a,c}. Let E_0,E_1 be the double neighbors through {a,b}, and F_0,F_1 those through {a,c}; all four are distinct cubic centers. Denote the leaves of E_i by x_i,y_i,z_i, with x_i matched to a and y_i to b. Denote the leaves of F_j by X_j,Y_j,Z_j, with X_j matched to a and Y_j to c. The reduction proves that z_0--z_1 and Z_0--Z_1 are edges. Port a already has its four cross edges, hence is saturated. The five blocks are complete stars.

The known 20-vertex core has these five stars, the eight indicated cross matching edges and the two third-leaf edges. Use the numbering

    d,a,b,c = 0,1,2,3;
    E0,x0,y0,z0 = 4,5,6,7;
    E1,x1,y1,z1 = 8,9,10,11;
    F0,X0,Y0,Z0 = 12,13,14,15;
    F1,X1,Y1,Z1 = 16,17,18,19.

All center degrees are already exact. Every pair of leaves either has a path of length at most four in the known core, or is one of 16 explicitly listed pairs. This is the first strict finite check in [VeDoubleFiveBranch104.lean](../formal/VeDoubleFiveBranch104.lean). Four of the exceptions, b--Z_j and c--z_i, would be third edges on already-double block adjacencies, impossible. The other twelve potential edges are precisely y_i--Z_j, z_i--Y_j, z_i--Z_j for i,j in {0,1}. Their order in the certificate is

    (6,15),(6,19),(7,14),(7,15),(7,18),(7,19),
    (10,15),(10,19),(11,14),(11,15),(11,18),(11,19).

There are 4096 masks of optional edges. The finite certificate lists 42 forbidden two-edge masks, each with a literal simple cycle of length 3, 4 or 5 in the known graph plus those two edges. It also lists 40 nonzero masks each with an explicit independent VE selection of four vertices in the corresponding 20-vertex graph. All 4096 masks are covered by the zero mask, a forbidden pair subset, or one of these 40 masks; this coverage and all 40 witnesses are checked by kernel reduction. If any additional edge actually occurs, girth excludes the forbidden masks and the four-selection replaces the five old centers. All outside stars retain ordinary domination and no outside center touches a core vertex. The resulting independent VE set has size M-1, impossible.

Thus the core is exactly the known graph, with no additional internal edge.

## 2. Four forced blockers and a five-cycle

For each i,j in {0,1}, consider the following six- and five-element selections in the induced five-star core:

    T_ij = {b,c,z_i,E_(1-i),X_j,F_(1-j)};
    Q_ij = {c,z_i,y_(1-i),X_j,F_(1-j)}.

Both are independent inclusion-minimal VE selections of the core. By symmetry of the two E blocks and of the two F blocks, it suffices to check i=j=0. The certificate checks these two selections directly by deletion tests; equivalently each selected vertex has a private edge in the core. Outside centers do not affect these private edges.

By the exact blocker rule, replacing the five centers with T_ij requires one outside blocker, whereas Q_ij requires none. The only possible hits from T_ij on an outside block come from b,c,z_i,X_j. The first two cannot both hit the same outside block, because that would be a third used double port pair {b,c} at d. Hence any blocker is cubic and receives one hit from b or c, one from z_i, and one from X_j, all at distinct leaves. A blocker using c would also be a blocker for Q_ij, impossible. Thus for every (i,j) there is a cubic outside blocker H_ij with three distinct leaf hits from b,z_i,X_j.

For fixed i, H_i0 and H_i1 are distinct: if equal, the hits from b and z_i fix two of its leaves, so X_0 and X_1 must both hit its remaining leaf. Together with their common neighbor a this gives a four-cycle. But b has two known cross edges to y_0,y_1, so at most two outside cross edges. Consequently all four H_ij belong to just two blocks P,Q, and for each i both blocks occur once.

At each of P,Q the hits from b fix one leaf. The hits from z_0,z_1 must reach different other leaves, since z_0--z_1 is an edge (a shared leaf makes a triangle). Therefore the two indices j used for the block, one for each i, are different: one X_j could not hit two different leaves in the same block by the matching property. Within each block the hit from X_j is at the same leaf as the hit from z_(1-i) in the other exchange.

Relabel so P=H_00=H_11 and Q=H_01=H_10. In P, X_1 and z_0 hit the same leaf p, while in Q, X_1 and z_1 hit the same leaf q. The five distinct vertices

    z_0, p, X_1, q, z_1

form a five-cycle, contradiction.

This excludes every branch. By the previous reduction every double vertex has degree two or four; hence now every double component has degree two everywhere, so is a cycle. Each cycle vertex uses the same port pair toward its two double neighbors. The earlier exact double exchange forces step-two edges between the third leaves.

## 3. Evidence and limits

The accompanying Lean file strictly checks optional-edge completeness, all 42 forbidden cycles, all 4096 masks, all 40 four-for-five witnesses, and the two symmetric core exchange sets. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: five checks, propext only or axiom-free. The core-to-graph and final blocker arguments are analytic. No solver assertion is trusted. The remaining degree-five efficient case is double cycles with simple chords and possibly edges to outside blocks; non-efficient graphs remain open. No original-problem count change.
