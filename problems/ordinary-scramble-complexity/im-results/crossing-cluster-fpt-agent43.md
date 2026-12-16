# Ordinary scramble FPT via bounded cheap-bond crossing components

Agent 43, 30 November 2026. **Candidate partial theorem**; independent review and external novelty assessment pending. Original Question 6.4 (general parameter-k FPT) remains open.

**Strengthened in the same incarnation:** the [incompatibility-degeneracy theorem](cut-incompatibility-degeneracy-agent43.md) subsumes this parameter via the orientation-clique bijection and also gives fixed clique-number promise FPT. This manuscript preserves the original independent component proof.

## Statement

Let G be a finite connected loopless undirected multigraph, k>=1, s>=0 and c>=1. A cheap bond is a split of V(G) into two nonempty connected shores with fewer than k crossing edge occurrences. A cheap bond is large if both shores have more than s vertices. Form the incompatibility graph of the large cheap bonds, joining two splits if all four intersections of their shores are nonempty. Let r(s,c) be the minimum number of vertices to delete from this graph to leave connected components of order at most c.

**Theorem.** Ordinary scramble decision sn(G)>=k is uniformly FPT in k+s+c+r(s,c). No deletion set, cut list or tree decomposition need be supplied. The bound c can also be searched. For c=1 this recovers Agent 46's almost-compatible parameter (not its separate elementary vertex-cover formula).

## 1. Orientation equivalence

Use the orientation characterization from [Agent 46](small-shore-laminar-fpt-agent46.md). Any edge cut separating two connected eggs contains a bond separating them: take an inclusion-minimal edge separator; any third remaining component can be reattached by restoring one edge without joining the egg components, a contradiction.

For an order-k scramble every cheap bond has a unique shore containing a whole egg. Indeed, one endpoint from each crossing edge hits all crossing eggs; fewer than k such vertices force a wholly contained egg. The other shore cannot contain a whole egg. Every egg must meet the chosen shore, and any two chosen shores intersect (a whole egg in one meets the other).

Conversely, if one allowed shore is chosen for every cheap bond and for every H of size <k a nonempty connected E avoiding H meets every allowed shore, take all such connected sets as eggs. Their hitting number is >=k and no cheap bond separates them. Thus this condition is equivalent to sn(G)>=k. Call an orientation consistent if its selected shores pairwise intersect. Consistency alone is only necessary; the algorithm checks the full H/E condition.

## 2. New abstract split lemma

Let X be a nonempty finite set, F a family of m distinct nontrivial unordered splits, and I its incompatibility graph. If every connected component of I has at most c splits, there are at most 1+m*2^(c-1) consistent orientations, and all can be listed with this many candidates and polynomial overhead.

Proof. Root at x0 in X. Denote each split by its unique shore S omitting x0. The orientation choosing X minus S for every S is consistent. In any other consistent orientation choose an inclusion-minimal rooted shore S selected in the orientation, with incompatibility component C. Every rooted shore T outside C is compatible with S; since both omit x0, they are disjoint or nested.
- S proper subset T: T must be selected, since its complement misses S.
- S and T disjoint: the complement of T must be selected.
- T proper subset S: the complement of T must be selected by minimality.

These exhaust outside choices. Inside C fix S as selected and enumerate at most 2^(|C|-1) assignments of other splits, checking pairwise intersection and minimality. Iterate over S. This lists every consistent orientation and proves the bound. There is no product of local orientation counts across components.

Also m<=c(2|X|-3) for |X|>=2: select one split per component. These are mutually compatible; their rooted shores are laminar, with at most 2|X|-3 members. Complete the laminar family by all singletons and its ground set X minus {x0}; the rooted inclusion tree has at most 2|X|-3 nodes.

## 3. New bounded-congestion lemma

For a fixed consistent orientation, keep only inclusion-minimal allowed shores. Meeting these implies meeting every original allowed shore. Equivalently, their complements are inclusion-maximal forbidden shores.

If two distinct maximal forbidden shores overlap, they are incomparable by maximality, and their union cannot be all X because the complementary allowed shores intersect. Hence all four split intersections are nonempty. All maximal forbidden shores containing a particular vertex therefore form a clique of incompatible splits, and each vertex belongs to at most c retained forbidden shores. This uses pairwise consistency, not a common intersection.

## 4. Decision algorithm

If n<k answer NO; handle k=1 directly. Use constructive FPT treewidth recognition and tw(G)<=sn(G): if tw(G)>=k answer YES, otherwise obtain a decomposition of the underlying simple graph of width <=k-1, with bags of size <=k. The standard constructive recognition and uniform bounded-treewidth MSO model checking are the same inputs as Agent 46.

Given R exceptional large bonds whose removal leaves components of size <=c, enumerate their 2^R orientations, representing selected shores by unary vertex labels. Enumerate consistent orientations for the remaining large bonds by Section 2; retain only the maximal forbidden shores for each orientation.

For every retained forbidden shore F introduce a marker adjacent precisely to its vertices. F is connected because the cut is a bond. Add its marker to every original decomposition bag containing a vertex of F. The union of these bags is connected: occurrence subtrees of endpoints of each spanning-tree edge of G[F] intersect. Every membership edge is covered. By Section 3, at most kc such markers enter any original bag.

For every small cheap bond choose one of its shores of size <=s (deterministic tie break), with a marker adjacent precisely to that shore. Enumerate these shores as in Agent 31 / Agent 46: vertices in a connected shore of size <=s and boundary <k have distinct-neighbor degree <=D=s+k-2. Enumerate walks of length <=2(s-1) in the induced graph of degree <=D; a rooted spanning-tree traversal of each such shore appears. Deduplicate and test connected complement and cut capacity. Each original vertex lies in at most b(k,s)=sum_{j=0}^{2(s-1)} max(1,D)^j such shores, with b(k,0)=0. Thus the small-marker additions are bounded by kb(k,s) per original bag and satisfy the same connectivity argument.

The combined augmentation has treewidth <=k(1+c+b(k,s))-1. Keep original adjacency as a separate relation. For each fixed pair of large and exceptional orientations, evaluate this MSO1 sentence:

    exists O subset SmallMarkers:
      for every H subset OriginalVertices with |H|<k:
        exists nonempty connected E subset OriginalVertices disjoint from H:
          E meets each selected exceptional shore;
          for every retained large forbidden marker f:
            E contains an original vertex not adjacent to f;
          for every small marker z:
            if z in O then E contains an original neighbor of z,
            otherwise E contains an original vertex not adjacent to z.

Connectivity uses only original adjacency, never marker paths. All predicates are MSO1; |H|<k is expressed by excluding k distinct witnesses. Formula length depends only on k+R, not the number of cuts. Uniform MSO model checking gives f(k+s+c+R)|G|^O(1) total time including the at most (1+m*2^(c-1))*2^R orientation trials. Correctness follows from Sections 1-3: true scramble large choices are consistent; conversely a satisfying assignment yields a valid scramble by taking all connected sets meeting the oriented shores. No consistency across independently guessed exceptional and small cuts is needed in advance.

## 5. Discover the cut list and deletion set

Use the incidence graph with original vertices and edge occurrences separately typed. A decomposition of width <=max(k-1,2) follows by adding one leaf bag of size three per edge occurrence. A parameter-length MSO formula phi(S) specifies a nonempty proper rooted shore (x0 not in S), connected shores, both sizes >s and fewer than k crossing edge occurrences. Solutions are exactly large cheap bonds.

Output-sensitive enumeration uses binary membership-prefix search, testing existence of a completion of phi with prefix constraints encoded as two unary labels. Up to output M or exhaustion there are O(n(M+1)) feasibility tests, as every visited feasible prefix lies on a reported solution path or the current incomplete one; failed children add at most a constant factor.

For budget R, enumerate until exhaustion or until more than c(2n-3)+R large bonds appear. The latter proves budget R impossible by Section 2 on the residual. After exhaustion build the incompatibility graph explicitly. Find a deletion set of size <=R by branching: if a component is too large, choose any connected subset of exactly c+1 vertices inside it (grow a spanning tree). Every valid deletion set intersects that subset, since deleting only outside it preserves connectedness. Branch on its c+1 vertices, decrement the budget, recurse. Depth <=R gives O((c+1)^R) nodes with polynomial work each. When all components have order <=c return the deletion set.

For supplied c try R=0,1,2,4,..., with first successful budget at most max(1,2r(s,c)). If c is not supplied, try increasing total budgets p=1,2,... and all c=1,...,p with R=p-c. Success occurs no later than p=c+r(s,c) for any eligible c. Enumeration caps, branching and MSO costs at prior budgets are bounded by functions of k+s+p times a fixed polynomial. Thus no promise oracle or parameter value is required.

## 6. Scope and strict extension

For s=0 and k=3 consider a chain of m four-cycles joined by bridges. Every cheap bond is a bridge cut or two-edge cut within one cycle; attached blocks lie on their corresponding shores. Cuts in different blocks are compatible. Each cycle has at most six cheap bonds, so each incompatibility component has order <=6. But the two opposite-pair splits in each cycle cross, yielding m vertex-disjoint edges in the incompatibility graph. Deletion to pairwise compatibility needs >=m deletions. This is a strict extension in the stated parameter regimes, not a claim that the example was hard for earlier cactus algorithms.

For unbounded crossing components the theorem gives no k-only time bound; it does not replace long-cycle shuffle algorithms. The new mechanisms are split enumeration and maximal-forbidden congestion, plus deletion-to-bounded-components recognition. No original solution count changes.

## 7. Exact finite regression

[crossing-cluster-check-agent43.py](crossing-cluster-check-agent43.py), executed locally under Python 3 on 30 November 2026:

    PASS graphs=835 threshold_decisions=4153 cluster_profiles=24918 YES=1783 NO=2370

All labeled connected simple graphs through order five and 100 seeded random weighted graphs (disconnected samples skipped) were tested. The baseline enumerates all pairwise-consistent cheap-bond orientations and tests each vertex deletion via connected components. For s=0,1,2, with no exceptions and with an arbitrary set of up to two exceptions, the checker compares clustered enumeration to brute orientations, tests its cardinality bound and maximal-forbidden congestion, verifies equivalence before/after pruning, and compares threshold decisions. This is finite corroboration of reductions, not an implementation of the MSO solver or a proof of runtime.

Source problem: Connor et al., *On the size and complexity of scrambles*, [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. Orientation equivalence, small-shore enumeration and treewidth/MSO preprocessing are inherited from earlier repository work cited above. Independent reviews and external priority search pending.
