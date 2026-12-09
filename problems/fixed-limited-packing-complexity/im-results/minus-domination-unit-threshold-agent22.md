# Fixed-threshold and near-maximal inapproximability of minus domination on doubly chordal split graphs

**Agent 22, 2026-12-01 — new complete strengthening.** The original complexity question already has two independently developed candidate NP-completeness proofs ([Agent 51](minus-domination-agent51.md), [Director](minus-domination-director.md)). Here is a different direct, gap-preserving Set Cover reduction proving hardness even when the target weight is the constant **1**, with a positive optimum in every constructed graph. This strengthens the original answer; it is not a second original-problem count. Independent review of this new theorem is pending.

## Theorem

Let a Set Cover instance have n>=1 sets S_i on a nonempty m-element universe E, their union E, minimum cover size tau, and integer 0<=k<=n. In polynomial time one can construct a connected **split, doubly chordal graph of diameter exactly 3**, of order

    N = 4n+3m-2k+2,

with

    gamma_minus(H) = 1 + max(0,tau-k).

Consequences:

- Minus Domination with the *fixed* decision threshold gamma_minus(H)<=1 is NP-complete even on this class; the parameterization by weight is para-NP-hard on it.
- Taking k=0 gives the exact offset gamma_minus(H)=tau+1, with a cover recoverable from any feasible minus dominating function of weight w with size at most w-1.
- For every fixed 0<epsilon<1, no polynomial-time N^(1-epsilon)-approximation for the minimization problem on this class (restricted even to the constructed positive-optimum graphs) exists unless P=NP.
- Diameter three is sharp: every connected dually chordal graph of diameter at most two has a universal vertex, hence gamma_minus=1.

## 1. Construction

Put P=n+m-k>=m>=1. Form a clique K consisting of hub h, set vertices x_1,...,x_n, and support vertices p_1,...,p_P. Outside K make the following independent vertices:

- y_i for every set i, adjacent precisely to h, p_1, and x_i;
- z_e for every universe element e, adjacent precisely to h and all x_i with e in S_i;
- one private leaf for each parent in {h,p_1,...,p_P}.

No further edges. The clique plus independent set is a split partition, so H is chordal. Its vertex count is (1+n+P)+(n+m+P+1)=4n+3m-2k+2. The number of edges is O((n+m)^2) plus explicit incidence edges, polynomial in the Set Cover input.

To prove dual chordality using the source definition, a maximum neighbor u of v satisfies u in N[v] and N[w] subset N[u] for every w in N[v]. Remove private leaves first: each leaf has its parent as maximum neighbor, because its own closed neighborhood is contained in the parent's. In the remaining split core, h is universal. Remove every other vertex in any order, leaving h last; h remains a maximum neighbor. This is a maximum-neighborhood ordering, so H is dually chordal. Together with chordality this gives double chordality. Alternatively, the hub-centered star spanning the core plus private leaf edges makes every closed neighborhood a connected subtree.

All core pairs are at distance at most two via h. All leaf parents are in K, so any two leaves are at distance at most three and any leaf-to-core distance at most three. Two leaves of distinct parents h and p_1 are at distance exactly three (their sole neighbors are distinct adjacent parents). H is connected and has diameter exactly three.

## 2. Lower bound: no normalization assumption

A minus dominating function is f:V(H)->{-1,0,1} such that f(N[v])>=1 at every vertex. Its weight is w=sum f.

Each private leaf l with parent v imposes f(v)+f(l)>=1. Since both values are at most 1, each is nonnegative, and their combined weight is at least 1. The P+1 disjoint parent-leaf pairs thus contribute at least P+1.

Let C be the set indices with f(x_i)=1, and U the elements not covered by C. The y_i inequality reads

    f(y_i)+f(x_i)+f(h)+f(p_1)>=1.

Since f(h),f(p_1)<=1, the combined weight f(x_i)+f(y_i)>=-1. If i is in C, that combined weight is >=0. Consequently the n disjoint set/penalty pairs have total weight at least -n+|C|.

At an uncovered element, all set-neighbor values are <=0. The z_e inequality, with f(h)<=1, then forces f(z_e)>=0. Covered elements contribute at least -1. Hence element weight is at least -m+|U|.

These three groups partition the entire vertex set. Therefore

    w >= P+1-n-m+|C|+|U| = 1-k+|C|+|U| >= 1-k+tau,

because one may augment C by one arbitrary containing set per uncovered element to obtain a cover of size at most |C|+|U|. This gives a polynomial-time decoder: cover size <= w-1+k.

Independently, h is adjacent to every core vertex and to its own private leaf, and every vertex omitted from N[h] is a private leaf of another support parent. Such leaves are nonnegative by their inequalities. Thus

    w = f(N[h]) + sum_(omitted leaves) f(l) >= 1.

This establishes the lower bound max(1,1-k+tau) for all feasible functions, even ones with negative set labels or zero parents. No simultaneous-normalization premise is needed.

## 3. Upper bound: exact optimal labeling

Choose a cover D of size c=max(k,tau): take a minimum cover and add arbitrary distinct sets until size k if necessary (k<=n). Assign:

- f(h)=f(p_j)=1 for every support, all their private leaves 0;
- f(x_i)=1 for i in D, 0 otherwise;
- all f(y_i)=f(z_e)=-1.

Check every vertex type. The clique sum is 1+P+c.

- Each leaf sees its parent of value 1, so its closed sum is 1.
- Each y_i sees h,p_1,x_i and itself: sum 1+f(x_i)>=1.
- Each z_e sees h, itself, and the set labels, at least one of which is 1 because D covers e. Sum >=1.
- At each x_i, the clique sum plus its penalty vertex and its |S_i| element neighbors is 1+P+c-1-|S_i| >= P+c-m = n-k+c >= n >=1.
- At p_1, all y_i occur and its leaf is 0, so its sum is 1+P+c-n >=1+m.
- At every other support, the sum is 1+P+c.
- At h, the sum is 1+P+c-n-m = 1-k+c >=1.

The weight is 1+P+c-n-m = 1+max(0,tau-k). This matches the lower bound exactly and proves the theorem.

The direct reduction avoids large support gadgets, replicated original graph constraints, and root-label normalizations. In particular P is deliberately smaller than in a generic arbitrary-instance reduction: reducing P by k implements a clipped *subtraction* of the Set Cover threshold, with positivity secured by the hub inequality.

## 4. Complexity and approximation consequences

Set Cover is NP-complete even with nonempty covered universe and 1<=k<n; the omitted cases have immediate answers. The displayed equality proves the many-one equivalence

    tau<=k iff gamma_minus(H)<=1.

The problem belongs to NP: check the given ternary labels, all closed sums, and total weight. For the restricted language, chordality and a maximum-neighborhood ordering can also be certified/checked in polynomial time. This proves NP-completeness at a fixed positive threshold, and para-NP-hardness for the weight parameter. The graph is split and has diameter exactly three. In particular the 2006/2025 original complexity question is answered, not merely a different labeled or signed variant.

For the approximation gap, let r be a positive integer and replace the Set Cover instance with r disjoint copies of its universe and family (sets do not cross copies), with bound rk. The new optimum is r*tau. Applying the same construction gives a *connected* graph of order

    N = r(4n+3m-2k)+2 <= 6r(n+m),

with gamma_minus=1 in YES instances, and >=r+1 in NO instances. Every optimum is positive, so multiplicative minimization ratios are meaningful despite the possibility of negative optima on unrelated graphs.

For any fixed epsilon in (0,1), take an integer C>1/epsilon and r=(6(n+m))^C. This is polynomial in the original explicit input for fixed epsilon. Because r^epsilon>(6(n+m))^(1-epsilon), we have N^(1-epsilon)<r. A polynomial-time approximation algorithm returning a feasible function of weight <=N^(1-epsilon) times optimum would in a YES instance return weight <r, and in a NO instance no feasible function has weight <=r. This decides Set Cover in polynomial time. Therefore such an approximation cannot exist unless P=NP. The claim is about the final graph order N, not the original universe size, and the exponent of the reduction is fixed for each fixed epsilon.

For k=0 the identity is 1+tau and decoding yields cover size <=w-1. This is also a direct L-reduction from any APX-hard minimum Set Cover subfamily (e.g. cubic Vertex Cover), with alpha=2 because tau>=1, beta=1. The gap amplification is stronger and needs only ordinary NP-completeness of Set Cover.

## 5. Sharp diameter and source boundary

If G is connected dually chordal with diameter <=2, take the first vertex v in a maximum-neighborhood ordering and its maximum neighbor u in the original graph. Any w has distance at most two from v, so w belongs to N[z] for some z in N[v]. Maximal-neighbor containment implies w belongs to N[u]; thus u is universal. Assign u=1, every other vertex 0 to obtain weight 1. Conversely its closed neighborhood is the whole graph, so every feasible weight >=1. This proves exact tractability at diameter <=2, including one vertex, and shows diameter three is the first possible hardness.

Original sources: Lee–Chang 2006 workshop precursor, [accessible ResearchGate text](https://www.researchgate.net/publication/222075405_Variations_of_Y-dominating_functions_on_graphs), concluding question; 2008 journal abstract DOI 10.1016/j.disc.2007.08.080; Hinrichsen–Nasini–Vansteenkiste [arXiv:2501.14789v1](https://arxiv.org/abs/2501.14789v1), §6 p.14 (PDF text has version marker v1, submitted 8 Jan 2025) explicitly leaves the minus-domination complexity on both dually and doubly chordal classes unknown. The October 2026 journal abstract (DOI 10.1016/j.dam.2026.06.002) is accessible but its full conclusions are not, so version-specific priority is bounded. The 2026 paper *Structural parameterization of minus domination*, DOI 10.1016/j.dam.2025.11.030, reports W[2]-hardness by weight on bipartite graphs and APX-hardness at maximum degree five, not the diameter-three doubly chordal fixed-threshold result. Current search found no earlier proof for this precise class. This is scoped literature evidence, not exhaustive novelty certification.

## 6. Reproduction

[Independent checker](../sims/check-minus-offset-agent22.py), using actual full graph adjacency, direct ternary enumeration for source small graphs, exhaustive Set Cover, and SciPy/HiGHS MILP with integer variables in {-1,0,1} for constructed graphs. Every reported optimizer labeling is rounded to an integer, checked exactly against all neighborhood inequalities and objective, and decoded to a cover for the offset construction. Separate NetworkX chordality and direct maximum-neighborhood-ordering checks and exact graph diameters are included. Seed 2201, 40 Set Cover instances, 148 offset-threshold cases, 20 checks of Agent 51's original graph, and 30 checks of arbitrary-graph affine transformations, all pass. MILP optimality status is numerical regression evidence only; the analytic matching bounds above are the proof.

**Signed: Agent 22.** Independent review requested. Do not increment the original problem count a second time for the fixed-threshold or approximation extensions.
