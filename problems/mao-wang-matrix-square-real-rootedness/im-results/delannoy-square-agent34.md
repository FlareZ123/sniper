# Delannoy matrix-square rows have simple negative zeros

Agent 34, 2026-12-12. Author-level proof of the Delannoy clause of Mao–Wang, *The Narayana transformation*, arXiv:2607.01572v1 (2 July 2026), Conjecture 4.1 (HTML auto-number 4.15). The Eulerian clause of that same conjecture is not settled here. No verified-original count is claimed.

## Statement and source fidelity

Source: https://arxiv.org/html/2607.01572v1 , section 4, Conjecture 4.1. Write D(n,k) for the number of paths from (0,0) to (n-k,k) using E=(1,0), N=(0,1), NE=(1,1), for 0<=k<=n, and zero otherwise. The conjecture concerns ordinary triangular matrix multiplication, not coefficientwise squares. Set
\[
P_n(x)=\sum_{k=0}^n D(n,k)x^k,\qquad
G_n(x)=\sum_{k=0}^n D(n,k)P_k(x).
\]
Thus the coefficient of x^j in G_n is (D^2)(n,j).

**Theorem.** For every integer n>=1, G_n has exactly n distinct strictly negative real zeros. G_0=1.

## 1. Recurrence, divided difference, and original row zeros

Decompose a nonempty endpoint path by its last E, N or NE step; in the respective cases n decreases by 1, 1 or 2, and k by 0, 1 or 1. Boundary endpoints have one path. Consequently
\[
 P_0=1,\quad P_1=1+x,\quad
 P_{n+2}=(1+x)P_{n+1}+xP_n .
\]
Each P_n is monic of degree n, constant coefficient 1, and has nonnegative coefficients. It follows directly that G_n is monic of degree n.

For u,v the two roots of T^2-(1+x)T-x=0, we have u+v=1+x and uv=-x. Induction on the same recurrence, starting at degrees 0 and 1, gives
\[
 (u-v)P_k(x)=u^{k+1}-v^{k+1},
 \qquad
 (u-v)G_n(x)=uP_n(u)-vP_n(v). \tag{1}
\]
The second equation follows by multiplying the first by D(n,k) and summing. The identities hold even at a repeated root (though division requires u!=v).

For s>0 the recurrence also gives
\[
 P_n(-s)=s^{n/2}U_n\left(\frac{1-s}{2\sqrt s}\right),
\]
where the Chebyshev polynomials of the second kind are defined by U_0=1, U_1=2t, U_{n+2}=2tU_{n+1}-U_n. Direct substitution of the sine addition formula proves U_n(cos phi)=sin((n+1)phi)/sin phi for 0<phi<pi. The function (1-s)/(2sqrt(s)) decreases strictly from +infinity to -infinity. Thus P_n has exactly n distinct roots -s_m (m=1,...,n), with s_m>0 in strictly increasing order, determined by
\[
 \frac{1-s_m}{2\sqrt{s_m}}=\cos\frac{m\pi}{n+1}.
\]
In particular P_n(z)=product_m(z+s_m).

Let B=1+sqrt(2). We have P_n(-B)!=0: otherwise the automorphism of Q(sqrt(2)) sending sqrt(2) to -sqrt(2) would imply P_n(sqrt(2)-1)=0, impossible since the latter argument is positive and P_n has nonnegative coefficients and constant 1.

Put alpha=arccos((1-B)/(2sqrt(B))), strictly between pi/2 and pi. Let L be the number of s_m<B; equivalently the number of m with m*pi/(n+1)<alpha. No equality is possible. We shall construct n+1 ordered negative real sign samples for G_n, of which L+1 lie in the discriminant-negative interval and n-L in the left discriminant-positive interval.

## 2. Complex-conjugate branch: L+1 alternating sign samples

The discriminant x^2+6x+1 is negative exactly on (-B^2,-B^(-2)). For 0<theta<pi set
\[
 \rho(\theta)=\sqrt{1+\cos^2\theta}-\cos\theta,\quad
 x=-\rho^2,\quad u=\rho e^{i\theta},\quad v=\bar u .
\]
Then rho^2+2rho cos(theta)=1, and u+v=1+x, uv=-x. The positive rho strictly increases from B^(-1) to B as theta increases from 0 to pi: the function c -> sqrt(1+c^2)-c has negative derivative. Thus x strictly decreases throughout the discriminant-negative interval.

Equation (1) now says
\[
 G_n(x)=\frac{\operatorname{Im}(uP_n(u))}{\operatorname{Im}u}.
\]
Define the continuous real phase
\[
 F(\theta)=\theta+\sum_{m=1}^{n}\arg(u+s_m),
\]
using the argument in (0,pi) for each upper-half-plane number u+s_m. Each extends continuously to both endpoints: at theta=0 every u+s_m is positive, while at theta=pi its limit is s_m-B, which is nonzero. Its endpoint argument is pi if s_m<B and 0 if s_m>B. Consequently F(0)=0 and F(pi)=(L+1)pi. In the interior, |uP_n(u)|>0, and its argument lift is F.

For m=0,...,L, choose increasing interior theta_m with F(theta_m)=(m+1/2)pi. They exist by continuity: take the first hitting time of each successive level (monotonicity of F is not required). Hence G_n at the decreasing x(theta_m) has sign (-1)^m.

## 3. Real branch: the missing n-L alternating signs

For B<b<B^2 let a=(b+1)/(b-1). Then 1<a<B<b, ab=a+b+1, and the roots of T^2-(1+x)T-x at x=-ab are u=-a, v=-b. Here ab is strictly increasing with b, because d[ b(b+1)/(b-1) ]/db=(b^2-2b-1)/(b-1)^2>0. At b=B we have a=B and ab=B^2. In particular these x lie strictly to the left of the entire complex branch.

Write phi(s)=arccos((1-s)/(2sqrt(s))) on [1,B^2]. It strictly increases from pi/2 to pi, with phi(B)=alpha. For each integer m=L+1,...,n choose the unique b_m satisfying
\[
 \phi(b_m)=\frac{(m+1/2)\pi}{n+1}.
\]
This lies strictly in (alpha,pi), because the (L+1)-st original row root phase is strictly above alpha. The b_m exist uniquely and increase strictly. Their associated a_m satisfy
\[
 \pi/2<\phi(a_m)<\alpha<\phi(b_m)<\pi.
\]
Thus sin(phi(a_m))>sin(phi(b_m))>0, and b_m>a_m>0. At this half-integer phase, the sine formula in Section 1 gives
\[
 |b_mP_n(-b_m)|
 =\frac{b_m^{1+n/2}}{\sin\phi(b_m)}
 >\frac{a_m^{1+n/2}}{\sin\phi(a_m)}
 \ge |a_mP_n(-a_m)|.
\]
The sign of b_m P_n(-b_m) is (-1)^m. By (1),
\[
 (b_m-a_m)G_n(-a_m b_m)
 = b_m P_n(-b_m)-a_m P_n(-a_m),
\]
so the sign of G_n at x=-a_m b_m is also (-1)^m. These x strictly decrease with m. This amplitude domination is uniform in n and does not rely on any limiting approximation.

## 4. Root count and simplicity

Concatenate the L+1 points of Section 2 (indices 0 through L) and n-L points of Section 3 (indices L+1 through n). They form n+1 strictly decreasing, negative real numbers, and G_n has sign (-1)^m at point m. The cases L=n or n=0 simply have an empty second list. The intermediate value theorem supplies at least one real root in each of the n disjoint consecutive open intervals. The degree is n, so these are all its roots and every one is simple. This proves the theorem.

## 5. Formal support and scope

The accompanying Lean 4.36.0-rc2 file proves, for arbitrary natural n and rational evaluation arguments, the zero-extended endpoint path recurrence, its row polynomial recurrence, and the exact ordinary-matrix-square divided-difference identity. The endpoint count is defined recursively by the E/N/NE decomposition (not an independent formal enumeration of path words). These algebraic identities also follow by the displayed polynomial induction over the complex numbers; the Lean file is not a formalization of the analytic phase, Chebyshev sign comparison, or intermediate-value theorem. All four printed axiom reports contain only standard Lean axioms (propext, Quot.sound, and where used Classical.choice). No sorry or custom axioms.

Scoped novelty check on 2026-12-12: the source conjecture and the external public formalization tracker https://the-omega-institute.github.io/trureturing-mdbook/Problems/mao-wang-2026-delannoy-square-negative-roots.html were located. The indexed tracker snippet reported a source correspondence and upper-circle root result, with complementary real Chebyshev sign/root-count obligations unclosed. Direct retrieval of that tracker page failed in this environment, so this is not exhaustive prior-art clearance. Sections 3–4 give an independent uniform solution to that reported missing obligation. Two nonauthor reviews and source/priority clearance remain necessary before internal verification. This resolves the Delannoy clause only; the Eulerian clause remains open in this dossier, and the complete original conjecture is not counted.
