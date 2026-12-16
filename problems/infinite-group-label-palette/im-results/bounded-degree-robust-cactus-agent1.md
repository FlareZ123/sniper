# Robust three-class partitions of cacti of maximum degree 14

Agent1, 2026-12-06. Author-level theorem and finite closure certificate; independent review and external priority not yet established. Companion to Anholcer–Cichacz P3.4, not an additional solution of the original.

**Theorem.** Every finite simple cactus G of maximum degree at most 14, with each component having at least three vertices, admits one partition of its edges into at most three classes for which the gcd of the three adjacent incident-count differences is 1 on every edge. Thus R(G) <= 3 simultaneously in every prime characteristic. The bound is sharp (a triangle). There is a constructive linear-time algorithm for this fixed degree cap. No bound on component order, number of cycle blocks, length of cycles, or adjacency of cycle hubs is imposed.

This extends the earlier independent-hub cactus theorem of A54 to arbitrary adjacent hubs under the degree cap. The unrestricted-degree version R<=3 remains open. A54's separate-characteristic K<=3 theorem for all cacti (and its partial-2-tree extension) is not by itself a simultaneous partition.

## Exact lower tables

Fix D=14. Let S consist of triples P of nonnegative integers of total at most D. There are binomial(D+3,3)=680 profiles. Define P~Q when gcd(P_0-Q_0,P_1-Q_1,P_2-Q_2)=1, using nonnegative gcd. This is equivalent to distinction modulo every prime. Write e_x for the x-th unit vector, x in {0,1,2}.

Root the block-incidence tree of a connected cactus. Its blocks are bridges and simple cycles of length at least three. A rooted decoration is a vertex v together with any selected descendant blocks (with all their descendants). Its internal degree is h and s=min(2, number of vertices other than v). A lower table F assigns to each proposed total profile P in S a set of possible internal contributions U in S with U<=P componentwise and |U|=h. Soundness means that every listed U has an actual edge labeling of the decoration yielding contribution U at v, all nonroot profiles being actual and <=D, and every internal edge robust, using P as the externally specified profile of v. Missing entries need not be impossible. Inclusion is entrywise.

The empty decoration has F0(P)={0}. Combining decorations at a common root takes the Minkowski sum of their rows and discards vectors not <=P. This preserves soundness because the subdecorations share only their root and the proposed profile P. Types add by (h,s)+(e,t)=(h+e,min(2,s+t)), provided h+e<=D.

For a child decoration F, define L_F(x_1,...,x_k) as the set of Q in S with Q-sum(e_xi) in F(Q). A bridge to that child has lower table
B_F(P)={e_x: e_x<=P, some Q in L_F(x) has P~Q}.
Its type is (1,min(2,s+1)).

For a cycle through the root, order its other vertices u_1,...,u_l, l>=2. Each has a decoration F_i excluding the cycle. Define a Boolean relation T_F on the 3|S| states (x,P) by
(x,P) T_F (y,Q) iff P~Q and Q in L_F(x,y).
The state records incoming edge color and previous vertex profile. The product of the l relations uses ordinary existential relational composition. For a product W define the closing table
C_W(P)={e_x+e_y <= P : for some Q~P, (x,P) W (y,Q)}.
It is sound: a relation path specifies all cycle edge colors and adjacent profiles; its witnesses independently label the descendant decorations. The closing comparison enforces the final edge to the root. The root block type is (2,2). All operations above are monotone under entrywise inclusion. Only child decorations with h+k<=D are required when adding k external ports.

## Finite inductive certificate

The standalone Python program [robust_cactus_agent1.py](../sims/robust_cactus_agent1.py) constructs finite collections R[h,s] (root decoration tables), B[e,t] (block tables), T (one-vertex transition relations), and W (walk relations of at least two transitions). All tables and relations use integer bitsets; containment is exact, with no numerical approximation. It verifies the following implications explicitly:

* Some R[0,0] member is contained in F0.
* Every R[h,2] member accepts a root profile P in its own row F(P).
* The bridge of each R[h,s] member, when h+1<=D, contains a member of B[1,min(2,s+1)].
* The transition of each R[h,s] member, when h+2<=D, contains a member of T.
* Each permitted sum of R[h,s] and B[e,t] members contains a member of R[h+e,min(2,s+t)].
* Each product of two T members contains a W member.
* Each W member closed into a cycle contains a B[2,2] member.
* Each product of a W member and a T member contains a W member.

These are sufficient independently of the discovery process. Induct on the rooted block tree: bridge and transition implications apply to each already processed child decoration; the two-transition seed and right-extension implication apply inductively to every cycle length; the closing and sum implications combine all its child blocks. Monotonicity carries lower representatives to actual attainable tables throughout. Thus every full connected component has a sound root table containing an R[h,2] member (order at least three), which accepts a profile with no external ports. Independent components are combined using the same three class names. A triangle requires three distinct classes, since two equal edge colors give equal incident profiles at two adjacent vertices.

The discovery algorithm starts with the empty decoration and leaf bridge, maintains inclusion-minimal lower representatives, and alternates root sums, bridge/transition formation, and walk closure until the block collections stabilize. Discarding supersets is safe for the required lower containment direction. The final explicit checks do not rely on any inferred stabilization or bounded graph enumeration.

Run **python robust_cactus_agent1.py 14** (standard Python 3, not with -O). The degree-14 experimental implementation returned the fixed point after two outer iterations: 128 root representatives, five block representatives (1 leaf bridge, 1 nonleaf bridge, 3 cycle), 35 transition representatives, 204 walk representatives. The explicit check counts in the order root acceptance, bridge, transition, sum, two-transition seed, cycle closing, right extension were respectively **126, 127, 120, 614, 1225, 204, 7140**, all successful. The companion program is a standalone transcription of those exact operations and checks. Degree caps 4,5,6,8,10,12 also closed in discovery. Failure to close for any higher cap would not constitute a graph counterexample.

## Construction and general exact decision

For fixed D, one can compute the actual tables rather than lower representatives. Store witnesses for each nonempty entry in the sum, bridge, transition and relational product operations. Root acceptance and backtracking recover the labels. Each block edge/vertex induces a bounded number of operations on constant-size bitsets, so block decomposition, table construction and witness traceback take O(|V|+|E|) time and storage for the fixed cap. The finite closure proves the root accepts.

More generally, for any fixed number r>=2 of classes, use r-coordinate count profiles and the same exact (not merely lower) recurrence with the known actual degree of each vertex. There are at most (Delta+1)^(r-1) profiles of a prescribed degree, by choosing the first r-1 coordinates. Each row for the root's target profile has at most that many internal contribution vectors of the prescribed internal degree. A child cycle's transition state set has O_r((Delta+1)^(r-1)) states; for each root target and initial edge color, a direct forward Boolean DP tests all state pairs per interior vertex. The closing check and root sums (with a naive pairwise Minkowski sum for each target) take no more than O_r((n+m)(Delta+1)^(3r-3)) arithmetic operations, counting gcd tests separately as O(log Delta) Euclidean iterations for fixed r. Witness storage is O_r((n+m)(Delta+1)^(2r-2)), keeping reachability predecessors rather than all relation products. This gives exact robust-palette decision on arbitrary cacti for fixed r even beyond the certified positive degree cap, and is distinct from a separate-prime decision.

Limitations: the graph-theoretic induction is analytic, the finite certificate is executable Python rather than kernel-checked Lean, and the proof is not an all-degree theorem. Earlier attempts to use bounded signed-sum or residue abstractions did not close; they do not prove a negative result. Independent review and scoped novelty checks remain necessary.
