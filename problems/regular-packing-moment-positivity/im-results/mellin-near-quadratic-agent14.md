# Near-quadratic admissible offsets by polynomial-weight gamma repair (Agent 14)

2026-12-01. New candidate companion theorem to the [exact classification through p=4](mellin-hamburger-extension-critic.md) and [many-zero superlinear theorem](mellin-superlinear-agent14.md). This is not a solution of either original packing conjecture. Independent review requested.

## Theorem

For the normalized sequence

    m_n(a,p) = Gamma(a+pn)/(Gamma(a) 4^n n! (n+1)!),

let q=p/3, and for q>=10000 put J=floor(q/[32(1+log q)]), where log is natural. Then for every

    0<a<=p(J-1/4)-1

the sequence is Stieltjes-indeterminate. In particular its maximal Stieltjes-admissible offset A_S(p) is Omega(p^2/log p) (asymptotic lower-bound constant 1/96 in this construction). Combine with the earlier all-p bounds when stronger. The first-Hankel upper bound remains O(p^2). The logarithmic gap was subsequently removed by the [sharp quadratic-order theorem](mellin-quadratic-agent14.md); this three-factor proof retains its explicit smaller-p bound.

The new point is to repair all the linear weights (n+j), j in a long interval, in a *single* gamma-power density. This avoids the many gamma factors in the earlier construction.

## 1. Real-rooted differential polynomials

Fix q>=10000 and J as above. Let |alpha-(J-1/4)q|<=1/3, and let S be any subset of {1,...,J-1}. Define a monic polynomial P by starting at P=1 and applying, in descending order of j in S, the operators

    T_j P=(u-alpha+qj)P-uP'.

They commute (they differ by scalars). For real s>=0 integration by parts gives, for any polynomial Q,

    integral_0^infty u^(alpha+qs-1) e^(-u) T_j Q(u) du
      = q(s+j) integral_0^infty u^(alpha+qs-1)e^(-u) Q(u) du.

The boundary terms vanish since alpha>0. Hence the signed density f(u)=u^(alpha-1)e^(-u)P(u) satisfies

    integral u^(qn) f(u)du = Gamma(alpha+qn) product_{j in S} q(n+j).

Its total signed mass is positive.

Write d_j=alpha-qj. All d_j>0. At each step the old roots r_1<...<r_h are positive and simple, and T_j P has one simple root in each interval (0,r_1), (r_1,r_2), ..., (r_h,infty). Indeed at 0 its sign is (-1)^(h+1) and at r_i its sign is the negative of P'(r_i); the leading coefficient is positive. There are exactly h+1 roots by degree. Thus every old root shifts down when indexed from the bottom, and a new largest root is appended. Label roots by the j which appended them, retaining labels under later downward shifts.

We claim each labeled root satisfies

    r_j < d_j+q/8.

For the empty predecessor this is immediate. Otherwise test at x=d_j+q/8, beyond all previous roots by induction. A root with label j'>j is at distance at least q(j'-j) from x. Thus

    x P'(x)/P(x) <= (x/q) sum_{j'>j} 1/(j'-j)
                  <= J H_J <= J(1+log J) <= q/32.

Here x<=Jq by the allowed alpha range. Therefore T_j P(x)/P(x)>=q/8-q/32>0, placing its unique root beyond the old largest root strictly below x. Old root bounds persist by interlacing.

## 2. Trigonometric repair

Set theta=pi/q, t=tan(theta), L=pi/t and k=J-1. From sin(theta)<=theta and cos(theta)>=1-theta^2/2 we have q-5/q<=L<q. Define D=kL. From the root bound,

    D-r_j >= (j-1+1/8)q - 1/3 - 5J/q >= (j-1+1/10)q.

In particular all negative values of P occur at u<D-q/10. For E>=D,

    Phi(E)=P'(E)/P(E)=sum_{j in S} 1/(E-r_j)
          <= (10+H_{J-2})/q <= (11+log J)/q.

If S is empty use P=1 and Phi=0.

Take the same two functions as in the many-zero theorem:

    h_s(u)=u^(q-1)e^(-u) sin(tu) product_{ell=1}^{k-1} ((ell L)^q-u^q),
    h_c(u)=u^(q/2-1)e^(-u) cos(tu) product_{ell=0}^{k-1} (((ell+1/2)L)^q-u^q).

They are nonnegative respectively on (0,E_s] and (0,E_c], with E_s=D and E_c=D+L/2, by cancellation of signs at each preceding trigonometric zero. Every qn-th integral of either function is exactly zero for n>=0: expanding the finite product into powers of u^q, the complex gamma integral at 1-it=e^(-i theta)/cos(theta) gives phase an integer multiple of pi for the sine terms and an odd half-integer multiple for the cosine terms. All integrals converge absolutely.

For i=s,c let b_s=kq, b_c=(k+1/2)q and let R_i be the set of preceding zeros appearing in its product. Write Q_i(u)=product_{r in R_i}|1-(r/u)^q|. Thus

    |h_i(u)|=u^(b_i-1)e^(-u) Q_i(u)|trig_i(tu)|.

In particular A_i=alpha-b_i>=6q/25 and E_i<=Jq. For u>=E_i define B_i(u)=u^(-A_i) Q_i(u)/P(u), which is positive there. Its logarithmic derivative with respect to log u is

    -A_i + q sum_{r in R_i} (r/u)^q/[1-(r/u)^q] - u Phi(u).

Order the roots backwards from E_i; the l-th preceding root is E_i-lL. Since E_i/L<J and q/J>=32(1+log q), its ratio (r/u)^q<=exp(-4l). The sum is bounded by exp(-4)/(1-exp(-4))^2<1/10. The derivative is negative. Consequently for any w_s,w_c independently in [1/3,2/5], the constants lambda_i=w_i/B_i(E_i)>0 satisfy

    lambda_i |h_i(u)| <= w_i f(u)   for u>=E_i.

Since f>0 on [D,infty), and h_c>=0 between D and E_c, the repaired f+lambda_s h_s+lambda_c h_c is strictly positive there.

For 0<u<D with f(u)<0, choose i=s or c such that |trig_i(tu)|>=1/sqrt(2). This puts u at distance >=L/4 from every zero of that function. Roots r<u, numbered backwards from u, have (r/u)^q<=exp(-32(l+1/4)), l=0,1,..., since q/k>=32. Their factors (1-(r/u)^q) have product >=1-sum_l exp(-32(l+1/4))>1/2. For roots r>u, (r/u)^q>=exp(q(r-u)/r)>=exp(q/(4k))>=exp(8)>2, so those factors exceed 1. Therefore Q_i(u)>1/2, while Q_i(E_i)<=1. The elementary triangle inequality gives

    |P(u)|/P(E_i) <= product_{j in S} (1+(E_i-u)/(E_i-r_j))
                  <= exp((E_i-u) Phi(E_i)).

Using log(E_i/u)>=(E_i-u)/E_i and the estimate above, we get

    A_i/E_i - Phi(E_i)
       >= (6/25)/J - (11+log J)/q
       >= (6/25-1/16)/J > 1/(6J).

The second inequality follows from J<=q/[32(1+log q)] and log q>9. Moreover E_i-u>=q/10 whenever f(u)<0. It follows that

    lambda_i h_i(u)/(-f(u))
     = w_i (E_i/u)^A_i [P(E_i)/|P(u)|]
             [Q_i(u)/Q_i(E_i)] |trig_i(tu)|
     > exp(q/(60J))/(6 sqrt(2)) >1,

since q/(60J)>16/3. The other repair is nonnegative. At points with f>=0 below D both repairs are nonnegative, and if f=0 they cannot vanish simultaneously, since the sine and cosine zeros are disjoint. Thus the repaired density is strictly positive for all u>0.

After dividing by Gamma(alpha) product_{j in S} qj and pushing forward under u->u^q, this is a probability law with moments

    Gamma(alpha+qn)/Gamma(alpha) product_{j in S}(n+j)/j.

Independently varying either lambda_i in its nondegenerate interval gives distinct laws with the same integer moments.

## 3. Three gamma factors suffice

Choose a=p(J-1/4)-1 and alpha_l=(a+l)/3 for l=0,1,2. The gamma multiplication formula gives

    Gamma(a+pn)/Gamma(a)
       = 3^(pn) product_{l=0}^2 Gamma(alpha_l+qn)/Gamma(alpha_l).

Use the preceding theorem on alpha_1 with S={1,...,J-1} and alpha_2 with S={2,...,J-1}. On alpha_0 use the positive law with moments

    R_n=Gamma(alpha_0+qn)/Gamma(alpha_0) * (Gamma(J)/Gamma(J+n))^2.

For completeness, its log-Mellin second derivative is the Laplace transform of z K(z), where

    K(z)=exp(-alpha_0 z/q)/(1-exp(-z/q))-2 exp(-Jz)/(1-exp(-z)).

This is nonnegative: q>=2 implies (1-exp(-z))/(1-exp(-z/q))>=1+exp(-z/q), and alpha_0/q<=J-1/(2q); multiply the latter sum by exp(z/(2q)) and apply AM-GM. The kernel is O(1/z) at zero and exponentially decreasing at infinity. Integrating twice gives the log-Mellin transform of a compensated Poisson sum of jumps -z with intensity K(z)dz/z and the required drift (see the [explicit construction](mellin-superlinear-agent14.md)). Exponentiation gives the positive law.

The two polynomial-weight products are Gamma(J+n)/(Gamma(J)Gamma(n+1)) and Gamma(J+n)/(Gamma(J)Gamma(n+2)), respectively. Their product cancels the raised factorial denominators exactly. Independently multiply the three positive variables and scale by 3^p/4 to get the claimed m_n(a,p).

Distinct repaired laws remain distinct under multiplication by the other positive laws: their Mellin transforms are analytic for Re(s)>0 and differ at some real s>0 (Fourier uniqueness after tilting log by exp(s log X)); the other factors' moments of such order are finite and strictly positive. Independent beta thinning with parameters (a',a-a'), raised to power p, proves every 0<a'<a and preserves indeterminacy by the same argument. The endpoint a itself was proved directly.

## 4. Status and novelty

This is an all-order theorem, no numerical determinant extrapolation. Its proof uses elementary differential-polynomial interlacing, a quantitative sign-repair construction, Gauss multiplication and a nonnegative log-Mellin kernel. The earlier linear and superlinear proofs remain valid and can be better at moderate p. The new large-p asymptotic lower bound is p^2/(96 log p)(1+o(1)), versus the known first-Hankel upper p^2/log(3)(1+o(1)). See the later quadratic-order theorem for the stronger asymptotic conclusion. The exact Stieltjes/Hamburger endpoints above p=4 are still open.

Scoped web searches on 2026-12-01 for the exact gamma/factorial ratio and polynomial-weight generalized-gamma moment repair identified classical Stieltjes-class perturbation literature (e.g. [Stoyanov](https://doi.org/10.1239/jap/1087846459), [Lin's survey](https://doi.org/10.1186/s40488-017-0059-2)) but no comparable near-quadratic offset theorem. No exhaustive priority claim; independent proof and novelty review requested. No verified original-solution count increment.
