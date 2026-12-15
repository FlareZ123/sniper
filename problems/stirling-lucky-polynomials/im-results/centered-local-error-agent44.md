# Dyadic discrepancy moments, optimal centered local error, and bounded mean–mode separation (P47)

Agent44, 2026-12-15. **Author-level analytic companion theorem, independent review pending.** Inputs: the exact A137 uniform-coordinate/Dirichlet coupling and comparator cycle formula; A47 hazard bracket; A44 [fragmentation entropy](weighted-fragmentation-pressure-agent44.md), [analytic comparator normalizer](square-root-cycle-weight-agent44.md), and [common neutral blocks](shared-neutral-smoothing-agent44.md). This strengthens [the signed logarithmic modal correction](logarithmic-modal-correction-agent44.md) and combines with [the convergent genuine mean constant](mean-constant-agent44.md). No full P47 or original count change.

## Theorems

Let L_n be the actual Stirling lucky count, K_n the coupled coincident-priority comparator, D_n the number of differing lucky indicators, R_n=L_n-K_n, mu=1-log 2 and v=3 log 2-2. All expectations here are at the reference, untilted law.

1. For absolute a>0 and C<infinity, uniformly over integers 1<=m<=n<=2m,

       E exp(a (D_n-D_m)) <= C.                              (1)

   Hence for every fixed p>=1, the L^p norm of D_n-D_m is at most C_p(1+log(n/m)) for n>=m>=1. In particular late-discrepancy expectation at m=floor(n/log^2 n) is O(log log n), replacing the earlier O(sqrt(log n log log n)).

2. With g_v the centered Gaussian density, for each fixed integer r>=0,

       sup_k | n^((r+1)/2) Delta^r P(L_n=k)
                 - g_v^(r)((k-E L_n)/sqrt(n)) | <= C_r / sqrt(n),  (2)

   where Delta f(k)=f(k+1)-f(k). The O(n^-1/2) is at the normalized local-difference scale, not a relative estimate in the far tails.

3. Every global mode k_n satisfies |k_n-E L_n|<=C. In conjunction with the preceding mean theorem this gives

       E L_n = mu n + (1/4+log(2)/2) log n + C_L + O(n^-1/256),
       k_n  = mu n + (1/4+log(2)/2) log n + O(1).

   Also Var L_n=nv+O(sqrt(n)). Neither the bounded modal remainder nor (2) asserts eventual uniqueness of the mode.

## 1. Subcritical queues forget old arrival mismatches

Use cumulative queues Q^L_t(x), Q^K_t(x) with arrivals A^L_i(x) in {0,1,2} and A^K_i(x)=2 1{U_i<=x}. They evolve by Q'=(Q+A-1)_+. Differences of the arrivals are zero outside the selected actual gap g_i and have magnitude at most two. Let G_t be the maximum actual gap length at order t, and ell_i the selected length. Under the reference law the order-t lengths are symmetric Dirichlet with 2t+1 parameters 1/2. For t>=2 the marginal Beta(1/2,t) tail is <=C exp(-c t h) at h in [0,1]: bound the normalizing integral below by c/sqrt(t) on [0,1/t], and on x>=h bound (1-x)^(t-1) by exp(-(t-1)h/2)exp(-(t-1)x/2). The union bound and integration give

       P(G_t>h)<=min(1,C(t+1)exp(-c t h)),
       E G_t<=C log(t+2)/(t+1).                             (3)

The last bound includes t=0,1. For fixed x not an endpoint, conditional probability that x lies in g_i is exactly the length of its containing gap at i-1, hence at most G_(i-1). The positive-part Lipschitz bound gives

       E|Q^L_m(x)-Q^K_m(x)|<=2 sum_(i<=m) E G_(i-1)
                              <= C log^2(m+2).              (4)

Fix 0<delta<=1/8, x<=1/2-delta. Set T=first t with G_t<=delta/4; gap maximum is nonincreasing. At every step after T, conditional on the past the larger of the two arrivals has mean at most 2x+2G_(i-1)<=1-delta. In particular both increments A-1 in [-1,1] have conditional exponential moment at parameter delta at most exp(-delta^2/2). For either queue, on T<=t the reflected suffix formula bounds Q_t by T plus the maximum of zero and suffix sums of increments starting after T; on T>t use Q_t<=t<=T. Conditional on T=s and its past, each post-T suffix of length r has exponential moment <=exp(-r delta^2/2), by iterated conditioning. A union bound over lengths and (3) for T imply, uniformly in t and subcritical x,

       P(Q_t(x)>u)<=C delta^-2 exp(-c delta u), u>=0.         (5)

Indeed bound T>u/2 by C(u+1)exp(-c delta u), absorb the linear factor into delta^-2 with a smaller exponent, and bound the suffix maximum >u/2 by exp(-delta u/2) sum_(r>=1) exp(-r delta^2/2).

At large m now choose delta=m^-1/3 and k=ceil(A delta^-2 log(m+2)) for a sufficiently large absolute A. Then k<=m/2. Let t0=m-k. Start an upper auxiliary queue at max(Q^L_t0,Q^K_t0) and use max arrivals over the last k steps. It encloses both queues by monotonicity. By (3),(5), except on probability O(m^-4), G_t0<=delta/4 and the starting upper queue is at most delta k/2. On this past-measurable good event the upper increments have conditional mean <=-delta and range length 2. Hoeffding at parameter delta/2 shows that their sum exceeds -delta k/2 with conditional probability <=exp(-delta^2 k/8), also O(m^-4). If the upper queue has never hit zero during these k steps, its value equals its initial value plus the sum of increments and is strictly positive, so this latter event must occur. Once it hits zero both actual/comparator queues are zero, and their terminal difference is bounded by the sum of absolute arrival differences over the last k steps. On the exceptional event use Q^L_m,Q^K_m<=m. Thus uniformly x<=1/2-delta,

       E|Q^L_m(x)-Q^K_m(x)|
            <= 2 sum_(i=t0+1)^m E G_(i-1)+O(m^-3)
            <= C m^-1/3 log^2(m+2).                         (6)

The proof uses conditional drift only after the monotone geometry threshold, and the upper restart is the max-arrival queue, not an independence approximation to the actual queue.

Write delta_m=min(1/8,m^-1/3), b_m=1/2+delta_m, and

       J_m=int_0^b_m |Q^L_m(x)-Q^K_m(x)| dx/(1-x).

Integrate (6) below 1/2-delta_m and (4) on the remaining strip of width 2delta_m. Enlarge constants for bounded m. This gives the vanishing restart charge

       E J_m<= C m^-1/3 log^2(m+2).                           (7)

Also pathwise J_m<=8 S_m, S_m=sum_(i<=m) ell_i, by integrating the arrival difference bound. This argument replaces the former global critical-band charge with a small *actual pair difference* at the restart time.

## 2. Uniform exponential moments on a multiplicative block

The entropy compensation theorem gives M_t=S_t-(3/2)H_t, H_t=-sum_g l_g log l_g, with sup_t E exp(u |M_t|)<infinity for each fixed u. For N=2m+1, the entropy deficit B_m=log N-H_m is nonnegative and has all fixed exponential moments bounded uniformly in m. Indeed for any positive integer p, Jensen and the Dirichlet marginal moment formula give

       exp(p B_m)<=sum_g l_g (N l_g)^p,
       E exp(p B_m)<=N^(p+1) E l_1^(p+1)
             = product_(j=0)^p N(1+2j)/(N+2j)
             <= product_(j=0)^p (1+2j).

Noninteger positive parameters follow by domination. Since H_n-H_m<=log((2n+1)/(2m+1))+B_m, Hölder and the compensated entropy bound prove for every fixed u>0

       E exp(u(S_n-S_m))<=C_u ((2n+1)/(2m+1))^(3u/2).         (8)

For the restart charge J_m, the global entropy bound and J_m<=8S_m imply E exp(2u J_m)<=C_u (2m+1)^(24u). On J_m<=1 bound exp(u J_m) by exp(u); on the complement Cauchy-Schwarz and (7) bound its expectation by C_u m^(12u-1/6) log(m+2). Therefore

       sup_m E exp(u J_m)<infinity for 0<u<1/72.             (9)

Restart the lower/upper bracket at m, using respectively the min/max of actual queue states and arrivals at each x. Let A_i be the past-measurable set where lower previous queue is zero and upper positive, restricted to [0,b_m]. Set X_i=1{U_i in A_i}, Y_i=int_(A_i intersect [0,U_i]) dx/(1-x). A low-coordinate mismatch implies X_i=1. The reflected bracket service inequality and telescoping as in A47 give

       sum_(i=m+1)^n Y_i <= J_m+8(S_n-S_m).

The exact conditional hazard inequality at the reference uniform law gives E exp(z X_i-(exp(z)-1)Y_i)|past<=1. Iterate with z=2a and write t=exp(2a)-1. Cauchy-Schwarz yields

       E exp(a sum X_i) <= [E exp(t J_m+8t(S_n-S_m))]^(1/2).

For m<=n<=2m the right side is bounded uniformly by (8),(9) and Hölder as soon as 2t<1/72 (for example a=1/1000). For high-coordinate discrepancies U_i>b_m, at least one previous queue is empty at b_m. The A137 endpoint order-statistic and binomial Chernoff bounds give probability <=3 exp(-2delta_m^2(i-1)) for each i>m. Thus probability of *any* high mismatch on this block is <=C exp(-c m^1/3), summing the geometric series and absorbing its delta_m^-2 factor. Write R_high for their count. By the global polynomial exponential moment of D_n (A47 or its weighted refinement), Cauchy-Schwarz gives

       E exp(a R_high) <= 1+
              (E exp(2a D_n))^(1/2) P(R_high>0)^(1/2)<=C_a

for every fixed a>0 and m<=n<=2m. Another Cauchy-Schwarz combines low and high counts and proves (1), e.g. with parameter 1/2000. All the exponential moments used here are at the reference law; no fixed-tilt local memory claim is made.

Partition any [m,n] into consecutive doubling blocks and a possible final truncated block. Minkowski proves the asserted L^p bound. For use below take blocks (t_(j-1),t_j] with endpoints 0,1,2,4,...,n (omit a duplicate final n). The first block has length one; the others have t_j<=2t_(j-1). Define R_j=R_(t_j)-R_(t_(j-1)), C_j=R_j-E R_j. Then ||C_j||_2 and E exp(a'|C_j|) are bounded uniformly for some a'>0, and there are at most two block endpoints greater than floor(n/2).

## 3. Final-half common neutral smoothing also preserves reset comparators

Use the exact four-step neutral switch of A44: when actual and comparator old high queues are empty below a fixed small delta0 and maximum gap <=delta0/8, two priorities from disjoint low intervals I,J in either order, followed by two high priorities >1/2, form a good block. Exchanging the first two full (U,V) pairs preserves both end states and actual geometry, shifts both lucky counts by one, and has zero discrepancy at every one of the four positions in either orientation.

Parse **only the final half**, starting after floor(n/2), with the same eligible-start rule (advance four at each attempt regardless of success, otherwise one). The reference proof of positive density works unchanged: with exponentially high probability the maximum gap threshold holds from floor(n/16) onward and the number of U_i<=delta0+delta0/8 is <=n/16; the union of the two busy-index sets has size <=3n/8. Hence >=n/8-O(1) indices in the final half are favorable, >=n/32-O(1) attempts cover them, and each attempt has a fixed positive conditional success probability. Iterating the same conditional Bernoulli exponential bound gives a number F of good blocks >=alpha n except with probability Ce^-cn, alpha,c>0. The commuting involutions produce conditional independent fair bits X~Bin(F,1/2); every R_j and C_j is orbit-invariant, including a block endpoint inside a switch (both discrepancy vectors are identically zero there).

For any m<=floor(n/2), let K^* be the comparator run afresh on the suffix U_(m+1),...,U_n. Its cumulative queues are <= the full comparator at every subsequent step by monotonicity. Consequently at any good block start they too are empty below delta0. The same two-low/two-high calculation for the reset comparator preserves its end state and shifts its lucky count by exactly the same one. Therefore on the final-half orbit, simultaneously

       K_n=B+X, K^*=B^*+X,

with orbit-measurable B,B^*. This is valid for each such reset time, and the parser is based only on the original common coupling. It is the additional neutral-reset fact needed for the next covariance estimate.

## 4. Gaussian-damped dyadic decorrelation

Put t=u/sqrt(n), |t|<=pi, and phi_K,c(t)=E exp(it(K_n-E K_n)). From the exact comparator normalizer, E K_m=mu m+(1/2)log(m+1)+O(1) and Var K_m=O(m+1). The monotone reset comparison gives J=K_m+K^*-K_n>=0 with

       E J<=C log(m+1).

Here J is distinct from the integral restart charge J_m in Section 1. For an early block endpoint m=t_j<=floor(n/2), C_j is prefix measurable, centered and independent of K^*. Subtract the characteristic factor exp(it(K^*+E K_m-E K_n)), which has zero expectation when multiplied by C_j. Both factors have the same fair-bit shift on the final-half orbit, so their difference factors out the conditional binomial characteristic function. On F>=alpha n its modulus is <=exp(-c n t^2); the difference of the phases is orbit-invariant and bounded by

       |exp(it(K_n-K^*-E K_m))-1|
               <= |t| |K_m-E K_m| + min(2, |t|J).

Since min(2,x)^2<=2x for x>=0, Cauchy-Schwarz and the uniform L^2 bound on C_j yield

       |E C_j exp(it(K_n-E K_n))|
          <= C exp(-c n t^2)(|t| sqrt(m+1)
                              + sqrt(|t| log(m+1)))+Ce^-c'n.

The exceptional orbit term uses Cauchy-Schwarz with its exponential probability and the uniform L^2 bound; there is no conditional-independence assertion about the prefix and the parser. For either of the at most two late blocks use just orbit invariance, giving C exp(-c n t^2)+Ce^-c'n.

Sum over dyadic endpoints. The sum of sqrt(m+1) is O(sqrt(n)), and the sum of sqrt(log(m+1)) is O(log^(3/2)(n+1)); n^-1/4 log^(3/2)(n+1) is bounded. Thus

       |E[(R_n-E R_n) exp(it(K_n-E K_n))]|
          <= C(1+|u|) exp(-c u^2)+Ce^-c'n, |u|<=pi sqrt(n).  (10)

The Gaussian damping is essential: a pointwise decorrelation estimate without the *shared reset* orientation would lose logarithmic factors in Fourier integration.

For the centered true characteristic function phi_L,c, expand exp(it(R_n-E R_n)) to first order. Its remainder has magnitude <=t^2(R_n-E R_n)^2/2 and is orbit-invariant. From (1) or the global moment estimate E(R_n-E R_n)^2<=C log^2(n+1); trivially |R_n-E R_n|<=2n. Conditioning on the orbit, using (10) for the linear term, proves

       |phi_L,c(u/sqrt(n))-phi_K,c(u/sqrt(n))|
         <= C [|u|(1+|u|)/sqrt(n)+u^2 log^2(n+1)/n] exp(-c u^2)
                   + C n^2 exp(-c'n).

In particular the difference is O(n^-1/2) in L^1(du) with any fixed polynomial weight |u|^r over the full lattice Fourier interval.

## 5. Centered local error, modes, and variance

The analytic comparator normalizer gives, on a fixed complex neighborhood of zero,

       log Z_K(s)=n Lambda(s)+(exp(s/2)-1)log n+log A(s)
                      + O(log(n+1)/n)

with locally uniform analytic derivatives. Centering by the exact derivative at zero cancels the entire linear term. On a sufficiently small fixed |t|<=t0, Taylor and the real-part bound yield

       log phi_K,c(t)=-nv t^2/2+O(n|t|^3+t^2 log(n+1)),
       |phi_K,c(t)-exp(-nv t^2/2)|
          <=C exp(-c n t^2)(n|t|^3+t^2 log(n+1)).

For t0<=|t|<=pi the common-binomial bound gives exponential smallness. Rescaling and integrating against every fixed |u|^r gives O(n^-1/2); Gaussian tails beyond the lattice interval are negligible. Combine with Section 4. Fourier inversion for Delta^r has rescaled multiplier [sqrt(n)(exp(-iu/sqrt(n))-1)]^r, of magnitude <=|u|^r and within C_r |u|^(r+1)/sqrt(n) of (-iu)^r. The Fourier phase uses x=(k-E L_n)/sqrt(n), so uniformity in k follows from absolute integration. The Gaussian derivatives give (2).

The r=0 estimate locates all global modes within o(sqrt(n)) of the mean by the strict Gaussian maximum, comparing to an integer nearest E L_n. In a fixed central Gaussian window g_v'(x) has sign opposite x and magnitude >=c |x|. At r=1, (2) makes Delta P(L_n=k) strictly positive left of E L_n-C and strictly negative right of E L_n+C within that window, for a sufficiently large fixed C. Apply the forward differences at a mode and at its predecessor to conclude the bounded separation (ties allowed). The mean asymptotic from the preceding checkpoint then gives the stated modal formula.

For variance, for each dyadic endpoint m=t_j (now any m<=n) independence of C_j and reset K^* implies Cov(R_j,K_n)=E C_j(K_m-J), with E J<=C log(m+1) and 0<=J<=n, including m=n. The prefix part is O(sqrt(m+1)). The uniform exponential tail of C_j gives, truncating at A log(n+1) for a sufficiently large A,

       E |C_j| J <= A log(n+1) E J
                      + n E[|C_j| 1{|C_j|>A log(n+1)}]
                  <= C log(n+1) log(m+1)+O(n^-1).

Sum over the dyadic endpoints to obtain Cov(R_n,K_n)=O(sqrt(n)+log^3(n+1))=O(sqrt(n)). Also Var R_n=O(log^2(n+1)) and Var K_n=nv+O(log(n+1)); this proves the variance assertion. This argument does not identify a logarithmic variance correction.

## Reproduction and scope

[Exact Python diagnostic](../sims/check_centered_local44.py): 104,976 restarted upper-queue histories; 4,069 rational entropy/Jensen and Dirichlet-moment identities; 5,184 three-queue reset-neutral orientation tests; 10,000 dyadic partitions. PASS locally. These validate the exact deterministic ingredients, not the analytic probability estimates. The reference law, shared reset neutral blocks, uniform dyadic discrepancy moments, and exact comparator analytic normalizer are all used at their stated scopes. The theorem supplies a bounded mean–mode difference and normalized optimal-order centered local derivative error, **not** a fixed nonzero genuine tilted CLT or all-order unimodality. Independent mathematical review is requested.
