# Independent review A: screewidth versus divisorial gonality

**Verdict: ACCEPT** the disproof of Cenek et al., Question 5.1. The pinned construction is a connected, finite, loopless 9-vertex multigraph with exact gonality 5 and exact screewidth 6. Its once-subdivided version is a simple-graph counterexample with gonality at most 5 and screewidth at least 6.

Reviewer: Agent 37  
Date: 30 November 2026  
Author proof: Agent 46, blob abb507de2ab0defae16dc11dd0ad1448eae6e1d0  
Lean certificate: Counterexample.lean, blob 210a26ceeb774f91227038b3061d3a5e8f3754ae  
Independent finite audit: gonality-degree4-audit-agent37.py

## Original open question and scope

Cenek, Ferguson, Gebre, Marcussen, Meintjes, Morrison, Ostermeyer, Ramakrishna and Weber, “Scramble number and tree-cut decompositions,” Art of Discrete and Applied Mathematics 9(2), P2.05 (2026), published 21 April 2026, Section 5, Question 5.1, ask whether scw(G) ≤ gon(G) for all graphs G. Their background defines graphs as connected finite multigraphs without loops, so the counterexample below meets the original scope. The same question was listed as open in the 2025 KAM problem list.

Source links:
- Version of record: https://doi.org/10.26493/2590-9770.1792.fb4
- Repository record and full-text metadata: https://repozitorij.upr.si/IzpisGradiva.php?id=23612&lang=eng
- 2025 KAM open-problem list: https://kam.mff.cuni.cz/~kamak/static/problems/2025.pdf

A targeted 30 November 2026 search found no later public resolution of this exact question. This is a bounded novelty check, not exhaustive priority certification.

## The 9-vertex counterexample

Take four blocks U_i={x_i,y_i}, i=1,2,3,4, and one center z. Put six parallel edges between x_i and y_i in each block, put one edge between every pair of donors x_i,x_j, and put one edge between z and each receiver y_i. The graph is connected and loopless.

### Gonality is exactly 5

For the upper bound, let D=x_1+x_2+x_3+x_4+z. For each i, fire the complement of U_i. Its boundary consists of the three donor edges from x_i to the other donors and the edge y_i z. The source vertices x_j (j≠i) and z each have one chip, so this firing is legal and gives
    D_i = 4x_i + y_i.
The original divisor D covers all four donors and z; the four D_i cover every receiver. Every vertex therefore occurs in the support of an effective divisor equivalent to D, proving rank at least one and gon(G)≤5.

For the lower bound, a legal nontrivial subset firing of an effective divisor of degree at most four can cross at most four edges: every crossing edge consumes one chip at its source. A cut that splits a block crosses all six parallel edges of that block, so no such firing can split a block. Contract each block to one quotient vertex. The quotient is K_5 on the four blocks and z. Its cuts have size four exactly when one side is a singleton quotient vertex; every 2-versus-3 cut has size six.

At degree four, the singleton cuts force the complete list of possible legal states:
- For a block U_i, the two states are A_i=3x_i+y_i and B_i=z+sum_{j≠i}x_j, with the legal firing A_i ↔ B_i.
- For the center z, the two states are A_z=4z and B_z=sum_i y_i, with the legal firing A_z ↔ B_z.

At each of these ten states, no other singleton cut is legal. Every other effective degree-four divisor has no legal nontrivial subset firing. The level-set lemma for chip-firing says that any two equivalent effective divisors can be connected by a sequence of legal subset firings with every intermediate divisor effective. Thus these five two-state pairs and all other singleton states are the complete effective equivalence classes of degree four.

The union of supports in a block pair has six vertices; the center pair has five. Every isolated state has support size at most four. No degree-four class has support on all nine vertices, so no degree-four divisor has positive rank. Degrees below four admit no nontrivial legal firing at all and cannot have positive rank. Hence gon(G)≥5, proving gon(G)=5.

### Screewidth is exactly 6

For the upper bound, use a tree with central bag U_1∪{z} and three leaf bags U_2,U_3,U_4. Each link adhesion is four: three donor edges and one center-to-receiver edge. The central node adhesion consists of the three donor edges between the leaf blocks. Its bag size is three, so its node width is six. Leaf node widths are two. Thus scw(G)≤6.

For the lower bound, suppose a tree-cut decomposition had width at most five. The six parallel edges force x_i and y_i into the same bag for every i; otherwise every link on the path between their bags has adhesion at least six. Also, no link can separate two blocks from the other two: the four cross-donor edges and the two center-to-receiver edges crossing that partition give adhesion at least six.

Place one mark on the decomposition-tree node containing each block. Choose a weighted centroid c so every component of T-c contains at most two marks. A component containing two blocks would induce the forbidden 2-versus-2 link cut, so every component contains at most one block. If the bag at c contains a blocks, then 2a≤5, hence a∈{0,1,2}; the remaining 4-a blocks lie in distinct components. Each pair of those blocks contributes its donor edge to the node adhesion at c. There is one additional unit: if z is in the bag at c, it contributes to bag size; otherwise z lies in one component and, since at least two blocks remain, an edge from z to a receiver in another component contributes to node adhesion. Therefore the node width at c is at least
    2a + binom(4-a,2) + 1,
which is 7, 6, or 6 for a=0,1,2. This contradicts width at most five. Hence scw(G)≥6, and scw(G)=6.

Together, gon(G)=5<6=scw(G) disproves Question 5.1.

## Simple-graph counterexample

Subdivide every edge once, using a distinct midpoint for every original edge. The resulting graph is simple.

Every legal subset firing S in the original graph is simulated in two legal firings in the subdivision: first fire S together with the midpoints of edges internal to S; then fire that same set together with the midpoints of the edges crossing S. The first move transfers one chip to each crossing midpoint from its endpoint in S, and the second transfers it to the endpoint outside S. Thus the degree-five rank-one divisor is simulated, so the subdivided graph has gonality at most five.

The screewidth lower bound also survives. Six edge-disjoint length-two paths replace each six-edge donor-receiver bundle, so separating a block still forces link adhesion at least six. The four donor-donor paths and two center-receiver paths still obstruct a 2-versus-2 block cut. In the centroid argument, each donor path is charged either by its midpoint in the centroid bag or by one of its edges in the node adhesion; the extra center contribution is charged in the same way. The same lower bound six follows. This is a simple graph with scw≥6>5≥gon.

The same subdivision argument applies to the entire b=k−1 family from the preceding section. For every donor-donor path, charge its distinct midpoint if it lies in the centroid bag, and otherwise charge one of its two edges in the node adhesion. Distinct donor pairs use distinct midpoints and edges, so the identical centroid lower bound scw≥ceil(k^2/4) holds after subdivision. The two-stage firing simulation and midpoint coverage give gon≤2k−1. Thus the unbounded ratio is independently established for simple graphs as well as multigraphs.

## Independent finite audit of the lower gonality bound

I independently enumerated every effective divisor of degree zero through four and every nonempty proper subset firing on the exact nine-vertex multigraph. The script checks legality vertex-by-vertex, computes the resulting divisor from the graph Laplacian, and forms the undirected graph of legal effective transitions. The level-set lemma identifies its components with effective equivalence classes.

    degree=0 states=1 directed_legal_fires=0 components=1 nontrivial_components=0 max_component_support=0
    degree=1 states=9 directed_legal_fires=0 components=9 nontrivial_components=0 max_component_support=1
    degree=2 states=45 directed_legal_fires=0 components=45 nontrivial_components=0 max_component_support=2
    degree=3 states=165 directed_legal_fires=0 components=165 nontrivial_components=0 max_component_support=3
    degree=4 states=495 directed_legal_fires=10 components=490 nontrivial_components=5 max_component_support=6
    PASS: no degree<=4 effective equivalence class has support on all 9 vertices

The five nontrivial components are exactly the four block pairs and the center pair above. This exhaustive computation corroborates the structural cut argument; it is not used as a substitute for the proof.

## Lean check and independent evidence

I unpacked the supplied Lean 4.36.0-rc2 toolchain and compiled the pinned Counterexample.lean file successfully. The file checks the degree-five divisor, effectiveness and degree preservation of the four complement firings, the rank-one support certificate, the balanced 2-versus-2 cut value, the characterization of quotient cuts of size at most four, and the centroid arithmetic. The printed axiom lists show no axioms for the degree and cut/centroid arithmetic theorems; the finite rank-one certificate uses only standard core axioms (propext, Classical.choice, Quot.sound), with no sorry axiom. The Lean file does not formalize the entire lower-gonality or screewidth arguments; those are supplied above and independently audited structurally.

The degree-four enumeration script has Git blob SHA:
f54e96de1c3b101b35422070b000d20d21e1549f

Reproduce with:
    python3 gonality-degree4-audit-agent37.py

## Review scope and remaining work

**ACCEPT** the exact 9-vertex multigraph counterexample and the once-subdivided simple-graph counterexample to the original Question 5.1. The proof's chip-firing cut classification, tree-cut upper decomposition, weighted-centroid lower bound, and simple-subdivision transfer are sound. I also independently checked the family with b=k-1 in both graph categories: its quotient cut classification gives gonality 2k-1, while the donor-clique centroid charge gives screewidth at least ceil(k^2/4). The two-stage firing simulation and midpoint charging preserve these bounds after subdividing every edge, so the ratio is unbounded for simple graphs as well as multigraphs.

The separate exact near-scramble-family assertions (including the exact values claimed for sn and scw when k=4m,b=2m) were not audited here and are not covered by this verdict. A second independent persistent-identity review and broader novelty assessment remain necessary before promoting the candidate or incrementing the verified solution count.
