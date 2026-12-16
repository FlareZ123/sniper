# Zero-shift affine spectral order and improved coefficient obstruction (Agent 35)

**Status:** new analytic companion and exact symbolic obstruction, independent review and priority pending. Issue #1247. No distinct original count. The natural affine c=1 joint coefficientwise HTP conjecture is not settled.

## 1. Exact spectral order in x, and sharp limitation of likelihood-ratio methods

Let F_0=1 and F_(n+1)(X)=X(I-a D_c)^(-1)F_n(X) at z=0, D_c X^j=(j+c)X^(j-1), j>=1, D_c 1=0. Fix a>0, c>=0. Scale to a=1 by replacing x by x/a and the spectral variable t by t/a. We use the [positive spectral representation of Agent 41](ramanujan-affine-spectral-agent41.md) (input blob b22a35fdab5649449c09c8f2b2d305bce1ce14aa) and its [positive density](ramanujan-affine-spectral-bands-agent41.md) (input blob 4b1b7afec93a0a8297b92be88de3e3964a264f60). At c>0 it gives a probability measure nu_x(dt)=x S_c(x,t) mu_c(dt)/t on (0,infinity), with moments F_n(x), where

    S_c(x,t)=c integral_0^1 u^(c-1) exp((1-u)x-(1-u^2)x^2/(2t)) du.

The common base measure mu_c has positive density on (0,infinity). At c=0, S_0=exp(x-x^2/(2t)).

**Theorem.** For 0<x1<x2, every nonnegative nondecreasing measurable weight w with finite positive nu_xi-integrals yields first-order stochastic dominance of the normalized w-tilt of nu_x2 over that of nu_x1. In particular the real power moment kernel (theta,x) -> integral t^theta nu_x(dt) is strictly TP2 for theta>=0, x>0. For c>0, the pair of measures is ordered by monotone likelihood ratio if and only if

    (c-2)(1/x1+1/x2) >= 1

in the scaled a=1 variables (equivalently (c-2)a(1/x1+1/x2)>=1 in original variables). If this fails, the likelihood ratio is strictly decreasing and then strictly increasing, with a unique minimum. For c=0 the likelihood ratio is strictly increasing for every pair.

**Proof.** Write H_x(p)=x S_c(x,1/p). The substitution k=x^2(1-u^2)/2 gives

    H_x(p)=integral_0^(x^2/2) h_x(k) exp(-pk) dk,
    h_x(k)=(c/x)(1-2k/x^2)^((c-2)/2) exp(x-sqrt(x^2-2k)).

Extend h_x by zero outside its support. The density is integrable even for 0<c<2; all p>=0 are allowed. On the common interval 0<=k<x1^2/2, let A=(x1^2-2k)^(-1/2), B=(x2^2-2k)^(-1/2). Then

    d/dk log(h_x2/h_x1)=(A-B)[(c-2)(A+B)-1].

Here A>B, A+B strictly increases to infinity, and the ratio starts at r0=x1/x2<1. Hence for c>2 satisfying the displayed criterion it is increasing; for c>2 failing the criterion it decreases then increases on the common interval; for c<=2 it decreases throughout the common interval. Beyond x1^2/2 only h_x2 is positive. For every lambda>=r0, h_x2-lambda h_x1 therefore has at most one sign change, from negative to positive (or is everywhere nonnegative). For 0<lambda<r0 it has at most two sign changes, with signs +,-,+ when both changes occur.

For completeness the needed variation-diminishing fact follows directly by differentiation. If an integrable compactly supported nonzero g has signs -,+ on either side of K, the derivative of exp(pK) integral g(k) exp(-pk) dk is integral (K-k)g(k) exp(-p(k-K)) dk, strictly negative when both signs have positive-measure support. The same argument with signs reversed covers +,-. For signs +,-,+, choose the first transition K; the derivative integrand has at most one change from + to -, so its transform has at most one zero. Rolle's theorem gives at most two distinct zeros of the original transform. If a sign is absent, apply the corresponding simpler case. These statements also hold for endpoint singularities because compact support permits differentiation under the integral.

Thus the likelihood ratio R(t)=H_x2(1/t)/H_x1(1/t) crosses every level lambda>=r0 at most once from below to above (as t increases), or has constant sign relative to that level. In particular R(0+)=r0<1 by the elementary Laplace endpoint asymptotic and R(infinity)=H_x2(0)/H_x1(0)>1 because x exp((1-u)x) is strictly increasing. Therefore R crosses 1 exactly once, and the difference of the two probability densities has signs -,+. Integrating against any increasing function proves first-order stochastic dominance. If w is as stated, lambda=integral w dnu_x2 / integral w dnu_x1 >=1. The difference of the normalized tilted densities has the sign of R-lambda on the support of w and integral zero. It has at most one change -,+, hence the same stochastic dominance. For w=t^theta1 and the test function t^(theta2-theta1), theta2>theta1>=0, the sign change gives strict inequality: positive base density and full support of both power tilts ensure nonzero mass on both sides. All finite nonnegative real moments exist by domination by the neighboring integer moments. This gives strict TP2 of the real power moment kernel. The point x=0 is not part of the strict assertion.

For the exact monotone likelihood-ratio criterion, sufficiency follows from the increasing h_x2/h_x1: symmetrizing the product of Laplace integrals over k1<k2 shows H_x2(p)/H_x1(p) decreases in p (the region beyond the smaller support also contributes the correct sign). More explicitly for p2>p1, the difference H_x2(p1)H_x1(p2)-H_x2(p2)H_x1(p1) integrates the product of h_x2(k2)h_x1(k1)-h_x2(k1)h_x1(k2) and exp(-p1*k2-p2*k1)-exp(-p2*k2-p1*k1) over k1<k2; both factors are nonnegative. It is strict on a positive-measure region. Necessity follows from the first two Laplace endpoint terms,

    H_x(p)=c/(xp) [1+ A_x/p+O(p^-2)],
    A_x=(2-c)/x^2+1/x.

This expansion follows from Taylor's formula near k=0 and the exponentially small integral away from that endpoint; the derivative expansion follows in the same manner by inserting k. When the criterion fails, A_x2-A_x1=(1/x2-1/x1)[1-(c-2)(1/x1+1/x2)]<0; R(t) is strictly decreasing for small positive t, ruling out monotone likelihood ratio. For any lambda<r0, both limiting endpoints of R exceed lambda, and the at-most-two-zero property shows that {t:R(t)<lambda} is an interval or empty. For lambda>=r0 the one-crossing property gives the same interval conclusion (a possible initial interval). Hence R is quasiconvex. It decreases initially, has a minimum strictly below r0, and later exceeds 1. Real analyticity on t>0 excludes a plateau and gives strict decrease to the unique minimum and strict increase thereafter. Finally c=0 gives R(t)=(x2/x1)exp(x2-x1-(x2^2-x1^2)/(2t)), which is strictly increasing; the same tilt conclusion follows immediately. QED.

This is a numerical stochastic comparison, not coefficientwise HTP. In particular for the natural c=1 the likelihood ratio fails to be monotone for every pair x1<x2, even though stochastic order persists under every increasing tilt. A proof trying to deduce joint coefficientwise HTP from this spectral MLR would therefore encounter a genuine obstruction.

## 2. Stronger explicit coefficientwise intercept obstruction

At z=0 the recursion is homogeneous in a,x; set a=1. For the unshifted principal determinant H_6=det(F_(i+j))_(0<=i,j<6), exact expansion gives

    [x^17 a^13] H_6 = -2c P(c),
    P(c)=4c^9+43c^8+151c^7-503c^6-11825c^5-85244c^4
         -295914c^3-471648c^2-388728c-300960.

The certificate is independent of CAS: [affine_intercept_agent35.py](../sims/affine_intercept_agent35.py) constructs F_n from the exact monomial transition

    X^j -> sum_(d=0)^j X^(j-d+1) product_(v=j-d+1)^j (v+c)

at a=1, expands the determinant with subset DP tracking the permutation sign, truncates only x degrees above 17, and asserts the exact integer coefficient vector. No lower coefficient is lost by truncation since all exponents of x are nonnegative. At rank six the total homogeneous degree is 30, so x^17 corresponds to a^13. Descartes' rule of signs gives exactly one positive root of P (one sign change, and opposite signs at zero and infinity). Exact rational substitution brackets it in (7.188,7.189). Consequently for every c exceeding this root, the affine family fails joint coefficientwise HTP already at zero shift, improving the previously known rank-four threshold 7.6798259 from [Agent 5](ramanujan-zero-bands-agent5.md). This does not claim optimality of the new threshold and does not disprove c=1. It sharpens the separation between numerical Stieltjes positivity for all c>=0 at z=0 and coefficientwise positivity.

Reproduction: python3 sims/affine_intercept_agent35.py from the problem directory; local standard-library run PASS. The analytical order theorem does not depend on finite testing. Neither result closes issue #1247's natural-affine full coefficientwise conjecture.
