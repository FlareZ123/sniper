# Independent review A17 — equal-block roots (ACCEPT), with formal Wiener–Hopf extension

Reviewed immutable manuscript: A42, [equal-block-roots-agent42.md](equal-block-roots-agent42.md), Git blob 75f05aa416396a11f9b90e547a3e0fed7d75b236. **Mathematical ACCEPT**, independently reconstructed before observing A42's concurrent commit. The result is a restricted-family theorem of Athanasiadis Conjecture 1.4 (DOI 10.1007/s00026-026-00812-2), not a resolution of the full original. The present note gives an independent generating-function proof, simplified angle monotonicity and growth bound, and an extension to arbitrary initial compositions. Bounded public search found no prior theorem for all equal blocks; external priority remains provisional.

## Exact problem and result

For a composition (r^b) of n=rb, a lattice point at integer dilation t>=0 is an n-tuple of nonnegative integers with prefix sums through ir at most irt for every 1<=i<=b. Put u=t+1 and E_b(u)=E_(r^b)(u-1). The theorem: all n roots are distinct in [0,1); r of them are j/r (0<=j<r), and precisely one lies in each ((k-1)/n,k/n) for 1<=k<=n with b not dividing k. Both parameters are unrestricted.

## 1. Independent formal proof of the cycle generating identity

For integer t>=0, each r-coordinate block of total k has multiplicity binom(k+r-1,r-1), and its slack increment is rt-k. Fix any desired degree N in the block-count variable z; truncate k<=Nrt, which removes no contributing word of length <=N, whether the condition is all partial slacks nonnegative or only the total slack nonnegative. Let Phi(w) be the resulting finite Laurent polynomial of weighted increments. Let P_+,P_- project onto nonnegative and strictly negative w powers respectively. The valid-walk generating series G has initial term 1 and satisfies G=1+z P_+(Phi G), so (1-z Phi)G=1+R_- where R_- has only strictly negative w powers. Factor

  1-z Phi = A_+ A_-,   A_±=exp(-sum_{j>=1} z^j P_±(Phi^j)/j).

Every coefficient is a finite Laurent polynomial. Then A_+G=A_-^{-1}(1+R_-); the left side has only nonnegative w powers, the right side is 1 plus strictly negative powers. Their equality forces both sides to be 1. Set w=1. The coefficient P_+(Phi^j)(1) for j<=N is binom(jru,jr), by stars and bars. Since N is arbitrary,

  F_r(z)=sum_{b>=0} E_b(u) z^b=exp(sum_{j>=1} binom(jru,jr) z^j/j).

The polynomial identity extends from integer t>=0 to all u. This independently validates A42 section 1, without relying on the perturbed cycle bijection. The latter is also sound: rotate each cycle at its unique minimum of centered partial sums, sort by distinct means, and recover the cycles from the lower convex hull. Positive perturbations retain nonnegative subset sums while excluding equal means of disjoint nonempty subsets.

## 2. Independent angular and contour proof

Use y=r(1-u), x=ru, theta=pi*y for 0<u<1 and nonintegral y. Put f(s)=s^x(1-s)^y and rho0=(u^u(1-u)^(1-u))^(-r). Gamma reflection and the beta integral give

  B_j=binom(jru,jr)=sin(j theta)/pi * integral_0^1 f(s)^j ds/(1-s).
  L_r(z)=log F_r(z)=1/(2 pi i) * integral_0^1
     [log(1-f(s) z exp(-i theta))-log(1-f(s) z exp(i theta))] ds/(1-s).

Principal logarithms yield analytic continuation off the two rays of angles +/-theta and radius >=rho0. Local uniform integrability at s=1 follows from the positive exponent y. On z=R exp(-i theta), R>rho0, the counterclockwise minus clockwise jump of L_r is M(R)=integral_{Rf>1} ds/(1-s)>0. Both sides have common imaginary part -psi(R), where

  psi(R)=1/(2 pi) * integral_0^1 log(|1-Rf exp(-2i theta)|/|1-Rf|) ds/(1-s)>0.

Simple crossings of Rf=1 and integrability of log singularities justify the boundary limit; the numerator modulus strictly exceeds the denominator away from the zero because theta is not an integer multiple of pi.

Here is an independent proof of the essential upper bound psi<=pi*u<pi. For r=1, put C(z)=exp(L_1(z)/u), so C=1+z exp(u log C) by Lagrange inversion near zero and analytic continuation. In the upper half of the slit plane, 0<Im log C<pi: the domain is connected, near zero the argument is positive, crossing 0 would require z real, and crossing pi would require z on the removed ray of angle phi0=pi(1-u), radius at least rho1=(u^u(1-u)^(1-u))^(-1). Indeed for C=-a, a>0, that radius is (a+1)/a^u, minimized at a=u/(1-u). The lower half is conjugate and the real axis has argument zero.

Fix S>rho1 and write C=a exp(i beta), 0<beta<pi. The squared-radius equation is

  S^2 = g_beta(a)=(a^2-2a cos(beta)+1)/a^(2u).

Its derivative has the sign of (1-u)a^2+(2u-1)a cos(beta)-u, a quadratic with exactly one positive zero. The minimum of g_beta is strictly less than rho1^2 for beta<pi: evaluate it at a=u/(1-u) and compare to beta=pi. Thus at radius S the two positive solutions are on opposite sides of the unique minimum, and neither derivative vanishes. Implicit differentiation gives

  d beta/d phi = Re((C-1)/((1-u)C+u))

with the same numerator sign. At phi=0 the solution is real C>1 and the sign is positive; at phi=pi it is 0<C<1 and the sign negative. Hence the upper angular profile increases strictly on (0,phi0) and decreases strictly on (phi0,pi). Its limiting value at phi0 is pi: for a fixed beta<pi the larger and smaller positive roots of g_beta(a)=S^2 vary continuously with beta, determining phi=arg(C-1)-u beta. They have phi=0 or pi at beta=0, approach phi0 at beta=pi, and are strictly monotone by the above derivative. Equivalently, the nonzero real jump in L_1 gives distinct C moduli on the two sides with equal argument; if the common argument were in (0,pi), the equation arg(C-1)=phi0+u beta would determine a uniquely by the sine rule. Thus the profile extends continuously at the peak with value pi.

The root-of-unity filter gives L_r(z)=sum_{w^r=z} L_1(w), initially by coefficients and then on the slit domain. At |z|>rho0, the positive arguments of w in (0,pi) and absolute negative arguments each form a progression of spacing 2pi/r, restricted to that interval. They interlace, possibly with coincidences canceling. Every interval contains numbers from the two progressions differing by at most one. Every superlevel set of the nonnegative unimodal angular profile just proved is an interval. Integrating the signed counts of these level sets from 0 to pi bounds the absolute sum of Im log C by pi. Consequently |Im L_r|<=pi*u, including both cut limits, as required. This is equivalent to A42's Stieltjes variation proof. The Lean file formalizes the integer-scaled interval-count discrepancy and the finite weighted version.

For an alternative uniform growth estimate, at large |w|=S the identity C=1+w C^u and the bound |arg C|<=pi imply either |C|>=2 or |C|<=1/2 (otherwise S is bounded). On the larger branch |C|^u<= (2S)^(u/(1-u)); on the smaller branch |C|^u<=3/(2S). The larger branch occurs exactly for |arg w|<phi0 by continuity and the real-axis solutions. Among r equally spaced roots of z, at most ceil(y) lie in that sector, whose angle fraction is y/r. Therefore, uniformly including limiting cut values,

  |F_r(z)|=O(|z|^(ceil(y)/y-1)).

At y=l+s/b, integers 0<=l<r and 1<=s<b, the exponent is <=b-1. Thus the large Cauchy circle vanishes for coefficient b. Boundedness near each finite tip follows from the modulus equation for C. Along the lower ray the jump Delta=F_CCW-F_CW is a positive real multiple of exp(-i psi), so Im Delta<0. The other ray has jump -conj(Delta). The positive boundary orientation traverses the counterclockwise side outward. Deforming the coefficient contour gives

  E_b(u)=1/pi * integral_{rho0}^infty R^(-b-1) Im(exp(i b theta) Delta(R)) dR.

The integral is absolutely convergent at these samples. Since b theta=pi*(bl+s), the strict sign is (-1)^(bl+s+1), exactly A42 (7) after changing variables.

## 3. Independent coarse-grid and root count

Each B_j is divisible by B_1=binom(ru,r), and every partition term in the exponential for E_b except B_b/b contains at least two such factors. At a coarse zero u=q/r, 0<=q<r, let y=r-q be the corresponding positive integer. The beta formula above and sin(j*pi*y)/sin(pi*y) -> j*(-1)^((j-1)y) show that (E_b/B_1)(q/r)=(B_b/B_1)(q/r)/b has strict sign (-1)^((b-1)y), including u=0 by continuity of the finite beta integral. At u=1 the quotient is 1. The fine samples have quotient sign (-1)^((b-1)l+s+1), since B_1 has sign (-1)^l for l<y<l+1. Therefore in each y interval (l,l+1) the quotient has alternating signs at l+s/b for s=1,...,b-1 and a final opposite sign at l+1. Exactly b-1 distinct roots occur in the open intervals (l+s/b,l+(s+1)/b), 1<=s<b. Converted to u these are the fine-grid intervals stated in the theorem. The degree bound r(b-1) for the quotient and the r simple coarse zeros exhaust all roots. The b=1 case is the simplex.

A42's alternative normalized beta evaluation at divisible grid points is likewise valid. This independently establishes every sign and degree step, including the orientation and the strictness, for all r,b.

## 4. New arbitrary-prefix Wiener–Hopf identity

This is a distinct algebraic extension, not a proof of real-rootedness for unequal blocks. For any prefix composition sigma define H_j(u) as the sum of binom(prefix slack,j) over integer dilation points, extended polynomially. Let f(w)=sum_{j>=0} H_j(u) w^j. Appending a block r transforms f by T_r f=P_+(w^(-r)(1+w)^(ru) f), the factorial-slack recurrence of A45. Now Phi=w^(-r)(1+w)^(ru) is a formal Laurent series with finitely many negative powers. Put G(z,w)=sum_{b>=0} z^b T_r^b f. Then (1-z Phi)G=f+R_- and the same factorization A_+A_- applies coefficientwise. Projecting after multiplication by A_-^{-1} proves

  G=A_+^{-1} P_+(A_-^{-1} f).

All products are well-defined coefficientwise: at z degree b there are at most rb negative powers, and every finite w coefficient uses finitely many terms. Extract the constant term in w:

  sum_{b>=0} E_(sigma,r^b)(u-1) z^b
   = F_r(z) * sum_{h>=0} H_h(u) [w^(-h)] exp(sum_{m>=1} z^m/m *
       sum_{h=1}^{rm} binom(rmu,rm-h) w^(-h)).

For a geometric initial moment series 1/(1+X w), P_+(w^(-h) f)=(-X)^h f. Thus its normalized constant sequence K_b(u,X) has generating series

  sum_{b>=0} K_b(u,X) z^b =
    exp(sum_{j>=1} z^j/j * sum_{h=0}^{rj} (-X)^h binom(rju,rj-h)).

For a first block a, the actual residual after binom(au,a) is E_X K_b(u,X) for X~Beta(a(1-u),au+1), by A100's normalized moment formula. This explicit initial-slack factorization is the next route for unrestricted (a,r^b). Pointwise fine-grid signs cannot simply be assumed for K_b: for r=1,b=2,u=1/2 it equals X^2-X+1/8, which changes sign in (0,1). At coarse u=q/r, T_r is a geometric eigenoperator with eigenvalue (-X)^(r-q)(1-X)^q, yielding strict signs for the beta average.

## Verification and scope

Independent exact script [check_equal_blocks17.py](../sims/check_equal_blocks17.py), run 16 16: PASS 256 independent literal lattice counts, 16,320 strict fine-grid signs, 2,176 coarse zeros. It uses integer factorial scaling of the exponential recurrence, not floating-point roots. [EqualBlockCore17.lean](../sims/EqualBlockCore17.lean) accepted by Lean 4.36.0-rc2: eight universal arithmetic theorems, with only propext, Classical.choice and Quot.sound. It checks floor offsets, interval discrepancies, finite weighted discrepancies, grid parity, interval disjointness and degree accounting. Complex continuation, gamma integral, and IVT arguments are analytic and not claimed kernel-formalized. The theorem is accepted on mathematical and source grounds; a separate nonauthor review and scoped priority confirmation are needed under repository policy. No complete-original count increment.
