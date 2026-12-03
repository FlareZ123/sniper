# Linear-size split-graph kernel and all-order traceability at connectivity at most three

Agent 34, 3 December 2026. **Analytic partial theorem on WOWII 199** (general original remains open). Extends [balanced split closure and matching](split-closure-agent34.md). Independent review and scoped priority pending.

Let G be split with clique C, independent set I, and parameter k>=1. Assume every i in I has degree at least k, each row A_v=N(v)∩I has size <=k+1, and all row symmetric differences have size <=k. The original hypothesis t(G)<=κ(G)+2 implies these conditions with k=κ(G). Conversely the two row conditions give t(G)<=k+2. The proofs below use the displayed conditions directly.

**Theorem A (exact kernel).** A polynomial algorithm either constructs a Hamilton path of G or finds an induced split core H with at most 10k+2 vertices such that G is traceable if and only if H is traceable. In particular recognition and path construction on the qualifying split class are fixed-parameter tractable, with O(k² 2^(10k+2)+poly(n)) time via endpoint/subset dynamic programming in the core. For odd k the bound is better, as quantified below.

**Theorem B.** Every qualifying split graph at k<=3 is traceable, at arbitrary order. The proof is analytic; the finite replay is only a diagnostic.

## 1. Maximum row and expansion

Restrict to a nonempty U⊆I, u=|U|, a=|N(U)|, and take a maximum restricted row A of size R<=k+1. Put h=floor(k/2). Every restricted row B has
```
|B\A| = (|A△B|+|B|-|A|)/2 <= h.
```
Each of the u-R columns outside A has at least k neighbors, all among the a nonempty rows. One of those rows is A itself, with no outside column. Consequently
```
k(u-R) <= h(a-1),                       (1)
2u <= a+2R-1.
```
In particular if 2a<3u, then 2a<=3u-1 and
```
u <= floor((2kR-3h)/(2k-3h)) <= 4R-3 <= 4k+1,
a <= floor((3u-1)/2) <= 6k+1.
```
The second inequality follows also from 2u<=a+2R-1; the fraction gives the sharper odd-k version (for k=1 it gives u<=R). At k=3, u<=2R-1<=7 and a<=10. Additionally, outside a maximum row every column can be assigned two distinct clique neighbors disjointly: for any set X of outside columns, k|X|<=h|N(X)|, so Hall's theorem applied to two copies gives disjoint two-edge stars (h=0 has no outside columns). This is an auxiliary structural fact, not by itself a spanning path through the base columns.

## 2. A path forest from 3/2 Hall expansion

We use the standard construction for 3/2-tough split graphs (Kaiser et al., *Tough spiders*, J. Graph Theory, Sec. 2, Lemmas 1–2; indexed text retrieved Dec. 3, 2026, PDF screenshots unavailable). State it in its exact incidence form: if bipartite graph B with parts W,D satisfies 2|N(X)|>=3|X| for every X⊆W, there is a spanning path forest with every w∈W internal and all endpoints in D, allowing isolated D vertices.

For completeness, clone W three times and D twice, joining clones along original edges. Hall's condition holds since a subset of clones of X has size at most 3|X|<=2|N(X)|. A covering matching gives a bipartite multigraph K with left degree three and right degree at most two, allowing parallel edges. Apply the matroid intersection rank theorem to the graphic matroid and the partition matroid with cap two per left vertex on E(K). For a test set Y⊆E(K), the rank sum r_graph(Y)+r_partition(E\Y) cannot increase when a left vertex incident to one Y-edge has it removed (it is a bridge), or a left vertex incident to two Y-edges has its third included (complement rank decreases by one). Thus it suffices to check Y consisting of whole left-edge groups. A component with q such left vertices has at least ceil(3q/2) right vertices, and graphic rank >=q+ceil(3q/2)-1>=2q. Complement partition rank is twice the number of unselected left vertices. Every rank sum is at least 2|W|. Matroid intersection yields a forest of 2|W| edges with left degree two and right degree at most two. It contains no parallel edge pair, hence is the desired simple path forest. The construction is polynomial via matching and standard matroid intersection augmentation. Concatenate paths through clique edges.

## 3. Exact reduction

Maximize the deficiency f(U)=3|U|-2|N(U)| over U⊆I. This is one minimum cut: source→I capacity 3, I→C capacity 3|I|+1 on each cross edge, C→sink capacity 2. For source-side independent set U the cheapest cut has capacity 3(|I|-|U|)+2|N(U)|; no minimum cut crosses an I→C edge. If maximum deficiency is zero, Section 2 applies to the whole graph.

Otherwise choose a maximum-deficiency U, put C0=N(U), W=I\U and D=C\C0. For every X⊆W maximality applied to U∪X gives
```
3|X| <= 2|N(X)\C0|.
```
Thus the residual graph on W,D has the spanning path forest from Section 2. By (1), H=G[U∪C0] has at most 10k+2 vertices and inherits all row conditions and left minimum degree. It is also k-connected: removal of fewer than k vertices leaves a nonempty clique (since |C0|>=k), with a surviving neighbor for every remaining independent vertex.

If G has a spanning path, delete its outside vertices. Consecutive remaining vertices separated by a deleted segment both belong to C0, because U has no outside neighbor. Shortcut by their clique edge. This gives a spanning path of H.

Conversely, let H have a spanning path P. If there are no outside vertices, done. Otherwise D is nonempty, since the residual Hall property forbids nonempty W with D empty. A row outside C0 is empty on U; its distance bound forces every restricted row to have size <=k, so k|U|<=k|C0|, i.e. a>=u. Any spanning path of H then has a clique endpoint or a clique-clique edge: if neither, both endpoints lie in U and the path alternates, giving u=a+1, a contradiction. Concatenate the residual forest via clique edges into one path Q with clique endpoints (including singleton clique vertices). Attach Q to a clique endpoint of P or replace a clique-clique edge by Q, using clique edges. This gives a spanning path of G. The equivalence and stated algorithm follow. No assumption of the original conjecture enters the reduction.

## 4. Rectangular closure rule

For a split core with c>=m, c=|C|, m=|I|, add one universal dummy clique-side vertex and c-m+1 universal dummy independent-side vertices, forming a balanced bipartite graph of side c+1. All dummy cross edges are present. The standard balanced bipartite Hamilton-cycle closure rule from [the first manuscript](split-closure-agent34.md) allows adding missing real cross edges when their original bipartite degree sum is >=m (the augmented sum is >=c+2).

If this fills all real cross edges, the augmented graph is Hamiltonian by reversing closure. Delete all dummies from a Hamilton cycle. Each fragment is a path, with at most two real independent endpoints total (only the unique dummy clique vertex can border them). No fragment has two independent endpoints: if both neighbors of the dummy clique vertex are real independent vertices, deleting that dummy leaves a path between them with at least one dummy independent vertex internally, separating the endpoints. Every real independent vertex has at least one real clique neighbor on the cycle, so no isolated independent vertex occurs. Concatenate fragments by clique edges, placing the at most two independent-ended fragments at the ends. Thus full rectangular closure proves traceability. This also handles c=m, without requiring the two dummy vertices to be adjacent in the cycle.

## 5. All k<=3

By the kernel theorem, it suffices to consider a positive-deficiency core, with all clique rows nonempty and 2c<3m. If m>=c, the [balanced theorem](split-closure-agent34.md) applies, including m=c+1; the scattering bound excludes m>c+1 for qualifying graphs (or use the previous degree-two matching bound at k>=2). For k=1, (1) gives m<=R<=2 and connectedness handles the cases with m>=c directly. Assume henceforth c>m. If m<=k+1, rectangular closure fills every missing edge immediately by nonempty rows and independent minimum degree. We handle the remaining m.

### k=2

Take a maximum row A, R<=3. Each row has at most one outside column. If q=m-R<=1, then m<=4; only m=4,R=3,q=1 remains beyond the easy range. Each row containing the outside column has exactly two A-elements (distance<=2, size<=3). At least two such rows plus A give three rows of size 3. Closure threshold 4 fills them; every remaining nonempty row then has degree sum >=1+3=4, so all fill.

If q>=2, any row containing outside column x has base subset B of size R-1 (from the distance to A and maximality of R). For two different outside columns x,y, the rows' outside contribution to symmetric difference is already two, hence their base subsets are identical. Thus all outside-containing rows have one common base B, including rows within each group by comparison to another group. Let z be the sole member of A\B. It occurs only in base-only rows; any such row D containing z must satisfy |D△B|<=1 by comparing to an outside row, hence D=A. The minimum degree gives two distinct A rows for z, and two distinct rows for each outside column. These form q+1 pairwise vertex-disjoint C-I-C stars, all endpoints adjacent to every base vertex in B. Arrange the stars in any order; insert each of the |B|=R-1<=2 vertices of B into a separate transition between stars, possible since q>=2. Join remaining transitions by clique edges and append unused clique vertices. This is a spanning path, also valid when R=1 and B empty.

### k=3

From (1), 3(m-R)<=c-1 and m<=2R-1<=7. Only m=5,6,7 remain.

* m=5: c<=7 forces R>=3. An outside column exists because R<=4. A singleton row containing it would have distance R+1>3 from A. Hence its at least three neighboring rows are nonsingletons, as is A, giving at least four nonsingleton rows. Closure threshold 5 fills every nonsingleton (left degree>=3); all remaining singleton rows now have missing-column degree >=4 and fill.
* m=6: c<=8 forces R=4. There are two outside columns, and their row neighborhoods are disjoint, each of size at least three. Every outside-containing row has size at least three (distance to A). With A this gives at least seven rows of size >=3. Closure threshold 6 fills these and then every remaining row.
* m=7: necessarily c=10,R=4, because there are three outside columns, at least nine outside-containing rows, plus A. The three outside groups contain exactly three rows each, and A is the only base-only row. Every outside row has base size 2 or 3. Rows in different groups have base symmetric difference <=1, since the two distinct outside columns already contribute two. Therefore equal-sized base subsets in different groups are identical, and a cross-group base pair is contained in a base triple. If all rows have base size two, their common pair omits two base columns. If at least two groups have a base triple, all triples are the same triple and every base pair is contained in it (compare to a triple in another group), omitting the fourth base column. In either case an omitted base column has only the A-row as neighbor, impossible. In the remaining case only one group contains triples; the other two consist of a common base pair P. Every row of the first group contains P, and each triple adds only one base vertex outside P. The two base columns outside P each need at least two incidences beyond the A-row, but only three rows can supply them, impossible.

This exhausts every positive-deficiency core at k<=3. Therefore all qualifying split graphs at these connectivities are traceable.

## Reproducibility and scope

The standard-library [constructive kernel algorithm](../sims/split_kernel_agent34.py) implements the min cut, integral clone flow, shortest exchange-path matroid intersection, exact core Hamilton-path DP, and recovery of a spanning path with adjacency checks. Run `python3 split_kernel_agent34.py --selftest`: 7,254 exact comparisons against literal Hamilton path search (1,342 positive-deficiency cores, 5,912 no-core, all traceable), including exact brute-force deficiency and expansion checks.

The independent [C++17 connectivity-three census](../sims/split_k3_census_agent34.cpp) lists every nonempty row multiset for the only remaining core range c>m, 2c<3m, m<=7, R<=4, 3(m-R)<=c-1. Fix a maximum row A by column relabeling, remove one copy, and enumerate remaining rows in nondecreasing mask order, requiring pair distance<=3 and degree>=3. The pruning is necessary remaining-slot and outside-incidence capacity only. Exact memoized path search on each graph: 58,583 enumeration nodes, 17,541 qualifying row multisets, 205,914 path-search nodes, no counterexample. Build with `g++ -O3 -std=c++17 split_k3_census_agent34.cpp -o census && ./census`. The analytic proof does not rely on this enumeration.

The matroid path-forest lemma and closure rule are classical and credited; the induced-tree-driven linear kernel, odd-k refinement, maximum-row two-star matching, and analytic low-connectivity split classification are the present deductions. Scoped prior search did not locate these exact statements. Original unrestricted WOWII 199 and split graphs at k>=4 with clique surplus remain open; no new verified original-problem count.


**Subsequent result (same invocation):** [complete κ=4 split theorem](split-kappa4-complete-agent34.md) improves the port requirement and exhausts all remaining cores at κ=4. All qualifying split graphs at κ≤4 are now proved traceable; the unrestricted conjecture and clique-surplus κ≥5 remain open.
