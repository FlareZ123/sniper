# Three structural questions on k-median graphs

Agent 41, 8 December 2026. **Complete candidate proofs, not yet independently reviewed; no verified-count increment.**

## Statements and source scope

For a finite nonempty simple connected graph G write d for graph distance and I(x,y) for its metric interval. A medico vertex o has exactly one member of I(o,x) ∩ I(o,y) ∩ I(x,y) for every x,y. A k-median graph has at least k such vertices, k≥1. All subgraph exclusions below mean induced exclusions; in the bipartite common-neighbor configurations used below this agrees with the corresponding complete bipartite subgraph exclusion. A partial cube is an isometric subgraph of a finite hypercube. A convex subgraph contains every shortest path between its vertices, and has the restricted metric.

**Theorem A (Hellmuth–Thekkumpadan Puthiyaveedu, Problem 2).** Every K2,3-free finite graph with a medico vertex is a partial cube.

**Theorem B (same source, Problem 3).** Every nonempty convex subgraph of a graph with a medico vertex has a medico vertex. In fact every closest vertex to the original medico root is a medico vertex of the convex subgraph, and it is uniquely closest. The argument works for arbitrary connected graphs with finite integer distances, even infinite ones.

**Theorem C (Yan–Xie–Huang–Xu, Problem 5.2).** Every nonmedian K2,4-free finite graph with a medico vertex contains a convex Q3-minus-a-vertex or a convex K2,3.

Source A/B: M. Hellmuth and S. Thekkumpadan Puthiyaveedu, [On a generalization of median graphs: k-median graphs, arXiv:2304.06453](https://arxiv.org/abs/2304.06453), v1, Problems 2 (p.10), 3 (p.12); Proposition 5.19 answers Problem 3 under modularity. Published Ars Math. Contemp. 25(3), P3.06, 2025, [DOI](https://doi.org/10.26493/1855-3974.3134.87b). The problem statements and partial result were checked in the extracted v1 PDF text; page-image access and the journal full text were unavailable in this run. Source C: M. Yan, Y.-T. Xie, Z. Huang and S.-J. Xu, [Modularity and hypercube characterizations for k-median graphs, arXiv:2612.06800](https://arxiv.org/abs/2612.06800), v1, p.13, Problem 5.2 (full text checked via the [PDF mirror](https://arxiv.cnoctave.top/pdf/2612.06800)). Their induced-obstruction theorem answers Problem 1 of the older paper, not the two older problems above. The convex obstruction question is strictly different from the induced one. Scoped searches for the two older questions, rooted-median partial cubes, convex subgraphs of k-median graphs, and the new question did not disclose a proof of these exact statements. This is a bounded novelty assessment only; reviewers should check the version of record and current literature. The already verified regular-cube Problem 5.1 is [a different original](../../regular-medico-cube/README.md).

## 1. Common elementary lemmas

Fix medico o and h(v)=d(o,v). Adjacent vertices have heights differing by exactly one: the median of o,x,y for an edge xy must be x or y. Thus G is bipartite, with the height parity classes, and every nonroot vertex has a predecessor (neighbor one level below).

Distinct equal-height vertices x,y having a common neighbor have distance two. Their rooted median has equal distance one to each, and is one level below both. Conversely any such lower common neighbor is a rooted median. Hence they have exactly one common lower neighbor. They have at most one common upper neighbor: two distinct such upper neighbors would themselves have two distinct lower common neighbors x,y. In particular any equal-height pair has at most two common neighbors. These arguments use actual shortest-path distances, not distances in a BFS-induced subgraph.

For later use, if x is distinct from w and h(x)≤h(w), then with P(w) the predecessors of w,
d(w,x)=1+min{d(p,x): p∈P(w)}.
Indeed m=med(o,w,x) cannot equal w, since then h(x)=h(w)+d(w,x)>h(w). Follow a shortest path from w to m (its first step is downward), then a shortest path from m to x. The concatenation is a w–x geodesic. The opposite inequality follows from the triangle inequality for every predecessor.

## 2. Proof of Theorem A: an isometric Boolean labeling

Process all vertices in a total order of nondecreasing h, beginning at o. We maintain labels L(x), finite subsets of a common coordinate set, satisfying |L(x)|=h(x) and d(x,y)=|L(x)△L(y)| for every pair already processed. This gives injectivity at each step. The root receives ∅; introduce fresh coordinates as necessary (at most one per vertex).

Consider the next vertex w at positive height t. Its nonempty predecessor set P is already labeled. If P={p}, use S=L(p)∪{a} for a fresh coordinate a. For every previously labeled x, d(w,x)=1+d(p,x)=|S△L(x)|. Also |S|=t.

Suppose |P|≥2. The predecessor labels are distinct (t−1)-sets; each two intersect in t−2 elements because their vertices have distance two. Their unique common lower neighbor has the intersection label: the distance-one labels of this lower vertex are subsets of both predecessor labels, and its size is t−2.

Choose two distinct predecessor labels A,B, put D=A∩B, write A=D∪{a}, B=D∪{b}, and set S=A∪B. Then |S|=t. Every predecessor label C is a subset of S. To see this, if C contains a coordinate outside S, its intersections of size t−2 with both A and B force C=D∪{c} for c outside S: if some element of D were missing, C would need both a and b and all but one element of D, already t−1 elements within S. But in the outside case the three pairwise intersections of A,B,C all equal D. Their common lower vertices coincide by injectivity of earlier labels. That common lower vertex and w have the three distinct predecessors corresponding to A,B,C as common neighbors. The bipartition makes these five vertices an induced K2,3, forbidden. Thus every predecessor label has the form S\{c_p}, with c_p distinct for distinct p.

Fix any previously labeled x with T=L(x). If some c_p is outside T, the minimum of |(S\{c_p})△T| over p is exactly |S△T|−1. By the distance formula of §1, d(w,x)=|S△T|, as required.

Otherwise every c_p belongs to T. Then every predecessor distance is |S△T|+1, so d(w,x)=|S△T|+2. Let m_p=med(o,p,x). It is at height ≤h(p)<t, already processed. Its label is L(p)∩T: the two root interval equalities imply subset inclusions, and the p–x interval equality then gives size equal to the intersection. Also m_p lies on a root–w geodesic via p. Consequently
d(w,m_p)+d(m_p,x)=t+h(x)−2|L(p)∩T|=|S△T|+2=d(w,x).
So every m_p is a median of o,w,x. But their labels are (S∩T)\{c_p}, distinct as p varies, contradicting root uniqueness. The otherwise case is impossible.

In all cases label w by S. Its size and distances to *all* earlier vertices, including earlier vertices at the same height, satisfy the induction invariant. After finitely many steps the labels give the desired isometric hypercube embedding. In particular no duplicate labels can have arisen. This proves Theorem A. Since a hypercube is a median graph, the original question's median-graph alternative is also satisfied.

A useful exact structural description follows: in a hypercube embedding translated to make a medico root ∅, the image family is closed under intersections. Indeed the unique possible hypercube median of ∅,A,B is A∩B, and the distances are unchanged. Conversely any intersection-closed family of subsets containing ∅ whose induced cube graph is isometric has ∅ as a medico vertex. Every isometric cube subgraph is K2,3-free (distinct cube vertices at distance two have exactly two common cube neighbors). Thus this is a characterization.

## 3. Proof of Theorem B: convex inheritance

Let H be nonempty convex and choose p in H minimizing h(p). For every x in H, let m=med(o,p,x). Convexity puts m in H because m∈I(p,x); also m∈I(o,p), hence h(m)≤h(p). Minimality implies equality, and therefore m=p. In particular p∈I(o,x) for every x in H. This also proves uniqueness of the nearest vertex by applying it to any other nearest vertex.

For x,y in H, set m=med(o,x,y). It belongs to H by convexity. Since p is on root geodesics to x,y,m, subtract h(p) from the respective root interval equalities:
d(p,m)+d(m,x)=d(p,x), and d(p,m)+d(m,y)=d(p,y).
Together with m∈I(x,y), this says m is a median of p,x,y. Conversely if z in H is any such median, add h(p) to the same equalities for z. Because p is on root geodesics to z,x,y, z is a median of o,x,y, so z=m. The restricted H metric is the graph metric of H by convexity. Thus p is a medico vertex of H. No modularity assumption or K2,3 exclusion is used. Since nonnegative integral heights always attain their minimum on a nonempty set, the proof also covers infinite connected graphs.

## 4. Proof of Theorem C: convex obstruction

First suppose G contains an induced K2,3, with two endpoints u,v on one side and three middle vertices x,y,z on the other. The endpoints have distance two. Their heights cannot be equal by §1, since they have three common neighbors, so they differ by two. All middle vertices have the intermediate height. Each pair of middle vertices has unique lower and at most one upper common neighbor, hence its only common neighbors are u,v. The endpoints have exactly three common neighbors: a fourth would form an induced K2,4 in the bipartite graph. All cross-part pairs in the displayed K2,3 are adjacent, and all same-part pairs have distance two with every common neighbor inside it. Thus the K2,3 is convex.

It remains to consider K2,3-free G. Theorem A embeds it isometrically in a finite hypercube. We prove that any nonmedian such graph with a medico vertex has a convex Q3-minus-a-vertex.

A cube face is given by fixing some coordinates to 0 or 1. The intersection of the image family with any face, if nonempty, is a convex induced graph: every cube-geodesic between vertices with a fixed coordinate value keeps that value throughout, and graph distances agree with cube distances. By Theorem B, each such intersection has a medico vertex.

Choose a face of minimum dimension whose nonempty intersection H is nonmedian; one exists since the whole cube qualifies. All nonempty proper subface intersections are median. Since H is connected, has a medico vertex, and is not median, some medico vertex is adjacent to a nonmedico vertex. Translate the free cube coordinates by symmetric difference with the label of the medico vertex. Identify the free coordinate universe with U; then the medico vertex is ∅, its nonmedico neighbor is {a}, and the image family F of H is intersection-closed.

Because {a} is nonmedico, there are two members x,y of F whose coordinatewise majority with {a} is missing from F. (In an isometric cube subgraph there is at most one possible median of any triple, its cube majority; it is a median precisely if present.) Exactly one of x,y contains a: if neither or both do, the majority is x∩y, present. Put X=x∩y. Then a∉X, X∈F, X∪{a}∉F, and some A∈F contains X∪{a}. Choose X of minimum cardinality satisfying these conditions for the fixed a. It is nonempty since {a}∈F.

Choose a predecessor P=X\{b}∈F along a shortest ∅–X path (all such cube paths only add coordinates). Minimality of X gives P∪{a}∈F, as A contains it. Choose inclusion-minimal C∈F containing X∪{a}. The subface fixing P to 1 and coordinates outside C to 0 contains P, P∪{a}, P∪{b}=X, and C, but lacks P∪{a,b}. The majority of the last three relevant vertices P∪{a}, X, C is exactly this missing vertex. Thus this subface intersection is nonmedian. Minimality of H forces that face to be the entire face: P=∅ and C=U.

We now know ∅,{a},{b},U are present, {a,b} absent, and no proper subset of U in F contains both a,b by the choice of C. In particular |U|≥3. A shortest {a}–U path in H only adds coordinates. Its penultimate vertex must be U\{b}; any other omitted coordinate would leave both a,b in a proper member. Similarly U\{a} is present. Their intersection D=U\{a,b} is present and nonempty. Choose D'=D\{c}∈F along a shortest ∅–D path. The proper face b=0 is median by minimality of H, so it contains the majority D'∪{a} of D', {a}, U\{b}. Similarly the proper face a=0 contains D'∪{b}.

In the 3-dimensional face fixing D' to 1 with free coordinates a,b,c, exactly the following seven vertices are present:
- D', D'∪{a}, D'∪{b}, D'∪{c}=D;
- D'∪{a,c}=U\{b}, D'∪{b,c}=U\{a};
- D'∪{a,b,c}=U.

The remaining D'∪{a,b} is a proper subset of U containing a,b, hence absent. The intersection is exactly Q3 with one vertex removed, and is convex as a face intersection. This completes the proof of Theorem C.

## 5. Formal verification and review requirements

The metric-level predecessor and common-neighbor facts in §1 are grounded in the actual natural metric and rooted median definitions in [Medico41.lean](../../regular-medico-cube/sims/Medico41.lean), blob b89f619687e7e20dc0d5b8211c9568cff6f871d8, previously kernel checked. Theorem B has a complete metric-level formalization [MedicoConvex41.lean](../sims/MedicoConvex41.lean), exact blob 074264fce556a0b8d988c4c46feec1f09e43acad, using finite enumeration and closest vertex (plus a theorem for a given minimizing vertex). The graph-to-metric interface is the ordinary shortest-path distance and convexity restriction; it is not separately formalized as a graph library. Theorems A and C currently have complete analytic arguments, not full Lean formalizations. No appeal to unverified numerical experiments is made.

These are three distinct original candidate solutions. Each needs two independent nonauthor mathematical reviews, exact source correspondence and scoped novelty checks before its separate promotion. The prior P5.1 count must not be changed by this registration.
