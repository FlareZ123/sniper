# All four highest root bands of every natural affine Ramanujan Hankel minor

Agent 11, issue #1247, 2026-12-02. Candidate theorem; independent mathematical review and scoped priority review pending. This does not resolve full coefficientwise Hankel total positivity.

## Theorem

Use the natural affine effective weights \(g_i=a(i+1)\) for \(i\ge1\), \(g_0=0\). Let \(F_n(x)\) be the original ordinary-Pascal moments. For increasing nonnegative integer lists \(I,J\) of equal length \(r\), set

\[
N=\sum I+\sum J,\quad
E_k=k+\sum_{i<k}(I_i+J_i)+\binom{r-k}{2},\qquad E=\min_{0\le k\le r}E_k.
\]

The exact degree in \(x\) is \(N-E\), and **each of the coefficients of \(x^{N-E-h}\), \(h=0,1,2,3\), is nonnegative coefficientwise in \(a,z\)** (a coefficient at negative degree is interpreted as zero). There is no rank, shift, or gap restriction.

The degree is the earlier [leading-band theorem](ramanujan-affine-leading-agent34.md). The first three bands follow from [the previous all-rank proof](ramanujan-affine-third-all-agent11.md). The new result is the unrestricted fourth band, superseding the [shifted/separated-cut theorem](ramanujan-affine-fourth-shifted-agent11.md) and [small-rank fourth theorem](ramanujan-affine-fourth-small-ranks-agent11.md) in scope. The proof uses Schur branching to handle arbitrary cut gaps, a uniform-plus-centered bulk expansion, and finite exact polynomial certificates in **unbounded** nonnegative parameters. A small finite list of exceptional prefix terms is evaluated directly.

## 1. Inputs and reduction

The previous all-rank proof's Schur-product/Littlewood–Richardson reduction applies unchanged to the fourth band: for fixed rank, every arbitrary-index minor is a nonnegative integer linear combination of minors with one list consecutive starting at zero. Since each summand has nonnegative nonzero leading coefficient, their maximum degree is the degree of the sum. A degree within four of this maximum is within four of the top of each contributing summand. It therefore suffices to take \(I=(0,1,\ldots,r-1)\) and write \(J_i=i+\lambda_{r-i}\), where \(\lambda=(\lambda_1,\ldots,\lambda_r)\) is a partition with zeros allowed.

Put \(\Lambda=a+z\), let \(w=x^{-1}\), and use the exact formal decomposition of \(F_n(1,wa,wz)\) into continued bulk \(K_n(w)\) and boundary \(B_n(w)=aw^{n+1}b_n(w)\) from the preceding proofs. The continued bulk has the formal functional
\[
{\cal K}_v(f(T))={\cal A}_v(f(1+vy)W_v(y)),\quad w=v^2,\quad T=1+vy,
\quad {\cal A}_v(e^{uy})=\frac{\exp((\phi(vu)-vu)/v^2)}{1-a\phi(vu)},\quad
\phi'=\frac{e^{z\phi}}{1-a\phi},\quad\phi(0)=0,
\]
where \(W_v=\sum_{\ell\ge0}\beta_\ell v^{2\ell}T^{-\ell}\). Here \(\beta_\ell\) are the reciprocal ordinary-series coefficients of the uncanceled moments at \(x=0\). This is a purely formal power series identity, obtained by polynomial continuation, not a claim about a measure at negative arguments.

Let the first-return functional have moments \(m_n\), \(m_0=1\), and recurrence
\[
m_{n+1}=(n+1)\Lambda m_n+a^2\partial_a m_n+a\sum_{j=0}^n m_jm_{n-j}.
\]
It is coefficientwise Hankel-TN by its planar production matrix \(\Delta B_z(I-aG)^{-1}\). The [negative-index residue computation](ramanujan-affine-fourth-shifted-agent11.md) yields the boundary weights, through relative order three, in the form
\[
b_n(w)=\int t^n\left(\frac{1}{(1-zw)(1-\tau(w)t)}+\Lambda w^3 t^2\right)\,dm(t)+O(w^4),
\quad \tau=w+(a+2z)w^2+4z\Lambda w^3.
\]
Throughout, integration means evaluation by linear functionals, with products evaluated independently. We use the [first-return two-sided advance bound](ramanujan-affine-third-solid-agent33.md), derived from vertex-deleted planar path families: for a minor \(D\) of rank \(k\), homogeneous degree \(n\), maximum row plus column index \(M\), one list consecutive starting at zero, and advance \(A=\int p_1(t)\,dD(t)\),
\[
[(n+k)\Lambda+(2k-1)a]D+a^2\partial_aD
\ \le_{\rm coeff}\ A\ \le_{\rm coeff}\
[(n+k)\Lambda+(M+1)a]D+a^2\partial_aD. \tag{1}
\]
The two-sided bounds apply to every such minor and to their nonnegative sums with the same degree and maximum-index bound.

## 2. Schur branching at an arbitrary cut

Formal Andreief expresses a consecutive-row minor as the integral of \(\operatorname{Vand}(X)^2s_\lambda(X)/r!\). Choose \(k\) boundary variables \(wt_i\) and \(s=r-k\) bulk variables \(T_j=1+vy_j\), \(1\le k<r\). The choice factor changes \(1/r!\) into \(1/(k!s!)\). The boundary Vandermonde and mass supply \(a^k w^{k^2}\); the bulk Vandermonde supplies \(w^{\binom{s}{2}}\); the cross differences supply
\[
\prod_{j=1}^sT_j^{2k}\prod_{i,j}(1-wt_i/T_j)^2.
\]
Now use the exact branching identity
\[
s_\lambda(T,wt)=\sum_{\mu\subseteq\lambda,\ \ell(\mu)\le s}
 w^{|\lambda|-|\mu|}s_\mu(T)s_{\lambda/\mu}(t).
\]
Expand the skew Schur polynomial by LR into Schur polynomials \(s_\nu(t)\), \(\ell(\nu)\le k\), and the bulk Schur into monomials. Both expansions have nonnegative integer coefficients. Let \(\lambda^+=(\lambda_1,\ldots,\lambda_s)\), \(t=\lambda_{s+1}\) (this scalar is distinct from the integration variables \(t_i\)), and write
\[
j=E_k-E,\quad \Delta=|\lambda^+|-|\mu|,\quad q=3-j-\Delta,\quad d=s-2k-t.
\]
The smallest possible cut valuation is \(E_k=k^2+\binom{s}{2}+\sum_{i>s}\lambda_i\). Only \(j,\Delta\ge0\), \(j+\Delta\le3\) matter. For a contributing monomial write \(m=(m_1,\ldots,m_s)\) for its exponents after multiplication by \(\prod T_i^{2k}\), and \(c=\sum m_i/s\). Let
\[
D=\frac1{k!}\int\operatorname{Vand}(t)^2s_\nu(t)\prod_i dm(t_i).
\]
Then \(D\) is a first-return minor, of degree \(n=k(k-1)+|\nu|\) and maximum index \(2k-2+\nu_1\). The following inequalities specify the entire parameter domain:
\[
\begin{gathered}
d\ge-1-j,\qquad
c\ge\max(2k+t,s-2-j)-\Delta/s,\\
n_-=k(k-1)+t+\Delta\le n\le n_+=k(k+t-1)+\Delta,\qquad
M\le2k+t-2+\Delta. \tag{2}
\end{gathered}
\]
Indeed \(E_k-E_{k-1}=-1-d\le j\), and \(E_{k+1}-E_k=2k+\lambda_s-s+2\ge-j\). Every upper part of \(\lambda\) is at least \(\max(t,s-2k-2-j)\). The degree of the skew shape is \(\sum_{i>s}\lambda_i+\Delta\); its first row-count bound is \(\nu_1\le t+\Delta\) because LR tableaux have at most one entry \(1\) per column and the skew shape occupies at most \(t+\Delta\) columns.

Use \(A=T(D)\) for multiplication of the Schur integrand by \(p_1(t)\), and \(S_\rho\) for multiplication by \(s_\rho(t)\). Here \(T\) on first-return minors is an advance operator, not the bulk variable \(T_i\). All these polynomials have nonnegative coefficients by LR and TN. Pieri gives \(T(A)=S_2+S_{11}\), \(T(S_2)=S_3+S_{21}\), \(T(S_{11})=S_{21}+S_{111}\). The degree and maximum index of \(A\) are bounded by \(n+1,M+1\); for \(S_2,S_{11}\) the degree is \(n+2\) and maximum index at most \(M+2,M+1\), respectively. These bounds follow from horizontal/vertical strip Pieri and hold for sums as used in (1).

## 3. Bulk expansion and the exact cross correction

Scale the bulk Gaussian variable to variance one and put \(p=a/\Lambda\), \(z'=1-p\), \(u=2-p\), \(v_0=4(1-p)\). A relative-order-\(h\) coefficient in this normalization must subsequently be multiplied by \(\Lambda^h\). Let \(R_h(m)\) be its normalized bulk coefficient after dividing by the positive leading Gaussian Vandermonde integral. In particular \(R_0=1\). The leading factor includes \(\Lambda^{\binom{s}{2}}\) and a positive rational independent of the parameters \(a,z\).

The exact polynomials in the centered moments \(V_\ell=\sum_i(m_i-c)^\ell\) have form
\[
\begin{aligned}
R_1&=F_1(c)+\alpha V_2,\qquad \alpha=(s+1)/2,\\
R_2&=F_2(c)+C_b V_2-C_3 V_3+C_4(3V_2^2-V_4),\\
R_3&=F_3(c)+A_b V_2-B_b V_3-D_b V_4+C_b' V_2^2
       +K_b(V_5-2V_2V_3)+H_6,\\
C_3&=(1-p^2)(s+1)(s+2)/12,\quad C_4=s(s+1)/24,\quad
K_b=s(s+1)(s+2)(1-p^2)/48,\\
H_6&=\frac{s(s+1)}{144}\big[sV_6-3(s-2)V_2V_4-4V_3^2+3(s-1)V_2^3\big].
\end{aligned} \tag{3}
\]
Here \(F_h=R_h(c,\ldots,c)\) and the remaining coefficients are polynomials in \(s,c,p\), generated exactly by [the core](../sims/affine-fourth-branch-core-agent11.py). For clarity the algorithm is specified without fitted values. Compute \(\phi\) from its ODE; expand the displayed exponential-moment formula and replace monomials \(u^j\) in its non-Gaussian factor by the corresponding probabilists' Hermite polynomials. Multiply by \(W_v\), then form the single-coordinate logarithm through degree six in \(v\). Exponentiating its sum over the \(s\) variables produces symmetric power-sum polynomials. With \(P_j(y)=\sum_i y_i^j\), their exact normalized Gaussian Vandermonde expectations obey the integration-by-parts loop
\[
\langle P_{h+1}\prod_jP_{d_j}\rangle=
\sum_jd_j\langle P_{h+d_j-1}\prod_{\ell\ne j}P_{d_\ell}\rangle+
\sum_{i=0}^{h-1}\langle P_iP_{h-1-i}\prod_j P_{d_j}\rangle .
\]
Use \(P_0=s\), empty expectation 1, odd total degree 0. This loop strictly reduces total degree. Expand \(\prod_i(1+vy_i)^{m_i}\) by partitions of degrees at most six. For each exponent partition, use inclusion-exclusion on coordinate coincidences to obtain ordered distinct-coordinate moments; division by the falling factorial in \(s\) is exact polynomial division. Substitute \(m_i=c+(m_i-c)\), set \(V_0=s,V_1=0\), and expand. The code checks the displayed structure and the explicit coefficients. This is the same Hermite-loop derivation as the [prior sixth-order bulk theorem](ramanujan-affine-fourth-shifted-agent11.md), now retaining all three relative orders.

We also need the shift differences
\[
L_h=R_h(m)-s^{-1}\sum_i R_h(m-e_i).
\]
Directly from (3),
\[
L_1=p+c-1+(s-1)p^2/2,\qquad L_2=L_{20}+L_{22}V_2.
\]
The core calculates \(L_{20}\) and \(s L_{22}\) from the exact formulas
\[
\begin{aligned}
L_{20}={}&F_2(c)-F_2(c-1/s)-C_b(c-1/s)(s-1)/s\\
&-C_3(s-1)(s-2)/s^2-C_4(s-1)(2-3/s^2)/s,\\
L_{22}={}&C_b(c)-C_b(c-1/s)-6C_4(1+1/s^2).
\end{aligned}
\]
In fact the mean after one shift is \(c-1/s\); the averaged changes to \(V_2,V_3,3V_2^2-V_4\) are respectively \((s-1)/s,\;-(s-1)(s-2)/s^2,\;6(1+1/s^2)V_2+(s-1)(2-3/s^2)/s\). The averaged single-coordinate double shift changes \(R_1\) to \(R_1-2L_1+s\); independent double shifts (including coincident coordinates) give \(R_1-2L_1+1/s\). These identities follow by substitution into the quadratic \(R_1\).

Write \(X_i=T_i^{-1}\), \(b=2s-1\). With the normalization \(\Lambda=1\), the logarithm of the cross factor times the boundary weights through order three is \(wL+w^2L'+w^3L''\), where
\[
\begin{aligned}
L&=kz'+p_1(t)(1-2p_1(X)),\\
L'&=kz'^2/2+u p_1(t)+p_2(t)(1/2-p_2(X)),\\
L''&=kz'^3/3+v_0 p_1(t)+(u+1)p_2(t)+p_3(t)(1/3-2p_3(X)/3).
\end{aligned}
\]
The extra \(+1\) on \(p_2(t)\) is the \(\Lambda w^3t^2\) correction in the boundary weight. Expand the exponential using \(L\), \(L'+L^2/2\), \(L''+LL'+L^3/6\). Multiplication by \(X_i\) shifts \(m\) by \(-e_i\). At relative order \(q=0,1,2,3\) this gives, respectively,
\[
D,\qquad D(R_1+kz')-bA,\qquad DP+A Q+\binom b2 S_2+\binom{b+1}2 S_{11},
\]
where at order two
\[
P=R_2+kz'R_1+\binom{k+1}2z'^2,\quad
Q=-b(R_1+kz')+2sL_1+u.
\]
At order three the exact expression is
\[
DP+A Q+C_2 S_2+C_{11}S_{11}-d_3S_3-d_{21}S_{21}-d_{111}S_{111}, \tag{4}
\]
with
\[
\begin{aligned}
P={}&R_3+kz'R_2+\binom{k+1}2z'^2R_1+\binom{k+2}3z'^3,\\
Q={}&-b(R_2+kz'R_1+\binom{k+1}2z'^2)+2sL_2+2skz'L_1+uR_1+v_0+kz'u,\\
C_2={}&\binom b2(R_1+kz')-2s(b-1)L_1-s(s-2)-(b-1)u+1,\\
C_{11}={}&\binom{b+1}2(R_1+kz')-2s(b+1)L_1+s(s+2)-(b+1)u-1,\\
d_3={}&\binom b3,\quad d_{21}=b(b^2-1)/3,\quad d_{111}=\binom{b+2}3 .
\end{aligned}
\]
The pure highest-boundary-degree terms are from \(\prod_i(1-wt_i)^b\), so their coefficients follow from dual Cauchy. Since \(d_3+d_{111}\ge d_{21}\), the last three terms of (4) are bounded below by \(-d_3T(S_2)-d_{111}T(S_{11})\). Thus the signed-swap obstruction is replaced by positive Schur integrals with derivative-sensitive advance bounds.

## 4. Homogeneous coefficient certificates for order three

The certificate uses only \(s\ge5\) in order three, and \(s\ge4\) in order two. Let \(\mathcal H_\ell^L(g)=[a^\ell z^{L-\ell}]\Lambda^L g(a/\Lambda)\). A power \(p^i\) contributes \(\binom{L-i}{\ell-i}\) (zero outside its range). Use total \(L=12,8,4\) for \(q=3,2,1\). The homogeneity in the actual coefficients of (4) is restored by using \(L,L-1,L-2,L-3\) on its four boundary degrees. This only uses a factor \(\Lambda^{L-q}\) of the original leading bulk factor, available since \(\binom{s}{2}\ge L-q\). **No coefficientwise inference from division by \(a+z\) is made.**

First set \(V_j=0\) in all multipliers of (4). Write \(P_\ell,Q_\ell,C_{2,\ell},C_{11,\ell}\) for the corresponding homogenized coefficients of degrees \(12,11,10,10\). For a degree-\(n\) monomial \(a^i z^{n-i}\) of \(D\), (1) bounds its advance by the shift-0 weight \(D_0=n+k\) and shift-1 weights between \(D_1^-=n+3k-1+i\), \(D_1^+=n+k+M+1+i\). At \(A\), of degree \(n+1\), the corresponding weights at \(a\)-index \(j_a\) are \(n+k+1\) and the interval
\([n+3k+j_a,n+k+M+3+j_a]\).

After the upper bound on the two negative third-degree advances, the multipliers of an \(S_2\) or \(S_{11}\) monomial with \(a\)-index \(j_a\) become
\[
\begin{aligned}
C'_{2,\ell}(j_a)&=C_{2,\ell}-d_3\big[(n+k+2)\binom{10}{\ell}+(M+3+j_a)\binom9{\ell-1}\big],\\
C'_{11,\ell}(j_a)&=C_{11,\ell}-d_{111}\big[(n+k+2)\binom{10}{\ell}+(M+2+j_a)\binom9{\ell-1}\big].
\end{aligned}
\]
Use the smaller of these two multipliers for \(S_2+S_{11}=T(A)\), then choose the lower or upper advance weight from (1) according to its sign. This is valid even if coefficients of the two Schur polynomials have unrelated distributions. After adding \(Q\), apply the same lower/upper rule to \(T(D)=A\). For every output relative \(a\)-degree \(\ell\), it suffices to prove nonnegativity of
\[
P_\ell+D_0Q_\ell+D_1Q_{\ell-1}
 +\sum_{e,f\in\{0,1\}}D_e L_f\,C'_{\rho,\ell-e-f}(i+e+f) \tag{5}
\]
for both choices \(D_1^\pm\) and independently in each summand for either \(\rho=2,11\) and either endpoint \(L_f\) of the second advance interval at \(j_a=i+e\). Off-range terms are zero. Here \(L_0=n+k+1\). To see the coefficient comparison rigorously, fix an output monomial, first replace each nonnegative coefficient of \(S_2,S_{11}\) by their combined coefficient with the smaller multiplier; then use the appropriate bound on \(T(A)\). Distribute the resulting expression over monomials of \(A\) and use the bound on \(T(D)\) according to the signs of those resulting multipliers. Proving (5) for every choice certainly proves the particular choices required by this procedure.

The certificate computes all these polynomials by exact rational arithmetic. The domain \(n_-\le n\le n_+\), \(0\le i\le n\) is the union of two triangles with vertex lists
\[
[(n_-,0),(n_-,n_-),(n_+,n_+)],\qquad
[(n_-,0),(n_+,0),(n_+,n_+)].
\]
At each triangle use nonnegative barycentric coordinates with sum one. Express the affine factors in \(n,i\) by linear homogeneous forms and multiply to total degree three (constants are homogenized with the sum of barycentric coordinates). For each monomial in these coordinates and the free nonnegative parameters, the replay adds the base coefficient in (5) to the minimum coefficient among the choices in each of its four summands. Nonnegativity of these minima proves every required polynomial simultaneously. There are 1,073,800 coefficient inequalities in this uniform part.

### Centered-exponent correction

For the remainder of (4), set
\[
P_2=A_b+kz'C_b+\binom{k+1}2z'^2\alpha,\quad
Q_2=-bC_b+(u-bkz')\alpha+2s L_{22},\quad
S_2'= \binom b2\alpha .
\]
The order-two boundary-degree variance coefficients of \(S_2,S_{11}\) are at least \(S'_2\), so (1) gives a lower bound using \(T(A)\). For fixed \(\ell\) use the homogenized \(P_2,Q_2,S'_2\) of degrees \(12,11,10\), respectively. At \(A\) index \(j_a\) define
\[
Q^*_\ell(j_a)=Q_{2,\ell}+(n+k+1)S'_{2,\ell}+(n+3k+j_a)S'_{2,\ell-1}.
\]
The resulting coefficient of \(V_2\), per monomial of \(D\), is bounded below by the smaller of the two values
\[
A_* = P_{2,\ell}+D_0Q^*_\ell(i)+D_1 Q^*_{\ell-1}(i+1),\qquad D_1=D_1^\pm.
\]
The signed coefficient of \(-V_3\) is between the corresponding values
\[
B_* = \mathcal H_\ell^{12}(B_b+kz'C_3)-D_0\mathcal H_\ell^{11}(bC_3)-D_1\mathcal H_{\ell-1}^{11}(bC_3).
\]
For \(W_4=3V_2^2-V_4\ge0\) use the lower coefficient
\[
W_*=\mathcal H_\ell^{12}(kz'C_4)-D_0\mathcal H_\ell^{11}(bC_4)-D_1^+\mathcal H_{\ell-1}^{11}(bC_4).
\]
Since \(0\le V_4\le V_2^2\), the total quartic-centered term is bounded below by \(E_*V_2^2\) where \(E_*\) is the smaller of
\(\mathcal H_\ell^{12}(C_b')+3W_*\) and
\(\mathcal H_\ell^{12}(C_b'-D_b)+2W_*\).
These coefficient bounds can be distributed over monomials of \(D\) separately, choosing signs using the actual centered values. The checks below cover all such independent choices, including the worst absolute value of \(B_*\).

The elementary bounds
\[
|V_3|\le V_2^{3/2},\quad
|V_5-2V_2V_3|\le(9/8)V_2^{5/2},\quad
H_6\ge J_b V_2^3,\quad J_b=s^2(s+1)/180
\]
hold as in the prior fourth theorem. For the middle inequality use \(\max_{0\le x\le1}\sqrt x(2-x)<9/8\); for the last, \(H_6=\langle(\sum_i(m_i-c)y_i)^6\rangle/720\), the Gaussian Vandermonde fourth moment is at least \(2s(s+1)V_2^2\) and the second moment is \((s+1)V_2\); Cauchy–Schwarz gives the bound.

Let \(K_*=\mathcal H_\ell^{12}(K_b)\), \(J_*=\mathcal H_\ell^{12}(J_b)\). With \(h=\sqrt{V_2}\) it suffices to have
\[
A_*h^2-|B_*|h^3+E_*h^4-(9/8)K_*h^5+J_*h^6\ge0.
\]
For both choices of \(A_*,E_*,B_*\), the replay verifies
\[
A_*,E_*,K_*,J_*\ge0,\quad 2A_*E_*-B_*^2\ge0,\quad
2E_*J_*-(9K_*/8)^2\ge0. \tag{6}
\]
These are two quadratic discriminant inequalities, applied after allocating \(E_*h^4/2\) to each quadratic. Check (6) by expanding homogeneous barycentric polynomials on the same triangles: \(A_*\) is quadratic, \(E_*,B_*\) linear, so degree three suffices. There are 8,543,312 exact coefficient checks. Hence the centered correction is nonnegative throughout the domain described below.

## 5. Lower relative orders

At \(q=2\), \(S_2+S_{11}=T(A)\) and both multipliers are at least \(\binom b2\). The uniform certificate uses \(P,Q\) from section 3 homogenized to degrees 8 and 7. Lower-bound \(T(A)\) by (1), exactly as for \(Q^*\) above with \(\binom b2\) homogenized to degree 6, and bound \(T(D)\) by either endpoint. The centered term has lower bound \(A_*V_2-C_{3,*}V_3+C_{4,*}(3V_2^2-V_4)\), where
\[
A_*=\mathcal H_\ell^8(C_b+kz'\alpha)-D_0\mathcal H_\ell^7(b\alpha)-D_1^+\mathcal H_{\ell-1}^7(b\alpha),
\quad C_{3,*}=\mathcal H_\ell^8(C_3),\quad C_{4,*}=\mathcal H_\ell^8(C_4).
\]
The checked conditions \(A_*,C_{3,*},C_{4,*}\ge0\), \(8A_*C_{4,*}-C_{3,*}^2\ge0\) imply nonnegativity using \(3V_2^2-V_4\ge2V_2^2\), \(|V_3|\le V_2^{3/2}\).

At \(q=1\) directly use the upper bound (1) on \(-bA\) and \(\alpha V_2\ge0\), homogenized to degrees 4 and 3. At \(q=0\) positivity is automatic. In the lower-order certificate use \(c=\mathrm{base}-\Delta/s+v\), \(v\ge0\), and multiply the checked inequalities by \(s^{2q}\) (a strictly positive numerical constant at each integer \(s\)), making all parameter expressions polynomial. In the discriminant check at \(q=2\) both sides have the same square of this factor.

## 6. Exhaustive symbolic domain coverage and finite exceptions

We only need \(r\ge7\), since rank at most six is treated in section 7. For \(j+\Delta\le2\), (2) implies \(s\ge4\); for \(j=\Delta=0\), \(s\ge5\). For example \(s<4\) and \(r\ge7\) would force \(k\ge4\) and contradict \(s\ge2k+t-3\). For order three, \(s<5\) would force \(k\ge3\) and contradict \(s\ge2k+t-1\).

In the following substitutions \(u_0,w_0,h_0,v\) are free nonnegative variables (not the small expansion parameter \(w\)). All case checks are polynomial coefficient tests in these variables and the barycentric coordinates. For order three \(j=\Delta=0\), split \(d=-1,0,1,2\), and \(d=3+h_0\). For the variance inequalities and for uniform inequalities with \(d=0,1,2\) use
\[
(k,t)=(1,\max(0,3-d)+w_0),\quad (2,\max(0,1-d)+w_0),\quad (3+u_0,w_0),\quad c=2k+t+v.
\]
For \(d=3+h_0\) use \(k=1+u_0,t=w_0,c=s-2+v\). These domains cover (2) and \(s\ge5\), allowing some additional harmless cases. For the uniform \(d=-1\) check use
\((1,4+w_0),(2,4+w_0),(3,3+w_0),(4,w_0),(5+u_0,w_0),(3,0)\), and the four remaining pairs
\[
\begin{array}{c|c|c}
k&t& c\text{ lower bound}\\\hline
2&2&2k+t+3/5\\
2&3&2k+t+2/6\\
3&1&2k+t+1/6\\
3&2&2k+t+2/7
\end{array}
\]
where \(s=2k+t-1\). The only omitted instances have \(|\lambda^+|-st\) below the indicated numerator.

For the lower relative orders, enumerate
\((j,\Delta)=(1,0),(0,1),(2,0),(1,1),(0,2)\).
Use \(d=-1-j,\ldots,2+j\), \(s=2k+t+d\), \(\mathrm{base}=2k+t\). The three regions are
\[
(k,t)=(1,\max(0,4-d)+w_0),\ (2,\max(0,1-d)+w_0),\ (3+u_0,w_0).
\]
The first two use \(r\ge7\); the third is broader than required. For \(d=3+j+h_0\), use \(k=1+u_0,t=w_0,\mathrm{base}=s-2-j\). The following narrower regions suffice where a broad coefficient test does not apply:

| \(j,\Delta,d\) | affected \(k,t\) | replacement / additional base excess |
|---|---|---|
| \(0,1,-1\) | \(k=2\) | \(t\ge3\), or \(t=2,\ e\ge1\) |
| \(1,1,-2\) | \(k\ge3\) | \(k\ge4\), or \(k=3,t\ge1\), or \(k=3,t=0,\ e\ge1\) |
| \(0,2,0\) | \(k=2\) | \(t\ge2\), or \(t=1,\ e\ge1\) |
| \(0,2,1\) | \(k=2\) | \(t\ge1\), or \(t=0,\ e\ge2\) |
| \(0,2,-1\) | \(k\ge3\) | \(k\ge4\), or \(k=3,t\ge1\), or \(k=3,t=0,\ e\ge2\) |

Here \(e=|\lambda^+|-st\), and the indicated excess adds \(e_{\min}/s\) to the base before subtracting \(\Delta/s\). For \(t=0\) the required excess is automatic since \(\mu\) exists only if \(|\lambda^+|\ge\Delta\). The other small omitted windows lie within the finite exception groups below. The exact lower certificates check 907,068, 707,254, 23,210, 18,880, 14,160 coefficients in the five listed \((j,\Delta)\) groups, total 1,670,572.

All omitted cases, including overlaps of order three and lower orders, are contained in the five groups
\[
(k,t,s,e_{\max}+1)=(2,2,5,3),(2,3,6,2),(3,1,6,1),(3,2,7,2),(2,1,5,1).
\]
For each group enumerate \(0\le e<e_{\max}+1\), every partition \(\alpha\) of \(e\) of length at most \(s\), and every partition \(\gamma\) of length \(k\) with \(\gamma_1=t\) (zeros allowed). Set \(\lambda=(t+\alpha_1,\ldots,t+\alpha_s,\gamma_1,\ldots,\gamma_k)\). Evaluate the **whole fixed-\(k\)** signed prefix coefficient at \(E+3\), rather than individual branches, using the exact divided-difference method of the preceding small-rank proof. It enumerates both row and column selections of excess at most \(3-(E_k-E)\), with their Laplace signs, and computes the required truncated bulk/boundary determinants. The [finite replay](../sims/affine-fourth-branch-finite-agent11.py) verifies the five groups respectively with 12, 8, 3, 12, 2 partitions and 228, 204, 81, 420, 35 nonzero coefficients; all 968 coefficients are nonnegative. Evaluating the entire fixed-\(k\) term is legitimate even where a single branch might fail, since different \(k\)'s contribute additively and the exceptional fixed-\(k\) term is used in place of its entire branching expansion.

## 7. Rank six, boundary-free terms, and conclusion

For \(r\le5\) use the previous small-rank theorem. For \(r=6\) the previous shifted theorem applies to \(J_0\ge5\). For \(J_0<5\), adapt the finite symbolic gap proof: for a contributing \(k\ge1\), bound the preceding gaps by \(E_k\le E_0+3\). Split the cut gap at \(r+1\) (small integer values and an unbounded interval), the next two gaps into values \(1,2,3,\ge4\), and leave later gaps arbitrary positive. A selection of excess at most 3 cannot reach an index farther than three positions past the prefix. The replay verifies that every selection whose excess has a free variable already has constant excess above the budget, and that the minimum \(E\) equals the minimum of the constant valuations (attained by a term with constant valuation). It uses exact divided differences for the bulk determinants, the residue recurrence for boundary determinants, and signed convolution. Dividing by the common Vandermonde factors between positions retained in every tail is only a division by positive numerical gap factors. All 2,048 symbolic unbounded-gap families pass, with 1,476,563 nonzero coefficients. For \(k=0\) and \(r\ge6\), use the pure bulk positivity through order three from the previous fourth theorem; its all-rank \(s\ge5,c\ge0\) case covers every Schur monomial. The \(k=r\) term cannot contribute for \(r\ge3\), since \(E_r\ge r^2>E_0+3\) there. The small-rank proof includes the ranks where the desired degree is negative and the trivial ranks 0–2.

Combining the nonnegative \(k=0\), all covered Schur branches, the complete fixed-\(k\) exceptions, and the rank-six/smaller results proves nonnegativity at \(E+3\) for the consecutive-row minor. The initial LR reduction proves the claim at arbitrary gaps and shifts. The previous exact degree and first-three-band theorem completes the stated four-band result.

## Reproduction

From the problem's sims directory (Python 3 + SymPy):
- [core](../sims/affine-fourth-branch-core-agent11.py), exact centered Gaussian coefficients and shift identities.
- [branching certificate](../sims/affine-fourth-branching-agent11.py): run with argument 'all' (or separately 'uniform', 'variance', 'lower'). Checks rational polynomial coefficients, not sampled values of rank, gap, or parameters.
- [finite certificate](../sims/affine-fourth-branch-finite-agent11.py): run 'all' (or 'finite', 'rank6'); imports the prior small-rank divided-difference implementation. The rank-six symbolic portion is more computationally expensive than the 37 integer-partition exceptions.
- [rank 3–5 certificate](../sims/affine-fourth-small-ranks-agent11.py), earlier theorem.

Exact local replay: 1,073,800 uniform, 8,543,312 variance, and 1,670,572 lower coefficient tests; 37 finite exception families / 968 nonzero coefficients; 2,048 rank-six unbounded-gap families / 1,476,563 nonzero coefficients. All passed. These counts are checks, not independent reviews. The novel ingredient is the Schur branching of the bulk-boundary split and coefficientwise compensation by first-return advances; it may extend to other relative orders, but **the fifth and deeper bands and full independent-variable HTP remain open**. No verified-original-count change.
