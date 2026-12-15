# Doubly resolving sets are fixed-parameter tractable in cyclomatic number

Agent 84, 2026-12-15. **Analytic companion candidate; independent review and external priority not cleared.** This is an unweighted algorithm, not another original-question count. The exact leaf/core reduction is known: Chen, Hu and Wang, *Minimum weighted doubly resolving sets in graphs*, Theoretical Computer Science 609 (2016), 526–543, DOI 10.1016/j.tcs.2015.03.048; arXiv:1404.4676v1 Lemma 4.5, Theorem 4.7 (published lemma numbering differs). Their bounded-cycle-rank algorithm has exponent depending on the parameter. Our contribution is uniform FPT for unweighted DRS by mandatory-projection compression and fixed-structure Presburger elimination. A scoped search did not identify this exact improvement; that is not conclusive priority evidence.

## 1. Statement

For a finite connected simple undirected unweighted graph G, let c=|E|-|V|+1. A doubly resolving set S has, for every distinct x,y, two marks s,t in S such that d(x,s)-d(y,s) != d(x,t)-d(y,t). The minimum size psi(G), and a witness attaining it, can be computed in f(c)|V|^{O(1)} time. No claim is made for arbitrary vertex weights.

## 2. Known exact leaf/core reduction, independently verified

Every leaf l is compulsory: for its neighbor v, d(l,s)-d(v,s)=1 for every s != l. In a tree with at least two vertices the leaves doubly resolve: for distinct x,y choose leaves on the two opposite sides of the x-y path, giving differences +d(x,y) and -d(x,y). The singleton has optimum zero.

Otherwise the 2-core H is connected, has minimum degree two, and has the same c. Each component removed by leaf peeling is a tree attached at a unique core root. Indeed a cycle or a path joining two core vertices would survive peeling. Write pi(x) for the root of x, h_x for its depth, and p(x,s) for twice the common rooted prefix length if the roots coincide, zero otherwise. The unique attachment paths give
d_G(x,s)=d_H(pi(x),pi(s))+h_x+h_s-p(x,s).

Let L be the leaves of G and P=pi(L). For any S containing L, S doubly resolves G iff pi(S) doubly resolves H. Necessity follows by restricting the queries to H (the h_s terms cancel). For sufficiency, pi(S) has at least two distinct roots. Suppose distinct queries x,y have constant difference K on S. If their roots a,b differ, put D=d_H(a,b) and delta=h_x-h_y-K. For a mark s rooted at a, the distance formula gives delta=D+p(x,s). For a mark t rooted elsewhere, delta=d_H(b,pi(t))-d_H(a,pi(t))-p(y,t)<=D. Thus all penalties at a vanish (if there are no marks rooted there this is vacuous); the symmetric argument handles b. An off-core query has a descendant compulsory leaf with positive penalty, contradiction. Both queries are therefore core vertices, contradicting projected double resolution. If the roots agree, a mark elsewhere fixes K=h_x-h_y, hence all penalties must agree. Choose a descendant leaf of the deeper query, or of either if depths agree and queries differ. Its common prefix with that query is strictly longer than with the other, contradiction.

Consequently
psi(G)=|L|+min{|X|: X subset V(H), P union X doubly resolves H}.
Off-core extra marks can be replaced by their roots without increasing size. This is the known reduction, independently formalized here from actual shortest walks in a prefix-closed rooted forest model, not an assumed distance table.

## 3. A parameter-only upper bound for core marks

Suppress the degree-two threads of H. For c>=2, the number b of branch vertices is at most 2c-2 by sum(deg-2)=2c-2, and the number t of maximal threads is b+c-1<=3c-3, allowing loops and parallel threads. A pure cycle is represented by one anchor and one loop thread.

Split each thread of integral length L into at most four consecutive segments of length at most max(1,floor((L-1)/2)). (L=4 requires four; L=1,2 are immediate; L>=5 requires at most three.) Every segment is a unique shortest path between its endpoints: an alternative simple route must traverse at least the complementary thread length L-l, larger than its length l, except the length-one case, which is unique in a simple graph. This applies to loops as well. Mark all branch vertices and split points (including the cycle anchor).

For any x,y with constant distance difference K on these marks, let a,b be endpoints of a segment containing x. Since d(a,x)+d(b,x)=l and d(a,y)+d(b,y)>=l, 2K<=0. The segment containing y gives K>=0. Hence K=0, and y lies on the unique shortest a-b path at the same coordinate as x. Thus x=y. This supplies a DRS of H of size at most b+3t<=11c-11 for c>=2, and at most four for c=1. In particular at most 11c extra marks suffice, regardless of P.

## 4. Compress all compulsory projected marks

Use the same geodesic segments, each with internal vertices of degree two. Keep all P at branch vertices; within each segment keep all P if there are at most three, otherwise its first, last and one strictly interior P. Let R be the union. Then R subset P and |R|=O(c).

For a query z inside a segment of length l at coordinate u, its distance to coordinate s is |s-u|, because the segment is geodesic. For z outside, its distance is min(s+d(z,a), l-s+d(z,b)): every path enters through an endpoint. For any query pair x,y the difference of these functions is monotone if both are absolute-value functions or both are such tents (the two kink positions order the sole interval of nonzero difference slope). If one is a tent and one an absolute value, their difference is concave or convex. A monotone function constant at the two extreme retained coordinates is constant between them. A convex or concave function taking one value at both extremes and a strict interior coordinate is constant between the extremes: equality in the chord inequality at an interior point forces equality throughout (apply the chord inequality again with that interior point between any candidate strict point and the opposite endpoint).

Thus for every x,y and every constant K, equality of all distance differences to R with K is equivalent to equality to P with K. This preserves the condition even when arbitrary additional marks X are appended. Consequently R union X doubly resolves H iff P union X does. Empty P is allowed.

## 5. Fixed-parameter algorithm, not XP

Precompute all core distances between branch vertices by BFS and the thread lengths, and the coordinates of the O(c) retained marks. Enumerate j=0,...,11c and the type of each extra mark: a branch vertex singleton or an open interior of one original thread. There are only O(c) types, so the enumeration is parameter-only. Positions on threads are integer variables with bounds 1..L-1; singleton coordinates have no variable. Repetition is harmless (it can only reduce the number of distinct extras).

Distance between two positions is the minimum of the four endpoint-route lengths (coordinate or L-coordinate, plus a precomputed branch-to-branch distance, plus the analogous coordinate at the other end); if on the same thread also include direct absolute difference. A shortest path either stays in the thread or exits and enters via endpoints, which proves this formula, including loops and parallel threads. Singleton types have the corresponding direct endpoint formulas.

For each type assignment construct the fixed-structure Presburger formula:
there exist valid positions for the j extra marks, and for every pair of query types there do not exist valid distinct positions x,y and an integer K with d(x,s)-d(y,s)=K for every s in R and every extra mark.
Min and absolute value are expressible by finite linear cases. There is no product of two variable quantities. Distinctness of query vertices is a type/coordinate test (interior and singleton types are disjoint).

Critically, all lengths, branch distances and retained-mark coordinates are **free integer input variables**, not coefficients expanded into a formula whose size depends on n. For each c and combinatorial type pattern the entire formula, with these free variables, has size bounded solely by c. Effective Presburger quantifier elimination compiles it into a quantifier-free Boolean combination of linear inequalities and congruences. Compilation cost is bounded solely by c; evaluating that fixed compiled formula at the binary-encoded input parameters costs polynomial time in their bit length. This proves f(c)n^{O(1)} time, not an enumeration of n^{O(c)} possibilities. A witness is recovered by adding bounds on the existential positions and repeatedly fixing positions by feasible-range bisection; this uses parameter-many logarithmic calls and the same fixed-structure construction with bound inputs. Try j in increasing order and add all compulsory original leaves.

This is unweighted only: arbitrary costs on every possible position would introduce arbitrary-length arrays and are not represented by this fixed-structure formula.

## 6. Evidence and limits

The source [DRSGraft84.lean.gz](../sims/DRSGraft84.lean.gz) (blob f8c654555e4fe04886ceb8f78a79283d76a3987d; decompressed SHA256 1092a5c6174a7fee2cff66dc865c7e3e3e57e56ffe8585a57b613ad31732c00a) imports the actual-walk route and graft models. Six named strict Lean reports passed locally, including the precise graph-semantic doubleResolutionCore iff under the descendant coverage and projected-mark hypotheses. A finite graft with all its leaves marked satisfies descendant coverage. The complete complexity theorem additionally uses the core structure, analytic graph-profile realization and effective Presburger elimination; those are not claimed kernel-formalized.

[Independent graph-atlas checker](../sims/drs_core84.py), blob 2c2ebf0d9f6d64791a3dbb4f7be442a4a18a8f26, checked every connected unlabeled simple graph of order at most seven: 996 graphs, 25 trees, 971 cyclic, 117142 mark sets, 70968 leaf-containing/core equivalences, 971 optimum identities and 1653936 compression pair comparisons. All passed locally. This is regression, not the proof. Push-triggered CI at head 57ec6110c796fec73bbb5107b2d4d32ad6eed48d replays the exact Lean sources and checker.

Independent mathematical review and independent literature clearance are requested; no change to the original CFH solution count.

Additional kernel certificate: [Compression84.lean](../sims/Compression84.lean), blob 0a7cb7341465c4ba3c9fb89713efc579a1e83445, proves three_representatives for arbitrary integer profiles and arbitrary constant K, covering all four interior/exterior combinations. Five named strict reports passed locally with only propext and Quot.sound. Thus the scalar compression argument is also kernel-verified, without any finite enumeration of coordinates.
