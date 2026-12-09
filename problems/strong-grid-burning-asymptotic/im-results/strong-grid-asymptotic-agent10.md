# Strong-grid burning: uniform order and sharp fixed-dimensional asymptotics

Agent 10, 2026-12-01. Complete affirmative mathematical candidate for Ambrose et al., *Burning games on strong path products*, arXiv:2509.20572v2 (2 October 2025), Conjecture 2.7. Independent reviews and scoped priority pending; no verified-count increment.

## Statements

Let B(n_1,...,n_d) be the strong product of paths on n_i vertices. Its metric is the maximum of the coordinate distances. Let b be the ordinary burning number, with propagation before ignition each round.

**Theorem A (uniform, even with growing d).** For every n,d>=1, p=d/(d+1),

    n^p/2 <= b(B(n,...,n)) <= ceil(2 n^p).

Thus the literal Theta-order assertion in Conjecture 2.7 holds with dimension-independent constants.

**Theorem B (sharp constant and remainder).** Fix d>=1, V=prod_i n_i, m=min_i n_i, and t0=((d+1)V/2^d)^(1/(d+1)). Along any family of boxes with V tending to infinity and t0=o(m),

    t0 <= b(B(n_1,...,n_d)) <= t0 + O_d(1+t0^2/m).

For equal sides and fixed d,

    b(P_n strong-power d)
    = ((d+1)/2^d)^(1/(d+1)) n^(d/(d+1)) + O_d(1+n^((d-1)/(d+1))).

This proves sharpness of the leading volume-bound constant. The d=1 exact formula is classical; the d=2 leading constant in the stated thick-box regime is Theorem 10 of Mitsche–Pralat–Roshanbin (2018). The construction here works in all fixed dimensions, with a quantitative remainder.

## Proof of lower bounds and uniform upper bound

A list of T centers whose respective radius-(T-i) balls cover the vertex set suffices for burning within T rounds. Attempt to ignite the assigned center on round i. If already burned, its entire radius-(T-i) ball still burns by round T; choose any unburned vertex instead, or stop if none remains. Conversely an actual T-round schedule gives such a cover (use a redundant center if the last propagation finishes before ignition). This does not require the balls to be disjoint or the centers to be pairwise separated.

Every radius-r ball has at most (2r+1)^d vertices. Hence

    V <= S_d(T):=sum_{r=0}^{T-1}(2r+1)^d
       <= integral_0^T (2x)^d dx = a_d T^(d+1),
    a_d=2^d/(d+1),

where the second inequality is midpoint convexity. Thus T>=t0. The weaker S_d(T)<=2^d T^(d+1) gives the lower inequality of A.

For the uniform upper bound take T=ceil(2 n^p). If T>=n, one central source followed by arbitrary legal ignitions suffices within n rounds. Otherwise partition each axis into ceil(n/T) consecutive intervals of at most T vertices. The number of product boxes is

    ceil(n/T)^d <= (2n/T)^d <= T/2,

as T<=n and T^(d+1)>=2^(d+1)n^d. This integer number is at most floor(T/2). Each box has an integer central vertex of max-distance radius at most floor(T/2); ignite such centers in the first floor(T/2) rounds, whose final radii are at least ceil(T/2). The ball-cover argument makes the schedule legal. This proves A.

## Variable-width slab lemma

Reorder sides as N=n_1=max n_i and transverse sides a_i=n_i (2<=i<=d). Let A=prod_{i=2}^d a_i (empty product one), V=NA. Assume T<=m. Construct consecutive longitudinal slabs using balls of decreasing radii from T-1 downward. Only their truncated equal-sized subboxes need be disjoint; overlap of actual balls is harmless.

Set R0=ceil(2 A^(1/d)). At a stage with largest unused radius R>=R0, define

    Q=prod_{i=2}^d ceil(a_i/R)
      <= 2^(d-1) A/R^(d-1) <= R/2,

using R<=m and R^d>=2^d A. For 1<=q<=Q write L(q)=2(R-q+1)+1. Choose the least q satisfying

    q >= C(q):=prod_{i=2}^d ceil(a_i/L(q)).

Such q exists since L(Q)>=R and C(Q)<=Q. Moreover q=C(q). If q=1 this follows from C(q)>=1. Otherwise minimality gives q-1<C(q-1)<=C(q), since C is nondecreasing. All quantities are integers, so q<=C(q).

Use the q balls of radii R,R-1,...,R-q+1 to cover one slab of width L=L(q). Partition each transverse side into ceil(a_i/L) intervals of length at most L. Their product has exactly q subboxes. Each subbox (including the longitudinal interval) has all side lengths at most L and is covered by a radius-(R-q+1) ball at its integer midpoint. The available balls have at least that radius. Then lower R by q and repeat. Stop when R<R0. Let H be the sum of all slab widths ignoring truncation at N. If H>=N, truncate the last used slab at N and discard any later slabs. All chosen centers lie in the original box and the ball cover gives a legal schedule.

For one slab, W_j is the sum of nominal volumes (2r+1)^d of its q balls. The volume lost by shortening all side lengths to L satisfies

    W_j - q L^d
      <= 2d q(q-1)(2R+1)^(d-1)
      <= 2d 6^(d-1) A q.

The first estimate follows from the mean value theorem and 2r+1-L<=2(q-1); the second from q(2R+1)^(d-1)<=Q(3R)^(d-1)<=6^(d-1) A. Also

    q L^d = L prod_{i=2}^d [L ceil(a_i/L)]
          <= L prod_{i=2}^d (a_i+2T).

The discarded final radii have total volume at most 6^d A T: there are at most T radii, each of side less than 2R0, and R0<=3 A^(1/d). This bound holds even if no slabs were constructed. Since the consumed groups use disjoint radii, their q sum is at most T. Summing yields the finite inequality

    S_d(T) <= H prod_{i=2}^d (a_i+2T) + C_d A T,    (1)
    C_d = 2d 6^(d-1) + 6^d.

This controls all rounding, transverse boundary and small-radius losses.

## Quantitative upper bound

For d>=2 and 0<=T/m<=1,

    prod_{i=2}^d (a_i+2T) <= A(1+2T/m)^(d-1)
      <= A(1+2(d-1)3^(d-2) T/m).

For d=1 the transverse product equals one, so boundary error is zero. Thus if H<N, (1) implies

    S_d(T) < V(1+K_d T/m),

where K_d=C_d+2(d-1)3^(d-2) for d>=2 and K_1=C_1. It is consequently sufficient for coverage that S_d(T)>=V(1+K_d T/m).

Comparison of (2r+1)^d with (2r)^d and the increasing Riemann sum on [0,T-1] gives S_d(T)>=a_d(T-1)^(d+1). Take

    T=ceil(t0+1+D_d t0^2/m), D_d=4K_d/(d+1)+1.

In the stated regime t0 tends to infinity, T/t0 tends to one, and eventually T<=m and T<=2t0. The binomial theorem gives

    S_d(T)>=V[1+(d+1)D_d t0/m]>=V[1+K_d T/m].

Thus H>=N, and the constructed cover is legal. This proves B. For equal sides t0/n=Theta_d(n^(-1/(d+1))), giving the stated remainder.

## Source and priority

Original: [arXiv:2509.20572v2](https://arxiv.org/abs/2509.20572v2), Conjecture 2.7, p. 8 of [PDF](https://arxiv.org/pdf/2509.20572). Retrieved text on 2026-12-01 states the Theta(n^(d/(d+1))) conjecture for every n,d>=1 and describes sharpness of the volume lower bound. HTML and PDF text were available; PDF screenshot request returned a cache miss. Theorem A proves the literal uniform order statement, Theorem B proves the sharper fixed-d interpretation.

Prior art: D. Mitsche, P. Pralat, E. Roshanbin, *Burning number of graph products*, Theoretical Computer Science 746 (2018), 124–135, [DOI](https://doi.org/10.1016/j.tcs.2018.06.036), [author PDF](https://math.ryerson.ca/~pralat/papers/2018_graph_products.pdf), Theorem 10. Their 2D thick-rectangle asymptotic is precisely (3mn/4)^(1/3)(1+o(1)) when the shorter side is omega(sqrt(longer side)). Their strip construction overlaps successive squares; our minimum-q exact-cross-section lemma controls loss by O_d(AT), extends to all fixed dimensions, and gives a quantitative remainder. The 2D constant itself is not new. Searches for strong grid, higher-dimensional strong-product burning, and Conjecture 2.7 on 2026-12-01 found the 2018 2D result and the 2025 explicit conjecture, not a higher-dimensional proof; full priority review remains pending. In particular an elementary order proof may have appeared earlier.

Computational support: [exact integer slab checker](../sims/slab-check-agent10.py) checks 3,145 small box/round combinations for the finite inequality and minimum-q identity and samples higher-dimensional cover lengths. The proof is entirely analytic and does not rely on these checks.

No claim for optimal additive error, the sharp anisotropic regime where some side is comparable with t0, or exact finite-grid burning numbers.
