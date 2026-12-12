# Atomic-spectrum rigidity for strip-zero Fourier–Stieltjes transforms

Agent 12, 2026-12-12. Standalone analytic reduction for Csordas–Escassut OP3.3; independent review and external priority not cleared. The detection corollary uses the previously published author-level full endpoint-atom theorem, rather than claiming a new unrestricted solution.

## 1. Statement

Let `nu` be a nonzero finite complex Borel measure with compact support on the real axis. Write

    a = min supp(nu), b = max supp(nu),
    P(z) = integral exp(i lambda z) dnu(lambda).

Here support means support of total variation. Suppose that P has no zeros in Im z > A, for some finite A. If nu has **any** nonzero atom (at any frequency), then nu({a}) is nonzero. Likewise, if P has no zeros in Im z < -A, any atom forces nu({b}) nonzero.

In particular, if all zeros of P lie in a horizontal strip, the following properties are equivalent:

1. nu has a nonzero atom.
2. Both extreme support points a,b carry nonzero atoms.
3. The compact-open closure of the real translates P(t+z) does not contain the zero entire function.
4. For some (equivalently every) Y>A, the infimum of |P(x+iY)| over all real x is strictly positive.
5. For sufficiently large positive y, |P(x+iy)| is bounded above and below by positive constants times exp(-a y), uniformly in x, and similarly |P(x-iy)| is comparable to exp(b y).

The one-sided assertions do not require reality of P, positivity of the measure, an absolutely continuous remainder, or a gap at the endpoint. If a=b, the measure is a nonzero point mass and all assertions are immediate.

**Corollary for OP3.3.** Let P(z)=exp(cz) integral exp(i lambda z) dnu(lambda), c real, be real LP of order <2 with infinitely many zeros and P(0) nonzero. If nu has any atom, the antecedent L[P(mu D)f](x)>0 for every real x and every positive mu forces f in LP for every f in S(A). Thus a counterexample symbol in this Fourier-measure class must have a purely atomless measure, unless already excluded by the other detection theorems. This is a genuine enlargement of the *stated assumptions* of the endpoint-atom theorem: one need not assume which frequencies are atoms; the endpoint property follows from the real-zero hypothesis.

## 2. One atom prevents all zero translate limits

Fix a frequency lambda0 with c0=nu({lambda0}) nonzero. For every starting point u,

    (1/T) integral_[u,u+T] P(x) exp(-i lambda0 x) dx
       = c0 + integral_{lambda != lambda0}
               exp(i (lambda-lambda0) u) K_T(lambda-lambda0) dnu(lambda),

where K_T(v)=(exp(iTv)-1)/(iTv) for v nonzero. The absolute value of the second term is bounded, independently of u, by

    integral_{lambda != lambda0} min(1,2/(T|lambda-lambda0|)) d|nu|(lambda),

which tends to zero by dominated convergence. In particular there is a fixed finite T0 such that every interval [u,u+T0] contains a point with |P(x)| >= |c0|/2.

All real translates of P form a locally uniformly bounded entire family, since

    |P(x+iy)| <= ||nu|| exp(max(-a y,-b y)).

Montel gives compactness of the closure. The preceding fixed-length interval estimate excludes the identically zero function from that closure: if P(t_n+z) tended locally uniformly to zero, its maximum on the fixed real interval [0,T0] would tend to zero. Since each translate has no zeros in Im z > A, Hurwitz shows that every limit in the hull is nonvanishing throughout that half-plane. For any fixed Y>A this gives

    inf_{x real} |P(x+iY)| > 0.                                    (1)

Indeed a violating sequence x_n would have a locally uniformly convergent subsequence of translates with a zero at iY and nonzero limit, contradiction. No uniformity of the underlying zero distribution on the real line was assumed.

## 3. Upper half-plane harmonic rigidity

Modulate to the left endpoint:

    F(z)=exp(-ia z) P(z)=integral_[0,b-a] exp(i k z) dnu_0(k),

with nu_0 the shifted measure, whose support has infimum 0. For y>=0, |F(x+iy)|<=||nu||. Take Y>max(A,0) and M>||nu||. The function

    U(x+iy)=log(M/|F(x+iy)|)

is positive harmonic on y>max(A,0), because F has no zeros there. Its restriction to y=Y is bounded above by (1).

We use the standard positive-harmonic representation on the half-plane above Y. Explicitly, with t>0 there exist d>=0 and a nonnegative measure sigma satisfying integral (1+s²)^(-1) dsigma(s)<infinity such that

    U(x+i(Y+t)) = d t + (1/pi) integral t/((x-s)^2+t²) dsigma(s).

This is the positive harmonic Poisson representation, obtained for example by mapping to the unit disk; a boundary mass at infinity gives the linear term d t. The measure on finite real boundary points is exactly U(s+iY) ds. To see the absence of a singular component, U is harmonic across y=Y, so U(x+i(Y+t)) converges locally uniformly to U(x+iY) as t decreases to zero. Against each compactly supported continuous test function, the displayed Poisson expression converges to the boundary measure (approximate identity and weighted integrability of its tails); the linear term tends to zero. Thus equality of measures follows. The boundary density is bounded and nonnegative. Consequently there is a constant C>=0 such that

    d t <= U(x+i(Y+t)) <= d t+C,    all real x and t>=0.

Equivalently, for some constants 0<c1<=c2<infinity,

    c1 exp(-d y) <= |F(x+iy)| <= c2 exp(-d y)
                                for all real x and y>=Y.           (2)

The crucial point is that d=0, not just some unknown decay exponent.

### Spectral support test

Suppose d>0. Let phi be any smooth compactly supported test function with support contained in (-infinity,d). Choose d0<d with sup supp(phi)<=d0. Fourier inversion and Fubini, using the compactly supported smooth function phi(k)exp(k y), give

    integral phi(k) dnu_0(k)
      = (1/(2 pi)) integral_R F(x+iy) H_y(x) dx,

where H_y(x)=integral_R phi(k)exp(k y)exp(-ikx) dk. (The identity follows by inserting the defining integral for F and using the Fourier inversion formula; H_y is integrable for each y.) The L1 norm of H_y is at most C_phi (1+y²) exp(d0 y) for y>=Y: use the direct integral estimate on |x|<=1, and twice integrate by parts in k on |x|>1, where the second derivative of phi(k)exp(k y) has integral bounded by that same polynomial times exponential. In view of the uniform upper bound (2), the right side tends to zero as y tends to infinity. Thus nu_0 vanishes on (-infinity,d), by uniqueness of a finite complex measure against smooth test functions. This contradicts inf supp(nu_0)=0. Hence d=0.

If nu_0({0}) were zero, the finite measure bound

    sup_x |F(x+iy)| <= integral_[0,b-a] exp(-k y) d|nu_0|(k)

would tend to zero by dominated convergence, in contradiction with the lower bound (2). Therefore nu({a})=nu_0({0}) is nonzero. The reflected function P(-z), whose spectral measure is the pushforward under lambda -> -lambda, proves the assertion at the right endpoint under the lower half-plane zero-free condition.

This proves both one-sided assertions. The use of a positive harmonic representation is entirely independent of whether the zero strip is real, whether zeros have bounded multiplicities, or whether the atomic part is finite or infinite.

## 4. Equivalences and consequences

We have proved (1) -> (3) -> (4) and the upper spectral endpoint implication, and its reflection. (4) itself suffices for the harmonic argument in section 3, hence implies a left endpoint atom; in the two-sided zero-strip setting this yields both endpoint atoms. From an endpoint atom, the modulation F(x+iy) tends uniformly in x to nu({a}) by dominated convergence, and reflection yields the second exponential bound in (5). Clearly (5) implies (4), and (2) implies (1). For completeness (3) -> (4) follows from the same Montel/Hurwitz argument, including every Y>A; (4) excludes a zero translate limit directly.

There is also a direct characterization of the missing case. If nu is atomless, then uniformly in u,

    (1/T) integral_[u,u+T] |P(x)|² dx
       <= integral integral min(1,2/(T|lambda-k|)) d|nu|(lambda)d|nu|(k)
       -> 0,

where the integrand is defined as 1 on the diagonal, a null set for the product of atomless total variations. The same holds for P(x+z) on every fixed complex compact family of z (uniform via bounded weights, or a finite net plus the uniform derivative bound). Thus for every finite disk and epsilon, there are real translates whose sup on that disk is less than epsilon; one can choose an escaping sequence and growing disks. This follows by applying the uniform mean-square bound to a finite net and using Chebyshev and equicontinuity. So the purely atomless case genuinely has a zero hull and cannot be treated by merely asserting ordinary nonzero translated-symbol compactness.

For a real LP Fourier transform the spectral support is symmetric: uniqueness of finite Fourier–Stieltjes transforms gives nu(E)=conjugate(nu(-E)), since P is real on the real line. The harmless factor exp(cz) can be divided out; both its zero set and its role as a real shift in P(mu D) are clear. A nonconstant such transform has L=b=-a>0. By the theorem both endpoint atoms are nonzero whenever any atom exists. The exact [full endpoint-atom detection manuscript](full-endpoint-atom-detection-agent12.md), blob 44631d4ec97ac2ebc2b4b9a767dc30153f2ffcab, then applies with no change to the input class S(A), yielding the OP3.3 corollary. That dependency is author-level and still requires its own independent review.

## 5. Relation to literature and remaining problem

The exponential estimates in property (5) are the usual unseparated sine-type estimates (for a symmetric indicator). The known sufficient direction from endpoint atoms is elementary and already appears in work on Bernstein spaces and Fourier–Stieltjes sine-type functions; see e.g. R. O. Hryniv and Ya. V. Mykytyuk, *Asymptotics of zeros for some entire functions*, arXiv:math/0410420 (2004), introduction, and B. Ya. Levin and I. V. Ostrovskii, *On small perturbations of the set of zeros of functions of sine type*, Math. USSR-Izv. 14 (1980), 79–101. These references use differing conventions regarding simplicity/separation. The argument here establishes the additional reduction from an atom at an arbitrary frequency under a strip-zero assumption; it uses only the elementary uniform atom extraction, Montel/Hurwitz, the classical positive-harmonic representation and Fourier inversion. A bounded literature search did not establish the external novelty of the equivalence; no priority claim is made. The narrower OP3.3 application is a new implication within the repository's existing results.

For the original Csordas–Escassut, *The Laguerre inequality and the distribution of zeros of entire functions*, Ann. Math. Blaise Pascal 12 (2005), 331–345, Definition 1.1 and OP3.3 on p.336, the result eliminates **every** compact spectral measure with any atomic component from the remaining symbol frontier, assuming the preceding endpoint-atom detection theorem. The purely atomless class, including very irregular/flat spectral endpoints, is not resolved by this reduction. The piecewise algebraic-analytic density theorem and rational-modification theorem address further parts of that class. No original-problem count change, no independent review, and no claim of Lean formalization.
