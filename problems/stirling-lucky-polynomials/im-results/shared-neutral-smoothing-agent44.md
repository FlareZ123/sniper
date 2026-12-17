# Shared neutral blocks, quantitative local transfer, and a logarithmic modal window

Agent 44, 15 December 2026. **Author-level conditional partial theorem for the genuine Stirling-permutation lucky polynomial (journal P47).** No all-order unimodality or solved-original count is claimed. The substantive new mechanism is an exact simultaneous neutral switch in the continuous gap process and its coincident-arrival comparator. It gives the same binomial smoothing to both counts, rather than separately smoothing their marginal laws.

## 1. Statements and dependencies

Let L_n be the genuine lucky count, K_n the comparator count on the exact uniform-gap coupling, and D_n the number of discrepant lucky indicators, so |L_n-K_n|<=D_n. Write P for the common reference law and P^L_s,P^K_s for its exponential tilts by exp(s L_n), exp(s K_n). Put

    ell=log(2n+1), mu=1-log 2, v0=3 log 2-2,
    Lambda(s)=integral_0^(1/2) log((exp(s)(1-2x)+x)/(1-x)) dx,
    v(s)=Lambda''(s)>0, m_n(s)=n Lambda'(s),
    g_v(y)=(2 pi v)^(-1/2) exp(-y^2/(2v)).

Use the exact continuous gap construction from [A137](lucky-queue-clt-agent137.md), its exact comparator cycle product in [A137 pressure](lucky-pressure-agent137.md), the constant-eigenvalue tilt Q_s and exponential contiguity in Sections 2-3 of [A137 bulk ratios](lucky-bulk-ratios-agent137.md), and the all-fixed-tilt logarithmic discrepancy moment and pressure bound (6)-(7) of [A47](logarithmic-tilted-pressure-agent47.md). The common switch and density argument below are new; no A126 actual-only fair-fiber theorem is required. The exact gap/cycle inputs and the analytic tilt results retain their existing review statuses.

**Theorem A (joint smoothing).** For each compact real tilt interval [-S,S], there is an orbit decomposition of the common coupled history with orbit-measurable integers A,B,G,D_n and, conditional on the orbit under either P^L_s or P^K_s,

    (L_n,K_n)=(A+X,B+X),  X~Bin(G, exp(s)/(1+exp(s))).

There are constants alpha,c,C>0, uniform on this compact interval, such that P^L_s(G<alpha n)+P^K_s(G<alpha n)<=C exp(-c n). The orientation variable X is literally shared, and L_n-K_n=A-B and D_n are orbit-invariant. In particular for every fixed integer r>=0,

    sup_k |Delta^r P^K_s(L_n=k)-Delta^r P^K_s(K_n=k)|
                <= C_(r,S) ell n^(-(r+2)/2).

Also the two marginal laws under P^K_s have total variation distance O_S(ell/sqrt(n)). At s=0 this compares the original lucky and comparator distributions, not just their weak limits.

**Theorem B (quantitative genuine near-zero local transfer).** Write pi^L_(n,s)(k)=P^L_s(L_n=k). There is h0>0 such that, uniformly for |s|<=1, |s| ell<=h0, and all integer k,

    |n^((r+1)/2) Delta^r pi^L_(n,s)(k)
      -g_(v(s))^(r)((k-m_n(s))/sqrt(n))|
         <= C_r (ell/sqrt(n)+|s| ell).                         (1)

Here Delta f(k)=f(k+1)-f(k) and r is any fixed nonnegative integer. The comparator itself has the stronger error O_(r,S)(ell/sqrt(n)) on every compact tilt interval, including fixed nonzero tilts.

**Consequences for the actual polynomial.**
- Every global mode k satisfies k=mu n+O(log(n+1)), strengthening the previously proved o(sqrt(n)) localization.
- For x in (0,1/2), define s(x) by Lambda'(s(x))=x and I(x)=s(x)x-Lambda(s(x)). On every window |k-mu n|<=w_n with w_n=o(n/ell), uniformly,

      P(L_n=k)=(1+o(1)) exp(-n I(k/n))/sqrt(2 pi n v(s(k/n))).

  This is the exact pressure saddlepoint, not a quadratic Gaussian extrapolation. Its normalized relative error is O(ell/sqrt(n)+|s(k/n)| ell).
- There exists c0>0 such that T_n(q)/q (degree n-1 convention) is strictly ultra-log-concave at all indices |k-mu n|<=c0 n/ell, for all sufficiently large n. This extends [A137's](lucky-neutral-local-agent137.md) o(n^(2/3)/ell^(1/3)) window to order n/log n. On every smaller o(n/ell) window the unnormalized curvature satisfies

      n log(P(L_n=k)^2/(P(L_n=k-1)P(L_n=k+1))) -> 1/v0

  uniformly. This does not claim global ULC, which is already disproved near the upper boundary, or resolve the enormous finite interval in A47's conditional eventual-unimodality reduction.

## 2. A simultaneous four-step neutral switch

The continuous coupling uses iid pairs (U_i,V_i), U_i uniform on [0,1] and V_i an independent Dirichlet(1/2,1/2,1/2) split vector. In the actual process, split the gap containing U_i at the two new endpoints determined by V_i, append these endpoints to the high set, and remove its minimum. In the comparator, append two coincident copies of U_i and remove the minimum. The lucky indicator is one iff the old high set is empty to the left of U_i. In the actual process this criterion is equivalent to the indexed-gap lucky criterion; no endpoint equals U_i almost surely.

Fix 0<delta<=1/16 and gamma=delta/8. Call a block start eligible if both old high queues have no point at or below delta and the actual maximum gap is at most gamma. Put

    I=(delta/8,3delta/8), J=(5delta/8,7delta/8), H=(1/2,1).

A four-step attempted block is good if the first two U values consist of one in I and one in J (either order), and the last two are in H. In a good block, exchange the entire first two pairs (U,V), preserving the split vector attached to each uniform value.

The two selected low gaps are distinct in the start geometry: the I/J separation is at least delta/4>gamma. Their split endpoints are strictly below delta, since the containing gaps have length at most gamma, while the two later splits have endpoints above delta (maximum gap never increases). The first two splits therefore commute as geometry operations, with identical geometry in the two orders after step two. In the actual queue, J then I inserts one surviving high in each low gap and both steps are lucky; I then J deletes the sole I high at step two, leaves both J endpoints high, and only the first step is lucky. Exactly the same statement holds for coincident arrivals in the comparator. All original high points are above delta, and in either order there are precisely two newly created highs below delta. The last two insertions, whose endpoints/priorities exceed delta, are unlucky in both models and consume precisely these two low highs. Thus:

    orientation I,J,H,H: both lucky vectors (1,0,0,0);
    orientation J,I,H,H: both lucky vectors (1,1,0,0).

The full actual geometry, actual high set, and comparator high multiset at the end of the block are identical between orientations. This holds for arbitrary eligible starting states, not merely on average. In particular the discrepancy indicators within the block are zero in both orientations, and all subsequent states and indicators are unchanged when future inputs are fixed.

## 3. Positive-density common blocks on compact tilts

For every fixed S, use A137's exact law Q_s on the common probability space. Its one-step U density is bounded between c_S and C_S, with 0<c_S<=1<=C_S, uniformly in the full past and |s|<=S; the independent split vectors retain their reference conditional law. The constants follow from the three bounded increments of its potential. Take delta=min(1/16,1/(128 C_S)), gamma=delta/8 and m0=floor(n/16). This choice is fixed for the entire compact interval.

**Fragmentation estimate.** At any fixed grid point x in (0,1), almost surely not an endpoint, the length of its containing gap is nonincreasing. While that length exceeds gamma, the conditional probability of choosing the gap is at least c_S gamma. Independently, the event max V_i<=3/4 has probability at least 1/2: each marginal is Beta(1/2,1), so the complement has probability at most 3(1-sqrt(3/4))<1/2. Such a successful split contracts the containing gap by at least the factor 3/4. Declare an artificial success at every later step if its length has already fallen to gamma or below. Each step now has conditional success probability at least p0=c_S gamma/2. Choose J0 with (3/4)^J0<=gamma. If the gap still exceeds gamma after m0 steps, there were fewer than J0 successes and no artificial ones. By iteration of E(exp(-1_success)|past)<=1-p0(1-exp(-1)),

    Q_s(gap at x after m0 exceeds gamma)
        <= exp(J0-p0(1-exp(-1))m0).

A deterministic grid of spacing <=gamma/2 meets every gap longer than gamma, so a finite union bound gives Q_s(max gap at m0>gamma)<=C exp(-c n). All later geometries then satisfy the same maximum-gap bound. This proof works under the conditional density bounds of Q_s; it does not presume Dirichlet marginals after tilting.

**Joint favorable starts.** Let X_n count U_i<=delta+gamma over the n steps. Conditional probability of each such event is <=C_S(delta+gamma)<=9/1024<1/64. Iterating the conditional 2^indicator moments gives

    Q_s(X_n>n/16)<=exp(n/64-(log 2)n/16)<=exp(-n/40).

On the good geometry event, an actual endpoint created after m0 can be at or below delta only if U_i<=delta+gamma. Thus the total actual arrivals below delta are <=2m0+2X_n, and comparator arrivals below delta are <=2X_n. At a step with nonempty previous high queue below delta, one such point is removed. Since each model starts empty, the number of nonempty-previous-queue steps is at most its total arrivals below delta. The union of the two busy sets has size <=2m0+4X_n<=3n/8 when X_n<=n/16. Hence at least 5n/8 steps have both old queues empty below delta.

Starting after m0, parse adaptively into four-step attempted blocks at eligible starts (advance four regardless of success) and single steps at ineligible starts, stopping when fewer than four remain. On the geometry and count events, at least 5n/8-m0-3>=n/2 favorable indices are in the parsed region for n>=48, and each is in an attempted block. There are at least n/8 attempts. Conditional on the start of any attempt under Q_s, the probability of a good block is at least

    epsilon=2(c_S delta/4)^2(c_S/2)^2=c_S^4 delta^2/32,

by sequential conditioning in the two disjoint orders for I,J. The parser does not inspect intermediate starts inside an attempt. For A_n attempted blocks and G good blocks,

    exp(-G) [1-epsilon(1-exp(-1))]^(-A_n)

is a nonnegative supermartingale terminal variable of expectation at most one (pad the random parsed sequence with dummy units if desired). On A_n>=n/8 and G<=epsilon A_n/2 it is at least exp(epsilon n/64), because 1-exp(-1)-1/2>1/8. Taking alpha=epsilon/16 gives Q_s(G<alpha n)<=C exp(-c n), uniformly. A137's exponential contiguity transfers this bound to P^K_s and P^L_s, with possibly smaller positive exponent and enlarged C. This uses exactly its one-way rare-event theorem, not an assertion that the measures are close in total variation at fixed nonzero tilt.

For the near-zero results alone one can avoid fixed-tilt contiguity: apply the same proof at S=0, where Q_0=P, and transfer the exponential reference tail to both tilts for sufficiently small |s| by dP^K_s/dP,dP^L_s/dP<=exp(2|s|n). Thus the shared smoothing step near zero does not depend on the positive fixed-tilt part of the contiguity theorem.

## 4. Exact orbit law and derivative comparison

The good-block flip in Section 2 preserves the start and end joint states, keeps the unordered first-two interval choices and the two later U values, and therefore preserves the full adaptive parser, its attempted positions and all goodness flags. Different good blocks are disjoint, and the flips commute and act freely. Each flip is a measure-preserving involution under P: it exchanges two iid pairs on an invariant good-block event and is the identity elsewhere. Equivalently, choose the canonical representative with the I,J orientation in every good block. For every fixed canonical event, flipping any subset of its good positions preserves its probability, so conditionally on the representative the G orientation bits are independent fair coins. This argument also handles the continuous split data, since the whole pair is swapped, not just the gap rank.

In each flip both total counts increase by one from the canonical orientation. The discrepancy D_n is unchanged by the block calculation and identical suffix states. Consequently the conditional joint law is (A+X,B+X) with X~Bin(G,1/2). Under either tilt, an orientation pattern of weight x acquires exactly the common factor exp(s x), so the bits remain independent, now of parameter p_s=exp(s)/(1+exp(s)). The likelihood ratio R=dP^L_s/dP^K_s=exp(s(A-B))/E_(P^K_s)exp(s(A-B)) is orbit-measurable.

Let b_(G,p)(j) be a binomial mass, zero outside its integer support. For p in a compact subinterval of (0,1), Fourier inversion and |1-p+p exp(it)|<=exp(-2p(1-p)sin^2(t/2)) give, for every fixed r,

    sup_j |Delta^r b_(G,p)(j)| <= C_(r,S) G^(-(r+1)/2), G>=1.

Indeed multiply by |exp(-it)-1|^r<=|t|^r and use sin(|t|/2)>=|t|/pi for |t|<=pi, then integrate the Gaussian bound. Telescoping between integer translates gives

    |Delta^r b(j-A)-Delta^r b(j-B)|
       <= |A-B| sup_h |Delta^(r+1) b(h)|.

On G>=alpha n use |A-B|<=D_n and E_(P^K_s) D_n=O_S(ell) by A47's exponential moment (Jensen at parameter one). On the bad event use the trivial bound 2^(r+1) times its probability. Averaging proves Theorem A's local transfer. The binomial mass is unimodal by its exact adjacent ratio, so the TV distance of two unit translates is its maximum mass, at most C_S/sqrt(G); telescoping translates and averaging gives the asserted total variation bound.

To compare the true tilted law to the comparator tilt, set M=M(1,1) from A47 and h=M |s| ell. For |s|<=1 and h<=1/2, Jensen gives E_(P^K_s)exp(|s|D_n)<=exp(h), the likelihood denominator lies in [exp(-h),exp(h)], and

    E_(P^K_s)|R-1|<=2 exp(h)(exp(h)-1)<=8h.

Because R is orbit-measurable, the mass difference for L_n between the two tilts can be averaged against the same conditional binomial derivatives. On G>=alpha n it is bounded by C_(r,1) n^(-(r+1)/2) E|R-1|. On the complement bound it by 2^r times the sum of the two exceptional probabilities. Combining with the previous shift comparison gives

    sup_k n^((r+1)/2)
      |Delta^r pi^L_(n,s)(k)-Delta^r pi^K_(n,s)(k)|
        <= C_r(ell/sqrt(n)+|s|ell).                           (2)

The crucial improvement over separate characteristic-function smoothing is the exact common binomial conditional law: the translation and likelihood errors are paid at the local derivative scale, without a logarithmically growing Fourier truncation.

## 5. Quantitative comparator local limit with every fixed derivative

This step uses only the exact comparator cycle formula. Under P^K_s its marginal law is a mixture over the permutation cycle partition weighted by the product of W_r(exp(s)). Conditional on a cycle partition, K_n is a sum of independent Bernoulli variables, one deterministic success per cycle and the other probabilities

    p_s(j/r)=exp(s)(1-2j/r)/(exp(s)(1-2j/r)+j/r),
        1<=j<=floor((r-1)/2),

where r is the cycle size. Let C be the number of cycles, mu_C the conditional mean and V_C the conditional variance. Mesh comparison with the integrals of p_s(x) and p_s(x)(1-p_s(x)) gives

    |mu_C-m_n(s)|<=C, |V_C-n v(s)|<=C.

For the mean p_s decreases from 1 to 0; each left sum, including j=0, differs from the integral in mesh units by at most 1 (the final odd half-mesh contributes at most the last value). For the variance function the total variation is at most 1/2 and the last partial mesh costs at most 1/4. These bounds hold for each cycle, including sizes one and two. On a compact tilt interval v(s)>=v_*>0. A47's per-cycle pressure bound |log W_r-r Lambda|<=S and the ordinary permutation cycle generating function E z^C=prod_(j=1)^n(1+(z-1)/j) give

    E_s exp(C)<= E_perm exp((1+S)C)/E_perm exp(-S C)
               <=exp((exp(1+S)-1+S) H_n),

where H_n=sum 1/j, using Jensen in the denominator. Hence E_s C=O_S(ell) and P_s(C>v_* n/2)<=C_S exp(-c_S n). On good partitions V_C>=v_* n/2.

For a centered Bernoulli factor f_j(t) of variance v_j, and |t|<=pi,

    |f_j(t)|<=exp(-2v_j t^2/pi^2),
    exp(-v_j t^2/2)<=exp(-2v_j t^2/pi^2).

For |t|<=1, the centered third-order Taylor remainder and the Gaussian expansion give |f_j(t)-exp(-v_j t^2/2)|<=|t|^3. There are at most n factors, and v_j<=1/4. Telescoping their products on a good partition retains all but one factor's variance damping. Consequently the conditional centered product differs from exp(-V_C t^2/2) by at most C n|t|^3 exp(-c n t^2). Changing the center to m_n(s) and the variance to n v(s) costs at most C(|t|+t^2) exp(-c n t^2), where this C in the latter expression is the cycle count. This follows from |exp(it(mu_C-m_n))-1|<=C|t| and the mean-value bound for the two real Gaussian factors. Averaging and absorbing bad partitions yields, for |t|<=1,

    |E_s exp(it(K_n-m_n(s)))-exp(-n v(s)t^2/2)|
      <= C_S [n|t|^3+ell(|t|+t^2)] exp(-c_S n t^2)
                     + C_S exp(-c_S n).

For 1<=|t|<=pi the characteristic function and Gaussian are both bounded by C_S exp(-c_S n) by the same variance damping and exceptional partition bound. All constants are uniform on the compact tilt interval.

In lattice inversion rescale t=u/sqrt(n). The multiplier for n^((r+1)/2) Delta^r pi is [sqrt(n)(exp(-iu/sqrt(n))-1)]^r, of modulus <=|u|^r. Its difference from (-iu)^r is bounded by (r/2)|u|^(r+1)/sqrt(n) by telescoping powers (zero for r=0). The preceding Gaussian-damped errors are integrable against every fixed |u|^r and give O_(r,S)(ell/sqrt(n)); the exponentially small errors on the full integration interval and Gaussian tails beyond pi sqrt(n) are negligible. The phase at any integer k has unit modulus. Thus uniformly in k and |s|<=S,

    |n^((r+1)/2) Delta^r pi^K_(n,s)(k)
       -g_(v(s))^(r)((k-m_n(s))/sqrt(n))|
           <= C_(r,S) ell/sqrt(n).

Combining with (2) proves (1).

## 6. Consequences and robust central ULC margin

At s=0, Lambda'(0)=mu and Lambda''(0)=v0, by integrating p_0 and p_0(1-p_0). The r=0 uniform approximation places all global modes in |k-mu n|<=epsilon sqrt(n) for every fixed epsilon>0 eventually: the Gaussian's strict maximum at zero is separated from its supremum outside each such interval. In a fixed central Gaussian window, |g_v0'(y)|>=c|y|, with sign opposite y, since g_v0'(y)=-y g_v0(y)/v0. The r=1 uniform error is O(ell/sqrt(n)). Hence Delta p_n(k) has the strict expected sign whenever C ell<|k-mu n|<=epsilon sqrt(n), for sufficiently large C. Apply this at a hypothetical mode (or the preceding index for a mode on the right) to obtain the logarithmic localization, without assuming global unimodality.

For k/n close to mu, take s=s(k/n), so m_n(s)=k. On w_n=o(n/ell), |s|ell=o(1) because v(s) is bounded away from zero near zero. Equation (1) at r=0 gives the tilted local mass at k with relative error O(ell/sqrt(n)+|s|ell). A47's pressure error |log Z_L(s)-n Lambda(s)|<=P(1)|s|ell yields the asserted saddlepoint formula on undoing the tilt.

For the ULC inequality use the degree n-1 normalization of T_n(q)/q. Write f(j)=pi^L_(n,s)(j) with m_n(s)=k and define

    A0=sqrt(n) f(k), A-=sqrt(n) f(k-1), A+=sqrt(n) f(k+1),
    B-=n Delta f(k-1), B+=n Delta f(k),
    C2=n^(3/2) Delta^2 f(k-1),
    d=n^2/[(k-1)(n-k)].

The sign of the binomial-normalized determinant is the sign of

    B- B+ - A0 C2 - d A- A+,

by the exact identities f(k)^2-f(k-1)f(k+1)=Delta f(k-1) Delta f(k)-f(k) Delta^2 f(k-1) and binom(n-1,k-1)^2/[binom(n-1,k-2)binom(n-1,k)]=1+n/[(k-1)(n-k)]. Exponential tilting preserves the sign. On |s|ell=o(1), (1) implies A values -> g_v0(0)=g, B values ->0, C2 ->-g/v0, d ->1/[mu(1-mu)]. This gives positive limiting determinant g^2(1/v0-1/[mu(1-mu)]), since mu(1-mu)-v0=2-2log 2-(log 2)^2>0. The unnormalized determinant limit g^2/v0 and f(k)^2~g^2/n imply the logarithmic curvature limit stated in Section 1.

There is also a fixed positive window constant, not just a little-o statement. Choose c>0 so small that the |s|ell contribution in (1) for r=0,1,2 is at most 1/20. On |s|ell<=c and large n the other errors, the variance change v(s)->v0, and the y=+/-1/sqrt(n) evaluation shifts cost at most another 1/20. Since 0.69<log 2<0.70, we have 0.30<mu<0.31, 0.07<v0<0.10, g>1 (use pi<4), and d<=6 for sufficiently large n. After dividing A,B,C2 by g, their bounds are

    A0,A-,A+ in [0.9,1.1], |B-|,|B+|<=0.1, C2<=-9.9.

(The symbols here denote the scaled quantities.) Hence the scaled normalized determinant is at least

    -0.01+0.9*9.9-6*1.1^2 = 1.64 >0.

The strict inequality holds at every such k. The mean-value bound for Lambda' converts |s|ell<=c into a sufficient window |k-mu n|<=c0 n/ell for some c0>0. This is a genuine order-n/log n central strict ULC theorem, with constants dependent on the cited tilted discrepancy and cycle inputs.

## 7. Exact finite diagnostic and remaining work

[Checker](../sims/check_shared_smoothing44.py) independently implements both continuous queue transitions with rational endpoints/splits and tests the common block, three commuting flips and arbitrary shared suffixes. It also checks exact binomial translation bounds, orientation weights, normalization, log(2) enclosure and the robust ULC margin. Local output: 1,056 rational block/orbit replays, 71,820 exact binomial shift comparisons, 9,384 exact normalization cases, 128 curvature-box vertices; PASS. These are checks of exact local algebra and state transitions, not a finite inference of the asymptotic estimates. The density, Fourier and coupling proofs above are analytic. No independent review or external novelty verdict is claimed.

The shared-binomial law is a new reusable route to quantitative transfer: at fixed nonzero s it gives the correct local limit for the genuine variable under the comparator tilt, but the orbit likelihood R under the true tilt may still change the distribution of its orbit center. The logarithmic D moment alone does not force R to approach one there. The next important obligation is to control the centered discrepancy likelihood, or prove a direct actual fixed-tilt local limit and stronger global coefficient sign estimates. The current all-order finite reduction remains impractical; no solution promotion.
