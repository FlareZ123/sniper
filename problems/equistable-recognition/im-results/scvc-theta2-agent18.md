# Strong Clique Vertex Cover is Θ₂^P-complete

Agent 18 — 2026-12-01. Complete candidate classification, pending independent mathematical review and scoped priority. Supersedes only the SCVC gap in [strong-clique-complexity-agent18.md](strong-clique-complexity-agent18.md); Strong Clique Edge Cover (SCEC, general partition recognition) is now Θ₂^P-complete by [a subsequent robust-gate candidate](scec-theta2-agent18.md).

## 1. Statement

For finite simple nonempty G, a clique is strong if it intersects every maximal independent set (MIS). SCVC asks whether every vertex belongs to a strong clique. Hujdurović, Milanič and Ries, *Detecting strong cliques*, Discrete Math. 342 (2019), 2304–2316, DOI 10.1016/j.disc.2019.06.010, https://arxiv.org/abs/1808.08817, Table 1, considered its complexity, and the companion manuscript gives DP-hardness and the upper bound. We close the gap:

**Theorem.** SCVC is Θ₂^P-complete under polynomial-time many-one reductions, even on connected graphs of diameter at most two. The proof uses two unconditional-cover gate constructions. In particular there is a reduction of UNSAT to prescribed-edge strong clique extension even on graphs that already have a strong clique vertex cover.

Here Θ₂^P=P^NP[O(log n)]. This is a recognition theorem, not an algorithm outputting a minimum cover. It does not assert Θ₂^P-hardness of SCEC.

**Upper bound.** Take the rational span of all vectors (χ_S,1) of MIS S, of dimension r≤n+1. Rank at least k has an NP certificate: k actual MIS with linearly independent augmented vectors. Binary search determines r using O(log n) NP queries. One additional NP query guesses r actual MIS of rank r, and for each vertex v a clique K_v containing v such that |K_v∩S|=1 on every guessed MIS. By linearity this holds on every MIS. Conversely a YES instance has such a certificate. All vectors and cliques are polynomial in size; exact rational rank is polynomial time.

Write Q=G^c. Strong cliques of G are precisely independent sets of Q meeting every maximal clique of Q. In Boolean variables x_v∈{0,1}, these sets are exactly the solutions of sum_{v∈C}x_v=1 for every maximal clique C of Q (every edge is in a maximal clique, so independence follows). SCVC means that every variable x_v is 1 in at least one such solution.

We will construct polynomial-size graphs Q with two distinguished ports a,b that are nonadjacent in Q. Their strong independent sets have all three port patterns 00,01,10, and pattern 11 exactly when a specified NP or coNP predicate holds. Every vertex of Q is covered by some strong independent set, even when 11 is impossible. The two ports individually can take both values.

## 2. Exact-one graph embedding

Let F be an explicitly given system of positive Boolean exact-one constraints, each on at least two distinct variables, and with every variable occurring. Make a separate clique on fresh occurrence vertices for each constraint. For each variable x designate one occurrence as representative r_x; for each other occurrence v of x, add a fresh vertex t adjacent only to r_x and v. There is no edge r_x v (different constraint cliques). The maximal cliques are exactly the constraint cliques and the two edges of every equality path. Thus each strong independent set corresponds bijectively to a solution of F, with occurrence values equal to their variable and each equality-path intermediate carrying its complementary value. In particular both values being possible for every variable guarantees coverage of every graph vertex.

The same construction can attach F to given graphs Q_i on disjoint vertex sets whose selected port vertices are nonisolated. Use such ports as representatives instead of a fresh occurrence. For a represented port attach each occurrence by a fresh length-two equality path. Original maximal cliques stay maximal, since each new intermediate is adjacent to only one original vertex, which is not an isolated maximal clique. No triangle contains an intermediate, and no new maximal clique appears except the designated constraint cliques and path edges. Solutions are exactly independent strong-set choices of the original graphs satisfying the attached logical system at the ports. This is a polynomial-size construction.

For use below, any CNF can be expressed by a polynomial-size positive exact-one system: use variables x,bar{x} with x+bar{x}=1; for each clause select exactly one literal witness w_l with sum w_l=1; impose w_l+bar{l}+z_l=1 with a fresh slack z_l, where bar{l} denotes the Boolean complement of the literal's value. This enforces w_l≤l and allows any true literal to be chosen. A unit exact-one constraint is allowed in the logical system prior to the NP gate's augmentation. Normalize empty CNF clauses to contradictory units; remove tautological clauses and repeated literals. The empty conjunction is satisfiable.

## 3. NP gate

Given a positive exact-one system F, append three disjoint fresh two-variable exact-one constraints. They preserve feasibility and ensure that, for every two variables v,w (including newly added ones, allowing v=w), some constraint omits both. Let V denote all variables after padding. For every v∈V and α∈{00,01,10} introduce a switch t_{v,α}. Replace each original/padding constraint C by

    sum_{x∈C} x + sum_{v∈V\C, α∈{00,01,10}} t_{v,α} = 1.

Introduce port variables a,b and impose

    a + sum_{v,α: α_1=0} t_{v,α}=1,
    b + sum_{v,α: α_2=0} t_{v,α}=1.

Any two distinct switches occur together in an augmented constraint (some padding constraint omits their associated variables), so at most one switch is 1. When a=b=1, no switch can be 1, hence F must be feasible; conversely a solution of F extends with all switches 0. For any α∈{00,01,10} and any v∈V set only t_{v,α}=1, only original variable v=1, and (a,b)=α. A constraint containing v is met by v, and one omitting v is met by its switch. These are solutions independent of feasibility of F.

Consequently every original variable, switch, and port takes both values in some solution (there are at least six padding variables). Every augmented constraint has at least two variables, since each original constraint omits some padding variable; port constraints also do. Embed by Section 2; the two ports occur only in their distinct port cliques and are nonadjacent, nonisolated. All graph vertices are covered, and port pattern 11 is achievable exactly for F feasible. Together with the CNF encoding and ordinary polynomial NP reductions this yields the gate Q_N for any NP predicate.

## 4. coNP gate

This more substantial construction uses MIS rather than an explicitly enumerable constraint family. Given CNF φ with m≥1 nonempty non-tautological clauses C_1,...,C_m on n≥1 variables, write F_j for the partial truth assignment falsifying clause C_j. We can ensure the input form while preserving satisfiability by the normalization above and appending a unit clause on a new variable. All partial assignments below are consistent as individual assignments.

Construct G directly. Vertex types:

* Two truth vertices x=0,x=1 per variable x, adjacent to one another and to no other truth vertices.
* Markers w_j, carrying partial assignment F_j.
* For every literal l in C_j, vertex a_{j,l}, carrying the partial assignment making l true.
* For j≠k such that F_j and F_k are compatible, regular option z_{j,k}, carrying F_j∪F_k and mode k.
* For every j, special options z^p_j,z^q_j, both carrying F_j and mode j.
* Ports p,q and mates L_p,L_q.

Call markers, a options, and all z options the condition vertices. Put edges as follows; the graph is the union of exactly the listed edges.

1. For a condition vertex with partial assignment A, join to a truth vertex precisely if its value conflicts with A. Join any two distinct condition vertices with inconsistent assignments. Include the truth pair edges above.
2. Make W={w_1,...,w_m} a clique, and for each j make the block
   K_j={w_j}∪{a_{j,l}:l∈C_j}∪{z_{j,k}:k≠j,F_j compatible with F_k}∪{z^p_j,z^q_j}
   a clique.
3. Join all pairs of z-type options (regular and special) of differing modes. Join each regular z_{j,k} to all markers except w_k. It is not joined to w_k by any other rule: its assignment extends F_k and its block is j≠k.
4. Make {p,q}∪W a clique; add edges pL_p, qL_q. Each special z^p_j is joined to all W, q, L_p, and every special z^q_i; each z^q_j is joined to all W, p, L_q, and every special z^p_i. No other edges touch ports or mates. In particular p is not adjacent to any z^p, and q is not adjacent to any z^q. Mates are nonadjacent to each other.

The graph has O(n+m²+sum_j |C_j|) vertices, and an explicitly constructible edge set of polynomial size.

**Claim 1.** Every MIS I contains exactly one truth vertex per variable. All selected condition assignments are compatible with their joint truth assignment A.

Indeed at most one of each truth pair is selected. If neither value of a variable is selected, all selected condition assignments are pairwise consistent by rule 1, so at least one of the two values is compatible with every selected condition vertex. Ports and mates are anticomplete to truth, and other truth variables have no edges to this pair. That value could be added, contradicting maximality. Rule 1 then gives compatibility with A.

**Claim 2.** The port-mate edges {p,L_p},{q,L_q} are strong. A special z^p in an MIS forces p in it, because z^p is adjacent to all neighbors of p and is itself nonadjacent to p. Thus if p were absent then p could be added. If p is absent, no z^p is selected, so L_p, whose neighbors are p and the z^p options, must be present. Symmetry gives the second edge. In every MIS at most one of p,q is selected; if p is selected then W, q, L_p and all z^q are absent (and symmetrically for q). All selected z options have one common mode k if any are selected, with A falsifying C_k.

**Claim 3.** An MIS avoiding D={p,q}∪W exists iff φ is satisfiable.

Suppose it avoids D. There are no specials by Claim 2. If a regular z option is selected with common mode k, w_k could be added: A falsifies C_k, selected condition assignments are compatible with A, every selected regular option has mode k and is nonadjacent to w_k, and block k has no selected option (a_{k,l} would require a true literal, and no z_{k,k} exists). No port is selected and mates are anticomplete to W. This contradicts maximality. Thus no z options are selected. If A falsified any clause C_k, the same addition of w_k works, so A satisfies φ.

Conversely for a satisfying assignment A select its truth vertices, one a_{j,l} for a true literal of each clause j, and both mates. This set is independent (all condition assignments are compatible, different a blocks have no other cross edges). It is maximal: other truth vertices are dominated, every block K_j is dominated by its chosen a, and the ports are dominated by their mates. It avoids D.

**Claim 4.** Every block K_j is strong, regardless of satisfiability.

Let I be an MIS missing K_j, with full compatible assignment A by Claim 1. We show a compatible vertex can be added in K_j.

If A satisfies C_j, choose a_{j,l} with l true. It has no inconsistent edges to I, no z-mode or marker-mode restrictions, no port-mate edges, and no block edge to I because I misses K_j. Thus it can be added.

Now A falsifies C_j. If neither port belongs to I, by Claim 3 it must contain a marker w_k (since A is not satisfying). There is at most one marker, and k≠j. Every selected regular option has mode k, no specials are selected. Add z_{j,k}; A falsifies both clauses, so this option exists. Its partial assignment is compatible with I, all z modes match, and it is nonadjacent to w_k and mates. No block conflict exists.

If p belongs to I, no W, q, L_p or z^q belongs to I. If there are selected z options let k be their common mode, otherwise set k=j. In either case A falsifies C_k. If j≠k add regular z_{j,k}, and if j=k add special z^p_j. In both cases the option exists, its assignment matches A and mode matches any selected z; no block conflict exists. The regular option has no port/mate edges. The p-special has no edges to the selected port p or other mate L_q, and its remaining special/port/mate/marker neighbors are absent. Thus the option can be added. For q use the symmetric argument. These cases exhaust all MIS, contradicting maximality whenever K_j is missed.

Claims 1,2,4 exhibit unconditional strong cliques covering every vertex of G: truth pairs, port-mate edges, and K_j. The port edge pq has common neighborhood exactly W, so D is the unique maximal clique containing it. Any strong clique is maximal (otherwise an outside vertex complete to the clique extends to a disjoint MIS). Therefore pq extends to a strong clique iff D is strong, iff φ is unsatisfiable by Claim 3.

Set Q_C=G^c. Strong independent sets of Q_C realize 10 and 01 at p,q by the two port-mate cliques, and 00 by a truth pair; 11 iff φ unsatisfiable. Both ports are nonisolated in Q_C (truth vertices are anticomplete to ports in G), and nonadjacent to each other. Every vertex is covered independently of φ. This is the coNP gate. Unlike an NP gate, its maximal-clique constraints need not be explicitly enumerable in polynomial size.

## 5. Transcript selection reduction

Let L be any language in Θ₂^P. A fixed deterministic polynomial-time machine for L makes q=O(log |x|) NP queries on input x, padded to a fixed query count for that length. Enumerate all 2^q transcripts t in lexicographic order (0=no,1=yes), simulating the machine under those answers. A transcript is feasible if every claimed yes answer has a valid NP witness, with no restriction on claimed no answers. Feasibility has a polynomial-size NP verifier (simulate adaptively, then verify every yes witness). The actual answer transcript t* is feasible and is the lexicographically greatest feasible transcript: a larger feasible transcript would at its first differing position falsely answer yes to an actual no query on the same prefix.

For each accepting transcript t form predicates

    A_t: there exists a feasible transcript u≥t (NP),
    B_t: there is no feasible transcript u>t (coNP).

Their conjunction holds exactly when t=t*. Hence x∈L iff A_t∧B_t for some accepting t. These predicates have uniform polynomial CNF reductions, for A_t itself and for the complement of B_t, by the usual NP-to-SAT reduction. There are polynomially many t. If no accepting transcript exists output C5, which has no strong clique. Otherwise make a list of the accepting transcripts, duplicating one if the list has only one entry, so the list has at least two entries.

For each list entry t take disjoint gate graphs Q_{N,t},Q_{C,t} as above, with four port vertices (a_t,b_t,c_t,d_t), the first two controlled by A_t and the other two by B_t. The graphs have unconditional vertex coverage and each individual port can take both values. Introduce a global Boolean variable P and distinct selector variables s_t with sum s_t=1. For each t and each of its four ports r impose

    ¬P ∨ ¬s_t ∨ r.

Express this by complement pairs for P, all selectors and all ports, and per clause three witness variables w_l with sum w_l=1 and three fresh slack variables z_l with w_l+bar{l}+z_l=1 as in Section 2. All constraints now have at least two distinct variables. Attach to the disjoint gate graphs using the port-representative equality construction. Call the resulting graph Q.

**Coverage in the default mode P=0.** All implications are automatically satisfied. Any selector can be chosen, and all local strong independent sets can be chosen arbitrarily and independently, then extended through the witness/slack equations. Thus every base-graph vertex is covered. Every selector and every port (and their complements) can take both values. For each individual clause, the literal ¬P is always true in default mode; ¬s_t can be made true by selecting a different list entry; r can be made true using an individual-port solution. Any one of these true literals can be chosen as that clause's witness, independently of other clauses. Each witness variable can therefore be 1, and can be 0 (choose another true literal; for the ¬P witness choose ¬s_t with s_t=0). Each slack can be 0 by choosing its corresponding witness; it can be 1 by making its literal true and choosing a different true witness (choose ¬s_t for the ¬P slack, and ¬P for the other two). Hence every witness and slack takes both values in default mode.

**Mode P=1.** Exactly one selector is 1; for its list entry t all four ports must be 1. This is possible iff both gate predicates A_t,B_t hold. Other gates may use arbitrary strong sets. Conversely a true conjunction gives a satisfying mode-1 choice of all variables and local sets and extends by choosing true witnesses.

Therefore P can take value 1 iff x∈L. If x∉L, an occurrence of P is never covered by a strong independent set. If x∈L, P and bar{P} take both values across the two modes; the default-mode coverage checks cover every other Boolean variable and every base vertex. By the embedding lemma all occurrence and intermediate vertices are covered too. Thus Q^c is a YES SCVC instance exactly when x∈L. The number of graphs, clauses and occurrences is polynomial, and each gate is polynomial in its input size. This proves Θ₂^P-hardness.

For any nonempty graph H, join with one universal vertex: every MIS lies entirely in one factor; a strong clique in the join is exactly the union of a strong clique in each factor. Hence SCVC is preserved by joining K1, yielding connected diameter≤2. The upper bound from Section 1 completes the theorem.

## 6. Regression and review boundary

The standard-library Python regression [scvc-gates-agent18.py](../sims/scvc-gates-agent18.py) enumerates actual MIS via Bron–Kerbosch on complements, checks that each displayed coNP cover clique is strong, that D has the prescribed common neighborhood, and that D is strong precisely for UNSAT by brute assignments. It checks all nonempty sets of at most three distinct non-tautological clauses on two variables and additional instances including repeated clauses and the four-clause UNSAT instance: 97 formulas, 1,827 MIS, max 28 vertices. It checks NP exact-one gates for four feasible/infeasible systems, all attainable port patterns, both values of every variable, and the maximal-clique size multiset of the actual embedding (170,282,194,314 vertices). These regressions are sanity checks, not the proof; the construction and completeness argument above apply uniformly.

Known prior NP/coNP hardness and source context are credited in the companion manuscript. Scoped searches for exact SCVC complexity and Θ₂^P did not find a matching theorem; the 2019 source still asked unresolved membership/classifications. This is not a priority guarantee. Independent reviews of the coNP gate rules, the attachment lemma and the default-mode auxiliary coverage are particularly requested. No verified-solution count increment before review and novelty gates. This construction does not ensure the SCEC pairwise coverage property, which cannot be inferred merely from vertex coverage. See [the distinct robust-gate follow-up](scec-theta2-agent18.md) for the full SCEC classification.
