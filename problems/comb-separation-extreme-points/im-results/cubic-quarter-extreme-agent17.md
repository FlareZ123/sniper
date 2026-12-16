# NP-completeness on cubic quarter-integral extreme subtour points

**Agent 17 — 2026-12-02 — complete stronger candidate; independent mathematical review and external priority pending.**

## Theorem

Comb separation is NP-complete even when the input is an extreme point of the symmetric subtour elimination polytope (SEP), its positive support is a simple 3-regular graph, and its nonzero coordinates belong to {1/2,3/4,1}. The support can be required nonplanar. On yes instances the reduction admits a violated comb using only teeth of size two or four with equal-size halves.

This simultaneously strengthens the [half-integral maximum-degree-four extreme theorem](extreme-point-hardness-agent17.md) and the [nonextreme cubic quarter-integral theorem](cubic-quarter-hardness-agent17.md), addressing the extreme-point question and the structural-parameter direction of Finet–Drouin-Touchette [arXiv:2610.09065v1](https://arxiv.org/abs/2610.09065), Section 4. It does NOT assert the half-integral degree-three case. The new ingredient is a rigid, comb-free, four-port cubic gadget, verified by a small, exhaustive exact certificate [script](../sims/cubic_quarter_extreme_agent17.py). The reduction after the gadget is analytic.

## 1. Notation and budget

For any feasible SEP point put e(S)=(x(delta(S))-2)/2. A tooth T has two disjoint nonempty halves A=T∩H and B=T\H. Its semicut is the positive edge set between A and B. Write w(A,B)=e(A)+e(B)+e(T)=x(delta(T))+x(A,B)-3. If r is the weight of handle-cut edges not covered by the tooth semicuts, the comb slack is

    r + sum_i w(A_i,B_i) - 1.

Each summand before -1 is nonnegative. At quarter-integral points, summing degree equations yields cut weights in (1/2)Z, hence comb slack in (1/2)Z. A violation has total budget r+sum w equal to 0 or 1/2. Every tooth has semicut weight at least 1-w and at most 1+w; a tight domino (w=0) has semicut weight exactly 1. Since positive weights in our construction are at least 1/2, the residual either vanishes or consists of one weight-1/2 edge using the entire budget. Every cut of a half or union of a tooth has value at most 3. Every positive w is a multiple of 1/4.

We use the base graph, duplicated Boolean sum relations, padding cycle, and 3-edge-connected cubic variable graphs of [Sections 3–4 of the earlier proof](extreme-point-hardness-agent17.md). Variable occurrence vertices have four half edges, three within their variable graph and one to a six-vertex ladder. All ladder vertices are cubic. Recall:
* base SEP feasibility and localization of every tight cut to a shore contained in a singleton variable vertex or ladder;
* adjacent tight shores differing by one variable vertex are impossible when both cuts are nontrivial;
* a local exact (zero-budget) ladder cover has allowed port patterns a+b=c+d, with counts 0,1,3 (never positive even), and parity a XOR b;
* rooted ladder comb-freeness and equivalence of a satisfying assignment with coherent ladder port bits satisfying all sum relations and odd total count;
* each non-tautological relation is duplicated, so if at most one ladder is defective, its coherent variable bits satisfy its relation because the other copy is exact. Padding and anchor relations are tautological on coherent bits.

## 2. A 140-interior-vertex four-port gadget K

First recall the 11-vertex rooted rigid half-integral gadget R of the earlier proof: root 1, ports (0,2,3,4), half edges
01,12,23,13,14,45,56,67,78,89,9-10,0-10, unit edges 26,3-10,59,07,48. Its root-free cluster A has ten vertices. The exact R certificate and analytic rigidity argument are in Section 2 of that proof. In particular a local zero-budget cover with all four ports equal has zero teeth and a uniform handle (the support on A is connected).

Construct the rooted point Q as follows, with all vertices distinct unless explicitly identified.
1. Take a primary 45-cycle and a secondary 5-cycle, all cycle edges weight 3/4. Index primary vertices 0 through 44, secondary vertices 45 through 49.
2. Partition the primary cycle into nine consecutive five-vertex intervals B_i=(5i,...,5i+4), i=0,...,8. Take a copy A_i of A on ten fresh vertices for each interval. Attach the four primary vertices at offsets 0,2,3,4 by half edges to the R ports (0,2,4,3), respectively, in A_i. Preserve R's internal weights. This port order is intentional.
3. The remaining primary vertex at offset 1 is the terminal of its interval. Connect terminals i=0,2,4,6 to a common root rho by half edges. Connect terminals i=1,3,5,7,8 to secondary vertices 45,46,47,48,49, respectively, by half edges.

Q has 141 vertices, and K=Q-rho has 140. Its four external ports are distinct primary terminals. All nonroot vertices have degree three in the support; rho has degree four. Weighted degree is two everywhere. Let D_i=A_i∪B_i, a 15-vertex block. A_i and D_i have cut value 2. Contracting the outside of A_i gives R. Contracting the outside of D_i gives the same 16-vertex rooted block D for every i: a path of five primary vertices with weights 3/4 on the four path edges, an outside root connected to the path ends by 3/4 edges and to offset 1 by a half edge, and the ten-vertex A attached as above.

The following properties are proved in Section 3 (exact finite certificate), except rigidity which is analytic:
(Q1) Q is SEP-feasible and comb-free (no violation, including -1/2 slack); D is SEP-feasible and comb-free.
(Q2) Every tight shore of Q or its complement is contained in one D_i or is a singleton. Every tight domino with tooth not contained in some A_i has complement of its tooth contained in some D_j.
(Q3) A local zero-budget cover on K has uniform handle color throughout K and no teeth. Here local means teeth contained in K, covering its internal handle-cut edges (external edges ignored), with cut weights of tooth halves and unions evaluated in Q.
(Q4) Any local cover on K whose four port bits are not all equal has budget at least 1/2.
(Q5) For any split of K with p=2 of its four ports selected, internal cut weight c>=3/2. This is because all ports lie on the primary 3/4 cycle, which must be split and has at least two crossing edges.
(Q6) Q is an extreme SEP point.

Proof of (Q4): a mixed port pattern splits the primary cycle, so at least two 3/4 edges cross. A tight domino cannot cover any 3/4 edge, since its semicut has weight 1 and positive weights are in {1/2,3/4,1}. An uncovered such edge already costs 3/4. If one tooth covers two, its semicut weight is at least 3/2, so w>=1/2. If distinct teeth cover them, each has w>=1/4. These facts apply without regard to other teeth.

Proof of (Q6): in a feasible two-sided perturbation of Q, zero and unit edges are fixed. Every tight cut retains its value. Contract the outside of each A_i, using its tight cut and the degree equations to obtain feasible rooted R points. R is extreme, so the perturbations of all A_i internal edges and its four distinct attachment edges vanish. Let q_i be the perturbation of the terminal half edge of B_i, and a_i,b_i those of the two primary cycle edges leaving B_i. Alternately sum the degree equations along the five vertices of B_i, signs +,-,+,-,+. All internal cycle perturbations cancel, the four attachment perturbations are zero, and this yields a_i+b_i-q_i=0. The tight cut of D_i gives a_i+b_i+q_i=0. Thus q_i=0. All half edges are now fixed. On each of the odd primary and secondary cycles the remaining perturbations must alternate by the degree equations, hence vanish. All coordinates are fixed, proving extremality.

## 3. Exact certificate for the fixed gadgets

The linked standard-library Python script performs only integer arithmetic, and verifies all stated finite assertions without an LP solver or probabilistic search. Here is a specification sufficient to reproduce and audit the enumeration.

### 3.1 The block D

Use weights 4x (integers 2,3,4). Enumerate all 2^16-2 nontrivial shores and their cut weights and edge masks. The minimum weight is 8. Retain all shores of weight <=12. For every unordered pair of disjoint retained shores A,B whose union T is retained, compute W=4x(delta(A))+4x(delta(B))+4x(delta(T))-24=8w(A,B). Keep W<=4. These are all possible teeth of a violated comb by Section 1. Their semicut masks are the intersections of the cut masks of A and B.

For each handle excluding the outside root (complementation loses nothing), retain compatible teeth (T∩H=A or B). A recursive exact cover starts with the entire handle-cut edge mask, empty used tooth vertex mask, budget 4 (eighth units), and count zero. At each step take its first remaining edge. Either declare it residual and subtract twice its integer edge weight, or choose a compatible tooth containing that edge whose semicut is contained in the remaining mask, whose tooth is disjoint from all used vertices, and whose W fits the budget. Delete its semicut, mark the tooth used, increment count. An empty remaining mask succeeds iff the tooth count is odd and >=3. This recursion is exhaustive by induction on the number of unprocessed cut edges. The optional handle cut filter 10<=4x(delta(H))<=4 floor(16/2)+2 follows from t-1/2<=x(delta(H))<=t+1/2 for any violating comb with t teeth. All branches fail. Counts: 208 retained shores, 48 tight shores, 255 candidate dominoes, 21,469 eligible handles with at least three compatible dominoes.

### 3.2 All near-tight shores of Q

The primary and secondary 3/4 cycles cross a cut in an even number of edges. For a cut of weight <=3 their total number of crossing cycle edges is at most four. Enumerate their colorings by choosing each cycle's crossing-edge subset of size 0,2,4 and its first vertex's color; discard cases with combined cycle cost >12 in quarter units. Fix root color zero and later include complements.

For each primary color pattern, the nine port patterns into A_i are known. Precompute for each four-bit pattern p and each of the 1024 possible A color masks s the integer cost f(p,s)=4 times (its internal cut plus the attachment edges crossing). For each pair of cycle colorings, add the terminal-root and terminal-secondary crossing costs; independently enumerate the nine A masks with total cost at most the remaining budget. This is exhaustive: every edge is accounted once; all possible A masks of each admissible cost are explicitly retained, and suffix lower-bound pruning uses exact minima. The resulting 2388 nontrivial shores (and no others of weight <=3) have integer cut values 8:444, 10:264, 12:1680. Direct recalculation checks every recorded value. Since any violating subtour cut would be among the enumerated shores, Q is feasible.

The same pair enumeration as for D yields 162 W=0, 447 W=2, and 1917 W=4 dominoes. For every tight shore the checker verifies containment of one side in a D_i or a singleton. For every W=0 domino it checks either T is contained in an A_i or Q\T is contained in a D_i. These finite checks give (Q2).

### 3.3 Comb-freeness of Q without enumerating 2^140 handles

Suppose a violated comb uses a tight tooth not contained in one A_i. By (Q2) the complement of the tooth is inside one D_j. All other teeth are inside D_j. Both halves of the tight tooth are tight shores. The partition into the nine D_i, five secondary singletons and root has more than three blocks; one half must meet at least two outside blocks. Its complement, containing the other teeth, must be contained in D_j by (Q2). Thus every vertex outside D_j is in this same half and has the same handle color. Contract outside D_j to a root. All tooth and handle cut weights, nonempty halves, and tooth disjointness are preserved; the result would be a violated comb in D, contradicting 3.1.

It suffices therefore to consider tight teeth contained in A_i. There are exactly six unordered local tight dominoes in each, with identical lists under the specified relabeling. Enumerate exceptional (nontight) teeth and residual:
* none, no residual;
* none, one half edge residual;
* one W=4 tooth, no residual;
* two disjoint W=2 teeth, no residual.

This exhausts the possibilities because the total budget is 0 or 1/2, residual positive edges cost at least 1/2, and W is twice an integer. In each family try both orientations of each exceptional tooth and enforce disjointness.

Call the edges outside the nine internal A_i edge sets special. They form a connected graph on the 50 cycle vertices, root and 36 A ports. Since remaining teeth are all internal to A_i, a special edge crosses the handle iff it is in an exceptional semicut or residual. For any proposed special crossing mask, test whether it is a cut using even parity on a spanning tree's fundamental cycles; if so the colors of all special vertices are uniquely obtained by tree-path crossing parity with root color zero. Reject a mask incompatible with the selected exceptional orientations. When pairing W=2 teeth, their special masks must have equal fundamental-cycle syndromes (their union is a cut and teeth are disjoint); grouping by syndrome is only an exact pruning.

For each i, enumerate all 1024 A_i handle colorings consistent with the fixed port colors and the chosen oriented exceptional tooth halves. The internal exceptional/residual edges must cross; remove them from the required local cut mask. Enumerate exact covers of the remainder by compatible disjoint local tight dominoes avoiding the exceptional teeth. This is the same first-remaining-edge recursion, now with no residual or positive budget. Record every possible local tight tooth count. Combine the nine independent count sets by addition and add the number of exceptional teeth. No outcome is odd and >=3. In the four cases above the numbers of disjoint families with cut-compatible special masks are respectively 1,108,1836,567; every orientation and all local counts are checked. This proves Q comb-free, completing (Q1).

For (Q3), every root-free tight tooth is inside an A_i by (Q2) (the root is outside every D_j). In a local zero-budget cover no special internal edge can cross. The special graph with the root removed is still connected, so the primary, secondary, and all A ports have one color. The script checks exact local cover count set {0} for each uniform port color of A; equivalently use the earlier R table. Thus no local tooth and no internal crossing, which yields a uniform handle on connected K.

## 4. Replacement and localization below cut weight 3

Replace EVERY degree-four variable occurrence vertex of the earlier base graph by K, bijecting its four incident half edges with the four ports. Preserve the ladders. All positive support degrees now equal three.

A split K with p selected ports has internal cut c>=max(p,4-p)/2 by Q feasibility applied to each nonempty side. For p=2 use (Q5) to strengthen c>=3/2. Round each K to its majority port color, arbitrary at a 2-2 tie. The resulting base cut weight is at most the expanded cut weight minus the sum of c-min(p,4-p)/2 over split K copies. The inequality follows by charging at most 1/2 per changed external port edge. For p=0,4 the penalty is >=2; for p=1,3 it is >=1; for p=2 it is >=1/2.

If a nontrivial rounded cut exists, base feasibility gives expanded cut >=2. If expanded cut <3, the integer-valued base cuts force at most one split K, necessarily a 2-2 split. Both tie roundings, if nontrivial, have base cut weight 2, forbidden by the adjacent-tight-shore obstruction. Hence all other base vertices have a uniform color and the smaller shore is contained in that K. If no split exists, localization follows from the integer base cuts. If all roundings are trivial, no 2-2 split is possible. Any split contributes c>=3/2, so a cut <3 has at most one split and its weight is at least 2 by rooted Q feasibility. In this case too the smaller shore is contained in a K. This proves feasibility and localization of every cut of weight <3 to a shore in a single K or ladder block.

## 5. Teeth and consistency

The following proof explicitly extends the square argument to K. In a violation the budget is at most 1/2. Thus either all tooth cuts localize as in Section 4 or precisely one of the half/union cuts of one exceptional tooth is nonlocalized, of weight 3. In the latter case its defect is 1/2, all other relevant cuts are tight, and r=0.

For the exceptional tooth consider the three sets A,B,C=V\T. Two have tight cuts; the third has cut weight 3 and is nonlocalized. The tight two must each be small shores inside single blocks: if one were a complement of a local shore, the third set would lie in that same block. They must be in distinct blocks, since otherwise their union/complement localizes the third cut. Their joining weight is (2+2-3)/2=1/2, exactly one interblock half edge.

Every tight tooth other than the exceptional one lies in a single block. Otherwise the complement of that tight tooth lies in one block; both halves localize, forcing outside that block into one half and one handle color, as in Section 3.3. Contracting gives a violation of the rooted K or ladder, impossible.

If the nonlocalized set is C (the complement of T), the exceptional tooth is the union of the two small tight sets. Its semicut is the single interblock edge. All other internal handle-cut edges must be covered by tight local dominoes. Thus every K has an exact local cover, hence uniform color by (Q3); every ladder has an exact local cover. Exactly one interblock edge crosses. If it is within a variable graph, this contradicts connectivity after deleting that edge. If it joins a variable to a ladder, all variable bits are coherent, and the ladder has exactly one erroneous port relative to its coherent variable values. The latter obey its sum relation by duplication or tautology, so flipping one bit gives odd Hamming weight, forbidden for any exact ladder pattern.

If the nonlocalized set is A or B, say A, the complement C is a small tight shore inside some block U. All the other teeth lie inside C. The other half B lies inside a distinct block, so the exceptional semicut has no edge internal to U. The other teeth consequently constitute an exact local cover within U (r=0), with positive even count t-1. But K permits only count 0 at budget 0, and a ladder allows no positive even count. Contradiction.

Now all tooth cuts localize. A tooth not inside a block would force all other teeth into one block and all outside vertices into one half, so contraction to the corresponding rooted comb-free point again contradicts the violation. All teeth are therefore local. Interblock handle-cut edges contribute to residual; if any crosses, precisely one does and every local cover is exact. The preceding one-mismatch argument excludes this case. All interblock edges are uncut.

The sum of local budgets is at most 1/2. If a K has mixed port colors, (Q4) forces it to be unique with budget 1/2 and all others exact. All other K copies within its variable graph have a uniform common bit by connectivity after deleting the exceptional occurrence vertex (a 3-edge-connected cubic graph remains connected after deleting a vertex). The three variable-internal ports of the exceptional K equal this common bit. Its fourth, ladder port must differ. Again the corresponding exact ladder has a one-bit mismatch relative to coherent variable values, a contradiction. Hence all K port patterns are uniform and the variable bits are coherent.

A local cover in a K with all ports equal contributes an even tooth count whenever its budget is <=1/2. Indeed color the external root by that common bit; the resulting rooted comb cut has precisely the local residual and defects. An odd count >=3 would contradict Q comb-freeness. Count 1 is impossible at budget <1: the nontrivial handle and tooth cuts each have weight at least 2, so the cut-form slack for one tooth is >=0. Count zero is even. This argument also allows a nonuniform internal handle at positive budget without compromising parity.

For each ladder its coherent variable port values obey the sum relation: all except at most one ladder are exact, and the remaining one is duplicated or tautological. In particular the number p of selected ports is even. The rooted ladder is half-integral, so its root-free handle cut is integer. The local internal handle cut equals that integer minus p/2 and is therefore integer. Its local budget equals internal handle-cut weight plus the sum of its tooth cut weights minus three times its tooth count. This is an integer. A positive local budget <=1/2 is impossible. All ladders are exact.

The total odd tooth count thus comes from the exact ladder parities alone. As in the base reduction this forces opposite anchor bits and a satisfying assignment. Conversely a satisfying assignment gives uniform K colors and exact ladder covers, no interblock cut, odd count at least three, and slack -1. Its teeth are the same size-two or size-four teeth as in the earlier reduction.

## 6. Extremality and complexity

Every K boundary cut has weight 2. In a feasible two-sided perturbation, contracting its complement gives feasible rooted Q points, so Q's extremality fixes all internal and port edges. This fixes every variable-internal and variable-to-ladder edge. The ladder's unit edges and all external half edges are fixed, and the degree equations at the ladder endpoints fix its internal rails. All coordinates are fixed; hence the entire point is extreme.

With r Boolean relations the graph has 4r variable occurrences, each replaced by 140 vertices, and 6r ladder vertices, thus 566r vertices. Every support vertex is cubic, and all positive weights are half, three quarters, or one. Contracting the connected K copies gives the nonplanar base, so the expanded support is nonplanar as well. The construction is polynomial. NP membership is certified by the violated comb; for a non-promise language, SEP feasibility is checked by mincut, and extremality by a polynomial-sized independent family of tight cut/degree rows on the nonzero support, as in the previous theorem.

## 7. Scope

This is a complete candidate solution of the explicit extreme-point question with a stronger degree bound (at denominator four). It is a strengthening of, not a separately counted solution of, the same source question. The previous degree-four theorem is still needed for the half-integral restriction. The only finite parts of the new proof are the fixed R and ladder certificates and the fully specified Q/D certificate above; there is no experiment replacing an unbounded-size proof. The checker ran successfully with the exact cut/cover counts stated here. Two independent mathematical reviews and external priority remain pending. No verified-solution increment.
