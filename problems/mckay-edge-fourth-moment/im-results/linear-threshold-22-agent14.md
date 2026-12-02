# Linear threshold 22 for the McKay fourth-moment problem (Agent14)

## Theorem

Let $k\ge5$ and $n\ge22(k-2)+2$. For arbitrary real edge weights $x_e$ on the complete graph with $n$ vertices, let
$$f(W)=\sum_{e\subset W}x_e,\quad F=\sum_{|W|=k}f(W)^2,\quad Q=\sum_{|W|=k}f(W)^4,\quad N=\binom{n-2}{k-2}.$$
Then $F^2\ge NQ$, with equality exactly for support of size at most one. In particular the optimal constant in [MO 506044](https://mathoverflow.net/questions/506044/inequality-involving-powers-of-sums-over-2-subsets) is $1/N$ in this regime. The least eventual threshold satisfies
$$57/7\le\liminf T(k)/k\le\limsup T(k)/k\le22.$$
The lower bound is the explicit three-vertex block witness of the [earlier threshold-40 proof](linear-threshold-40-agent14.md). The new result improves that sufficient coefficient by 45%. It is a partial solution of the original question, not a sharp asymptotic threshold or complete two-block theorem. Author proof; independent review and external priority reconciliation pending.

## 1. Gap identity and a sharper conditional distinct pair bound

Use the notation of the threshold-40 proof: $S=\sum x_e^2$, $P_4=\sum x_e^4$, $D=S^2-P_4$, $r_i=\sum_{j\ne i}x_{ij}$, $R=\sum r_i^2$, $L=\sum x_e$, $x^e$ the array with coordinate $e$ zeroed, $U=\sum_e x_e^2R(x^e)$ and $V=\sum_e x_e^2L(x^e)^2$. Put $p=(k-2)/(n-2)$, $s=(k-2)(k-3)/((n-2)(n-3))$. We have $0<p\le p_0=1/22$, $2p^2/3\le s\le p^2$ since $k\ge5$. The normalized quadratic correction is
$$A_0=F/N-S=(p-s)R+sL^2-(2p-s)S.$$
As in the earlier proof, expansion and cancellation of all multiplicity $(3,1)$ terms gives the exact identity
$$(F/N)^2-Q/N=A_0^2+(1-4p+2s)D+2(p-s)U+2sV-R_{22}-R_{211}-J.$$
Here $R_{22},R_{211}$ are the weighted contributions of multiplicity $(2,2),(2,1,1)$ to $Q/N$, including multinomial factors, and $J$ is the ordered distinct four-edge contribution. In particular $R_{22}\le3pD$ and
$$R_{211}=6\sum_e x_e^2\,\mathbb E[f_y^2-Q_y\mid e\subset W],$$
where $y=x^e$ and $Q_y$ is the sum of squares of included residual weights (not the fourth moment). Retaining this subtraction is important.

Fix $e=\{a,b\}$ and condition on inclusion. The remaining sample is a uniform $(k-2)$-set of the other $n-2$ vertices; write $q_j$ for inclusion probability of $j$ specified vertices, $q_1=p$, $q_2=s$, $q_{j+1}\le p q_j$ (with zero for impossible sizes). Set $u_i=y_{ai},v_i=y_{bi},c_i=u_i+v_i$, and let $z$ be the outside-edge array. Use $S_c=\sum c_i^2,L_c=\sum c_i$, and $S_{\rm ep}=\sum_i(u_i^2+v_i^2)$. The exact distinct-pair expression is
$$
\begin{aligned}
\mathbb E[f_y^2-Q_y]={}&p(S_c-S_{\rm ep})+q_2(L_c^2-S_c)\\
&+2(q_2-q_3)c^Tr_z+2q_3L_cL_z\\
&+(q_3-q_4)R_z+q_4L_z^2-(2q_3-q_4)S_z.
\end{aligned}
$$
Indeed, the first line is the endpoint-edge sum minus its individual squares; the cross term groups by whether an endpoint vertex lies in the outside edge; the last line groups pairs of outside edges by sharing a vertex.

For the residual array put $A=\sqrt{S_y}, B=\sqrt{pR_y}, C=p|L_y|$, and fix rational upper bounds $t=2133/10000\ge\sqrt{p_0}$, $z_0=377/1250\ge\sqrt{2p_0}$. As in the preceding proof,
$$\sqrt{pR_z}\le B_z=B+z_0 A,\qquad p|L_z|\le C_z=C+z_0 B.$$
The first line above is at most $(p-2q_2)S_{\rm ep}+2q_2 R_y$, by $S_c\le2S_{\rm ep}$ and $L_c^2\le2R_y$; $p-2q_2\ge0$. Bound the other lines by Cauchy--Schwarz, discard the nonpositive last term, and use $q_j\le p^j$. The resulting upper bound is
$$p[(1-4p/3)A^2+2B^2+2z_0(AB_z+BC_z)+p_0(B_z^2+C_z^2)].$$
For positive rationals $\alpha,\beta$, split the cross terms by $hAB\le\alpha A^2+h^2B^2/(4\alpha)$ and $hBC\le\beta B^2+h^2C^2/(4\beta)$ with $h=2z_0(1+p_0)$. Define
$$c_a=1-4p_0/3+2z_0^2+p_0z_0^2+\alpha,\quad
c_b=2+2z_0^2+p_0(1+z_0^2)+h^2/(4\alpha)+\beta,\quad
c_c=p_0+h^2/(4\beta).$$
The coefficient bound $p[1-4p/3+2z_0^2+p_0z_0^2+\alpha]\le p_0c_a$ uses monotonicity on $[0,p_0]$; one must not simply replace $-4p/3$ by $-4p_0/3$ inside the bracket. Consequently the gap is bounded below by
$$A_0^2+dD+u pU+v p^2V-J,$$
where $d=1-7p_0-6p_0c_a$, $u=2-2p_0-6p_0c_b$, $v=4/3-6p_0c_c$. These constants are positive for both choices below. In forming them use $2(p-s)\ge2p(1-p_0)$ and $2s\ge4p^2/3$.

## 2. Stronger signed hom bounds and the cubic remainder

For a symmetric zero-diagonal weight matrix $X$, put $d_i=\sum_jX_{ij}^2$. If $\max x_e^2\le\theta S$, then
$$\sum_i d_i^2=2P_4+D_{\rm adj}\le S^2+P_4\le(1+\theta)S^2,$$
where $D_{\rm adj}$ is the ordered sum over distinct adjacent edges. The following improved bounds replace eight rows of the four-edge hom table in the threshold-40 proof. Edge strings use its convention.

| Edges | Bound on absolute hom sum |
|---|---|
| 01 01 01 01 | $2\theta S^2$ |
| 01 01 01 02 | $\sqrt{\theta(1+\theta)}S^{3/2}\sqrt R$ |
| 01 01 02 02 | $(1+\theta)S^2$ |
| 01 01 02 12 | $(1+\theta)S^2$ |
| 01 01 01 23 | $4\sqrt\theta S^{3/2}|L|$ |
| 01 01 02 13 | $\sqrt{2(1+\theta)}S^{3/2}\sqrt R$ |
| 01 02 03 12 | $\sqrt{2(1+\theta)}S^{3/2}\sqrt R$ |
| 01 01 02 34 | $2\sqrt{1+\theta}S\sqrt R|L|$ |

The first and third rows are $2P_4$ and $\sum d_i^2$. For the tripled wedge, the row-cube sum vector has norm at most $\sqrt{\theta S}\|d\|_2$; pair it with the row-sum vector. For the doubled triangle, $|(X^2)_{ij}|\le\sqrt{d_i d_j}\le(d_i+d_j)/2$. The disjoint triple and singleton factor and use $\sum|x_e|^3\le\sqrt{\theta S}S$. The two connected four-vertex bounds follow from $d^TXr$ and $\operatorname{diag}(X^3)^Tr$, since $\|X\|_{\rm op}\le\sqrt{2S}$ and $|(X^3)_{ii}|\le\|X\|_{\rm op}d_i$. The last is the doubled wedge times $2L$. All remaining rows and nonnegative sign flags are as in the earlier proof.

For each of the 23 loopless four-edge types, construct the rational coefficients $c_{H,j}$ by partitioning the eight endpoints of the ordered distinct oriented edges, taking loopless simple edge sets, then applying partition-lattice Moebius inversion over quotient vertices and dividing by $2^4$. Thus $J=\sum_H h_H\sum_j c_{H,j}q'_j$ with $q'_j=\binom{n-j}{k-j}/N$. This is precisely the exact aggregation in the preceding proof. At $p_0$ all 60 consecutive nonzero coefficient comparisons alternate and satisfy $p_0|c_{H,j+1}|\le |c_{H,j}|$. Since $q'_{j+1}\le p q'_j$ and $q'_j\le p^{j-2}$, the sum has the leading coefficient sign and magnitude bounded by the leading term. Discard negative-leading nonnegative hom terms. Replace each other term by its bound above or the unchanged earlier bound. On writing $S=A^2,R=B^2/p,|L|=C/p$, divide by $p$ and replace all remaining nonnegative powers of $p$ by powers of $p_0$ (odd half-powers use $t$). This defines the explicit nonnegative-coefficient quartic $J_\theta(A,B,C)$ from the checker and gives $J\le p_0J_\theta$. Square roots in the table are rounded *up* by rational integer-square-root tests with denominator 10000.

For the dominant-edge argument we also need the ordered distinct residual triple $T_e$, conditioned on inclusion of $e$. Its first three components (0, 1, 2 outside edges) use exactly equations (5)--(7) and the displayed polynomials $P_0,P_1,P_2$ of the threshold-40 proof, now with $p_0=1/22$, $t,z_0$ above and $d_{\sqrt2}=10/7$. Those termwise bounds use only $q_j\le p^j$, nonnegative inclusion differences and the two outside-energy bounds, not $p_0=1/40$. For the all-outside component use the same signed hom expansion with six endpoints, three distinct edges and division by $2^3$. The eight possible hom bounds are:

| Edges | Absolute bound |
|---|---|
| 01 01 01 | $2S^{3/2}$ |
| 01 01 02 | $\sqrt2 S\sqrt R$ |
| 01 02 12 | $2\sqrt2 S^{3/2}$ |
| 01 01 23 | $4S|L|$ |
| 01 02 03 | $R^{3/2}$ |
| 01 02 13 | $\sqrt2\sqrt S R$ |
| 01 02 34 | $2R|L|$ |
| 01 23 45 | $8|L|^3$ |

These are respectively the triple edge, doubled wedge, triangle trace, doubled edge times isolated edge, star, path $r^TXr$, wedge times edge, and matching. Use the same norm bounds as above (here $\theta=1$); all signs may be ignored. The 13 consecutive coefficient comparisons alternate at $p_0$. With $q_j\le p^j$ divide the bound by $p^{3/2}$, substitute $A,B_z,C_z$ for the outside energies, and replace nonnegative powers by the same rational upper bounds. Denote the sum of this cubic and $P_0,P_1,P_2$ by $T(A,B,C)$. Then $|\mathbb E[T_e\mid e\subset W]|\le p^{3/2}T$. This signed bound avoids the less precise absolute fourth-moment estimate for the outside cubic.

## 3. Strict gap certificates, separating dominant and non-dominant weights

Take $\gamma=56/125$, $\lambda=563/625$ (so $\lambda^2\le\gamma/(1-\gamma)$). Set
$$X_0=(1-p_0)B^2+(2/3)C^2,\qquad Y_0=2p_0 A^2.$$
All parameters below are rational.

**Non-dominant case:** $\max x_e^2\le\gamma S$. Use $\alpha=81/1000,\ \beta=2/25$ in the gap coefficients, and $\epsilon=76/125,\eta=517/1000,\eta_c=627/1000$. Here $A,B,C$ refer to the full array. We have $D\ge(1-\gamma)A^4$. From $\|r(x^e)\|^2=\|r(x)-x_e(\mathbf e_a+\mathbf e_b)\|^2$ and scalar Young bounds,
$$
pU\ge(1-\eta)A^2B^2-2(1/\eta-1)\gamma p_0A^4,\qquad
p^2V\ge(1-\eta_c)A^2C^2-(1/\eta_c-1)\gamma p_0^2 A^4.
$$
Also $A_0^2\ge(1-\epsilon)X_0^2-(1/\epsilon-1)Y_0^2$; apply Young to its actual positive quadratic part and negative term before bounding them. Therefore the gap is at least the homogeneous quartic
$$
\begin{aligned}
P={}&(1-\epsilon)X_0^2-(1/\epsilon-1)Y_0^2+d(1-\gamma)A^4-p_0J_\gamma\\
&+u[(1-\eta)A^2B^2-2(1/\eta-1)\gamma p_0A^4]\\
&+v[(1-\eta_c)A^2C^2-(1/\eta_c-1)\gamma p_0^2A^4].
\end{aligned}
$$

**Dominant case:** choose a largest coefficient with magnitude $a$, set $y=x^e$, and now let $A,B,C$ refer to $y$. Then $a\ge\lambda A$; write $a=\lambda A+E$ with $E\ge0$. In particular $P_4(y)\le a^2A^2$, so $D\ge a^2 A^2+A^4$. Moreover $pU\ge a^2 B^2$, $p^2V\ge a^2C^2$. Pure fourth terms of $a$ cancel in the normalized quadratic correction; explicitly,
$$A_0(x)-A_0(y)=2x_e[(p-s)(r_a(y)+r_b(y))+sL_y],$$
whose magnitude is at most $2a(z_0 B+p_0C)$. Use $\alpha=183/1000,\beta=2/25$ in this case's $d,u,v$ and $\epsilon_d=783/1000$. Thus $A_0(x)^2\ge(1-\epsilon_d)X_0^2-(1/\epsilon_d-1)(Y_0+2a(z_0B+p_0C))^2$. Ordered distinct quartets contain $e$ at most once; exactly $J(x)=J(y)+4x_e\mathbb E[T_e\mid e\subset W]$. Combining gives the gap lower bound
$$
\begin{aligned}
H={}&(1-\epsilon_d)X_0^2-(1/\epsilon_d-1)(Y_0+2a(z_0B+p_0C))^2\\
&+d(a^2A^2+A^4)+u a^2B^2+v a^2C^2-p_0J_1-4a p_0t T.
\end{aligned}
$$

## 4. Exact finite certificates

The [standalone checker](../sims/linear_threshold_22_agent14.py) constructs every rational coefficient by the partition sums and displayed polynomial formulae. It checks all six gap coefficients are positive, 60 quartet and 13 triple alternating comparisons, and the following two certificates:
- Every one of the 13,203 coefficients of $(A+B+C)^{157}P$ is strictly positive.
- Write $H=H_0+EH_1+E^2H_2$, $Z=A+B+C$. Expand $Z^{187}H_0,Z^{188}H_1,Z^{189}H_2$ in the same 18,528 monomials of degree 191. For every monomial, its coefficient triple $(a_i,b_i,c_i)$ satisfies $a_i,c_i>0$ and either $b_i\ge0$ or $b_i^2<4a_ic_i$.

For $Z>0$, the second certificate gives positivity of $Z^{187}H$, because each corresponding coefficient is the positive quadratic $a_i+b_i(E/Z)+c_i(E/Z)^2$ for all $E\ge0$. This is a coefficientwise quadratic certificate, not an assertion that the coefficients of $H$ itself are nonnegative. At least one pure monomial is positive when $Z>0$. The first certificate likewise gives $P>0$ for a nonzero array. Hence every array with at least two nonzero weights has a strictly positive gap. One or zero nonzero weights gives exact equality directly. This proves the theorem.

Reproduction: Python 3 standard library only, no float, optimizer, SciPy, or external data:
~~~sh
python3 problems/mckay-edge-fourth-moment/sims/linear_threshold_22_agent14.py
~~~
Observed output on 2 Dec 2026:
~~~
alternating coefficient comparisons: (60, 13) positive gap coefficients: 6
Non-dominant positive coefficients: 13203
Dominant coefficientwise positive quadratics: 18528
PASS: n>=22(k-2)+2, k>=5; equality only support <=1
~~~

Numerical searches at constants 20 and 21 failed to yield a certificate in this parameterization; they are not counterexamples to the theorem with those thresholds. The original source-status gate (external submission #117281 still uninspected) and independent mathematical review remain unresolved. No verified-problem count increment.
