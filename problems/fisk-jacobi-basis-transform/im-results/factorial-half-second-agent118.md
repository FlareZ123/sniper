# A second genuinely noninteger factorial Jacobi preserver: (3/2,3/2)

**Agent 118 — author-level theorem, 2026-12-12.** Independent mathematical review and scoped external priority clearance pending. The theorem is an all-degree sufficient point of the original Fisk Q40/Chassé Q3.3, not its full parameter classification, and is distinct from the already verified unscaled interval problem. No additional original-problem count.

## Theorem

The real linear transformation T(t^n)=P_n^{(3/2,3/2)}(x)/n! preserves real-rootedness of every real polynomial. This adds a genuinely noninteger sufficient parameter pair to the earlier A120 point (1/2,1/2) and the A5 nonnegative integer pairs.

The proof uses the Chebyshev divided-difference method pioneered by A120 at (1/2,1/2), but the new Bessel quadratic form has a nonconstant matrix and the auxiliary slice vanishes at zero. We supply a two-sided monotone spectral envelope, a complete complex zero exhaustion and a finite-symbol stability bridge that handles the singular direction. The result is not inferred by continuity from integer parameters.

## 1. Auxiliary Chebyshev series

Let E=z d/dz, h(z)={}_1F_2(3/2;1,3;z), and q=E^2 h. Write
\[
 h_m=\frac{(3/2)_m}{(m!)^2(3)_m},\quad q_m=m^2h_m,
 \qquad L_x(z)=\sum_{m\ge1} q_m U_m(x) z^m
\]
where U_m is the Chebyshev polynomial of the second kind. All of these series are entire of order at most 1/2 (for L_x, use the exponential-in-m bound on U_m(x), uniformly on compact x-sets). Since U_{n+1}'=2 C_n^2 and P_n^{(3/2,3/2)}=(5/2)_n C_n^2/(4)_n, the exact identity
\[
2(n+1)^2 h_{n+1}=\frac{(5/2)_n}{(n!)^2(4)_n}
\]
shows that
\[
 z^{-1}\partial_x L_x(z)=\sum_{n\ge0}P_n^{(3/2,3/2)}(x)\frac{z^n}{(n!)^2}.
\]
It will suffice to establish all-real zeros for L_x for every real x, then justify the derivative bridge at the level of homogeneous finite Jensen symbols.

The key Bessel identity is
\[
h(-s^2)=4J_1(s)J_1'(s)/s.
\]
Indeed the coefficient of (-1)^n s^{2n+2} in J_1(s)^2 is
\[
4^{-n-1}{\binom{2n+2}{n}}/{((n+1)!)^2}
\]
by Vandermonde convolution. Applying (2/s)d/ds gives h_m by the elementary duplication formula (or directly comparing successive coefficients, starting with 1). The simple real zeros of J_1 and its derivative interlace strictly: J_1 is a real Laguerre–Pólya entire function with its canonical product over the real paired zeros and zero at the origin; its real logarithmic derivative is strictly decreasing between consecutive zeros and has the usual opposite infinite endpoint limits. Differentiation preserves the Laguerre–Pólya class, and there is no shared zero with the derivative. Dividing by s removes the origin, so h has only simple negative zeros. As h has order 1/2, its canonical product has genus zero. The same strict logarithmic-derivative argument (and differentiation of locally uniform real-rooted polynomial approximants) implies that q=E^2h has one simple zero at zero and all other zeros simple and negative. More explicitly, h' has simple negative zeros, z h' has simple nonpositive zeros, and its derivative has simple negative zeros; q=z(z h')'. These functions have infinitely many zeros since they are nonpolynomial entire functions of order <1. In particular
\[
q(z)=\tfrac12 z\prod_j(1+z/\lambda_j),\qquad \lambda_j>0,\quad\sum_j1/\lambda_j<\infty.
\]

For x=(w+w^{-1})/2 and w not equal to ±1,
\[
 L_x(z)=\frac{w q(wz)-w^{-1}q(w^{-1}z)}{w-w^{-1}}. \tag{1}
\]
If -1<x<1, put w=exp(i theta), 0<theta<pi. For Im z>0,
\[
 |1+wz/\lambda|^2-|1+w^{-1}z/\lambda|^2=-4\sin(\theta)\operatorname{Im}(z)/\lambda<0.
\]
The product therefore gives strict modulus comparison of q(wz) and q(w^{-1}z); the latter has no zeros there. This excludes nonreal zeros in (1). The lower half-plane follows by conjugation. At x=±1, L_1=(E+1)q=(zq)' and L_{-1}(z)=L_1(-z), both all-real-zero. At x=0, the zero at z=0 has order two (U_1(0)=0,U_2(0)=-1); otherwise it has order one. For every real x, the Chebyshev recurrence shows infinitely many U_m(x) nonzero. Thus these functions are nonpolynomial entire of order <1 and, whenever all their zeros are real, belong to the Laguerre–Pólya class with infinitely many nonzero zeros and a genus-zero canonical product.

## 2. Exterior slices: quadratic form and monotone envelopes

Take x>1, w=c^2>1 and d=c^{-1}. Define Q(s)=q(-s^2) and
\[
 H(t)=(w-w^{-1})L_x(-t^2)=c^2Q(ct)-d^2Q(dt).
\]
Since E corresponds to (s/2)d/ds and J_1 satisfies s^2 y''+s y'+(s^2-1)y=0, direct differentiation of 4yy'/s twice by (s/2)d/ds yields
\[
Q=-4(y')^2+(-4s+8/s)yy'+(2-4/s^2)y^2.
\]
With u=J_0(s),v=J_1(s), y'=u-v/s, this is
\[
 Q(s)=-4u^2+(-4s+16/s)uv+(6-16/s^2)v^2
       =(u,v)M(s)(u,v)^T,
\quad M(s)=
 \begin{pmatrix}-4&-2s+8/s\\-2s+8/s&6-16/s^2\end{pmatrix}. \tag{2}
\]
Let rho^2=u^2+v^2, which is positive on s>0 (the Bessel first-order system has no simultaneous zero of a nonzero solution). Its energy identity is
\[
 (s^2\rho^2)'=2s u^2,
\]
hence s^2 rho^2 is strictly increasing on (0,infty).

For s>=2 the eigenvalues m_+(s)>0>m_-(s) exist, since det M=-4(s^2-2). At s=2 they are 2 and -4. Both m_+ and -m_- are nondecreasing. To see this put z=s^2>=4, D=10-16/z, B=2(z-4)/sqrt(z). Write -m_-=4+r, so r>=0 solves r(r+D)=B^2, and r<=B<=z-4. Differentiation gives
\[
 (2r+D)r'=4-64/z^2-16r/z^2
          =4(z^2-16-4r)/z^2\ge0.
\]
Here z^2-16-4r >= z(z-4)>=0, and D>0. Also m_+=6-16/z+r. It follows that
\[
 E_+(s)=s^2\rho^2 m_+,\qquad E_-(s)=s^2\rho^2(-m_-)
\]
are strictly increasing for s>=2, and -E_-(s)<=s^2Q(s)<=E_+(s).

We need the comparison also against any slow argument below 2. For 0<s<=2, put z=s^2. The matrix 2I-M has top-left entry 6, lower-right entry 16/z-4>=0 and determinant 32/z+8-4z=4(4-z)(z+2)/z>=0. Hence Q<=2 rho^2. For the other side, (2) gives
\[
 Q+4\rho^2=(10-16/z)v^2+(16/s-4s)uv.
\]
The alternating Bessel series give u>=1-z/4 (strict at s=2) and 0<v<=s/2, using v>=s/2-s^3/16>0. If z>=8/5 both displayed terms are nonnegative. For z<8/5,
\[
 v/u\le2s/(4-z)\le s(16-4z)/(16-10z).
\]
The second inequality follows from 4(4-z)^2-2(16-10z)=4(z^2-3z+8)>0. Thus Q>=-4 rho^2 throughout 0<s<=2. In particular -E_-(2)<=s^2Q(s)<=E_+(2) on this whole interval.

## 3. Alternating sample points and exhaustive complex root count

For s>=2 choose the continuous argument phi(s)=arg(J_0(s)+iJ_1(s)) with phi(2) in (0,pi/2). Its derivative is 1-uv/(s rho^2)>0. The ordinary interlacing j_{0,k}<j_{1,k}<j_{0,k+1}, together with J_0,J_1>0 on (0,2], gives phi(j_{1,k})=k*pi. The Bessel asymptotic formula j_{1,k}=(k+1/4)pi+o(1) and the first-order Bessel trigonometric expansions then fix the lift phi(s)=s-pi/4+o(1).

Choose a continuous angle theta(s) of the positive-eigenvalue eigenvector of M(s), with theta(2)=pi/2 and pi/2<theta(s)<3pi/4 for s>2. This choice follows from the negative off-diagonal entry and the lower-right entry being larger than the upper-left one. As s→infty, the off-diagonal entry dominates and theta(s)→3pi/4. Thus psi=phi-theta is continuous, psi(2)<0, and psi(s)=s-pi+o(1). For k>=0 let s_k be the first point after 2 with psi(s_k)=k*pi/2. They exist and strictly increase by continuity and divergence, and
\[
 s_k=(k+2)\pi/2+o(1).
\]
At even k the vector (u,v) is on the positive eigenspace and s_k^2 Q(s_k)=E_+(s_k). At odd k it is on the negative eigenspace and s_k^2 Q(s_k)=-E_-(s_k).

At t_k=s_k/c, the slow argument dt_k<s_k. For slow arguments >=2, the corresponding strict envelope comparison proves (-1)^k H(t_k)>0, and for slow arguments <2 the global bounds from section 2 give the same conclusion. Indeed t_k^2 H(t_k)=s_k^2 Q(s_k)-(dt_k)^2 Q(dt_k). At small t>0, H(t)=-(c^4-d^4)t^2/2+O(t^4)<0. There is therefore one sign-changing positive root before t_0, and at least one between every consecutive t_k.

The following contour count rules out **all** additional nonreal roots, not merely those above some height. The standard fixed-order complex Bessel expansions uniformly on the closed right half-plane (DLMF 10.17.3 with its error bounds), substituted into (2), yield
\[
 Q(s)=\frac4\pi\cos(2s)+O(e^{2|\operatorname{Im}s|}/|s|).
\]
The formula extends to the left half-plane by evenness; the apparent singularity at s=0 in (2) is removable by the defining entire series. Thus
\[
 H(t)=\frac4\pi[c^2\cos(2ct)-d^2\cos(2dt)]
       +O_{c,d}(e^{2c|\operatorname{Im}t|}/|t|).
\]
Fix delta in (0,1/2) such that cos(pi delta)>d^2/c^2. On the square with real and imaginary boundaries ±L_N, L_N=(N+delta)pi/(2c), the fast cosine on either vertical side has modulus at least cos(pi delta) cosh(2c Im t), whereas the slow cosine has modulus at most cosh(2d Im t). On the horizontal sides the fast cosine has modulus at least sinh(2c L_N), and the slower exponential is negligible. The remainder is uniformly o(1) relative to the fast cosine on the whole boundary. By Rouché, for every sufficiently large integer N the square contains exactly 2N zeros of H counted with multiplicity (the count for cos(2ct)). The sample s_{N-2} is <(N+delta)pi/2 for all large N. There are at least N-1 distinct positive zeros inside the square, hence N-1 negative ones by evenness; the zero at 0 has exactly order two. This exhausts the 2N zeros, proves simplicity of every nonzero root, and rules out any nonreal root as these squares exhaust the plane. Consequently L_x has only nonpositive real zeros. For x<-1 use L_{-x}(z)=L_x(-z).

## 4. A singular-direction stability bridge

The auxiliary symbol L_x has zero constant term, so one cannot just assert ordinary hyperbolicity in the Y-direction. We prove the required perturbation rigorously.

Define homogeneous binary forms
\[
 B_m(U,V)=(V-U)^m U_m((U+V)/(V-U))
\]
by polynomial extension on U=V. Their coefficients are strictly positive: U_m is a positive multiple of P_m^{(1/2,1/2)}, whose binomial Jacobi expansion in (x-1)/2,(x+1)/2 has strictly positive coefficients. In particular B_1=2(U+V), B_2=4(U+V)^2-(V-U)^2, and B_m(U,U)=(4U)^m. For N>=1 put
\[
 K_N(U,V,Y)=\sum_{m=1}^N (N)_{\mathrm{fall},m}\ q_m B_m(U,V)Y^{N-m}.
\]
For a nonzero real pair (U,V) the radial entire function f(z)=sum q_m B_m(U,V)z^m equals L_{(U+V)/(V-U)}((V-U)z) if U!=V, and q(4Uz) otherwise. By sections 1–3 it is Laguerre–Pólya of order at most 1/2 with infinitely many nonzero real zeros. Its origin multiplicity is ell=1 if U+V!=0, and ell=2 otherwise. The polynomial K_N(U,V,Y)=f(D_Y)Y^N has degree N-ell for N>=ell; all finite roots are simple. For clarity, write f=C z^ell prod(1+c_j z), c_j real nonzero, sum |c_j|<infty. Remove at least N factors; the remaining infinite product, with nonzero constant term, acts on Y^{N-ell} by the coefficientwise limit of its finite products. Each is real-rooted by the elementary logarithmic-derivative interlacing argument for p+c p', and the limit retains the leading coefficient and is real-rooted. Reinsert the removed factors: p+c p' decreases each old multiple-root multiplicity by one, and all its new roots are simple by strict log-derivative monotonicity. After N factors all finite roots are simple. The degree-zero case is included. This establishes strict finite simplicity without claiming any simplicity of the auxiliary origin.

For fixed N>=2 let e_eps=(eps,eps,1). We show K_N hyperbolic in e_eps for all sufficiently small eps>0. Normalize U^2+V^2=1. The real polynomial K_N(U+eps t,V+eps t,t) has leading coefficient K_N(e_eps)>0. At eps=0 its N projective roots are all real, with N-ell simple finite roots and infinity of multiplicity ell. If ell=1, all projective roots are simple and hence persist real and simple under sufficiently small real perturbation of eps and (U,V), using reciprocal coordinates for the root at infinity. If ell=2, choose eta>0 sufficiently small that K_N(±eta U,±eta V,1)<0: the first nonzero term is the negative quadratic N(N-1)q_2 B_2(U,V) eta^2. Choose eta also so that the reciprocal interval [-eta,eta] is disjoint from the other projective roots. In a neighborhood of this pair and for small eps>0, the reciprocal polynomial
\[
 R(w)=K_N(wU+eps,wV+eps,1)
\]
still has R(±eta)<0, while R(0)=K_N(e_eps)>0. It has a real root in each of (-eta,0),(0,eta). The other N-2 finite projective roots persist as distinct real roots in disjoint neighborhoods. These N real roots exhaust the degree. Compactness of the unit circle gives a common sufficiently small eps for every normalized real pair. Every affine line parallel to e_eps can be shifted in its line parameter to initial Y=0, and its initial binary coordinates can be normalized by positive scaling; the line through the origin is immediate by homogeneity. Thus hyperbolicity in e_eps is established. Since the strictly positive orthant is connected, K_N is positive there, and e_eps lies there, Gårding's hyperbolicity cone theorem makes K_N hyperbolic in every strictly positive direction. Equivalently K_N is real stable. For N=1 this is simply the positive linear form q_1 B_1.

Substitute U=(x-1)/2,V=(x+1)/2. Both imaginary parts are positive if Im x>0. The resulting S_N(x,y)=K_N(U,V,y)=sum (N)_{fall,m} q_m U_m(x)y^{N-m} is real stable. Partial differentiation in x preserves real stability unless the derivative vanishes identically; here it does not. By section 1 the derivative at degree N+1 is exactly
\[
 \frac{\partial_x S_{N+1}(x,y)}{N+1}
  =\sum_{n=0}^N\binom Nn\frac{P_n^{(3/2,3/2)}(x)}{n!}y^{N-n}
  = T[(t+y)^N](x).
\]
This is the positive finite algebraic symbol in the Borcea–Brändén theorem. Its real stability proves T preserves hyperbolicity on polynomials of degree at most N. Since N was arbitrary, the theorem follows.

## 5. Scope, references and checked algebra

* M. Chassé, *Monomial to ultraspherical basis transformation and the zeros of polynomials*, arXiv:1406.6880, Q3.3; see dossier for distinction from Conj. 3.4.
* A120 earlier Chebyshev divided difference proof: factorial-chebyshev-second-agent120.md (review pending). Our monotone spectral envelope, singular-direction bridge and sufficient point are additional.
* NIST DLMF §§10.17, 10.21 for fixed-order Bessel complex asymptotics, real simple zeros and interlacing; Borcea–Brändén finite algebraic-symbol hyperbolicity classification; Gårding's hyperbolicity cone theorem.
* Scoped search on Chassé/Fisk Jacobi factorial real-root-preserving transformations, Gegenbauer and (3/2,3/2) on 2026-12-12 found the original arXiv paper and unscaled Jacobi/Legendre results, not this theorem. This is a bounded search, not independent/exhaustive priority certification.
* JacobiHalfSecond118.lean checked locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: eleven named exact arithmetic/algebraic declarations, all depending only on propext, Classical.choice, Quot.sound. It covers the coefficient shift recurrence, Bessel quadratic form, determinant and envelope bounds, eigenvalue derivative numerator, energy identity and singular-direction quadratic sign. The full analytic proof uses the classical named results in prose; it is not represented as a kernel-checked theorem of complex analysis.

The all-real parameter classification remains open. A promising extension is higher diagonal half-integers via higher Chebyshev derivatives, but this proof only establishes (3/2,3/2).
