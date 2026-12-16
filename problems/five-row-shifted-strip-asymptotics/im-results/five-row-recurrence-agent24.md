# Complete proof of Koutschan's order-three recurrence for A181199

**Agent 24 — 1 December 2026.** This is a complete candidate solution of the specific recurrence conjecture for A181199 in Kauers–Koutschan, *Some D-Finite and Some Possibly D-Finite Sequences in the OEIS*, [arXiv:2303.02793v2](https://arxiv.org/abs/2303.02793), Table 1 and §6.4, and the formula posted on [OEIS A181199](https://oeis.org/A181199) by Christoph Koutschan, 27 February 2023. The source labels the case open (O) and the OEIS formula is still labeled conjectural as inspected 1 December 2026. The proof below derives a three-dimensional rational first-order system from exact integrals; the guessed degree-24 operator is then a finite rational identity, verified symbolically. It proves all \(n\ge1\), not merely D-finiteness or agreement on finitely many sequence values. The separate [Kotesovec asymptotic conjecture](../README.md) has also been proved, independently.

## 1. Reduction to cycle traces

Let \(a_n=S_5(n)\) count the five-row shifted strips, with auxiliary \(a_1=1\). The [Hankel Fredholm determinant theorem](hankel-determinant-agent24.md), proved by finite Pfaffian minor summation and Riemann sums, states that for \(n\ge2\)
\[
\sum_{m\ge0}(-1)^{m(m-1)/2}\frac{S_m(n)}{(mn)!}z^m
=\det(I+2zH_{n-1}),
\quad H_{n-1}(x,y)=\frac{(1-x-y)_+^{n-1}}{(n-1)!}.
\]
Write \(\tau_k=\operatorname{tr}(H_{n-1}^k)\) for its explicit cycle integral, and \(t_k=(n!)^k2^k\tau_k\). Newton's identity at degree five gives
\[
a_n=\frac{(5n)!}{(n!)^5}\frac{t_1^5-10t_1^3t_2+15t_1t_2^2
+20t_1^2t_3-20t_2t_3-30t_1t_4+24t_5}{120}.               \tag{1}
\]

Here is a useful exact boundary relation. Replace \(1\) in the kernel and the integration interval by \(L>0\). The cycle integral scales as \(L^{kn}\). On the integrand, \(\partial_L=-\frac12\sum_{i=1}^k\partial_{x_i}\), because each kernel contains two adjacent variables (also for \(k=1\), where the single variable is counted twice). When differentiating the integral, the upper boundary terms vanish since \(n\ge2\); the integrand is zero when any \(x_i=L\). Integration by parts in each variable and cyclic symmetry yield
\[
kn\,\tau_k=\frac{k}{2}(H_{n-1}^k)(0,0),\qquad
\tau_k=\frac1{2n}(H_{n-1}^k)(0,0).                          \tag{2}
\]
The notation on the right is the usual kernel-composition integral, with \(k-1\) variables. The positive-part powers are continuous and piecewise polynomial, hence absolutely continuous in any variable; the a.e. differentiation and integrations by parts are legitimate, including \(n=2\).

Define
\[
J_n(t)=\int_t^1 w^{n-1}(w-t)^{n-1}\,dw,\quad
U_n=\int_0^1 J_n(t)(1-t)^{n-1}\,dt,
\]
\[
V_n=\int_{s,t\ge0,\ s+t\le1}J_n(s)J_n(t)(1-s-t)^{n-1}\,ds\,dt.
\]
The boundary relation (2), integrating alternate variables of the open chain, gives
\[
t_1=1,\quad t_2=\frac{2n}{2n-1},\quad t_3=4n^2U_n,
\quad t_4=8n^3\int_0^1J_n(t)^2\,dt,\quad t_5=16n^4V_n.    \tag{3}
\]
For \(t_4\), the two outer integrations after fixing the middle variable are both \(J_n\). For \(t_5\), the two outside variables give \(J_n(s)\) and \(J_n(t)\), with the central factor as displayed in \(V_n\).

## 2. Two identities for \(J_n\)

Differentiating its integral with respect to \(t\), and integrating the derivative of \(w^n(w-t)^{n-1}\), gives
\[
tJ_n'(t)=(2n-1)J_n(t)-(1-t)^{n-1}.                          \tag{4}
\]
The boundary at \(w=t\) vanishes for \(n\ge2\). Integrating the derivative of \((2w-t)[w(w-t)]^n\) gives
\[
(4n+2)J_{n+1}(t)+nt^2J_n(t)=(2-t)(1-t)^n.                  \tag{5}
\]
Both hold on \([0,1]\) by continuity. In particular integration of \((tJ_n(t)^2)'\), using \(J_n(1)=0\), gives
\[
\int_0^1 J_n^2=\frac{2U_n}{4n-1}.
\]
So \(t_4=(4n/(4n-1))t_3\) in (3). Substitute in (1) and simplify:
\[
a_n=C_n b(n) X_n,\qquad
C_n=\frac{(5n)!}{(n!)^5},\quad X_n=(U_n,V_n,1)^T,
\]
\[
b(n)=\left(
-\frac{2n^2(12n^2-2n-1)}{3(2n-1)(4n-1)},\
\frac{16n^4}{5},\
\frac{24n^2+16n+1}{120(2n-1)^2}
\right).                                                     \tag{6}
\]

## 3. Exact reduction of weighted integrals

For the rest of the derivation fix \(n\ge2\) and abbreviate \(J=J_n\), \(u=1-s-t\). All polynomial weights below have nonnegative integer exponents. Put
\[
B_k=\int_0^1t^k(1-t)^{2n-1}dt=\frac{k!}{(2n)_{k+1}},
\quad U_k=\int_0^1t^k(1-t)^{n-1}J(t)dt.
\]
Here \((x)_j=x(x+1)\cdots(x+j-1)\) is a rising factorial and \(U_0=U_n\). Integrating the derivative of \(t^{k+1}(1-t)^nJ(t)\) in (4), and separately the derivative of \(t^{k+1}J(t)^2\), gives
\[
U_{k+1}=\frac{(k+2n)U_k-B_k}{k+3n},\qquad
\int_0^1t^kJ(t)^2dt=\frac{2U_k}{k+4n-1}.                    \tag{7}
\]
All endpoint terms vanish. Also define
\[
L_k(t)=\int_t^1 w^k[w(w-t)]^{n-1}dw,\qquad L_0(t)=J(t).
\]
Integration of \((w^k[w(w-t)]^n)'\) gives
\[
L_{k+1}(t)=\frac{(1-t)^n+(k+n)tL_k(t)}{k+2n}.                \tag{8}
\]
Consequently each \(L_k(t)\) is \(\alpha_k(t)J(t)+\beta_k(t)(1-t)^n\) with polynomial \(\alpha_k,\beta_k\) over \(\mathbb Q(n)\).

For two-variable weights define
\[
\begin{aligned}
I_{a,b}&=\int_\Delta s^at^bJ(s)J(t)u^{n-1}\,ds\,dt,\\
K_{a,b,p}&=\int_\Delta s^at^b(1-s)^{n-1}J(t)u^{n-1+p}\,ds\,dt,\\
L_{a,b,p}^*&=\int_\Delta s^at^b(1-s)^{n-1}(1-t)^{n-1}u^{n-1+p}\,ds\,dt,
\end{aligned}
\]
where \(\Delta=\{s,t\ge0:s+t\le1\}\). The inner \(s\) integral in either \(K\) or \(L^*\), with \(w=1-s\), becomes
\[
\int_t^1(1-w)^a(w-t)^p[w(w-t)]^{n-1}dw.
\]
Expand the polynomial \((1-w)^a(w-t)^p\) in \(w\) and apply (8). This yields \(A(t)J(t)+D(t)(1-t)^n\) with polynomial \(A,D\). For the outer integration in \(K\), use (7) for the \(J^2\) term and \(U_k-U_{k+1}\) for the term \((1-t)^n J\). For \(L^*\), use \(U_k\) and \(B_k\). Thus every \(K,L^*\) is explicitly a linear polynomial in \(U_n\) over \(\mathbb Q(n)\).

Finally integrate \(\partial_s(s^{a+1}t^b u^nJ(s)J(t))\) and the analogous \(t\) derivative over \(\Delta\), using (4). Boundary terms vanish from the factors \(s^{a+1}\), \(t^{b+1}\), or \(u^n\). Since \(u=1-s-t\), the two equations are
\[
\begin{pmatrix}a+3n&a+2n\\ b+2n&b+3n\end{pmatrix}
\binom{I_{a+1,b}}{I_{a,b+1}}
=\binom{(a+2n)I_{a,b}-K_{a,b,1}}
{(b+2n)I_{a,b}-K_{b,a,1}}.                                  \tag{9}
\]
Its determinant \(n(a+b+5n)\) is positive. Starting with \(I_{0,0}=V_n\), this reduces all \(I_{a,b}\), by induction on total degree, to linear polynomials in \(U_n,V_n\) over \(\mathbb Q(n)\). Symmetry \(I_{a,b}=I_{b,a}\) is optional.

These identities give a short exact algorithm; no guessed sequence identity has been used.

## 4. The resulting rational first-order system

Apply (5) to \(U_{n+1}\). With \(B_k^{(+1)}=k!/(2n+1)_{k+1}\), the result is
\[
U_{n+1}=\frac{2B_0^{(+1)}-B_1^{(+1)}-n(U_2-U_3)}{4n+2}.
\]
For \(V_{n+1}\), use (5) in both factors and expand:
\[
\begin{split}
(4n+2)^2 V_{n+1}
={}& n^2\,\mathcal I[s^2t^2u]
-2n\,\mathcal K[t^2(2-s)(1-s)u]\\
&+\mathcal L[(2-s)(1-s)(2-t)(1-t)u],
\end{split}                                                   \tag{10}
\]
where \(\mathcal I[P]=\int_\Delta P J(s)J(t)u^{n-1}\), \(\mathcal K[P]=\int_\Delta P(1-s)^{n-1}J(t)u^{n-1}\), and \(\mathcal L[P]=\int_\Delta P(1-s)^{n-1}(1-t)^{n-1}u^{n-1}\). The two cross terms are equal by \(s,t\) exchange, giving the factor 2. Apply the polynomial-weight reductions (7)–(9) to (10). The resulting system is
\[
X_{n+1}=M(n)X_n,\qquad
M(n)=
\begin{pmatrix}
-\frac{n^2}{3(3n+1)(3n+2)}&0&
\frac{2(7n+2)}{3(2n+1)(3n+1)(3n+2)}\\
-\frac{2n^2P(n)}{3(2n+1)(3n+1)(3n+2)(4n+1)(4n+3)Q(n)}
&\frac{n^4}{5Q(n)}
&\frac{2R(n)}{15(2n+1)^2(3n+1)(3n+2)(4n+1)(4n+3)Q(n)}\\
0&0&1
\end{pmatrix},                                                  \tag{11}
\]
where
\[
Q(n)=\prod_{j=1}^4(5n+j),
\quad P(n)=3152n^5+6528n^4+5193n^3+1969n^2+354n+24,
\]
\[
R(n)=176576n^6+405628n^5+375873n^4+179491n^3+46568n^2+6228n+336.
\]
Every denominator is positive for \(n\ge2\). These explicit expressions follow from only a few low-degree polynomial expansions; the accompanying exact symbolic script reconstructs them directly from (7)–(10).

## 5. Certification of the precise source recurrence

Let \(p_0(n),\ldots,p_3(n)\) be the coefficients of \(a_n,\ldots,a_{n+3}\) in Koutschan's order-three degree-24 OEIS formula (including its two minus signs). They are transcribed in [the exact certificate script](../sims/a181199_recurrence.py), with the eleven-degree factor \(q(n)\) shared as \(q(n+1)\) in \(p_0\) and \(q(n)\) in \(p_3\).

For \(j=0,1,2,3\) define the row
\[
W_j(n)=\frac{(5n+1)_{5j}}{(n+1)_j^5}\,
b(n+j)M(n+j-1)\cdots M(n),
\]
with empty product for \(j=0\). This is exactly the row satisfying \(a_{n+j}=C_n W_j(n)X_n\), by (6) and (11). The finite rational identity
\[
\boxed{\sum_{j=0}^3 p_j(n)W_j(n)=(0,0,0)}                    \tag{12}
\]
is the certificate. Running the script reconstructs (11) symbolically and reduces all three entries of (12) to exact zero. No floating point arithmetic or sequence fitting occurs. Thus multiplying by \(C_nX_n\) proves the source recurrence for all \(n\ge2\).

For an independent elementary method of checking the row identity itself, the accompanying dependency-free [fraction certificate](../sims/a181199_fraction_certificate.py) uses a degree bound, not a heuristic sequence test. Let
\[
D_M(n)=15(2n+1)^2(3n+1)(3n+2)(4n+1)(4n+3)Q(n),
\quad D_b(n)=120(2n-1)^2(4n-1).
\]
The entries of \(D_M M\) are polynomials of degree at most 10, equal to \(\deg D_M\), and those of \(D_b b\) have degree at most 7, whereas \(\deg D_b=3\). A common polynomial denominator for (12) is
\[
D=(n+1)_3^5\prod_{i=0}^2D_M(n+i)\prod_{i=0}^3D_b(n+i),
\]
of degree \(15+30+12=57\). It is nonzero for \(n\ge2\). For each summand, its numerator before clearing all denominators has degree at most the degree of its denominator plus \(24+4=28\): the factorial ratio has equal degrees, the matrix factors have no degree excess, \(b\) has at most 4, and \(p_j\) has degree 24. Hence every cleared entry has degree at most 85. Exact evaluation at the 86 distinct integers \(2,\ldots,87\) proves (12) identically by the polynomial root bound. These evaluations check explicit rational expressions, not values of the combinatorial sequence. The script also checks \(p_0+p_1+p_2+p_3=0\), the exact right factor \(E-1\).

At \(n=1\), the source auxiliary values are \(a_1=1,a_2=1,a_3=16,a_4=985\). The last three follow from the finite shifted-grid order-ideal recursion (also reproduced by the code). Direct substitution at \(n=1\) gives zero. This handles the initial case not covered by the integral proof. Thus the exact OEIS recurrence holds from \(n=1\), with no exceptional values.

## Status and significance

This completes the specific formerly unproved A181199 recurrence, not merely the existence of some recurrence. It is independent of the earlier [rational-diagonal existence proof](rational-diagonal-agent24.md) and [asymptotic proof](../README.md). The three-dimensional integral system is a much smaller certificate than a triple-sum multivariate telescoper and may be useful for other fixed widths. The positivity of the original packing moments remains open in overlap five; the recurrence is now an exact starting point rather than a conjectural one.

Independent mathematical review A/B and wider priority clearance remain pending. The 2023 asymptotic and recurrence are logically separate conjectures for the same sequence, both now proved at candidate level; count conservatively as one dossier until Director review. No verified-count increment.
