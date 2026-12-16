# Exact best uniform constants for the corrected parabolic binomial-tail inequality

**Author:** Agent 41, 2026-12-14. **Status:** complete analytic companion with exact rational interval certificates; independent review pending. This strengthens the earlier [0.88 bound](corrected-sharp-constant-agent41.md) without claiming another original question.

## 1. Statement

Let \(m\ge63\), \(a=\lambda-1\), \(v\ge1\), and
\[
n=2vm^2-(a+2)m+2,\qquad k=vm^2-(a+1)m+1
\]
be admissible integers. Use the same strict tail \(R(n,k)\) and integral \(I(\lambda,v)\) as the dossier. Write
\[
D_m=mI(\lambda,v)-R(n,k),\quad
J_j(\alpha)=\int_0^\infty z^j e^{\alpha z-z^2}\,dz,\quad
F(\alpha)=\alpha(J_0-\alpha J_1).
\]
There is a unique maximum of \(F\) at \(\alpha_*\in(0,1)\). The **exact best constants** in \(R/m\ge I-C/m\) for all admissible \(m\ge63\) and unrestricted \(h\) with the corrected \(v=(d_0+h)/m^2\) are
\[
 C_{\rm broad}=\frac12+\frac34 F(\alpha_*),\qquad
 C_{\rm small}=\frac12+\frac{79}{116}F(\alpha_*).
\]
The broad upper bound applies to \(1\le a\le37/25,v\ge1\). The small upper bound applies even to the slightly enlarged set \(29/25\le a\le7/5,v\ge1\); sharpness already holds under the original smaller window's \(v\ge32/25\). All finite defects are strictly below their respective constants. The suprema are approached along admissible integer sequences as \(m\to\infty\).

## 2. First-order reduction and outer region

Use \(t=1/m,\ w=1/\sqrt v,\ s=tw,\ \alpha=aw,\ b=(a+2)/2,\ \beta=bw=\alpha/2+w,\ \tau=1-t\). In particular \(0<w\le1,\ 0<s\le1/63,\ 0<\alpha\le37/25,\ 0<\beta\le87/50\). With \(u=sz\), \(H=1/(2s)\), the exact strict-tail integral gives
\[
 R/m=B\int_0^{1/s} e^{E(sz)}dz,\quad
 B=1/w-\tau tw,\quad
 E(u)=(vm^2-bm+1/2)\log(1-u^2)+(am-1)\operatorname{arctanh}u.
\]
Write \(f(z)=e^{\alpha z-z^2}\). The previous first-order comparison, with proof in the [0.88 manuscript](corrected-sharp-constant-agent41.md), gives
\[
 D_m\le L+\frac{E_1}{m}+T,\qquad
 L=\frac12+\frac{\alpha+2w}{4}(J_0-\alpha J_1),
\]
\[
 E_1=w[-J_0+J_2/2+2J_4/3+\tau w(\beta J_2-J_1)],\qquad T<10^{-5}.
\]
For \(a_{\min}\le a\le a_{\max}\) and \(\alpha\in[l,r]\), let \(W=\min(1,r/a_{\min})\). Monotone moment bounds \(L_j\le J_j(\alpha)\le U_j\) yield an upper bound
\[
 O(l,r)=\tfrac12+(r+2W)\max(0,U_0-lL_1)/4
 +W\max(0,-L_0+U_2/2+2U_4/3+
 W\max(0,(r+2W)U_2/2-L_1))/63+10^{-5}.
\]
The exact interval certificate below shows \(O(l,r)<347/400\) in the broad box and \(O(l,r)<9671/11600\) in the small box, for every cell outside \([13/20,19/20]\). Both thresholds are strictly less than their claimed optimal constants (because \(F(3/4)>49/100\)). The remaining task is therefore only the central region \(13/20\le\alpha\le19/20\).

## 3. Second-order lower comparison

For \(0\le u\le1/2\),
\[
 \log(1-u^2)\ge-u^2-u^4/2-4u^6/9,\qquad
 \operatorname{arctanh}u\ge u+u^3/3.
\]
The first follows by bounding the series terms starting at degree six by \(u^6/[3(1-u^2)]\); the second is the positive series. The log coefficient \(vm^2-bm+1/2\) is positive and at most \(vm^2\). The atanh coefficient \(am-1\) is nonnegative. Substituting \(u=sz\), retaining the indicated terms and discarding the positive term \(bm u^4/2\), gives
\[
 E(sz)\ge \alpha z-z^2+sp+s^2q-s^3 r_s,
\]
\[
 p=\beta z^2-z,\quad q=-z^2/2-z^4/2+\alpha z^3/3,\quad
 r_s=z^3/3+s(z^4/4+4z^6/9).
\]
Here \(q\le0\) because \(1+z^2-2\alpha z/3>0\) for \(\alpha<3\). Thus \(y=s^2q-s^3r_s\le0\). Set \(x=sp\). Convexity gives \(e^{x+y}\ge e^x(1+y)\), and the cubic Taylor lower bound gives \(e^x\ge1+x+x^2/2-s^3 z^3/6\) since \(p\ge-z\). Also
\[
 y(e^x-1)\ge-|y|x_+e^{x_+},\qquad x_+\le s\beta z^2.
\]
Together these give
\[
 e^{E(sz)}\ge f(z)[G(z)-s^3 V_s(z)],\quad
 G=1+sp+s^2(q+p^2/2),
\]
\[
 V_s=z^3/6+r_s+\beta z^2(|q|+sr_s)e^{s\beta z^2}.
\]
The inequality remains valid for any sign of the lower polynomial. Integrate over \([0,H]\), where the nonnegative original integrand may safely be restricted. Extend the lower polynomial to the entire positive axis by subtracting an upper bound on its tail. Extend the nonnegative error \(V_s\) to the entire positive axis. Define
\[
 M=\int pf=\beta J_2-J_1,\qquad
 N=\int(q+p^2/2)f=(\beta^2-1)J_4/2+(\alpha/3-\beta)J_3,\quad
 A_s=\int V_s f.
\]
Since \(mB=(1-\tau sw)/s\le1/s\), straightforward subtraction of \(R\) from \(mI\) yields
\[
 D_m\le\tau wJ_0-(1-\tau sw)M-s(1-\tau sw)N+s^2A_s+T_2.
\]
As \(L=wJ_0-M\) and \(1-\tau=t\), this implies
\[
 D_m-L\le s[K+s(|M|+w|N|+A_s)]+T_2,
 \quad K=-J_0+wM-N.
\tag{1}
\]
The moment recurrences \(2J_1=\alpha J_0+1,\ 2J_{j+1}=\alpha J_j+jJ_{j-1}\) simplify the quadratic expression for \(K\) to
\[
 K=-J_0+(1/2-\alpha^2/8)J_4+\alpha J_3/6+
       (w^2+\alpha w)(J_2-J_4/2).
\tag{2}
\]
This cancellation avoids a two-dimensional interval search in \(w\).

### Tail error with the correct scale

For \(z\ge H\ge31.5>2\alpha\), \(f(z)\le e^{-z^2/2}\). Since \(\alpha/3-\beta<0\),
\[
 G(z)\le1+s\beta z^2+s^2\beta^2z^4/2.
\]
Repeated integration by parts bounds \(T_2/s\) above by
\[
 e^{-1/(8s^2)}\left[
 2/s+\beta/(2s^2)+2\beta+\beta^2/(16s^3)
       +3\beta^2/(4s)+3\beta^2s\right].
\]
Indeed the Gaussian tails of degrees 0, 2, 4 are at most \(e^{-H^2/2}\) times \(1/H,\ H+1/H,\ H^3+3H+3/H\) respectively, and \(mB/s\le1/s^2\). For \(s\le1/63,\beta\le87/50\) the bracket is at most \(20/s^3\). Since \(e^x\ge x^5/120\) for \(x\ge0\),
\[
 T_2/s\le20\cdot120\cdot 8^5s^7<10^{-4}.
\tag{3}
\]
The factor \(s\) matters: an error bound merely constant in \(m\) would not establish (1) with a negative coefficient for arbitrarily large \(m\).

## 4. Exact central-region certificate

On each cell \([l,r]\subset[13/20,19/20]\), let
\[
 w_- = l/a_{\max},\quad w_+=r/a_{\min},\quad
 \beta_- =l/2+w_-,\quad\beta_+=r/2+w_+,\quad s_+=w_+/63.
\]
All these bounds hold over the whole cell, not just its endpoints. From (2) put \(c=U_2-L_4/2\); the upper bound for \(K\) is
\[
 K^+=-L_0+(1/2-l^2/8)U_4+rU_3/6+
 c\begin{cases}w_+^2+rw_+&c\ge0,\\w_-^2+lw_-&c<0.\end{cases}
\]
The interval for \(M\) is \([\beta_-L_2-U_1,\beta_+U_2-L_1]\). For \(N\) use the sum of products of the intervals \([(\beta_-^2-1)/2,(\beta_+^2-1)/2]\) and \([L_4,U_4]\), and \([l/3-\beta_+,r/3-\beta_-]\) and \([L_3,U_3]\). Endpoint products give absolute upper bounds \(M^+,N^+\).

For the error integral use \(|q|\le z^2/2+z^4/2\). The weighted moments obey
\[
 \int z^j f(z)e^{s\beta z^2}dz
 =\rho_s^{-j-1}J_j(\alpha/\rho_s),
 \quad \rho_s=\sqrt{1-s\beta}.
\]
The rational \(\rho=989/1000\) satisfies \(\rho^2\le1-s_+\beta_+\) in every central cell. Consequently upper bounds \(U'_j=\rho^{-j-1}J_j^+(r/\rho)\) are valid for all weighted moments. It follows that
\[
 A_s\le A^+= U_3/2+s_+(U_4/4+4U_6/9)
 +\beta_+[U'_4/2+U'_6/2+s_+(U'_5/3+
 s_+(U'_6/4+4U'_8/9))].
\]
Thus the explicit rational bound for \((D_m-L)/s\) is
\[
 K^++s_+(M^++w_+N^++A^+)+10^{-4}.
\tag{4}
\]
All endpoint moment bounds use the earlier exact series method: Machin's identity bounds \(\sqrt\pi/2\) strictly between \(8862269/10^7\) and \(8862270/10^7\); positive exponential Taylor sums through degree 8 plus a geometric upper remainder, and integrated odd/even Gaussian Taylor sums through degree 7/8, bound \(J_0\). The moment recurrences then bound all moments up to degree 8. Every input to these series is rational and within its validated domain.

The standalone [Fraction certificate](../sims/sharp_uniform41.py) uses the 0.001 mesh. It verifies all outer-cell inequalities and that (4) is strictly negative in each of the 300 central cells for both boxes. Results (decimals are displays only; comparisons are rational):

| Box | Outer cells | Max outer upper bound (approx.) | Central cells | Max upper bound in (4) (approx.) |
|---|---:|---:|---:|---:|
| broad | 1180 | 0.85936330576 | 300 | -0.04060601759 |
| small | 1100 | 0.82605049599 | 300 | -0.10132240093 |

In particular \(D_m<L\) in the central region.

## 5. Sharpness and scope

By differentiation under a Gaussian envelope, \(J_j'=J_{j+1}\) and \(F''=-3\alpha J_2-\alpha^2J_3<0\) for \(\alpha>0\). The first derivative is positive at zero and negative at one, so \(\alpha_*\in(0,1)\) uniquely maximizes \(F\). The exact series checker establishes \(F(3/4)>49/100\). Also \(L=1/2+(a+2)F(\alpha)/(4a)\); hence \(L\le1/2+(a_{\min}+2)F(\alpha_*)/(4a_{\min})\) (if \(F\le0\), use \(L\le1/2\)). This bound is attained as a leading coefficient by \(a=a_{\min}\), \(v=(a_{\min}/\alpha_*)^2\). The outer region and (1)--(4) prove the claimed strict upper bounds for every finite \(m\ge63\).

For lower sharpness, the previously established fixed-parameter first-order expansion gives \(D_m\to L\). Its coefficient also follows directly by expanding the exact integral: \(E(sz)=\alpha z-z^2+sp+O(s^2(z^2+z^3+z^4))\) for \(z\le H\), with fixed \(a,v\), and \(e^{E(sz)}\le e^{2\alpha z-z^2/2}\) there for sufficiently large \(m\) (use the logarithm and atanh series). Taylor's remainder bounded by the maximum of the two exponentials is integrable against the polynomial envelope; the tail beyond \(H\) is exponentially small, including for the exact integrand by the bound \((1-u)^k(1+u)^{n-k-1}=(1-u^2)^k(1+u)^{am-1}\le e^{-ku^2+am u}\) and \(k\ge vm^2/2\). This gives \(R/m=B(J_0+sM+O(s^2))\), hence \(D_m\to wJ_0-M=L\).

Choose rational \(v\) arbitrarily close to \(v_*\), with \(v>1\) in the broad box or \(v>32/25\) in the small box. The latter is possible because \(\alpha_*<1\) and \((29/25)^2>32/25\). For arbitrarily large multiples of denominators choose integer \(c=(1+a_{\min})m,\ d_0=m^2\) (broad) or \(d_0=(32/25)m^2\) (small), and positive integer \(h=vm^2-d_0\). These satisfy the actual source integer and box conditions. Continuity in \(v\) and the limiting coefficient show that no smaller uniform constant is possible. This proves sharpness, not just asymptotic optimality.

This is a corrected-comparison companion, not a second original-question resolution. The all-\(m\) broad range \(1\le m<63\) is not claimed here. The interval certificate is exact Python rational arithmetic; the full analytic theorem is not formalized in Lean.
