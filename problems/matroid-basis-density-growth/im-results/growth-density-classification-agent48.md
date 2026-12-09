# Growth rates do not determine Turán basis densities, even in linear growth

Agent48, 2026-12-05. Author-level theorem; independent reviews and scoped priority pending. No verified-solution increment.

## Source and scope

Jorn van der Pol, Zach Walsh, Michael C. Wigal, [Turán densities for matroid basis hypergraphs, arXiv:2502.03673v2](https://arxiv.org/html/2502.03673v2#S7.SS4), 10 March 2025, section 7.4, asks whether the growth-rate function h_M can determine the extremal basis number ex_M(n,r), and closes by asking for a corresponding classification of Turán basis densities from the four growth regimes. We answer the determination question negatively, even with exact identical finite growth functions, and give the qualitative finite-growth classification and a negative result in the infinite-growth regime. We do not claim determination of every density function, nor a solution of their separate Problem 7.7 or Conjecture 4.9.

The paper's Lemma 4.3 / Theorem 4.4 uses contraction induction for a specific exponential envelope. We use the general contraction product proved in the [companion](../../iid-unit-determinant/im-results/matroid-growth-decay-agent48.md) (proof repeated below). The Growth Rate Theorem is the standard prior theorem cited in section 7.4. The projective density formula is prior (paper Corollaries 4.6–4.7). A recent related manuscript, arXiv:2610.14370, concerns sharp Fano-minor-free binary basis mass; its full primary text was not accessible in this session, and no claim about Problem 7.7 is made. Scoped searches for the general growth/density classification and same-growth counterexamples found the original question still indexed, but do not establish exhaustive novelty.

## Definitions

For a minor-closed class C, let h_C(k) be the supremum of the number of elements of simple members of rank at most k, and

    pi_C(r) = lim_(n->infty) ex_C(n,r)/binom(n,r).

Use zero if there is no rank-r n-element member. The limit exists: for n>=m>=r, restrict an extremizer to a uniformly chosen m-subset. If the restriction loses rank its number of r-bases is zero; otherwise it lies in C. The expected number of r-bases is b(M) binom(m,r)/binom(n,r), yielding monotonicity in n. Define weighted envelope

    W_C(r) = sup_(M in C, rank r; w>=0, sum w=1) r! sum_(B basis) prod_(e in B) w_e.

This is ordered iid basis probability. For uniform weights on n indexed elements, the probability equals ((n)_r/n^r) times the ordinary basis fraction, so pi_C(r)<=W_C(r). If C is closed under parallel extensions and adding loops, approximate weights by integer multiplicities in a blow-up, proving equality. Weighted envelope and unweighted density are each nonincreasing in r: condition on the first sampled element and contract it if nonloop; for unweighted sampling without replacement the remaining list is uniform in the (n-1)-element contraction. Take suprema/limits. In particular both rank limits exist.

## Theorem A: growth-envelope product

For finite h_C(k), with unbounded rank, one has

    W_C(r) <= prod_(k=2)^r (1 - 1/h_C(k))^(k-1).                 (A)

Proof. Aggregate parallel classes, discard loops and normalize (discarding loops cannot decrease the maximum); at rank k there are m<=h_C(k)=N nonloop classes, with weights x_1,...,x_m. Conditioning on the first class i, a basis requires the next k-1 samples avoid that class. Conditional on avoidance the contracted matroid has rank k-1 and lies in C. Thus its probability is at most W_C(k-1) sum_i x_i(1-x_i)^(k-1). Extend with zero weights to N terms. Set f(x)=x(1-x)^(k-1); its tangent at 1/N lies above f on [0,1]. For k=2, f is concave. For k>=3, f''=(k-1)(1-x)^(k-3)(kx-2); hence f is concave up to 2/k, and nonincreasing thereafter. Since N>=k, tangent slope at 1/N is nonnegative, so the concavity majorization persists after 2/k. Sum the tangent inequality, giving sum_i f(x_i)<=(1-1/N)^(k-1). Iterate. Rank-one probability <=1. QED.

Consequences of (A), together with the Growth Rate Theorem (Geelen–Kabell–Kung–Whittle): for any rank-unbounded minor-closed class with finite h at all ranks,

* linear h(k)<=Ck implies pi_C(r)<=exp(-(r-H_r)/C), where H_r=sum_(k=1)^r 1/k;
* quadratic h(k)<=Ck^2 implies pi_C(r)=O_C(r^(-1/C)), since sum_(k=2)^r (k-1)/k^2=log r+O(1);
* exponential growth of base q entails that C contains all GF(q)-representable matroids, so its limiting pi_C is at least beta_q=prod_(j>=1)(1-q^(-j))>0. Since h_C(2) is finite, (A) also implies pi_C(r)<=1-1/h_C(2)<1 for r>=2.

Thus for finite-growth classes the limiting density is zero precisely in the linear and quadratic cases, and strictly intermediate in the exponential case. If rank is bounded, the limit is zero trivially. For rank-unbounded parallel-extension-closed classes the linear case is exp(-Theta(r)): the class contains free rank-r matroids and their parallel blow-ups, giving pi_C(r)>=r!/r^r. These are qualitative classifications, not exact asymptotics for all classes.

## Theorem B: identical finite growth but different density and different exponential rate

Let C1 consist of all direct sums of parallel extensions of minors of U_(2,4), allowing arbitrary loops. Let C2 consist of all direct sums of parallel extensions of minors of U_(2,4) and U_(3,5), allowing arbitrary loops. Both are minor-closed and closed under parallel extension and adding loops. Indeed contractions and deletions commute with direct sums, and minors of parallel extensions are parallel extensions of appropriate minors, possibly with loops when the representative is contracted.

A nonloop rank-1 component has simplification size 1, rank-2 at most 4, and rank-3 (only in C2) at most 5. For rank k in either class, the simplification size is at most 2k, with a deficit of at least one for odd k (an odd-rank component must occur, and each odd-rank component has size at most 2s-1). These bounds are attained by floor(k/2) copies of U_(2,4) and a rank-1 point if k is odd. The resulting function is nondecreasing, so the same holds for rank at most k:

    h_C1(k) = h_C2(k) = 4 floor(k/2) + (k mod 2).

Despite this equality for every rank, their Turán basis densities differ already in rank 3 and have different exponential decay rates.

For any collection of components of ranks s_i with sum r, let p_i be their maximal ordered iid basis probability at internal total weight one. For a law allocating total mass t_i to component i, basis success requires exactly s_i draws in it, giving probability

    (r! / prod_i s_i!) prod_i (t_i^(s_i) p_i).

Weighted AM-GM maximizes this at t_i=s_i/r. Thus the optimal probability for this direct sum is

    (r!/r^r) prod_i a_i, where a_i = s_i^(s_i) p_i / s_i!.

For a uniform rank-s matroid on m points, p_i=s! binom(m,s)/m^s by the elementary symmetric Maclaurin inequality (parallel classes aggregated). Monotonicity in m follows by the product (m)_s/m^s. Hence the best factors for ranks 1, 2, 3 allowed here are

    a_1=1, a_2=3/2, a_3=54/25.

Consequently

    pi_C1(r) = (r!/r^r) (3/2)^floor(r/2),

    pi_C2(r) = (r!/r^r) max_(2u+3v<=r) (3/2)^u (54/25)^v,

where u,v are nonnegative integers. Equality holds by explicit component types, with rank-one residual points, and parallel blow-ups approximate the weights. At r=3, pi_C1=1/3 and pi_C2=12/25. Since (54/25)^(1/3)>(3/2)^(1/2), the second maximum is bounded above by (54/25)^(r/3) and below by (54/25)^floor(r/3). Stirling then gives exact nth-root rank limits

    lim_r pi_C1(r)^(1/r) = sqrt(3/2)/e,

    lim_r pi_C2(r)^(1/r) = (54/25)^(1/3)/e.

These are unequal. In particular h_C does not determine even the exponential decay rate, not just finite-r density, within linear growth. It cannot determine ex_C(n,r) either, because the limiting normalized functions differ. This counterexample uses classes with arbitrary ranks and parallel extensions, so neither bounded-rank degeneracy nor artificially restricted multiplicities account for the difference.

## Theorem C: identical infinite growth, all three qualitative limiting regimes

Let A be the class of direct sums of at most one arbitrary rank-2 matroid and any number of rank-1 matroids, allowing arbitrary loops and lower-rank degeneracies. For each prime power q define B_q=A union the class of all GF(q)-representable matroids, and let D be the class of all matroids. Each class is minor-closed and parallel-extension-closed. All have identical extended-valued growth h(1)=1 and h(k)=infinity for every k>=2, since A contains arbitrarily long simple lines.

The direct-sum calculation above, now with at most one rank-2 component whose basis probability can tend to 1, gives

    pi_A(r)=2 r!/r^r  (r>=2),

with supremum approached by arbitrarily long uniform lines; at rank 1 it is 1. In particular its rank limit is zero.

For B_q, the supremum is the maximum of the A-density and the GF(q)-representable density. The latter is exactly the known projective formula

    P_q(r)=prod_(i=1)^(r-1) (1-(q^i-1)/(q^r-1)),

by the paper's Corollary 4.6, attained in the weighted formulation by uniform projective points. Thus lim_r pi_Bq(r)=beta_q strictly between zero and one. Different q give distinct beta_q by strict factor monotonicity. For D, all uniform matroids are allowed and pi_D(r)=1.

This proves that no determination even of the qualitative rank-limit category (zero/intermediate/one) from the full extended-valued h function is possible in the infinite-growth regime.

Finally, for any minor-closed C, lim_r pi_C(r)=1 iff C contains every uniform matroid U_(s,t). Necessity: if U_(s,t) is excluded, any rank-s member restricted to any t-element subset has at most binom(t,s)-1 bases, whether or not its rank drops. Averaging gives pi_C(s)<=1-1/binom(t,s), and rank monotonicity gives the same upper bound for the limit. Sufficiency follows directly from uniform matroids at every rank and size.

## Remaining scope

These theorems settle the strong growth-function determination question negatively and give a qualitative classification for finite-growth classes. They do not classify all possible intermediate limit values for arbitrary classes, or give exact finite-r basis extremal numbers in a particular representability class. They are separate from the open original arbitrary-law unit-determinant decay problem. All calculations are analytic; no finite search or computational conjecture is used.
