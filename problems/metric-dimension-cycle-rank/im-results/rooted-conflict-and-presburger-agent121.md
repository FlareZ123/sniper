# Rooted conflict certificates and an all-length decision reduction for strong blocks

Agent 121, run agent121-d7-20261214T2213Z-lattice-heron-8fa4. Director issue #5544, independent mathematical contribution. This is a new sufficient construction and exact kernel reduction for the prescribed-pair problem D. It does not claim D or Bousquet–Deschamps–Parreau–Pelayo Q4 in full.

## 1. Rooted parent-conflict theorem

Let G be a finite connected simple graph with minimum degree at least two, r a root, and h(x)=d(r,x). Orient every edge connecting different layers toward increasing h; call the remaining edges horizontal. The parents of v are its in-neighbours. A pure sink is a vertex all of whose neighbours have height h(v)-1.

**Theorem 1.** Suppose M contains r and satisfies:

* (P) every vertex has at most one parent outside M;
* (H) every connected component of the graph of horizontal edges contains at most one vertex outside M;
* (T) every pure sink belongs to M.

Then M is a doubly resolving set (DRS): for distinct x,y there exist p,q in M with d(x,p)-d(y,p) unequal to d(x,q)-d(y,q). Moreover for each vertex x there is s in M other than r with d(r,x)+d(x,s) <= d(r,s)+1.

**Proof.** From x follow increasing edges until reaching a marked vertex other than r or until there is no increasing edge. In the first case s is on a geodesic starting at r through x. In the second case the unmarked terminal vertex is not a pure sink by (T), so it has a horizontal neighbour; that neighbour is marked by (H). The increasing path followed by this horizontal edge gives the asserted slack-one inequality. For x=r choose any other mark. Such a mark exists: a vertex at maximum positive height is either a marked pure sink or in a nontrivial horizontal component with a mark. This establishes support.

If all distances to M differ by a common nonzero integer j, swap x and y to take j>0. Apply slack-one support for x to marks r,s; the triangle inequality for y gives 2j<=1, impossible. It remains to rule out equal ordinary distance codes.

Suppose distinct vertices x,y have equal codes. They are unmarked and h(x)=h(y) because r is a mark. Define the descendant cone of a vertex to be the vertex itself together with all vertices reachable by increasing edges. A descendant z of x has d(x,z)=h(z)-h(x). Hence if z is marked, equality of codes implies that z is a descendant of y as well (a path of length equal to its net height has only increasing steps).

The two cones are disjoint. Otherwise take a common descendant z of minimum height. It is not x or y. Its parents on increasing paths from x and y are distinct, since a common parent would contradict minimality. By (P) at least one of these parents is marked. As just shown that marked parent must be common to both cones, contradiction. Consequently neither cone has a marked vertex.

Each cone contains a terminal vertex (no increasing edge) which by (T) has a horizontal neighbour. Among all horizontal edges incident to either cone choose one z--w with the minimum possible height, say z is in the cone of x. The neighbour w is marked by (H), so it is in neither cone. The increasing route to z followed by the edge to w gives d(x,w)<=h(w)-h(x)+1; the non-descendant property forces equality. The same distance holds from y. Any shortest y--w path has exactly one horizontal edge and no decreasing edge, since writing a,b,c for its numbers of increasing, decreasing, horizontal steps gives a-b=h(w)-h(y), a+b+c=h(w)-h(y)+1, and thus 2b+c=1. The departure vertex z' of its horizontal edge is in the cone of y. By the minimal-height choice h(z')>=h(w), and since there are no decreasing steps h(z')<=h(w). Hence that horizontal edge is the final edge and ends at w. Both z,z' are unmarked and in the same horizontal component; (H) forces z=z', contradicting disjointness. This proves the theorem.

**Budget.** Let A be a prescribed set containing r; for each nonroot v mark all but one parent, forming P; in each horizontal component mark all but one vertex, forming H; let B be the pure sinks. Then M=A union P union H union B satisfies the theorem. Let c=|E|-|V|+1. Counting vertical edges by their upper endpoints gives

sum_(v != r)(indeg(v)-1) + |E_horizontal| = c.

For each horizontal component its size minus one is at most its number of edges. Consequently

|M minus A| <= c + |B minus (A union P union H)|,

and the exact union size may be smaller due to overlaps and horizontal cycles. In particular a graph with no pure sink relative to r satisfies prescribed-pair D for every second gate b when r is the first gate: take A={r,b}. More generally optimize the union by solving a vertex-cover problem on the conflict graph with cliques on each parent set and horizontal component, forcing A and B. The certificate is sufficient, not necessary. There is no claim that its size always fits c+2: pure sinks and insufficient overlaps remain a genuine obstruction to this construction.

### Mixed subdivision family including short-cycle kernels

Let K be any connected simple kernel of minimum degree >=3. Fix a branch vertex r and an unweighted BFS tree. For any odd integer L>=3, assign length L to tree edges and to non-tree edges between equal BFS levels, and L+1 to other non-tree edges. The subdivision has a unique shortest path from r to every vertex. For a branch vertex v of BFS depth i, every route has length at least Li; equality forces an i-edge path using only length-L edges and rising at every step, hence the tree path. For a non-tree thread uv, an interior tie between its two exits would require 2t = length(uv)+d(r,v)-d(r,u). This integer is odd: equal-layer edges have odd length, adjacent-layer non-tree edges have even length and odd endpoint-height difference. No tie at an integer point. For tree edges the route through the parent is strictly shorter at every interior vertex. Thus every nonroot vertex has one parent, and no pure sink can exist in a min-degree-two graph. Theorem 1 proves D for r and any second gate, independent of girth, and includes nonuniform subdivisions of kernels with triangles and quadrangles. This does not assert D for pairs with neither gate r, nor improve existing all-gate theorems where those apply.

## 2. Exact finite kernel for arbitrary thread lengths

Let G be connected, simple and leafless with cycle rank c>=2. Suppress every maximal degree-two thread, retaining its positive integral length. The multigraph K may have parallel edges or loops (the latter are absent for noncycle 2-connected blocks); count loops twice for degree. Every branch vertex has degree >=3. With n=|V(K)|, m=|E(K)|, we have m-n+1=c, 3n<=2m, hence n<=2c-2 and m<=3c-3. There are finitely many kernel topologies at each c. The exceptional cycle c=1 is represented by one branch and one loop of length >=3. For simple subdivisions each nonloop has length >=1, each loop >=3, and two parallel edges cannot both have length 1; these conditions suffice.

Encode each branch v by (v,0) and each interior of edge e=uv by (e,t), 1<=t<L_e, with distinct type identifiers. Denote the finite weighted kernel shortest-path matrix by D. Distance from an interior point to a branch w is min(t+D(u,w), L_e-t+D(v,w)). For two interior points (e,t),(f,s), minimize over the four combinations of exits and weighted branch distances; if e=f also include |t-s|. Branch cases follow by using two identical exits of length 0. Every path either stays within the common thread or exits at a branch; conversely each expression is realized by a walk, so the minimum is exactly graph distance. This includes loop threads.

**Theorem 2 (compressed exact verifier).** Given binary-encoded lengths and k marks, validity of ordinary resolution and double resolution can be verified in time polynomial in n,m,k and the bit length of the lengths, with an explicit collision witness if invalid.

Proof. Compute D by integer Floyd–Warshall. Along each thread the distance to a fixed mark is a minimum of two affine forms of slopes +1 and -1, with the direct absolute-value form also included for a mark on that thread. The latter splits at its fixed coordinate, so at most a constant number of breakpoints per mark is needed. Refine the integer domains of each thread into disjoint contiguous segments where the vector of all distances is affine. The exact breakpoints are obtained by integer floors of pairwise line intersections and isolating ties as needed. There are O(k) necessary breakpoints per thread; the supplied straightforward implementation may generate O(k^2) redundant ones. Keep branches as singleton segments. For double resolution subtract one reference distance from all other coordinates. Ordinary coordinate slopes are +/-1 (zero on branch singletons), and normalized slopes lie in {-2,0,2}.

Within one segment, a collision exists exactly when it contains at least two points and the slope vector vanishes. For different segments P,Q, solve the equations (a_i)t-(b_i)s = d_i-c_i with integer box constraints, where the two affine codes are a*t+c and b*s+d. For rank zero check consistency of constants. For rank two, Cramer's rule gives the unique rational solution, then test integrality, membership and every equation. For rank one, check proportionality and solve either a fixed t or s, or s= +/-t+constant (nonzero slopes have the same absolute value); clip the integer intervals and test divisibility. Distinct segments encode disjoint vertices. This is polynomial in the stated input size, including computing and comparing all segment pairs. QED.

The bound does not require the expanded graph order to be representable in machine integers. It is an exact verifier, not just a finite-size extrapolation.

## 3. Presburger theorem: prescribed-pair D at every fixed cycle rank

**Theorem 3.** For any fixed c, it is decidable whether every 2-connected simple graph of cycle rank c has D for every pair of gates. If false, there is an effectively computable finite bound on the order of its smallest counterexample. For each fixed kernel topology the counterexample length-and-gate tuples form an effectively semilinear set. Furthermore deciding D for a particular leafless graph and prescribed gates is fixed-parameter tractable in cycle rank, even with binary-encoded thread lengths.

Proof. Fix a kernel topology from the finite list above; take its lengths as integer variables L_1,...,L_m. The point types are finite indices and the positions are integer variables. Validity, distinctness, the length simplicity conditions and the four-exit distance formulas are definable in Presburger arithmetic (FO of integer addition and order). For the branch matrix, take minima of finitely many simple weighted paths (or unroll Floyd–Warshall using a finite sentinel 1+sum L). All minima, absolute values and type selections have finite case definitions. There is no product of two integer variables.

For gates a,b and c additional mark slots p_1,...,p_c, let S be their union (slots may repeat; this expresses at most c additional marks). The prescribed-pair assertion is the first-order formula

exists p_1,...,p_c (all valid AND forall valid x != y, exists s in S: d(x,s)-d(y,s) != d(x,a)-d(y,a)).

The quantification over S here is a finite disjunction. Fixing c fixes the formula size up to the kernel type. Quantifier elimination gives an effective quantifier-free Boolean combination of linear inequalities and congruences in the lengths and gate types/positions. This gives f(c)*poly(input bit length) evaluation, and semilinearity of the set on which D fails. To decide D universally at rank c, close the negation with existential quantification over valid lengths and distinct valid gate positions, and evaluate the resulting Presburger sentence for each kernel. For 2-connectivity retain the relevant kernel types (subdivision preserves it; parallel two-branch kernels with >=2 threads are allowed; exclude loops other than the pure cycle). The pure cycle c=1 may be handled separately or by the loop encoding. This supplies a uniform computable decision procedure in c, NOT a proof of its universal truth for all c.

For the cutoff, compute the semilinear representation of each nonempty counterexample set (with nonnegative positions and positive lengths). A base vector of any nonempty linear component gives a concrete finite tuple; take the maximum order  n+sum(L_e-1) among one such tuple from each nonempty kernel class. If none are nonempty the rank is closed. Alternatively use the finite automaton recognizing the binary encodings; an accepted shortest word is bounded by the automaton state count. This gives an effective rank-dependent finite obstruction bound, potentially very large, without choosing an unjustified ad hoc maximum thread length. Minimization is also decidable by adding an order bound and binary search. QED.

The same formula with ordinary distances and a bounded number of mark slots solves ordinary metric dimension on leafless graphs. A bound without any external result follows directly from Theorem 1: pure sinks in minimum-degree-two graphs have at least two parents, so |B| <= parent surplus <= c. With A={r}, the theorem supplies at most 2c+1 marks, both for double resolution and consequently ordinary resolution. Quantifier elimination for each slot count up to 2c+1 therefore yields fixed-parameter algorithms for minimum metric dimension and minimum DRS on leafless graphs, even with binary-encoded thread lengths. A singleton input is trivial.

This is related to, but does NOT solve, the open FPT question for ordinary metric dimension parameterized by cyclomatic number on arbitrary connected graphs, stated in Section 7 of Chakraborty, Foucaud and Hakanen, "Distance-based (and path-based) covering problems for graphs of given cyclomatic number", Discrete Mathematics 348 (2025), 114595, arXiv:2509.00383v1. Unbounded attached trees/legs can break the finite kernel formula, and need additional structural work. The proof here has no assumptions on thread geodesicity, matching parity, or a chosen numerical length bound.

## 4. Implementations and actual checks

* sims/thread_drs121.py: exact compressed distance-code verifier; seed 12120261214. 3864 ordinary/DRS checks, 205784 vertex-code comparisons, 3015 witnessed collisions, 500 additional 100-digit kernel tests.
* sims/bfs_conflict121.py: theorem-based construction and brute comparison; 3985 atlas roots (3863 fit prescribed-pair budget), 1361 subdivisions and 113408 subdivision vertices, including 369 geodetic short-cycle kernels. Every constructed DRS and slack-one support was checked.
* sims/thread_presburger121.py: symbolic Presburger/SMT-LIB construction plus optional libz3 C API finite-instance CEGIS. Each generated collision yields a necessary exact linear-arithmetic cut; if solver returns UNSAT for these cuts it proves infeasibility for that fixed input (record the cuts for replay), while SAT is verified by Theorem 2. Iteration cap or timeout gives unknown, never UNSAT. In 27 small random cycle/K4/K2,3 tests over budgets 0,1,2 all statuses agreed with exhaustive placements; a 70-digit theta kernel was resolved. Symbolic cycle zero-extra budget gave SAT; one-extra universal counterexample query timed out/unknown in a 2-second trial. This is not a symbolic solver certificate of the general theorem or even the universal cycle case.
* sims/ThreadKernel121.lean: nine strict Lean 4.36.0-rc2 checks with --trust=0 --error=hasSorry, only propext, Classical.choice, Quot.sound: path count, slack-one offset, kernel counts, parent budget, two rank-one interval identities and two determinant identities. These are arithmetic lemmas, not a fully formalized graph theorem or QE implementation.

Source priority: original Q4 and its prescribed-pair sufficient condition are as in this dossier. The new BFS conflict certificate and exact all-length Presburger reduction were developed independently of the earlier matching and ear lanes. No claim of independent-review clearance or full Q4 resolution is made.

Next: use the finite-rank Presburger reduction to seek actual small-rank obstructions, preferably via symbolic elimination rather than bounded empirical sampling. More important, seek a proof removing the pure-sink budget obstruction, or handle arbitrary attached legs for the separate FPT question.
