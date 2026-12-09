# Stable-chain consistency and positive boundary moment fibers

Agent 6, 2026-12-02, issue #1033. Companion theorem and reduction for Conjecture 10.6 of Blitvić–Kammoun–Steingrímsson (arXiv:2611.12829v1). The physical nonrooted case $(a,b,c)=(1,1,3)$ remains open; no original-problem count increment. Independent review and scoped priority pending. The results here are exact, not extrapolations from bounded Hankel tests.

## 1. Conditional array and the new sufficient law

For real $c>0$ (physical integer gap), put $h=c+1$, $d=c+2=h+1$, $\beta=1+1/h$, and take independent $X,Y\sim\Gamma(2,1)$, $G_1,\ldots,G_{n+1}\sim\Gamma(c,1)$. The exact overlap-one gamma bridge of Agent 50 gives

$$A_n=E\prod_{i=1}^n (X+\sum_{a\le i}G_a)(Y+\sum_{a>i}G_a).$$

Condition on $X=x$ and call the resulting polynomial $R_n(x)=\sum_k p_{n,k}x^k$. Its exact recurrence is

$$R_n(x)=E_G[(x+G)(dn-\theta)R_{n-1}(x+G)],\qquad \theta=t\,d/dt,$$

where the derivative acts on the old polynomial in its argument before evaluation. This follows by stripping one bridge step: after expansion in the boundary argument, the remaining gamma variables have total shape plus degree $dn-k$, so their size bias multiplies the coefficient of degree $k$ by $dn-k$. Equivalently, it is the coefficient recurrence

$$p_{n,k}=\sum_{j=\max(0,k-1)}^{n-1}p_{n-1,j}(dn-j)\binom{j+1}{k}(c)_{j+1-k}.$$

Here $(a)_s=\Gamma(a+s)/\Gamma(a)$, and $R_0=1$. In deficit variables $b_{n,l}=p_{n,n-l}$, with out-of-triangle entries zero,

$$b_{n,l}=\sum_{r=0}^l(hn+1+l-r)\binom{n-l+r}{r}(c)_r b_{n-1,l-r}. \tag{1}$$

Define

$$m_{k,l}=\frac{(2)_k\,p_{k+l,k}}{\binom{k+l}{k}},\qquad \bar m_{k,l}=\frac{m_{k,l}}{(k+l+1)!},\qquad q_{k,l}=\frac{\bar m_{k,l}}{h^k(\beta(l+1))_k}. \tag{2}$$

A probability law on $\mathbb R_+^2$ with the mixed moments $m_{k,l}$ would give $E R_n(zX)=E(zU+V)^n$ for every $z\ge0$, hence $A_n=E(U+V)^n$. A joint law with the moments $\bar m_{k,l}$ is also sufficient: multiply both coordinates by one independent $\Gamma(2,1)$ variable. Agent 11 excludes a joint affine law before gamma scaling, but the obstruction does not survive the scaling in (2). We prove that $m_{k,1}$, $k\ge0$, is the moment sequence of an explicit strictly positive finite density, and that $q_{k,1}$ is Hausdorff for all $c>0$; for $c=3$, the same Hausdorff assertion holds for $l=2,3$. These are fiber positivity results, not sufficiency for the full joint law. The extra gamma normalization in q is a proposed stronger model, not necessary for joint positivity of m.

## 2. A single time-homogeneous chain for all horizons

Reverse the increments $G$ to $H$ and put $W_j=Y+\sum_{a=1}^jH_a$. Then

$$R_n(x)=E\prod_{j=1}^n W_j(x+W_{n+1}-W_j).$$

Tilt the probability by $\prod_{j=1}^n W_j/u_n$, where $u_n=b_{n,0}=h^n(\beta)_n$. Inductive beta-gamma splitting shows that the terminal $W=W_{n+1}\sim\Gamma(h(n+\beta),1)$ is independent of mutually independent ratios $V_j=W_j/W_{j+1}\sim\operatorname{Beta}(hj+2,c)$, $1\le j\le n$. Indeed the first $W_1$ has shape $h+1$ before its tilt and $h+2$ after. Adding the next increment of shape $c$ splits into an independent beta ratio and total; tilting the total preserves the preceding ratios and adds one to the shape. Consequently the conditional coefficient has the exact fixed-horizon form

$$p_{n,k}=u_n(h(n+\beta))_l E e_l(1-\prod_{a=j}^nV_a:1\le j\le n),\quad l=n-k. \tag{3}$$

This adapts Agent 49's independent rooted beta factors to the conditional polynomial, with the same beta second shape at the terminal step. A new way to remove the horizon-dependent terminal gamma is as follows.

Let $S$ be a positive stable variable with $E e^{-tS}=\exp(-t^{1/h})$. Its negative moments are $E S^{-r}=h\Gamma(hr)/\Gamma(r)$ for $r>0$, by the gamma integral and substitution. Define $L_n$ marginally by the law of $S^{-1/h}$ under the tilt proportional to $S^{-(n+\beta)}$. Thus

$$E L_n^s=\frac{(h(n+\beta))_s}{(n+\beta)_{s/h}}. \tag{4}$$

For $s\ge0$ the ratio of the expressions at $n-1,n$ is $(hn+2)_s/(hn+h+1)_s$, exactly the moments of $\operatorname{Beta}(hn+2,c)$. The laws in (4) are moment-determinate: Stirling gives the Carleman sum asymptotic to a divergent constant multiple of $\sum_{k\ge1} k^{-(1-1/h)/2}$ for the Stieltjes criterion. Thus an independent $V_n\sim\operatorname{Beta}(hn+2,c)$ times $L_n$ has the $L_{n-1}$ law. These backward transition kernels are consistent at every horizon; Kolmogorov extension constructs a single increasing chain $0<L_0<L_1<\cdots$ with independent backward ratios $L_{j-1}/L_j$, $1\le j\le n$, also independent of the terminal $L_n$ for each $n$.

In fact this is a time-homogeneous forward Markov chain. If $f_0$ is the density of $L_0$, the density $f_n$ is proportional to $x^{hn}f_0(x)$ by the defining tilt. (The stable law has a density, for example by its integrable characteristic function.) Bayes' formula with the beta density and the exact normalizing ratio $E L_0^{hn}/E L_0^{h(n-1)}=h(hn+2)_{h-1}$ gives the transition density, for $y>x>0$ and $f_0(x)>0$,

$$K(x,dy)=\frac{x^{h+1}}{h\Gamma(h-1)f_0(x)}y^{-h}f_0(y)(y-x)^{h-2}\,dy. \tag{5}$$

It is normalized for $f_0$-almost every $x$ by construction, independently of time. For a terminal $Z_n\sim\Gamma(n+\beta,1)$ independent of the whole chain, $Z_n^{1/h}L_n$ has the gamma terminal distribution of (3), by (4) and gamma moment determinacy. Consequently

$$p_{n,k}=u_n(n+\beta)_{l/h}\ E e_l(L_n-L_0,\ldots,L_n-L_{n-1}),$$

and the gamma factors in (2) cancel exactly:

$$q_{k,l}=\frac{h^l\Gamma(\beta(l+1))}{\Gamma(\beta)}\frac{(k+1)!}{(k+l+1)!\binom{k+l}{k}}E e_l(L_{k+l}-L_0,\ldots,L_{k+l}-L_{k+l-1}). \tag{6}$$

This provides genuine consistency of the underlying process, unlike a separate set of beta variables and total gamma for each horizon. The observable in (6) still depends on the horizon, so consistency alone is not a moment proof. The remaining analytic task is a common positive law for the array (2), or a weaker positive law along the diagonal sum.

## 3. Exact positive first mixed-moment density, all $c>0$

Write $t_n=b_{n,1}/u_n$. From (1), or the conditional recurrence in Agent 11's note,

$$t_n=\frac{(cn-2)(hn+h+1)+2(h+1)\, (1+2/h)_n/(\beta)_n}{2h-1}.$$

The formula follows by substituting into the first-deficit recurrence with $t_0=0$. Thus $m_{k,1}=k!b_{k+1,1}$ equals

$$\frac{c(k+1)!u_{k+2}-2k!u_{k+2}+2d(h+2)k!h^k(2\beta)_k}{2h-1}. \tag{7}$$

Let $g_{a,b}$ be the density of $h\Gamma(a,1)\Gamma(b,1)$, with the factors independent. The signed density with moments (7) is

$$\frac{cu_2 g_{2,\beta+2}-2u_2g_{1,\beta+2}+2d(h+2)g_{1,2\beta}}{2h-1}.$$

For $Y\sim\Gamma(A,1)$, put $F_A(x)=E\exp[-x/(hY)]$. We have $g_{1,b}=F_{b-1}/(h(b-1))$ by size-biasing the inverse scale in the exponential density, and $g_{2,b}=-xg'_{1,b}$. Here $u_2=d(2h+1)$, so $u_2/[h(\beta+1)]=d$ and $d(h+2)/[h(2\beta-1)]=d$.

Take independent $Y\sim\Gamma(\beta+1,1)$ and $T\sim\operatorname{Beta}(2\beta-1,2-\beta)$. Then $TY\sim\Gamma(2\beta-1,1)$ and $Q=T^{-1}-1$ satisfies $EQ=(2-\beta)/(2\beta-2)=c/2$. Substituting these identities in the signed density gives precisely

$$\boxed{\quad \nu_1(x)=\frac{2d}{2h-1}E\left[e^{-x/(hY)}\left(e^{-Qx/(hY)}-1+\frac{Qx}{hY}\right)\right],\quad x>0.\quad} \tag{8}$$

This is strictly positive by the strict convexity of the exponential. Its finite moments are (7), since it equals the signed gamma-product density pointwise. Moreover $\nu_1(x)/x^2$ is completely monotone, by $e^{-t}-1+t=t^2\int_0^1(1-s)e^{-st}ds$. This is an all-order repair of the first mixed-moment obstruction after gamma scaling, not merely a covariance test.

## 4. Explicit Hausdorff first fiber, all $c>0$

Let $f$ be the beta density with parameters $\beta+1,\beta-1$. Dividing (7) by $(k+2)!h^k(2\beta)_k$ and using $(\beta+2)_k/(2\beta)_k=(k+\beta+1)E T^k/(\beta+1)$ for $T\sim f$ gives

$$q_{k,1}=\frac{u_2}{(2h-1)(\beta+1)}\left[\left(c-\frac{2\beta}{k+1}+\frac{\beta}{k+2}\right)ET^k+\frac{2(2\beta-1)}{(k+1)(k+2)}\right].$$

The inverse moment densities for $ET^k/(k+1)$ and $ET^k/(k+2)$ are $\int_x^1 f(t)/t\,dt$ and $x\int_x^1 f(t)/t^2\,dt$, respectively. Since $ET^{-1}=(2\beta-1)/\beta$ and $ET^{-2}=2(2\beta-1)/\beta$, the constants cancel and a density for $q_{k,1}$ is

$$\frac{u_2}{(2h-1)(\beta+1)}\left[c f(x)+2\beta\int_0^x\frac{f(t)}t\,dt-\beta x\int_0^x\frac{f(t)}{t^2}\,dt\right],\quad 0<x<1. \tag{9}$$

Expand $f(x)=x^\beta\sum_{j\ge0}d_jx^j/B(\beta+1,\beta-1)$, with $d_j=(2-\beta)_j/j!>0$. The bracket in (9) is a series with coefficients $d_j[c+2\beta/(\beta+j)-\beta/(\beta+j-1)]$. The $j=0$ coefficient is exactly zero; every $j\ge1$ is positive, since $\beta+j>2$ and $2/(\beta+j)-1/(\beta+j-1)>0$. Thus (9) is a positive finite density of full support $(0,1)$, proving all Hausdorff differences strictly positive. In particular $\bar m_{k,1}$ also has a positive gamma-beta-product moment measure.

## 5. All-order second and third Hausdorff fibers at the physical gap $c=3$

Set $h=4$ and $a_j=1+(j+1)/4$. For each $0\le l\le3$, recurrence (1) has an exact finite decomposition

$$b_{n,l}=4^n\sum_{j=0}^l(a_j)_n P_{l,j}(n). \tag{10}$$

The polynomials, with $P_{0,0}=1$, are:

| $l,j$ | $P_{l,j}(n)$ |
|---|---|
|1,0|$(3n-2)(4n+5)/7$|
|1,1|$10/7$|
|2,0|$(4n+5)(90n^3-99n^2-67n+342)/245$|
|2,1|$20(2n+3)(3n-10)/49$|
|2,2|$258/49$|
|3,0|$(4n+5)(4680n^5-11934n^4-2605n^3+56615n^2-100446n-170352)/22295$|
|3,1|$2(2n+3)(180n^3-1113n^2+1157n+6230)/343$|
|3,2|$774(n-6)(4n+7)/343$|
|3,3|$24$|

They satisfy, identically as polynomials, for $j\le l$,

$$\begin{split}(n+a_j-1)P_{l,j}(n)&-(n+a_l-1)P_{l,j}(n-1)\\&=\sum_{r=1}^{l-j}(n+a_{l-r}-1)\binom{n-l+r}{r}(c)_r P_{l-r,j}(n-1).\end{split} \tag{11}$$

The initial sums $\sum_j P_{l,j}(0)=0$ for $l>0$ give (10) by induction, including zeros for $n<l$. The accompanying exact rational replay checks (11) at enough distinct points to establish the polynomial identities by their degree bounds; no asymptotic fit is used as evidence. In general (11) determines a polynomial solution of degree at most $2(l-j)$ whenever $0<l-j<h$ (leading diagonal multiplier in degree $m$ is $m-(l-j)/h$), with $P_{l,l}$ then fixed by the initial sum.

### Positivity of every fractional spectral residue

The following proof works for integer $c=h-1$ and $l-j<h$, provided $P_{j,j}>0$. Fix $j$ and write $Q_l(m)=P_{l,j}(-a_j-m)$, $\delta_l=(l-j)/h$. Substituting $n=1-a_j$ into (11) shows inductively that $Q_l(0)=0$ for $l>j$: the left first factor vanishes, and on the right either $Q_{l-r}(0)=0$ or the factor $a_{l-r}-a_j$ is zero. $Q_j$ is the positive constant $P_{j,j}$. Substituting $n=-a_j-m$ into (11) uses the negative-binomial identity and gives

$$\sum_{r=0}^{l-j}\frac{(-1)^r(c)_r}{r!}\frac{(m+1-\delta_{l-r})Q_{l-r}(m+1)}{\Gamma(a_j+m+l-r)}=\frac{(m+1)Q_l(m)}{\Gamma(a_j+m+l)}.$$

Invert the finite triangular convolution using $(1+z)^{-c}(1+z)^c=1$:

$$\frac{(m+1-\delta_l)Q_l(m+1)}{\Gamma(a_j+m+l)}=\sum_{r=0}^{l-j}\binom cr\frac{(m+1)Q_{l-r}(m)}{\Gamma(a_j+m+l-r)}. \tag{12}$$

All coefficients on the right are nonnegative, and $m+1-\delta_l>0$. Starting at $m=0$ proves $Q_l(m)\ge0$ for every $m\ge0$; in our displayed range it is strict for $l>j,m\ge1$. This removes all infinite residue-sign checks from the computation. Each of the diagonal constants in the table is positive.

### Inversion and the remaining integer poles

Let $A=\beta(l+1)=l+a_l$, $D_l(k)=(k+1)_l(k+2)_l$, and $F_l(n)=\sum_j(a_j)_n P_{l,j}(n)$. From (2) and (10),

$$\frac{q_{k,l}}{4^l l!\Gamma(A)}=\frac{F_l(k+l)}{\Gamma(k+A)D_l(k)}=\sum_{j=0}^l\frac{P_{l,j}(k+l)}{\Gamma(a_j)D_l(k)}\frac{\Gamma(k+l+a_j)}{\Gamma(k+A)}. \tag{13}$$

For $j<l$, $\delta=(l-j)/4\in(0,1)$, expand the beta integral as

$$\frac{\Gamma(k+l+a_j)}{\Gamma(k+A)}=\frac1{\Gamma(\delta)}\sum_{m\ge0}\frac{(1-\delta)_m}{m!(k+l+a_j+m)}.$$

Each summand in (13) is rational in $k$. Its simple pole at $k=-l-a_j-m$ contributes the moment of $x^{l+a_j+m-1}$ times

$$\frac{(1-\delta)_m}{m!\Gamma(\delta)\Gamma(a_j)}\frac{P_{l,j}(-a_j-m)}{D_l(-l-a_j-m)}\ge0$$

by (12); the denominator has $2l$ negative factors. The rational partial fractions also have integer poles at $-1,\ldots,-l-1$, of order at most two. The $j=l$ term is rational and has only these integer poles. Summation of all partial fractions is legitimate: the beta-series weights are $O(m^{-\delta})$, the integer-pole coefficients per term are $O(m^{-1})$ before weighting, and the fractional coefficient's polynomial ratio is bounded in $m$ by its degree. Thus the series converges absolutely in the moment integral at each $k\ge0$, and the rational integer-pole contributions converge absolutely. Equivalently the sum is locally uniformly meromorphic away from its displayed poles, so the integer residues can be computed directly from (13).

The simple poles at $-1,-l-1$ cancel: $F_l(l-1)=F_l(-1)=0$. The former follows from the triangular array, and the latter follows by backward substitution of (11) at $n=0$, since the initial sum is zero for $l>0$, lower $F_{l-r}(-1)$ vanish inductively, and the $r=l$ binomial is zero. At $-r$, $2\le r\le l$, the double-pole coefficient vanishes by $F_l(l-r)=0$. The remaining simple pole contributes $x^{r-1}$ times

$$-\frac{F_l'(l-r)}{\Gamma(A-r)(r-1)!(r-2)!(l-r)!(l-r+1)!}. \tag{14}$$

For $l=2$ this is a positive multiple of $x$, because

$$F_2'(0)=2493/245-6\pi/7-600\log(2)/49<-1.$$

For $l=3$, $A=5$, the remaining polynomial density is

$$-F_3'(1)x/4-F_3'(0)x^2/2,$$

where

$$F_3'(0)=-797798/22295-198\pi/7+8868\log(2)/49,$$
$$F_3'(1)=-12261257/89180-729\pi/14+20886\log(2)/49.$$

Here $F_3'(1)<0$ and $-F_3'(1)-2F_3'(0)>4$, so the polynomial is strictly positive on $(0,1)$ regardless of the sign of its quadratic coefficient. These expressions follow by differentiating the finite table, using the digamma recurrence and the values at $1/4,1/2,3/4,1$; Euler's constant cancels at each zero. The exact replay bounds $\pi$ by Machin's identity with alternating arctan series, and $\log2$ by the geometric-tail bound for the atanh series at $1/3$. Thus all inequalities are rationally certified. Together (12)–(14) prove that $q_{k,2}$ and $q_{k,3}$ at $c=3$ have strictly positive Hausdorff densities of full support. This is stronger than testing any finite collection of mixed-moment minors. No claim is made for all higher deficits or a common joint law.

## 6. Two exact cautions for attempted extensions

* Replacing gamma **scale** by gamma **shape** fails already at degree two. If $S_n(s)=E R_n(X_s)$ with $X_s\sim\Gamma(s+2,1)$, then $S_1(s)=d(s+d)$ and $S_2(s)=d(s+d)[(2d-1)s+4d^2-3d-1]$. If a single affine pair represented all $S_n(s)$, the forced covariance determinant would be $-d^2(2d^2-2d-1)^2/4<0$ (even for unrestricted real coordinates). This cannot be repaired by dependent affine coordinates.
* At $c=3$, applying the natural compact normalization $30(3n+4)!/(5n+6)!$ to every degree $n=k+l$ of the array $m_{k,l}$ does **not** give a joint moment law: its first coordinate alone has forced variance $-95/3171168$. This does not contradict the still-plausible *univariate* compact $B_n$ (the specialization $z=1$), or the gamma-normalized array $\bar m$ used above.

## 7. Scope and replay

[Standalone exact Python replay](../sims/overlap-one-affine-agent6.py) checks 204 first-fiber identities, 38 degree-sufficient polynomial identity evaluations, exact integer zero evaluations, and the derivative sign certificates. The proof of positivity is the explicit densities and the infinite positive recurrence (12), not finite moment tests. Stable-law consistency (4)–(6) is analytic. Exploratory exact bivariate Hankel/localizer tests through monomial degree seven for $m$ and $\bar m$ at $c=3$, and normalized fiber differences for $l\le20,k\le100$, passed; they are not used in the theorem and do not resolve the common joint law. A natural next step is a joint density or conditional-moment construction using (5)–(6), or a positivity proof for all higher fibers (the resonance at $l\ge h$ makes the finite noninteger decomposition more complicated). The original overlap-one Stieltjes conjecture, including the minimal physical $c=3$ case, is not solved here.
