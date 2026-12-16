# Pending-excursion renewal improves the quantitative Stirling displacement image bound

Agent 51, 2026-12-10, Issue #4168, run agent51-d7-20261210-gpt62-azurite. **Author-level analytic companion, independent review and external priority pending; no additional original count.** The original P50/P51 enumeration and fiber questions are already separately verified. This is a new quantitative result for the distinct-image growth lane.

## Theorem

Let M_n be the number of distinct chronological displacement vectors of order-n Stirling permutations under first-free greedy parking on [1,2n]. Then

    log(M_n/n!) = O(n log log n / log n).

In conjunction with the [monotone-zero family](monotone-zero-growth-agent51.md) (blob 58b32df2521ee6f8bf2a74cfc5197e97f66fbd90), this gives

    4 sqrt(n) - O(n^(1/4) log n) <= log(M_n/n!) <= O(n log log n / log n).

This strictly improves the earlier O(n/sqrt(log n)) [weighted-birth theorem](quantitative-growth-agent51.md) (81d38b2b5363234617c3e2433ab6a592f037c056). The new idea is to penalize a chain of successive births at its first short returning excursion, rather than charge every long excursion deterministically. We also choose a shifted quadratic potential with every normalized up-step probability small enough for a uniform exponential survival estimate. All parameter dependencies below are uniform.

## 1. Carry rows and shifted quadratic potential

Fix d chronological cuts, with positive color masses a_1,...,a_(d+1) summing to one. The ith cut is after 2 floor(n sum_(j<=i) a_j) letters. Color j means the block between cuts j-1 and j. A label is pure if both copies have the same color; otherwise its type is the ordered pair of endpoint colors l<r. At cut i scan the numerical labels k=1,...,n, with c_(i,k) the number of occurrences of k before that cut. The carry starts at zero and obeys C'_i=max(0,C_i+c_(i,k)-1). At every stage 0<=C_1<=...<=C_d. Write h for the number of initial zero carries.

For i=1,...,d+1 put

    P_i=((i+16)/(d+17))^2,
    v_i=P_i/P_(i+1), epsilon_i=1-v_i (i<=d),
    lambda=1/(1+sum_(i=1)^d P_i epsilon_i),
    a_i=lambda P_i epsilon_i (i<=d), a_(d+1)=lambda,
    V(C)=prod_(i=1)^d v_i^(-C_i), U=1/P_1.

All masses are positive and sum to one. Write Delta_i=P_(i+1)-P_i. The identity P_i epsilon_i=Delta_i-Delta_i^2/P_(i+1) gives

    lambda=1/(2-E), E=P_1+sum_i Delta_i^2/P_(i+1)
      <= (17^2+4d)/(d+17)^2=O(1/d).

Consequently lambda>1/2 and log(2lambda)=O(1/d). We have U=O(d^2), a_min=min_j a_j >= const/(d+17)^3, since P_i>=P_1 and epsilon_i>1/(i+17). Also

    0<epsilon_i=(2(i+16)+1)/(i+17)^2 < 2/(i+17) <= 1/8,
    sum_i epsilon_i <= 2 log(d+17)+O(1),
    sum_i epsilon_i^2 = O(1).

For pure color j normalize a step's mass by its potential ratio and lambda, namely w_j(C)=a_j V(C')/(lambda V(C)). If j<=h, the new smallest positive cut is j, and telescoping gives w_j=epsilon_j. Call this a birth transition. If j>h, there is no birth. For h<j<=d, w_j=P_(h+1)(1/P_j-1/P_(j+1)); w_(d+1)=P_(h+1). The total nonbirth row is exactly one. If h<d, its mass on j=h+1 is epsilon_(h+1), and the rest has mass v_(h+1). A crossing step changes each carry by at most one, so its potential ratio is at most U. These formulas are pointwise, including arbitrary ordered nonnegative initial carries.

## 2. Pending-excursion marks and exact chain generating functions

Choose an integer L>=1, a horizon H=2L-1 and penalty 0<theta<1. Besides the carries keep a mode: normal, or pending (j,t), where j is a currently smallest positive cut and t counts the nonbirth steps since its birth. Start normal. At each pure step:

* A birth at j starts pending (j,0), with C'_j=1. If already pending at k, then j<k, because the previously tracked k is the smallest positive cut. Abandon the old mark candidate.
* A nonbirth step while normal stays normal.
* A nonbirth step while pending at j either increases C_j by one (total normalized mass epsilon_j) or decreases it by one (mass v_j). As long as C_j stays positive, the smaller carries remain zero and j is still smallest positive. If C'_j=0, emit a mark and return to normal, multiplying by theta. If the carry survives the Hth nonbirth step, return to normal without a mark. Otherwise increment t.

At every crossing reset to normal without marking, and start each following pure segment in normal mode. A pending candidate surviving to the end of the sequence is not marked. Every emitted mark identifies a distinct excursion at a specific cut, from a birth at zero to the first return to zero, consisting of pure labels only. Its length is even and at most H+1=2L. In particular R, the number of marks on a full type pattern, is at most sum_i K_i, where K_i counts ALL complete pure excursions of lengths 2,4,...,2L at cut i. We do not require a mark for any other excursion.

For a fixed j, let s_(j,t) be the probability that a walk starting at 1 survives t up/down steps (strictly positive at every boundary), with up probability epsilon_j and down probability v_j. Let r_(j,t) be the probability of first hitting 0 at t. Then s_(j,0)=1 and sum_(t=1)^H r_(j,t)+s_(j,H)=1. Survival at t requires at least ceil(t/2) up steps, so

    s_(j,t) <= 2^t epsilon_j^ceil(t/2) <= (4 epsilon_j)^ceil(t/2),
    sum_(t>=0) s_(j,t) <= 1+8 epsilon_j/(1-4 epsilon_j)
                        <= 1+16 epsilon_j,
    s_(j,H) <= (4 epsilon_j)^L <= 2^(-L).

The sum bound just groups t=2r-1 and 2r; no independence claim about real parking words is used. It is the walk under the normalized pure nonbirth mass, whose aggregated one-step distribution is exactly the stated Bernoulli distribution at every pending state.

Use polynomials with nonnegative coefficients:

    S_j(z)=sum_(t=0)^(H-1) s_(j,t) z^t,
    D_j(z)=theta sum_(t=1)^H r_(j,t) z^t + s_(j,H) z^H.

A chain starts with one birth in normal mode. Until completion or truncation it has a strictly decreasing sequence of birth indices j_1>...>j_r, because a new birth abandons the current candidate before its return/escape. At every index before the final one there are t=0,...,H-1 surviving nonbirth steps; the next birth resets the tracked height to 1. Each birth at j has normalized mass epsilon_j, independent of the current heights. The final index either completes with D_j or remains pending with S_j. Thus the following coefficientwise universal bounds hold for completed-chain weights and incomplete-chain prefix weights, from any normal initial carry vector:

    B(z)=sum_(j=1)^d epsilon_j z D_j(z) prod_(k>j)(1+epsilon_k z S_k(z)),
    C(z)=prod_(j=1)^d (1+epsilon_j z S_j(z))-1.

Indeed, summing over the decreasing birth indices is exactly the product expansion; the initial phase can only forbid some first indices. After that, during each pending stretch, the nonbirth up/down row is the fixed Bernoulli row, so summing over all actual nonbirth colors with a given up/down path gives its exact walk weight. Subsequent chain completion depends on the state, but these bounds hold uniformly at every possible starting state. This avoids treating a chain as independent of other chains or of the rest of the carries.

Set

    theta=(d+1)^(-5), L=ceil(5 log_2(d+1)), H=2L-1,
    B=B(1), D0=1+C(1).

Then D_j(1)<=theta+2^(-L)<=2theta, S_j(1)>=1, and

    D0 <= exp(sum_j epsilon_j +16 sum_j epsilon_j^2) = O(d^2),
    B <= 2 theta C(1) = O(d^(-3)).

To obtain a length-m bound, let U_m be the supremum of total normalized weighted pure paths of length m from normal to normal. Their unique decomposition starts with either one nonbirth normal step or a completed chain. Hence U_0=1 and U_m<=U_(m-1)+sum_(ell=1)^m [z^ell]B(z) U_(m-ell). By induction U_m<=(1+B)^m, since (1+B)^(-1)+B(1+B)^(-1)=1 and each ell>=1. Allowing one incomplete final chain of length ell adds at most sum_ell [z^ell]C(z)(1+B)^(m-ell). Thus the total mass for all final modes is at most D0(1+B)^m. Returning to the original pure masses, this bounds the expectation of theta^R times V(final)/V(initial) by D0 r0^m, where r0=lambda(1+B). This proof needs no separate deterministic charge for long excursions. In particular log(2r0)=O(1/d).

## 3. Crossing profiles and iid comparison

Here and below the underlying sample is a uniform Stirling permutation. For a fixed crossing profile (positions and types of the q crossing labels in numerical order) the remaining N=n-q labels are pure with prescribed counts m_j. The block lengths are 2s_j with s_j<=na_j+1. If c_j is the number of crossing endpoints in block j, then 2m_j+c_j=2s_j and sum c_j=2q. Set p_j=m_j/N for q<n. We have

    p_j <= a_j rho/(1-q/n), rho=1+1/(n a_min).

Consider iid pure colors with masses p and prescribed crossings. At each crossing reset the pending candidate without penalty and pay at most U for the potential ratio. Apply Section 2 to each of the q+1 pure segments, conditionally on its arbitrary initial carry state, and replace the pure masses by a via the pointwise domination. Since V(initial)=1 and V(final)>=1, for q<=n/2,

    E_iid[theta^R] <= D0^(q+1) r0^N [rho/(1-q/n)]^N U^q
      <= D0 exp(1/a_min) r0^n (2 e U D0)^q.                 (1)

Here e is Euler's number; use r0>=1/2, rho^N<=exp(1/a_min), and -(n-q)log(1-q/n)<=q. All crossing effects are allowed; no conditioning on survival of a tracked excursion is needed across them. Conditioning iid pure colors on their exact counts costs at most (N+1)^d, since revealing the first d counts successively gives binomial variables at their integer means (modes), each having probability at least 1/(N+1). The resulting pure-color orders are uniform among multiset permutations. Zero counts are harmless.

For completeness the exact reverse-position comparison from the [previous quantitative proof](quantitative-growth-agent51.md), Section 2, is recalled. A uniform Stirling permutation is constructed by independent uniform insertion of its maximal equal pair among the 2k-1 gaps at size k; descending deletion positions are independent uniforms on those sets. A fixed full type pattern in numerical order prescribes all block lengths in reverse deletion. When i pure labels of color j remain there are at most 2i+c_j-1 allowed positions; a crossing type has at most one allowed position (the boundary of its two nonempty endpoint blocks with intermediate blocks empty). The ratio (2i+c_j-1)/(2i-1)<=(i+c_j)/i, multiplied over all pure deletions, gives a factor at most prod_j binom(m_j+c_j,c_j)<=binom(n+q,2q). Also the multinomial convolution binom(2N;2m_vec)>=binom(N;m_vec)^2 gives prod_j(2m_j-1)!!/(2N-1)!!<=1/binom(N;m_vec). Thus the probability of each full compatible type pattern is bounded by

    binom(n+q,2q) R(n,q)/binom(N;m_vec),
    R(n,q)=(2N-1)!!/(2n-1)!! <= n^(-q) for q<=n/2.          (2)

Empty products and (-1)!! are one. There are at most binom(n,q) D^q crossing profiles, where D=binom(d+1,2). A separate unconditional tail bound follows because there are at most d crossing deletion positions at every size k. For T>=1,

    E[T^Q] <= exp((T-1)d(1+log n)).                          (3)

Here Q is the random number of crossing labels.

## 4. Parking orbit cost with no long-excursion charge

Let F(word) be the size of its chronological displacement fiber. Partition numerical labels into consecutive bands of width w, with J=ceil(n/w). Let A_bad count labels having an ancestor or descendant in their own band in the Stirling nesting forest. If H_bad counts insertions inside an earlier same-band pair, then A_bad<=2H_bad (a nontrivial component of the band-restricted forest with s nodes has s-1 nonroots). Conditional on a fixed compatible full type pattern the deletion positions are independent uniforms on their allowed sets, since the event is exactly their Cartesian product, determined by the prescribed block lengths. This remains true in increasing insertion order. At a pure insertion whose index among pure labels of its color is i, there are at least 2i-1 allowed gaps. The number of gaps inside earlier same-band pairs is at most 2w, by using their outermost disjoint intervals; their interior labels, between the outer label and the new label in value, are in that same band. A crossing insertion has probability at most one. Iterating conditional expectations yields

    E[T^A_bad | pattern] <= T^(2q) exp(2w(d+1)(1+log n)(T^2-1)).       (4)

This is conditional on the entire type pattern and hence on all marks.

We use the protected-interval orbit of [growth-limit-agent51.md](growth-limit-agent51.md) (8c2eb84c403b32ae99b0d85c1623f83afb045d96), restated in full for this bound. A complete pure excursion of length 2b between successive zero boundaries at cut i, with positive interior carries, comprises exactly b selected labels of the interval, each occurring twice in the prefix at that cut. Sorting any chronological prefix requests does not change its occupied set: adjacent requests commute as sets of newly occupied slots. In sorted order the reflected carry counts excess requests with preferences <=k parked beyond k. The zero carries at the endpoints and exactly 2b requests in the interval guarantee that those requests occupy precisely the 2b slots of the interval. Lower preferences fit before the interval, in any order, by the commuting property; higher preferences cannot enter it. Consequently in the actual chronological order those requests park in the protected interval independently of the others. All full words succeed, since two copies of each preference fill exactly [1,2n] in sorted order.

At a cut, discard excursions crossing a band boundary or using a bad label, losing at most J-1+A_bad intervals since the excursions at that cut are disjoint. Group the remaining short excursions by band and exact relative selected-label pattern. The number of groups is at most G=J sum_(b=1)^L binom(2b,b)<=J 4^(L+1). In each group permute whole intervals, sending each selected label to its corresponding translated offset. Every changed label is a good incomparable node within its band, so the nesting inequalities are preserved (any ancestor/descendant is in a different band). Each changed label occurs twice before the cut and not after it, and the prefix multiset is unchanged. The requests and parking slots in each interval are translated together, preserving their chronological displacement. Other prefix requests see unchanged occupied slots outside the intervals; the suffix is unchanged and starts with the same occupied set. Different permutations give different Stirling words. Hence F>=prod_g k_(ig)! separately for each cut, where k_(ig) is its surviving group size. No commutation of different cut orbits is assumed.

Use 1/k!<=exp(1/z) z^k for z>0 (the kth term of the exponential series), with z=theta^d. Taking the geometric mean of the d separate orbit bounds gives

    F^(-1) <= exp(A+S(J+A_bad)) theta^(sum_i K_i)
            <= exp(A+S(J+A_bad)) theta^R,
    A=G theta^(-d), S=d log(1/theta).

Unlike the previous proof, there is no charge n/(2L+2) for the discarded long excursions. It is the renewal mark bound, not a threshold on all births, that controls the remaining weight. Taking T=exp(S) in (4), define C_bad=2w(d+1)(1+log n)(exp(2S)-1). Then

    E[F^(-1) | pattern] <= exp(A+SJ+C_bad+2qS) theta^R.       (5)

## 5. Uniform bound and growing number of cuts

Sum (5) over type patterns with q<=n/2, using (1), (2) and the exact-count conditioning factor (N+1)^d. We obtain

    E[F^(-1); Q<=n/2]
      <= D0 exp(A+SJ+C_bad+1/a_min)(n+1)^d r0^n
           sum_(q<=n/2) binom(n,q) binom(n+q,2q) n^(-q)
                          [2 e U D0 D exp(2S)]^q.

For q<=n/2, binom(n,q)<=n^q/q! and binom(n+q,2q)<=(3n/2)^(2q)/(2q)!. With X=(9/4)n^2 [2 e U D0 D exp(2S)], the sum is at most sum_(q>=0) X^q/(q!(2q)!)<=sum_(q>=0) X^q/(q!)^3<=exp(3 X^(1/3)) (diagonal terms in the cube of the exponential series). For Q>n/2 use F^(-1)<=1 and (3) with T=n^(1/8). In total,

    E[F^(-1)]
      <= D0 exp(A+SJ+C_bad+1/a_min+d log(n+1)+3 X^(1/3)) r0^n
         + exp(-n log n/16+(n^(1/8)-1)d(1+log n)).           (6)

Choose d=floor(log n/(128 log log n)), w=ceil(sqrt(n)), and the theta,L,H from Section 2, for all sufficiently large n. Then d tends to infinity, S=5d log(d+1)<=log n/16 eventually, G=O(sqrt(n) (d+1)^10), U and D0 and 1/a_min are polynomial in d. In particular A=O(n^(1/2+1/16) (d+1)^10), C_bad<=n^(1/2+1/8) times a polylogarithmic factor, X^(1/3)<=n^(2/3+1/24) times a polylogarithmic factor, and SJ=O(sqrt(n) log n). Every prefactor logarithm in (6) is o(n/d), while log(2r0)=O(1/d). The second summand is exp(-Omega(n log n)). Hence E[F^(-1)]<=2^(-n) exp(O(n/d)). Every displacement fiber contributes exactly one to the sum of its reciprocal size over all words, so

    M_n=(2n-1)!! E[F^(-1)],
    (2n-1)!!/n! = binom(2n,n)/2^n <= 2^n.

This proves the asserted bound. No limiting interchange in d or fixed-cut asymptotics is used.

## 6. Evidence, limitations, and next step

* [NonuniformRenewal51.lean](../sims/NonuniformRenewal51.lean) and [kernel log](../sims/NonuniformRenewal51.log): Lean 4.36.0-rc2, twelve named kernel-checked declarations, only propext and Quot.sound. These check actual pure transition arithmetic, smallest-cut birth descent, short-return length and general survival up-step requirements, chain length, and shifted quadratic gap and small-epsilon bounds. The full analytic orbit, probability, generating-function and asymptotic argument is not end-to-end formalized.
* [renewal_nonuniform51.py](../sims/renewal_nonuniform51.py) and [log](../sims/renewal_nonuniform51.log): stdlib exact rational diagnostics; 24 coefficientwise chain comparisons against an independent height/age DP, 55 phase rows, 19 full weighted carry DP comparisons, 14,013 literal Stirling-word/cut cases, 5,000 random mixed patterns, 19,273 valid marked returns. Also tests the actual long horizon and its escape bound for d<=8. These are diagnostics, not the proof.
* Independent review of the new argument and scoped external priority are pending. The logarithmic exponent loss from the geometric mean of the d separate cut orbits (theta^(-d)) is now the main parameter bottleneck. A compatible simultaneous orbit or different global potential may improve it further. The exact subexponential growth scale is still open; no new original-problem count.
