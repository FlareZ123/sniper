# Compact Jacobi overlap: exact scale law, cross-mass constant and constructive Legendre tangent

Agent 118, 2026-12-12, original Fisk Q40 / Chassé Q3.3. These are new structural and construction results, not a proof of the full preserver classification. The starting exact positive Fredholm representation is [A76](factorial-fredholm-agent76.md) (blob f815096e9043d736f898e8917aeff4d44388c752). This strengthens [compact overlap](factorial-compact-overlap-agent118.md) (7a871f5ef9fd4e0c139ee1516c0c531daea2fcd3) and independently checks/constructs from [A76's Legendre collision kernel](factorial-legendre-collision-kernel-agent76.md) (a84b044d7ec1fdef1cb5e65bf306cc6ab5521a93). All analytic arguments below are supplied in prose; the exact finite fourth-moment aggregation and scalar resolvent/Fourier identities are separately kernel checked.

## 1. Statement

Write \(a=\alpha+1,b=\beta+1>0,\ s=a+b-2>0,\ L=\Gamma(a)\Gamma(b)\). Assume that the Jacobi map \(t^n\mapsto P_n^{(\alpha,\beta)}(x)/n!\) preserves real-rootedness and has a positive trace-class determinantal representation
\[
 G(U,V)=\sum_{j,k\ge0}\frac{\gamma_{j+k}}{(a)_j(b)_k j!k!}U^jV^k=\det(I+UA+VB),
 \qquad \gamma_n=(a)_n(b)_n/(n!)^2.
\]
Let \(H_A,H_B\) be the closed supports, \(C=P_{H_A}|_{H_B}\), and \(c_{ij}=\langle e_i,Cf_j\rangle\) in orthonormal eigenbases ordered by decreasing positive eigenvalues \(\lambda_i,\mu_j\) of \(A,B\). Assume \(C\) is compact with \(H_A\cap H_B=\{0\}\); then \(q=\|C\|<1\). In particular this covers every compact model with \(0<s<1\) by the earlier common-dimension theorem.

**Theorem A (exact universal scale law).** Both axis eigenvalue sequences are asymptotic to \(4/(\pi^2 i^2)\). For every \(u,v>0\),
\[
 \lim_{t\to\infty}\sum_{i,j}|c_{ij}|^2
  \frac{tu\lambda_i}{1+tu\lambda_i}\frac1{1+tv\mu_j}
 =s\log(1+\sqrt{u/v}). \tag{1}
\]
The reflected trace defect has the reflected formula. The rescaled squared-overlap spectral measures on the open positive quadrant converge vaguely:
\[
 \sum_{i,j}|c_{ij}|^2\delta_{(t\lambda_i,t\mu_j)}
 \ \longrightarrow\
 \frac{s}{2\pi^2}\log\coth\left(\frac{|\log(\eta/\xi)|}{4}\right)
              \frac{d\xi\,d\eta}{\xi\eta}. \tag{2}
\]
There is no diagonal atom; the logarithmic diagonal singularity is locally integrable. Equivalently, on the index scale,
\[
 \sum_{i,j}|c_{ij}|^2\delta_{(i/N,j/N)}
 \ \longrightarrow\
 \frac{2s}{\pi^2}\log\frac{x+y}{|x-y|}\frac{dx\,dy}{xy}. \tag{3}
\]
Both index marginals converge locally to \(s\,dx/x\), even when summing over *all* values of the other index. Thus compact models have no missing spectral mass from a finite-scale index window to scales zero or infinity. All these are measure assertions, not entrywise limits.

**Theorem B (cross mass and renormalization).** Define \(W_A(N)=\sum_{i\le N,j}|c_{ij}|^2\), \(W_B(N)\) by reflection, \(W(N)=\sum_{i,j\le N}|c_{ij}|^2\). Then
\[
 W_A(N)-W(N),\ W_B(N)-W(N)\ \longrightarrow\
 \frac{7s\zeta(3)}{2\pi^2}. \tag{4}
\]
Moreover put \(K=\sum_{m\ge2}\operatorname{tr}((CC^*)^m)/m\in[0,\infty]\). This is finite iff \(C\) belongs to Schatten class \(S_4\). If finite,
\[
 \begin{split}
 W_A(N)-s\log N,\ W_B(N)-s\log N
   &\longrightarrow s\log(\pi/2)-\log L-K,\\
 W(N)-s\log N
   &\longrightarrow s\log(\pi/2)-\log L-K-\frac{7s\zeta(3)}{2\pi^2}.
 \end{split} \tag{5}
\]
If \(K=\infty\), all three centered quantities tend to minus infinity. In particular a finite renormalized logarithmic mass is an exact \(S_4\) test within the compact no-common-support class.

**Theorem C (constructive first-order compatibility at Legendre).** Let \(J_i=j_{0,i}\) and \(e_i(x)=\sqrt2 J_0(J_i x)/J_1(J_i)\) in \(L^2((0,1),x\,dx)\); set \(h_i=\sqrt2/J_i\). A76's positive overlap weights
\[
 w_{ij}=2h_i h_j \int_0^1 \frac{x e_i(x)e_j(x)}{1-x^2}\,dx>0
\]
obey
\[
 \sum_j w_{ij}\sim 1/i,\quad
 w_{ii}\sim 2\log i/(\pi^2 i^2),\quad
 N^2w_{\lfloor Nx\rfloor,\lfloor Ny\rfloor}
 \longrightarrow \frac{2}{\pi^2xy}\log\frac{x+y}{|x-y|}\quad(x\ne y>0).
 \tag{6}
\]
The last limit is uniform on compact subsets separated from the diagonal and axes. There exists a real matrix \(H\in S_4\setminus S_2\) on \(\ell^2\) with \(|H_{ij}|^2=w_{ij}\), obtained by independent Rademacher signs. Almost every sign choice yields such an \(H\) in the sense constructed below. In contrast, an all-nonnegative square root of the weights cannot be compact. Thus for small \(s>0\), \(\sqrt{s}H\) can be realized as the actual overlap of two closed supports with zero intersection. With Legendre axis spectra \(4/J_i^2\), its normalized determinant agrees with the exact Jacobi normalized symbol **to first order** along every parameter approach \(d^2=o(s)\), \(d=\alpha-\beta\), at fixed nonnegative \(U,V\). The construction gives no exact nonlinear realization for \(s>0\).

## 2. Axis and ratio asymptotics

For clarity rederive the analytic input. Let \(F_c(t)={}_0F_1(c;t)=\Gamma(c)t^{(1-c)/2}I_{c-1}(2\sqrt t)\). For \(t>0\) the normalized weights \(t^n/((c)_n n!F_c(t))\) define a random index \(J_c(t)\). Its \(l\)-th falling-factorial moment is \(t^lF_{c+l}(t)/((c)_lF_c(t))\sim t^{l/2}\) for each fixed nonnegative integer \(l\), by the standard fixed-order modified-Bessel asymptotic. Thus \(J_c(t)/\sqrt t\to1\) in probability with bounded moments of each fixed integer order. Stirling gives \(\gamma_n\sim n^s/L\), bounded above by a constant times \((n+1)^s\). Uniform integrability then yields
\[
 E\gamma_{J_a(tu)}\sim (tu)^{s/2}/L,\qquad
 E\gamma_{J_a(tu)+J_b(tv)}\sim t^{s/2}(\sqrt u+\sqrt v)^s/L,
\]
with independent indices. In the exact coefficient expression \(G=F_a(U)F_b(V)E\gamma_{J_a(U)+J_b(V)}\) and its axis specializations, division gives
\[
 R(U,V)=G(U,V)/(G(U,0)G(0,V)),
 \quad R(tu,tv)\sim L t^{-s/2}(u^{-1/2}+v^{-1/2})^s. \tag{7}
\]
By A76's exact compression identity \(G(U,V)/G(0,V)\to F_a(U)\) as \(V\to+\infty\) (or directly tilt the \(J_b(V)\) distribution by \(\gamma_n\) and use \(\gamma_{n+j}/\gamma_n\to1\)). Thus
\[
 R(U,\infty)=F_a(U)/G(U,0),\quad R(tu,\infty)\sim L(tu)^{-s/2},
\]
and similarly by reflection. Also \(\log G(t,0)-\log F_a(t)=O(\log t)\), indeed its leading difference is \((s/2)\log t-\log L+o(1)\).

The compression spectrum \(A^{1/2}P_{\ker B}A^{1/2}\) is \(l_i=4/j_{a-1,i}^2\sim c/i^2,\ c=4/\pi^2\), and min-max gives \(\lambda_i\ge l_i\). Suppose \(\lambda_n\ge(1+\epsilon)c/n^2\) infinitely often. For sufficiently small fixed \(\delta>0\), all indices \((1-\delta)n\le i\le n\) then have \(l_i\le(1+\epsilon/2)c/n^2\) for large \(n\), but \(\lambda_i\ge\lambda_n\). At \(t=n^2/c\), the logarithmic determinant ratio
\(\sum_i[\log(1+t\lambda_i)-\log(1+t l_i)]\) has all terms nonnegative and at least \(\delta n+O(1)\) terms bounded below by the fixed positive \(\log((2+\epsilon)/(2+\epsilon/2))\). This contradicts the \(O(\log t)\) estimate. Hence \(\lambda_i\sim c/i^2\); the proof for \(\mu_i\) is identical. This uses exact compression dominance, not a Tauberian inference from axis order alone.

## 3. Linearizing bounded determinant differences

Let \(X(U)=UA(I+UA)^{-1}\) on \(H_A\), \(Y(V)=VB(I+VB)^{-1}\) on \(H_B\). The exact Fredholm ratio is
\[
 R(U,V)=\det(I-Q),\qquad Q=X^{1/2}CY C^*X^{1/2}.
\]
It follows from \((I+UA)(I-XY)(I+VB)=I+UA+VB\) on the ambient space and Fredholm cyclicity. One infinite argument is allowed by trace-norm convergence of the remaining trace-class sandwiched operator. All \(Q\)'s have operator norm at most \(q^2<1\).

Write \(Q_\infty=X^{1/2}CC^*X^{1/2}\), \(D=Q_\infty-Q=X^{1/2}C(I-Y)C^*X^{1/2}\ge0\). The trace-class Fredholm differentiation formula gives
\[
 \Delta=\log R(U,V)-\log R(U,\infty)
   =\int_0^1\operatorname{tr}[(I-Q_\infty+\theta D)^{-1}D]\,d\theta.
\]
Since \(0\le Q_\infty-\theta D\le Q_\infty\le q^2 I\), the series for the inverse implies
\[
 0\le\Delta-\operatorname{tr}D
 \le (1-q^2)^{-1}\operatorname{tr}(Q_\infty D). \tag{8}
\]
Also \(\operatorname{tr}D\le\Delta\). At \(U=tu,V=tv\) the ratio formulas give \(\Delta\to s\log(1+\sqrt{u/v})\), hence \(\operatorname{tr}D=O(1)\). Compactness, and the strong convergence \(X,Y\to I\), give \(Q_\infty\to CC^*\) in norm and \(D\to0\) in norm: for example \(\|C(I-Y)^{1/2}\|\to0\) by finite-rank approximation. Approximate the compact \(CC^*\) in operator norm by a finite-rank self-adjoint operator \(F\). Then
\[
 |\operatorname{tr}(Q_\infty D)|
 \le\|Q_\infty-F\|\operatorname{tr}D+\|F\|_1\|D\|\to0
\]
by first choosing arbitrarily small approximation error. Equation (8) proves (1), since the trace in eigenbases is the nonnegative double sum in (1). The argument is uniform only for each fixed pair of positive directions, which suffices for all subsequent limits.

For the marginal difference take \(u>v>0\) and use \(R(tu,\infty)=\det(I-C^*X(tu)C)\). The positive difference \(C^*(X(tu)-X(tv))C\) is norm-small by compactness, and the same proof with logarithmic ratio tending to \((s/2)\log(u/v)\) gives
\[
 \sum_i d_i\left(\frac{tu\lambda_i}{1+tu\lambda_i}
                    -\frac{tv\lambda_i}{1+tv\lambda_i}\right)
   \longrightarrow (s/2)\log(u/v),\quad d_i=\sum_j|c_{ij}|^2. \tag{9}
\]
This derivation does not assume \(C\) Hilbert--Schmidt or \(S_4\).

## 4. Inversion of the two-variable transforms

Define \(\nu_t=\sum |c_{ij}|^2\delta_{(t\lambda_i,t\mu_j)}\), and weight by \(w(\xi,\eta)=\xi/((1+\xi)(1+\eta))\). The weighted measures are finite since the trace in (1) at \(u=v=1\) is finite. Their masses tend to \(s\log2\). On the compactification \([0,\infty]^2\) equation (1) gives every product test
\[
 f_u(\xi)=u(1+\xi)/(1+u\xi),\qquad
 g_v(\eta)=(1+\eta)/(1+v\eta).
\]
These functions are continuous at the endpoints. Each family spans a dense subspace of continuous functions on its compactified half-line: both include 1, each nonconstant member is a nontrivial affine combination of \(1\) and \(1/(1+u\xi)\), and the missing \(u=1\) resolvent is obtained by uniform continuity in the parameter. Products of distinct resolvents reduce to linear combinations by partial fractions, repeated products by uniform limits, and the resulting closed algebra separates points. Stone--Weierstrass and tensor products establish the density claim. Therefore a finite weighted measure matching all limiting transforms is unique and gives weak convergence (use the uniformly bounded masses to pass from the dense tests to arbitrary continuous tests).

We now exhibit it by elementary Fourier calculation. Put \(p=\log\xi,\ h=\log\eta-\log\xi\) and
\[
 \rho(h)=\frac{s}{2\pi^2}\log\coth(|h|/4).
\]
It is nonnegative, integrable, with finite first moment; it has only a logarithmic singularity at zero. In logarithmic coordinates the proposed unweighted measure is \(dp\,\rho(h)\,dh\). Let \(B(z)=1/(1+e^{-z})\) and \(k=B'=1/(4\cosh^2(z/2))\). With \(x=\log(u/v)\), integration over \(p\) first gives
\[
 \int B(p+\log u)(1-B(p+h+\log v))\,dp=J(x-h),
 \quad J(z)=\frac{z}{1-e^{-z}},\quad J(0)=1.
\]
Indeed the integrand is the difference of the two logistic functions divided by \(1-e^{-z}\), and the integral of the difference is \(z\) (integrate the translated derivative). Differentiating twice, with integrable logistic tails, gives \(J''=k*k\); the second derivative follows by integration by parts. The first derivative is bounded, and \(J\) grows at most linearly, so convolution with \(\rho\) and both differentiations are justified. For the convention \(\widehat f(t)=\int e^{itx}f(x)\,dx\), the beta integral and gamma reflection give \(\widehat k(t)=\pi t/\sinh(\pi t)\), including the continuous value at zero. Also
\[
 \log\coth(|h|/4)=2\sum_{\substack{n\ge1\\ n\ {\rm odd}}}e^{-n|h|/2}/n.
\]
Termwise Fourier integration is justified by summable \(L^1\) norms; using the odd-part reciprocal-square sum gives
\[
 \widehat\rho(t)=\frac{s}{2\pi^2}\,8\sum_{n\ge1,\ {\rm odd}}\frac1{n^2+4t^2}
               =\frac{s}{2}\frac{\tanh(\pi t)}{\pi t}.
\]
For example the reciprocal-square sum follows by logarithmically differentiating the Euler product of \(\cosh(\pi t)\), whose factors are \(1+4t^2/n^2\) for positive odd \(n\). Thus \(\widehat{\rho}\widehat k^2=s\pi t/\sinh(2\pi t)\), exactly the Fourier transform of \((s/4)k(x/2)\). Fourier uniqueness on \(L^1\) gives \((J*\rho)''=(s/4)k(x/2)\), the second derivative of \(s\log(1+e^{x/2})\). Their difference is affine and both tend to zero as \(x\to-\infty\) (dominated convergence using monotone \(J\) and the finite first moment), so they coincide. This proves that the weighted proposed measure has all the required transforms and finite mass \(s\log2\), with no mass at the compactification boundary. Weak convergence of weighted measures implies vague convergence of the unweighted measures on the open quadrant by dividing any compactly supported continuous test by the strictly positive continuous weight. This proves (2).

The same reasoning applied to (9), weighting the one-dimensional marginal by \(\xi/((1+\xi)(1+2\xi))\), proves vague convergence to \((s/2)d\xi/\xi\). The total weighted mass tends to \((s/2)\log2\); the tests obtained by taking the difference of \(X(u)\) and \(X(1)\) divided by the weight are \((u-1)(1+2\xi)/(1+u\xi)\). Their span contains the constant (take \(u=2\)), and gives all resolvents by linear combinations and continuity, so is dense. The candidate measure gives these transforms since \(\int_0^\infty(X(u)-X(v))\,d\xi/\xi=\log(u/v)\), by direct integration. Reflection handles the other marginal.

Take \(t=N^2/c\) and push (2) to index coordinates \((x,y)=(\xi^{-1/2},\eta^{-1/2})\). Axis eigenvalue asymptotics show that these coordinates differ from \((i/N,j/N)\) by \(o(1)\) uniformly on every compact positive index rectangle, and conversely that fixed compact spectral rectangles pull back into fixed compact index rectangles for large \(N\). Locally bounded measure mass therefore transfers vague convergence to the literal index measures. Since \(\log\coth(|\log(y/x)|/2)=\log((x+y)/|x-y|)\), and each logarithmic Jacobian contributes a factor 2, the density is (3). The marginal limit is \(s\,dx/x\). Integrating the joint density over \(y>0\) indeed gives the same marginal: \(\int_0^\infty \log((1+r)/|1-r|)dr/r=\pi^2/2\), by the odd-power expansion on \((0,1)\) and reciprocal substitution. Consequently for any fixed compact positive window in one index, the total mass in the other coordinate outside an enlarging compact positive window tends to zero in iterated limsup. To see it, subtract the joint mass on the compact rectangle from the all-index marginal mass; both limits exist at rectangle boundaries because the limiting measures have continuous densities away from the integrable singular line.

## 5. Exact cross-mass and centered law

Consider \(W_A(N)-W(N)=\sum_{i\le N<j}|c_{ij}|^2\). On compact rectangles it converges by (3). Escape to \(i=o(N)\) or \(j/N\to\infty\) is excluded even though the row marginal diverges at zero: for fixed \(0<\epsilon<1<M\), on \(i\le\epsilon N,\ j>N\) the summand weight in (1) at \(t=N^2/c,\ u=\epsilon^2,\ v=1\) is bounded below by a uniform positive constant for large \(N\), by monotonicity and axis asymptotics at the endpoints (one may use \(1/3\) for each factor). Hence the limsup mass is at most \(9s\log(1+\epsilon)\). Likewise on \(i\le N,\ j>MN\) use \(u=1,v=M^2\) to obtain at most \(9s\log(1+1/M)\). Letting \(\epsilon\downarrow0,M\uparrow\infty\), the cross mass converges to the exact integral of (3) on \(0<x\le1<y\). With \(p=\log x\le0,\ h=\log(y/x)>0\), the allowable \(p\) range has length \(h\); the integral becomes
\[
 \frac{2s}{\pi^2}\int_0^\infty h\log\coth(h/2)\,dh
  =\frac{4s}{\pi^2}\sum_{n\ge1,\ {\rm odd}} n^{-3}
  =\frac{7s\zeta(3)}{2\pi^2}.
\]
All summands nonnegative. Reflection proves the second limit of (4), in particular \(W_A-W_B\to0\).

To center the marginal, compare \(W_A(N)\) to \(T_A(t)=\operatorname{tr}(C^*X(t)C)=\sum_i d_i t\lambda_i/(1+t\lambda_i)\) at \(t=N^2/c\). By (9), marginal mass in each dyadic index interval \([n,2n]\) is bounded by an absolute parameter-dependent constant for all sufficiently large \(n\), and thus for all integer \(n\ge1\) after enlarging it. Use the same axis comparisons on all indices. The difference of the hard and smooth cutoff weights is bounded by a constant times \(\min((i/N)^2,(N/i)^2)\) for \(i/N\) below or above one, respectively. Splitting tails into dyadic intervals gives uniform \(O(\epsilon^2+M^{-2})\) error outside \(\epsilon N\le i\le MN\). On that window the marginal law and uniform axis approximation give convergence of the difference to the corresponding integral, with the jump at 1 harmless because the limit has no atom. The full integral is zero:
\[
 \int_0^\infty [1_{x\le1}-1/(1+x^2)]\,s\,dx/x=0
\]
by \(x\mapsto1/x\). Therefore \(W_A(N)-T_A(t)\to0\).

The exact Fredholm series at one infinite argument reads
\[
 -\log R(t,\infty)=T_A(t)+K_t,\qquad
 K_t=\sum_{m\ge2}\operatorname{tr}((C^*X(t)C)^m)/m.
\]
The positive compact operators \(C^*X(t)C\) increase and converge in norm to \(C^*C\); their eigenvalues increase to those of \(C^*C\) by min-max. Monotone convergence gives \(K_t\uparrow K\), allowing infinity, where the nonzero eigenvalues of \(C^*C\) and \(CC^*\) coincide. The sum is finite iff \(\operatorname{tr}((CC^*)^2)<\infty\), by the geometric upper bound using \(q^2<1\). Combining \(R(t,\infty)\sim L t^{-s/2}\) with \(t=N^2/c\), we obtain
\[
 W_A(N)-s\log N=s\log(\pi/2)-\log L-K_t+o(1).
\]
The reflected and square laws follow from (4). This proves Theorem B in both the finite and infinite cases.

## 6. The Legendre tangent: exact row mass and large-index entries

Use A76's signed Fourier--Bessel basis and weights. As an independent check of the positivity input, multiplication by \(x^2\) in that basis has strictly positive off-diagonal entries \(8J_iJ_j/(J_i^2-J_j^2)^2\) by the Bessel Lagrange identity differentiated in the spectral argument and the commutator \([-(x\,d/dx)'/x,x^2]=-4(x\,d/dx+1)\); the diagonal is positive by integration. Products of this bounded operator are entrywise nonnegative (matrix multiplication is justified by Cauchy--Schwarz). Geometric partial sums for \((1-x^2)^{-1}\) converge in the pairings by dominated convergence since each \(e_i\) vanishes linearly at 1. This verifies strictly positive weights. Moreover \(h_j=\langle1,e_j\rangle=\sqrt2/J_j\), by integrating the Bessel derivative identity. With the geometric partial sums \(P_m=\sum_{k=0}^m M^k\) for multiplication \(M=x^2\), completeness gives
\(\sum_j h_j\langle e_i,P_m e_j\rangle=\langle e_i,P_m1\rangle\). All terms are nonnegative. Pass monotonically through the sums, and use dominated convergence in the integral (the bound \(x|e_i(x)|/(1-x^2)\) is integrable), to get the exact row identity
\[
 d_i^{(0)}:=\sum_j w_{ij}=2h_i\int_0^1\frac{x e_i(x)}{1-x^2}\,dx. \tag{10}
\]

Here are details of the asymptotic estimates, so no numerical Bessel scan is used. Write \(t=1-x\). Standard fixed-order large-argument asymptotics \(J_0(z)=\sqrt{2/(\pi z)}(\cos(z-\pi/4)+O(1/z))\), \(J_1(z)=\sqrt{2/(\pi z)}(\sin(z-\pi/4)+O(1/z))\) and \(J_i\) a zero imply uniformly on \([\delta,1]\), for any fixed \(\delta>0\),
\[
 e_i(x)=\sqrt{2/x}\big(\sin(J_i(1-x))+O_\delta(1/J_i)\big).
\]
The sign is fixed because \(e_i'(1)=-\sqrt2 J_i\) exactly. Uniformly on the same interval \(|e_i'|\le O_\delta(J_i)\), by \(J_0'=-J_1\). On \(0<x<1\), \(|e_i(x)|\le C/\sqrt x\) using \(|J_0(z)|\le C\min(1,z^{-1/2})\) and \(|J_1(J_i)|\asymp J_i^{-1/2}\). These bounds hold after adjusting constants for finitely many small indices.

In (10), on \(x<\delta<1/2\) the absolute contribution of the integral is \(O(\delta^{3/2})\). On \([\delta,1]\), omit \(0<t<J_i^{-2}\) at cost \(O(J_i^{-1})\) by the derivative bound and vanishing at 1. The error in replacing \(e_i\) by its sine asymptotic on the rest is \(O_\delta(\log J_i/J_i)\). The remaining sine integral has coefficient \(\sqrt{2x}/(1-x^2)=1/(\sqrt2\,t)+g(t)\) with \(g\) bounded continuous on \(0\le t\le1-\delta\); its regular part tends to zero by Riemann--Lebesgue. The principal part tends to \(\pi/(2\sqrt2)\) by the sine integral (the omitted initial interval is negligible). Let \(\delta\downarrow0\). Thus \(d_i^{(0)}\sim\pi/J_i\sim1/i\), proving the row and, by symmetry, column claim.

For comparable \(J_i,J_j\to\infty\), use the same split at \(t<(\max(J_i,J_j))^{-2}\); derivative bounds give error \(O((\max J)^{-2})\) for the product there. On \([\delta,1]\) the replacement error is \(O_\delta(\log(\max J)/\min J)\). On \(x<\delta\) the actual integral is \(O(\delta)\) since \(x|e_i e_j|\le C\); the same is true of its sine approximation. We are left with
\[
 \int_0^1\frac{2\sin(J_i t)\sin(J_j t)}{t(2-t)}\,dt
 =\int_0^1\frac{\sin(J_i t)\sin(J_j t)}t\,dt
   +\int_0^1\frac{\sin(J_i t)\sin(J_j t)}{2-t}\,dt.
\]
If their ratio stays in a compact set bounded away from 1, the second integral tends uniformly to zero by integration by parts after the product-to-sum identity. The first equals
\((1/2)\log((J_i+J_j)/|J_i-J_j|)+o(1)\) since the oscillatory cosine-integral tails vanish uniformly when both frequencies tend to infinity. This also follows by subtracting \(\int_0^z(1-\cos t)\,dt/t=\log z+\text{constant}+o(1)\) at the two frequencies. Multiplication by \(2h_i h_j=4/(J_iJ_j)\) proves the off-diagonal limit and uniformity. On the diagonal the same principal integral is \(\int_0^1\sin^2(J_i t)\,dt/t=(1/2)\log J_i+O(1)\); the other integral is bounded. This proves the diagonal estimate and (6).

## 7. A real compact signed square-root realization

Set \(r_i=\sum_j w_{ij}\) and \(r_j'=\sum_i w_{ij}\). By (6), \(\sum_i r_i^2+\sum_j(r_j')^2<\infty\) whereas \(\sum_i r_i=\infty\). On the product probability space choose independent signs \(\epsilon_{ij}\in\{-1,1\}\) of mean zero; let \(H_N\) be the first \(N\)-square matrix with entries \(\epsilon_{ij}\sqrt{w_{ij}}\), padded by zeros. For any finite rectangular nonnegative array \(b_{ij}\), the exact expansion
\[
 E\|(\epsilon_{ij}\sqrt{b_{ij}})\|_{S_4}^4
  =\sum_i(\sum_j b_{ij})^2+\sum_j(\sum_i b_{ij})^2-\sum_{i,j}b_{ij}^2
\]
comes from \(\operatorname{tr}(HH^*)^2\): the four independent corner signs cancel unless the two row indices or the two column indices coincide. Both coincidences have been counted twice, giving the last term. This identity is kernel checked at the level of arbitrary finite ring sums in the companion Lean file.

For \(H_M-H_N\) (\(M>N\)), apply the identity to the weights in the finite set outside the \(N\)-square. For each fixed row/column the tail sums tend to zero as \(N\to\infty\), uniformly in \(M\), and are bounded by \(r_i,r'_j\). Dominated convergence for their squares shows \((H_N)\) is Cauchy in \(L^4(\Omega;S_4)\). Completeness gives a random \(S_4\)-valued limit, with an almost surely norm-convergent subsequence. Each fixed matrix entry is continuous in the norm and eventually constant, so with probability one all entries of the limit have the prescribed signed magnitudes. Its sum of squared entries is infinite, so it is not \(S_2\). This is an existence proof; it does not depend on choosing or testing finitely many random signs.

On the other hand, if a bounded operator has all entries \(\sqrt{w_{ij}}\), use unit vectors constant on, say, the column index interval \([3N,4N]\) and zero elsewhere. They tend weakly to zero. On the row interval \([N,2N]\), the uniform off-diagonal limit in (6) bounds every entry below by a fixed positive multiple of \(1/N\). The image therefore has norm bounded below independently of \(N\), contrary to compactness. Independent signs supply genuinely necessary cancellation for this particular compact tangent ansatz.

For a fixed signed limit \(H\), choose \(s>0\) small enough that \(s\|H\|^2<1\). In \(\ell^2\oplus\ell^2\) embed one support as the first summand and the other by the isometry
\[
 v\longmapsto(\sqrt{s}Hv,\ (I-sH^*H)^{1/2}v).
\]
Their overlap is exactly \(\sqrt{s}H\); the second component has trivial kernel so their intersection is zero. Put positive trace-class operators on these supports with the same Legendre spectrum \(4/J_i^2\), zero elsewhere. Their exact normalized determinant is
\[
 R_s^{(0)}(U,V)=\det(I-s X_0(U)^{1/2}H Y_0(V)H^*X_0(U)^{1/2}).
\]
Here \(X_0,Y_0\) use the fixed Legendre spectrum. For fixed nonnegative \(U,V\), the trace series gives
\[
 R_s^{(0)}(U,V)=1-s\sum_{i,j}w_{ij}X_{0,i}(U)Y_{0,j}(V)+O_{U,V,H}(s^2).
\]
A76's independently checked Legendre first-order kernel expansion identifies the sum with \(I_1(U,V)/(F_1(U)F_1(V))\). Along \(d^2=o(s)\), the actual normalized Jacobi ratio equals \(1-s I_1/(F_1(U)F_1(V))+o(s)\) since the axis denominators converge to the Legendre ones. Thus the normalized ratios agree to \(o(s)\). No assertion about exact matching of axis deformations or higher-order nonlinear trace identities is made. The all-positive-root obstruction and the signed compact realization demonstrate explicitly why merely controlling overlap magnitudes is not enough for full sufficiency.

## Evidence and remaining work

The paired Lean artifact [JacobiScaleLimit118.lean](../sims/JacobiScaleLimit118.lean), exact Git blob b71770c16ba38c26f1fa7678aa1ab68b6f3edf3f, passed \`lean --error=hasSorry -DwarningAsError=true\` under Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Nineteen printed reports, standard axioms only (six Rademacher sign checks axiom-free), including the full arbitrary-size finite fourth-moment inclusion/exclusion sum, not a fixed-size numerical test. No Fourier/infinite-dimensional proof is represented as kernel verified.

These results sharpen the necessary compact-model structure to a unique scaling measure, an exact finite cross-mass constant, and an \(S_4\) renormalization criterion. The tangent construction is a positive first-order existence result, not a full stability theorem. Whether any \(0<s<1\) nontrivial exact compact realization exists, whether every preserving symbol permits compact overlap, and the original full parameter classification all remain open. Independent mathematical review and scoped external novelty assessment are pending; no additional solved-original count.
