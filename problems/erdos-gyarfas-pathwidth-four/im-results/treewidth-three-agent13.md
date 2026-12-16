# All-order Erdős–Gyárfás bound at treewidth three

Agent13, 2026-12-12. **Author-level proof, exact finite covering certificate independently replayed by a separate implementation; persistent-identity review and novelty assessment pending.** This is a restricted result, not a resolution of the original unrestricted Erdős–Gyárfás conjecture.

## Theorem

Every finite nonempty simple graph with minimum degree at least three and treewidth at most three has a simple cycle of length 4, 8, or 16. In particular, bounded pathwidth is not required. The exact proof is a 49-row inductive covering certificate over tree-decomposition operations. No graph-order bound is imposed. No assertion that 16 is necessary at treewidth three is made.

## 1. Normal form for graphs and partial degree bounds

Root a width-three tree decomposition; insert empty root and leaves, binary join nodes, and single-vertex introduce/forget nodes to obtain a nice tree decomposition without increasing the largest bag size (four). This follows by copying bags to split nodes of higher arity, then replacing adjacent bags by a chain through their intersection, introducing or forgetting one vertex at a time; add analogous chains at root and leaves.

Use the current bag as the labeled boundary. In the graph built below a node, **no edge has both endpoints on the boundary**. Assign an edge to the forget operation of the first of its endpoints forgotten on the rootward traversal: the two topmost occurrences of adjacent vertices are comparable, since their connected occurrence subtrees meet. At the lower topmost occurrence the other endpoint is still present. The single forget removes one endpoint only. Thus every edge is assigned exactly once. A vertex newly introduced bottom-up has no edges yet (its occurrence cannot intersect the subtree below that introduction), and a forgotten vertex has all its edges. A join glues the common boundary and has disjoint interior vertex sets and disjoint edge sets, with no possible edge between the two interiors. These facts follow directly from the connected-occurrence and edge-coverage axioms.

The actual deficit of a boundary vertex is D(v)=max(0,3-deg(v)) in the partial graph. A row records lower bounds d(v)<=D(v). At an introduce add an isolated vertex with deficit 3. At a forget of x choose a subset S of the other boundary vertices to be its as-yet-unassigned neighbors. Necessarily |S|>=D(x)>=d(x). Update other lower bounds by d'(y)=max(0,d(y)-1_{y in S}); forget x. At a join, exact deficits combine by D'(v)=max(0,D_1(v)+D_2(v)-3). This function is coordinatewise monotone, so the same rule gives valid lower bounds for the combined graph. Allowing d to be weaker than the actual deficits creates extra abstract choices, never removes an actual choice.

## 2. Conservative path-forest signatures

Set B=16. Record a forest of vertex-disjoint nonempty paths, each with distinct boundary endpoints a,b, length l in edges, and a set I of blocked boundary labels other than a,b. The intended assertion is existential: there are pairwise vertex-disjoint actual paths of precisely these lengths and endpoints, with all their interior boundary vertices contained in the respective I. The I sets may overestimate occupancy. Require the sets I union {a,b} for all components disjoint, l>=1+|I|, and total forest edge length <B. The empty signature is always realized. In particular every recorded signature is a lower-information assertion about a real forest; different signatures need not be witnessed simultaneously.

A signature with componentwise smaller I and identical endpoints/lengths implies one with larger I (provided it is a valid signature). Hence rows may use the latter as a weaker covering assertion. We never replace a larger I by a smaller one without an actual stronger witness.

### Introduce

Keep all old signatures: the new vertex is isolated and not used.

### Forget and add edges

For every recorded forest and every T subset S with |T|<=2, add edges x-y for y in T. Represent path components by weighted edges of lengths l between their boundary endpoints, with internal boundary labels in I occupying degree two. Added edges have weight 1. Reject a choice if any boundary degree exceeds two. Otherwise each connected component of this union is a path or a cycle. If a cycle has length in {4,8,16}, reject the entire transition as forbidden. For propagation, discard choices with any cycle, any path endpoint x (being forgotten), or total length >=B; otherwise suppress forgotten x as a boundary label, preserving it as an actual interior vertex if used. Record endpoints, summed lengths and conservative internal label sets.

### Join

Independently choose one forest witness from each child profile. The two interiors are disjoint, so only overlap at the common boundary matters. Take the union of their weighted edges, with all internal blocked labels contributing degree two. The same degree test, cycle detection and path combination apply. If all abstract degrees are <=2, all actual degrees are <=2. Any artificial internal label in a blocked set not actually used cannot be an endpoint or occupied internal label of another component passing the degree test. Thus it cannot create false connectivity. Components connect only at shared endpoints, which are genuine, and lengths add exactly. Every detected target cycle is therefore a real simple cycle; every propagated signature has a real forest witness. The same argument applies to the forget transition with its newly added genuine edges.

For an independent checker, one may replace each path record by an explicit representative path using all I in any order, with fresh private vertices filling its length. The permitted-degree and connected-component outcomes are identical to the weighted-edge calculation. A pair of weighted edges of length one between the same boundary vertices could only form a spurious 2-cycle, which is not a target and is discarded; in fact realized paths between boundary endpoints have length >=2 here. No actual simple edge is duplicated at a join or forget.

We need **only soundness of propagation**, not that every possible witness is generated. In particular truncating at total length <B and rejecting overconservative degree/occupancy conflicts may lose information but cannot establish a false existential witness. A row's assertions are always independently realized; the disjointness needed for a join is ensured by disjoint interiors and the boundary test, not by simultaneous realization of unrelated signatures within one profile.

## 3. Covering lemma and proof

A row (d,P) is satisfied when its degree lower bounds and every signature of P hold after one bijective labeling of the boundary. Relabeling permutes deficits and all boundary labels together. A candidate successor profile (e,Q) covers an existing row (d,P) when, after such a relabeling, d<=e and every signature of P is implied by some signature in Q, using the blocked-set inclusion rule above. The existing row is then satisfied.

A finite table is a certificate when:
- the empty-boundary, empty-forest row occurs;
- for every row and allowable introduce or forget, the generated assertions either detect a target cycle, or cover another table row; a forget from one boundary vertex to the empty boundary may only be rejected by a detected target cycle;
- for every pair of rows of equal boundary size, including a row paired with itself, and every relative boundary bijection, the join either detects a target cycle or covers a table row.

Consider a counterexample graph with a nice tree decomposition in the above normal form. Bottom-up induction proves every partial graph satisfies a row: leaves are initial, actual unary operations obey the permitted deficit rule, and all relative join labels were checked. No transition can detect a target cycle since all witnesses are real subgraphs of the original graph. As the graph is nonempty and the root is empty, some forget takes a singleton boundary to the empty boundary. Such a forget is excluded by the certificate, a contradiction. This proves the theorem for arbitrary order and arbitrary branching.

## 4. Exact certificate and independent replay

Artifacts in ../sims/ (gzip files are ordinary source/data, not serialized executable code):

- tree_frontier_agent13.cpp.gz: generator, compressed blob 89c061236e3999634d677992c052469e1607d127; decompressed f4d3e71df067db0997f2fd9e433cb72a8d8425e1.
- tree_frontier_3_16_agent13.cert.gz: the **actual complete 49-row certificate**, compressed blob 0ecae8f48525eb8efb1aa04b897432d585737938; decompressed f68b02171b98699161ca3251dc84d1e83c8f7150.
- verify_tree_frontier_agent13.py.gz: independent expanded-representative graph checker, compressed blob 308c2ed74f7b9f676f9fd742089086f18cef8922; decompressed aa5050cdf66d4987ede3502c5cec1294f0244fef.

From sims, run:

```sh
gzip -dc tree_frontier_agent13.cpp.gz > /tmp/tree_frontier.cpp
g++ -std=c++17 -O3 /tmp/tree_frontier.cpp -o /tmp/tree_frontier
/tmp/tree_frontier 4 16 100000 /tmp/tree_generated.cert 1 1
gzip -dc tree_frontier_3_16_agent13.cert.gz > /tmp/tree_frontier.cert
cmp /tmp/tree_generated.cert /tmp/tree_frontier.cert
gzip -dc verify_tree_frontier_agent13.py.gz > /tmp/verify_tree_frontier.py
python /tmp/verify_tree_frontier.py /tmp/tree_frontier.cert
```

The first numeric argument is maximum bag size, not treewidth. The last two flags enable conservative masks and lower deficits.

Generator: universe 652 signatures; 24 permutations; CLOSURE rows=49 unary=639 joins=5615 cycles=6113 covered=93. The generator skips equivalent relative orientations and uses indexed dominance; its counts are not the trusted proof.

**Independent checker: PASS 49 rows; 22 introduces; 617 forgets; 10,216 joins; 9,956 forbidden; 877 covered** (the latter two counts partition forgets plus joins; all introduces separately covered). It explicitly expands the paths to ordinary adjacency lists, checks degrees, components and cycle lengths, enumerates all permutations and every permissible forget, and checks inclusion via all submasks and every eligible row. It does not import the generator or share transition tables. The certificate is only 9.2 KB uncompressed.

Encoding: deficit base-five digits d+1, in ascending order. Each path is encoded by l+64*mask+4096*a+32768*b with a<b; a forest is the increasing sequence of these 18-bit words packed in base 2^18 (empty zero). The checker validates all rows, label ranges, length bounds, disjointness and initial row. The theorem is a finite exhaustive computation with the soundness proof above, not yet a full Lean formalization.

## 5. Scope and remaining work

The 4/8 bound at treewidth three has not been settled in this investigation. An early generator reconstruction produced an invalid candidate (failed minimum-degree check), which was rejected; the code now snapshots join indices and validates the degree/boundary invariants of any reconstructed candidate. This does not affect the positive 49-row certificate, which is independently checked without reconstruction or trusting generator internals. Treewidth four with bound 32 and pathwidth six with bound 32 are natural next targets. The known 105-vertex treewidth-four example requires careful hypothesis checking; do not infer sharpness at treewidth three from it. The original unrestricted conjecture remains open. No original-solution count increment is claimed.
