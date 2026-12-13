# Order-28 multiplicity-aware core relaxation and factored three-matrix model (A101)

Issue #4808. **Partial progress, no improved unrestricted endpoint yet.** The previous independently checked order-27 exclusions and A46's six degree-5,6,7 exclusions leave only stabilized core sizes (9,9,10) and target minimum incoming row degree d=2,3,4 (both source orientations). The two new models below strengthen/reorganize the search without re-running those six certificates. Source bundle [cop28-agent101.tar.gz](../sims/cop28-agent101.tar.gz), exact Git blob e4843bc72c22aa73c2181995bdad616d0e4094b7; scripts require Python standard library only. CoreCapacity101.lean contains seven checked transport/factorization theorems (five axiom-free, two standard axioms only). Not an end-to-end formalization of CNF generation or a claim that the remaining cases are UNSAT.

## 1. Multiplicity and ordinary transfers

Use the stabilized full-witness cores K of [A50](stabilized-core-agent50.md) and the A38 [hitting-mask model](core-eight-hitting-mask-agent38.md). For fixed target A of t points, let B,C be other cores. Actual vertex rows are their neighborhoods in A. U/V are families of selected row types. A38's distinct row relaxation and A46 cardinality constraints discard multiplicity. New variables M_k(r), D_k(r) respectively mean a row type is present and at least two actual vertices have that type. For a graph, set both to their exact meanings; D⇒M and Σ(M+D)≤actual source size. This truncates each multiplicity to at most two, retaining every necessary assertion of the existence of two distinct actual vertices. If an actual pair has different rows, use first slot in each; if rows equal, use first and second slot of that row. The second slot inherits any condition on its type, including existential projected Y/Z witnesses, so it may overestimate witnessed copies. This is safe in a necessary relaxation, not a reconstruction of actual witness sets.

For every point x, at least two actual vertices of each source cover it and at least two avoid it. At least two actual vertices admit the projected losing witness Y(x,r) (or Z). Every selected row has some such witness (full-core property). Each opposite row pair is incomparable and its union is not all A. Fix the globally minimal incoming row r0=[0,d) in U, and choose a full witness at point x0=d outside it. All incoming row sizes in [d,t−2]. These follow from the known core properties, as in A38/A46. If a candidate U row w contains x0, ordinary transfer from r0 forces |r0 minus w|≥2, so discard incompatible types. If U projected witness Y(x,r) has x in r0, require |r minus r0|≥2. Every V row must be compatible with r0. These filters and the lex order of M flags under adjacent swaps within r0 or its complement excluding x0 are necessary: choose the lex-minimum relabeling in the whole preserving permutation group. Duplicate flags/projected variables are relabeled together.

Define Q^1_k(a,x), Q^2_k(a,x) to indicate respectively at least one, or at least two available slots of projected response types in family k at x containing old robber point a. A losing state with robber a in A and guards w in B, v in C implies, for every x∈w, Q^2_B(a,x) and Q^1_C(a,x). Indeed B cop can enter A at x and C cop can choose any C guard; if only one B response were available, choose a C neighbor of it to forbid it. Simultaneously rotating C cop into B also yields a C response, since it has positive cross degree. Symmetric statements hold for x∈v. Thus define G_k(w,a) by M_k(w), a outside w, and Q^2_k(a,x)∧Q^1_other(a,x) for every x in w. Every actual losing X against two guards projects to G of both. Full witness gives some G of each family for every a.

Define H_k(S) meaning every selected w in family k has a good point in S. Empty/singleton H is false (both families nonempty and every point has a covering row). For all subsets of size≥2, impose H⇒each selected row hits S; monotonicity implications are safe. For every selected row w require H_other((A minus w) intersect Good_k(w)), from existence of a safe losing start against every opposite guard. For every projected Y(x,r) and selected w containing x, require H_other((r minus w) intersect Good_k(w)), from ordinary transfer with freely moving opposite guard. Use subset clauses: for each T⊆S, require H_other(T) OR some a∈S minus T with G_k(w,a). These are equivalent to required hitting predicate under exact interpretation; for graph-to-CNF necessity choose all H exact. G gates and Q gates can be assigned their actual slot-relaxation values, which contain every true projection.

## 2. New rotated two-guard condition

Let actual B robber b, A cop x, C cop c witness a losing state. For any actual C vertex v whose row contains x, send A cop to v. C cop c can move to *each* of at least two distinct B neighbors w_i (cross-degree≥2). Each aligned rotation forces a losing A response a_i in row(b) with G_B(row(w_i),a_i) and G_C(row(v),a_i). In particular at least two B slots hit S=(row(b) minus row(v)) intersect Good_C(row(v)). This does not require distinct target points: both slots may hit the same point. Define R^2_B(S) as existence of two distinct slots hitting S. Its exact factorization is OR over one- or two-point subsets {a,b} of S of R^2_B({a,b}); select the witnessing point of each slot. Apply the same subset clauses to R^2 as to H; the monotone hitting predicate lemma proves equivalence. Symmetric for C robber. This is a genuine strengthening of the A46 one-target model; rotated response is no longer discarded. It is still a relaxation since no consistency across the unknown B-C incidence relation is imposed.

The CNF implementation uses exact AND/OR reifications and exact two-slot predicate via prefix disjunction (at least two true distinct indices); empty disjunction false, empty conjunction true. The sequential cardinality constraint is one-way threshold implication: true input forces prefix threshold one, true old threshold propagates, true input plus previous j-threshold forces new j+1 threshold, or forbids that combination at j=cap. Induction gives every actual count≥j forces its threshold; setting all thresholds to exact counts extends a valid assignment. Lex gates record equality of earlier differing coordinates. These arguments justify every imposed clause under the graph-derived assignment. Lean formalizes ordinary_two, rotation_one, rotated_two_guards, slots_two, two_point_factor, subset_factor, rotated_factor in CoreCapacity101.lean. The remaining graph-to-core and gate semantics are analytic.

## 3. Full three-matrix alternative

full_factor101.py uses actual vertices and all three undirected cross-incidence matrices. L(a,b,r) is any nonempty aligned losing invariant (cops in distinct cores, robber in vacant one, safe, every aligned pair has some robber, each vertex has a witness). All actual vertices are retained. For old robber r in i and new vacant j, h the third clique, compute

    R(r,x,y) = exists z in j: E(r,z) and L(x,y,z), x in i, y in h.
    T(r,x) = forall y in h: R(r,x,y).
    K(r,a,x) = forall y in h: E(a,y) implies R(r,x,y), a in j.

For old cops a∈j,b∈h, require L(a,b,r)∧E(a,x)⇒T(r,x) (ordinary) and L(a,b,r)∧E(b,x)⇒K(r,a,x) (rotated). This is an exact factoring of all aligned transfers changing vacancy. No additional closure conditions needed for unchanged vacancy because robber may move within its clique to any losing start for the new pair. Safety already excludes x=r. Add necessary projected response and two-residual cuts proved above, cross-incomparability, degree/codegree, and the fixed minimum row/witness. Symmetry: lex minimize AB matrix under permutations preserving r0 and x0; then sort C by its full vector into A,B. All imposed lex comparisons are among allowed swaps. A SAT model gives an aligned invariant, not automatically a full two-cop losing graph (nonaligned placements/moves are not checked). UNSAT does exclude all stabilized cores of specified size and degree.

## 4. Reproduction and status at checkpoint

Unpack tar archive into a working directory. With Lean 4.36.0-rc2 (including CaDiCaL):

    lean --error=hasSorry CoreCapacity101.lean
    python3 control_capacity101.py
    python3 full_factor101.py 13 13 13 4 control39.cnf --no-sym --control
    cadical control39.cnf

Control first independently checks the literal safe-aligned-state invariant of the known cyclic39 graph with directed differences {0,1,4,6}, then pins its actual mask/projection assignment; CaDiCaL SAT exit10, 60669 variables 716149 clauses. Full model pins the same graph and its safe states, SAT exit10, 450502 variables 2301144 clauses. The new constraints are therefore not falsely excluding the known construction. Positive control is not a proof of necessity; see arguments above.

For each remaining (d,u,v) in {2,3,4} × {(9,10),(10,9)}:

    python3 mask_capacity101.py 9 d u v out.cnf
    cadical --lrat --no-binary out.cnf out.lrat

or

    python3 full_factor101.py 9 u v d out.cnf
    cadical --lrat --no-binary out.cnf out.lrat

Replace d,u,v with integers. If exit20, independently check the complete LRAT with A38's StreamLRAT38.lean. Do not count incomplete runs. At this checkpoint d4a/d4b/d3a/d2a are running locally; none yet certified, d3b/d2b pending. The previous A46 six high-degree cases remain unchanged. Exact order28 remains open. Any subsequent certified results should be added separately with proof receipts. No original-count change.
