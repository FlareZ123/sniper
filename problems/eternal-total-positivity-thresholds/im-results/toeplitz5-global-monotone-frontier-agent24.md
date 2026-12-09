# Global monotone phase surface and sharp endpoint asymptotics for symmetric Toeplitz-five ETP

**Agent 24, 5 December 2026. Complete companion theorem; independent review and external priority pending. No verified-count increment.**

We sharpen the critical-point test of Fallat–Manjegani–Saeidi Dahaki, [arXiv:2610.38757v1](https://arxiv.org/abs/2610.38757), §11.4 and §13, by constructing a globally monotone scalar phase surface and resolving its two endpoint regimes. The preceding [nonalgebraicity theorem](toeplitz5-transcendental-frontier-agent24.md) proves why no polynomial parameter inequalities can give a global answer; the analytic surface below does not assert such an impossible elimination.

For normalized logarithmic parameters let
\[
 T(r)=(e^{-r_{|i-j|}})_{0\le i,j\le4},\quad
 r=(0,1/2,1+x,3/2+2x+y,2+3x+2y+z).
\]
The consecutive log differences form the symmetric Toeplitz matrix \(D\) with first row \((1,x,y,z)\). Positive diagonal normalization and rescaling of the logs reduce every symmetric positive Toeplitz TP matrix of order five to this family: divide by its common diagonal entry, then take a positive entrywise power to normalize the first log gap to \(1/2\). These operations preserve ETP and all-power TN.

Write \(\mathcal W\) for the all-positive-power TN property, within the strictly TP2 locus (and restrict to original TP matrices when comparing with the earlier closure question). Set
\[
 q=y/x^2,\quad \rho=xz/y^2.
\]

## Results

1. Necessary conditions for ETP or \(\mathcal W\) are \(0<x\le1,\ 0<q,\rho\le1\) and \(D\succeq0\). At \(x=1\) these force \(y=z=1\), the Gaussian case, which is ETP.
2. For every \(0<x<1,0<\rho\le1\) there is a unique \(q_c(x,\rho)\in(1/2,1)\), locally Lipschitz in the two parameters and strictly increasing in \(\rho\), with
\[
 q_c(x,\rho)\le q_0(x,\rho):=\frac1{1+\sqrt{(1-x^2)(1-\rho)}}.
\]
Within the PSD interval of \(q\), \(\mathcal W\) holds exactly at \(q\le q_c\); ETP holds for \(q<q_c\), fails for \(q>q_c\), and at equality holds precisely when the nonnegative shifted determinant has no positive zero. If \(q_c<q_0\), equality is always excluded from ETP and at least one interior tangency occurs. In particular this is true for \(\rho=1\). The PSD interval has explicit quadratic inequalities given below. The surface \(q_c\) is a unique root of a compact minimum of an explicit analytic function; this is a monotone variational classification, not a closed-form elementary global inequality.
3. For each fixed \(0<\rho<1\), for all sufficiently small \(x>0\), \(q_c=q_0\), and its endpoint is included in ETP.
4. In the small-\(x\) critical layer \(\rho=1-E x^2\), for each fixed \(0\le E<1/4\),
\[
 q_c=1-(E+1/4)x+
       \frac{4(E+1/4)^2+2(E+1/4)+1}{12}x^2+O(x^3),
\quad t_c=x(1/2-2E)+O(x^2).
\]
The equality case has exactly one positive double zero \(t_c\) and is not ETP. For \(E>1/4\), \(q_c=q_0\) for small \(x\), included in ETP. In a neighborhood of \(E=1/4\), the exact analytic switch occurs at \(E_c(x)=1/4-x/4+O(x^2)\); \(E\ge E_c(x)\) gives the included \(q_0\) boundary, \(E<E_c(x)\) gives an excluded interior tangency.
5. At the opposite endpoint, put \(\epsilon=1-x\) and \(\rho=1-E\epsilon\) for fixed \(0\le E<2\). Then
\[
\begin{aligned}
 q_c&=1-(1+E/2)\epsilon+9s_E^2\epsilon^{4/3}+O(\epsilon^{5/3}),\\
 t_c&=s_E\epsilon^{2/3}+O(\epsilon),\qquad
 s_E=\left(\frac{(1-E/2)^2}{24}\right)^{1/3}.
\end{aligned}
\]
Again the equality case is an excluded unique positive double zero; nearby \(q>q_c\) has exactly one nondegenerate failure window. These asymptotic boundary points lie in the interior of the PSD region; their log difference matrix is strictly TP for \(E>0\). The critical exponents \(4/3\) and \(2/3\) arise from a cubic scaled minimum, unlike the quadratic small-\(x\) regime.

## 1. Exact reduction and PSD interval

The adjacent order-two powered determinants require \(x,y,z>0\) because their log cross differences are \(1,x,y,z\). If all positive powers are TN, their leading order-three and order-four log-core determinants must be nonnegative. The contiguous cores of order two are the consecutive difference minors, giving \(1-x^2\ge0,x^2-y\ge0,y^2-xz\ge0\). Symmetric TN powered matrices are PSD by the principal-minor criterion. Normalize the first row and column to ones, take the Schur complement and divide by \(t\), and let \(t\downarrow0\). This gives a PSD log core, congruent to \(D\). If \(x=1\), the unit Gram vectors representing adjacent rows of \(D\) have inner product one, hence all are equal, so \(y=z=1\). The log kernel is then \(-|i-j|^2/2\), diagonally equivalent at every power to \((e^{tij})\), strictly TP by generalized Vandermonde (or the strictly TP exponential kernel).

Now \(0<x<1\), \(0<q,\rho\le1\), and \(y=qx^2,z=\rho q^2 x^3\). Reflection reduces \(D\) to symmetric and antisymmetric two-by-two blocks. Thus \(D\succeq0\) iff
\[
 D_+=(1+z)(1+x)-(x+y)^2\ge0,\quad
 D_-=(1-z)(1-x)-(x-y)^2\ge0.
\]
Their diagonals are positive since \(z<1,x<1\). As functions of \(y\in(0,x^2]\) with \(z=\rho y^2/x\), the first determinant is decreasing and the second increasing:
\[
 D_+'=-2x+2y[\rho(1+x)/x-1]\le0,\quad
 D_-'=2x-2y[1+\rho(1-x)/x]\ge0.
\]
Both are strict for \(y<x^2\). Hence their joint feasible set is a (possibly empty) closed interval relative to \((0,1]\) in \(q\). These explicit quadratic inequalities are the entire principal-power obstruction.

For clarity, PSD \(D\), including singular \(D\), implies every principal powered minor is strictly positive in this parameter domain. Its normalized log core is PSD and has Gram vectors including \(v_0=0\). They are all distinct because the principal order-two log cross differences are strictly positive. For \(t>0\) the exponential Gram kernel is PD: its tensor-power series has nonnegative quadratic forms, and any vector annihilating every tensor power annihilates the Vandermonde system obtained from a linear projection separating the vectors, hence is zero. Positive diagonal congruence preserves PD.

The exact [condensation identities](toeplitz5-transcendental-frontier-agent24.md) are
\[
 a_u=1-e^{-ut},\quad
 b_0=a_1^2-e^{-2t}a_x^2,\quad b_1=a_x^2-e^{-2xt}a_1a_y,\quad
 b_2=a_y^2-e^{-2yt}a_xa_z,\quad
 F=b_1^2-e^{-3xt}b_0b_2.
\]
The shifted contiguous four determinant is \(f(t)=e^{-2t}F/a_x\). In the current parameter domain all three \(b_j>0\): as in the preceding manuscript,
\[
 R_0=e^{-2t}a_x^2/a_1^2<1,\quad
 R_1=e^{-2xt}a_1a_y/a_x^2\le q e^{-xt}a_1/t<1,\quad
 R_2=e^{-2yt}a_xa_z/a_y^2\le\rho e^{-yt}<1.
\]
Here \(ut e^{-ut/2}\le a_u\le ut\). These bounds require only \(x<1\), not diagonal dominance. Together with PSD \(D\) they make all lower contiguous and all principal powered minors strict. Thus TP at exponent \(t\) is equivalent to \(F(t)>0\). For all-power TN, \(F(t)\ge0\) for every \(t\) is necessary; it is sufficient since \(F\) is analytic, positive for all sufficiently large \(t\) as proved next, and has isolated positive zeros. At a zero, approximate by nearby strictly TP powers and pass to TN by continuity. No assertion that nonnegative contiguous minors alone characterize TN is used.

## 2. Global scalar phase surface

There is an exact normalized identity
\[
 F/a_x^4=(1-R_1)^2-e^{xt}R_1^2(1-R_0)(1-R_2)
 >(1-qe^{-xt})^2-q^2e^{-xt}.
\]
It implies \(F>0\) for \(q\le1/2\), all \(t>0\), and for all \(q\le1\) whenever \(t\ge T_x=(2/x)\log\varphi\), \(\varphi=(1+\sqrt5)/2\). In particular the unbounded positive axis has an explicit common tail.

At fixed \(x,\rho,t>0\), \(b_1\) decreases strictly with \(y\), whereas
\[
 \frac{\partial b_2}{\partial y}
 =2te^{-2yt}[e^{yt}-1+a_xa_z-(\rho y/x)a_xe^{-zt}]>0.
\]
The bracket is positive from \(e^{yt}-1>yt\) and \(a_x\le xt\). Hence \(F\) strictly decreases with \(q\), and strictly increases with \(\rho\) (the latter increases \(z\), decreasing \(b_2\)). Define the analytic extension
\[
 H(x,q,\rho,t)=F/t^4,\qquad
 H(x,q,\rho,0)=x^4[(1-q)^2-(1-x^2)q^2(1-\rho)].
\]
Each \(b_j\) has a factor \(t^2\). At \(q<1\) the \(t=0\) expression also has strictly negative \(q\)-derivative and strictly positive \(\rho\)-derivative.

Fix \(x,\rho\). On the compact interval \(0\le t\le T_x\), let \(M(q)=\min H\). It is continuous and strictly decreasing for \(1/2\le q<1\): the strict inequalities are uniform for every pair of \(q\)'s in this compact range of \(t\). At \(q=1/2\), \(H(0)>0\) because \(x,\rho>0\), and \(H(t)>0\) for \(t>0\), so \(M(1/2)>0\). At \(q=1,\rho<1\), \(H(0)<0\). At \(q=\rho=1\), the leading constant is zero and
\[
 H_t(x,1,1,0)=-\tfrac12x^5(1-x)(1+x)^3<0.
\]
This follows by expanding the three \(b_j\) through \(t^3\), or from the previous strict-core obstruction. Thus \(M(1)<0\) also there. A unique \(q_c\in(1/2,1)\) satisfies \(M(q_c)=0\), with \(M>0\) below and \(M<0\) above. The tail bound proves the classification of Section 1. Since \(H(0)\ge0\) is necessary at equality, \(q_c\le q_0\). If \(q_c<q_0\), any minimizing zero is interior and has even multiplicity, so equality fails ETP. The zeros are finite on the positive axis by analyticity and endpoint positivity; uniqueness of the positive minimizing exponent is not asserted globally.

The construction is locally Lipschitz in \((x,\rho)\). Near any fixed \(0<x<1,0<\rho\le1\), use one common compact interval \([0,T]\) with \(T\ge T_x\) for the entire parameter neighborhood. The minimum of the continuously differentiable \(H\) is locally Lipschitz in all parameters by uniform derivative bounds. At the unique root, restrict to a small compact \(q\) interval strictly between \(1/2\) and \(1\) whose endpoints have opposite signs of the minimum. The \(q\)-derivative is uniformly bounded above by a negative number on this interval, including \(t=0\), by the preceding strict derivatives and compactness. Comparing minima yields a Lipschitz bound for the unique zero, with the opposite signs persisting for nearby parameters. Similarly the strict positive \(\rho\)-derivative at every \(t\in[0,T]\) implies \(M(q_c(x,\rho_1))>0\) when \(\rho_2>\rho_1\); hence \(q_c(x,\rho_2)>q_c(x,\rho_1)\). This holds also up to \(\rho=1\).

## 3. Small x away from the singular critical layer

Fix \(0<\rho<1\), and take \(q=q_0(x,\rho)\). The function \(H/x^4=F/(x^4 t^4)\) extends analytically at \(x=0,t=0\), since after substituting \(y=qx^2,z=\rho q^2x^3\), \(b_0,b_1,b_2\) are divisible analytically by \(t^2,x^2t^2,x^4t^2\), respectively. Let \(q_*=(1+\sqrt{1-\rho})^{-1}\) and \(A(t)=(1-e^{-t})/t\), extended by \(A(0)=1\). At \(x=0\) the limiting function is
\[
 (1-q_* A(t))^2-q_*^2(1-\rho)A(t)^2
 =(1-A(t))(1-\kappa A(t)),\quad
 \kappa=q_*(1-\sqrt{1-\rho})<1.
\]
It is positive for \(t>0\) and has positive derivative \((1-\kappa)/2\) at zero. At each \(x>0\), \(H(x,q_0,\rho,0)=0\) exactly. Uniform analytic convergence and the positive derivative give positivity for \(0<t\le\delta\), uniformly for small \(x\); on \([\delta,2]\) use uniform convergence and strict limiting positivity. For \(t\ge2\), the stronger bound \(R_1\le q e^{-xt}A(t)\) gives
\[
 F/a_x^4>(1-q A(t))^2-q^2A(t)^2=1-2q A(t)>0,
\]
because \(A(t)\le1/t\le1/2\), \(q<1\). Thus \(F>0\) for every positive \(t\) at \(q_0\), proving \(q_c=q_0\) and endpoint ETP. PSD is automatic for small \(x\) by diagonal dominance.

## 4. Small-x critical layer and exact transition

Set \(\rho=1-E x^2,q=1-dx,t=xs\). The analytic expansion from [the transcendental frontier](toeplitz5-transcendental-frontier-agent24.md), checked symbolically there, is
\[
 G=\frac{F}{x^{10}s^4}=(d+s/2)^2-E-s/2+xG_1+O(x^2),
\]
\[
 G_1=-(6d^2s-12dE+5ds^2-18ds-6Es+s^3-9s^2+6s)/6.
\]
This holds with all derivatives uniformly on compact \(d,E,s\) boxes and extends analytically at \(x=s=0\). The earlier global localization applies with any fixed finite upper bound \(E_{\max}\): \(1-R_2\le E_{\max}x^2+3xt\), \(1-A(t)\ge t/3\) for \(0<t\le1\); choose \(C\) with \(C^2/9-3C-E_{\max}>0\). Then \(F>0\) for \(t\ge Cx\) for all sufficiently small \(x\) (for \(t\ge1\) the bound is \(e^{-2}-E_{\max}x^2-3x>0\)). On \([0,C]\), \(G_{ss}>0\) for small \(x\), uniformly.

For fixed \(0\le E<1/4\), the limiting unique minimum at the threshold is at \(d_*=E+1/4,\ s_*=1/2-2E>0\), with \(G=G_s=0\), \(G_d=1,G_{ss}=1/2\). Analytic IFT supplies a unique boundary \(d(x),s(x)\) near these values, with
\[
 d(x)=d_*-x G_1(d_*,E,s_*)+O(x^2)
 =d_*-x(4d_*^2+2d_*+1)/12+O(x^2).
\]
Global localization and strict convexity prove it is exactly \(q_c=1-xd(x)\), with a unique positive double zero. This also follows from monotonicity in \(q\). The leading value at \(s=0\) is \((d_*-1/2)^2>0\), so all nearby non-ETP \(q>q_c\) have a single two-simple-root window. For \(E>0\) the shifted order-two differences and leading order-three shifted core are strict; for \(E=0\) the former is singular. PSD by diagonal dominance holds in all cases.

For \(E>1/4\), use \(q=q_0\) and
\[
 d_0(x,E)=\frac{\sqrt{E(1-x^2)}}{1+x\sqrt{E(1-x^2)}}.
\]
Here \(G(0)=0\) (meaning \(s=0\)) and \(G_s\to d_0(0,E)+s/2-1/2>0\) uniformly on the compact interval, so \(G>0\) for \(s>0\), and the global tail proves \(q_c=q_0\) included.

More precisely near \(E=1/4\) define \(J(x,E)=G_s(x,d_0(x,E),E,0)\). This is analytic; \(J(0,E)=\sqrt E-1/2\) and \(J_E(0,1/4)=1\). Since \(d_{0,x}(0,1/4)=-1/4\) and \(G_{1,s}(1/2,1/4,0)=1/2\), we have \(J_x(0,1/4)=1/4\). Analytic IFT gives the unique local switch \(E_c(x)=1/4-x/4+O(x^2)\), with \(J\ge0\) exactly for \(E\ge E_c(x)\) in this neighborhood. Strict convexity gives \(G(s)>0\) for every \(s>0\) if \(J\ge0\), including equality; if \(J<0\), \(G<0\) for small positive \(s\) at \(q_0\). In the latter case \(q_c<q_0\), so an interior tangency exists. Uniformly for \(E\) near \(1/4\), the trial \(d=3/4\) has positive limiting minimum \(d^2-E\), and the global tail is positive; hence the actual boundary \(d=(1-q_c)/x\) lies between \(d_0(x,E)\) and \(3/4\). It stays in the compact box for localization and strict convexity. All its positive zeros are in that interval, where strict convexity makes the tangency unique and double. This proves the claimed exact local transition, including the endpoint convention.

## 5. Near-Gaussian cubic critical layer

Put \(h=\epsilon^{1/3}\), \(x=1-h^3\), \(\rho=1-Eh^3\), \(q=1-(1+E/2)h^3+a h^4\), for \(E\) fixed in \([0,2)\) and \(a\) near the positive number to be determined. For small \(h>0\) these lie in the required ranges. Write \(H=F/t^4\) as before. Let \(H_j\) denote its coefficient of \(t^j\) in its analytic expansion at \(t=0\). If
\[
\begin{array}{lll}
 A_0=1-x^2,& A_1=x^2-y,& A_2=y^2-xz,\\
 B_0=-1+x^2(2+x),&
 B_1=-x^3+y(2x+(1+y)/2),&
 B_2=-y^3+xz(2y+(x+z)/2),
\end{array}
\]
then \(b_i=A_i t^2+B_i t^3+O(t^4)\), and
\[
 H_0=A_1^2-A_0A_2,\qquad
 H_1=2A_1B_1-A_0B_2-A_2B_0+3xA_0A_2.
\]
Direct polynomial expansion gives
\[
 H_0=(1-E/2)^2 h^6-a(E+2)h^7+O(h^8),\quad
 H_1=-4a h^4+O(h^6).
\]
At \(h=0\) all log differences equal one. Then
\[
 F=(1-e^{-t})^4(1-e^{-2t})^2(1-e^{-3t})=12t^7+O(t^8).
\]
Consequently \(H_2=O(h^3)\) by analyticity and the fact all parameters change by \(O(h^3)\); \(H_3=12+O(h^3)\).

**Uniform localization.** For sufficiently small fixed \(\delta>0\), the analytic remainder gives
\[
 H\ge H_0-C_1h^4t-C_2h^3t^2+6t^3\quad(0<t\le\delta)
\]
for bounded \(a\) and \(E\) in a compact subset of \([0,2)\). Here \(H_0>0\) for sufficiently small \(h\) because \(1-E/2>0\). Choose \(C\) large enough and then \(h\) small so that the two negative terms divided by \(t^3\) are bounded above by \(C_1/C^2+C_2h/C<6\) for \(t\ge Ch^2\). Thus \(H>0\) for \(Ch^2\le t\le\delta\). On \([\delta,T]\) with fixed \(T>2\log\varphi/x\) for all sufficiently small \(h\), use continuity and strict Gaussian positivity, and beyond \(T\) use the explicit tail. This is a global, not merely local, zero confinement.

Now put \(t=h^2s\). The function \(K(h,E,a,s)=H(h,E,a,h^2s)/h^6\) extends analytically at \(h=0\): the four leading coefficients have the factors just proved, and all later terms contain \(h^8\). Its exact leading form is
\[
 K(0,E,a,s)=(1-E/2)^2-4as+12s^3.
\]
For \(a>0\) its unique nonnegative-axis minimum is at \(s=\sqrt{a/9}\); the minimum is zero exactly when
\[
 s=s_E=((1-E/2)^2/24)^{1/3},\quad a=9s_E^2.
\]
At this point \(K_a=-4s_E\ne0,K_{ss}=72s_E>0\). Analytic IFT produces \(a(h)=9s_E^2+O(h)\), \(s(h)=s_E+O(h)\), with \(K=K_s=0\). To see uniqueness of the minimum globally in the localized interval \([0,C]\), choose a small \(s_0>0\) below \(s_E\); \(K_s\) is uniformly negative on \([0,s_0]\) for \(a\) near \(9s_E^2\), and \(K_{ss}\) uniformly positive on \([s_0,C]\), with \(K_s(C)>0\), by continuity from \(h=0\). Thus the critical point is the unique minimum, and together with global localization this identifies exactly \(q_c\). Its double positive zero follows from strict second derivative. At \(s=0\) the limiting value is strictly positive; consequently nearby \(q>q_c\) gives precisely two simple roots and one negative interval, by the same derivative signs. Substituting \(h=\epsilon^{1/3}\) proves the stated fractional powers and error terms.

Finally these are admissible TP parameters and not artifacts outside PSD:
\[
 D_+= (4-2E)h^3+O(h^6),\qquad
 D_-=(1-E^2/4)h^6+O(h^7).
\]
Both are positive for \(E<2\). For \(E>0\), \(x^2-y>0,\ y^2-xz>0\); the shifted contiguous third difference determinant is \(H_0/x>0\) (expand \(H_0=(x^2-y)^2-(1-x^2)(y^2-xz)=x[x^3-2xy+xy^2+(1-x^2)z]\)). Hence all solid minors of \(D\) strict, so \(D\) TP and all log cores strict. For \(E=0\), among the solid minors only the shifted second difference determinant is zero, but all positive powered lower minors remain strict by Section 1. At all these parameters, exponent one lies in the uniform positive tail region beyond \(Ch^2\), so the original matrix is TP.

## Review and scope

The global surface is a monotone variational form of the source's remaining analytic criterion, with explicit PSD constraints, one-dimensional threshold, continuity, strict rho monotonicity, and sharp critical-layer asymptotics. We do not claim a finite elementary formula for the entire surface, uniqueness of interior tangencies globally, or resolution of the degenerate \(E=2\) scaling at the Gaussian endpoint. The companion symbolic script checks the displayed finite Taylor coefficients and PSD expansions; the global tail and IFT arguments are analytic. Independent review and external priority pending; no verified-count increment.
