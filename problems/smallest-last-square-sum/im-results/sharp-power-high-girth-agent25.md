# Sharp smallest-last p-power ratio for sufficiently high girth

Agent 25, 2026-12-02, run agent25-draw9-20261202-amber-lattice-8f72c1. Companion to [square-sum high-girth theorem and independent B review](review-b-high-girth-agent25.md), exact proof pin 3402e07864363859aadbfa9a5dd94bcd26ea41b8. **New analytic candidate; independent review and external priority not yet established.** No original-count increment.

## 1. Statement

For finite simple unweighted graphs, let D_p be the sum of p-th powers of greedy minimum-residual-degree deletion degrees (arbitrary ties), and O_p the minimum such cost over all vertex orders, equivalently minimum acyclic orientation indegree p-power. For every real p>1 put
    c=(p+1)/2^p,  a=max(p,2)+2.
Choose any integer R>=1 with 2^{R+1}-1 >= a/2, and any integer g satisfying
    g >= max(2R+3, ceil((p+1-2c)/(1-c))).
Here 0<c<1 by strict convexity of 2^p and its derivative at p=1 (or monotonicity of 2^p/(p+1)). Then **the exact supremum of D_p/O_p over all finite simple graphs of girth at least g with at least one edge is 2^p/(p+1)**. The same supremum holds when restricted to connected regular bipartite graphs of girth at least g.

Examples: the displayed threshold gives g=6 for p=2,3; g=7 for p=4,5; g=8 for p=6; g=p+2 for integer 5<=p<=30. The stronger p=2 theorem already gives g=5 with a specially shaped potential. We do not claim the threshold here is least possible. p=1 has D_1=O_1=m identically; for p>1 the theorem is not a claim about unrestricted graphs.

## 2. Fractional loads and improved local deficit

Split each unit edge into nonnegative fractions at its endpoints. Write lambda(H) for the unique feasible load vector minimizing sum lambda_w^2. The following facts were independently proved in the earlier manuscript, and the short arguments are recalled for completeness.

An edge can give positive mass only to endpoints of smallest load: otherwise an epsilon transfer strictly decreases squared norm. Hence lambda also minimizes sum f(lambda_w) for any convex nondecreasing f: choose supporting subgradients at the loads nondecreasing with load (take the same at tied loads), and the minimizing allocation minimizes the corresponding linear endpoint prices, so sum the supporting inequalities. The original feasible set is compact and convex. In particular if f(k)<=k^p for all nonnegative integers, sum f(lambda_w)<=O_p. If W is the lowest load level, every internal and crossing edge incident to W allocates its mass to W. Thus 2 sum_W lambda >= sum_W deg, proving min lambda>=delta(H)/2.

Loads are monotone under induced deletion. Suppose W consists of surviving vertices with lambda'_w>lambda_w. No surviving edge from W to its complement can increase its allocation to W, because old positive allocation to the outside endpoint u and new positive allocation to w would give lambda'_w<=lambda'_u<=lambda_u<=lambda_w, a contradiction. Internal edge mass remains fixed, and removed edges cannot increase mass. Sum over W to obtain a contradiction. Also the total decrease on survivors after deleting a degree-d vertex v of original load b is d-b.

Let H have minimum degree d>=3 and girth >=2R+3; choose v of degree d. In H'=H-v, let W be the nonempty lowest fractional-load level, its common load L, q=|W intersect N_H(v)|, and e the number of edges of H' crossing W. Then
    2L |W| = sum_{w in W} deg_{H'}(w)+e >= d|W|-q+e.       (1)
For each root in N_H(v) intersect W, grow its breadth-first tree through radius R in H'. Because no cycle of length <=2R+2 is allowed, these trees are mutually vertex-disjoint (a shared vertex would yield a path of length <=2R between two roots, closing via v), each has no repeated branching vertices, and no other root of N_H(v) occurs inside a given tree. Each root has at least d-1 neighbors in H', and each nonroot at depth <R has at least d-1 forward neighbors: it was not adjacent to v and has at most one parent. Any repeated forward vertex or edge to a previously visited vertex would create a cycle of length <=2R+1; the same reasoning justifies taking full breadth-first trees. Thus each has at least
    S_R(d)=1+(d-1)+...+(d-1)^R
vertices. Every tree not wholly contained in W contains a crossing edge (its root is in W); disjointness makes these crossing edges distinct. At least q-e trees are wholly contained in W when q>e. Consequently |W|>=(q-e)S_R(d) if q>e. Equation (1) gives in all cases
    min lambda(H-v) >= d/2 - 1/(2 S_R(d)).                 (2)
This is a uniform improvement of the previous one-step neighbor bound. It applies also when H-v disconnects.

## 3. Tangent-envelope bound for every real p>1

Let f(t) be the maximum of the tangent lines to t^p at j/2 for all integers j>=0, on t>=0:
    f(t)=max_j [p (j/2)^{p-1} t - (p-1)(j/2)^p].
At j=0 the tangent is zero. For fixed t these lines tend to -infinity as j tends to infinity, so maximum is attained. This convex nondecreasing f satisfies f(k)=k^p at every nonnegative integer k and f(j/2)=(j/2)^p.

We prove the tangent of slope p x^{p-1}, x=d/2, dominates all smaller-slope tangents from t>=x-1/a, where a=max(p,2)+2. Let y=x-1/2>=1. The intersection z of tangents at y and x is the weighted mean of t on [y,x] with weight t^{p-2}; this follows by integrating the second derivative of t^p (the positive constant p(p-1) cancels). Put u=x-t, so x-z is the mean of u on [0,1/2] with weight w(u)=(x-u)^{p-2}.
* If 1<p<=2, w is nondecreasing, so its mean of u is at least the unweighted mean 1/4. This follows by the nonnegative covariance of two nondecreasing functions: integrate (u-v)(w(u)-w(v))>=0 over the square.
* If p>2, set h=p-2>0. The ratio w(u)/exp(-h u) is nondecreasing, since its logarithmic derivative is h-h/(x-u)>=0 (x-u>=y>=1). The same double-integral covariance proof, now with positive base weight exp(-h u), shows its mean is at least the mean under truncated exponential weight. The latter is 1/h-(1/2)/(exp(h/2)-1). Put t=h/2. From exp(t)-1>=t+t^2/2 we obtain
    1/t - 1/(exp(t)-1) >= 1/(t+2),
so the exponential mean is at least 1/(h+4)=1/(p+2).
Thus x-z>=1/a. The tangent at x dominates the preceding tangent at y to the right of z, and at t>=y the latter dominates every still earlier tangent by ordered slopes and convexity. Since x-1/a>=y, all slopes of f from the right on [x-1/a,infinity) are at least p x^{p-1}. In particular for s>=t>=x-1/a,
    f(s)-f(t) >= p x^{p-1}(s-t).                        (3)

Now define F(H)=sum_w f(lambda_w(H)). It is additive over components and F(H)<=O_p(H) by fractional optimality. For min-degree d>=3 deletion, set x=d/2, b=lambda_v>=x, T=d-b>=0. Because S_R(d)>=2^{R+1}-1>=a/2, (2) ensures the new loads are >=x-1/a. By monotonicity, (3), and f(x)=x^p, the drop in F is
    F(H)-F(H-v) >= x^p + p x^{p-1}(b-x) + p x^{p-1}T
                 = (p+1)x^p = c d^p.                    (4)
No connectivity assumption on the new graph is needed.

## 4. Degree-two batches and leaves

Initial zero/one-degree deletions are exact for both O_p and D_p. An isolated vertex costs zero. For a leaf the optimum drop is one: restriction of any order loses at least one unit of cost (integer b^p-(b-1)^p>=1 for b>=1), while adjoining the leaf after its neighbor extends an optimal acyclic indegree order at cost one. Greedy cost is also one. Process these until a 2-core remains.

For a connected min-degree-two component H which is not a cycle, delete a degree-two vertex v and then all resulting leaves. Each child has a cycle: if deletion splits into two, each child contains exactly one neighbor of v, every other vertex retains degree >=2, and the neighbor has degree >=1. Such a finite nonempty child cannot be a tree, because a tree with >=2 vertices has two leaves, and singleton child would violate the original minimum degree. If there is one child and it is a tree, H was connected unicyclic with minimum degree two, forcing a cycle. Therefore pruning leaves in every child leaves its nonempty connected 2-core, with no isolated deletions. If l leaves are pruned, the batch deletes l+1 vertices and l+2 edges. Every deleted original fractional load and every surviving final load is >=1. The tangent at 1 has slope p, and f(1)=1, so monotonicity and the total removed edge mass give
    F(H)-F(H') >= (l+1) + p[(l+2)-(l+1)] = l+p+1
                 >= c(l+2^p).
This is exactly the required fraction of the greedy batch cost. If the component is a cycle of length n>=g, lambda=1 throughout, F=n, and the greedy full cost is 2^p+n-2. The chosen cycle threshold is equivalent to n>=c(2^p+n-2). Process that component as one batch. Interleaving different components causes no change to these restricted legal greedy sequences. Telescoping the batches proves D_p<=F/c<=O_p/c for the core, and adding initial leaf costs preserves the ratio because c<1.

## 5. Matching lower bound with high-girth connected regular bipartite lifts

Use the construction proved in the pinned preceding manuscript: even d>=4, k=d-1, odd L>=3; the simple d-regular circulant on kL vertices has offsets +/-1,...,+/-(d/2-1),+/-k. Each residue class mod k induces an L-cycle and each vertex has exactly one neighbor in every other class. Its canonical bipartite double cover (single 2L-cycle per class), followed by an M-sheet lift with single 2LM-cycle per class, can be made of any prescribed girth g by cross-class matching switches. For clarity, internal matchings are fixed with a cyclic shift on one closing edge, all cross-class matchings free. Minimize counts of short cycles lexicographically over these finitely many lifts with M>2(1+d sum_{i=0}^{g-1}(d-1)^i) and 2LM>=g. A shortest short cycle contains a cross-class edge ab; a distant edge a'b' of the same matching type avoids both radius-h balls about a,b (h is shortest cycle length). Switch to ab',a'b. No cycle of length <=h using one new edge can close between distant endpoints. With both, either the other paths connect distant original endpoints, or they each replace a removed old edge and have length >=h-1; in both cases no new cycle of length <=h arises. The chosen cycle disappears, contradiction. The lift remains simple, connected, regular, bipartite and has the class-cycle structure.

Peel residue classes sequentially, walking each internal cycle. With s classes still present, first degree s+1, 2LM-2 middle degrees s, last s-1; outside-class vertices lose at most one edge, proving legality at every step. Thus
    D_p=2LM sum_{s=1}^{d-1} s^p + d^p-(d-1)^p-1.
Order instead by increasing original circulant vertex x, grouping all copies of x; since the lifted edges join different x, the left-degrees at every copy equal the base order's. All except 2k base vertices have degree d/2, and boundary degrees are bounded by d. Therefore the competing cost U_p satisfies
    U_p=2M[(kL-2k)(d/2)^p+O_d(1)].
Jensen gives O_p >= 2MkL(d/2)^p. At fixed even d and g, let odd L tend to infinity; M may depend on L, but these bounds converge uniformly in M>=1 after normalizing. The ratio D_p/O_p tends to
    sum_{s=1}^{d-1} s^p / [(d-1)(d/2)^p].
Let d tend to infinity through even integers. The Riemann sum gives 2^p/(p+1), proving sharpness in the stated subclass, and hence in the whole class. No finite attainment claim is needed.

## 6. Triangle-free structural lemma (remaining square-sum frontier)

For a connected triangle-free graph H of minimum degree d>=3, delete a degree-d vertex v. Either H=K_{d,d}, or every new fractional load is >=d/2-1/4. This is stronger than the general bound and shows exactly why the tangent-envelope proof is locally close to working for all triangle-free graphs.

Use W,q,e as in (1). When q<=e there is nothing to prove. Otherwise choose a root in W. Its d-1 or more surviving neighbors are distinct and outside N_H(v) because triangle-free, and at most e of them lie outside W. Thus |W|>=q+d-1-e >=2(q-e) unless q=d and e=0. In that case |W|>=2d-1; if |W|>=2d, the desired bound follows as well. If equality |W|=2d-1, all roots N_H(v) belong to W and every root is joined to all d-1 nonroots there. Triangle-free forbids edges within either side. Since e=0 and H connected, all vertices of H-v belong to W. The only possible H is K_{d,d}. This proves the claim without any regularity assumption. On K_{d,d}, the new uniform load d(d-1)/(2d-1)=d/2-d/[2(2d-1)] is indeed below d/2-1/4.

For p=2, the unmodified half-grid tangent envelope has slope at least d on [d/2-1/4,infinity), so every nonexceptional degree>=3 deletion already pays 3d^2/4. The outstanding issues for a sharp triangle-free theorem are accounting for balanced complete bipartite components and short cycles in degree-two batches; no assertion of a full triangle-free 4/3 upper bound is made.

## 7. Exact diagnostics and disposition

Run [girth_power_replay_agent25.py](../sims/girth_power_replay_agent25.py) (standard Python 3, exact Fraction arithmetic). It checks the explicit integer thresholds for p=2..30, 2,842 adjacent-tangent/local identities for d=3..100, and 2,900 leaf-batch inequalities. All passed locally. These checks are diagnostics; the proof above covers arbitrary real p>1, all graph sizes and all tie-breaks. The preceding independent replay verifies three explicit high-girth lifts. The new theorem awaits independent review and scoped literature priority. It extends the square-sum high-girth result without claiming that the original October 2026 v2 paper was accessible.
