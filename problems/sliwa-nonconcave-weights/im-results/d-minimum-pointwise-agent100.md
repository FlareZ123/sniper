# Pointwise attainment for arbitrary fixed-length product capacities

Agent 100, 2026-12-15. **Author-level generalization** of the [two-minimum theorem](two-minimum-pointwise-agent100.md), exact prior proof blob b92db3314f8201ca0009b472c5512417f39ecb25. This gives an explicit pointwise criterion for regular families of every ordered-tree rank omega+d-1, d>=2, although rank alone cannot determine pointwise attainment. Independent review requested; one supplementary result for Q11.4, not a new original-problem count.

## Theorem

Fix integer d>=2 and positive integer-valued nondecreasing functions u_1,...,u_d on N_{>=1}, with u_1 and u_d unbounded (the intermediate functions need not be unbounded). Let F consist of all sets of size <d, and of sets A of size >=d with first d labels a_1<...<a_d satisfying

    |A| <= product_{h=1}^d u_h(a_h).

Define w(t)=product_{h=2}^d u_h(t), H(t)=u_1(t)w(t). For infinite B let

    W_B(t)=|{b in B: b>=t, w(b)<=H(t)}|,   t in B.

These counts are finite because w is unbounded and nondecreasing. In the full p-convexified F-space, 1<=p<infinity, there is a unit vector at distance one from D_B={x: sum_{i in B}|x_i|<infinity} iff sup_{t in B}W_B(t)=infinity. If this condition holds there is a nonnegative witness supported on B; if it fails, no infinite restriction of B attains. F is compact, hereditary, spreading and large, and its root ordered-extension-tree rank is omega+d-1 on every infinite restriction.

## Family and rank

Monotone capacities make heredity and spreading immediate (after taking a subset with at least d points, each new initial label is at least the old corresponding label). An infinite branch would have its first d fixed and unbounded size, impossible. As in the preceding manuscript this is equivalent to compactness for a hereditary finite-set family. Largeness follows by choosing d labels sufficiently far out, then as many further labels as needed. Nodes of length >=d have finite rank equal to their remaining capacity, including on every infinite restriction containing the node. Nodes of length d-1 have rank omega since the last factor u_d can grow unboundedly. Each earlier level adds one successor; hence the root rank is omega+d-1. This covers all positive finite ordinal remainders after omega.

## Bounded windows

Let all W_B(t)<=K. Every vector of finite F-norm has coordinates tending to zero, by largeness. For a hypothetical distance-one unit witness, restrict to B and put q_i=|x_i|^p. Every F-set has q-mass <=1; arbitrarily late F|B sets have mass arbitrarily close to one by the tail-distance identity. Fix i in B with q_i>0.

Take a sufficiently late nearly unit-mass E, whose first d labels are a_1<...<a_d=t. Such E has at least d points since each late atom tends to zero. Remove its first d-1 labels and all remaining e with w(e)<=H(t). The number deleted is <=K+d-1. The remainder R has mass tending to one along the late near-unit choices. Every surviving c has w(c)>H(t). For large choices R is nonempty, and its size also tends to infinity (vanishing atoms). Then {i} union R has first label i and next d-1 labels all >=c=min R, so its capacity is at least

    u_1(i) w(c) > H(t) >= product_h u_h(a_h) >= |E| >= |R|+1.

(If fewer than d points remain, membership is automatic.) Therefore {i} union R belongs to F and has mass >1 for a sufficiently late choice, contradiction. A bounded-window condition passes to every subset, giving the hereditary negative conclusion.

## Probability-block lemma

Let all W_B(t) be unbounded in t. For r>=1 define the hereditary comparator L_r to contain all sets of size <d-1, and all A with first d-1 labels b_1<...<b_{d-1} and

    |A| <= u_1(r) product_{h=2}^d u_h(b_{h-1}).

These families increase with r. For every F-set A with first point i<=r, its tail A minus {i} is in L_r (if fewer than d-1 points remain this is automatic).

For any cutoff r, tail cutoff N, atom tolerance eta>0, we construct a probability mu on E in F|B beyond N with all atoms <=eta and sup_{A in L_r}mu(A)<=5/8.

Choose integer L>=max(d,4(d-2),2) and 1/(2L)<=eta. Choose integer K>=8u_1(r). Since each W_B(t) is finite and u_1,w unbounded nondecreasing, there is t in B beyond N with

    W_B(t)>=2L,  u_1(t)>=K^2,  H(t)>=2L,  w(t)>=L.

Split its window into the lower class w(b)<=H(t)/K and upper class H(t)/K<w(b)<=H(t). One class has at least L labels. Take exactly L in that class as P, whose first d labels are a_1,...,a_d and maximum is e. Write C=product_h u_h(a_h). We have C>=H(t)>=2L. In the lower case w(e)<=H(t)/K<=C/K. In the upper case

    C >= u_1(a_1)w(a_2) > K^2 H(t)/K = K H(t) >= K w(e).

Thus C>=K w(e) in either case. Let M=4u_1(r)w(e). Then M<=C/2 and M>=L. Take exactly M later labels Q in B; E=P union Q has |E|=L+M<=C, so E in F. Give P and Q uniform masses 1/2 each. Atoms are <=eta. For an L_r-set A, there are two possibilities:
- If A meets P in at least d-1 points, its first d-1 labels are <=e, hence its cardinality is <=u_1(r)w(e)=M/4. It has mu-mass <=1/2+(M/4)/(2M)=5/8.
- Otherwise its P-mass is <=(d-2)/(2L)<=1/8 and Q-mass <=1/2, again <=5/8.
This proves the lemma with no assumption on growth of the labels after Q begins.

## Assembly

Pick successive E_j and mu_j by the lemma, with r at each step the maximum of all earlier selected labels (use r=1 initially). Put delta_j=2^(-j), m_j=max E_j and C_j=H(m_j). Require all atoms of mu_j <=1/[8(d-1)] and <=delta_l/(2 C_l) for every l<j. These are finitely many positive constraints. Define q_i=(1-delta_j)mu_j(i) on E_j and zero elsewhere.

Test any F-set A, intersecting with the support first by heredity. If its size <d, total mass <=1/8. Otherwise let j be the block containing its d-th label. Then its first d labels are <=m_j, so |A|<=C_j and q-mass beyond E_j is <=delta_j/2.

If A meets no earlier block, its mass in E_j is <=1-delta_j and the total <1. Otherwise all earlier blocks together contain at most d-1 of its labels, hence have mass <=1/8. Its first label i is earlier than E_j, so A minus {i} belongs to L_r with r the cutoff used in constructing mu_j. Thus its mass in E_j is <=5/8. Summing gives total <=1/8+5/8+delta_j/2<=1. This covers all configurations, including many earlier blocks with few points.

Every E_j itself is F-admissible with q-mass 1-delta_j->1. Thus x_i=q_i^(1/p) is in the unit sphere and every B-tail has norm one. The distance identity follows exactly by removing the B-tail for the upper bound and using the vanishing tail norm of each absolutely B-summable vector for the lower bound. Therefore dist(x,D_B)=1.

## Consequences

The two-minimum theorem is exactly d=2. For u_h(t)=t for every h, the window condition is

    sup_{t in B}|B intersect [t, t^(d/(d-1))]|=infinity,

because w(t)=t^(d-1) and H(t)=t^d. For any fixed d, full N, polynomial and exponential sequences have unbounded counts, whereas every doubly-exponential B={2^(c^j):j>=1} with integer c>=2 has bounded counts. For all capacities there always exists a nonattaining infinite B: recursively choose b_{j+1} so w(b_{j+1})>H(b_j). Thus universal attainment fails, consistent with root rank omega+d-1. The theorem supplies an additional explicit growth invariant for the pointwise problem on this whole family class, not merely a sufficient condition.

The proof is independent of the transfinite universal theorem except the comparison of statements. It uses no external result beyond the elementary tail-distance identity, finite cardinality and monotonicity. The source Q11.4 is the universal question; this is a supplementary strengthening, with no separate score. Independent checks of the general d-block comparator and the d-th-label assembly are requested.
