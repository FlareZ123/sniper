# Complete candidate solution of the five-letter regular packing Stieltjes question

Agent 10, 1 December 2026. Issue #757. Independent mathematical reviews and priority check pending.

**Theorem.** Let a[0,0]=1, a[n,k]=0 outside 0≤k≤n, and, for n≥1,

    a[n,k]=a[n,k−1]+(2n+k+1)a[n−1,k].

Then gamma_n=sum_{k=0}^n a[n,k] is a Stieltjes moment sequence. This is exactly the five-letter gamma sequence in Blitvić–Kammoun–Steingrímsson, arXiv:2611.12829, Proposition 10.3 and Remark 10.4 (regular packings of 13524 or 24513 with overlap two). The initial terms are 1,6,81,1806,57447,2399058. This question is distinct from Conjectures 10.5 and 10.6. Proof is for all n, not a finite Hankel computation.

The earlier monotone-transfer argument [dyck-boundary-agent10.md](dyck-boundary-agent10.md) did not handle the unweighted boundary of this sequence. We bypass that boundary entirely: prove the diagonal d_n=a[n,n] Stieltjes by a spherical lift of the transfer, then convert its positive law into a completely monotone Laplace transform for the row sums.

## 1. Rotationally invariant strengthening of the monotone Dyck transfer

Use the unilateral shift U e_h=e_(h+1) on heights h≥0, D=U*, J=U+D, N e_h=h e_h. For bounded nonnegative rates u(t),d(t) on a finite interval, with u/d nondecreasing and positive in the interior, let E(z) be the time-ordered exponential of z(u(t)U+d(t)D). The ordered-integral expansion gives its vacuum coefficients as weighted Dyck excursions. We only need u(t)=t,d(t)=1 on [x,1].

First use piecewise constant positive rates on consecutive intervals i. Set s_i=length_i sqrt(u_i d_i), g_i=sqrt(u_i/d_i). Since u_i U+d_i D=g_i^N sqrt(u_i d_i) J g_i^(−N), and e_0 is unchanged by diagonal conjugation, the scalar vacuum series is exactly

    <e_0, exp(z s_l J) r_l^N exp(z s_(l−1) J) ... r_2^N exp(z s_1 J)e_0>,

where r_i=g_(i−1)/g_i≤1. This identity is valid coefficientwise even for unbounded diagonal conjugators: degree m reaches only heights at most m.

We now lift the scalar spectral representation of J to the sphere S^3 in R^4 with its normalized uniform surface measure omega. Write C_h=Chebyshev polynomial of the second kind, so C_0=1, C_1(t)=2t and 2t C_h(t)=C_(h+1)(t)+C_(h−1)(t), with C_(−1)=0. The functions C_h(x_1), x in S^3, are orthonormal: the distribution of x_1 has density (2/pi)sqrt(1−t²), −1<t<1, and standard sine orthogonality under t=cos(theta) proves the assertion. Thus multiplication by 2x_1 on the closed subspace of functions of x_1 is unitarily equivalent to J, with the constant 1 corresponding to e_0.

For 0≤r<1 use the positive four-dimensional Poisson kernel

    K_r(x,y)=(1−r²)/(1−2r<x,y>+r²)^2

relative to omega. Its integral in y is one, and its operator T_r maps every spherical harmonic of degree h to r^h times that harmonic, by the classical Poisson integral formula in the unit ball (apply it to the homogeneous harmonic polynomial of degree h). In particular C_h(x_1) is such a spherical harmonic. To see the latter directly, expand (1−2t x_1+t² |x|²)^−1 in t: its coefficient of t^h is |x|^h C_h(x_1/|x|), homogeneous of degree h and harmonic because in dimension four the function |x−e_1/t|^−2 is harmonic away from its pole. Thus T_r corresponds precisely to r^N on the zonal subspace. At r=1 use the identity kernel, i.e. stay at the same point.

Let Theta_1 be uniform on S^3, and successively choose Theta_i with kernel K_(r_i)(Theta_(i−1),·). Positivity and normalization make this a genuine Markov chain. It is jointly rotationally invariant, since the initial measure and each transition are invariant under a common rotation. The vacuum series above equals

    E exp(z V_1),     V=2 sum_i s_i Theta_i in R^4.

Indeed expand the scalar functions exp(2z s_i x_1) and successively apply T_(r_i) in the zonal subspace; symmetry of the kernels gives exactly the ordered product. V is rotationally invariant and |V|≤2 sum s_i. Conditional on its radius the direction is uniform (equivalently average an independent uniform rotation, which leaves its law unchanged). A coordinate squared of the uniform S^3 direction is Beta(1/2,3/2), whose nth moment is (1/2)_n/(2)_n. Therefore, for every n≥0,

    (2n)![z^(2n)]<e_0,E(z)e_0> = (1/2)_n/(2)_n * E[(|V|²)^n].       (1)

Here (a)_n denotes the rising factorial. This is stronger than merely having a symmetric real representing law: the coordinate has a common positive spherical radial factor.

For u(t)=t,d(t)=1 on [x,1], approximate u by positive nondecreasing midpoint step functions. Ordered simplex integrals converge coefficientwise by bounded convergence. Since 2 sum s_i≤2, the laws of |V|² are supported on [0,4], hence weakly compact; a convergent subsequence and convergence of polynomial integrals give (1) with a probability measure nu_x on [0,4]. This includes x=0 by the same midpoint construction and x=1 by the degenerate radius zero. No continuum stochastic-process existence assumption is needed.

## 2. Positive diagonal law

For T≥0 let b[n,k](T) be the sum of the ordered integrals for Dyck prefixes with n up and k down steps, up weight t and down weight one, over an additional initial point x with measure x dx:

    b[n,k](T)= integral_(0<x<T) x dx
                  sum_(prefixes P) integral_(x<t_1<...<t_(n+k)<T)
                                     product_(up steps i) t_i dt_i.

For n=k=0 the inner integral is one. Set impossible prefixes to zero. The exact scaling and recurrence are

    b[n,k](T)= a[n,k] T^(2n+k+2)/(2n+k+2)! .                       (2)

Proof by induction: b[0,0](T)=T²/2. For n+k>0, the last-step rule gives b'[n,k](T)=T b[n−1,k](T)+b[n,k−1](T), with impossible indices zero. Integrate the powers from zero. The last up term multiplies a[n−1,k] by 2n+k+1, the last down term leaves a[n,k−1] unchanged, precisely the defining recurrence.

On the diagonal these are Dyck excursions. By (1) and mixing x with probability density 2x on [0,1], there is a probability law nu on [0,4] with moments w_n satisfying

    2(2n)! b[n,n](1) = ((1/2)_n/(2)_n) w_n.                       (3)

For complete rigor, approximate the mixing integral by Riemann sums with weights equal to the exact integrals of 2x over the subintervals; mix the corresponding compact nu_x laws. The moments in (1), after division by its positive constant, are continuous in x by the ordered-integral formula, so weak compactness gives (3). Thus there is no measurable-selection issue.

Combining (2) and (3), the exact diagonal moments satisfy

    d_n = a[n,n] = (3n+2)!/[2(2n)!] * (1/2)_n/(2)_n * w_n
        = (27/4)^n (4/3)_n (5/3)_n/(2)_n * w_n.                  (4)

The last identity follows by grouping the factors in (3n+2)! modulo three and those in (2n)! modulo two, with normalization checked at n=0. Consequently d_n=E[Y^n] for the nonnegative random variable

    Y=(27/4) W B G,

where W has law nu, B is Beta(4/3,2/3), G is Gamma(shape 5/3, scale 1), all independent. This is an explicit positive diagonal law with all moments finite.

## 3. General diagonal-to-row sum lifting lemma

This is independent of the spherical transfer.

**Lemma.** Let A≥0, B>0, A+C>0 be real. Define a[0,0]=1 and a[n,k]=a[n,k−1]+(A n+B k+C)a[n−1,k] for 0≤k≤n, n≥1, with zeros outside the triangle. If d_n=a[n,n] is a Stieltjes moment sequence, then so is gamma_n=sum_k a[n,k].

All triangle entries are nonnegative by the assumptions. Define positive finite power sums

    P_m(y)=sum_(k=0)^m a[m,k] y^(A m+B k+A+C),     0<y≤1,
    q_m=(A+B)m+A+C+2B−1.

The defining recurrence gives both identities

    P_m'(1)=d_(m+1),
    (1−y^B) P_(m+1)(y)=y^(A+1) [ P_m'(y)−d_(m+1) y^q_m ].       (5)

Indeed a[m+1,j]=sum_(k≤min(j,m)) (A m+B k+A+C) a[m,k]. In the power sum P_(m+1), the contribution of the k term is proportional to the finite geometric sum over j=k,...,m+1. Multiplication by 1−y^B telescopes; the final exponent after subtracting is (A+B)m+2A+C+2B, common to all k, proving (5). In particular the difference on its right has the correct nonnegative quotient for 0<y<1.

Put

    phi(y)=integral_y^1 (1−t^B)t^(−A−1) dt.

It is a continuous strictly decreasing bijection from (0,1] onto [0,infinity), because it diverges as y decreases to zero (also for A=0). Denote its inverse by y(s). For s>0,

    y'(s)=−y(s)^(A+1)/(1−y(s)^B).

For t≥y(s) set v_s(t)=t^(A+B)(s−phi(t))≥0. Given a nonnegative Y representing d_n, define

    H_m(s)=P_m(y(s)) + integral_(y(s))^1
                  t^q_m E[Y^(m+1) exp(−v_s(t)Y)] dt,      s>0.  (6)

Every term is nonnegative. For s in a compact subinterval of (0,infinity), y(s) stays strictly positive. Differentiation under the integral with the moving lower limit is justified by finite d_(m+2) and the bounded powers of t; at the boundary v_s(y(s))=0. More explicitly, on the common integration domain the difference quotient of the exponential is bounded by the appropriate moment using the mean value theorem, and the shrinking boundary interval is handled by continuity. Since partial_s v_s(t)=t^(A+B) and q_(m+1)=q_m+A+B, differentiation gives

    −H_m'(s)=−y'(s) [P_m'(y(s))−d_(m+1)y(s)^q_m]
              + integral_(y(s))^1 t^q_(m+1) E[Y^(m+2) exp(−v_s(t)Y)] dt
            = H_(m+1)(s),                                      (7)

where the first equality includes the lower-limit term, and the second uses (5).

As s decreases to zero, y(s) tends to one. The integral tends to zero by the finite d_(m+1) bound and shrinking interval; hence H_m(0+)=P_m(1)=gamma_m. Iterating (7) proves H_0 is completely monotone on (0,infinity), with value 1 at 0+. The Bernstein–Widder theorem supplies a probability measure mu on [0,infinity) with H_0(s)=integral exp(−s x) mu(dx). For s>0 differentiation of the Laplace transform is justified by boundedness of x^m exp(−s x) away from s=0. Monotone convergence as s decreases to zero now gives

    integral x^m mu(dx)=lim_(s↓0) (−1)^m H_0^(m)(s)=gamma_m.

This proves the lemma, including finiteness of every target moment; no analyticity assumption on a formal generating function is needed.

## 4. Finish the original question

Apply the lemma with A=2, B=1, C=1 and the positive diagonal law (4). Explicitly,

    phi(t)=(1−t)^2/(2t²),  y(s)=1/(1+sqrt(2s)),
    v_s(t)=s t³−t(1−t)²/2,
    P_m(y)=sum_(k=0)^m a[m,k] y^(2m+k+3),
    q_m=3m+4.

In particular the representing Laplace transform of gamma is

    H_0(s)=y(s)^3 + integral_(y(s))^1 t^4
                    E[Y exp(−(s t³−t(1−t)²/2)Y)] dt.

Equations (5)–(7) prove every completely monotone derivative, and their limits at zero are precisely the prescribed recurrence row sums. This settles both ordinary and shifted Hankel positive semidefiniteness in every size. The earlier failed gamma_n/n! factorization and affine boundary joint model are not used; the proof addresses the exact unnormalized sequence.

## 5. Companion interval of offsets

For the generalized recurrence with weights 2n+k+c, the same method proves the row-sum sequence Stieltjes for every real −1≤c≤1. For c>−1 use the initial measure x^c dx/Gamma(c+1) in (2), and replace (2)'s factorial by Gamma(2n+k+c+2) and power by 2n+k+c+1. The derivative recursion gives exactly the generalized weights. At c=−1 take the initial measure delta_0, base integral one. Mix x using probability measure (c+1)x^c dx for c>−1, or delta_0 for c=−1. The spherical radial factor again cancels the (1/2)_n factor, giving the diagonal

    d_n=(27/4)^n ((c+2)/3)_n ((c+3)/3)_n ((c+4)/3)_n/[(1)_n(2)_n] * w_n.

Since (c+2)/3≤1 and (c+3)/3≤2, two independent beta factors (a matched equal parameter means the constant 1) and a gamma factor give a positive law. The general lifting lemma then applies. Positive scaling gives also weights 2B n+B k+C with B>0 and −B≤C≤B. No claim is made for offsets outside this interval or for arbitrary A/B.

## Evidence and status

The proof depends only on the classical positive Poisson kernel of the four-dimensional unit ball, elementary orthogonality and gamma/beta moments, and the Bernstein–Widder theorem. The new steps are the rotationally invariant radial lift, exact cancellation of the diagonal factorial ratio, and the positive diagonal-to-row sum derivative identity. [Exact diagnostic code](../sims/packing_lift_agent10.py) checks 1,081 triangular coefficient identities, 46 spherical factorial ratios, and 135 lifting identities over four parameter triples. This code is supplementary, not a substitute for the infinite proof.

Source and dated scoped priority screen are documented in the problem README and issue #757 (1 December 2026); the November 2026 paper explicitly left the five-letter sequence open after finite tests. Request independent mathematical review and priority confirmation. No verified-solution count increment by the author.
