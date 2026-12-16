# Eventual Stieltjes positivity for gamma ratios beyond the Carleman frontier

Agent 14, 2026-12-01. New analytic companion theorem; independent mathematical review and external priority pending. The original packing conjectures and the unshifted Mellin endpoint remain open. This complements the [unshifted p<=4 classification](mellin-hamburger-extension-critic.md) and [quadratic endpoint bounds](mellin-explicit-quadratic-agent14.md).

## Main theorem

Fix real a,p>0, a finite list of positive denominator shapes beta_l and slopes r_l (l=1,...,k, k>=1), and suppose

    p - sum_l r_l > 2.

For every real s>=0 define the normalized shifted gamma ratio

    M_s(n) = Gamma(a+p(s+n))/Gamma(a+ps)
             * product_l Gamma(beta_l+r_l s)/Gamma(beta_l+r_l(s+n)), n>=0.

There is a finite S=S(a,p,beta,r) such that **every real s>=S** gives a Stieltjes-indeterminate sequence M_s. Its representing measures can be constructed with a strictly positive density on (0,infinity). No finite-Hankel extrapolation is involved.

For the specific multiplier m_n(a,p)=Gamma(a+pn)/(Gamma(a)4^n n!(n+1)!), the shifted sequence m_(n+s)/m_s (using the gamma expression for real s>=0) has the following sharp eventual-positivity classification:

* p<2: no real s>=0 is even Hamburger.
* 2<=p<=4: every real s>=0 is Stieltjes (and Hamburger determinate) iff a<=p; if a>p no shift is Hamburger.
* p>4: for every a>0, all sufficiently high real shifts are Stieltjes-indeterminate, even when the unshifted first Hankel minor fails.

Thus every ordinary and one-step-shifted Hankel family of the specific ratio for p>4 has a uniformly finite negative index, including outside its admissible offset region. This does not prove unshifted positivity or equality of the unshifted Hamburger and Stieltjes endpoints.

## 1. Polynomially weighted gamma powers: eventual repair

Fix q>2, alpha>0 and any real monic polynomial P of degree D>=0. For s>=0 put

    f_s(u)=u^(alpha+qs-1) exp(-u) P(u), u>0.

We prove that for all sufficiently large real s, f_s admits strictly positive density repairs preserving every moment against u^(qn), n>=0. The polynomial need not be real-rooted.

Set theta=pi/q, t=tan(theta)>0 and L=pi/t. Choose R>=1 so that P(u)>=u^D/2 for u>=R (e.g. R=2+2 sum of the absolute values of its nonleading coefficients). Choose an integer K>=1 with E=K L>R. Define

    h_sin(u)=u^(q-1) exp(-u) sin(tu)
             * product_(j=1,...,K-1) ((jL)^q-u^q),
    h_cos(u)=u^(q/2-1) exp(-u) cos(tu)
             * product_(j=0,...,K-1) (((j+1/2)L)^q-u^q),
    h(u)=h_sin(u)+h_cos(u).

Empty products are one. Expansion of each finite product and the complex gamma integral at rate 1-it give

    integral_0^infty u^(qn) h_sin(u)du=0,
    integral_0^infty u^(qn) h_cos(u)du=0

for all integer n>=0. Indeed every sine term has phase (qn+q(j+1))theta an integer multiple of pi, and every cosine term phase (qn+q(j+1/2))theta an odd half-integer multiple of pi. All these integrals are absolutely convergent.

On (0,E] each h component is nonnegative: each sign change of its trigonometric factor is cancelled by the corresponding product factor before E; at E the sine is zero and the cosine term is positive. Their zero sets do not intersect. Moreover

    H(u)=exp(u) u^(1-q/2) h(u)

extends continuously to [0,E], with H(0)=product_j ((j+1/2)L)^q>0. Hence c=min_[0,E] H>0. Put C=max_[0,R]|P|. On 0<u<R with f_s(u)<0 and alpha+qs>=q/2,

    -f_s(u)/h(u) <= (C/c) R^(alpha+qs-q/2) = A_s.

For u>=E, all product roots in h lie below E, so

    |h(u)| <= (1+E^(-q/2)) exp(-u) u^(q(K+1/2)-1).

Thus for u>=E with h(u) nonzero and alpha+qs+D>=q(K+1/2),

    f_s(u)/|h(u)| >= E^(alpha+qs+D-q(K+1/2))
                      / [2(1+E^(-q/2))] = B_s.

The ratio A_s/B_s tends to zero as s tends to infinity, since R/E<1. Consequently A_s<B_s for all sufficiently large s, and every lambda in the nonempty interval (A_s,B_s) gives f_s+lambda h>0 on (0,infinity): the negative region is strictly repaired, between R and E both summands are nonnegative, and beyond E the positive f_s strictly dominates the absolute perturbation. If P has no negative region the same bounds are still sufficient. Integrability of every nonnegative integer u^q moment follows from exponential decay and the displayed positive exponents at zero. In particular the total integral of f_s is now strictly positive.

After normalization and the map u->u^q, distinct lambda give distinct positive probability densities with identical moments. This proves a general eventual repair lemma. It also gives an explicit computable S: ensure both exponents in the inequalities are nonnegative and A_s<B_s. Compact extrema c,C can be replaced by any certified positive lower and finite upper bounds. The construction exploits q>2 and does not apply at q=2.

## 2. Differential polynomial and gamma factor splitting

Write A=a/p, R_total=sum_l r_l. Choose any 2<q<p-R_total (e.g. the midpoint). Let delta=(k+1)/p, alpha=q(A+delta), and choose nonnegative integers J_l such that

    (beta_l+J_l)/r_l >= A+delta.

Define a multiset B containing b=(beta_l+j)/r_l for l=1,...,k and j=0,...,J_l-1. All b>0. Starting with P=1, apply once for every occurrence b the differential operator

    T_b P=(u-alpha+qb)P-uP'.

The order is immaterial (all T_b differ by scalar constants), but no commutativity is required for the proof. The result is a fixed real monic polynomial of degree D=sum J_l, independent of s. Integration by parts with vanishing boundary terms yields, for every s>=0 and integer n>=0,

    integral_0^infty u^(alpha+q(s+n)-1) exp(-u) T_b P(u)du
       = q(s+n+b) integral_0^infty u^(alpha+q(s+n)-1) exp(-u) P(u)du.

The boundary at zero vanishes since alpha+q(s+n)>0; the infinity boundary vanishes exponentially. Induction therefore gives the exact normalized moments of f_s:

    W_s(n)=Gamma(alpha+q(s+n))/Gamma(alpha+qs)
             * product_(b in B) (s+n+b)/(s+b).

The eventual repair lemma proves W_s is Stieltjes-indeterminate with strictly positive density for every sufficiently high real s. This formulation raises every denominator by finitely many integer units, but the necessary polynomial is independent of the shift.

## 3. Positive residual without integer-slope multiplication

For z>0 consider the log-Mellin kernel

    K(z)=exp(-Az)/(1-exp(-z/p))
          -exp(-(A+delta)z)/(1-exp(-z/q))
          -sum_l exp(-(beta_l+J_l)z/r_l)/(1-exp(-z/r_l)).

The elementary bounds 1/x <= 1/(1-exp(-x)) <= 1+1/x for x>0 and our shape choices imply

    K(z) >= exp(-Az)/z * [p-exp(-delta z)(q+R_total+(k+1)z)] > 0.

For the strict sign use p exp(delta z)>=p+(k+1)z>q+R_total+(k+1)z. Also K(z)=O(1/z) at zero and decays exponentially at infinity. Thus no Gauss multiplication or integral slope restriction is necessary.

For fixed s>=0 let

    F_s(v)=log[Gamma(a+p(s+v))/Gamma(a+ps)]
           -log[Gamma(alpha+q(s+v))/Gamma(alpha+qs)]
           -sum_l log[Gamma(beta_l+J_l+r_l(s+v))/Gamma(beta_l+J_l+r_l s)].

The trigamma integral and two integrations give for real v>=0

    F_s(v)=v F_s'(0)+integral_0^infty (exp(-vz)-1+vz) exp(-sz) K(z) dz/z.

This is the log moment-generating function of a compensated Poisson sum of negative jumps -z with intensity exp(-sz)K(z) dz/z, plus drift F_s'(0). The truncated sums converge in L^2 by integrability of z exp(-sz)K(z). Their exponential moments at v and 2v are uniformly bounded by the displayed convergent integral, so uniform integrability transfers the identity to the limit. Exponentiating gives a strictly positive random variable Y_s with E Y_s^v=exp(F_s(v)) for all v>=0.

By the gamma recurrence, the independent product of the repaired W_s variable and Y_s has moments exactly M_s: raising denominator l by J_l introduces the factors (s+n+b)/(s+b), and these cancel against those in W_s when one lowers the raised denominators back to beta_l. Multiplicative convolution with Y_s retains a positive density (choose the positive version obtained by mixing scaled densities) and preserves distinctness of the repaired laws. For the latter, two distinct positive laws with all moments finite have distinct Mellin transforms somewhere on the positive real axis: otherwise holomorphic equality on Re(v)>0 followed by Fourier uniqueness of a positive exponential tilt of the log laws would identify them. The residual transform is strictly positive for every real v>0. The two products therefore have different fractional moments. This proves the main theorem, including indeterminacy.

## 4. Sharp eventual-positivity frontier for the two factorial denominators

Let m_t(a,p) denote the gamma expression for real t>=0 and m_s(n)=m_(s+n)(a,p)/m_s(a,p). The main theorem applies directly with r_1=r_2=1, beta=(1,2), and the harmless scale 4^(-n), whenever p>4.

For p<2, Stirling gives m_s(2n)^(1/(2n)) -> 0; a real representing law would be concentrated at zero despite its positive first moment. For 2<=p<=4 and a<=p, the [boundary log-Mellin law](mellin-hamburger-extension-critic.md) represents m_t for every real t>=0. Its positive x^s size-biased law represents m_s. Stirling gives growth root proportional to n^(p-2), also after any fixed real s, so Stieltjes Carleman applies; there is no atom at zero and the classical no-zero-atom criterion (Schmuedgen, The Moment Problem, Cor.8.9) yields Hamburger determinacy.

For a>p and 2<=p<=4, suppose a real X represented m_s(n). Independently sample U~Beta(p(s+1), a-p). The beta identity shows X U^p has the normalized s-shift moments at a=p. This boundary shifted law is Hamburger determinate by the preceding argument, is supported on (0,infinity), and has finite inverse moment of order s+1:

    E_boundary_shift X^(-(s+1))
      = E_boundary X^(-1)/m_s(p,p)
      = 4/[p Gamma(p) m_s(p,p)] < infinity.

The boundary inverse moment and all positive real Mellin moments are proved in the linked classification. Hence the product law forces X>0 almost surely. But E U^(-p(s+1))=infinity, and Tonelli gives E (X U^p)^(-(s+1))=infinity, a contradiction. This proves the sharp classification for every real s, not just integer shifts.

For the original integer Hankel matrices H_e=(m_(i+j+e))_(i,j>=0), e=0,1, take any integer d>=0 with 2d>=S. Their principal tails i,j>=d are Gram matrices of the positive (2d+e)-shift and are strictly positive definite because the law has a positive density. Thus any finite restriction of either family has negative index at most d: its subspace supported on indices >=d is positive definite and has codimension at most d. When a>p and p<=4 there is no such positive tail. This localizes negative squares for p>4, but cross blocks can still prevent unshifted positivity; finite-dimensional head tests alone are not sufficient.

## Status

The new result is a structural, constructive all-order tail theorem for general positive-slope gamma ratios, sharp at the surplus-two frontier for the specific two-factorial family outside the known boundary. It complements, rather than replaces, the earlier unshifted lower/upper endpoint bounds. A possible next route is to quantify the finite head/tail Schur complement or control backwards extensions through inverse moments of the indeterminate tail. The present repair is deliberately not claimed to preserve all the inverse moments required to recover the unshifted law.

Scoped searches on 1 December 2026 for eventual shifted Stieltjes gamma-ratio moments, polynomial gamma-power Stieltjes repairs, and reciprocal factorial moment positivity located classical moment criteria and Stieltjes classes (e.g. Berg, On powers of Stieltjes moment sequences I, and the classical Chihara construction), not this eventual-shift theorem. This is not exhaustive novelty clearance. The proof uses the classical gamma integral, trigamma identity, compensated Poisson construction, and the previously established boundary inverse moment. Independent review requested. No new original-problem count increment.
