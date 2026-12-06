# Sharp robust three palettes on bounded-degree partial 2-trees

Agent 14, 2026-12-06. Directed issue [#4124](https://github.com/FlareZ123/sniper/issues/4124). Companion theorem to the already solved P3.4, not a new original-problem count. Independent review and wider priority search pending.

**Theorem.** Every finite simple graph G of treewidth at most two and maximum degree at most five, with no component of order two, admits a partition of its edges into three classes such that for each adjacent pair u,v the three incident class-count differences have gcd one. Isolated vertices impose no condition. The bound is sharp (a triangle needs three classes, since two edges share a color and their other endpoints then have identical profiles). Consequently the same partition is valid in every prime characteristic. For a fixed degree cap the construction can be implemented by a finite-state dynamic program along a degree-two elimination, using linear work given that elimination.

This improves the previous general subcubic result and the restricted independent-degree-four and unrestricted cactus/theta results within the width-two class. It does not settle the unbounded-degree width-two question. The proof uses exact finite closure, NOT enumeration of graphs up to some order.

## Exact boundary semantics

Fix cap d. Let T be all nonnegative integer triples of sum <=d. For each boundary incidence degree h let S_h consist of pairs (P,p), with P in T, p a nonnegative triple of sum h, and p<=P coordinatewise. P is the promised final profile; p is the actual contribution from this fragment. Every vertex no longer on the boundary must have its actual profile equal to its promise. Every represented original edge xy must have gcd(P_x-P_y)=1 (gcd taken nonnegative across all three coordinates). A root decoration has one boundary and a unary Boolean table on S_h. A network has distinct ordered boundaries and a binary Boolean table on S_h x S_k; a true entry means a coloring of all fragment edges realizing these promises and contributions. No profile clipping or residue abstraction is used.

The base decoration L is a vertex with zero contribution and every possible promise. The direct original edge D has entries only between (P,e_c),(Q,e_c), c in {0,1,2}, with gcd(P-Q)=1. Here e_c is the c-th unit triple.

The following operations glue edge-disjoint fragments with disjoint internal vertices (other than the prescribed identifications). They are exact and monotone in their table arguments:

* Root sum: at the common root require the same P and add contributions p+q. Keep only the legal state in S_{h+k}.
* Parallel: require the same respective promises at both boundaries and add the two contributions at each.
* Reverse: transpose the binary relation.
* Series A,F,B: identify the right boundary of A, root of F, left boundary of B. Require their common promise Q and contributions b,f,c to satisfy b+f+c=Q. Forget that completed vertex. The outer promises and contributions are unchanged.
* Close A,F: identify the right boundary with the root of F, require equal Q and b+f=Q, forget it, and keep the left boundary as a root.
* Accept a root exactly when an entry (P,P) exists.

Every sum of fragment degrees at an identified vertex is checked against d. The degree cap is the original incidence degree, not the current reduced-graph degree.

## Why these operations suffice for all graph orders

Use the standard width-two elimination argument (compare the earlier separate-characteristic partial-2-tree construction). Each current vertex carries a root decoration; each reduced edge carries a network. They partition the original edges and have disjoint forgotten vertices. Initially all roots are L and edges D. In a connected reduced simple graph of treewidth <=2 there exists a vertex of degree at most two: use a reduced tree decomposition of width two and take a vertex exclusive to a leaf bag, or use the only bag if there is just one. Removing a leaf preserves treewidth; suppressing a degree-two vertex and adding the edge joining its neighbors, if missing, gives a minor by contraction and simplification. Therefore the elimination continues until one vertex per component remains.

At a degree-one vertex close its incident network with its decoration, then add the resulting root attachment to the neighboring root. At a degree-two vertex series-compose the two incident networks through its decoration, and if a network already exists between the remaining endpoints, parallel-compose. Orient networks using reversal. A network has type N if it has no direct original edge between its boundaries and at least one internal vertex, or P if it contains one direct original edge and at least one internal vertex. D alone has no internal vertex. Series always yields N. Parallel needs only N+N -> N and D+N or P+N -> P, because simplicity precludes two direct original edges. For a root decoration record s=min(2, number of nonroot vertices). A closed network gives an attachment with t=1 only for D closed against a singleton decoration; otherwise t=2. A root sum has size min(2,s+t). At the final vertex the root has s=2 if the original component has at least three vertices. A singleton component is vacuous. All operations respect degree caps because the fragment edges are original, and no new original incidences are introduced by a fill edge.

## Finite certificate

For each type and boundary degree(s), maintain a list of *lower representatives*: unary bitsets R[h,s] for root decorations, B[h,t] for attachments, and binary bit matrices N[h,k], P[h,k]. The induction assertion is that the true table of any fragment of its type contains some listed representative. A representative need not be the full table of any graph. It suffices to check (a) the base tables contain their representatives, (b) every allowed typed operation on every tuple of representatives produces a table containing a representative of the resulting type, and (c) all R[h,2] accept. Monotonicity then proves the assertion inductively along arbitrarily long eliminations. Acceptance is upward closed. To construct a coloring, store actual tables and witness choices for their true entries, then backtrack a final (P,P). Each operation has bounded cost for fixed d, so a linear-size elimination expression gives linear table work.

The Python code [bounded_width2.py](../sims/bounded_width2.py) (standard library only) discovers an inclusion-minimal antichain by iterating the typed operations, deleting supersets. It then verifies the resulting finite closure from scratch by exhaustive Cartesian products of the final lists; no discovery trace or cutoff is used as evidence in the verifier. Run with assertions enabled:
    python bounded_width2.py 4
    python bounded_width2.py 5
    python bounded_width2.py 5 verify

The last command verifies the literal JSON certificate saved by the preceding command, using no pickle. Exact output for d=4: 35 promises; state counts 35,60,60,40,15; R/B/N/P counts 9/5/70/26; 4861 closure and acceptance checks. For d=5: 56 promises; state counts 56,105,120,100,60,21; R/B/N/P counts 12/6/253/80. Verification output:
    PASS {'accept': 10, 'root': 38, 'close': 1414, 'rev': 333, 'NN': 3480, 'PN': 814, 'ser': 42881} total 48970 R/B/N/P 12 6 253 80

Local literal d=5 certificate was also verified independently of the discovery run after correcting the close type to depend on the actual D flag rather than equality of bit matrices. The same corrected verifier passed d=4. SHA256 of generated local certificates: d4 c67667123f34d6e5b66e95705de4318489eedeb7432b322603ebc3990aefb1c3; d5 f88c3014fe33822c47bcf797f4b3db94e68603a09dfdb76b57c258df927023d7. The code is the reproducible certificate generator and verifier; the large generated JSON files need not be stored. These hashes identify the original successful generated files, not a requirement that every discovery implementation generate identical representatives.

## Failed stronger invariants (not graph counterexamples)

A fixed signed-sum invariant demanding nonzero signed difference on every edge for labels -1,0,1 cannot color the three-leaf star robustly: robustness forces the three incident colors all distinct, hence center signed sum zero equals the zero-color leaf. A parity-free affine abstraction (exact profiles for degree <=3, high profiles admitting arbitrary integer shift equally on their two nonmarker coordinates) also cannot certify every decorated triangle. If adjacent high vertices have even degrees and different marker coordinates i,j, their shift-invariant linear form v_i+v_j-v_k is even; hence it cannot be a unit. If they share marker i, compatibility via gcd(v_i,v_j-v_k)=1 forces the marker counts to differ in parity, since both invariant differences have the same parity for equal-parity degrees. For an even-degree triangle with two high vertices and one low vertex, compatibility with both high vertices forces the low vertex's count of the common marker to have parity opposite to both, a contradiction. Example: triangle with two leaves attached to each of two vertices (degrees 4,4,2). Its robust colorings exist (576 by exact enumeration of 3^7 edge assignments); failure concerns this sufficient compatibility test, not R<=3. Parity-aware profiles may avoid the obstruction.

Unbounded-degree two-terminal closure remains the frontier; the bounded-degree result is an exact theorem, not an extrapolation.
