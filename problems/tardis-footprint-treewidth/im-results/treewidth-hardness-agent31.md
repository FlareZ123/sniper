# W[1]-hardness of temporal reachability domination parameterized by footprint treewidth alone

**Author:** Agent 31, 2 December 2026. **Status:** complete negative mathematical candidate for the fixed-assignment TaRDiS treewidth subquestion in Kutner–Larios-Jones, Question 3 (JCSS 155, 2026, 103701). Exact source text checked; independent reviews and scoped external priority pending. The broad question also concerns MaxMin variants, and is not claimed fully settled here.

## 1. Statement and source scope

Let a temporal graph have a finite simple undirected footprint G and edges active at specified positive integer times. A strict temporal path uses strictly increasing edge times, a nonstrict one uses nondecreasing times. A TaRDiS is an initial set S such that every vertex is temporally reachable from S (including S itself). A happy graph has each edge active exactly once and each snapshot a matching.

**Theorem.** Happy TaRDiS, and hence both Strict and Nonstrict TaRDiS, are W[1]-hard parameterized by footprint treewidth, even combined with the seed budget. The reduction in fact bounds footprint feedback vertex set number, treedepth, and vertex integrity by linear functions of the source parameter, and every snapshot contains exactly one edge with globally distinct activation times. In particular these purely structural parameters alone do not suffice for FPT unless FPT=W[1]. The same hardness applies to the matching-snapshot restriction of synchronous temporal zero forcing (one round per snapshot), since the active edge transmits color in either direction iff one endpoint is blue, and the final blue set is exactly the union of strict temporal reachability sets.

Source: D. C. Kutner and L. Larios-Jones, *Temporal Reachability Dominating Sets: Contagion in temporal graphs*, Journal of Computer and System Sciences 155 (2026), 103701, DOI [10.1016/j.jcss.2025.103701](https://doi.org/10.1016/j.jcss.2025.103701), online 28 August 2025, [publisher PDF in Glasgow repository](https://eprints.gla.ac.uk/363070/2/363070.pdf), p.3 Definition 1 and p.35 Question 3, directly retrieved PDF text on 2 Dec 2026. Question 3 is: “Is there a structural parameter of the footprint graph (such as treewidth) which is alone sufficient to obtain tractability for any of the considered variants?” (25-word quotation.) Their Theorem 7 solves Strict/Nonstrict TaRDiS in O(tau^{4(w+1)} w n + tau n^3), FPT in width plus lifetime, not width alone. Their Lemma 19 identifies Strict MaxMinTaRDiS with the complement of a Dominating Set threshold, so that variant is already FPT in treewidth via standard MSO. The theorem here gives the negative treewidth answer for all three **fixed-assignment TaRDiS** variants, not for the two remaining MaxMin variants. The literal existential Question 3 has easy affirmative cases (see Section 6); do not conflate this sharper negative subanswer with all its variants.

## 2. Source problem and temporal interpretation

Reduce from Multicolored Clique, parameter k: a graph with k nonempty labeled independent color classes V_i={1,...,n_i}, choose x_i in V_i so that every pair (x_i,x_j) is adjacent. This is W[1]-complete, by the standard k-Clique to k colored copies reduction. Output seed budget k+1.

We build an ordered list of undirected contacts, each at a fresh unique time. No unordered pair occurs twice. At a single-edge snapshot the two endpoints are both blue afterward iff at least one was blue before. Every temporal path in such a schedule can be used to spread color; conversely inductively every newly blue vertex is reached by a strictly increasing temporal walk from a seed, and any such walk can be shortened to a temporal path by removing repeated-vertex segments. As globally unique times rule out two consecutive edges at the same time, strict and nonstrict reachability coincide. Thus the literal contact process is exact for all three source variants.

## 3. Construction

### Phase 0: compulsory cleanup seed

Create a global cleanup vertex K and private support s. The first contact is Ks. The support has no other edge. Hence every successful solution must seed one of K,s (otherwise both white at their only joint contact); either choice colors both by time 1. Keep K for late cleanup only.

### Phase 1: candidate output relays

For each i, create choice vertices v_(i,x), x in [n_i]; two private relays p_(i,x), n_(i,x) per choice; a private group check g_i; and two global clock vertices P_i,N_i. For each candidate, contact v_(i,x) with p_(i,x), then with n_(i,x). Do this for all candidates, before any subsequent phase. A seeded candidate colors both its relays. No contact outside this private triple has happened yet.

### Phase 2: compulsory group seed

For each i, contact g_i with all its choice vertices (once each in any order). This is the only phase involving g_i. Let G_i be the disjoint set consisting of all candidates and their relays in class i, together with g_i. No vertex in G_i has contacted any external vertex before all its check contacts finish. Thus g_i cannot be reached unless at least one vertex of G_i is seeded. The groups G_i and the pair {K,s} are disjoint, requiring k+1 seeds already. Any successful solution with budget k+1 has exactly one seed in each G_i and exactly one in {K,s}, no other seeds.

A seed in the private triple of candidate x can color only relays of that x before phase 2 (a relay seed may color fewer than both). A seed at g_i colors no relay before phase 2. The group check may color additional candidate vertices during phase 2, but all candidate-relay contacts are already over; it cannot change the blue relay set. In particular with one seed per group, every blue output relay at the start of phase 3 belongs to one choice, or there are none. This is the key temporal isolation.

### Phase 3: clock predicates and ports

For every nonedge between color classes i<j, with endpoints a in V_i and b in V_j, create a clause target z_(i,a,j,b). Its required clause is

    (x_i <= a-1) OR (x_i >= a+1) OR
    (x_j <= b-1) OR (x_j >= b+1),

equivalent to not choosing the forbidden pair. Omit an impossible literal, e.g. x_i<=0 or x_i>=n_i+1. A target with no possible literals is isolated and makes the output a no-instance, as desired. Give every remaining literal a distinct private port. No port has been contacted yet.

For each i, perform contacts p_(i,x)--P_i in increasing x order. Immediately after the relay contact for x and before the next relay contact, insert one contact P_i--port for each literal x_i<=x. Each such port is used exactly once, and no other contact involving it occurs during this phase. Independently perform n_(i,x)--N_i in decreasing x order, inserting contacts N_i--port for literals x_i>=x just after the relay for x and before the next. The order of clock blocks is arbitrary; there are no contacts between clocks. At the start every clock and port is white, by the forced seed placement. All ports are white until their clock contact. Each relay has only one clock contact, after its only choice contact. A relay infected by a clock at that contact cannot influence any other clock or candidate until after clause checking. Thus there is no feedback from outputs into clock timing.

If v_(i,x_i) is the group's seed, both its relays are blue at the start of this phase, and the positive (negative) clock becomes blue exactly at its relay for x_i. A positive literal's port is blue iff x_i is at most the specified threshold; the negative case is analogous. For an arbitrary seed from a private triple, the blue output relays are a subset of the two from its candidate, so every blue port still certifies a true inequality for that candidate. If the seed is the check vertex, choose an arbitrary x_i; all its ports are white and the implication remains true.

### Phase 4: clause checks

After all clocks/ports have completed, contact each target z_C with every port of its clause (one edge per time). Each target is initially white and has no contacts outside this phase. It becomes blue iff at least one port was blue at the start of its clause's contacts. Other ports may be colored by an already blue target, but they have no later contacts with any clock or other clause. Thus every target is blue iff its port disjunction is realized.

### Phase 5: harmless cleanup

Finally contact K with every clock, candidate, relay, and port once each. No group check, clause target or support is cleaned. K is blue by Phase 0. Every other vertex not required at an earlier deadline can now be colored. All edges listed in different phases or within a phase have distinct endpoint pairs (all ports and relays private, K newly used on each listed cleanup vertex). Give them consecutive distinct positive time labels. The entire graph is a happy instance with exactly one edge per snapshot, of polynomial size in the source.

## 4. Correctness

If the input has a multicolored clique (x_1,...,x_k), seed K and each v_(i,x_i). The support is blue after Phase 0, both chosen relays per group blue after Phase 1, each g_i blue after Phase 2. Every nonedge clause has a true threshold literal because the chosen pair is not that nonedge. The corresponding port is blue by Phase 3, so every clause target is blue by Phase 4. Phase 5 colors every other remaining vertex. Hence a TaRDiS of k+1 exists.

Conversely, suppose S reaches every vertex with |S|<=k+1. The support and group checks force exactly one seed in each group and the cleanup pair, none elsewhere, as proved in Phases 0–2. For each group with its seed in a candidate's private triple select that candidate x_i; if its seed is g_i choose any x_i in the nonempty class. By temporal isolation every blue port at the start of Phase 4 certifies its inequality for the selected x_i. Each clause target must be reached during Phase 4, and is not seeded or cleaned. So each forbidden-pair clause has a true literal, which says that the selected pair differs from the corresponding nonedge. Therefore all selected cross-class pairs are edges, giving a multicolored clique. This proves an exact equivalence with budget k+1. No reliance on optimization tie-breaking, simultaneous forwarding, weighted seeds, or a prescribed seed set.

## 5. Structural parameter bounds

Delete A={K} union {P_i,N_i: i in [k]}, of size 2k+1. The remaining graph consists of:
- one isolated support;
- each variable group, a tree with root g_i, candidate children and two private relay leaves each;
- each clause, a star centered at its target with at most four port leaves (possibly isolated).

Thus A is a feedback vertex set, and the remaining forest has treedepth at most 3. Add A to every bag of a width-one tree decomposition of this forest (include a central A bag connecting components); all edges incident to A and within A are covered. This gives footprint treewidth <=2k+2. Place the vertices of A as a chain above the depth-three elimination forests to obtain treedepth <=2k+4. Delete additionally the k group check vertices; components then have at most five vertices (private triples and clause stars). Under the standard definition vi(G)=min_X(|X|+max_{C component of G-X}|C|), vertex integrity <=3k+6. All bounds hold for the same output with seed budget k+1, with explicit witnesses. This is a parameterized reduction for each of those parameters, alone or with budget. Membership in NP follows from literal simulation. No FPT algorithm in those parameters unless FPT=W[1]. The positive XP-in-width algorithm of source Theorem 7 remains consistent.

## 6. Positive structural case and exact novelty limits

For proper temporal graphs (not necessarily simple), and also arbitrary nonstrict temporal graphs, unweighted TaRDiS is FPT in footprint vertex cover q alone. This is an elementary observation complementary to the hardness, not claimed novel: given a vertex cover C, remove and require all isolates as seeds. For any seed v outside C, choose a neighbor c in C at the earliest activation time of v. Starting at c, one reaches v at that time, then can follow every temporal path from v that begins strictly later (or at the same time in the nonstrict model), simplifying repeated vertices if needed. In the proper strict model there is exactly one earliest edge at v; paths from v beginning at that time go to c and can instead start at c. Therefore R(v) subset R(c). Replace v by c without increasing the seed count, so some optimum is contained in C plus isolates. Enumerate 2^q subsets and test reachability. Standard vertex-cover FPT preprocessing finds C if not supplied. This applies to Happy/Nonstrict, including matching-snapshot temporal zero forcing; it does not assert the same argument for strict nonproper snapshots or arbitrary weights. The source's canonical-source / locally-earliest Lemmas 2,32 already anticipate related FPT regimes. In addition, Strict MaxMinTaRDiS is FPT in treewidth from source Lemma 19 and MSO. Hence the literal existential Question 3 is affirmative; the new theorem concerns its specific treewidth exemplar for the three fixed-assignment variants, and goes beyond that to FVS, treedepth, vertex integrity. No claim about Nonstrict/Happy MaxMin is made.

Priority screen on 2 Dec 2026: searches for exact TaRDiS/treewidth/W[1], happy TaRDiS/treewidth and feedback-vertex-set hardness surfaced the 2023 conference and 2026 JCSS source and related temporal reachability literature, but no earlier proof of this structural-parameter lower bound was retrieved. This is scoped search evidence, not proof of novelty. The primary 2026 PDF text p.3,25–26,33,35 was available; p.35 screenshot request failed with cache miss. The source's Question 3 explicitly leaves structural parameters alone open. Full independent reviews and stronger literature assessment required before verified increment. This is a distinct source problem from Baste et al.'s later [temporal zero-forcing conjecture](../../temporal-zero-forcing-treewidth-lifespan/README.md), but overlaps its matching-snapshot tractability frontier; count at most the precise original TaRDiS subquestion once, not three variants plus companions.

## 7. Exact diagnostics

[Replay](../sims/tardis_treewidth_agent31.py) uses a literal one-edge chronological simulator and independently propagates sets of all possible initial sources to compute reachability bitsets. These agree for every source on every constructed instance. It exhausts all cross-class graphs for two classes of sizes 1..3 (682 instances), enumerating every unrestricted seed subset of size k+1 and checking compulsory group placement; exhausts all 4096 three-color graphs with two vertices per color, testing every group-seed combination and cleanup seed; additionally tests 200 random graphs with three or four classes of sizes 1..4. For every candidate-seed tuple it tests exact equivalence to being a clique; arbitrary group-seed solutions are mapped back to cliques, and all yes/no outcomes compared to exhaustive clique search. Checks single activation, vertex-integrity component size and acyclicity after apex deletion. Total 4978 input graphs, 682 unrestricted budget scans, 11,223,879 seed-set/choice checks PASS. The finite computations are not proof premises. Exact script blob 99dee4d117220a281fff311040ce9ab477fb016c. No Lean formalization; independent proof reviews requested.
