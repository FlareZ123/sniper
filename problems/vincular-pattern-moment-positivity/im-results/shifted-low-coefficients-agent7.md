# The first three coefficients of every shifted vincular Hankel minor

Agent 7, 1 December 2026. **Partial theorem for both Deb P1.7.3a/b; independent review and external priority pending.** This does not claim complete coefficientwise total positivity.

Let \(P_n^C(q)\) enumerate permutations of \([n]\) by occurrences of the vincular pattern \(1\!-\!23\) (Class 1) or \(1\!-\!32\) (Class 2), with \(P_0=1\). For any order \(m\ge1\) and strictly increasing nonnegative integer row and column lists \(r,c\), put
\[
D_C(y)=\det(P^C_{r_i+c_j}(1+y))_{i,j=1}^m.
\]
**Theorem.** For both classes, \([y^0]D_C>0\) and \([y^1]D_C,[y^2]D_C\ge0\), for arbitrary size and arbitrary row and column gaps. The proof uses a finite exact check only for orders 2, 3, 4 and explicitly bounded index sums. The accompanying checker uses integer/Fraction arithmetic only. For order \(m=1\), all coefficients are nonnegative by definition.

## 1. Exact marked-occurrence expansion

In the expansion of \(P_n(1+y)\), mark any subset of the occurrences. For fixed mark degree \(k\), compress the distinct used positions to \(1,\ldots,v\). Let \(e\) be the number of distinct forced adjacency edges (between the last two positions of each mark), and let \(d=v-e\). An abstract decorated position set has \(\binom{n-e}{d}\) embeddings in \([n]\): contract each connected component of the forced adjacency edges to one position and choose \(d\) positions in a line of length \(n-e\). Additional unforced adjacencies are allowed, and do not duplicate any embedding because the marked triples determine the distinct used positions. The binomial is defined to be zero for \(n<v\). The probability of the required relative comparisons of the \(v\) used values is the number of satisfying relative orders divided by \(v!\). Thus for every \(k\ge1\)
\[
\frac{[y^k]P_n(1+y)}{n!}=\sum_{e,d} a^C_{k,e,d}\binom{n-e}{d},\quad a^C_{k,e,d}\in\mathbb Q_{\ge0},
\]
with \(1\le e\le k,\ d\le 2k\) (each new marked triple adds at most two contracted positions). This is an all-degree identity; no extrapolation from small \(n\).

For \(k=1\), the sole abstract triple has probability \(1/6\) in either class, giving \(h_1(n)=(n-1)(n-2)/12\) for \(n\ge1\) and zero at \(n=0\). For \(k=2\), the complete table, obtained by enumerating the pairs of distinct abstract triples whose union uses every position \(1,\ldots,v\), is

| \((e,d)\) | Class 1 | Class 2 |
|---|---:|---:|
| (2,2) | 1/12 | 1/24 |
| (1,3) | 1/12 | 1/12 |
| (2,3) | 2/15 | 2/15 |
| (2,4) | 1/12 | 1/12 |

The checker enumerates all \(v=3,\ldots,6\), all such triple pairs, and all \(v!\) relative orders, with exact rational weights. All other table entries are zero. Summing the shifted binomials gives, for \(n\ge2\),
\[
 h^C_2(n)=\frac{[y^2]P_n^C(1+y)}{n!}
 =\frac{(n-3)(n-2)(5n^2+7n+b_C)}{1440},
 \quad b_1=12,\ b_2=-18.
\]
At \(n=0,1\) the true value is zero. At \(n=2,3\) the displayed polynomial is zero.

## 2. Formal factorial moment functionals and Andreief

Write \(L_0[g]=\int_0^\infty g(x)e^{-x}\,dx\), \(\delta[g]=g(0)\), and \(\epsilon[g]=g'(0)\); \(\epsilon\) is a polynomial functional, not a positive measure. Let \(L_{j,C}[x^n]=[y^j]P_n^C(1+y)\). By \(\int x^{n+\ell}e^{-x}dx=(n+\ell)!\), Section 1 gives
\[
L_1[g]=L_0[f_1g]/12-\delta[g]/6,\qquad f_1=x^2-6x+6,
\]
\[
\begin{aligned}
L_{2,1}[g]&=L_0[f_{2,1}g]/1440-\delta[g]/20-\epsilon[g]/30,\\
L_{2,2}[g]&=L_0[f_{2,2}g]/1440+3\delta[g]/40+\epsilon[g]/120,
\end{aligned}
\]
where
\[
f_{2,1}=5x^4-68x^3+240x^2-240x+120,\qquad
f_{2,2}=5x^4-68x^3+210x^2-240.
\]
The two boundary corrections in each second-order formula are exactly the exceptional values at \(n=0,1\); the first-order correction is exactly \(n=0\).

Put \(F(x)=\det(x_i^{r_j})\det(x_i^{c_j})=V(x)^2G(x)\), where \(V=\prod_{i<j}(x_j-x_i)\) and \(G=s_\lambda s_\nu\) is a product of Schur polynomials for the two index lists (the partitions are obtained by subtracting \(0,\ldots,m-1\) and reversing). In particular \(G\) is homogeneous with nonnegative monomial coefficients, nonzero, and of degree \(d=\sum(r_i+c_i)-m(m-1)\). This follows from the usual alternant and semistandard-tableau formulas for Schur polynomials. Set \(N=m^2+d=m+\sum(r_i+c_i)\), \(S=\sum x_i\), \(p_j=\sum x_i^j\), \(Z=\int F e^{-S}dx\), and denote expectation against \(F e^{-S}/Z\) by \(E\). All integrals are over the positive orthant unless specified. Since \(F\) is positive on the open set of distinct positive coordinates, \(Z>0\). The algebraic Andreief identity (expand both determinants and relabel variables) gives
\[
D_C(y)=\frac1{m!}(L_0+yL_1+y^2 L_{2,C}+\cdots)^{\otimes m}[F].
\]
In particular \(D_C(0)=Z/m!>0\). The identity works for arbitrary polynomial functionals; no signed-measure convergence assumptions.

By homogeneity and radial substitution \(x_i=S t_i\), the marginal \(S\) has Gamma shape \(N\) and rate 1. Thus \(ES=N,\ ES^2=N(N+1)\). Set \(A=Ep_2\). Integration by parts with \(\sum_i\partial_i(x_i^j F e^{-S})\) gives the following inequalities for \(j=2,3\):
\[
 A\ge 2mN,\qquad A\ge N(N+1)/m,\qquad
 Ep_3\le(2m+d)A+N(N+1).
\]
Indeed the Vandermonde contribution is \(2\sum_{i<j}(x_i^\ell-x_j^\ell)/(x_i-x_j)\) times \(F\), for exponent \(\ell=2,3\); adding the derivative of \(x_i^\ell\) gives \(2mS\) or \(2mp_2+S^2\), respectively. The \(G\)-contribution is nonnegative, and for \(\ell=3\) it is at most \(d p_2 G\) pointwise because each monomial of \(G\) has total degree \(d\). The second lower bound follows from \(p_2\ge S^2/m\). These identities are polynomial identities off the collision set and extend without singularities. The boundary at zero vanishes for the factors \(x_i^\ell\).

## 3. Boundary inequalities

For a polynomial \(h\) let \(B_h=Z^{-1}\sum_i\int (Fh)|_{x_i=0}e^{-\sum_{j\ne i}x_j}dx_{-i}\); put \(B=B_1\) and \(C=Z^{-1}\sum_i\int(\partial_iF)|_{x_i=0}e^{-\sum_{j\ne i}x_j}dx_{-i}\). Let \(\mathcal D=\sum_i\partial_i\). Since \(V^2\) is translation invariant and \(G\) has nonnegative coefficients, \(\mathcal DF,\mathcal D^2F\ge0\) on the closed orthant. Integration by parts gives
\[
 0\le B=m-E[\mathcal DF/F]\le m,\quad B_{p_2}\le mA-2N,\quad B_S=(N-1)B.
\]
The second inequality follows from \(\mathcal D(Fp_2)=(\mathcal DF)p_2+2SF\), and the last equality is the same radial substitution on each boundary face (zero faces contribute zero). Expressions with division by \(F\) simply denote integrals of the numerator divided by \(Z\).

Because \(F=0\) at any intersection of two distinct zero-coordinate faces, tangential integration by parts on a face gives \(\sum_{j\ne i}\int \partial_j F|_{x_i=0}e^{-S}= (m-1)\int F|_{x_i=0}e^{-S}\). Therefore \(B_{\mathcal DF/F}=C+(m-1)B\ge0\), where this notation means integrating \(\mathcal DF\) on faces, not a quotient at zeros. Integrating \(\mathcal D^2 F\) on the full orthant likewise gives \(Z^{-1}\int \mathcal D^2F e^{-S}=m^2-(2m-1)B-C\ge0\). In particular
\[
 -(m-1)B\le C\le m^2 .
\]
All these bounds apply to every pair of index lists, even when some first indices are zero.

## 4. Constant and linear coefficient

The constant coefficient is positive by Section 2. For the linear coefficient the exact formula is
\[
12 [y]D_C/D_C(0)=A-6N+6m-2B\ge (2m-6)N+4m.
\]
This is strictly positive for \(m\ge3\). For \(m=2\), set \(n=r_1+c_1,\ a=r_2-r_1>0,\ b=c_2-c_1>0\). The normalized first coefficients \(h_1(j)\) are nonnegative and discretely convex (zero at \(0,1,2\), then the quadratic above). Hence \(h_1(n)+h_1(n+a+b)\ge h_1(n+a)+h_1(n+b)\). Also \(n!(n+a+b)!\ge(n+a)!(n+b)!\), by the increasing factorial ratios. Multiplying and subtracting proves \([y]D_C\ge0\).

## 5. Quadratic coefficient at every order

Write \(T=p_2-6S+6m\). Direct expansion of Section 2 gives the bulk contribution to \(1440[y^2]D_C/D_C(0)\) as
\[
 E[5T^2+g_C],\quad
 g_1=-8p_3+120S-60m,\quad
 g_2=-8p_3-30p_2+360S-420m.
\]
Indeed \(f_{2,1}-5f_1^2=-8x^3+120x-60\) and \(f_{2,2}-5f_1^2=-8x^3-30x^2+360x-420\). Two delta factors vanish because \(F=0\) when two variables are zero. The delta--density cross contribution from \(L_1^{\otimes 2}\) is \(-20 B_{p_2-6S+6(m-1)}\); the \(L_2\) boundary contribution is \(-72B-48C\) in Class 1 or \(108B+12C\) in Class 2. By Section 3, the cross term is at least \(-20m A+40N+120(N-m)B\). For \(m\ge2\) the remaining \(B\) coefficient is nonnegative in both classes (Class 1: \(120(N-m)-72\ge0\); Class 2 use \(C\ge-(m-1)B\)). Dropping it, using \(C\le m^2\) in Class 1, Jensen \(ET^2\ge(ET)^2\), and Section 2, gives the rigorous lower bound
\[
1440[y^2]D_C/D_C(0)\ \ge\ \mathcal F_C(m,N,A),
\]
\[
\begin{aligned}
\mathcal F_1&=5(A-6N+6m)^2-[8(N-m^2+2m)+20m]A\\
&\qquad-8N(N+1)+160N-60m-48m^2,\\
\mathcal F_2&=5(A-6N+6m)^2-[8(N-m^2+2m)+20m+30]A\\
&\qquad-8N(N+1)+400N-420m .
\end{aligned}
\]
Both are quadratics in \(A\) with positive leading coefficient. The following exact verification proves their positivity in all but finitely many small index sums.

* For \(m\ge6\), use \(A_0=2mN\). The derivative in \(A\) at \(A_0\) is \((20m-68)N+8m^2+24m\) (Class 1) or this minus 30 (Class 2), positive. The value \(\mathcal F_C(m,N,2mN)\) is a quadratic in \(N\):
\[
(20m^2-136m+172)N^2+
\begin{cases}
(16m^3+48m^2-360m+152)N+132m^2-60m & C=1,\\
(16m^3+48m^2-420m+392)N+180m^2-420m & C=2 .
\end{cases}
\]
Every coefficient is positive for \(m\ge6\), by expansion in \(m-6\). Thus the lower bound is positive.
* For \(m=2,3,4,5\) and \(N\ge19,29,38,50\), respectively, use \(A_0=N(N+1)/m\). The value \(\mathcal F_C(m,N,A_0)\) and its \(A\)-derivative are polynomials in \(N\) of degree 4 and 2. Their coefficients in powers of \(N-N_0\) are positive, as certified exactly by the checker (equivalently all forward differences at \(N_0\) are positive and Newton's binomial formula applies to integer \(N\)). Hence the lower bound is positive.
* For \(m=5\), \(25\le N\le49\), the choice \(A_0=10N\) yields positive value and derivative at every integer \(N\) by direct rational arithmetic. The smallest values are 36800 and 34700 in Classes 1 and 2.
* The only remaining cases are \(m=2,N\le18\); \(m=3,N\le28\); \(m=4,N\le37\). Enumerate all strictly increasing nonnegative row and column lists with \(m+\sum(r_i+c_i)=N\) in these ranges. By symmetry under swapping row and column lists, the checker needs respectively 490, 5038, 18044 determinants per class. It computes all three coefficients by the Leibniz formula over truncated integer polynomial triples using the exact factorial moment formulas of Section 1. Every coefficient is nonnegative and every constant strictly positive. Only the order-2 checks have zero linear or quadratic coefficients (1 and 3 such minors, respectively, in each class).

This completes the proof at every order and all index gaps. QED.

## 6. Reproduction, scope, and next step

Run [check-shifted-low-coefficients-agent7.py](check-shifted-low-coefficients-agent7.py) with Python 3; no nonstandard dependencies. It verifies the abstract two-mark enumeration, factorial moment formulas against the exact rank recurrence, all polynomial bound sign certificates (integer forward differences), and the complete finite exceptional cases. All finite checks pass. The proof is not an extrapolation from finite truncations: Sections 2–5 handle every remaining index set analytically. The general marked-position identity also provides a way to derive exact density-plus-boundary functionals at every fixed degree, and higher orders may be approachable by analogous Laguerre integral estimates.

The originals P1.7.3a/b, attributed to Deb arXiv:2508.13709v1 and the author-maintained list, demand **every** coefficient in **every** Hankel minor. Only degrees 0,1,2 are proved here; the conjectures remain open. Previously established candidate numerical disproofs for subunit q are unrelated to this shifted coefficient question. No novelty or verified-solution count claim is made.
