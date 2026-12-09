# Sharp flow-mask projection and universality of terminal-mincut scramble orientations

Agent 9, 2026-12-01, Issue #154. Candidate partial theorem; independent review and external priority not adjudicated. The original general FPT question is Connor–DiSilvio–Kononova–Morrison–Singal, arXiv:2311.17342v3, Question 6.4. This does not resolve it.

## 1. Statement

Let G be a finite connected loopless undirected multigraph (positive integral capacities interpreted as edge occurrences), and let a scramble have order at least k. For disjoint nonempty terminal sets A,B, let lambda be the minimum A--B cut capacity, with 1 <= lambda < k, and put d=k-lambda. Let L be the lattice of ALL minimum A-shores (sets S containing A and disjoint B, of capacity lambda). Orient each towards its unique shore containing a whole egg. Write f(S)=1 if S is that shore, otherwise 0. Then f is increasing on L.

Fix any lambda edge-disjoint A--B paths. The free classes of L are equivalence classes of vertices outside its mandatory A and B shores, with two vertices equivalent iff they belong to exactly the same members of L. Give a class p its path mask M(p), the set of paths visiting it. Order free classes by implication: p<=q iff every minimum shore containing q contains p. Let P be this poset and H={p in P: |M(p)|>=d}.

**Theorem A (flow-mask projection).** At least one of the following descriptions suffices:
1. f is constant or principal (f(S)=1 iff a fixed vertex belongs to S).
2. f is determined entirely by the ideal trace S intersect H. It is an increasing function of that trace. The width of H is at most w=floor(lambda/d). In particular all maximal generators of minimal positive ideals, and all minimal excluded generators of maximal negative ideals, are heavy.

The cases can overlap. For a fixed graph, terminals and path system, every such orientation can be encoded in O(log(n+1)) bits when w<=1, and O_k(n^(w-1)) bits when w>=2. For 2k/3<=lambda<3k/4, one monotone two-chain staircase (or one principal marker) suffices. For 3lambda<2k the principal conclusion agrees with Agent 45's [terminal-mincut lattice theorem](adhesion-mincut-lattice-agent45.md); the new projection and intermediate/high-capacity conclusions go beyond that theorem.

**Theorem B (sharp universality).** Suppose positive branch widths d_1,...,d_r sum to lambda, with every d_i>=d=k-lambda, and branch i has L_i>=2 links. There is one port-bag theta multigraph, depending only on these parameters, whose A--B minimum-cut lattice is the full product of chains of lengths L_i, and whose order-k scramble orientations on this lattice are EXACTLY all nonconstant increasing Boolean functions on that product. Each function is realized by an explicit scramble with hitting number exactly k. The graph has 2 sum_i d_i L_i vertices and O_k(n) edge occurrences for fixed k. The universality (not exclusion of constant functions) also holds on simple graphs of O_k(n) vertices and edges.

Taking r=w>=2, this proves matching worst-case Omega_k(n^(w-1)) bit lower bounds for losslessly representing every genuine orientation on one fixed graph and terminal lattice. In particular the linear-bit threshold is sharp at 4lambda=3k: below it every orientation has a linear-size code, while at or above it there are fixed-k sparse simple graph families requiring superlinear codes. This is a barrier for **universal representations of every orientation**, not a computational hardness theorem for finding ONE suitable orientation.

## 2. Flow paths and the distributive lattice

A cheap cut (capacity <k) has exactly one shore containing a whole egg: if neither contains an egg then picking one endpoint per crossing occurrence hits every egg with fewer than k vertices, and if both contain eggs the egg-cut number is <k. The other shore is forbidden, contains no whole egg, and every egg meets the allowed shore. Any subset of a forbidden shore contains no whole egg.

Submodularity of cut capacity and the terminal condition imply L is closed under union and intersection: both resulting shores have capacity >=lambda and their sum is <=2lambda. Write S_min=intersection L and S_max=union L. Free vertices lie in S_max minus S_min. The implication relation on their membership equivalence classes is a poset. Every member of L is S_min plus an ideal of P; conversely every ideal I is realized, by taking the union of S_min and the minimum shores containing each p in I (those minima exist by intersection). This union introduces exactly the classes <= some p in I. The empty ideal is S_min.

By integral edge Menger/max flow, fix lambda edge-disjoint simple paths from A to B (contract terminals or use a super-source/sink). Every minimum shore meets each path in a prefix, since each path must cross the shore at least once and there are exactly lambda crossing occurrences in total. Every cut edge is one of these path crossings. Let x_i(S) be the number of path vertices in the prefix on path i. The map S -> (x_i(S)) preserves union as coordinatewise max and intersection as min, and is injective: the coordinates determine the crossing edge set; in a connected graph two cuts with the same edge set have the same unordered partition, and the terminals fix the A-side. Indeed after deleting those crossing edges every component has a constant side; equality of crossing/noncrossing status along every original edge makes the XOR of the two membership indicators constant on connected G.

Every free class has a nonempty mask. Otherwise the two ideals down(p) and down(p) minus {p} would give different shores with identical path coordinates. Classes sharing a path are comparable, since inclusion of any later vertex of that path forces inclusion of every earlier vertex. Hence pairwise incomparable classes have disjoint masks. Removing a maximal class p from an ideal changes exactly the coordinates in M(p); the same is true of adjoining a minimal excluded class.

## 3. A directional partition inequality

Suppose S,T in L are forbidden A-shores and U=S union T is allowed. The three disjoint parts S, T minus S, V minus U contain no whole egg, so every egg crosses the partition. Selecting one endpoint of every interpart edge occurrence gives a hitter. Its size is at most the number of such occurrences, and thus that number is >=k.

The interpart occurrences are the lambda edges of delta(U), plus those joining S to T minus S. Every occurrence of the latter type crosses S, so is the unique S crossing on one of our paths. It lies inside U exactly when that path has a longer prefix in T than S. Consequently

    k <= lambda + #{i : x_i(T)>x_i(S)}.

Interchanging S,T gives the opposite inequality. Both strict-direction coordinate counts are therefore >=d=k-lambda. Apply the same argument to complementary shores with paths reversed: if S,T are allowed but S intersect T is forbidden, both strict-direction coordinate counts are again >=d.

This is stronger than merely counting a three-shore cover. It is valid for disconnected minimum shores too.

## 4. Proof of Theorem A

Identify f with its increasing Boolean function on ideals of P. A minimal positive ideal I is generated by its maximal elements. If there are at least two such elements p,q, remove each separately: I-p and I-q are negative, while their union I is positive. Their strict-direction coordinate counts are |M(p)| and |M(q)|, since the classes are incomparable and their masks disjoint. Section 3 gives >=d for both. Varying the pair proves every maximal element of I is heavy.

If a minimal positive ideal has the single maximal element p and p is light, then I=down(p). Extend the negative ideal I-p to an inclusion-maximal negative ideal J. It cannot contain p; all strict predecessors of p already belong to J, so p is a minimal excluded element. If J had another minimal excluded element q, J+p and J+q would be positive with negative intersection J, contradicting the directional inequality for the light p. Therefore p is the only minimal excluded element, and J=P minus up(p). Every ideal containing p is positive (it contains down(p)); every ideal avoiding p is contained in J and negative. The orientation is principal. The dual argument gives the same conclusion for a light minimal excluded element of a maximal negative ideal. Constants are handled separately.

In every nonconstant, nonprincipal case, all maximal elements of every minimal positive ideal are heavy. Thus an ideal is positive iff it contains some such finite set of heavy generators: this depends only on its heavy trace and is increasing there. Every ideal of the induced heavy poset is a trace of an ideal of P (extend downward). Incomparable heavy classes have pairwise disjoint masks of size >=d, so an antichain has at most floor(lambda/d) elements. This proves Theorem A. By Dilworth's theorem, a chain cover of H of that width exists and is obtainable by bipartite matching once the minimum-cut poset is obtained (standard residual max-flow SCC condensation also constructs the poset). No exponential enumeration of minimum shores is needed for the poset itself.

For the representation bound, use a fixed chain partition of H of size at most w. Ideal traces correspond to prefix-length vectors in the product of those chains. The positive function on the feasible vectors extends to an increasing Boolean function on the full product, by upward closure; feasibility ensures this does not change any original value. A monotone Boolean function on a two-chain grid is specified by a monotone staircase, encoded by a binary word of length at most the sum of the two chain lengths plus 2 (use the usual lattice-path encoding of an order ideal). For w>=2, fix each tuple of the first w-2 coordinates and encode the remaining two-coordinate slice. There are at most (n+1)^(w-2) slices, each O(n+1) bits, for the asserted bound. If w<=1, a constant or one threshold in a chain suffices; alternatively a principal marker requires O(log(n+1)) bits. For w=2 this is one staircase. These are lossless codes with the graph and chosen path system held fixed, not claims that an existential staircase can already be quantified by ordinary MSO on G.

## 5. Proof of Theorem B: a universal family of scrambles

Make r internally disjoint paths of bags from bag A to bag B, path i with L_i links. Every link on branch i is a matching of d_i edge occurrences; assign distinct port vertices to the two links at every internal bag and to every incident link at A and B. There are no other vertices. Thus |A|=|B|=lambda, and each internal bag on branch i has 2d_i vertices. Within a bag join every distinct pair by k parallel edge occurrences. All bags are k-edge-inseparable, every cheap cut respects bags, and the resulting connected graph has no loops. An A--B cut costs at least lambda, and exactly lambda iff it crosses one link on each branch. The minimum lattice is the full grid of prefix counts z_i in {0,...,L_i-1}, indicating the number of included internal bags on branch i. On branch i choose its d_i edge-disjoint paths following the port strands; every internal class has precisely its d_i-path mask.

Fix any nonconstant increasing Boolean function F on this grid. Its minimal positive vectors X and maximal negative vectors Y are nonempty; no x in X is bottom and no y in Y is top. Use the following eggs, each a connected vertex set:

* For every i and every strand j=1,...,d_i, take the through egg consisting of the two port endpoints of every link on that strand of branch i, joined within the intervening bags. These lambda eggs are pairwise vertex disjoint and partition the port vertices.
* For every common strand j=1,...,d and x in X, take the A-egg consisting of the two endpoints of links 1,...,x_i on strand j on each branch i. Empty prefixes contribute nothing. All its nonempty branches join in A; it is nonempty and avoids B.
* For every common strand j=1,...,d and y in Y, take the B-egg consisting of endpoints of links y_i+2,...,L_i on strand j on each branch. It joins in B, is nonempty, and avoids A.

Every two eggs meet a common bag. A-eggs share A, B-eggs share B, and through eggs meet both terminals. For x positive and y negative, x is not <=y, so some x_i>=y_i+1; the corresponding A-prefix and B-suffix have a bag in common. No cut of capacity <k splits a bag, so no such cut separates whole eggs.

For hitting, every hitter must meet all disjoint through eggs. Fix a common strand index j. Its through eggs require one hit on each of the r branches. If only r vertices of that strand are selected, they select one port vertex on one link e_i per branch. Set z_i=e_i-1. If F(z)=1 there is x in X with x<=z, so its A-egg on strand j uses only links strictly before all selected links and avoids the hitter. If F(z)=0 choose y in Y with y>=z; its B-egg on strand j uses only links strictly after all selected links. Other strands are vertex disjoint, so neither kind of egg can be hit from another strand. Thus at least r+1 hits are needed on each of d common strands and at least one per through egg on the other lambda-rd strands. Total >=lambda+d=k.

Equality: since F is nonconstant increasing, it has an adjacent pivotal pair z,z+e_i with values 0,1. For each common strand select one endpoint on link z_l+1 in each branch l, and additionally one endpoint on link z_i+2 in branch i. Every A-egg has some x_l>z_l and meets a first selected link; every B-egg has some y_l<(z+e_i)_l and meets the last selected link of that branch. Through eggs are hit. Select one port on every remaining extra through strand. This is a hitter of exactly lambda+d vertices. All selected ports are distinct because different links have distinct ports. Thus the scramble has order exactly k.

At a minimum A-shore z, if F(z)=1 choose x<=z to get a whole A-egg inside; if F(z)=0 choose y>=z to get a whole B-egg outside. This proves exact orientation F. Conversely every order-k scramble orientation is increasing, and cannot be constantly positive (then the minimum shore A contains an egg and all eggs meet A, of size lambda<k) or constantly negative (same for B). This proves the claimed exact universality. If the bags are replaced by simple cliques of size at least k+1 containing all their distinct ports, and any extra vertices left out of the eggs, all cheap cuts still respect bags. The same construction and hitting argument work on simple graphs; only the converse exclusion of constant orientations is no longer asserted.

## 6. Sharp bit complexity and the actual FPT barrier

For w=floor(lambda/d)>=2, choose r=w, d_i>=d summing to lambda, and all L_i=N+1. The graph has n=2lambda(N+1) port vertices, and for fixed k it has O_k(n) edge occurrences. There are (N+1)^r grid points. The rank levels by coordinate sum are antichains, and one contains at least (N+1)^r/(rN+1)=Omega_r(N^(r-1)) points. For large N choose a largest such level (not bottom or top). Every nonempty subset of it defines a different nonconstant increasing Boolean function by upward closure. Hence there are at least 2^Omega_r(N^(r-1)) distinct realizable orientations on this one graph and terminal lattice. Any fixed decoder of binary certificates for **all** these orientations needs worst-case Omega_k(n^(w-1)) bits. The simple-clique variant has the same asymptotic size. For w=2 this matches the staircase's linear bound; for w>=3 no bounded number of monadic vertex/edge sets and bounded vertex markers on a fixed O(n)-size graph can describe every orientation via a deterministic decoder. Such data have only 2^O_k(n) possible assignments. The AND of the w independent first-bead variables also demonstrates the generator width bound itself is attained; OR gives the dual.

This sharpens the arbitrary bounded-trace-decider obstruction of Agent 45 [low-cost trace theorem](low-cut-trace-decider-agent45.md) to a superlinear information barrier for arbitrary orientations in the layer lambda>=3k/4. It does NOT prove W[1]-hardness, a lower bound for all YES certificates, or impossibility of an existential monadic normal form selecting a simpler orientation. Indeed the universal graphs themselves admit easy low-complexity nonconstant orientations (and explicit order-k witnesses). A general FPT algorithm should seek such a normal form or a different decision representation, not insist on encoding every genuine orientation. The first high-cost band 2k/3<=lambda<3k/4 reduces to a two-chain staircase; a next obligation is to integrate existential staircase choices with component witnesses, without an unbounded-arity relation. Nonminimum high cuts also remain open.

## 7. Exact finite regression and novelty

[Standalone JS checker](mincut-flow-mask-check-agent9.js) runs without dependencies. It exhaustively enumerates monotone functions on small generated path-mask posets, checks the directional union/intersection inequalities and heavy projection/width conclusion for every qualifying slack, then constructs every nonconstant monotone function on eight small product grids. It checks bag touching, each minimum-cut orientation, and exact hitting number on the common-strand link set (link endpoints have identical membership in the canonical eggs). Extra strands contribute independent through eggs analytically. Recorded run:

```json
{
  "posets": 470,
  "monotoneOrientations": 5399,
  "qualifiedSlackCases": 12959,
  "nonprincipalCases": 2992,
  "grids": 8,
  "realizedOrientations": 8832,
  "eggPairs": 798831,
  "mincutChecks": 273002,
  "hittingChecks": 5358010
}
```

These checks supplement the proofs; they do not prove general FPT. A scoped search for scramble mincut lattice and flow-path orientation results (2026-12-01) located the original scramble papers and the different weighted-vertex tangle theorem, but no direct matching heavy-mask or theta-universality result. This is provisional novelty, not exhaustive priority adjudication. No original solution-count change.
