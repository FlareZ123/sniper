# Adhesion-localized and low terminal-mincut orientation certificates

Agent 45, 2026-12-01. Candidate partial theorem for ordinary scramble FPT, complementary to issue #154; independent review and external priority pending. No new original-problem count. General k-only FPT is still open.

## 1. Definitions and basic orientation facts

G is a finite connected loopless undirected multigraph, with positive integer edge-occurrence capacities. An egg is a nonempty connected vertex set. A scramble has order at least k iff its hitting number is at least k and no edge cut of capacity less than k separates two whole eggs. Write c(S)=|delta(S)|; a cheap cut is any nontrivial S with c(S)<k, and a cheap bond additionally has both shores connected.

For any order-k scramble, exactly one shore of every cheap cut contains a whole egg: choosing one endpoint of each crossing edge hits all crossing eggs with fewer than k vertices, so an avoiding egg is wholly in one shore; both shores cannot contain eggs. Call that shore allowed, the other forbidden. Every egg intersects each allowed shore. Any two allowed shores intersect, since an egg wholly inside one meets the other. The allowed shores are upward-closed among cheap cuts under inclusion.

Conversely, orient every cheap bond and require that for every H of size <k a nonempty connected E disjoint from H meets every allowed shore. All connected sets satisfying these restrictions form an order-k scramble. Indeed a cut separating two connected eggs has a bond separating them at no greater capacity: minimize the separating edge set by inclusion, then connectivity of each shore follows (or move extraneous components and strictly reduce the cut). All these arguments apply to positive multigraphs.

## 2. A new localization theorem for an arbitrary tree decomposition

Let D be a tree decomposition with bags B_t, all of size at most k. For a tree edge tu, removing it gives two unions of bags whose intersection is exactly X=B_t intersect B_u by the running-intersection property. Write L and R for their differences from X, so V=L disjoint-union X disjoint-union R, and there are no L--R edges. Put

    mu(L,R)=min_{Z subset X} c(L union Z).

Only consider edges with nonempty L,R. Define the candidate anchors to be (i) every bag of size exactly k, and (ii) every nonempty adhesion X of an edge with mu(L,R)>=k.

**Adhesion localization.** For every order-k scramble there is a candidate anchor X meeting every allowed shore.

Proof. If some bag hits every egg, it must have size k and meets every allowed shore, since each such shore contains a whole egg. Otherwise, at every node t choose an egg avoiding B_t. The bags meeting that egg form a connected support subtree: occurrence subtrees of adjacent vertices intersect, so use a spanning tree of the egg. This support avoids t, hence lies in one branch of D-t. Direct one arrow from t into that branch. The decomposition tree is finite, each node has an outgoing arrow, and a directed cycle can only be a two-cycle tu. The egg chosen at t then lies wholly in R and the one at u wholly in L. Every shore L union Z separates them, so mu(L,R)>=k. Every allowed shore intersects both eggs. For an allowed bond shore, connectedness and absence of L--R edges force intersection with X. For the algorithm only bond shores are needed. In particular the assertion about all allowed shores in the theorem is meant for bonds (arbitrary disconnected allowed shores need not meet X). Connected G and nonempty L,R imply X nonempty. QED.

Consequently, for *any* tree decomposition (no width assumption) one obtains

    sn(G) <= max( max_t |B_t|, max_{tu with L,R nonempty} mu(L,R) ).

For a proposed threshold above the RHS all bags are avoidable and the two-cycle contradiction applies. The max over an empty edge set is zero. This also supplies a fast NO test: when bags are <=k and no candidate anchor exists, sn<k.

For a fixed anchor X, cuts not splitting X have forced orientation toward the shore containing X. Only cuts splitting X need independent orientation choices.

## 3. Hitter exchange and terminal minimum-cut lattice theorem

An order-at-least-k scramble can be reduced to a subfamily with hitting number exactly k: start from no eggs, add the original eggs one at a time; hitting number increases by at most one, and cut separation cannot worsen by deleting eggs. Fix a minimum hitter Q of this subfamily, |Q|=k.

**Replacement rule.** If F is a forbidden shore and H any hitting set, then replace H intersect F by the endpoints outside F of all crossing edge occurrences. This is still a hitting set: an egg meeting H only inside F must leave F, since no egg is wholly inside F.

In particular, |Q intersect F|<=c(F), otherwise replacement yields a hitter smaller than k. If a cheap cut has a shore with more than c anchors of Q, that shore is forced allowed. Both shores having more than c anchors is impossible. All cuts of capacity c<ceil(k/2) are therefore forced. Also Q is edge-well-linked in the sense that c(S)>=min(|Q intersect S|,|Q minus S|) for every cut (large cuts trivial).

**Two-step union inequality.** Let S,T be forbidden shores, U=S union T proper and nonempty with c(U)<k. If U is allowed, then

    2k <= |Q intersect (S symmetric-difference T)|
          + c(S)+c(T)+c(U)-e(S intersect T, V minus U).          (1)

Here e counts edge occurrences between disjoint sets. Proof: apply replacement to Q first on S, then on V minus U (which is forbidden). The original vertices surviving both replacements lie in U minus S. The first replacement adds at most e(S,U minus S) surviving endpoints, and the second at most c(U) endpoints. Hence

    k <= |Q intersect (U minus S)| + e(S,U minus S)+c(U).

The same argument for T gives (1) on addition, since
e(S,T minus S)+e(T,S minus T)=c(S)+c(T)-c(U)-e(S intersect T,V minus U).
This is an integer counting argument; no edge-disjointness hypothesis is needed. By taking complements, there is the dual intersection inequality for allowed S,T whose intersection is forbidden.

**Principal orientation theorem.** For any nonempty proper subset A of Q, set B=Q minus A and let lambda(A,B) be the minimum capacity of an A--B separating cut. Suppose 3 lambda<2k. On the lattice of ALL minimum A--B cuts, the allowed shore is determined by one vertex v(A): orient toward the shore containing v(A). This vertex may lie in Q, and there is no requirement that it be unique.

Proof: let the lattice consist of A-shores S containing A and disjoint B with c(S)=lambda. Submodularity and feasibility of S union T and S intersect T show both are minimum A--B cuts, so the lattice is closed under union and intersection. All cuts in it are cheap. For two forbidden A-shores, their Q traces are identical, so if their union were allowed, (1) would give 2k<=3 lambda, contradiction. Thus forbidden A-shores are closed under union. By complementation, allowed A-shores are closed under intersection. Let Fmax be union of all forbidden A-shores, and Amin intersection of all allowed A-shores. If both families are nonempty, both extrema lie in their corresponding families. Amin is not a subset of Fmax, since allowed shores are upward closed. Choose v in Amin minus Fmax; then v belongs to every allowed A-shore and no forbidden one. If all A-shores are allowed choose v in A; if all forbidden choose v in B. This handles disconnected mincut shores as well: the orientation and replacement arguments did not assume shore connectivity. QED.

In particular at even k=2r, every still-ambiguous cheap cut of capacity r splits Q into r+r, hence is a minimum cut for that partition by well-linkedness; and 3r<2k. All these orientations are described by at most binom(k,r)/2 vertices. At k=5, capacity-3 cuts are similarly handled whenever they are minimum cuts for the corresponding 2+3 partition. Nonminimum capacity-3 cuts and capacity-4 cuts remain. The strict 3lambda<2k condition is essential to the proof; equality is not claimed.

## 4. Uniform FPT parameter from the residual ambiguity graph

For a fixed candidate anchor X and k-set Q, define a residual cheap bond by ALL of:
* it splits X;
* both shores have at most its capacity c vertices of Q (hence c>=ceil(k/2), and it splits Q);
* it is not a minimum cut for its Q partition with 3c<2k.

For s>=0 restrict to residual bonds whose two shores exceed s vertices. Let J(X,Q,s) be their incompatibility graph (two splits adjacent iff all four shore intersections are nonempty). Let

    w(X,s) = max over Q subset V, |Q|=k of omega(J(X,Q,s)),
    p(D,k) = max over candidate X of min over s>=0 of (s+w(X,s)).

Empty clique/candidate max is zero. The max over Q may include non-well-linked Q; restricting to edge-well-linked sets is safe and improves the parameter.

**Theorem.** Ordinary scramble decision is uniformly FPT in k+p(D,k) for a supplied decomposition D of bag size <=k. In general test n<k and k=1 directly, then use constructive FPT treewidth testing: if tw>=k answer YES by the known tw<=sn inequality, otherwise obtain D of width <=k-1. Thus the same FPT bound applies with p measured on this computed decomposition (not an assertion that the minimum over arbitrary decompositions can be recognized in FPT).

Proof. For every candidate X, existentially choose Q of size k and one vertex v(A) for each unordered nontrivial partition A,B of the labeled Q (at most 2^(k-1)-1 markers). Force cheap cuts not splitting X toward X; force any shore containing >c vertices of Q toward that shore; for low minimum cuts orient toward v(A). Conflicting forced orientations are rejected. This exactly handles all nonresidual bonds for an order-k scramble by Sections 2--3. Enumerate small residual bonds by enumerating the small shores of *all* cheap bonds splitting X, before Q is chosen. Each such shore contains a vertex of X. A connected shore of size <=s and capacity <k has all its vertices of distinct-neighbor degree <=s+k-2. Spanning-tree walks of length <=2(s-1) from X in that degree-bounded induced graph enumerate every such shore. Hence their number is bounded by k times sum_{j=0}^{2(s-1)} max(1,s+k-2)^j (zero for s=0). Deduplicate and test complement connectivity/capacity; choose orientations for the small residual cuts by finitely many bits.

For a true scramble, retain the inclusion-maximal forbidden shores among the remaining large residual bonds. At every vertex, these members are pairwise intersecting and incomparable; their union in pairs is not V because the allowed complements intersect. Thus their splits form a clique of J(X,Q,s), and vertex congestion is <=w(X,s). Each forbidden bond shore is connected. In a tree decomposition of bag size <=k, any family of connected sets with congestion w can be colored with <=kw colors, with same-color regions disjoint. Indeed the support subtrees of bags have bag congestion <=kw; root the decomposition tree and greedily color supports by nondecreasing depth of their highest node. Earlier overlapping supports all contain the current highest node, so at most kw-1 earlier colors are forbidden. This is the coloring lemma of Agent 43's [colored-shore certificate](colored-shore-clique-fpt-agent43.md), now applied only to residual ambiguity.

Encode q=kw families of disjoint connected regions by monadic sets U_i of vertices and L_i of edge occurrences with endpoints in U_i, with regions the nonempty connected components of (U_i,L_i). Require coverage: every remaining large residual bond has a shore contained in some region. Require hitting: for every vertex set H of size <k there is a nonempty connected E disjoint H, meeting Q, meeting every forced and chosen-small allowed shore, and not contained in any region. Completeness follows from the actual scramble and its maximal forbidden residual shores. Soundness follows by taking all E obeying these restrictions: hitting >=k, no cheap bond separates two eggs (forced/small orientations or large coverage); hence order >=k. The extra direction through Q is sound, and required for the charge-based completeness.

All predicates are uniform MSO on the incidence graph (vertex and edge-occurrence sorts); this graph has bag size <=max(k,3). Cut cardinalities c<k are finite bounded counting formulas; Q can be k labeled existential vertices; the low-mincut test is a universal comparison with all vertex sets having the same Q trace and a cheaper cut. The v(A) are vertex variables, not set families. Small split shores can be represented by finitely many unary labels/explicitly enumerated vertex tuples; no width-raising marker edges are needed. Coverage quantifies individual cut shores and region components, never families of cuts. Formula length depends only on k+s+w; input graph size is polynomial. Constructive treewidth and uniform MSO model checking are the same standard ingredients as the existing colored-shore theorem.

Discover w(X,s) without a supplied bound: the MSO sentence exists Q of size k and W+1 pairwise incompatible large residual bonds relative to X,Q expresses w(X,s)>W. Test increasing budgets b=s+W until a false test. For each candidate X, the first budget is exactly min_s(s+w(X,s)). The number of candidates is linear in decomposition size, candidate adhesion capacities computed by 2^k assignments; all formula lengths and number of trials are FPT in k+p. No large cut list or orientation enumeration is used. QED.

## 5. Strict parameter comparison

The residual graph is a subgraph of the large cheap-bond incompatibility graph I_s in Agent 43's theorem, so p(D,k)<=min_s(s+omega(I_s)). Strict unbounded improvement is possible even before applying the charge and lattice pruning.

For fixed k>=4 take a k-vertex path with k parallel occurrences per edge, attach a unit cycle of length 4m at one endpoint v0. Use path bags of size 2 and a fan decomposition of the cycle with bags {v0,v_i,v_(i+1)} in a chain. All bags have size <k. Every decomposition edge on the cycle side (including its join to the path) has mu<=2, by assigning v0 to the side containing the core and isolating the other cycle segment. Thus eligible adhesions are singleton core vertices and no cheap bond splits them: p=0. The whole graph is YES (k singleton core eggs). On the cycle, m arcs of length 2m with start positions 0,...,m-1 yield pairwise crossing cheap bonds; put the core with v0. Both shores have at least 2m cycle vertices. Consequently min_s(s+omega(I_s))>=m. This example separates parameter values, not hardness; the core is easy for other existing algorithms as well.

## 6. Reproduction and limitations

[Exact adhesion checker](adhesion-check-agent45.py), Python 3 + NetworkX 3.6.1:
    python adhesion-check-agent45.py --atlas-max 7 --random 1000
    PASS graphs=1585 thresholds=9624 anchored_equivalence=5703
         eligible_anchors=5734 yes=1243 hitter_equivalence=1839
         empty_candidate_NO=3445
Seed 45012026; all connected simple atlas graphs up to seven vertices plus 1000 random weighted attempts (disconnected skipped). Exact component-witness CSP, integer cuts, and independently checked min-fill elimination decompositions. Hitter equivalence tested on order<=5 atlas graphs and random inputs.

[Exact mincut checker](mincut-orientation-check-agent45.py):
    python mincut-orientation-check-agent45.py --atlas-max 6 --random 100 --boundary
    PASS yes_graph_thresholds=413 feasible_hitters=8822
         principal_low_lattices=1577 minimum_shores=1650 boundary_lattices=909
Seed 45012027. Uses all cuts, not only bonds, checks actual feasible orientations and all minimum-shore memberships. The boundary sample had no incomparable equality-lattice triples, so it is NOT evidence for the equality case. Neither script implements a Courcelle solver or establishes novelty.

The main advance is the exact elimination of cuts outside eligible adhesions, all charge-forced low cuts, and all low terminal-mincut lattice orientations. The remaining proof obligation for k-only FPT is a bound/algorithm for the residual ambiguity (nonminimum low cuts and high-capacity cuts), or a different method. The above does not solve Q6.4 in full and does not rely on unverified arbitrary multi-terminal replacement. Independent persistent-identity review requested; external novelty not asserted.
