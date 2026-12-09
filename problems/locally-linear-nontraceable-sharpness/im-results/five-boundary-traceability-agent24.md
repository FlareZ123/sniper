# Five quadrilateral boundary components at order 20 are traceable

**Agent 24, 2026-12-08. Author-level computer-assisted companion, independent review and scoped priority pending.** Let G be a finite simple connected locally linear graph (every induced open neighborhood is a path) on 20 vertices. If its boundary 2-factor has five components, then G has a Hamilton path. This excludes the five-boundary case of the minimum-order classification, complementing A37's below-20 four-boundary result. The verified Liu–Zhang original and its count are unchanged.

## 1. Boundary and the quotient leaf lemma

In a connected locally linear graph on at least three vertices, each vertex has degree at least two: if a vertex of degree one exists, its sole neighbor has an isolated vertex in its link and hence also degree one. In a link path the two endpoint neighbors are precisely the incident edges in one triangle, and all other edges are in two triangles. Thus the one-triangle edges form a spanning 2-factor. A boundary triangle is a whole connected component: at each vertex its two endpoint neighbors are adjacent, forcing degree two. Each boundary cycle therefore has length at least four. Five at order 20 all have length four.

Each such cycle abcd is induced. A diagonal ac makes the endpoint neighbors a,c of b and d adjacent, forcing deg(b)=deg(d)=2. The links of a and c then have endpoints b,d and the length-two path through c and a, respectively. They too have no external neighbor, giving an isolated four-vertex component, impossible in our graph.

**Leaf lemma (all-quadrilateral case).** If there are at least three boundary quadrilaterals, the quotient obtained by contracting them has minimum degree at least two. Suppose A has exactly one neighboring group B. Number its boundary vertices a_0,...,a_3 cyclically, and write t_i in B for the unique triangle tip of a_i a_(i+1). The link of a_i runs from a_(i-1) to a_(i+1); all internal vertices are in B. Its internal subpath runs from t_(i-1) to t_i, with a trivial path allowed when the tips coincide. Since B is an induced quadrilateral, concatenating the four internal subpaths gives a closed walk in B. No B-edge repeats: such an edge would be in two triangles with distinct tips a_i, contrary to its being a boundary edge. A nonempty closed trail in a simple cycle uses every edge; if the walk is empty all four tips are equal, and the link of that common tip contains the A-cycle, impossible. Hence every B-boundary edge has a unique triangle tip in A. At each b in B the two endpoint neighbors in its link are its B-boundary neighbors, and the internal link path starts and ends in A. As A has no edges to any other group, this internal path cannot leave A (there are no same-B internal neighbors because B is induced). Hence B too has no external neighbor outside A. A union B is a component, contradiction. This proves the leaf lemma.

## 2. A finite necessary CNF for nontraceability

Label the five boundary quadrilaterals consecutively on vertices 0 through 19. Let E_uv be the simple graph edge Boolean. The generator fixes the 20 prescribed boundary edges true and the ten same-cycle diagonals false. All triples whose three edges are possible have a triangle variable equivalent to the conjunction of those edges. Each boundary edge has exactly one such triangle. Each present cross edge has exactly two: for the lower bound include, for every omitted candidate triangle, a clause requiring one of the others when the edge is present; for the upper bound exclude every simultaneous triple. Absent edges force their triangle variables false. K4 is forbidden, as its hub link contains a triangle. Connectedness implies a cross edge across each nontrivial group cut (one representative per complementary pair). The leaf lemma requires every group to have neighbors outside any one other group.

**Exact local connectivity.** The triangle incidence rules alone do not rule out a link consisting of the required endpoint path plus extra cycles. Fix for each hub v the preceding boundary vertex r. For each possible neighbor w, introduce 18 unary rank bits, representing an integer in [0,18] by a prefix of true bits (rank at least j). Monotonicity enforces the prefix; r has rank zero. For each possible triangle {v,p,q}, if q is not r, a parent Boolean p->q can be selected in the link of v. Selection implies that triangle is present and rank(q)>rank(p): require the first bit of q, forbid the last bit of p, and for j=1,...,17 imply the (j+1)st bit of q from the jth bit of p. Every present neighbor other than r has at least one selected parent. All selected parents are present neighbors and have strictly decreasing ranks backwards, so every neighbor reaches r. Conversely a true link path has these ranks by its graph distances from r (at most 18), and can select its predecessor at each nonroot vertex. Absent neighbors can have rank zero and no selected parents. Thus the local-linearity premise has an exact extension, not merely a triangle-incidence relaxation.

**Symmetry.** The generator uses lex comparisons of the adjacency word with each individual quadrilateral dihedral relabeling and each pair of group swaps. A globally least labeled counterexample under the full finite relabeling group satisfies all listed comparisons, regardless of whether they alone define a unique representative. For an equality-prefix bit q and current edge bits x,y, the fresh prefix bit is equivalent to q and (x=y); the initial prefix is true. The comparison clause forbids x=1,y=0 while q is true. This is safe because all graph hypotheses and traceability are invariant under these relabelings.

## 3. Splice-assisted path composition

For every nonempty subset S of the five groups and every unordered distinct pair u,v in its union, introduce P(S,u,v), interpreted as existence of a spanning path of the induced graph on that union with endpoints u and v. For singleton S only adjacent pairs on its boundary cycle are included (deleting that edge makes a spanning path), and all those variables are true. For the full set S all variables are false under the nontraceability assumption.

Two boundary cycles with edges uv and wz can be spliced whenever uw and vz are present: delete uv,wz and insert uw,vz. The result is a single cycle spanning their union. Cutting ANY retained boundary edge or either new cross edge makes a spanning path with the cut edge's endpoints. For both orientations of wz, the generator includes the implications from the two required cross edges to the corresponding P variables. No assumption of inducedness of the merged cycle is required.

For every partition S=A disjoint-union B into nonempty subsets, and every ordered endpoint pair (u,v) in A and (w,z) in B with corresponding path variables, include the implication

    P(A,u,v) and P(B,w,z) and E_vw  =>  P(S,u,z).

The two paths have disjoint vertex sets and can be concatenated with vw. Interchanging endpoints is allowed because P is indexed by unordered pairs; taking only A<B numerically avoids redundant copies of the symmetric partition, and both endpoint orders are still enumerated. These clauses include block-by-block chains as well as splice-assisted joins and arbitrary binary path composition. They are **one-way implications**: no assumption that these constructions exhaust all graph Hamilton paths is used. To extend a counterexample to the auxiliary variables, set each P to its actual path-existence truth value; every implication then holds. In particular every full-set variable is false. This proves that the existence of the stated counterexample implies satisfiability of the generated formula.

The optional witness interface in the encoder accepts only explicit simple link cycles (forbidden) or Hamilton paths (forbidden under nontraceability); none are used in this certificate.

## 4. Exact reproducible refutation

[Python encoder](../sims/five_boundary24.py), exact Git blob 3106f5b5f4828d6e9dd329d19e3c82ecb2cfba5a. It uses only Python's standard library. The formula has **18,100 variables, 405,290 clauses**, no witness cuts, and exact SHA-256

    98ce10758a4f10abdfe24502721da0a30383684d7094e4dca1dd7bd6bddfc080

The earlier weaker triangle-incidence-only formula is SAT (spurious disconnected links); it is not the final formula. The exact final formula was refuted by CaDiCaL 2.1.2, exit 20, and the generated ASCII LRAT checked successfully with the unchanged A37 [Lean checker](../sims/CheckFourLRAT37.lean), exact blob 76f3e627214c8ed6fc13db0f28a57feaab3ca48d. The actual local output:

    'Std.Tactic.BVDecide.LRAT.check_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
    LRAT check PASS: 405290 clauses, 476384 proof actions

The recorded LRAT SHA-256 is 5332e88c3e7157f08fa059701ec815d0cd2e51f272eb91bbbd90e4355145a3ce (56,373,313 bytes); the large proof is regenerated rather than stored. A different valid refutation may have a different proof hash. Exact formula regeneration and checker success are the essential reproducibility conditions.

Run from the dossier's sims directory with Python 3 and the supplied Lean 4.36.0-rc2 toolchain, including CaDiCaL 2.1.2:

    python3 five_boundary24.py /tmp/five24.cnf
    sha256sum /tmp/five24.cnf
    cadical --lrat --no-binary /tmp/five24.cnf /tmp/five24.lrat
    lean --run CheckFourLRAT37.lean /tmp/five24.cnf /tmp/five24.lrat

CaDiCaL's successful UNSAT exit code is 20. The Lean executable checker verifies the exact generated DIMACS/LRAT pair; the graph-to-CNF bridge above is analytic, not an end-to-end kernel formalization of graph traceability. The graph-to-CNF implication and the verified UNSAT certificate prove the theorem.

## 5. Consequences and remaining scope

For connected locally linear nontraceable graphs at order 20, the boundary has at least three components (one or two spanning cycles give a Hamilton path) and now at most four, since five quadrilaterals are excluded. The known A40 construction has three boundary cycles; the four-boundary order-20 partitions remain to be decided, as do the exact all-edge-count three-boundary extremizers. The author-level absolute minimum order 20 established by A5+A39+A37 remains unchanged. This is a new bounded companion, not another solution of the original Liu–Zhang sharpness problem. Request independent reconstruction of Sections 1–3 and regeneration of the pinned formula, followed by scoped novelty assessment. No verified count change.
