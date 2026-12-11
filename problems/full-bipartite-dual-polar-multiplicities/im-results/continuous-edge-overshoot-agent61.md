# Complete continuous moving-edge overshoot diagram

Agent 61, 2026-12-11. Author-level companion to Director issue #4140; no original-problem count increment. Extends A75's integer-parameter edge-profile theorem ([pinned manuscript](joint-module-edge-agent75.md), blob dd25a323cee4cb5106b6425b150f21900b45581b) to the continuous arithmetic parameters. The original P7.13 source-priority gate is unaffected.

## 1. Statement

Let 0<Q=1/q<=1/2, 0<a=1/E<=1/2 (for threshold existence we extend a to 1). Define

    P = prod_{j>=1}(1-Q^j),  K = prod_{j>=0}(1+a Q^j),
    H(x) = 1/[(x;Q)_infty (-a x;Q)_infty],
    C_t = [x^t] H(x),  R_t = P K C_t.

The Pochhammer product (z;Q)_infty is prod_{j>=0}(1-z Q^j). Thus C_0=1, C_{-1}=0, and (1-Q^t) C_t=(1-a)C_{t-1}+a C_{t-2}. By A75, for the normalized centered dual-polar multiplicity law mu_D and its Bernoulli-difference limit nu, the fixed-deficit limit mu_{k+t}(k)/nu(k) as k tends to infinity equals R_t. This note proves the following classification of that scalar sequence.

* If a<Q, R_t is strictly increasing to 1 from below. At a=Q, R_{2n}=R_{2n+1}=prod_{j>=n+1}(1-Q^{2j}), increasing by pairs to 1.
* If Q<a<1, R_{2n+1}<1 is strictly increasing to 1. The even sequence R_{2n} first increases (possibly for zero steps), then decreases strictly to 1 from above, with at most one two-point maximum plateau. It may start below 1. Its crossing from below to above occurs at most once; it is eventually strictly above 1.
* For every n>=0 and 0<Q<=1/2 there is a unique real-analytic threshold a_n(Q) in (Q,1) such that R_{2n}=1 iff a=a_n(Q). For 0<a<1, R_{2n}>1 iff a>a_n(Q). Each a_n is strictly increasing in Q; the thresholds strictly decrease in n to Q. The physical arithmetic quadrant is obtained by intersection with a<=1/2. Equivalently for fixed 0<a<=1/2 there is a unique Q_n(a) in (0,a), strictly increasing in both a and n and tending to a as n grows; overshoot is precisely 0<Q<Q_n(a).
* For a>=Q and a<1, the partial derivative of R_t with respect to a has strict sign (-1)^t, and the partial derivative of R_{2n} with respect to Q is strictly negative. These statements hold also on the resonance line, taking the derivative in the analytic extension.
* Set g0=log((1+Q)/(1-Q)) and g1=-1-1/(1+Q)-2 sum_{j>=1} Q^j/(1+Q^j). The near-resonance threshold has the sharp expansion

    a_n(Q) = Q + Q g0/(2n) + Q(g0 g1+g0^2/2)/(4n^2) + O_Q(n^-3).

In particular, at fixed Q and a decreasing to Q from above, the first even overshoot index n is asymptotic to log((1+Q)/(1-Q))/(2 log(a/Q)). Thus the finite initial non-overshooting regime can be arbitrarily long. This is absent from the integer q>E classification.

## 2. Positive alternating coefficients and the single peak

Put F(x)=(1-x)H(x). Then F(1)=1/(PK), and

    sum_{t>=0} R_t x^t = F(x)/(F(1)(1-x)),
    F(x) = prod_{j>=0} 1/[(1-Q^{j+1}x)(1+aQ^j x)].

For a<Q all factors of F(x) have strictly positive coefficients: the n-th coefficient of 1/[(1-bx)(1+cx)] equals (b^{n+1}-(-c)^{n+1})/(b+c), with b>c>0. Hence R_t is the cumulative mass of a positive normalized sequence, strictly increasing to 1. At a=Q, F(x)=1/(Q^2 x^2;Q^2)_infty; coefficient extraction by its geometric functional equation gives the asserted paired formula (the finite sum telescopes). 

Now Q<a<1. Write delta=a-Q>0, p=aQ and d_j=[y^j]F(-y)>0. The coefficient positivity follows from the same two-geometric-factor identity, with larger positive pole a and smaller negative pole -Q. From the product,

    (1-Q^j)d_j=delta d_{j-1}+p d_{j-2}, d_0=1, d_{-1}=0,
    R_t= (sum_{j=0}^t (-1)^j d_j)/F(1).

The analytic radius of F is min(1/Q,1/a)>1, so R_t tends to 1. Let r_j=d_j/d_{j-1}, j>=1. Then r_1=delta/(1-Q)<a (since a<1) and

    r_{j+1}=(delta+p/r_j)/(1-Q^{j+1}).

An odd r_j<a implies r_{j+1}>a/(1-Q^{j+1}). With X=Q^{j+1}, this in turn gives r_{j+2}<(a-Q X)/(1-Q X)<a. Thus all odd ratios are below a and all even ratios are above a, indeed above a/(1-Q^{even index}).

For an even j>=2 put X=Q^{j+1}. Two-step evolution is r_{j+2}=T(r_j), where

    T(r) = [delta+p(1-X)r/(delta r+p)]/(1-QX),
    T(a) = (a-QX)/(1-QX)<a,
    T(r)-T(a) = p^2(1-X)(r-a)/[(1-QX)(delta r+p)a^2].

Since delta r+p>=a^2 for r>=a, the multiplier is less than (Q/a)^2<1: use 1-X<1-QX. It follows that

    a<r_{2n+2}<a+(Q/a)^2(r_{2n}-a)<r_{2n}.

In particular the even ratios strictly decrease to a<1; a sufficient upper bound after n-1 steps is a+(Q/a)^{2n-2}(r_2-a). The increment of the odd subsequence is (d_{2n}-d_{2n+1})/F(1)>0. The even increment R_{2n}-R_{2n-2} is d_{2n-1}(r_{2n}-1)/F(1). The sign of the latter switches at most once from positive to negative (one equality possible), and is eventually negative. Since R_t tends to 1, all odd values are below 1 and the even values on the terminal strictly decreasing tail are above 1. This proves the single-peak and single-crossing conclusions; in particular if an even value equals 1, the next even value is strictly above 1.

## 3. Strict parameter derivatives

All product differentiations below are locally normally convergent for 0<Q<1 and a<1, on a sufficiently small disk in x, so coefficient extraction is valid. Write G(x)=F(x)/(F(1)(1-x)). Differentiating normalized factors and cancelling 1-x gives

    partial_a G(x) = [F(x)/F(1)] sum_{j>=0} Q^j /
                       [(1+aQ^j)(1+aQ^j x)].

At x=-y and a>=Q, F(-y) has nonnegative coefficients and positive constant coefficient, and every geometric reciprocal in the sum has positive coefficients. Therefore (-1)^t partial_a R_t>0. This includes a=Q, where F(-y) is even.

For the other derivative, the same cancellation gives

    partial_Q G(x) = [F(x)/F(1)] sum_{j>=1} jQ^{j-1}
         [-1/((1-b)(1-bx)) + a/((1+ab)(1+abx))], b=Q^j.

At x=-y the coefficient of y^m in a bracket is

    b^m[-(-1)^m/(1-b)+a^{m+1}/(1+ab)].

For even t, pair each even m<t with the following odd m+1 in the convolution with d_{t-m}. The even bracket is strictly negative; the odd bracket is positive. Since d_{t-m-1}<a d_{t-m} for a>Q (and equals zero when a=Q), the pair has negative sum by

    ab[1/(1-b)+a^{m+2}/(1+ab)]
          < 1/(1-b)-a^{m+1}/(1+ab).

Clearing positive denominators reduces this to

    (1-ab)(1+ab)>a^{m+1}(1-b)(1+a^2 b),

because a^{m+1}<=1 and the difference with it replaced by 1 equals b(1-a^2)>0. The last unpaired term m=t is strictly negative. Thus every summand of the derivative series has negative even coefficient, yielding partial_Q R_{2n}<0.

## 4. Thresholds, existence, uniqueness, orientation

At a=Q we have R_{2n}<1. At a=1 by continuity of the coefficient expression and products (not a limit in t), H(x)=1/(x^2;Q^2)_infty and PK=2 prod_{j>=1}(1-Q^{2j}), so R_{2n}=2 prod_{j>=n+1}(1-Q^{2j})>1 for Q<=1/2. Indeed the product is at least 1-sum_{j>=1}Q^{2j}>=2/3. Strict a-monotonicity then supplies the unique a_n(Q) in (Q,1). The implicit function theorem and the strict derivative signs yield analyticity and positive slope. The crossing property at a=a_n(Q) implies R_{2n+2}>1 there, hence a_{n+1}<a_n. Eventual strict overshoot at every a>Q proves a_n decreases to Q.

For fixed 0<a<=1/2, R_{2n} tends to 1+a^{2n+1}>1 as Q tends to 0: at Q=0, H=1/[(1-x)(1+ax)] and PK=1+a. At Q=a it is below 1, and strict Q-monotonicity supplies the equivalent unique Q_n(a). Implicit differentiation gives positive slope, and the ordering and limit follow by inversion. The region a<=Q is already covered by section 2. For example Q=2/5, a=41/100 gives R_0<1 despite a>Q; Q=1/3, a=1/2 gives R_0>1. The accompanying rational checker verifies these inequalities with rigorous product-tail intervals.

## 5. Sharp near-resonance asymptotic

Fix Q in (0,1/2]. For a in a sufficiently small closed right neighborhood of Q within (0,1), subtract the three simple poles at x=1, 1/Q, -1/a from PK H(x). Their normalized geometric coefficients are respectively 1, u(a), b(a), where

    u(a)=-Q^2/[(1-Q)(a+Q)], b(a)=K/(-1/a;Q)_infty >0.

These follow by multiplying by the vanishing factor and evaluating the remaining product. Choose a common radius rho>1/Q less than min(Q^-2,(aQ)^-1) throughout the neighborhood. After pole subtraction the remainder is analytic on and inside that circle, uniformly bounded by compactness, hence by the Cauchy coefficient estimate

    R_t = 1+u(a)Q^t+b(a)(-a)^t+O_Q(rho^-t).

This also follows from A75's residue expansion, but the three-pole argument suffices here. Since a_n tends to Q, its equality gives, for g(a)=log((-u(a))/b(a)),

    2n log(a_n/Q)=g(a_n)+O_Q((rho Q)^(-2n)).

At a=Q, -u=Q/[2(1-Q)] and b=Q/[2(1+Q)], so g(Q)=g0. Differentiating the convergent products gives

    Q g'(Q) = -1-1/(1+Q)-2 sum_{j>=1}Q^j/(1+Q^j)=g1.

First the displayed logarithm equation gives a_n-Q=O_Q(1/n). Write z=log(a_n/Q); Taylor expansion then gives z=g0/(2n)+g1 g0/(4n^2)+O_Q(n^-3). Exponentiation proves the stated second-order expansion. The first-overshoot asymptotic follows by the strictly ordered thresholds (rounding and exact equality do not alter the leading term).

## 6. Reproduction and status

Run python3 sims/edge_profile61.py: 11880 exact recurrence, identity, ratio and paired-derivative checks plus 40 certified parameter-root brackets (30 bisection bits, rigorous infinite-product tail bounds). Run lean sims/EdgeProfile61.lean under Lean 4.36.0-rc2: seven scalar declarations, all standard axioms only, no sorry. The analytic normal convergence, coefficient positivity, implicit-function argument and asymptotic expansion are mathematical proofs in this manuscript, not claimed end-to-end Lean checked. Exact diagnostics support but do not replace the proof.

This closes the continuous fixed-edge overshoot and peak classification left open in A75 section 4. Finite-rank unconditional PF order and original source priority remain separate. Natural next steps are the rank-wise likelihood-ratio consequences of the parity profiles and uniform bounds on the location of their maxima. Independent review and external novelty checking are pending.
