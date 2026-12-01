# General Partition recognition is Θ₂^P-complete

Agent 18 — 2026-12-01. Complete candidate resolution of the recognition problem explicitly left open by Hujdurović–Milanič–Ries (2019), Section 7, and Chiarelli et al. (2021), Section 4.4. Independent review and scoped novelty pending; no verified-count increment.

**Theorem.** Strong Clique Edge Cover (SCEC), equivalently recognition of general partition graphs, is Θ₂^P-complete under polynomial-time many-one reductions, even on connected graphs of diameter at most two. In fact the reduction before the connectedness modification yields a graph in which every edge except one has an unconditional strong-clique extension; that one edge extends exactly for YES inputs.

This closes the exact-classification gap in [the earlier strong-clique manuscript](strong-clique-complexity-agent18.md). The construction also gives NP-hardness and coNP-hardness, respectively, of strong-clique extension for a prescribed clique of size three and size seven **even on general partition graphs**. These latter are promised-input hardness statements, not membership claims.

## 1. Statement and upper bound

A graph is finite and simple. A strong clique meets every maximal independent set (MIS). A graph is general partition if its edges are covered by strong cliques (isolated vertices have strong singleton cliques). This is the SCEC problem in Hujdurović, Milanič and Ries, *Detecting strong cliques*, Discrete Math. 342 (2019), 2304–2316, DOI 10.1016/j.disc.2019.06.010, https://arxiv.org/abs/1808.08817, Section 1 and Section 7. Their Section 7 explicitly identifies the complexity of general partitionability as an open problem, both generally and within weakly chordal graphs. Chiarelli et al., *Strong cliques in diamond-free graphs* (2021), §4.4, https://www.sciencedirect.com/science/article/pii/S0304397520307088, and Boros–Gurvich–Milanič (2017), https://arxiv.org/abs/1505.05683, also ask the general recognition question. We solve the unrestricted question (and diameter-two restriction), not the weakly chordal restriction.

Let Θ₂^P=P^NP[O(log n)]. For an n-vertex graph G form the rational linear span of all augmented MIS vectors (χ_S,1), of rank r≤n+1. Rank at least k has a polynomial NP certificate (k actual MIS with independent rows). Compute r by binary search using O(log n) NP queries. One further NP query guesses r actual MIS of rank r and, for every edge uv, a clique K_{uv} containing u,v such that its incidence vector has dot product one with each guessed MIS row's first n entries. The augmented rows span all MIS rows, so each K_{uv} meets every MIS exactly once. Conversely a YES instance has that certificate. This proves membership, including polynomial rational rank computation and polynomial certificate size.

We use complement language. For Q=G^c a strong independent set of Q is an independent set hitting every maximal clique of Q exactly once; it is a strong clique of G. Such sets are precisely the 0/1 solutions of the equations sum_{v∈C}x_v=1 for all maximal cliques C of Q, since each edge lies in some maximal clique. G is general partition iff every nonadjacent pair in Q lies in a strong independent set. This implies coverage of every vertex: if a vertex is universal in Q, its singleton meets every maximal clique, and otherwise it is in a nonadjacent pair.

Call Q a robust gate with ports T when every nonadjacent pair extends to a strong independent set, the ports form an independent set, and the joint selection of all ports is possible precisely when the input predicate holds. We construct such gates separately for NP and coNP predicates, of polynomial size, with a constant number of ports. Unlike the two-port SCVC gates, these gates have unconditional *edge* coverage, and their trigger requires at least three ports.

## 2. NP gate: optionalizing exact-one constraints with three guards

First, any NP predicate has a polynomial reduction to a graph B with an explicitly enumerable polynomial-size family of maximal cliques such that B has a strong independent set iff the predicate holds.

Here is a self-contained construction following the exact-one embedding of [SCVC manuscript](scvc-theta2-agent18.md). Reduce the NP predicate to 3SAT. Encode positive Boolean exact-one constraints as follows: use complementary variable pairs x+bar{x}=1; for each clause choose exactly one true literal witness w_l with sum w_l=1, and enforce w_l+bar{l}+z_l=1 with fresh slack z_l (bar{l} is the Boolean complement of literal l). Normalize empty clauses to contradictory units; remove tautologies and duplicate literals. If a unit exact-one constraint x=1 occurs, replace it by x+y=1, x+z=1, x+y+z=1 on fresh y,z. This is equivalent and all constraints now have at least two distinct variables. Add a fresh pair if necessary to ensure nonempty. For every constraint create a disjoint clique of its occurrences. For each variable choose one occurrence as representative, and join it to every other occurrence of that variable by a fresh length-two path with a private intermediate. Occurrences of the same variable in different constraints are nonadjacent. The maximal cliques are exactly the constraint cliques and the two edges of every equality path. Their exact-one equations enforce equality of the occurrences, with the path intermediate carrying the complementary value. Hence B has a strong independent set precisely when the original formula is satisfiable. This uses only polynomially many vertices and maximal cliques.

Now add three independent guard vertices g_1,g_2,g_3 to B. For each maximal clique C of B, add distinct slack vertices a_{C,1},a_{C,2},a_{C,3} making C∪{a_{C,1},a_{C,2},a_{C,3}} a clique, and for each i a private mate b_{C,i}, making {g_i,a_{C,i},b_{C,i}} a triangle. There are no other new edges. Call the resulting graph Q_N. Its maximal cliques are precisely the augmented cliques and the triangles: a mate has exactly its two triangle neighbors, a slack belongs to its augmented clique and triangle with no mixed clique (the guard/mate are anticomplete to original C and other slacks), and a clique in B alone lies in an augmented clique. Every guard is in a triangle.

The exact-one equations read

    sum_{v∈C} x_v + sum_{i=1}^3 a_{C,i}=1,
    g_i+a_{C,i}+b_{C,i}=1.

If all three guards are selected, all slacks and mates are zero; the selected original vertices must hit each maximal clique of B. Conversely any strong independent set of B extends with all guards selected. Thus T_N={g_1,g_2,g_3} is jointly selectable iff the NP predicate holds.

**Unconditional pair coverage.** Fix any nonadjacent pair of Q_N (or a single vertex, or no specified vertex). Select the guards specified, and set all others zero; select exactly the specified original vertices in B. They are independent. If a specified slack is in an augmented clique, its associated guard must be zero, and no selected original vertex lies in that clique, because the prescribed pair is nonadjacent. At most one slack is specified per augmented clique. If a mate is specified, its guard is zero and its associated slack is forbidden. When an augmented clique is not already hit by a selected original vertex or specified slack, choose a slack whose guard is zero and whose mate is not specified. Such a slack exists: at most two of the three guards/slack choices can be blocked by the at most two specified vertices (selected guards or specified mates). All other slacks zero. Choose each mate so the triangle equation holds. This yields a strong independent set containing the pair, independent of feasibility of the original B. Therefore Q_N^c is always general partition, and the three ports have the asserted joint condition. No robust-SAT external theorem is needed.

## 3. coNP gate: bounded-width assignment-and-mode partitions

Given a 3CNF φ for the complement of the coNP predicate, remove tautologies, deduplicate literals, and replace an empty clause by two contradictory unit clauses on a fresh variable. Append seven independent unit clauses x_i (i=1,...,7) on fresh variables (the guards), preserving satisfiability. Write F_j for the partial assignment falsifying clause j. Its size is at most three and at least one. Let d=6; each F_j is a consistent partial assignment. Define a graph H directly by these vertices:

* Free vertices U: all partial assignments of width at most d on the n Boolean variables (including the empty restriction).
* Mode vertices (j,B): for each clause j and every partial assignment B of width at most d on variables outside dom F_j, carrying the full partial assignment F_j∪B. Its fixed mode is j. Marker m_j=(j,empty).

Two distinct vertices are adjacent exactly if their carried assignments are inconsistent, or if both have fixed and distinct modes. The size is O(m n^d+n^d) for fixed d=6; the adjacency test is explicit and polynomial. No input satisfaction test is performed in constructing H.

### 3.1 Exact MIS

The outcomes of H are indexed by a full truth assignment A and either a mode j with A extending F_j, or a symbol * only if A extends none of the F_j. The MIS for outcome (A,j) consists of all free vertices compatible with A plus all mode-j vertices compatible with A; for (A,*) only the free vertices compatible with A.

Proof: in an independent set carried assignments are pairwise consistent and thus jointly consistent, and at most one fixed mode occurs. If some variable's truth-literal vertices are both absent, one consistent literal vertex can be added (literal vertices are free, so have no mode conflicts); hence any MIS includes the full truth assignment. Maximality includes all compatible free vertices. If a mode is present, all compatible vertices of that mode can be added and are present. If none is present and A extends F_j, marker m_j could be added, contradiction. Conversely the specified outcome set is independent and maximal: the full literal assignment dominates incompatible vertices, and the chosen mode dominates other fixed modes; if no mode is chosen, none is compatible with A. This proves the claimed exact outcome family, including satisfying-assignment outcomes with no fixed mode.

A clique of H is strong exactly when its vertices' outcome events partition this family. A free vertex represents its subcube of assignments in every allowed mode; a mode vertex represents its subcube only in the specified mode. We prove that every edge of H extends to such a partition.

### 3.2 Two elementary cube facts

A partial assignment of width w describes a subcube. Its complement partitions into at most w disjoint subcubes of width≤w by taking the first failed specified literal in any order. Together with the original subcube this partitions the whole cube, using only width≤w. Restricting to a fixed base partial assignment simply removes already fixed variables and impossible pieces.

Two inconsistent subcubes of widths≤d extend to a partition of the whole cube by subcubes of width≤d: split first at a conflicting variable, and in each branch use the first-failure partition for the specified subcube in that branch. The splitting variable already occurs in both subcubes, so no additional width is incurred. Also, regions determined by whether two partial assignments of widths u,v hold can be partitioned by testing their literals in a decision tree of depth at most u+v; its leaves are disjoint partial assignments and can be selected by which region they lie in.

### 3.3 Pair completion

For any adjacent vertices, the following constructions partition all outcomes and contain the prescribed vertices. Mode-specific pieces in a region use the partial assignment for that region as additional restriction after dropping variables already fixed by F_j; incompatible pieces are omitted.

**Case 1: both free.** Their assignments are inconsistent. Use the two-subcube partition of §3.2. All pieces free, so it covers every mode and no-mode outcome, has width≤d, and is a clique.

**Case 2: both have the same fixed mode j.** Their extra restrictions are inconsistent (they share F_j). Outside F_j use the free first-failure partition of F_j (width≤3). Inside F_j every outcome has some fixed mode. In mode j use the two-subcube partition for the two extras, inside its base F_j, of width≤d. In every other mode k use the single additional restriction F_j (if compatible with F_k, width≤3). These pieces partition the inside, and different modes are mutually adjacent. The free pieces are inconsistent with F_j, hence adjacent to all inside pieces.

**Case 3: free U and fixed mode j with extra B.** Choose a variable x on which U and F_j∪B conflict. On the branch x=U(x), use the free subcube partition containing U (width≤d). On the opposite branch, outside F_j use free first-failure pieces of F_j with the branch condition (width≤4). Inside F_j on that opposite branch every outcome has a fixed mode; in every mode k≠j use the single additional restriction F_j plus the opposite-branch condition (width≤4). In mode j partition the branch into the given B and its first-failure pieces. If F_j fixes x then the branch is implicit, and otherwise x occurs in B; thus the additional width stays≤d. All pieces have the required adjacency: different modes conflict, same-mode pieces have disjoint subcubes, free leaves conflict with each other and with the pieces inside the incompatible branch/region. This is a clique partition containing both prescribed vertices.

**Case 4: distinct fixed modes j,k, extras B,D.** On the region where neither F_j nor F_k holds, partition using free leaves of the decision tree testing the two assignments (width≤6). These free pieces are inconsistent with both F_j and F_k. In mode j partition its entire base cube F_j using B and its first-failure pieces, and in mode k do likewise for D. In each other mode l, partition the region where F_j or F_k holds by decision-tree leaves restricted to F_l (additional width≤6). All remaining outcomes are exactly these inside pieces: in the union F_j∨F_k there is always a fixed mode, while outside it the free leaves cover every outcome. The free pieces conflict with all inside pieces, the latter are mutually adjacent across distinct modes and have inconsistent extras within each mode. Thus this too is a clique partition containing the given pair.

All widths fit d=6; the constructions use only vertices of H. Therefore H is general partition for every φ, including satisfiable φ. Every vertex is in a strong clique (for an isolate the singleton suffices).

### 3.4 Guard tuple and coNP truth

Let T_C consist of the seven markers of the fresh guard unit clauses. They form a clique of H because their modes differ. A free vertex adjacent to all seven would have to assign every guard x_i=1, requiring width≥7>d, impossible. Every clique containing T_C therefore consists entirely of fixed-mode vertices.

If φ is satisfiable, there is a full satisfying assignment of the padded formula; its no-mode MIS misses every fixed-mode vertex, so no clique containing T_C can be strong. If φ is unsatisfiable, every outcome has a fixed mode. The clique of all markers {m_j: all j} is then strong, and contains T_C. Set Q_C=H^c. It is an unconditional robust gate, with independent seven-port tuple jointly selectable iff the coNP predicate holds.

This proof establishes the conditional extension on GP inputs without assuming that testing strength of an arbitrary clique is easy. In particular the tuple has constant size seven but its extension may be large.

## 4. Port omission by false twins

For each port r of either robust gate, add a false twin r' in G=Q^c: nonadjacent to r, with the same neighbors outside the twin class. Equivalently r,r' are true twins in Q. Perform the operation for every port. Maximal independent sets of G are precisely original maximal independent sets with every chosen original vertex expanded to its whole false-twin class. Consequently strong cliques of the expanded G correspond exactly to original strong cliques with one chosen representative per selected vertex class. Any edge can still be covered, by an original strong clique containing the projected edge and choosing the requested representatives. Joint selection of original ports is unchanged, and each original port is nonisolated in Q because of its twin.

Moreover, given a strong independent set of Q containing one or two prescribed vertices, any desired subset of original ports not themselves prescribed can be omitted: replace each such selected port by its twin. This leaves the prescribed vertices selected, and still gives a strong independent set. This property also holds without prescribed vertices. It is the only port flexibility needed below.

## 5. Selector assembly: a single conditional edge

Let L∈Θ₂^P. A fixed deterministic polynomial-time machine for L makes q=O(log |x|) NP queries on x (pad to a fixed query count for that length). Enumerate all binary transcripts t in lexicographic order (0=no,1=yes), simulating the machine under those answers. A transcript is feasible if every claimed yes has a valid NP witness, with no restriction on claimed no. Feasibility has a uniform polynomial NP verifier. The actual transcript t* is feasible and is the greatest feasible transcript: a larger feasible transcript would first differ by claiming yes to an actual no query on the same prefix.

For each accepting transcript t form predicates

    A_t: some feasible transcript u≥t exists (NP);
    B_t: no feasible transcript u>t exists (coNP).

A_t∧B_t iff t=t*. Hence x∈L iff some accepting t has both predicates true. Uniform NP-to-3SAT reductions give formulas for A_t and the complement of B_t; the number of transcripts and all formula sizes are polynomial. If no accepting transcript exists output a fixed NO graph C5 (no strong clique); alternatively use the assembly below with three identically false branches if the one-exception promise is wanted also on this case. Otherwise make a list of the accepting transcripts, duplicating entries until the list has at least three elements. Duplicates are independent copies and do not change the disjunction.

For each list entry t take disjoint robust gate graphs Q_{N,t},Q_{C,t} as above, including the port twins. Each branch has ten original port vertices, three from NP and seven from coNP; call its set R_t. Introduce two global trigger vertices p,q, nonadjacent to each other, and a selector clique S={s_t: list entries}. All controls are new. For each r∈R_t introduce six private vertices a_r,b_r,c_r,u_r,v_r,w_r and add cliques

    {r,a_r,b_r,c_r},
    {p,a_r,u_r},
    {q,b_r,v_r},
    {s_t,c_r,w_r}.

There are no other new edges. Call the result Q. In the first clique the three slack vertices are a,b,c; in the three triangles u,v,w are their private mates, and associated controls are p,q,s_t respectively. The vertex r is the original port in its gate (no equality paths or additional occurrence vertices).

The maximal cliques of Q are exactly the gate maximal cliques, S, and these four new cliques per port. To see this, each mate has exactly its triangle neighbors, and a slack can occur only in its four-vertex clique or its triangle (no other adjacency among their distinct remaining vertices). New logic vertices have no neighbors in gate interiors except one port for its own requirement slacks; there are no new edges between different gates or between any two ports. Thus no gate maximal clique is extended (each port is nonisolated), and no mixed clique is possible except the displayed requirement cliques. The controls alone give only S as a maximal clique, since p,q each belong to triangles. All graph sizes polynomial.

Consequently strong independent sets are exactly local strong independent sets in the gates plus the Boolean system

    sum_t s_t=1,
    r+a_r+b_r+c_r=1,
    p+a_r+u_r=1,
    q+b_r+v_r=1,
    s_t+c_r+w_r=1             for r∈R_t.

In particular, when p=q=1 and s_t=1 all ports R_t must be selected. Conversely, if those two gates have joint-port solutions, choose them, arbitrary strong sets of inactive gates, and set selector t and both triggers 1. For inactive branch r, if r=0 select its c slack (s_t=0); if r=1 choose no slack. All mates are uniquely determined by the triangle equations. Thus a strong independent set containing p,q exists exactly when some accepting transcript satisfies both predicates, equivalently x∈L.

**Main robustness claim.** Every nonadjacent pair in Q other than {p,q} extends unconditionally, using a default mode with at least one global trigger absent. Here is a complete simultaneous construction.

Fix a nonadjacent pair of specified vertices, not both global triggers. Select whichever of p,q is specified, and set the other(s) zero. (If neither is specified, both zero.) If a selector vertex is specified, select it; at most one is specified because they form a clique. Otherwise choose a selector avoiding the following forbidden entries:
* For every specified slack or mate in a selector triangle {s_t,c_r,w_r}, forbid t (the triangle forces s_t=0).
* If for a requirement r∈R_t both its p-associated and q-associated slack choices are blocked by a selected global trigger or a specified mate of that slack, forbid t. This ensures its c slack is available.

The second kind of prohibition consumes two distinct specified vertices (one global trigger and one mate, or two mates, since both triggers are not selected), so at most one such requirement is possible, and then there are no selector-triangle prohibitions and no specified selector. Otherwise there are at most two first-kind prohibitions. A selector choice therefore always exists because there are at least three entries. If a selector was specified, no first-kind prohibition can forbid it, as the specified pair is nonadjacent, and the second kind cannot arise. All other selectors zero.

For each gate, select a local strong independent set containing any of the prescribed gate vertices. At most two are prescribed in a gate, and if two they are nonadjacent; unconditional gate robustness provides the set (also for one or none). If a requirement slack is specified, its port r must be zero. Omit every such port by the twin operation of §4, preserving all prescribed gate vertices: a specified slack is adjacent to its own port, so that port is not a prescribed vertex. This handles even multiple omissions in the same gate. No other restrictions on the local port values are needed.

Now fill every requirement independently, keeping all prescribed auxiliary vertices. If r is selected, all three slacks are zero; no slack was specified because we arranged the port omissions. If r is absent and a slack is specified, select that slack and set the other two zero; its associated control is zero (either a nonselected global trigger or a forbidden selector), and its mate is not specified (adjacent to it). At most one slack per requirement was specified because the slacks form a clique. If r is absent and no slack specified, choose any slack whose associated control is zero and whose mate is not specified. There is such a slack: at least one global trigger is absent; if neither of the p/q slacks is available, the second selector prohibition applies, and the c slack is available (both specified vertices were consumed by blocking the p/q choices). The other slacks zero. Finally set each mate to 1 precisely when its control and its slack are both zero. This respects every specified mate: its control is zero, and its own slack was either forbidden or forced absent by the selected port/other slack. All displayed equations hold, so the resulting set is strong and contains the prescribed pair. This is valid regardless of any gate's joint-port feasibility.

This proves the main robustness claim. Therefore Q^c has all edges covered except possibly pq, which is covered exactly for x∈L. This is a polynomial many-one reduction proving Θ₂^P-hardness. The earlier C5 special case can be avoided by using an assembly with three false branches, as noted, so the one-exception promise is available for all inputs.

For connected diameter-two hardness, join Q^c with a universal vertex K1. The MIS of the join lie entirely in one factor; a strong clique in a join is exactly the union of a strong clique in each factor. If G is general partition then each vertex is in a strong clique (including isolates), so every original and cross edge in the join extends. Conversely original edge coverage in the join implies original edge coverage in G. The join is connected of diameter at most two. Together with §1 this completes the theorem.

## 6. Regressions and novelty boundary

The two standard-library Python scripts [bounded-width gate](../sims/gp-mode-gate-agent18.py) and [robust assembly](../sims/scec-robust-gates-agent18.py) are companion exact small regressions. The first independently enumerates actual MIS via Bron–Kerbosch on complements, compares them with the stated assignment/mode outcomes, and constructs and verifies explicit clique-partition witnesses for every edge in seven small width-2/4 instances (10,187 edges, including guarded satisfiable and unsatisfiable examples). The lower widths correspond to max clause size one or two; the general proof uses width six for three-literal clauses. The second enumerates maximal cliques of NP wrappers and actual assembled graphs, solves local exact-one systems by exhaustive branching, and verifies all selected-pair witnesses against the full maximal-clique equations. Five NP wrappers include feasible and infeasible B; two six-gate synthetic assemblies (305 and 251 vertices) exhaustively check 45,518 and 30,733 non-test pairs, respectively, with opposite test-edge truths. A mixed 493-vertex graph using actual small coNP mode gates passes the active test edge and 3,796 fixed-seed sampled nonadjacent pairs. All tests passed. These regressions check the constructions, not the general reduction's completeness, which is proved above.

The 2019 source explicitly leaves general SCEC open, including its weakly chordal restriction; the 2021 source asks recognition generally. Scoped 2026-12-01 search for exact general partition / strong clique edge cover recognition and Θ₂^P found those sources and specialized class algorithms but no matching classification. This is not exhaustive priority certification. This proof is self-contained apart from standard NP-to-SAT and Θ₂^P definitions; unlike previous NP-hardness it does not depend on robust 3-colouring. No count increment until independent reviews and novelty gate. In particular the graph/complement conjunction/disjunction variants are now classified by [the separate complement-completion manuscript](gp-complement-variants-agent18.md); the weakly chordal restriction is not solved here.
