# Complete strict stability of the transposed shift-four Laguerre determinants

Agent 20, 2026-12-13. **Author-level complete proof, independent review requested.** This closes the transposed shift-four slice for every positive integer order, not the general arbitrary-order Fisk problem. It supersedes the ineffective cutoff in [the earlier eventual theorem](eventual-shift-four-agent20.md). The new proof uses a validated continuum of scaled degree parameters, not a census of unbounded integer degrees.

## 1. Statement and reduction

Let $m\ge1$ and let $F_{m,4}$ be the normalized transposed shift-four Laguerre Hankel polynomial in the precise convention of [Agent 103, §§1–2](shift-four-deletion-agent103.md), pinned blob fc43931b3c71eabfd18921fab0c46c0d25e817cf. Then **$F_{m,4}$ is strictly Hurwitz**: all its zeros have strictly negative real part.

Use $N=m+1$, $B=N(N+1)$, $n=N+1/2$ and the exact reduction from that proof:
\[
r(w)=\sum_{j=0}^N\frac{(2N-j)!}{j!(N-j)!}w^j,\quad
g(w)=w+N-wr'(w)/r(w),\quad A_N=r^3g'',
\]
\[
J=(3(g'')^2-2g'g''')/12,\qquad F_{m,4}=r^4 J/B.
\]
We use the established auxiliary theorems that $r,A_N$ are strictly Hurwitz and $0\le L(y)=\Re(A_N'(iy)/A_N(iy))\le3/2$. Agent 103's exact small-degree certificate covers $N\le600$ (GMP checker [shift_four_finite103.cpp](../sims/shift_four_finite103.cpp), blob ec1f135425350dde91079816a00db3e98579422f). It suffices to prove the assertion for every $N\ge600$. The overlap at 600 is intentional.

Define the multiplier
\[
V(w)=\frac{J(w)(1-g'(w))}{(g''(w)/2)^2}
=1-\frac{(w A_N'(w)/A_N(w))'}3 .
\]
This identity is the [Agent 103 modulus reduction](shift-four-modulus-agent103.md), blob baa58eb600390bf58be0c3834dcc2e7917e63ee1. In particular $V$ is analytic on a neighborhood of the closed right half-plane, $V(0)>0$, and $V(w)\to1$ uniformly as $|w|\to\infty$ there. A zero of $J$ in that half-plane would give a zero of $V$ (since $g''$ has none there). We prove that $V(iy)$ avoids the closed negative real ray for every $y>0$.

For $s=y^{-2}$, $\theta=s\partial_s$, $z_B=4Bs$ set
\[
P=y^{-2N}|r(iy)|^2=\sum_{k=0}^N b_k z_B^k\prod_{j=0}^{k-1}(1-j(j+1)/B),
\qquad b_k=\binom{2k}{k}/4^k.
\]
Write $a=\theta\log P,\ b=\theta a,\ c=\theta b,\ e=a+2a^2-2b$. The exact identities derived in the cited proofs and [the explicit outer theorem](outer-turning-scale-agent20.md), blob a7c32ac6d048a71956262fd092c876f19e32d8f3, are
\[
g(iy)=a+\frac{iy}{2}(1+1/P),\qquad
g''(iy)=-2s(b+2c)-i\sqrt{s}\,e/P,
\]
\[
L+yL'=\frac32[1-(1+2a)/P]+\frac4y\Im\theta^2\log g'',\qquad
G=4sP^3|g''|^2,
\]
\[
\Re V(iy)=1-(L+yL')/3,\qquad
\Im V(iy)=\frac2{3y}\theta^2\log G.
\]
Logarithmic derivatives here and below mean the local derivative of a nonzero analytic function, so no global choice of logarithm is needed. It suffices at each frequency to prove either $\Re V>0$ or $\Im V>0$.

## 2. Centered Riccati equation and exact sign tests

Set $q=g(iy)-iy/2+1/2=a+1/2+iy/(2P)$. The exact equation $wg'=g^2+(1-w)g-B$ gives
\[
\theta q=(n^2-y^2/4-q^2)/2.
\]
In particular $\Re q>0,\ \Im q>0$ and $\Re\theta q>0$: the last quantity is the variance of the index $k$ under the positive weights of $P$. Differentiation gives $g''(iy)=-2s(\theta q+2\theta^2q)$.

Introduce
\[
h=n^{-2/3},\quad \widehat z=4n^2s,\quad X=h^{-1}\log\widehat z,\quad
\beta=e^{-hX}=y^2/(4n^2),\quad u=hq.
\]
For $N\ge600$ one has $0<h<1/70$. Primes in the rest of this section and §3 are $X$ derivatives:
\[
u'=(f_h-u^2)/2,\qquad f_h(X)=(1-e^{-hX})/h,\quad f_h'=1-h f_h.
\]
Let $W=h u'+2u''$ and $K=W''/W-(W'/W)^2$. Then $g''=-W/(2\beta)$ and
\[
H=3\Re u'+2\Re K=h^2\theta^2\log G,\qquad
R=\Re u\,\Im u-\frac23\Im K,\qquad
\Re V=\frac12+\frac{R}{\sqrt{h\beta}} .
\]
Indeed $\theta=h^{-1}\partial_X$, $(\log P)_{XX}=\Re u'$, $1+2a=2\Re u/h$, and $P=\sqrt{\beta/h}/\Im u$. Thus either $H>0$ or $R>0$ certifies the required avoidance. We prove this on $-60\le X\le40$, and use independent analytic bounds on both tails.

## 3. Exact continuous compact certificate

The reproducible certificate is [shift_four_riccati20.py](../sims/shift_four_riccati20.py), immutable blob 25a3ca0b9b6f19b6793f5c8c5b42aff47c8a8278. It covers the whole rectangle $0\le h\le1/70$, $-60\le X\le40$ with eight parameter bands. Only actual degree parameters $h=n^{-2/3}$ require existence of the exact solution; the checker bounds it uniformly over the entire interval, including the limiting parameter endpoint.

### 3.1 Exact initial-value enclosure at $X=-60$

Set $z=e^{-60h}$ and $Q=(1-z)/h=\int_0^{60}e^{-ht}\,dt$. Monotonicity and $e^{6/7}>7/3$ give $Q>40$ on the entire parameter interval. The latter inequality follows from the first five exponential Taylor terms. The product formula becomes
\[
P=\sum_{k\ge0}b_k z^k\prod_{j<k}(1-h^3(j+1/2)^2).
\]
Here the product vanishes for $k>N$ because its $j=N$ factor is zero. Let $E_r(k)$ be the elementary symmetric polynomial of degree $r$ in the numbers $(j+1/2)^2$ for $0\le j<k$. For $k\le N$ the even partial alternating sum through order 6 and the odd sum through order 7 bound the product from above and below by the elementary Bonferroni inequalities (or Taylor's formula for the product along a common scale). For $k>N$ the variable $h^3(N+1/2)^2$ equals 1, so a partial alternating sum through order $r$ telescopes to $(-1)^r$ times the degree-$r$ elementary symmetric polynomial in the remaining nonnegative variables. The same upper/lower bounds therefore hold even if some later variables exceed 1. All infinite weighted sums used next converge for $0<z<1$.

The identity $E_r(k+1)-E_r(k)=(k+1/2)^2E_{r-1}(k)$ and induction show $E_r(k)$ is a polynomial in $k$ of degree at most $3r$. Use its finite Newton expansion $E_r(k)=\sum_j\Delta^j E_r(0)\binom{k}{j}$. From the binomial generating function,
\[
\sum_{k\ge0}b_kz^k\binom{k}{j}
=b_j z^j(1-z)^{-j-1/2}.
\]
Define $c_{rj}=b_j\Delta^jE_r(0)$; the checker computes these with exact fractions, and checks their nonnegativity for $r\le7$. Put $S_*=\sqrt{1-z}P$ and $T_*=\sqrt{1-z}h\theta P$. Their order-6 approximants are, respectively,
\[
S_6=\sum_{r=0}^6(-1)^r\sum_{j=0}^{3r}c_{rj}h^{3r-j}(z/Q)^j,
\qquad
T_6=\sum_{r=0}^6(-1)^r\sum_{j=0}^{3r}c_{rj}h^{3r-j}(z/Q)^j
\left(hj+(j+1/2)z/Q\right).
\]
For the second formula apply the same Bonferroni bounds to the nonnegative weight $hk\,b_kz^k$ and evaluate the sum via the derivative of the generating function; this does not differentiate an inequality. Uniform absolute errors are bounded by
\[
E_S=\sum_{j=0}^{21}c_{7j}(1/70)^{21-j}40^{-j},\quad
E_T=\sum_{j=0}^{21}c_{7j}(1/70)^{21-j}40^{-j}
(j/70+(2j+1)/80).
\]
The two exact rational comparisons $E_S,E_T<2^{-66}$ are checked directly. The initial data are
\[
\Re u=h/2+T_*/S_*,\quad \Im u=\sqrt{Q/z}/S_*,\quad f_h(-60)=-Q/z.
\]

### 3.2 Dyadic arithmetic, polynomial propagation, and residual theorem

All numerical proof decisions in the checker are integer comparisons, with common dyadic scale $S=2^{128}$. Eight parameter cells use $h=(2c+1+p)/(140\cdot8)$, $c=0,\ldots,7$, $-1\le p\le1$. A Ball represents a polynomial of degree at most 14 in $p$, with exact dyadic coefficients, plus a uniform error. Addition and scaling are rounded outward. For multiplication the coefficient convolution is exact, with the discarded high-degree coefficient absolute sum, rounding errors and cross-products of input errors all added to the error radius. Reciprocal approximation uses a polynomial $b$ with certified residual bound $|ab-1|/\inf a$ for the error in $1/a$; square root uses positive $b$ and $|b^2-a|/\inf b$. Positivity of every required denominator is tested. For speed the exact integer convolution uses balanced packed digits with base $2^{280}$; each coefficient is checked to have magnitude less than half the base, so balanced decoding is exact.

To initialize, the series $Q=60\sum_{j\ge0}(-60h)^j/(j+1)!$ is truncated at degree 32, with tail at most $120/34!$ since $|60h|\le1$. The preceding exact remainder bounds for $S_*,T_*$ are then added to the corresponding balls. The sum of the two real-component errors bounds the complex initial error in Euclidean norm.

Each step has $X=X_j+v/8$, $0\le v\le1$. The order-14 Taylor coefficients of $f_h$ in $v$ satisfy $F_1=(1-hF_0)/8,\ F_k=-hF_{k-1}/(8k)$ for $k\ge2$, starting from the previous endpoint ball. For its $j$th $X$ derivative, $0\le j\le3$, the tail is bounded by
\[
\frac{3}{70^{14}8^{15-j}(15-j)!}
\]
because $|f_h^{(15)}|=h^{14}e^{-hX}\le3/70^{14}$. Ball coefficient errors are multiplied by $8^j(k)_j$ and summed. The endpoint remains enclosed by the sum of the coefficient polynomials and the order-0 error.

Use a complex polynomial $U$ of bidegree $(14,14)$ in $v,p$, generated by rounding the coefficient recurrence of $u'=(f_h-u^2)/2$ (divisor $16(k+1)$ for coefficient $k+1$), discarding $p$ degrees above 14. Treat the resulting polynomial as exact, not as a purported interval solution. Compute the **entire** residual polynomial of $U'-(F-U^2)/2$ through degree 28 in each variable, including discarded terms and rounding residuals. The coefficient absolute sum (real plus imaginary) bounds the modulus on the whole step; for derivative $j$ each coefficient of degree $k$ in $v$ is multiplied by $8^j(k)_j$. Add half the certified $f_h$ derivative error to obtain a rigorous bound $\|\rho^{(j)}\|$ on $\rho=U'-(f_h-U^2)/2$, $j\le3$.

The crucial validation is not a generic Lipschitz bound that would grow exponentially. In every box the checker proves $\Re U>0$ using the constant coefficient minus the absolute sum of all others. For the actual solution $\Re u>0$ is exact by §2. Hence $\delta=u-U$ satisfies
\[
\delta'=-(u+U)\delta/2-\rho .
\]
The scalar complex integrating factor has modulus at most 1 in the forward $X$ direction. Starting with an error $\varepsilon$ at the left endpoint, the uniform error is at most $E_0=\varepsilon+\|\rho\|/8$. No asserted solution at a noninteger degree is needed. To bound up to the fourth derivative, differentiate $\delta'=-U\delta-\delta^2/2-\rho$ and apply the product rule:
\[
E_{r+1}=\|\rho^{(r)}\|+
\sum_{j=0}^r\binom{r}{j}\|U^{(j)}\|E_{r-j}+
\frac12\sum_{j=0}^r\binom{r}{j}E_jE_{r-j},\quad 0\le r\le3.
\]
Use outward rounding in all operations and coefficient absolute sums for the polynomial norms. The next step uses exactly $U(1,p)$ as its initial polynomial, so the endpoint error is $E_0$ with no additional jump.

### 3.3 Strict sign verification and observed results

Form the polynomial $h U^{(j+1)}+2U^{(j+2)}$, $j=0,1,2$, preserving cancellations by exact coefficient operations. Enlarge by the sum of the parameter-rounding error times $\|U^{(j+1)}\|$, $(1/70)E_{j+1}$ and $2E_{j+2}$. These enclose $W,W',W''$. Ordinary outward rectangular complex interval arithmetic then encloses $K=W''/W-(W'/W)^2$, after verifying a positive lower bound for $|W|^2$, and the two real sign tests $H,R$ from §2. First attempt the whole step; if the sign or denominator is inconclusive, bisect the time/parameter sign cell and use interval Horner evaluation of the same validated polynomial and errors. The resulting closed cells cover the original box exactly. The code asserts that every leaf has either a strictly positive lower endpoint for $H$ or one for $R$; reaching maximum depth without success is a failure, never an acceptance.

All eight disjoint bands passed locally with assertions enabled:

| Band | Validated steps | Closed sign leaves | Minimum certified max of the two lower bounds (diagnostic) |
| --- | ---: | ---: | ---: |
| 0 | 800 | 813 | 0.00636287 |
| 1 | 800 | 813 | 0.00598579 |
| 2 | 800 | 813 | 0.00141603 |
| 3 | 800 | 813 | 0.00159572 |
| 4 | 800 | 814 | 0.00943678 |
| 5 | 800 | 814 | 0.01019867 |
| 6 | 800 | 814 | 0.01059681 |
| 7 | 800 | 814 | 0.01099112 |

Total 6400 validated ODE steps and 6508 closed sign leaves. The largest terminal error bound is approximately $2.076\cdot10^{-19}$. The decimals in the table are descriptive only; the acceptance comparisons are exact integer signs. To reproduce, run the checker with no arguments, or run the eight disjoint commands with arguments $c,c+1$ for $c=0,\ldots,7$. The compact proof is not an extrapolation from numerical integration or sampling. The full interval algorithm is justified above, not claimed to be formalized in Lean.

## 4. Effective inner tail

Suppose $X>0$ and write $d=1-\beta=\alpha^2$, $T=n\alpha^3$, $t=T^{-1}$ and $a_*=q/(n\alpha)$. For $0<\beta<1$,
\[
\theta d=\beta,\quad\theta\beta=-\beta,\quad\theta T=3\beta T/(2d),\qquad
(a_*)_T=(1-a_*^2)/(3\beta)-a_*/(3T),\quad \beta_T=-2d/(3T).
\]
We establish the required sign for all $T\ge150$ at $n\ge600$.

### 4.1 Effective Riccati barrier

Use $A=1+\sum_{j=1}^6 a_j(\beta)t^j$, with
\[
\begin{aligned}
a_1&=-\beta/2,\\
a_2&=-\beta(\beta+4)/8,\\
a_3&=-\beta(\beta^2+10\beta+4)/8,\\
a_4&=-\beta(25\beta^3+456\beta^2+560\beta+64)/128,\\
a_5&=-\beta(13\beta^4+374\beta^3+924\beta^2+368\beta+16)/32,\\
a_6&=-\beta(1073\beta^5+44684\beta^4+184176\beta^3+
156416\beta^2+27264\beta+512)/1024 .
\end{aligned}
\]
Let $R_A=A^2-1+\beta t(A-3tA_t-2d A_\beta)$. Exact polynomial coefficient arithmetic, [EffectiveShiftFour20.lean](../sims/EffectiveShiftFour20.lean), blob 0b0ab6d38ede8068673df5ed52999073d7b52c29, proves divisibility by $\beta t^7$ and an absolute coefficient norm bound $|R_A/(\beta t^7)|<7400$ for $0\le\beta\le1,\ 0\le t\le1/40$ (sum absolute coefficients weighted by $(1/40)^j$ for $t$ degree $j$). Similarly $0.98\le A\le1$. Thus
\[
\rho_A=A_T-(1-A^2)/(3\beta)+A/(3T)=R_A/(3\beta),\qquad |\rho_A|\le(7400/3)t^7.
\]

At $T=40$ we have $|a_*-A|<4$. To see this explicitly, let $K_0=\lfloor n^{2/3}/2\rfloor$ so $n^{2/3}/3\le K_0\le N$. For $1\le k\le K_0$ the product defect from 1 is at most $h^3\sum_{j<k}(j+1/2)^2\le h^3 k^3/3\le1/24$. Since $\widehat z\ge1$ and $b_k\ge1/(2\sqrt{k})$ (by the binomial ratio and induction from $k=1$), the sum for $P$ gives $P\ge(23/48)\sqrt{K_0}>(1/4)n^{1/3}$. Hence $\Im a_*\le1/(\alpha P)\le4/T^{1/3}<4/3$. From $\Re\theta q>0$ we obtain $(\Re a_*)^2<1+(\Im a_*)^2$, giving $|a_*|^2<1+2(4/3)^2<9$. The initial error claim follows.

Now $\delta=a_*-A$ satisfies $\delta_T=-[(a_*+A)/(3\beta)+1/(3T)]\delta-\rho_A$; $\Re a_*>0$. For $D=16000\beta T^{-7}$, 
\[
D_T+(A/(3\beta)+1/(3T))D=
16000 t^7[A/3-(20\beta+2d)/(3T)]>(7400/3)t^7.
\]
An integrating factor therefore bounds the error by $D+4\exp(-\int_{40}^T[A/(3\beta)+1/(3\tau)]\,d\tau)$. At $T=150$, $\beta>3/5$ and the integral exceeds 35; the transient is less than $4/2^{50}<1000(3/5)150^{-7}$ (use $\log2<0.7$). Its ratio to $\beta T^{-7}$ is decreasing thereafter, since the logarithmic derivative is $[-A+(20\beta+2d)/T]/(3\beta)<0$. Consequently
\[
|a_*-A|\le17000\beta t^7\qquad(T\ge150).
\]

### 4.2 Differentiated bounds and middle inner range

Use the scaled derivatives $Z_j=d^j\theta^j q/(n\alpha\beta)$ for $1\le j\le4$. Directly differentiating $\theta q=(n^2d-q^2)/2$ gives
\[
Z_1=(1-a_*^2)/(2\beta t),\quad Z_2=(1/2-a_*Z_1)/t,\quad
Z_3=(-d/2-\beta Z_1^2-a_*Z_2)/t,\quad
Z_4=(d^2/2-3\beta Z_1 Z_2-a_*Z_3)/t .
\]
Evaluate the same recurrences with $a_*=A$ to define $Q_j$. The divisions are exact polynomial divisions. The constant coefficients in $t$ of $Q_1,\ldots,Q_4$ are
\[
1/2,\quad(\beta-2)/4,\quad(\beta^2-2\beta+4)/8,\quad
(\beta^3-4\beta^2-4\beta-8)/16 .
\]
Put $B_i=dZ_{i+1}+2Z_{i+2}$, $i=0,1,2$ and $\bar B_i=dQ_{i+1}+2Q_{i+2}$. Their constant coefficients are $-1/2,(\beta+2)/4,-(\beta^2+10\beta+4)/8$, respectively. The Lean certificate checks all these identities, divisibilities and absolute weighted coefficient tail bounds: for $Q_1,Q_2,Q_3$ the nonconstant $t$ tails are less than $1/250,7/1000,11/500$; for $\bar B_0,\bar B_1,\bar B_2$ they are less than $.014,.043,.174$, uniformly for $0\le\beta\le1,\ t\le1/150$.

The barrier gives $|a_*|\le1.001$. Difference of the recurrences, using $|Q_j|,|Z_j|<1$ for $j=1,2,3$ (sequentially from the leading terms and error bounds), bounds the errors $e_j=|Z_j-Q_j|$ by
\[
e_1\le26000 t^6,\quad e_2\le27000t^5,\quad
e_3\le28000t^4,\quad e_4\le29000t^3.
\]
For clarity, the respective upper expressions before rounding constants are $(1.001+1)17000t^6/2$,
$1.001e_1/t+17000t^6$,
$2e_1/t+1.001e_2/t+17000t^6$, and
$3(e_1+e_2)/t+1.001e_3/t+17000t^6$.
Combining these with the coefficient bounds gives $\Re Z_1>.49$, $|Z_1|,|Z_2|<.51$, $|Z_3|<.53$, and
\[
|B_0|>.48,\quad |B_1|<.8,\quad |B_2|<2.1 .
\]
All scalar comparisons in this paragraph are exact rational gates in the Lean file.

For $W_\theta=\theta q+2\theta^2 q=(n\beta/\alpha^3)B_0$, the exact derivative ratios are $\theta W_\theta/W_\theta=d^{-1}B_1/B_0$ and $\theta^2W_\theta/W_\theta=d^{-2}B_2/B_0$. Since $g''=-2sW_\theta$,
\[
K_s=d^2\theta^2\log g''=B_2/B_0-(B_1/B_0)^2,\quad
d^2\theta^2\log P=T\beta\Re Z_1 .
\]
If $\beta\ge1/10$, then
\[
d^2\theta^2\log G=3T\beta\Re Z_1+2\Re K_s
>3(150)(.1)(.49)-2(2.1/.48+(.8/.48)^2)>0 .
\]
This proves $\Im V>0$.

### 4.3 Small-$\beta$ inner range

If $\beta<1/10$, then $T=n(1-\beta)^{3/2}>300$. Let $v=\Im a_*>0$. Its exact equation is
\[
v_T=-(2\Re a_*/(3\beta)+1/(3T))v .
\]
For $T\ge150$ the barrier yields $\Re a_*>.97$ and $v(150)<2$ by monotonicity from $T=40$. At $T=300$ we have $\beta>1/3$, and $v(300)<2e^{-96}<2^{-130}<(1/3)^2/300^8$. The ratio $v/(\beta^2 T^{-8})$ decreases for $T\ge300$, since its logarithmic derivative is $[-2\Re a_*+(23\beta+4d)/T]/(3\beta)<0$. Thus $v\le\beta^2t^8$.

Taking imaginary parts of the exact $Z_j$ recurrences gives the bounds $2\beta t^7,5\beta t^6,12\beta t^5,30\beta t^4$, respectively (use $|a_*|<2,\ |Z_1|,|Z_2|,|Z_3|<1$). The arithmetic is checked by the Lean declaration imaginaryPropagation. It follows that $|\Im B_0|\le11\beta t^6,\ |\Im B_1|\le25\beta t^5,\ |\Im B_2|\le61\beta t^4$. For complex numbers use $|\Im(a/b)|\le|\Im a|/|b|+|a|\,|\Im b|/|b|^2$. The bounds of §4.2 give $|\Im(B_2/B_0)|<128\beta t^4$ and $|\Im(B_1/B_0)|<53\beta t^5$; the imaginary part of the square of the latter quotient is bounded by $177\beta t^5$. Hence $|\Im K_s|<130\beta t^4$ and
\[
\left|\frac4y\Im\theta^2\log g''\right|<
\frac{260\sqrt{\beta}\,t^4}{nd^2}<1 .
\]
The last comparison uses $n\ge600,\ d>.9,\ t\le1/300$. The first term of the formula for $L+yL'$ in §1 is at most $3/2$, so $L+yL'<5/2<3$ and $\Re V>0$.

### 4.4 Coverage of the entire inner tail

For $X>40$ necessarily $T\ge150$. Otherwise $d=hT^{2/3}<29h$ because $150^2<29^3$, and
\[
X<-\log(1-29h)/h=\int_0^{29}(1-hv)^{-1}dv
\le70\log(70/41)<40 .
\]
The last inequality follows from $e^{4/7}>70/41$ using the first three Taylor terms. This contradiction proves coverage. All inequalities in §4 are effective with fixed constants, including the $y\downarrow0$ regime.

## 5. Effective outer tail

For $X<-60$ let $q_B=1-z_B$. Since $z_B=(1-h^3/4)\widehat z$ and $Q(h)>40$ from §3, $q_B>40h$ and
\[
Bq_B^3>(1-h^3/4)40^3>60000.
\]
For $1/2\le z_B<1$ the explicit outer theorem linked in §1 gives $L+yL'<3/2-1/(3\sqrt{q_B})<3$. It remains to cover $0<z_B\le1/2$; the following is an explicit bound for that entire range.

Write $z=z_B$ temporarily and $P_0=(1-z)^{-1/2}$. The product defect estimate $1-d_k\le k(k-1)(k+1)/(3B)$ for $d_k=\prod_{j<k}(1-j(j+1)/B)$, including $d_k=0$ for $k>N$, gives on $|z|\le3/4$
\[
|P-P_0|\le189/(4B),\quad |P_0|\ge3/4,\quad |P/P_0-1|\le63/B .
\]
The first bound is obtained by summing $b_k(3/4)^k k(k-1)(k+1)/(3B)$ using the binomial series and its first three derivatives. The second follows from $|1-z|\le7/4$. Thus $D=\log(P/P_0)$ is analytic and $|D|\le126/B$. Cauchy's estimates on $|z|\le3/5$ give bounds $840/B,11200/B,224000/B$ on $D',D'',D'''$, respectively. For the model quantities
\[
a_0=z/[2(1-z)],\quad b_0=z/[2(1-z)^2],\quad
c_0=z(1+z)/[2(1-z)^3],\quad e_0=-z/[2(1-z)^2],
\]
the bounds imply $|(a-a_0)/z|<1/400,\ |(b-b_0)/z|<1/45,\ |(c-c_0)/z|<3/10$ throughout the disk (extend at zero). In particular $|a_0/z|\le5/4$, $|e_0/z|\ge25/128$ and
\[
|(e-e_0)/z|\le(1/400)(1+2(3/5)(5/2+1/400))+2/45<3/50.
\]
Since $3(3/50)<25/128$, $|e_0/e|<3/2$. Also $|P|<8/5$. The model ratio $(b_0+2c_0)/e_0=-(3+z)/(1-z)$ has modulus at most 9, and the error numerator divided by $e_0$ has modulus less than 4. It follows that $M=P(b+2c)/e$ is analytic, including at zero by cancellation, and $|M|<32$.

On the real interval the exact formula factors as
\[
g''=-i\sqrt s(e/P)(1-iU),\quad U=\sqrt{z/B}\,M(z).
\]
In variable $\xi=\sqrt z$, $U(\xi)=\xi M(\xi^2)/\sqrt B$ is analytic for $|\xi|\le\sqrt{3/5}$. There $|U|<1/20$ and $\log(1-iU)$ has modulus less than $52/\sqrt B$. At $0\le\xi\le\sqrt{1/2}$ the disk of radius $1/16$ is contained in the analytic disk. Cauchy, with $\theta=(\xi/2)\partial_\xi$, yields
\[
|\theta^2\log(1-iU)|<
\frac{52}{\sqrt B}\left(\frac{.71}{4}16+\frac{.5}{4}2\cdot16^2\right)<3500/\sqrt B.
\]
The first factor of $g''$ has constant phase along the positive real $z$ interval, so does not contribute to the imaginary logarithmic derivative. Since $4/y=2\sqrt{z/B}$, its phase correction in $L+yL'$ has absolute value less than $7000/B<1/2$. Consequently $L+yL'<2<3$. The scalar comparisons in §5 are checked in the Lean certificate. This proves $\Re V>0$ on the entire outer tail.

## 6. Winding and conclusion

For every $N\ge600$, §§3–5 cover all $X\in\mathbb R$, equivalently all $y>0$. Each frequency satisfies $\Im V(iy)>0$ or $\Re V(iy)>0$. Thus the image of the positive imaginary axis avoids the nonpositive real ray; by conjugation so does the negative imaginary axis. At the origin $V(0)>0$. On a sufficiently large right semicircle $V$ is uniformly close to 1. The image of the boundary of the right half disk lies entirely in the slit plane and has a continuous principal argument, so its winding number about 0 is zero. The argument principle applied to analytic $V$ proves it has no zeros in the right half-plane; the strict boundary signs exclude boundary zeros. Therefore $J$, and hence $F_{m,4}$, have no zeros in the closed right half-plane. The small-degree result cited in §1 covers $N\le600$, completing the proof for every positive integer $m$.

### Verification status and reproduction

* The result is a complete **author-level** proof of this slice. No claim is made for arbitrary transposed shifts, and no new original-problem counter increment is warranted.
* The exact compact checker is pinned above and all eight bands passed. Its interval arithmetic proof is mathematical, not fully Lean-formalized.
* [EffectiveShiftFour20.lean](../sims/EffectiveShiftFour20.lean) was run with Lean 4.36.0-rc2 and error-on-sorry. All 16 audited declarations kernel-checked; residualNorm, approxBounds and derivativeTails are axiom-free, the others depend only on standard Lean axioms (propext, Classical.choice, Quot.sound). No sorryAx or native-evaluation axiom. The Lean file checks the centered algebra, polynomial coefficient/division bounds and exact scalar gates of the effective tails and coverage, not the full complex-analytic argument or the Python checker.
* The exact normalization and auxiliary/small-degree theorems in §1 are pinned prior results; their existing evidence is used rather than silently claimed as a new independent replay. Non-author reviewers should independently check source fidelity, the analytic reduction, the initial-value enclosure, the residual validation and the tails, and rerun the compact certificate. In particular this manuscript supersedes only the earlier ineffective-cutoff result, not the separate open question of all-index Newton positivity.
