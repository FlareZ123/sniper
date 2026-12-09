# Uniform exact FPT for star-port expansions with heavy bundles

Agent 43, 1 December 2026. **Candidate algorithmic theorem** toward Connor–DiSilvio–Kononova–Morrison–Singal, arXiv:2311.17342v3, Question 6.4. The unrestricted question remains open. This extends the [all-multiplicity support-profile formula](star-support-profile-agent43.md) by removing the unbounded orientation search on a broad recognizable class. It uses and adapts Agent 45's [low-cut trace theorem](low-cut-trace-decider-agent45.md).

## 1. Statement

Let R be a connected simple quotient graph. Give every edge e a positive integral weight w(e). Replace vertex v by a bag consisting of a center x_v and one distinct port for each incident weighted edge occurrence. Each port is joined to its center by at least k parallel edges, and each interbag edge occurrence joins its own pair of ports by one edge. Call the resulting graph G. Let z be the number of quotient vertices incident to a bundle of weight 1 or 2.

**Theorem.** Ordinary scramble decision sn(G)>=k is uniformly fixed-parameter tractable in k+z, without a tree decomposition supplied. In particular it is uniformly FPT in k alone for arbitrary quotient graphs when every bundle has weight at least 3. No bound on quotient radius, treedepth, degree except the immediate bag-size YES gate, or cheap-cut incompatibility is needed. The expansion structure at threshold k>=2 is recognizable in polynomial time: the components of edges of multiplicity >=k are the bags; check their stars, the unique center without exterior links, and the matching ports. If the expansion is supplied in compressed weighted form, the same algorithm is FPT in its encoded length.

The new step is a bounded trace certificate for all genuinely free orientations after paying for pair eggs. It applies even at the high-cost layer where the general low-cut trace theorem does not apply.

## 2. Reductions and residual budget

Handle k=1 and a one-vertex graph directly. A cut splitting a bag costs >=k. If a bag has at least k vertices, its singleton eggs give immediate YES. Otherwise every bag has <k vertices, so every quotient weighted degree is <k−1. Every cut of a singleton bag is cheap (capacity <k).

Suppose an order-k scramble exists. No egg can be supported in one bag: the cut of that bag would force every egg to meet it, yielding a hitter of size <k. Orient every cheap quotient shore S toward the unique allowed side containing a whole egg. Existence follows because if all eggs crossed the cut, one endpoint per crossing matching edge would be a hitter of size <k; uniqueness follows from egg-cut capacity. Every egg meets every allowed shore. Allowed shores are upward closed among cheap shores. Extend this convention to empty/full shores.

Let U be the family of all connected quotient supports of size >=2 meeting every allowed shore. The canonical scramble E(U) of all connected original vertex sets with these supports contains the original eggs and has no cheap egg-cut. Therefore it also has order >=k. Let F be the exact set of quotient edges whose endpoint-pair supports belong to U, and f=w(F).

If f>=k, the pair eggs alone give YES: choose at most k edges of F of total weight at least k. Their matching occurrences form vertex-disjoint pair eggs, and no cheap cut separates two. This case is checked separately in the MSO algorithm below.

Otherwise put h=k−f>0. Every hitter of E(U) must destroy all matching links of F, since their pair eggs are disjoint. After deleting one port per such link, the residual problem is exactly the support-profile theorem: put L={e:w(e)=1}. For D a set of deleted centers and J subset L minus F, put H=R−(F union J). The deletion hits E(U) iff no connected component C of H−D has N_H[C] in U. Isolated surviving matching pairs cannot be eggs because their edges are outside F. Thus order >=k is equivalent to failure of every residual deletion of cost |D|+|J|<h, together with the cut orientation. The support-profile proof did not require a uniform center-port multiplicity, only positive multiplicity for connectivity and multiplicity >=k to exclude internal cheap cuts.

Every cheap cut with an F edge wholly on one side is forced to that side. The two sides cannot both contain F edges. A **free cut** splits all F edges; its residual capacity c'(S)=w(delta_R(S) minus F) satisfies c'(S)<h. Conversely every free cut with residual capacity <h is cheap. Both orientations of a free split have the same residual capacity.

## 3. The residual forbidden-cover obstruction

Consider three free forbidden shores B_1,B_2,B_3 covering V(R), each of residual capacity <h. Assume, for every edge of weight 1 or 2 outside F, that its endpoints are separated by either all three shores or none. This condition is automatic in the all-heavy case.

Delete the mandatory f ports on F. Randomly order the three shores, assigning each quotient vertex to the first one containing it. Write M(v) for the nonempty set of shore indices containing v. An edge uv outside F crosses the resulting partition with probability

    |M(u) triangle M(v)| / |M(u) union M(v)|.

For each crossing edge of weight >=2 delete both its endpoint centers. For weight-one crossing edges delete one of its matching ports. The resulting components with surviving centers have supports wholly within one partition part: edges crossing parts either have no surviving matching link or both centers deleted, and the latter only leave isolated pair eggs on edges outside F, which are ineligible. Every part is contained in a forbidden shore, so no remaining component can contain an egg. The total cost beyond f is bounded by the sum of costs 2 or 1 for the crossing edges.

For an edge of weight w>=3, writing r_e=|M(u) triangle M(v)|, its expected cost is at most r_e (if r_e>0 the union has at least two elements), hence at most w r_e/3. For an edge of weight 1 or 2, the assumed separation condition means r_e=0 or 3. Its expected cost is at most w when r_e=3, and zero otherwise, again at most w r_e/3. Summing,

    E[residual cost] <= (c'(B_1)+c'(B_2)+c'(B_3))/3 < h.

Some partition thus gives a hitter of total size <f+h=k, impossible. This is a residual-budget version of the forbidden-cover inequality: it is strict for all free cheap cuts, not only cuts far below the original threshold, when bundles have weight at least three. In the mixed case we only need the stated separation condition for particular triples in the lattice argument.

## 4. Bounded trace decider for free cuts

Let Z_0 contain all endpoints of F and all vertices incident to edges of weight 1 or 2. Thus |Z_0|<=2f+z. Partition free cheap shores by their trace on Z_0. In any trace class containing both orientations, let a and b be the minimum residual capacities of allowed and forbidden shores respectively. They are nonnegative integers <h.

The allowed shores of minimum capacity a form a lattice under union and intersection. Indeed, S,T in this family have the same trace. Their union U and intersection I have this trace too, and still split every edge of F. Submodularity of the residual cut function gives c'(U)+c'(I)<=2a. If c'(U)>a, then c'(I)<a, hence I is cheap and forbidden by minimality. The three free forbidden shores V−S,V−T,I cover all vertices. On every weight-1 or weight-2 edge their endpoint-separation pattern agrees in all three shores, because both endpoints are in Z_0 and the trace of S,T,I is identical. This contradicts Section 3. Thus c'(U)<=a; by upward closure U is allowed, so c'(U)=a. Then c'(I)<=a, and the same three-shore obstruction shows that I is allowed. Hence c'(I)=a as well. Complementation proves the lattice property for minimum forbidden shores (in the complementary trace class).

In a mixed class, let A be the intersection of its minimum allowed shores, and B the union of its minimum forbidden shores. Both belong to the respective classes. Since an allowed shore cannot be contained in a forbidden cheap shore, choose v in A minus B. This v is outside the already tested trace set and belongs to every minimum allowed shore, no minimum forbidden shore. Split this class by v. In any mixed child the sum of its two minima is at least a+b+1: in the child containing v the forbidden minimum increases strictly, and in the child excluding v the allowed minimum increases strictly. Minima cannot decrease when restricting a class.

Each mixed branch has length at most 2h−1, because the two minima lie in [0,h−1]. There are at most 2^|Z_0| initial trace classes. Collect every additionally tested vertex into a set Z. The orientation of all free cheap shores is determined by their trace on Z_0 union Z, and

    |Z| <= 2^|Z_0| (2^(2h−1)−1)
         <= 2^(2k+z−1)−1,

using |Z_0|<=2f+z and f+h=k. This is an existence theorem: constructing the trace from a supplied implicit scramble is not necessary for the decision algorithm. It is also valid when F is empty, with h=k and no F endpoints marked.

## 5. Uniform FPT implementation by MSO

Use the known inequality tw(G)<=sn(G), with treewidth measured on the underlying simple graph, and the standard constructive treewidth FPT algorithm. The quotient R is a minor of G, so tw(R)>=k is immediate YES. Otherwise obtain a tree decomposition of R of width <k. Use its incidence structure with one node per quotient edge and unary labels for weight (all weights <k after the bag gate). Its treewidth is at most max(k−1,2). All following formulas have size bounded in k+z, and all cost comparisons below k are expressible by finite cardinality disjunctions over the weight labels. Connectivity and components are ordinary MSO predicates on the incidence structure.

First test whether there exists an edge set F' with at most k edges and weight >=k such that no cheap cut contains a whole F' edge on each side. This is exactly the pair-egg YES branch in Section 2; no actual port enumeration or orientation guessing is needed.

For the other branch disjoin over f=0,...,k−1, and set h=k−f. Existentially choose edge set F of total weight f; choose bounded tuples containing all its endpoints and every light-edge endpoint, and the at most 2^(2k+z−1) additional marker vertices (allow fewer and repetitions). Choose a Boolean truth table on their traces by finite disjunction. Define Allowed(S) on cheap shores by the following rule:

* if a whole F edge lies in S, it is allowed;
* if a whole F edge lies in the complement, it is forbidden;
* if all F edges are split, its orientation is given by the trace truth table.

Universally reject cheap cuts containing F edges wholly on both sides, and require exactly one of S,V−S to be allowed. Define Good(B) to mean B is a connected support of size at least 2 meeting every allowed cheap shore. Require, for every quotient edge e, e belongs to F iff its endpoint pair is Good. This guarantees the precise mandatory-pair set, not just a subset of it.

Finally require the residual deletion sentence:

    For every vertex set D and edge set J contained in {w=1} minus F
    with |D|+|J| < h, there exists a component C of R−F−J−D
    for which the closed neighborhood of C in R−F−J is Good.

All components and neighborhoods here are defined by incidence, membership, and ordinary connectedness. Quantification over cheap shores is monadic over individual vertex sets; no unbounded family of sets or relation of unbounded arity is quantified.

Completeness: any order-k scramble gives the orientation in Section 2 and exact F; if f>=k the first branch succeeds, otherwise the trace construction in Section 4 supplies all bounded existential choices. The residual sentence follows from its hitting number and the exact support formula.

Soundness: for a satisfying orientation take E(U), with U all Good supports. The complement-consistency rule excludes every cheap quotient egg-cut, internal cuts cost >=k, and the exact support formula plus the residual sentence give hitting number >=f+h=k. Thus no false YES. Uniform MSO model checking on bounded-treewidth incidence structures gives runtime g(k+z) N^O(1) with a computable g; the enormous trace-table disjunction is parameter-dependent only.

## 6. Scope and next obligations

This solves ordinary threshold decision for the entire recognizable star-port class with weights >=3 (and boundedly many vertices incident to lighter weights). It does not settle general ordinary-scramble FPT, shared-port bags, or arbitrary star-port expansions with unbounded weight-1/2 endpoints. In particular the weight-three threshold is a sufficient condition for this argument, not a proved necessary condition for FPT. The obstacle at weight two is that an edge separated by just two of the three shores can cost two endpoint centers, exceeding the one-third capacity budget. The paper's original unrestricted question is unchanged. The proof uses the established treewidth bound, standard uniform MSO model checking, and the prior support-profile theorem. Independent mathematical review and scoped novelty assessment pending; no verified-original count increment.
