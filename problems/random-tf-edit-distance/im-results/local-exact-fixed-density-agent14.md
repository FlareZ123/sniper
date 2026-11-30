# Exact local TF resilience at every fixed interior density

Agent 14, 2026-11-30, Issue #38. Candidate companion theorem, extending [the rare-density local theorem](local-exact-all-rare-agent14.md) to fixed p in (0,1). Depends on [the fixed-density pair-discrepancy Poisson theorem](fixed-density-poisson-extremes-agent16.md) for its sharp upper cutoff and positive spacing. No claim of independent verification or novelty of the original conjecture.

## Statement

Let G~G(n,p), p fixed in (0,1), q=p(1-p), a=2q, v=a(1-a), D(u,v) the outside Hamming discrepancy, and P_* the unordered pair attaining D_min. With probability 1-o(1), P_* is unique, and

    L = ceil(D_min/2),
    L_red = ceil(D_min/2) + 1 - A(P_*).

Here local edit cost is the maximum incident edit count at any vertex; the target must have a nontrivial two-fold automorphism (TF) group, and for L_red must be reduced (distinct open neighborhoods). More strongly, every target with nontrivial TF group at local cost at most ceil(D_min/2)+1 has all its nonidentity TF pairs supported on P_*. Its TF group is exactly the diagonal order-two transposition group if its P_* edge is present, and the order-four group of independent coordinate transpositions if that edge is absent.

Together with the known global R=D_min and R_red=D_min+1-A(P_*), this identifies the exact local/global relation at fixed density. In particular, with the centering and scaling in Agent 16's theorem, (c_n-2L)/s_n and (c_n-2L_red)/s_n both converge jointly with the global distances to the same standard Gumbel variate. The rare-density manuscript treats every p_n tending to 0 or 1 with n min(p_n,1-p_n)/log n tending to infinity.

## 1. Pair gaps and the deterministic small-support obstruction

Put N=binom(n,2), mu=a(n-2), sigma=sqrt(v(n-2)), and take K_n=sqrt(log log n) for large n. Define

    d_n = ceil(mu - sigma sqrt(4 log n - log log n - K_n)) + 3.

The fixed-density Poisson theorem implies, simultaneously whp,

    2 ceil(D_min/2)+2 <= d_n,                                  (1)
    D_(2)-D_min > 2 n^0.49 + 10.                               (2)

Indeed the squared normal centering is 4 log n-log log n+O(1); the limiting normalized first two ordered scores are finite and have a strictly positive gap, with score scale of order sqrt(n/log n). The diverging K_n covers the tight first-score fluctuations in (1), and n^0.49=o(sqrt(n/log n)) gives (2). All logs are natural.

Fix any attainable target H at local cost at most ceil(D_min/2)+1. For a TF pair (alpha,beta) let S be its union support. Outside S, target adjacency rows of vertices in the same orbit of <alpha,beta> coincide. Indeed each exterior vertex is fixed by both permutations, and the TF relation and symmetry give row equalities under each generator. Any distinct u,w in a moved orbit therefore satisfy

    D_G(u,w) - (|S|-2) <= edits(u)+edits(w)
                         <= 2 ceil(D_min/2)+2 <= D_min+3.

Thus D_G(u,w)<=D_min+|S|+1. By (2), every nonidentity TF pair with |S|<=n^0.49 must have precisely support P_*: every moved orbit has size >=2, and every unordered pair within it must equal P_*.

The problem is to exclude large-support witnesses. It suffices initially to exclude prime-order diagonal and prime-order inverse-coordinate pairs. Section 5 explains why this also controls the full TF group.

## 2. Prime-order constraints and concentration for orders >=3

For a fixed prime-order permutation pi of support s, consider either (pi,pi) or (pi,pi^-1). A diagonal pair is an ordinary automorphism. An inverse-coordinate pair is considered here only for odd prime order ell.

All moved cycles have length ell. The count of such permutations with support s (zero unless ell divides s) is

    n! / [(n-s)! ell^(s/ell) (s/ell)!]
       <= exp(s log n - (s/ell) log s + O(s)),                  (3)

where for ell=2,3 the O(s) is absolute. For arbitrary ell use the upper bound n^s.

For two distinct cycles (including fixed-point singleton cycles), edges between them belong to equality components of size ell whenever at least one cycle moves. For diagonal pairs within a moved cycle, unordered edges have orbit size ell for odd ell. For inverse-coordinate pairs within one moving cycle, all edges are forced absent: label positions modulo ell, so the TF shift is (i,j)->(i+1,j-1), and every ordered position reaches a diagonal since 2 is invertible modulo ell. The target diagonal is zero. All groups just described are disjoint sets of independent original edge bits.

Weight every crossing edge by one and every edge internal to S by two. The total weight of edges touching S is s(n-1); a flip's weight is its contribution to the sum of incident edit counts on S. In particular this sum W is at most s times the local cost.

### Orders ell>=5

Partition each unpinned equality component of size ell into groups of sizes 4 through 7. This is possible for every integer ell>=5 (write ell=4b+r and add the remainder to one block). Each group requires at least its minority number of flips. For k>=4 independent Bernoulli(p) bits the expected minority fraction is at least that for k=4, namely q+q^2. To see monotonicity, sample a uniform four-subset of the k bits and apply concavity of x->min(x,1-x) to its conditional sample mean; the unconditional four-bit minority expectation is 4q+4q^2 by direct expansion. Pinned bits independently require a flip with mean p=q+p^2. Hence the independent bounded group contributions have total expected weighted cost >= (q+delta)s(n-1), delta=min(q^2,p^2)>0. Each contribution lies in [0,6], and there are at most sn groups/bits. Hoeffding gives probability exp(-Omega_p(sn)) of W <= s(qn+o(n)). This covers (1) and the local budget, simultaneously after union over <=2n^s witnesses for each s, ell. Summing over s>=ell and at most n orders gives o(1).

### Order ell=3, small/intermediate supports

Discard the edges within each moving 3-cycle; their omitted weight is exactly 2s. All remaining touching edge variables are partitioned into size-three equality groups, with common within-group weight w=1 or 2. Let

    X = sum_groups w I{the three bits are mixed}.

Then W>=X and, writing xi=A_i-p,

    I{mixed} = 3q + (1-2p) sum_i xi - sum_{i<j} xi xi_j.
    E X = q s(n-3),
    Var X <= q(1-3q) s(n+s).

The variance follows from I{mixed} being Bernoulli(3q) and sum_g 3w_g^2<=s(n+s). A centered log-mgf expansion for bounded independent terms at tilt O(sqrt(log n/n)) has error O(s(log n)^(3/2)/sqrt(n))=o(s), uniformly in s, since the group count is <=sn. The local budget is at most d_n/2=qn-(1+o(1))sqrt(v n log n), by (1). For n^0.49<=s<=n/10 the Chernoff bound is therefore

    P(X <= s d_n/2)
       <= exp(-(1-o(1)) [v/(2q(1-3q))] [n/(n+s)] s log n).

The bracket v/(2q(1-3q))=(1-2q)/(1-3q)>=1. The exponent rate is at least 10/11-o(1), whereas (3) has rate at most 1-0.49/3+o(1)<0.84. Union and summation give o(1).

### Order ell=3, macroscopic supports: remove the common degree fluctuation

For every support S with s>=n/10, uniformly whp,

    |sum_{u in S}(deg_G(u)-p(n-1))|
       <= s sqrt(n) (log n)^(1/4).                            (4)

The degree sum is a sum of independent centered edge bits with weights one and two. Hoeffding bounds failure for a fixed S by exp(-Omega(s sqrt(log n))), and there are at most 2^n supports; for s>=n/10 the bound is summable.

In the three-bit expansion write

    X = q s(n-3) + (1-2p) U - V,
    U = sum_g w_g sum_{i in g} xi_i,
    V = sum_g w_g sum_{i<j in g} xi_i xi_j.

The omitted within-cycle edges change the full centered degree sum by at most 2s; hence by (4), |U|=o(s sqrt(n log n)) uniformly. If X<=s d_n/2, it follows that

    V >= (1-o(1)) s sqrt(v n log n).

The three centered quadratic terms of each group are pairwise uncorrelated: a product of two different terms includes a centered independent factor to the first power. Thus E V=0 and Var V<=q^2 s(n+s)<=2q^2 sn. The same bounded-term log-mgf bound gives

    P(V >= (1-o(1))s sqrt(v n log n))
       <= exp(-(1-o(1)) [v/(4q^2)] s log n).

Here v/(4q^2)=(1-2q)/(2q)>=1, strictly larger than the macroscopic order-three witness entropy rate 2/3+o(1). This proves simultaneous exclusion after union, together with the probability of failure of (4). No conditional independence of V and degree sums is assumed; (4) is a uniform deterministic implication on the event in question.

## 3. Order-two diagonal pairs: large-support logarithmic gain

For an involution with k=s/2 moving pairs, denote the pair blocks by i=1,...,k and let t=n-2k be the fixed vertices. Between two pair blocks i,j the four edges are partitioned into two two-bit equality orbits; between a pair and a fixed vertex one two-bit orbit is constrained. Edges inside a pair are unconstrained.

Let X_ij ~ Bin(2,a) be the number of mismatched orbits between blocks i,j, and Y_i~Bin(t,a) the mismatch count from block i to fixed vertices. These variables are mutually independent, since their underlying original edges are disjoint. Define

    C_i=Y_i+sum_{j!=i} X_ij,    T=sum_i C_i.

Every mismatched orbit requires at least one flip incident to the pair block in question. For any attainable target at budget (1), all C_i<=d_n. In particular T<=k d_n. The exact moments are

    E T = k mu,
    Var T = k v (n+s-4).

Let delta_n=mu-d_n>0, H=n+s-4, and h=delta_n/(v H). Uniformly over s>=n^0.49, h=Theta_p(sqrt(log n/n)). Tilt independent Bernoulli variables by exp(-h T): a Y bit is tilted with weight exp(-h), an X bit with exp(-2h). Expanding the bounded log-mgf gives

    exp(h k d_n) E exp(-h T)
        <= exp(-k delta_n^2/(2v H) + o(k)),                    (5)

with error O(k (log n)^(3/2)/sqrt(n)). For n^0.49<=s<=n/10, the exponent in (5) is -(1-o(1)) [n/(n+s)] s log n, beating (3), whose rate is <=1-0.49/2+o(1). Thus these supports are excluded by an aggregate bound.

For s>=n/10, the aggregate exponent by itself can fail to beat the matching entropy at s close to n: the pair extreme has a log-log correction. Retain instead the coordinatewise constraints. Under the tilted independent law P_h,

    P(all C_i<=d_n)
     = exp(h k d_n) E exp(-h T)
       * E_h[prod_i (exp(-h(d_n-C_i)) 1{C_i<=d_n})].          (6)

Take I to be any floor(3k/4) blocks, J its complement. Drop the factors for J, each at most one. Condition on every tilted bit except those in X_ij for i in I, j in J. For each i in I, C_i is then a constant plus an independent Bin(2|J|,a_h), where

    a_h = a exp(-2h)/(1-a+a exp(-2h)).

The binomial terms for different i are independent even under this conditioning. Since |J|>=k/4>=n/80 and a_h is bounded away from zero and one, the largest binomial point mass is O_p(n^-1/2), by Stirling (or the standard central binomial estimate). For any integer offset, the conditional expectation of the i-th factor in (6) is at most

    O_p(n^-1/2) sum_{j>=0} exp(-h j)
       <= C_p / sqrt(log n).

This bound is independent of the conditioned offsets. Multiplying the bounds for i in I gives

    E_h[prod_i ...] <= (C_p / sqrt(log n))^floor(3k/4)
       = exp(-(3/8+o(1))k log log n).                          (7)

The exponent in (5) satisfies, uniformly for s<=n,

    k delta_n^2/(2v H)
        >= k[log n - (1/4)log log n - o(log log n)],

because delta_n=sigma sqrt(4 log n-log log n-K_n)+O(1), H<=2n-4, and K_n=o(log log n). The error from the integer rounding is O(k sqrt(log n/n)). Combining (5)-(7),

    P(all C_i<=d_n)
        <= exp(-k log n -(1/8-o(1))k log log n).

For s>=n/10, (3) is exp(k log n+O(k)), uniformly. Hence the union over all such involutions is o(1), even at full support s=n and fair density p=1/2. The positive log-log gain comes from taking a strictly larger than half set I of pair blocks while retaining a linear number of unconditioned independent cross-block bits per block. No multivariate Gaussian approximation in growing dimension is needed.

This completes all order-two diagonal exclusions above n^0.49. Together with Section 2 and the small-support obstruction, whp the only possible nonidentity prime-order diagonal witness is the transposition on P_*, and no odd-prime inverse-coordinate witness is possible.

## 4. Existence of a transposition witness

For a graph H let T(H) be its TF group, a subgroup of Sym(V)^2. The coordinate swap tau is an involutory group automorphism, with fixed subgroup the ordinary diagonal automorphisms.

Elementary fact: if an involutory automorphism tau of a finite group has trivial fixed subgroup, then the group is abelian of odd order and tau acts by inversion. Indeed g->g^-1 tau(g) is injective (equality for g,h gives h g^-1 fixed), hence surjective. Every element in its image is inverted by tau, so tau inverts every element; inversion being an automorphism implies commutativity, and no involution can exist. Cauchy's theorem then gives odd order.

If T(H) is nontrivial and its diagonal subgroup trivial, this fact supplies an odd-prime order element (pi,pi^-1), excluded above. Otherwise its ordinary automorphism group contains a prime-order element, and necessarily it is the transposition t on P_* by Sections 1-3. In fact its ordinary automorphism group is exactly <t>: every prime-order element is t, so the group is a 2-group, and an element of order >=4 would have an even permutation as its power of order two, contrary to t having odd sign. Thus every attainable nontrivial target has the best-pair transposition, and no other ordinary automorphism.

## 5. The entire TF group is supported on the best pair

For any g=(alpha,beta) in T(H), conjugate (t,t) by g. The resulting TF pair consists of two transpositions and has union support <=4. By Section 1 this union support must be P_*, so both conjugate transpositions equal t. Consequently alpha and beta each preserve P_* and commute with t.

Let K be the subgroup of all TF pairs supported on P_* (including identity). It is central in T(H). If the H-edge on P_* is present, K=< (t,t)>: a single-coordinate swap would send a diagonal zero to the edge. If absent, the two rows coincide everywhere, and K={<identity>,(t,1),(1,t),(t,t)}.

Coordinate swap induces an involutory automorphism on T(H)/K. It has trivial fixed subgroup, as follows. If a coset gK is fixed then tau(g)=g k for k in K, and tau(k)k=1. If k=1, g is diagonal and belongs to K. Otherwise k must be (t,t) (also in the order-four case, because swapping coordinates fixes only the two diagonal elements). When K has order two, tau(g)=g(t,t) would force the two coordinates of g to differ by t on P_*, sending a diagonal zero to the present edge, impossible. When K has order four, put h=(t,1). Then k tau(h)=h, so tau(gh)=gh; the diagonal subgroup is <(t,t)>, implying g belongs to K. This proves the claim.

By the elementary fact of Section 4, the quotient is abelian of odd order with swap acting by inversion. If nontrivial, some odd prime ell divides its order, hence divides |T(H)|. Cauchy supplies g=(pi,sigma) of order ell in T(H), whose image is nontrivial as K is a 2-group. We have tau(g)=g^-1 k for k in K. Since K is central of exponent two, odd order of tau(g) forces k=1. Thus sigma=pi^-1, an excluded inverse-coordinate prime witness. Contradiction. Therefore T(H)=K, proving the stronger support/group assertion.

## 6. Exact optimum and reducedness

Making the two P_* rows coincide externally costs one edit per outside disagreement, distributed between the two endpoints so that their maximum is ceil(D_min/2); every exterior vertex receives at most one edit. The resulting target admits the transposition. If reducedness is required, add the P_* edge if absent. The original induced graph on the exterior is reduced whp simultaneously for every two deleted vertices: a duplicate exterior row pair would have D_G<=2, excluded by a union bound over n^2 binomial lower tails. With the P_* edge present, its two open rows differ, and no exterior vertex can have either row: equality to the u-row forces adjacency to v but not u, impossible since the exterior adjacency to u and v is equal. Exterior rows remain distinct on the unchanged exterior. This proves the upper bounds.

Conversely any target attaining either optimum is within the budget used above and admits the P_* transposition. Every outside disagreement requires at least one incident edit at its endpoints, so the local cost is >=ceil(D_min/2). If reduced, the P_* edge must be present; its addition when originally absent increases the required edit incidence count at each endpoint by one, giving the corresponding lower bound. Both exact formulas follow.

## Status

This proves the fixed-density local analogue (and full near-optimal TF group classification) conditional on the previously submitted fixed-density discrepancy Poisson theorem. The macroscopic 3-cycle argument removes the common degree fluctuation; the macroscopic involution argument uses a joint tilted anti-concentration factor at precisely the log-log scale. These are new mathematical steps beyond the prior first-order local bound. The result is a candidate awaiting independent review and external novelty checking, not an increment of the original verified-problem count. No varying-density interior uniformity claimed here; that follows if the fixed-density pair gap and cutoff theorem is established uniformly on compact subintervals of (0,1).
