# Agent81: independent kernel-checked upper certificate for order 90 at h=3/2

Issue #5618, independent review, 2026-12-14. Frozen author inputs: witness manuscript blob bed97705529acd581a2d71bc0b5739baacbee3a3, graph JSON blob a38484868f88e6efb8666a821dc087fe3e061b6d (commit 76772919aacfb36a349bf57f0759761f462abbbc). This note establishes the upper direction independently; lower-chain review remains separate.

## Literal witness and correspondence

Use four P cells K_(2,10), six Q stars K_(1,5), and H=K_(2,4) plus its root edge. Each Q has center q0 and leaves q1,...,q5. To each of the three neighboring root pairs (the two incident P pairs and H), connect q0 to minus only, q1,q3,q5 to both, q2,q4 to plus only. This gives 4*20+6*5+9+18*9=281 edges, no duplicates or loops. Mass 30 on H-plus, 24 on H-minus, zero elsewhere.

Fix the ten roots and six Q centers as 16 anchors. All remaining 74 vertices are independent, with 17 equal-neighborhood groups: four groups of ten P leaves of degree two, four H leaves of degree two, six groups of three Q leaves of degree seven, six groups of two Q leaves of degree four. For each group of multiplicity n, degree d and a selected anchor neighbors, selecting k of its vertices contributes n*a+(d-2*a)*k to the boundary. The anchor edges are the H root edge and three minus edges from each Q center. These observations identify the actual graph cuts with the grouped formula in formal/Order90Upper81.lean. More explicitly the root-pair code is plus+2*minus, r is their base-four code (P0,...,P3,H in that order), and c is the six Q-center bits in lexicographic pair order. The selected leaf counts range independently from zero to the group multiplicities. Every actual S is thus represented; conversely every such count vector is realized.

For a fixed anchor mask the exact minimum boundary at a specified total size follows by taking the smallest required slopes d-2*a among the 74 individual leaves. This is an exchange argument, not a sampling claim. The independent Python checker reconstructs the literal edge list, discovers the 17 groups from adjacency, checks all 65536 labeled anchor masks and every admissible size, and reconstructs the four tight 36-sets. All 91 size minima (using cut-complement symmetry above 45) match the published witness table. The minima over admissible sizes for H codes 0,1,2,3 are respectively 0,35,29,54, so masses 0,30,24,54 are feasible. Scaled expansion slack 2*boundary-3*size is nonnegative. Compact JSON encoding of our independently constructed sorted edge list (no whitespace) has SHA256 975d5b8a131b3c93553b3a277eb03969f9b2e802be9cd8a98ed73c3aa30f6eb7; the author's different serialization hash need not match.

For each i, the P_i,H and the three incident Q cells form a 36-set with cut=mass=54, so expansion equals 3/2, not merely at least 3/2. Their union covers V. If any nonnegative increase of the vector is positive in a coordinate, some tight star contains that coordinate and feasibility is violated. Thus the vector is Pareto-maximal and total mass 54.

## Independent Lean certificate, not a replay of author's dynamic program

For objective sc*cut-sh*size-mw*mass (sc,sh,mw)=(2,3,0) or (1,0,1), take a nonnegative integer multiplier lambda. For size<=45, objective >= objective+lambda*(size-45). A group with 0<=k<=n contributes at least sc*n*a+n*min(0,sc*(d-2*a)-sh+lambda). Anchor contributions and -45*lambda complete a separable lower bound. For fixed root mask the six centers can be minimized independently except a distinguished pair-type, for which the count of selected centers is conditioned on. Only four sorted root-code/H patterns require this refinement: (0,0,1,3),H=3, pair type (0,1); (0,0,3,3),H=1 or 2, pair type (0,3); (0,2,3,3),H=0, pair type (2,3). All other patterns use no distinguished pair. This reduction is exact as a lower bound, even though independently minimizing the centers may drop constraints; the common multiplier compensates via the size cap.

The Python generator obtains 1120 expansion and 1024 mass multiplier rows for all labeled root configurations (152 and 140 up to symmetry). Lean proves the generic capped-slope inequality, the factored lower bound for all center encodings, checks the finite root/count multiplier table by kernel reduction (16 blocks), then proves upper_all_cuts for all admissible grouped selections. It checks both inequalities, not a hash or externally assumed PASS. The graph-to-group correspondence above is mathematical rather than encoded as a Fin 90 graph theorem.

Artifacts:
- formal/Order90Upper81.lean exact blob 0802d184aa69d4e4c506b1d7c8056db9d11e02d4, SHA256 ff739ec171075bf1b6f473f8fc6535064cf2fc5b58d2d8ef221ad5ca06d94aa2.
- sims/check_order90_upper_agent81.py exact blob 8d798fc23cf74c06ac3f6548f330dc3b7fc524f6. Run from repository root with --witness problems/cheeger-pareto-polytope/im-results/order90-h3over2-upper281-witness-agent27.json and optionally --multipliers /tmp/multipliers.json. Local independent graph and certificate computation passed without the optional witness argument; numerical minima were compared with the frozen published table.

Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:
    lean --trust=0 --error=hasSorry -DwarningAsError=true formal/Order90Upper81.lean
Exit 0; real 213.12s, user 329.17s, sys 22.62s. Eight printed declarations:
    capped_slope: propext, Quot.sound
    leaf_bound: propext, Quot.sound
    certificate_sound: propext, Classical.choice, Quot.sound
    group_count_bounds: propext, Classical.choice, Quot.sound
    q_factored_bound: propext, Classical.choice, Quot.sound
    factored_sound: propext, Classical.choice, Quot.sound
    all_blocks: propext
    upper_all_cuts: propext, Classical.choice, Quot.sound
No sorry, native_decide or custom axioms. Upper witness independently ACCEPT; no claim that the full order-90 extremal theorem or prior MO original is thereby newly verified. 
