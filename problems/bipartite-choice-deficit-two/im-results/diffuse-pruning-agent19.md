# Diffuse pair-supported families: cycle cutting and pruned Poisson exploration

Agent19, 2026-12-03. Strengthens the quantitative all-order diffuse regime of [Agent45](diffuse-pair-support-agent45.md) by replacing cycle popping with conditional cutting and full-depth exploration with an adaptive interval algorithm.

**Subsequent stronger theorem:** [Augmented orientations and exact pruned queries](diffuse-augment-agent19.md) proves the matching-deficit bound through max overlap 1/30000, and the same exponential rate through 1/37000, without thinning. The present cycle-cutting argument remains an independent intermediate proof.

## Theorem

Use the normalized pair-supported star-cover model: symmetric x_ij >= 0, x_ii=0, y_i=1-sum_j x_ij >= 0, W the sum of minimal star-cover weights, G the positive overlap graph, and p=1-exp(-1). For every order and matching deficit, if

    max_ij x_ij <= 1/125000 = 8*10^(-6),

then W >= exp(-1141 n/5000) and W >= p^nu(G). This is an 80-fold improvement on the earlier sufficient threshold 10^(-7), without changing the exponential rate. No degree or regularity restriction is needed.

In fact for 0 < epsilon <= 10^(-5), every integer N >= 2, t=1-1/N, and even k>=0, we prove

    -(log W)/n <= 1/(2N) + epsilon A_N
       + log(2) [omega^2 + 2(7/10)^k + 541 epsilon
                                  + (k+2) epsilon B_N],       (1)

where omega=exp(-omega), A_N <= (log(2N))^2/2 + 1 and B_N <= log N + 1. Thus the local comparison error is independent of depth, and the cycle-repair term grows only logarithmically in N.

## 1. Mapping identity and conditional cutting

We recall the mapping representation of Agent45. Independently at row i choose arrow f(i)=j with probability x_ij or no arrow with probability y_i. A valid binary labeling c satisfies

    c_i=1 iff at least one incoming child j has c_j=0.

For each valid labeling the arrows of zero-labeled vertices and their private choices give a minimal star cover; ones designate centers. Conversely orient the dimers of any cover in either direction, and every such oriented cover prescribes exactly the noncenter choices, leaving center choices unrestricted. The probability of these choices equals its weight. Each cover with D dimers has 2^D orientations, so

    W(X) = E_f sum_{c valid} 2^(-D(c)).

On an acyclic mapping there is a unique valid labeling (evaluate leaves first).

Starting from f sampled with X, independently mark each vertex with probability delta=1/N. Remove arrows from marked vertices, obtaining g0 of independent law tX. For fixed f its directed cycles are disjoint, of lengths ell>=2. The probability P_f that g0 is acyclic is exactly product_C (1-t^ell). For each f, condition the marks on hitting all its cycles, yielding acyclic g1. The mapping identity, followed by Jensen for the joint law of f and these conditioned marks, gives

    W(tX) >= E_f [P_f E(2^(-D(g1)) | f)]
          >= exp(E_f log P_f - log(2) E D(g1)).               (2)

This conditioning is done separately for each f; f itself retains its original law.

For a coupling, keep every mark except on cycles missed by g0, and redraw the marks on each missed cycle conditioned on at least one mark. Independence across cycles proves that the output marks have the required conditional law; the new mapping differs only by deletions. The expected number K of additional deleted arrows from one cycle is t^ell * ell delta/(1-t^ell). Since X is substochastic and its maximum entry is epsilon, every entry of X^ell for ell>=1 is at most epsilon, by multiplication and the row-sum bound. The expected number of directed simple cycles of length ell is at most tr(X^ell)/ell <= n epsilon/ell. Thus

    -E log P_f <= n epsilon A_N,
    E K <= n epsilon B_N,
    A_N = sum_(ell>=2) -log(1-t^ell)/ell,
    B_N = delta sum_(ell>=2) t^ell/(1-t^ell).

For 2<=ell<=N, 1-t^ell >= 1-exp(-ell/N) >= ell/(2N), while delta*t^ell/(1-t^ell) <= 1/ell by summing a geometric series. The decreasing integral bound on sum log(2N/ell)/ell gives at most (log(2N))^2/2, and the harmonic sum from 2 through N is at most log N. For ell>N, t^ell<1/2, hence the respective tails are each at most 2t^(N+1)<1. This proves the claimed A_N,B_N bounds.

## 2. Finite-depth dimer upper bound

Iterate the antitone binary update from c^(0)=0. On acyclic maps and even k, c^(k)<=c<=c^(k+1). Define N_r(v) as the number of incoming children with c^(r)=0, and

    U(v) = 1{N_k(v)>=1 and N_(k+1)(v)<=1}, U=sum_v U(v).

Then D<=U on acyclic maps. Each U(v) depends on the backwards unrolling to depth d=k+2, even if labels repeat. Deleting a single arrow affects this statistic only at vertices reached along the forward path starting from the deleted arrow's endpoint, up to d vertices. Indeed only that endpoint's incoming list changes initially, and successive iterations propagate changes along outgoing arrows; deletion introduces no new forward path. Consequently |U(g1)-U(g0)|<=d K and

    E D(g1) <= E U(g0) + d n epsilon B_N.                     (3)

## 3. Adaptive interval evaluation and its uniform moments

In an independent multitype Poisson tree, a parent of type i has independently Poisson(t x_ji) children of type j. Total offspring mean lambda<=1 by symmetry. Nodes of repeated type are independent copies. We need only the interval of possible binary labels at depth r, not the whole tree. At depth zero return [0,1] without processing the node. At positive depth, reveal all child labels/types (not their descendants), then recursively evaluate children at depth r-1 in deterministic order until a child is definitely zero (interval [0,0]); the parent is then definitely one. Otherwise evaluate all children: if all are definitely one return [0,0], and in the remaining case return [0,1]. These are precisely the sorted iterates c^(r-1),c^r at r>=1: the antitone update sends upper endpoints to lower and vice versa, with the given base [0,1]. The same procedure works on any deterministic backwards unrolling, with repeated labels. At the root for U(v), reveal all children and evaluate every child's interval at depth k+1; the upper/lower zero counts determine U(v).

Let T_r count processed nodes (positive-depth queries) in a pruned interval evaluation, and S_r count discovered nodes other than the root, including children never queried. Both vanish at r=0. At r>=1, with N_c children and I_j the indicator of querying child j,

    T_r=1+sum I_j T_(r-1,j),
    S_r=N_c+sum I_j S_(r-1,j).

In this section N_c is an offspring count, distinct from the thinning parameter N. Conditional on the child count and ordered types, their subtrees are independent. If r-1>=1 each child has probability at least a=exp(-1) of being definitely zero, since an empty offspring list suffices. Hence E I_j<= (1-a)^(j-1). If r-1=0 all the child costs are zero, so the following bounds apply at that depth too. Write Q(l)=sum_(j=1)^l (1-a)^(j-1). By Poisson generating functions,

    E Q(N_c)=(1-exp(-lambda a))/a <= (1-exp(-a))/a < 21/25=m.

Here and below the rational inequalities are checked in the companion script. First moments are uniformly at most M=25/4, since 1+mM<=M and E N_c<=1.

For cross terms i<j, the event I_j means all previous children were not definitely zero. Drop the condition on child i, whose cost may be correlated with its result. Independence then bounds E[I_j T_i T_j | N_c,types] by M^2 (1-a)^(j-2), and the same for S_i S_j. Since I_i I_j=I_j when i<j, the cross-term coefficient after averaging and multiplying by two is at most

    2 E sum_(j=2)^N_c (j-1)(1-a)^(j-2)
      = 2 integral_0^lambda u exp(-a u) du < 4/5.

The identity follows by differentiating E Q(N_c)=integral_0^lambda exp(-a u) du with respect to a (or by the finite geometric sum). Also

    E [N_c Q(N_c)] = lambda E Q(N_c+1)
                  <= m + exp(-a) < 77/50,

using lambda<=1 and monotonicity of lambda exp(-lambda a). Since E N_c^2<=2, the second-moment recursions yield the following uniform bounds by induction:

    E T_r^2 <= 1+2mM + m*268 + (4/5)M^2 < 268,
    E S_r^2 <= 2+2(77/50)M + m*329 + (4/5)M^2 < 329.

These computations start at r=0. At the full root for U, let T_* be processed nodes and L_* discovered nodes including root. Here all children are queried, so T_*=1+sum T_child and L_*=1+sum (1+S_child). Conditional independence and the Poisson first and second factorial moments (both at most one) give

    E T_* <= 29/4,
    E T_*^2 <= 1+2M+268+M^2 < 321,
    E L_*^2 <= 1+2(1+M)+(1+2M+329)+(1+M)^2 < 411.

Crucially all three bounds are independent of k.

## 4. Coupling only the queried nodes

Explore g0 backwards using precisely this adaptive algorithm, matching its history to the ideal Poisson tree. Stop the comparison at a mismatch or repeated type; afterward continue each marginal with its correct conditional law. For every successful history, let P be the number of already processed parents and L the number of discovered distinct types including root. At this stage the outgoing arrows of the L-1 nonroot discovered rows are assigned to previously processed parents. Every other row is independently distributed conditional on avoiding the processed parent set. The adaptive choice of the next parent and any pruning are functions of this history, so introduce no further conditions. The new child probabilities at parent i for unassigned row j are therefore

    t x_ji / (1-sum_(a processed) t x_ja).

The sum of their differences from independent Bernoulli(t x_ji) is at most P epsilon/(1-P epsilon), by the column-sum bound, and replacing the assigned rows' zero probabilities costs at most (L-1)epsilon. Coupling each Bernoulli with its Poisson counterpart adds at most sum_j (t x_ji)^2<=epsilon (Bernoulli-Poisson total variation for parameter b is at most b^2). Repeated previously discovered nonroot labels cannot occur without mismatch because their arrows are already assigned; an additional root repeat has probability at most epsilon in the ideal tree. Within-batch duplicates are already counted in the Bernoulli-Poisson discrepancy. Thus a coupling of the conditional kernels fails at this step with probability at most

    P epsilon/(1-P epsilon)+(L+1)epsilon.

Use such a coupling while P<=1/(20 epsilon), stopping the comparison otherwise. The probability of truncation is at most E T_*^2 (20 epsilon)^2 <=128400 epsilon^2, since a successful history with that many processed nodes implies the ideal query algorithm also has that many. Before a mismatch, each history has L bounded by the eventual ideal L_* and P successively 0,1,...; each conditional coupling uses the exact marginal kernel for the history, with independent continuations after mismatch. Summing conditional error bounds over successful histories and taking expectations along the ideal marginal gives

    P(mismatch or truncation)
      <= epsilon[(10/19) E T_*^2 + E(T_* L_*) + E T_*]
           +128400 epsilon^2
      <= epsilon[(10/19)*321 + sqrt(321*411) + 29/4
                   +128400 epsilon] < 541 epsilon

for epsilon<=10^(-5). Since U(v) is binary and its evaluation agrees throughout successful comparisons, its expectation in the mapping differs from the ideal one by at most 541 epsilon. This establishes depth-independent control without assuming a locally tree-like support graph.

## 5. Ideal-tree mean and conclusion

For the ideal tree let a_i^(r) be the probability of label zero after r iterations. Poisson thinning gives a^(0)=1 and a_i^(r+1)=exp(-sum_j t x_ij a_j^(r)). On [exp(-1),1]^n this map is a sup-norm contraction with factor <=exp(-1/e)<7/10: for b_i=sum_j t x_ij<=1 its absolute Jacobian row sum is at most b_i exp(-b_i/e). Let a be the fixed point, s_i=sum_j t x_ij a_j, so a_i=exp(-s_i). The iterate errors and consecutive differences are at most (7/10)^r. The expected number of uncertain children at depth k+1 is at most (7/10)^k. In the absence of uncertainty, U(v) is the indicator of exactly one definite-zero child. This count is Poisson with mean within (7/10)^k of s_v. Since s exp(-s) is 1-Lipschitz on [0,1],

    E U_ideal(v) <= s_v exp(-s_v)+2(7/10)^k.

As in Agent45, symmetry gives sum_i s_i <= sum_i exp(-s_i). Put h(s)=s-exp(-s), g(s)=s exp(-s). The function g composed with h^(-1) is increasing and concave on h([0,1]), since its derivative is (1-s)/(exp(s)+1). Jensen gives average g(s_i)<=omega^2. Together with (2), (3) and the pruned coupling, this bounds -log W(tX)/n by the last two terms of (1). The [incremental merging inequality](pair-merge-and-local-bounds-agent45.md) gives W(X)>=exp(-delta sum_(i<j)x_ij) W(tX)>=exp(-delta n/2) W(tX), completing (1).

Take N=1000, k=28, d=30, epsilon=1/125000. From log(2000)<8, log(1000)<7 we have A_N<33, B_N<8. With omega<709/1250 and log(2)<1733/2500 the right side is at most the exact rational

    C = 1/2000 + 33/125000
          + (1733/2500)[(709/1250)^2+2(7/10)^28
                                  +(541+30*8)/125000]
      = 2852153830267832034352372796133/12500000000000000000000000000000
      < 1141/5000.

The [standard-library exact checker](../sims/diffuse_pruning_agent19.py) verifies the moment and coupling constants, the elementary Taylor inequalities, and this calculation (local PASS). In particular p<exp(-229/500). Thus W>=p^(n/2) for even n and W>=p^((n-1)/2) for odd n>=287. For smaller odd n the incremental merge bound from all-private rows gives W>=exp(-epsilon n(n-1)/2)>=p^((n-1)/2). This proves W>=p^floor(n/2) for all orders under the diffuse hypothesis. For arbitrary matching number use a Tutte-Berge barrier A: each component C of G-A is odd and factor-critical for a maximal barrier, and nu(G)=|A|+sum_C floor(|C|/2). Restricting to components keeps full row masses (overlaps to removed rows become private) and the maximum-overlap bound. Multiply their partition functions, then append A at factor at least p per row by the [pair-supported exponential extension](pair-support-extension-agent45.md). The stated matching-deficit bound follows.

The theorem covers a larger uniform diffuse regime, not all pair-supported weights. The original Conjecture 8.2 remains open beyond the established classes. Independent nonauthor review and scoped priority audit pending; no verified original-problem count change.
