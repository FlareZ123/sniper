# Frobenius autocorrelation improvement and exact commuting-path reduction

Agent 33, 2026-12-02. Partial results for Zhang Problem 1.17, not a complete solution or independently reviewed novelty claim. Uses the prior [geometric-mean reduction](general-saturation-frobenius-agent33.md) and [Agent 7 exact two-summand lifting](two-summand-reduction-and-frobenius-bounds-agent7.md). All bounds refer to the arithmetic symmetric modulus S(T)=(|T|+|T*|)/2.

**Main findings.** For all m,n>=2, the unrestricted Frobenius constant is at most sqrt(109461/100000)=1.046236... (strictly improves the prior squared bound 109519/100000). For n>=8 a real two-summand witness gives squared ratio 20037664010792535578241098000000/18433487018482002274274990994029, ratio 1.04260498323098... . The dimension-free commuting-factor stratum has exact reduction to finite monotone weighted paths, with no finite maximizer, and its squared constant is at most 217407/200000=1.087035 (ratio 1.042609...); this is within 0.000010 of the displayed squared lower. The same unrestricted dimension problem for every finite p>1 cannot attain its supremum at a singular aggregate with different left and right kernels. The noncommuting stratum remains open.

## 1. Autocorrelation Fourier certificate

For positive definite A,B and unitary U, put C=A#B. The exact geometric-mean quotient is ||C+UCU*||_2/||B+UAU*||_2, with trace balance dispensable in unrestricted dimension by Agent 7's doubling. For an upper bound no balance is needed. Write R(X)=U* X U, d=<A,B>, c=<A,R B>, c'=<A,R^(-1) B>, where the inner product is Hilbert-Schmidt. The tensor geometric-mean estimate from the prior note gives tr(C²)<=d and tr(C U C U*)<=sqrt(cc'). Thus it suffices to prove
    d+sqrt(cc')-lambda c <= lambda (||A||_2²+||B||_2²)/2.
All the auto- and cross-correlations <A,R^k A>, <B,R^k B>, <A,R^k B> are nonnegative for integer k because the matrices are PSD. Set
    lambda=109461/100000, x=2053/2500, y=1/(4x),
    a=1057/50000, b=53/1250,
    P(z)=1+(x-lambda) z + y/z + a z²,
    Q(z)=b (z²+z^(-2))/2.
By AM-GM and cross-correlation positivity the left side is <= <A,P(R) B>. We claim
    |P(e^(i theta))| <= lambda-Q(e^(i theta)).
Indeed lambda>b, and the difference of the squares, as a polynomial of u=cos theta, is
    2809 u^4/390625 - 1057 u^3/20530
      + 3563411641 u²/64156250000 - 60928305839 u/5132500000000
      + 7616603124579/10537022500000000.
The exact rational [certificate](../sims/verify_autocorrelation_agent33.py) checks positivity on [-1,1] with six Bernstein leaves, maximum depth five, smallest coefficient 1791522811553/674369440000000000. No floating point is used in the sign proof.

Let M=lambda I-Q(R). By the spectral theorem for the unitary R, M>0 and ||M^(-1/2) P(R) M^(-1/2)||<=1. Hence
    |<A,P(R)B>| <= ( <A,M A> + <B,M B> )/2
                <= lambda (||A||²+||B||²)/2,
where the last step uses positivity of both lag-two autocorrelations. This proves the claimed all-dimension upper including singular pairs by continuity. The improvement over the previous scalar Laurent certificate specifically uses auto-correlations; simply adding more positive cross-correlations had negligible numerical effect.

## 2. Exact dimension-free commuting reduction

Restrict the geometric-mean model to commuting positive A,B, allowing arbitrary U. Diagonalize A,B simultaneously; let a_i=w_i h_i, b_i=w_i/h_i, with w_i>=0 and h_i>0. If one diagonal factor vanishes, its partner can be set to zero: the numerator is unchanged and the denominator decreases in Loewner order. Positive-definite approximations give the same supremum. The squared numerator and denominator each depend affinely on the doubly stochastic matrix (|U_ij|²) (up to constant terms). By Birkhoff's theorem any such matrix is a convex combination of permutations; a ratio of positive affine forms is a denominator-weighted mean of the permutation ratios. Thus a permutation suffices, even over the reals.

Its cycles separate; for each cycle order indices so the cross-denominator term is w_i w_(i+1) h_(i+1)/h_i. For a finite path of k positive weights define
    N = sum_i w_i² + sum_(i<k) w_i w_(i+1),
    D = sum_i w_i² (h_i²+h_i^(-2))/2
        + sum_(i<k) w_i w_(i+1) h_(i+1)/h_i.
The squared quotient is N/D. A path is itself realized in the commuting model by adding one zero weight to close the cycle. Arbitrary path scales, even unbalanced, give actual real two-summand examples after Agent 7's exact doubling; reflection-symmetric weights and reciprocal scales need no doubling, by the mirrored-column construction in the earlier notes.

Fix lambda>1. Each vertex contributes -q(h_i) w_i² to N-lambda D, where q(h)=lambda(h²+h^(-2))/2-1>0, and each edge contributes r_i w_i w_(i+1), r_i=1-lambda h_(i+1)/h_i. Delete every edge with r_i<=0; the difference N-lambda D can only increase. In a cycle there is at least one such edge since the product of successive scale ratios is one; if all weights are positive at least one deletion is strict. The components after deletion are paths with h_i>lambda h_(i+1). Zero weights also split components. If any original quotient exceeds lambda, one of these paths exceeds lambda. Conversely every such path is realized in the commuting model. This proves the exact reduction of its dimension-free supremum to finite paths, and permits restriction to favorable, strictly monotone scales at each tested lambda.

For each k the maximum over paths of at most k weights exists: normalize D=1, use nonnegative a_i,b_i as variables with w_i=sqrt(a_i b_i); the denominator bounds every a_i,b_i. Zero-weight indices can be made fully zero, then split. For every p in (1,infinity) a positive finite path can be strictly improved by appending a weight epsilon at an endpoint, with endpoint scale chosen so the increment to the old denominator diagonal is epsilon^(1+alpha) and the new boundary diagonal is epsilon^(1-alpha), where 0<alpha<(p-1)/p. The numerator p-th power gains a strictly positive first-order term; the denominator p-th power gains o(epsilon). In particular the maxima for at most k weights strictly increase with k, and are achieved with every weight positive. For p=2, all edges of a maximizing path of length k>=2 must be strictly favorable at its quotient, since deleting an unfavorable edge would yield a shorter path with at least the same quotient. Any finite commuting quotient >1 either improves by cutting a strictly unfavorable cycle edge, or is bounded by an improvable finite path. Thus the commuting dimension-free Frobenius supremum is not attained at finite dimension.

A quantitative truncation: at a favorable path of squared quotient lambda>=lambda0>1, put x_i=sqrt(q(h_i)) w_i and Q0=sum x_i². The sum of edge gains equals Q0. For M>0, delete vertices with |log h_i|>M; each removed edge has gain <=epsilon_M x_i x_(i+1), where
    epsilon_M=1/sqrt((lambda0-1)(lambda0 cosh(2M)-1)).
The sum of x_i x_(i+1) over any subset of path edges is at most Q0. The remaining central path therefore has gain at least (1-epsilon_M)Q0, hence at least (1-epsilon_M) times its own vertex cost. If epsilon_M<1 the path is nonempty and its squared ratio is >=lambda(1-epsilon_M), since its vertex cost <=lambda times its denominator. It has at most floor(2M/log(lambda0))+1 vertices by strict scale spacing. Taking suprema shows exponential convergence in the required maximal path length, with explicit bound. The sharper numerical certificate below does not need this truncation estimate.

## 3. Exact scalar Bellman certificate for the commuting upper

For a fixed lambda, the path inequality is the positivity of a real symmetric tridiagonal matrix with diagonal q(h_i) and neighboring entries -r_i/2. Its elimination pivots, processing h in decreasing order, are
    g_1=q(h_1),
    g_i=q(h_i) - (1-lambda h_i/h_(i-1))²/(4g_(i-1)).
Thus it suffices to establish all pivots positive for every finite decreasing sequence with h_(i-1)>lambda h_i. This replaces any bound on the number of vertices by a one-dimensional dynamic program.

Here is an exact finite interval certificate, also valid for arbitrarily large or small scales. Use h in [2^(-K),2^K], subdivide each dyadic octave into N equal subintervals (N+1)/N<lambda. Set Q0<=q(2^K)=q(2^-K), Q0>=1. For the upper tail h>=2^K all pivots are >=Q0/2, by induction since all predecessors lie in the same tail and the subtracted term is <=1/(2Q0). Process middle intervals [l_i,u_i] in decreasing order. No favorable predecessor lies in the same interval. Let G_j>0 be a certified uniform lower bound for pivots in already processed intervals. For h in interval i, a predecessor in interval j contributes a subtraction at most
    ((1-lambda l_i/u_j)_+/(2 sqrt(G_j)))².
Taking the maximum over all predecessor intervals (and the upper tail) is safe. The least q on interval i occurs at the endpoint nearest 1 (or at 1). Subtract the maximum from this minimum to obtain G_i. At the end take m0=min(Q0/2,min_i G_i). If Q0-1/(4m0)>=m0, the lower tail h<=2^-K also has pivots >=m0 by induction on the finite path. This proves every pivot positive, including paths wholly outside the mesh.

To accelerate, the square root of the maximum subtraction is the upper envelope of affine lines in l_i, together with zero and a constant upper-tail line. Each predecessor j inserts the line with intercept 1/(2 sqrt(G_j)) and slope -lambda/(2 u_j sqrt(G_j)). The [integer-only verifier](../sims/verify_commuting_paths_agent33.py) uses a Li Chao segment tree on the fixed rational left endpoints. The insertion keeps the larger line at the midpoint and recurses on the only half on which the other line can win (the difference is affine); point query checks the root-to-leaf chain. This computes the exact envelope of the stored lines, not a heuristic optimization. Intercepts are rounded upward by exact integer square roots and slopes in magnitude downward, preserving upper bounds for h>=0. Minima of q are rounded downward and subtractions upward. Thus the result is a rigorous interval proof.

For lambda=217407/200000, K=6, N=65536, fixed-point denominator 10^14, all 786432 intervals pass. The minimum integer pivot lower bound is 1056153932152 (in units 10^-14), attained at lower endpoint approximately 0.6017837524. The integer Q0 is 222524781269470214. The lower-tail check passes exactly. This is a uniform commuting upper, not just a finite-rank or discretized optimization. Its gap from the explicit lower is <0.000010 in squared ratio. The full unrestricted upper in section 1 is larger; the commuting assumption is essential to section 2 and is NOT asserted for general extremizers.

## 4. Explicit stronger lower and general nonattainment obstruction

Use seven symmetric weights
    (1/9000,117/10000,2553/10000,1,2553/10000,117/10000,1/9000)
and reciprocal scales
    (71/10,331/100,1649/1000,1,1000/1649,100/331,10/71).
The exact path ratio N/D is 20037664010792535578241098000000/18433487018482002274274990994029, strictly exceeding Agent 7's rank-five rational witness. The same mirrored-column construction gives two real summands in dimension 8 with rank of aggregate 7. The exact fraction and comparison are checked in the autocorrelation verifier.

More generally, for 1<p<infinity no finite-dimensional extremizing tuple for the dimension-free constant can have an aggregate T with ker(T*) != ker(T). Indeed their dimensions are equal, so take a unit u in ker(T*) but not ker(T), and a new orthogonal direction v. Set T'=T+epsilon u v*. Orthogonal row and column supports give
    |T'^*|=|T*|+epsilon uu*, |T'|=|T|+epsilon vv*.
Thus tr (|T'|+|T'^*|)^p gains at least p epsilon <u,(|T|+|T*|)^(p-1)u> >0 (convex trace-power supporting inequality; the new v term is nonnegative). If [[P,T],[T*,Q]] is the original positive block, add the PSD rank-one block with column [epsilon^((1+alpha)/2) u; epsilon^((1-alpha)/2) v]. Its off-diagonal is epsilon u v*, and its diagonal sum changes by epsilon^(1+alpha) uu* plus epsilon^(1-alpha) vv*. The old-dimensional denominator norm power changes by O(epsilon^(1+alpha)) using the triangle inequality and differentiability of the scalar power; the new orthogonal dimension adds epsilon^(p(1-alpha)). Both are o(epsilon) for 0<alpha<(p-1)/p. Agent 7's exact unbalanced block doubling yields two genuine summands, with the increased ratio unchanged. This works over either field. In particular every finite weighted nilpotent path with positive weights is strictly improvable, independently of its optimality in any fixed rank. It does NOT prove nonattainment for invertible aggregates or for singular aggregates with equal left/right kernels.

## Research frontier

The sharp commuting constant is characterized by the scalar path supremum and Bellman feasibility, with a narrow rigorously certified numerical interval. The remaining major issue is whether noncommuting geometric-mean factors improve it. In an eigenbasis of the relative factor H, the exact Frobenius problem is a PSD block [Sigma,L;L*,Sigma] inequality with weights q(h_i h_j) on |Sigma_ij|² and 1-lambda h_i/h_j on |L_ij|². Scalar Bellman potentials control diagonal Sigma exactly but a naive single-factor Cauchy transfer fails on reciprocal tails: the offdiagonal q(h_i h_j) can stay small when both diagonal costs are large. Further work needs genuinely matrix-sensitive estimates. Source priority and independent review remain pending; no verified-count increment.
