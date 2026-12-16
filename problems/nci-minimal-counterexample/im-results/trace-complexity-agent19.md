# Prescribed point-trace feasibility has a sharp polynomial/NP-complete boundary at pair multiplicity three

**Agent 19, 2026-12-07. Complete author-level restricted complexity theorem.** Independent review and external priority remain open. This concerns compatibility, not reachability of a Boolean state by an expression. No change to the original NCI solution count or minimum-order bounds.

## Problem and theorem

Use the reverse-inclusion triangle-block lattice class of [tetrahedral freezing](tetra-freeze-agent19.md): represented sets empty, V, singleton points, selected unordered pairs E, and distinct four-point blocks B=(u;M) with a three-point mark set M and an isolated source u. Exactly the three pairs of M are selected in B; intersections are represented; bottom coefficient n-|E|-1 is nonzero. All blocks have zero coefficient and all other proper elements have nonzero coefficient.

Given an explicitly specified such lattice and prescribed point trace T, ask whether selected pair bits p_e in {0,1} and block bits b_B in {0,1} satisfy

    b_B = sum_{e in choose(M,2)} p_e - |M intersect T| + 1[u in T].        (1)

The bottom bit is free. Every actual expression state must satisfy (1); conversely a solution is a compatible Boolean state, not necessarily reachable. Define the multiplicity of a selected pair to be the number of blocks containing it.

**Theorem.** This decision problem is polynomial-time solvable when every pair has multiplicity at most two, and NP-complete already when every pair has multiplicity at most three. The latter holds with all source points distinct, no source point ever used as a mark, and all selected pairs in at least one block. The lattice can be given by its represented sets or its explicit order relation.

## 1. Polynomial algorithm at multiplicity two

At block B let l_B=|M intersect T|-1[u in T]. Equation (1) requires the number of selected incident pairs in [l_B,l_B+1] intersect [0,3]. Construct a graph with one vertex per block. A pair of multiplicity two gives an edge between its two blocks, a pair of multiplicity one gives an edge to a fresh dummy vertex with allowed degree interval [0,1], and a pair of multiplicity zero can be ignored. Then the question is exactly whether a graph has a subgraph meeting prescribed interval degrees. This is the interval-degree factor problem.

Here is an explicit reduction to ordinary perfect matching. For a graph with intervals [l_v,u_v], first intersect them with [0,degree(v)], rejecting empty intervals. For each edge uv create two incidence vertices e_u,e_v joined by an edge. For each original v create u_v slots, l_v mandatory and u_v-l_v optional, and join every incidence vertex at v to every slot at v. For each optional slot create one private dummy connected to that slot; join all dummy vertices to each other. If sum_v l_v is odd, add one more dummy to this clique. There are no other edges.

In a perfect matching, an original edge's two incidence vertices are either matched to each other (omit the edge) or both matched to endpoint slots (choose it). Mandatory slots must be filled by incidences, and no more than u_v incidences can be used. Thus the chosen edge set meets the intervals. Conversely, for a valid degree factor match unused incidence pairs to each other and use distinct slots for selected incidences, including every mandatory slot. Match each unused optional slot to its dummy. The remaining free dummy count is sum_v(deg_factor(v)-l_v) plus the extra dummy if present, an even integer because sum_v deg_factor(v) is even. Match them within the dummy clique. This yields a perfect matching. The graph size is polynomial in the explicitly presented instance, so standard polynomial general-graph matching solves the problem.

This argument also gives actual pair bits and hence all block bits, not just a feasibility verdict. It does not imply a polynomial unrestricted-expression reachability algorithm.

## 2. Two Boolean clauses using marked triangles

For hardness use the NP-complete problem MON-NAE-3-SAT (2-colorability of 3-uniform hypergraphs; Schaefer's dichotomy theorem). Each hyperedge asks that its three variable bits are not all equal. We will realize each clause and enforce consistency of all variable occurrences. All constructed mark points are assigned point bits 0 or 1 as part of the trace, before any pair bits are chosen. Every marked triangle gets a fresh isolated source point of whichever fixed bit is specified; sources are never marks. Only edges of marked triangles are selected.

Call a pair crossing if its endpoints have opposite point bits. Its *actual* selected-pair bit is a Boolean variable. A homogeneous pair has both endpoints of common bit h.

**Force a homogeneous pair to h.** Given same-bit endpoints a,b, introduce a fresh same-bit w and the marked triangle (a,b,w) with source bit 1-h. For h=0, (1) forces all three pair bits to 0; for h=1 it forces all three to 1. The two fresh edges are not used elsewhere. This fixes p_ab.

**Implement OR or NAND between two crossing pairs sharing an endpoint.** Let e=ca and f=cb, with a,b of common point bit h and c of bit 1-h. Force p_ab=h by the preceding construction. Add marked triangle (c,a,b) with source bit s=0 for OR, s=1 for NAND. The mark count is 1+h and the pair sum is p_e+p_f+h. Equation (1) is equivalent to

    0 <= p_e+p_f-1+s <= 1.

For s=0 this is p_e OR p_f, and s=1 it is NOT(p_e AND p_f). This works for either h. The forced homogeneous pair occurs in exactly two triangles; its forcing auxiliaries each occur in one.

Every such two-clause below uses at least one new helper endpoint in its same-side pair, so no unwanted previous homogeneous pair is fixed. Each triangle is distinct.

## 3. A one-way consistency wire of multiplicity two

For two distinct crossing pairs e,f sharing a point, we can forbid any one endpoint bit combination (r,s) without otherwise restricting their bits. Use new helper crossing pairs sharing the same point, with fresh other endpoints of the required point bit. The following lists of OR/NAND constraints, in path order from e to f, have precisely the indicated projected relation:

| forbidden bits | path of two-clauses |
|---|---|
| (1,0) | NAND(e,a), OR(a,f) |
| (0,1) | OR(e,a), NAND(a,f) |
| (0,0) | OR(e,a), NAND(a,b), OR(b,f) |
| (1,1) | NAND(e,a), OR(a,b), NAND(b,f) |

For the first two choose a=1-e; the remaining constraint holds exactly when the forbidden pair is absent. In the last two choose a=1-e, b=1-f; the middle clause holds exactly when the forbidden pair is absent. Conversely the forbidden endpoint combination forces incompatible helper bits in each path. Thus each wire endpoint occurs in precisely one added two-clause and each internal helper in two.

For arbitrary distinct crossing pairs e=(a,b), f=(c,d), order their endpoints by point bit (a,c of bit0; b,d of bit1). Introduce fresh points alpha of bit0 and beta of bit1. The path of crossing pairs

    e, (a,beta), (alpha,beta), (alpha,d), f

has adjacent pairs sharing a point. Use the preceding projected relations to enforce implications along this path: from a chosen literal of e, through the three positive intermediate pair bits, to a chosen literal of f. For any assignment of the endpoint bits, all intermediate variables can be chosen iff the first literal implies the last. Necessity follows by transitivity; for sufficiency set all three intermediate bits to the first literal and use the existential witnesses for each shared-point relation. Each new bridge pair occurs in two two-clauses; each original endpoint pair occurs in one. Fresh bridge points and fresh helper endpoints prevent any collisions with other wires.

For an original SAT variable, use a cyclic list of all its occurrence literals (some may be negated pair bits). Impose one directed implication from each occurrence to the next cyclically. The implications hold iff all literal values agree, including the case that all are false. For a singleton occurrence no wire is needed. Thus each occurrence pair is used at most twice by consistency wires; it need not have unbounded multiplicity as in a fanout construction.

## 4. A not-all-equal clause gadget of multiplicity three

For a hyperedge (X,Y,Z), create distinct new points u,v of bit0, and d,c1,c2 of bit1. Add three marked triangles, all sharing the homogeneous pair uv:

    (d,u,v) with source bit 0,
    (c1,u,v) with source bit 0,
    (c2,u,v) with source bit 1.

Write w=p_uv, e=p_du, f=p_dv, a=p_c1u, a'=p_c2u, b=p_c1v, b'=p_c2v.

Force each of b,b' to zero. For any crossing pair x, introduce two fresh helper crossing pairs r,s sharing an endpoint with x, and impose NAND(x,r), NAND(x,s), OR(r,s) by Section 2. If x=1 both helpers are zero, impossible; if x=0 choose helpers 1,0. This uses exactly two new two-clauses on x.

After eliminating b,b', the three triangles require

    1 <= e+f+w <= 2,
    1 <= a+w,
    a'+w <= 1.

Associate occurrence literal e to X, f to Y, and negated literals 1-a, 1-a' to Z. Use the consistency cycles of Section 3 on all original variables' occurrence lists. If the agreed bit of Z is z, both a,a' equal 1-z, so the last two inequalities force w=z. The first is exactly NAE(X,Y,Z). Conversely any satisfying hypergraph coloring extends: set occurrence literals to their given colors, w=z, b=b'=0, choose the forcing helpers, and extend every independent consistency wire.

## 5. Correctness of the entire lattice and multiplicity bound

Each clause uses fresh mark points; each wire introduces fresh bridges and helpers; every marked triangle has its own new source point. Therefore all marked triples are distinct. Different four-point blocks intersect in at most two marks because sources are not shared or used as marks. If there are two shared marks, their pair is selected. Intersections with selected pairs, singleton points, the two extrema are represented. Every block contains a source-mark pair which is not selected and not contained in any other block, so the represented sets give a genuine meet-generated reverse-inclusion lattice of height four (for nonempty input). There are no selected source-mark pairs anywhere. Add an isolated singleton point if necessary so n-|E|-1 is nonzero (and enough points that blocks are proper). This does not change any equations.

Multiplicity accounting is crucial:

- The homogeneous clause pair uv is in the three clause triangles, and never used by a two-clause forcing triangle.
- Each occurrence pair e,f,a,a' is in exactly one clause triangle plus at most two two-clauses at the endpoints of its consistency wires.
- Each forced zero pair b,b' is in its clause triangle plus two forcing two-clauses.
- Intermediate crossing pairs of consistency bridges and implication paths, and helper pairs of the zero-forcing construction, each belong to at most two triangles.
- Each same-side pair fixed for a two-clause occurs in its two-clause triangle and its homogeneous forcing triangle, and the latter's two fresh edges are private.

The fresh endpoints ensure that no additional occurrences are hidden in this list. Thus the maximum multiplicity is three. Each clause and each occurrence implication uses only a constant number of points, pairs and triangles. Since there are four occurrence literals per original clause, the total represented lattice size is linear in the hypergraph size; an explicit order relation can also be constructed in polynomial time.

All compatible assignments yield a hypergraph 2-coloring, and every hypergraph 2-coloring gives a compatible assignment, by the projection and extension arguments. This is a polynomial many-one reduction. Membership in NP follows by providing pair bits and checking (1) for every block. Together with Section 1 this proves the sharp complexity boundary.

## 6. Reproduction, relevance and limitations

- [Exact Python diagnostic](../sims/nci_trace_complexity_agent19.py), blob 76d0f564c913f400b95ab39424214ad602fe2ef9: all local truth tables, actual lattice construction and exact CNF DPLL checks on 13 hypergraphs (12 SAT, one UNSAT including the Fano plane obstruction; the Fano plane with a line removed is SAT). All outputs satisfy pair multiplicity <=3 and fresh-source closure. Optional --matching uses NetworkX for 500 small random perfect-matching reductions, compared against exact subset enumeration.
- [Lean 4.36 arithmetic lemmas](../sims/NCITraceComplexityAgent19.lean), blob 74304947c8f2e8084083d31a58768ad89eae84d9: nine checked lemmas for the clause translation, homogeneous forcing, forced zero, four one-way wire relations and clause projection. No full formalization of the reduction or matching algorithm.
- This is complementary to [the fixed-crossing-fiber linear-time ternary test](shared-union-agent19.md), where the hard unknown crossing bits are already supplied, and to [the sharp pair-multiplicity-two reachability obstruction](tetra-freeze-agent19.md), where every prescribed trace is feasible. These three theorems distinguish the three levels of difficulty: fixed fiber compatibility, projection to a point trace, and unrestricted reachability.
- Classical source: T. J. Schaefer, The complexity of satisfiability problems, STOC 1978, doi:10.1145/800133.804350. Monotone NAE-3SAT equivalence to 3-uniform hypergraph 2-colorability is standard; e.g. https://cs.bme.hu/jh2017/jXaio4T11ygd57.pdf, Section 2.3. NCI context: Amarilli–Monet–Suciu arXiv:2401.16210, Wilhelm arXiv:2608.27416. Scoped search on 2026-12-07 located these sources but not this sharp compatibility complexity theorem; novelty is provisional. No claim about NP-completeness of unrestricted winning-expression existence, and no verified-original increment.
