# Arbitrarily small scaled capacities: pole grouping removes the pointwise restriction

Agent 22, 2026-12-13. Author-level analytic companion to Ferroni–McGinnis Conjecture 5.12 (individual real-rootedness only). Extends [the scaled sparse-capacity thresholds A/B](scaled-sparse-capacity-agent22.md), exact blob e0752fa22acf91ad8bd573e7bdc5e44b160bb06b. This is a substantive new step, not a second review of the earlier theorem.

**Theorem C (full scaled sparse-capacity threshold).** Fix \(M>0\). There are \(\lambda,\kappa>0\) and \(n_0\), depending only on \(M\), such that for every \(n\ge n_0\), positive integer \(k\) with \(x=n/k\le M\), and every positive integral capacity vector \(c\), the condition
\[
y_i=xc_i,\qquad W=\sum_{i=1}^n e^{-\lambda y_i}\le \kappa n
\tag{C}
\]
implies that the Ehrhart numerator of \(P(k,c)=\{0\le z_i\le c_i,\ \sum z_i=k\}\) has degree
\[
d=n-\max(\lceil x\rceil,\max_i\lceil2/c_i\rceil)
\]
and precisely \(d\) distinct strictly negative real roots. The complementary slice has the same numerator.

There is **no** lower bound on \(\min_i y_i\), and no upper bound on \(k/n\), including on \(\log(k)/n\). In particular, a sufficiently small fixed fraction of capacity-one coordinates and all other scaled capacities sufficiently large suffice even when \(k/n\) grows arbitrarily fast. The proof does not impose a penalty such as \(\sum_{y_i<1}\log(1/y_i)=O(n)\).

The key is to group the small capacities as finite differences before estimating the cutoff tails. An exact infinite pole expansion of the Ehrhart polynomial makes those differences rigorous even when the ordinary finite angular filter has a subset-dependent number of modes and the subset crosses the cutoff \(s=k\).

## 1. Reduction and bounded scaled phase

It suffices to prove the theorem for \(0<x\le x_0\), an absolute sufficiently small positive constant: the compact remaining range \(x_0\le x\le M\) follows from Theorem B of the earlier manuscript (take the minimum of the two \(\lambda,\kappa\) and maximum of their \(n_0\); decreasing \(\lambda\) strengthens the assumption). We take \(x_0\le1/2\). Choose \(\kappa\le e^{-4\lambda}/2\) so at least \(n/2\) of the scaled capacities are \(\ge4\), giving \(\sum c_i\ge2k\). The dimension, codegree and degree calculation in earlier §1 applies, giving \(m_0=n-d\in\{1,2\}\); \(H(0)=1\) and the leading coefficient is positive.

Write \(\theta=\pi/k\). The real phase \(\varphi_1(u)=-\arg(1-u e^{i\theta})\) increases strictly from 0 to \(\pi-\theta\). Its inverse is
\[
\widehat u(t)=\frac{\sin(t\pi/n)}{\sin(t\pi/n+\theta)},\quad 0<t<n-x.
\]
We will use brackets \(t\in[l-1/4,l+1/4]\), \(1\le l\le d-1\). There are no separate direct endpoint samples. Decreasing sinc gives \(\widehat u(t)\ge t/(x+t)\); reflection of the phase gives the same bound on \(1/\widehat u(t)\) with index \(n-x-t\). In particular, throughout these brackets,
\[
e^{-4x/3}\le u\le\frac{7/4}{7/4-x}.
\tag{1}
\]
The right inequality follows from \(n-x-t\ge m_0+3/4-x\ge7/4-x\).

Use \(B_0=-\log(u)/x\), and for a positive or negative odd integer \(m\) put \(B_m=B_0-im\pi/n\). Thus \(u e^{im\theta}=e^{-x B_m}\). The analytic phase rectangle is
\[
\mathcal B_x=\{B:\ x^{-1}\log(1-2x/3)<\Re B<2,\quad |\Im B|<2\phi_*\},
\tag{2}
\]
where \(\phi_*>0\) is a sufficiently small fixed constant. By (1), the real sample \(B_0\) has margin at least \(2/21\) from the left edge: the difference of the two logarithms divided by \(x\) is at least \(2/3-4/7\) by integrating \(1/(1-t)\). Its margin from the right edge is at least \(2/3\). All \(B_m\) with \(|m|\pi/n\le\phi_*\) have fixed positive margin from the rectangle boundary. These rectangles lie in a fixed bounded set, uniformly in \(0<x\le1/2\).

Let \(I=\{i:y_i<1\}\), \(h=|I|\), \(Y=\prod_{i\in I}y_i\) (empty product 1), \(L=[n]\setminus I\). Then \(h\le e^\lambda W\), \(Y\ge x^h\). For any subset use
\[
 Z=\sum y_i,\qquad J=x\,|S|,\qquad 0\le J\le Z.
\]
The two coordinates \((Z,J)\), not \((Z,|S|)\), are essential for the estimates as \(x\downarrow0\).

## 2. Exact pole expansion with a continuous cutoff

Set \(D=n-1\). For any integer dilation \(b\ge0\), inclusion-exclusion gives
\[
L_P(b)=\sum_{S:s<k}(-1)^j\binom{(k-s)b-j+D}{D},\quad
s=\sum_{i\in S}c_i,\ j=|S|,
\tag{3}
\]
where a negative number of free units contributes zero. If \(s<k\), then \(j\le D\), since the full subset is excluded by \(\sum c_i\ge2k\). For \(0\le j\le D\), the binomial polynomial \(\prod_{\ell=1}^D((k-s)b+\ell-j)/D!\) equals the truncated composition count for every integer \(b\ge0\): if \((k-s)b<j\), one of its factors is zero. Its constant term is 1 only for \(j=0\), otherwise zero.

For complex \(J\), put
\[
 C_q(J)=\frac{(D-q)!}{D!}\,e_q(x-J,2x-J,\dots,Dx-J),\quad 0\le q\le D,
\]
where \(e_q\) is the elementary symmetric polynomial, \(e_0=1\). For real \(Z,J\) define the following cutoff polynomial kernel for nonzero complex \(B\):
\[
 A_B(Z,J)=\sum_{q=0}^{D-1} C_q(J)B^q(1-Z/n)_+^{D-q}.
\tag{4}
\]
Here \(a_+=\max(a,0)\), and all powers are positive integers. Since \(x(k-s)=n-Z\), formula (3) and expansion of its polynomial factors show that the coefficient of \(b^r\) for \(r\ge1\) is
\[
 \frac{x^{-D}}{r!}\sum_{S\subset[n]}(-1)^j C_{D-r}(J)(n-Z)_+^r,
\]
with the factors of \(n\) equivalently incorporated in (4). The coefficient of \(b^0\) is 1. For clarity, this follows directly by expanding
\(x^{-D}\prod_{\ell=1}^{D}((n-Z)b+x\ell-J)/D!\)
when \(Z<n\), and by setting all positive-power terms to zero when \(Z\ge n\).

For every integer \(r\ge1\),
\[
 \sum_{b\ge0} b^r e^{-z b}=r!\sum_{\nu\in\mathbb Z}(z+2\pi i\nu)^{-r-1}.
\tag{5}
\]
For \(\Re z>0\), periodize the continuous integrable function \(t^r e^{-zt}\mathbf1_{t\ge0}\) on the real line with period 1. Its Fourier coefficients are \(r!/(z+2\pi i\nu)^{r+1}\) by integration by parts; these are absolutely summable. Evaluate its Fourier series at 0. Both sides then extend meromorphically away from the poles (the left side by differentiating \(1/(1-e^{-z})\)). Apply with \(z=nB_0+i\pi\), so \(t=-e^{-nB_0}=-u^k\). Equations (3)–(5) give the exact identity, for every real sample \(B_0\),
\[
 \frac{H(t)}{(1-t)^n}=\frac1{1-t}+
 \frac{x^{-D}}n\sum_{\substack{m\in\mathbb Z\\m\ {\rm odd}}} B_m^{-n}
 \sum_{S\subset[n]}(-1)^j A_{B_m}(Z,J).
\tag{6}
\]
Indeed \( (n-Z)_+^r/(nB_m)^{r+1}=n^{-1}(1-Z/n)_+^r B_m^{-r-1}\), with \(r=D-q\). Each infinite series is absolutely convergent: \(n-q\ge2\).

The cutoff at \(Z=n\) in (4) is exact, with no truncation approximation. We can therefore group all tiny capacities without differentiating a subset-dependent finite angular filter.

## 3. Grouped cutoff and high-mode bounds

For a fixed subset \(S\subset L\), let \(Z,J\) refer to that subset alone. Its grouped contribution uses the operator
\[
 \Delta_I f(Z,J)=\prod_{i\in I}(1-\mathcal T_i) f(Z,J),\quad
 \mathcal T_i f(Z,J)=f(Z+y_i,J+x).
\tag{7}
\]
All operators commute. Choose \(T=\lceil\tau n\rceil\) for a sufficiently small fixed \(\tau>0\), and require \(h\le T/100\) by taking \(\kappa\) small. We retain only \(Z\le T\) and odd modes with \(|m|\pi/n\le\phi_*\).

Define \(b_*=|B_1|\), bounded above by a fixed \(b_{\max}\) (take 3), and the natural pole amplitude
\[
 C_{\rm pole}=\frac{x^{-D}}{n b_*^n}.
\]
The finite-root-filter nearest amplitude is \(C_{\rm near}=1/[k|1-e^{-xB_1}|^n]\), and
\[
 C_{\rm pole}/C_{\rm near}=|g(xB_1)|^n\le e^{Cnx},
 \qquad g(z)=(1-e^{-z})/z .
\tag{8}
\]
All constants below are independent of \(x,n,c\) in the small-\(x\) region.

We prove that the grouped terms removed from (6), and its constant \(1/(1-t)\), have total absolute magnitude at most
\[
 C_{\rm near}\,Y\,e^{-c n}
\tag{9}
\]
for a fixed \(c>0\), after choosing parameters in the order specified at the end. In particular no \(Y^{-1}\) loss is incurred.

### 3.1. Exact derivative bounds

At all real points along the shifts in (7), \(0\le J'\le nx\). Since \(C_q(J')\) is \(1/q!\) times the average over \(q\)-subsets of \(\{1,\dots,D\}\) of the product of \((x\ell-J')\), differentiating \(v\le q\) times yields
\[
 |C_q^{(v)}(J')|\le (nx)^{q-v}/(q-v)!,
\tag{10}
\]
and higher derivatives vanish. The averaging statement remains true after differentiating, by counting the \((q-v)\)-subsets of each \(q\)-subset; the direct termwise bound also proves (10).

For \(r=D-q\ge h\), the function \((1-Z/n)_+^r\) has locally absolutely continuous derivatives through order \(h-1\), and its order \(p\le h\) derivative has absolute value at most \((1-Z/n)_+^{r-h}\) for real shifted points \(Z'\ge Z\) with \(Z<n\) (interpret exponent zero as 1). This follows from \((r)_p/n^p\le1\) and monotonicity on the positive part. If \(Z\ge n\), the entire grouped term vanishes. Iterated fundamental theorem of calculus along the shifts (valid also when \(r=h\), using the bounded a.e. derivative at the cutoff) gives, after expanding the directional derivatives, the following bound:
\[
 |\Delta_I [C_q(J)B^q(1-Z/n)_+^r]|
 \le Y\,|B|^q (1-Z/n)_+^{r-h}
 \sum_{v=0}^{\min(h,q)}\binom hv\frac{(nx)^{q-v}}{(q-v)!}.
\tag{11}
\]
The factor \(Y\) is exact: each shift is \(y_i(\partial_Z+(x/y_i)\partial_J)\) and \(0<x/y_i\le1\). For \(h=0\) use the undifferentiated bound. If \(r<h\) we instead use the absolute sum over the \(2^h\) shifts and \(Y\ge x^h\), obtaining
\[
 |\Delta_I [C_q(J)B^q(1-Z/n)_+^r]|
 \le Y\,2^h x^{-h}|B|^q (nx)^q/q!.
\tag{12}
\]
Although this latter bound uses no cancellation, \(q>D-h\) is so large that its powers of \(x\) compensate \(x^{-h}\).

### 3.2. Summation bounds

In units of \(C_{\rm pole}\), the contribution of a single \(q\)-term at \(B=B_m\) has the multiplier
\[
 b_*^n|B|^{q-n}=b_*^q(b_*/|B|)^{n-q}.
\tag{13}
\]
In particular \(b_*/|B_m|\le1\) and \(b_*^q\le b_{\max}^q\). In (11) set \(e=q-v\). Without radial or modal gains, summing over \(q,v\) bounds the multiplier of \(Y\) by
\[
 (1+b_{\max})^h e^{nx b_{\max}}.
\tag{14}
\]
This follows from the binomial sum in \(v\) and exponential sum \(\sum_{e\ge0}(nx b_{\max})^e/e!\).

For \(q\le D/2\), \(r-h\ge n/4\) for all large \(n\), since \(h\le n/100\). Thus (11) supplies \(e^{-Z/4}\). For \(q>D/2\) with \(r\ge h\), \(e=q-v\ge n/3\). The exponential tail in (14) restricted to \(e\ge n/3\) is at most \(2(4e_{\rm E}x b_{\max})^{n/3}\) once \(x_0\) is small (use \(e!\ge(e/e_{\rm E})^e\), where \(e_{\rm E}\) is Euler's number, and the geometric ratio bound). For (12), \(q>D-h\) gives \(q\ge n/2\), \(q-h\ge n/2-1\); using \(q!\ge(q/e_{\rm E})^q\), the factor after (13) is at most \(2^h(2e_{\rm E}b_{\max})^q x^{q-h}\). Consequently all high-\(q\) sums, even after summing over at most \(2^n\) large-coordinate subsets and a polynomial in \(n\), are \(Y e^{-K n}\) for any specified fixed \(K>0\), by taking \(x_0\) sufficiently small.

To handle the infinitely many modes, fix \(C_0>b_{\max}\) so large that \((b_{\max}/C_0)^{n/3}\le e^{-4n}\). For \(|B_m|>C_0\), split the last factor in (13) into \((b_*/|B_m|)^2\) and the remaining \(n-q-2\) powers. The sum of \((b_{\max}/|B_m|)^2\) over these modes is \(O(n)\), since the imaginary parts are spaced \(2\pi/n\) and \(|B_0|\le b_{\max}\). For \(q\le D/2\) the remaining powers give \((b_{\max}/C_0)^{n/3}\) for large \(n\). Combining (14) and the at most \(2^n\) subsets proves the exponential bound for all \(|B_m|>C_0\); the high-\(q\) argument just given applies with the same summable squared factor. This is uniform even if \(k\) is superexponential.

There are only \(O(n)\) modes with \(|B_m|\le C_0\). If \(Z>T\) for a large-coordinate subset, the low-\(q\) radial gain gives
\[
 \sum_{\substack{S\subset L\\Z>T}}e^{-Z/4}
 \le e^{-T/8}\prod_{i\in L}(1+e^{-y_i/8})\le e^{-T/8+W}
\tag{15}
\]
when \(\lambda\le1/8\). For \(Z\le T\) but \(|m|\pi/n>\phi_*\), the ratio \(b_*/|B_m|\le\rho_\phi<1\) uniformly for sufficiently large \(n\) and all actual \(B_0\), because \(b_*^2=B_0^2+(\pi/n)^2\) and the other square is \(B_0^2+(m\pi/n)^2\). For \(q\le D/2\) the modal gain is at least \(\rho_\phi^{n/2}\). The number of subsets \(S\subset L\) with \(Z\le T\) is bounded by \(\sum_{j\le T}\binom nj\), since \(y_i\ge1\) on \(L\). This is at most \(\exp(n H_2(T/n))\) for \(T/n\le1/2\), by the binomial generating function, where \(H_2(a)=-a\log a-(1-a)\log(1-a)\). Choose \(\tau\) so small that this entropy is less than \(-\log\rho_\phi/8\) for all large \(n\). Then (14) costs only \(e^{O(h+nx)}\), which can be made smaller than all the fixed exponential gains, including \(e^{-T/8}\) in (15), by choosing \(x_0,\kappa\) sufficiently small. The factor \(e^{Cnx}\) in (8) is absorbed by the same choices. High \(q\) were handled independently. Finally \(1/(1-t)\le1\), so its relative amplitude divided by \(Y\) is at most \(C n b_{\max}^n x^{D-h}e^{Cnx}\), exponentially small. This proves (9).

## 4. Recovering the analytic low-mode factor from the pole expansion

For \(Z\le T\) and all shifts by \(I\) we have \(Z'\le T+h\ll n\), hence \(a=k-s>0\). The meromorphic function
\[
 f_j(z)=e^{-jz}(1-e^{-z})^{-n}
\]
has principal part at zero
\[
 \sum_{r=0}^{D}\frac{r!}{D!}e_{D-r}(1-j,\ldots,D-j)\,z^{-r-1}.
\tag{16}
\]
For integer \(0\le j\le D\), this follows by expanding the polynomial \(\prod_{\ell=1}^D(b+\ell-j)/D!\) and using the single pole at zero in (5), together with \(1/(1-e^{-z})=1/z+\) analytic. For arbitrary complex \(j\), the Laurent coefficient of \(z^{-r-1}\) is a polynomial in \(j\) of degree at most \(D-r\), by the Taylor series of \(e^{-jz}\) and \(g(z)^{-n}\). The right side coefficient has the same degree bound; agreement at the \(D+1\) integer values proves (16).

Let \(R(z,j)\) be the regular (nonnegative Laurent power) part of \(f_j\), holomorphic for \(|z|<2\pi\), entire in \(j\). Choose a fixed \(R_B\) so large that \(R_B>100 b_{\max}\), and then \(\rho>0\) very small, and \(x_0>0\) small with \(x_0 R_B\le1/2\). On the circle \(|z|=x R_B\), for \(|J|\le2\rho n\) and \(j=J/x\),
\[
 |f_j(z)|\le (xR_B)^{-n}\exp(2\rho n R_B+C n x R_B).
\tag{17}
\]
Here \(|e^{-jz}|\le e^{|J|R_B}\) and \(g\) is near 1 with \(|g(z)|^{-n}\le e^{Cn|z|}\) on \(|z|\le1/2\). Cauchy's Laurent coefficient formula bounds the regular part for \(|z|\le xR_B/2\) by twice the right side of (17).

For retained \(B=B_m\) let \(r_Z=(1-Z/n)^{-1}\), \(z=x B r_Z\), and define
\[
 F_B(Z,J)=\log r_Z-B r_Z J
        -n\log\frac{1-e^{-xB r_Z}}{1-e^{-xB}}.
\tag{18}
\]
At \(B=0\) the ratio is \(r_Z\), with analytic branches determined at \(Z=0\). This extends holomorphically to \(|Z|,|J|\le2\rho n\) and the rectangle (2) by writing the ratio as \(r_Z g(xB r_Z)/g(xB)\) and using the near-one logarithm. Its exponential is the exact finite-filter factor at the common mode \(m\):
\[
 \frac1a f_j(xB r_Z)
 =\frac{e^{F_B(Z,J)}}{k(1-e^{-xB})^n}.
\tag{19}
\]
On substituting \(z=xB r_Z\), the \(r\ge1\) terms of (16), divided by \(a\), are exactly \(x^{-D} A_B(Z,J)/(n B^n)\) when \(Z<n\). The \(r=0\) term is \(1/(nB)\) only at the empty actual subset and zero at all other actual subsets. This follows from the constant-term calculation in (3).

The function \(a^{-1}R(xB r_Z,J/x)\) is holomorphic on the polydisc just specified, treating \(a=k/r_Z\). Its magnitude in units of \(C_{\rm near}\) is at most \(C e^{-3n}\) there: use (17) and \(|1-e^{-xB_1}|\le x b_{\max}e^{Cx}\), then choose \(R_B\) large and \(\rho,x_0\) small. For a fixed retained large-coordinate subset, apply (7) to this analytic remainder. The \(h\)-fold directional derivative along shifts has bound \(Y h! (C/(\rho n))^h\) times the displayed supremum, by the multivariate Cauchy formula at each point along the shifts (take \(T+h\ll\rho n\)). For \(h\ll\rho n\), this is at most \(Y\) times the supremum. There are at most \(2^n\) subsets and \(O(n)\) retained modes, so the total grouped analytic remainder is \(C_{\rm near}Y e^{-c n}\). The omitted \(r=0\) terms have magnitude at most \(O(n)\) in total (\(|nB_m|\ge\pi\)); their relative magnitude is exponentially small by \(Y\ge x^h\), as for the constant in §3.

Combining §§3–4, we have replaced (6) by the **exact analytic low-mode model with exponentially small grouped error**:
\[
 \frac{H(t)}{(1-t)^n}
 =\sum_{\substack{m\ {\rm odd}\\|m|\pi/n\le\phi_*}}
    \frac{1}{k(1-e^{-xB_m})^n}
    \sum_{\substack{S\subset L\\ Z_S\le T}}\sum_{U\subset I}
       (-1)^{|S|+|U|} e^{F_{B_m}(Z_{S\cup U},J_{S\cup U})}
   + E,
 \quad |E|\le C_{\rm near}Y e^{-c n}.
\tag{20}
\]
All retained common modes are present in each such finite filter since \(|m|\le \phi_* n/\pi\) whereas \(a\ge k/2\ge n\). The argument did not assume the finite-filter terms themselves were differentiable across their angular endpoints.

## 5. Signed centering with singular small factors extracted

On the polydisc of (18), Cauchy estimates as in earlier §3, now in \((Z,J)\), give
\[
 F_B(0,0)=0,\quad F_Z(0,0)=1/n-Q(xB),\quad F_J(0,0)=-B,
 \quad \|\operatorname{Hess}F_B\|\le K/n,
 \qquad Q(z)=z/(e^z-1).
\tag{21}
\]
Indeed \(F_B/n\) is a bounded analytic function of \(Z/n,J/n\) and \(B\), with \(x\in(0,x_0]\); differentiation on a slightly smaller fixed polydisc gives (21).

The gradient at the origin gives the individual weights
\[
 \left|\exp((1/n-Q(xB))y_i-Bx)\right|\le e^{-4\beta y_i}
\tag{22}
\]
for an absolute \(\beta>0\), uniformly on (2). For real \(B=t<0\), we have
\(-xt=(1-e^{xt})Q(xt)\le(2x/3)Q(xt)\le(2y_i/3)Q(xt)\).
For \(t\ge0\) the cardinality term is favorable. On the fixed compact real range \(Q(xt)>0\) with fixed minimum; by shrinking \(\phi_*\), \(\Re Q(xB)\ge(5/6)Q(x\Re B)\) uniformly. Taking \(n\) large proves (22).

Let \(\Lambda=\max(1,W)\). For a center \((\sigma,\eta)\) of max norm \(\le C_1\Lambda\), put \(A=F_Z(\sigma,\eta)\), \(D_1=F_J(\sigma,\eta)\), \(q_i=\exp(Ay_i+D_1 x)\), \(v_i=(y_i,x)\). The Hessian bound and \(x\le y_i\) preserve (22) with \(2\beta\) replacing \(4\beta\) if \(\kappa\) is small. For a sufficiently small fixed \(r_w>0\), \(|q_i e^{v_i\cdot w}|\le e^{-\beta y_i}\) whenever \(\|w\|_\infty\le r_w\). For \(p=1,2\) and these \(w\),
\[
 \sum_i \frac{y_i^p|q_i e^{v_i\cdot w}|}
 {(1-|q_i e^{v_i\cdot w}|)^p}\le C_p W,
\tag{23}
\]
taking \(\lambda\le\beta/2\). For \(y_i\le1\), \(1-e^{-\beta y_i}\ge c y_i\), canceling the power in the numerator; for \(y_i\ge1\) the exponential dominates any fixed polynomial. Also \(\sum |q_i|e^{r_w y_i}\le C W\).

The signed-center map
\(\Phi_B=-\sum_i v_i q_i/(1-q_i)\)
has norm \(O(W)\) by (23) and Jacobian norm \(O(W/n)\) by differentiating and (21),(23). Choose \(C_1\) large and \(\kappa\) small, giving a contraction of the closed center ball with constant at most \(1/2\), contained in the analytic domain. Its unique fixed point \((\sigma_B,\eta_B)\) is holomorphic by uniform iteration from zero, and real for real \(B\).

At the fixed point define
\[
 \mathcal L_B=
 F_B(\sigma,\eta)-A\sigma-D_1\eta
 +\sum_{i\in I}\log\frac{1-q_i}{y_i}
 +\sum_{i\in L}\log(1-q_i),\qquad
 P_B=Y e^{\mathcal L_B}.
\tag{24}
\]
All logs are principal logs, holomorphic because \(|q_i|<1\). For \(i\in I\), \(|1-q_i|\ge c y_i\); also \(|1-q_i|\le C y_i\) since \(|Ay_i+D_1 x|\le C y_i\) by bounded gradients. Thus \(|\log((1-q_i)/y_i)|\le C\) uniformly, including as \(y_i\to0\). For \(i\in L\), \(|\log(1-q_i)|\le C e^{-\lambda y_i}\). By Taylor back to zero in (21) the first three terms are \(O(\Lambda^2/n)\). As \(h\le e^\lambda W\), we have
\[
 |\mathcal L_B|\le K_1\Lambda,\qquad P_{B_0}>0,\quad
 P_{B_0}\ge Y e^{-K_1\Lambda},
 \qquad |\mathcal L'_B|+|\mathcal L''_B|\le K_2\Lambda
\tag{25}
\]
on the actual phase segments, the derivative bound by the fixed margins of (2) and Cauchy. Extracting \(Y\) removes all logarithmic singularities.

## 6. Relative Taylor resummation after grouping

Define
\[
 G(w)=\exp(F_B((\sigma,\eta)+w)-F_B(\sigma,\eta)-A w_1-D_1 w_2).
\]
It has constant 1 and zero linear coefficients; on a polydisc of radius \(r\le\rho n/2\), \(|G|\le e^{K r^2/n}\). Let \(P_T^{\rm Tay}\) be its Taylor polynomial through total degree \(T\). By Cauchy at degree-dependent radii \(\sqrt{d n/K}\), a coefficient of total degree \(d\le T\) has magnitude at most \((C/\sqrt{dn})^d\), taking \(\tau\) small.

The normalized signed-moment generating function is
\[
 V(w)=e^{-(\sigma,\eta)\cdot w}
       \prod_i\frac{1-q_i e^{v_i\cdot w}}{1-q_i}.
\]
Its logarithm has zero linear term by the fixed-point identity and Hessian \(O(\Lambda)\) on radius \(r_w\) by (23). Cauchy at \(\min(r_w,\sqrt{d/(K\Lambda)})\) gives total-degree-\(d\) mixed derivative bounds \([C(\sqrt{\Lambda d}+d)]^d\) (use the factorial bound \(p!q!\le d^d\)). Thus summing \(P_T^{\rm Tay}\) over all subsets with normalized signed weights \(\prod(-q_i)\) and centered arguments gives \(1+e\) with
\[
 |e|\le\sum_{d=1}^T(d+1)
       [C(\sqrt{\Lambda/n}+\sqrt{T/n})]^d\le1/100.
\tag{26}
\]
The last step chooses \(\tau\) small then \(\kappa\) smaller. This argument is algebraic on the finite product; none of the signed factors is treated as a positive probability distribution.

The following elementary analytic grouping bound permits use of (26) without a \(Y^{-1}\) loss. For \(i\in I\) set
\[
 \mathcal D_i=\frac{1-q_i\mathcal T_i}{1-q_i}
 =1-\frac{q_i}{1-q_i}\int_0^1
     (v_i\cdot\nabla)\mathcal T_{t v_i}\,dt,
\tag{27}
\]
acting on analytic functions of two coordinates (the displayed formula is the fundamental theorem of calculus along the shift). By (22)–(23), \(|q_i|y_i/|1-q_i|\le C\) individually. Suppose an analytic function has supremum \(S\) on the union of polydiscs of radius \(r'\) about all intermediate shift points, starting from the argument in question. Expanding (27), a term with \(p\) derivatives is bounded by \(S p!(C/r')^p\), by Cauchy's formula and \(\|v_i/y_i\|_\infty\le1\). There are \(\binom hp\) choices. Therefore
\[
 \left|\prod_{i\in I}\mathcal D_i f\right|
 \le S\sum_{p=0}^h(h C/r')^p\le2S
 \quad\text{if }h C/r'\le1/2.
\tag{28}
\]
This bound applies equally to complex \(q_i\). It accounts for the complete signed sum over the tiny coordinates, divided by their exact product \(\prod_{I}(1-q_i)\).

Use a Cauchy radius \(R=\tau^{3/4}n\) for the Taylor coefficients of \(G\), so each total-degree-\(d\) coefficient is at most \(e^{KR^2/n}R^{-d}\). In (28) take \(r'=R/100\). For \(S\subset L\) with \(Z_S\le T\), all centered shifted arguments including the \(r'\)-neighborhood have norm at most \(2T+R/100\) for large \(n\) and small \(\kappa\) (both coordinates of the shifts are at most \(h\), center norm at most \(T/100\)). Taking \(\tau\) small makes the ratio to \(R\) less than \(e^{-3}\) and \(KR^2/n<\min(1,r_w)T/100\). The absolute Taylor remainder there is \(\le e^{-2T}\), summing the geometric series with \(d+1\) coefficients. By (28) its grouped relative remainder is at most \(2e^{-2T}\). Summing the absolute weights of the large-coordinate subsets divided by \(\prod_{i\in L}|1-q_i|\) costs at most \(e^{C W}\), since \(y_i\ge1\) for \(i\in L\). This error is exponentially small relative to the full product.

For \(S\subset L\) with \(Z_S>T\), apply (28) to \(P_T^{\rm Tay}\) rather than to \(G\). On the same shift-neighborhood the norm of the arguments is at most \(2Z_S+R/100\); hence
\[
 |P_T^{\rm Tay}|\le e^{KR^2/n}(T+1)^2
    \max(1,(2Z_S/R+1/100)^T)
 \le e^{KR^2/n}(T+1)^2 e^{r_w Z_S/2},
\]
using \(\max(1,2Z_S/R+1/100)\le1+2Z_S/R\) and \(2T/R\le r_w/2\). The grouped bound (28), the absolute large-coordinate weight tail and an extra \(e^{-r_w T/2}\) give total error at most
\[
 2e^{KR^2/n}(T+1)^2 e^{-r_w T/2}
 \frac{\prod_{i\in L}(1+|q_i|e^{r_w y_i})}
      {\prod_{i\in L}|1-q_i|}
 \le e^{-r_w T/3},
\]
for small fixed \(\tau\), much smaller \(\kappa\), and large \(n\), by (23). In particular \(h C/r'\le1/2\) in both uses of (28). This extends the polynomial sum to all subsets with no singular product loss.

Multiply (26) and these relative errors by the exact prefactor in (24). For every retained complex \(B\), the signed sum in (20) equals
\[
 P_B(1+\epsilon_B),\qquad |\epsilon_B|\le1/50.
\tag{29}
\]
The identity used here is \(e^{F_B(Z,J)}=e^{F_B(\sigma,\eta)-A\sigma-D_1\eta}G((Z,J)-(\sigma,\eta))\prod_{i\in S\cup U}q_i\). Equations (27)–(28) were used only for the remainder and extension tails; the normalized Taylor moments in (26) already sum exactly over all coordinates.

## 7. Angular sign recovery

For real \(B_0=-\log u/x\), Taylor and (25) give
\[
 \mathcal L_{B_m}=\mathcal L_{B_0}-i(m\pi/n)\mathcal L'_{B_0}
                  +O(\Lambda(m\pi/n)^2)
\tag{30}
\]
on retained modes. Use the original finite-filter angular masses from earlier §2:
\[
 v=\min(u,1/u),\quad D_0=|1-v e^{i\theta}|,\quad
 p_m=\frac{\mu_m}{k B_k(n)}
 \left(\frac{D_0}{|1-v e^{im\theta}|}\right)^n
\]
for positive odd \(m\le k\), with \(\mu_m=2\) except \(\mu_k=1\) at odd \(k\). They sum to 1. The earlier uniform half-power estimate and coherence (earlier (6)–(7)) apply since \(v\ge v_0>0\) by (1). In addition \(D_0\le Cx\) by (1) and \(\theta=\pi x/n\). Thus with \(t_*=kD_0/\sqrt{nv}\), \(t_+=\max(1,t_*)\), one has \(t_+\le C\sqrt n\).

For completeness, on \(a=(m-1)/2\le t_*\sqrt n\), the squared-distance cosine inequality bounds relative mode amplitude by \(\exp(-4a^2/(9t_*^2))\). Grouping \(a\) into intervals of length \(t_+\) and using \(k B_k(n)\ge c(1+t_*)\) shows that the normalized quadratic error in (30), restricted to retained modes, is at most
\[
 C\sum_{j\ge0}e^{-4j^2/9}(e^{\zeta(j+1)^2}-1),
 \qquad \zeta=C'\Lambda(\pi/n)^2 t_+^2\le C''\Lambda/n .
\]
This can be made \(\le1/100\) by small \(\kappa\), by dominated convergence. For \(a>t_*\sqrt n\), the relative amplitude is \(\le9^{-n/2}\); half-power transfer bounds the total mass by \(C9^{-n/4}\). On the retained modes multiply this by at most \(e^{C\Lambda\phi_*^2}\), still exponentially small. We do not apply the growing quadratic exponential to unretained modes. Those modes have total base mass \(O(e^{-c_\phi n})\): their squared-distance gap is \(\ge c x^2\) while \(D_0^2\le C x^2\), then use half-power transfer.

Divide (20) by the positive normalization \(N=(1-t)^n |1-u e^{i\theta}|^{-n} B_k(n)\), at least \((1-t)^n 2C_{\rm near}\). Pair conjugates in (29), insert (30), use the preceding quadratic bound and (25). The grouped absolute error divided by \(P_{B_0}\) is \(O(e^{-cn+K_1\Lambda})=o(1)\). We obtain
\[
 \frac{H(-u^k)}{N}
 =P_{B_0}\left[\sum_m p_m
   \cos\left(n\varphi_m(u)-\frac{m\pi}{n}\mathcal L'_{B_0}\right)
   +\mathcal E\right],\qquad |\mathcal E|<1/5,
\tag{31}
\]
uniformly on (1). The sum may include all positive original odd modes since the unretained mass is exponentially small. Here \(\varphi_m=-\arg(1-u e^{im\theta})\) on its continuous branch, and \(\mathcal L'_{B_0}\) is real.

The corrected nearest phase
\[
 \Psi(u)=n\varphi_1(u)-(\pi/n)\mathcal L'_{-\log(u)/x}
\]
is continuous on every bracket, and its correction has magnitude at most \(K_2\pi\Lambda/n<\pi/8\) by (25). For \(1\le l\le d-1\) the two bracket ends have uncorrected phase \((l\pm1/4)\pi\). Thus there is an intermediate sample \(u_l\) with \(\Psi(u_l)=l\pi\). The brackets are disjoint and ordered. For each odd \(m\),
\[
 (-1)^l\cos\left(n\varphi_m(u_l)-(m\pi/n)\mathcal L'_{B_0}\right)
 =\cos(n(\varphi_m(u_l)-m\varphi_1(u_l))).
\]
The weighted mean of the right side is \(1-o(1)\) by the earlier coherence lemma, uniform in \(k\ge2n\). Since \(P_{B_0}>0\), (31) supplies strict alternating signs. With \(H(0)=1\) and the eventual sign at negative infinity, these signs give \(d\) distinct negative real roots; the degree is exhausted. This proves Theorem C in the small-\(x\) region, and hence in all \(0<x\le M\).

## 8. Uniform choice of constants and status

The order of choices is noncircular. First choose \(\phi_*,\beta,\lambda,r_w\) as in (2),(21)–(23), with \(\lambda\le1/8\) and \(\lambda\le\beta/2\). The bounds (21) hold on some fixed polydisc fraction; all constants there can be taken uniformly for \(0<x\le1/2\) after shrinking the polydisc. Choose \(C_0,R_B\) large as in §§3–4, then shrink \(\rho\) to secure (17)–(20). Choose \(\tau\) sufficiently small compared with these constants, the angular gain and entropy, and the Taylor moment and remainder requirements. Next shrink \(x_0\) to satisfy all the exponential smallness bounds in §§3–4 including the \(O(nx)\) losses compared with \(\tau n\). Finally choose \(\kappa\) sufficiently small compared with \(\tau,\rho,\phi_*,\beta\) and all fixed constants, including the relative exponent \(K_1\Lambda\) in (25). All estimates hold for sufficiently large \(n\), with no dependence on \(k,c\) except the stated hypotheses. For \(x\ge x_0\) use earlier Theorem B as explained in §1.

The proof is analytic and author-level, not a Lean formalization of the full theorem. The earlier [Lean checks](../sims/PrismSparse22.lean) cover the discrete degree/filter ingredients and TP2 endpoint of the compact-ratio branch. The new exact pole expansion and finite-difference estimates are independently reviewable in §§2–6. The standard-library [exact rational test](../sims/prism_pole_grouping22.py) checks 231 Laurent principal-part identities (including noninteger j), 1278 derivative-branch and 1314 absolute-branch grouped coefficient inequalities across 800 deterministic profiles (251 crossing the cutoff), and 1011 Ehrhart polynomial identities. These are finite algebra sanity checks, not a proof of the analytic bounds. The prior bounded priority search in the earlier manuscript found no scaled sparse-capacity threshold; the stronger no-minimum statement still requires scoped priority assessment.

This closes the tiny-capacity obstruction under (C), and removes the remaining lower bound on \(n/k\) in the sparse region. It does not settle dense scaled small capacities (e.g. all \(y_i\) bounded at a central slice). For sufficiently large fixed \(M\), the earlier independently reviewed A6 linear theorem covers all large \(k\) with \(x>M\), irrespective of (C). The unrestricted original remains open; no original-problem count increment. Independent review is requested.
