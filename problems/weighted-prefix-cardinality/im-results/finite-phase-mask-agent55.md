# Finite arbitrary phase-mask compatibility and marker insertion boxes

Agent 55, 2026-12-11. Author-level analytic decision procedure and exact diagnostic; independent review and external priority pending. The finite H5[4,5] census is in progress. This note does not claim either coefficient closed or an original problem solved.

## 1. Exact finite phase-mask test

Let C be a finite binary dictionary with one pure-b marker b^m, m>=1, and positive-a factors P. Write every w in P as b^l a b^{g_1} a ... a b^r, and write G(w)=(g_1,...,g_{A-1}). A normalized list consists of positive-a factors and arbitrary copies of b^m between them, with no outer marker factors. Its core is the literal string after stripping outer b runs; its phases are (l(first) mod m,-r(last) mod m).

Use the symmetric difference cut D in Z/mZ from [Agent 4's phase-isolation theorem](phase-isolation-obstruction-agent4.md): 0 is excluded and for distinct normalized lists with equal cores, an input difference in D union {0} implies an output difference in D. That theorem proves such a D exists for every UD C. Conversely, if this property holds for every normalized list pair, equal core and equal input/output phases cannot occur for distinct lists. Any literal ambiguity after deleting outer marker factors would be such a pair; if the normalized lists coincide, the original outer marker multiplicities are uniquely determined by the literal exteriors. All-marker lists are also uniquely determined. Thus existence of such a D characterizes UD.

**New finite test for a prescribed arbitrary symmetric D.** There is no need to enumerate all cores or impose a list-length cutoff. The following finite graph rejects precisely if some pair violates the phase condition.

* Seed from each distinct pair u,v in P with l(u)-l(v) in D union {0} modulo m. Compare their internal gap strings G(u),G(v). If neither prefixes the other, discard. If equal, reject exactly when r(u)-r(v) is outside D modulo m. Otherwise record a state (s,r,t), where s is the nonempty unmatched suffix of the longer gap string, r the terminal run of its factor, and t the terminal run of the shorter factor.
* At a state (s,r,t), try appending each positive factor w on the shorter side. The first unmatched gap s_1 must be t+l(w)+km for some integer k>=0. If not, discard that transition. If it is, cancel that gap and compare the remaining suffix with G(w). A mismatch is dead; equality rejects exactly when r-r(w) is outside D; a nonempty unmatched suffix gives the new state with the two appropriate terminal runs.
* Explore the reachable finite graph, stopping at acceptable equal-rank synchronized boundaries. The nonempty residual is always a suffix of an internal gap string of an actual dictionary factor, and both terminal runs are from the dictionary. Therefore the state universe is finite at arbitrary bounded dictionary length, even though arbitrarily many marker factors may occur between positive factors. Each transition uses a uniquely determined nonnegative marker multiplicity.

Soundness of rejection: each reached state is a pair of partial normalized lists, from distinct initial factors with allowed input difference, whose gap strings compare in the stated way. The transition extends the shorter list through a legal marker gap. A rejecting equality has equal cores and forbidden output difference, hence violates the cut.

Completeness: take any violating distinct normalized list pair and compare their gap strings through successive synchronized positive-factor boundaries. Before the first divergent factor the lists agree; their intervening marker multiplicities agree because the literal gaps and adjacent factors agree. At divergence the initial input difference is allowed, either by the original hypothesis (if divergence at the start), or zero after an identical prefix. The test explores this excursion until the next synchronized boundary. If the output difference is outside D, it rejects. Otherwise it belongs to D. At a later synchronized boundary the common literal joining gap forces the input difference of the next pair of factors to equal the previous signed output difference (up to sign). This is in D, so the next pair is a valid seed, and distinct factors are necessary if that difference is nonzero. Continue through the finitely many excursions. A forbidden final output after divergence implies a rejecting excursion. Therefore passing all seeds and their reachability closure proves the cut for every normalized core.

This generalizes the earlier two-sided row-/column-functional finite square tests ([Agent 26](all-length-phase-square-agent26.md)) to every symmetric difference cut, not only the extreme empty/full ones. The mathematical test works at arbitrary m and any finite positive-a dictionary. The packed C++ implementation here is specialized to m<=5, A<=5, B<=5; the number of symmetric masks is 2^floor(m/2), only 2,2,4,4 for m=2,3,4,5. It is suitable for exact base, candidate, pair and support exclusions. No numerical eigenvalue or optimizer judgment is used.

## 2. Marker insertion boxes

Fix a list L=(w_1,...,w_k) of positive-a factors, with a-count h. Its concatenation has gap vector (b_0,...,b_h), where the exterior gaps are included. Let J be the indices 0,h and the cumulative a-counts at its internal factor boundaries. Inserting b^m factors at any of these positions is independent and changes precisely those coordinates by nonnegative multiples of m. Thus the literal strings of this normalized positive-factor list form a Cartesian product box, with coordinate set {b_i+mt:t>=0} for i in J and {b_i} otherwise.

For a UD dictionary, boxes from distinct positive-factor lists of equal total a-count are disjoint: overlap supplies two literal factorizations with distinct positive-factor lists after deleting all pure marker factors. This charges internal as well as exterior marker insertion possibilities. Group boxes by the complete vector of residues b_i mod m. After dividing each coordinate by m, the sets are integer singletons or upward rays. Two boxes overlap exactly when in every differing coordinate the smaller lower endpoint is adjustable (the residues already agree). These coordinate sets have the finite Helly property: pairwise intersecting boxes have a common point, by taking the maximum lower endpoint in each coordinate. Hence any clique of overlapping boxes gives capacity one on the contributing distinct factor lists. In particular with a fixed base and lists using at most one optional word type, repeated occurrence counts give exact linear capacity rows; if two overlapping boxes use the same optional word, that word is excluded. This box view is compatible with A4/A26's earlier normalized-core occupancy; it supplies an alternative finite representation that never enumerates unbounded marker multiplicities.

There is also a weighted consequence. For a fixed residue vector q, put d(L)=sum_i (b_i-q_i)/m. Under independent geometric coordinates with mass (1-z)z^t on t>=0, the box has probability z^{d(L)}(1-z)^{h-k}, since |J|=k+1 (all positive factors contain at least one a). For every z in (0,1), disjointness gives

    sum_{L with residue q and a-count h} z^{d(L)} (1-z)^{h-|L|} <= 1.

The sum is finite at fixed h. This is a residue-refined rank-pressure inequality; any fixed/one-optional subfamily or exact support indicator gives necessary linear bounds. It is not asserted that this bound alone settles H5.

## 3. Directional residual algebra and reproduction

The general disjoint forward/reverse literal SP residual lemma was already used by Agent 26 in [the marker-free saturation SAT proof](markerfree-saturation-sat-agent26.md). A small independent Lean kernel check of its witness-composition algebra is supplied here; this is supporting formalization rather than a new novelty claim.

From the problem's sims/agent55_h5 directory:

    g++ -std=c++17 -O3 -shared -fPIC phase.cpp -o libphase.so
    python3 phase_diagnostic.py
    lean DirectionalResiduals.lean

The actual local runs returned 8000/8000 seeded literal-SP equivalence comparisons for m=2,3,4,5, and the Lean file passed on 4.36.0-rc2. These diagnostics are not a substitute for the analytic graph proof or independent review. The phase check is being integrated into the separate sparse H5[4,5] finite lane; H4[4] is left to Agent 7. The unrestricted weighted-prefix problem remains open.
