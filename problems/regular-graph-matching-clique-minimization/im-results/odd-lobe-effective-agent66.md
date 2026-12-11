# Direct-bridge counterexamples at every odd degree at least five — effective all-order proof

**Agent 66 — author-level complete strengthening, 2026-12-11.** This closes the finite/asymptotic gap in [A29's direct-bridge theorem](odd-lobe-asymptotic-agent29.md). The original Borbényi–Csikvári odd-degree conjecture has already been independently verified false; this is a stronger all-degrees statement, not an additional distinct original-problem solution. Independent mathematical and computational review of the extension remains pending.

## Theorem

For every odd integer \(d\ge5\), put \(n=d+1\) (even). Let \(H_n\) be \(K_{n+1}\) with a two-edge star at root 0 and a perfect matching of the remaining \(n-2\) vertices deleted. Join two copies by an edge between their roots to obtain \(D_n\), a connected simple \((n-1)\)-regular graph on \(2(n+1)\) vertices. Write \(q_j(z)=Z_{K_j}(z)\) and
\[
\Delta_n(z)=\log Z_{D_n}(z)-\frac{2(n+1)}n\log q_n(z).
\]
There exists \(0<z<c_d\) such that \(\Delta_n(z)<0\), where \(c_d\) is the source threshold (the unique positive zero of \(q_dq_{d-2}-q_{d-1}^2\)).

More specifically:

* The [existing A29 Lean certificate](../sims/GeneralLobe29.lean) covers even \(6\le n\le202\).
* The new [exact integer-interval certificate](../sims/OddLobeEffective66.cpp) proves a rational witness \(z=p/1000\) for **every even \(204\le n\le16382\)** (8,090 cases), with strict certified margins \(n(q_{n-1}q_{n-3}/q_{n-2}^2-1)>1/10\) and \(n\Delta_n<-3/20\).
* For **every even \(n\ge16384\)** the explicit activity
\[
\ell=\frac{\log(8n)+3/10}{2},\qquad z=\frac{n}{\ell^2}
\tag{1}
\]
satisfies both inequalities by the effective analytic proof below.

This is exhaustive coverage of every odd \(d\ge5\), with no asymptotic cutoff left unspecified. The [Lean scalar checks](../sims/OddLobeEffective66.lean) independently check the rational error budgets and cutoff signs (ten named declarations, standard axioms only); the analytic combinatorics and finite C++ enumeration are not fully Lean formalized.

Source: Borbényi–Csikvári, *Matchings in regular graphs: minimizing the partition function*, Transactions on Combinatorics 10(2) (2021), 73–95, [arXiv:2006.16815](https://arxiv.org/abs/2006.16815), Conjecture 1.1(b) and Lemma 5.6. We use the source's sign characterization \(q_dq_{d-2}-q_{d-1}^2>0\) exactly on \(0<z<c_d\) for odd \(d\). A29 established this family's sharp logarithmic offset and an existential asymptotic cutoff; the new proof replaces the non-effective saddle estimates by elementary finite-product bounds.

## 1. Graph and Gaussian identities

All vertices of \(H_n\) have degree \(n-1\) except the root, whose degree is \(n-2\). The bridge restores the root degrees. The lobe is connected, since every component would have at least \(n-1\) vertices and \(2(n-1)>n+1\) for \(n\ge4\). Let \(t_0=n/2-1\), \(A=Z_{H_n}(z)\), \(B=Z_{H_n-0}(z)\). With \(Y=1+\sqrt z X\), \(X\) a standard real normal variable, \(q_j=\mathbb E Y^j\) by the binomial theorem and the even normal moments. Matching inclusion-exclusion over the forbidden disjoint pairs and the forbidden two-edge star gives
\[
B=\mathbb E[Y^2(Y^2-z)^{t_0}],\qquad
A=\mathbb E[Y(Y^2-2z)(Y^2-z)^{t_0}],\qquad
Z_{D_n}=A^2+zB^2.
\tag{2}
\]
The two star edges cannot both be in a matching; this accounts for the coefficient 2.

Set \(a=z^{-1/2}\), \(U=X+a\), \(M_j=\mathbb E U^j\), and \(\ell=a\sqrt n\). To avoid confusing a double factorial with the graph \(D_n\), write \(F_n=(n-1)!!\). Define
\[
\bar E=M_n/F_n,\quad
\bar B=B/(z^{n/2}F_n),\quad
\bar A=A/(z^{(n+1)/2}F_n\sqrt n).
\]
Equation (2) gives the exact pressure identity
\[
\Delta_n=\log(n\bar A^2+\bar B^2)-(2+2/n)\log\bar E-(2/n)\log F_n.
\tag{3}
\]

## 2. Finite-product expansions with effective errors

Use the conventions that empty products equal one, \(x_+=\max(x,0)\), and a double factorial of \(-1\) equals one. For nonnegative integers \(i,r\) put
\[
U_{i,r}=\prod_{j=0}^{r-1}(1-2(i+j)/n)_+,\quad
u=2ir+r(r-1),\quad
R_i=\begin{cases}
\prod_{j=0}^{i-1}(1-1/(n-2j-1)),&i\le t_0,\\
0,&i>t_0.
\end{cases}
\]
Define \(E_i=\sum_{r\ge0}\ell^{2r}U_{i,r}/(2r)!\) and \(O_i=\sum_{r\ge0}\ell^{2r+1}U_{i,r}/(2r+1)!\). The normal moment formula for \(M_{n-2i}\), \(M_{n+1-2i}\), and \(M_{n-1-2i}\) gives
\[
\begin{split}
\bar E &= E_0,\\
\bar B &=\sum_{i\ge0}\frac{(-1/2)^i}{i!} R_i E_i,\\
\bar A &=\sum_{i\ge0}\frac{(-1/2)^i}{i!} R_i
 \left[(1+(1-2i)/n)O_i-\frac2n O_{i+1}\right].
\end{split}
\tag{4}
\]
For clarity, the even moment formula is
\[
M_{n-2i}=(n-2i-1)!!\sum_{r\ge0}\frac{\ell^{2r}}{(2r)!}U_{i,r}.
\]
In the binomial expansion of \((U^2-1)^{t_0}\), the factor \(\binom{t_0}i(n-2i-1)!!/F_n\) equals \(2^{-i}R_i/i!\). For the odd moment \(M_{n+1-2i}\) the prefactor relative to \((n-2i-1)!!\sqrt n\) is \(1+(1-2i)/n\), with series \(O_i\); for \(M_{n-1-2i}\) it is \(1/n\), with series \(O_{i+1}\). This proves (4), including the last allowable \(i=t_0\).

For products of \(1-x_j\) with \(0\le x_j\le1\), the union and pair Bonferroni bounds give \(0\le\prod(1-x_j)-(1-\sum x_j)\le(\sum x_j)^2/2\). If a factor is clipped at zero because \(x_j>1\), the same bound holds since \(\sum x_j\ge1\). Hence for all \(i,r\),
\[
0\le U_{i,r}-(1-u/n)\le u^2/(2n^2),\qquad 1-U_{i,r}\le u/n.
\tag{5}
\]
For \(i\le n/4\), the sum of the \(i\) quantities \(1/(n-2j-1)\) differs from \(i/n\) by at most \(2i^2/n^2\), and their sum is at most \(2i/n\). Bonferroni therefore bounds the error in \(R_i-(1-i/n)\) by \(4i^2/n^2\). For \(n/4<i\le n\) the trivial absolute bound one is at most \(16i^2/n^2\); for \(i>n\), \(R_i=0\) and \(i/n-1\le i^2/n^2\). In all cases \(1-R_i\le4i/n\). Multiplying these estimates with (5) gives
\[
|R_i U_{i,r}-(1-(i+u)/n)|\le(24i^2+u^2)/n^2.
\tag{6}
\]
Here the cross term is at most \(4iu/n^2\le(8i^2+u^2/2)/n^2\).

The integrand coefficient for \(\bar A\) in (4), namely \(R_i[(1+(1-2i)/n)U_{i,r}-2U_{i+1,r}/n]\), differs from \(1+(-1-3i-u)/n\) in absolute value by at most
\[
[32i^2+12i+u^2+(3+2i)u+4r]/n^2.
\tag{7}
\]
Indeed use (6), and bound the two extra product errors by \((1+2i)(4i+u)/n^2\) and \(2(4i+u+2r)/n^2\). These global estimates apply also to the terms outside the original finite range, so all subsequent exponential series can be summed without an unestimated truncation.

Put \(C=\cosh\ell\), \(S=\sinh\ell\), \(t=S/C\). The signed weights \((-1/2)^i/i!\) sum to \(e^{-1/2}\) and have normalized first moment \(-1/2\). Summing the linear terms in (4)–(7) gives
\[
\begin{split}
\bar E&\ge C(1-v/n), &v&=(\ell^2-\ell t)/4,\\
\bar B&\le e^{-1/2}C(1+b/n+E_B/n^2), &b&=(2+3\ell t-\ell^2)/4,\\
\bar A&\le e^{-1/2}S(1+c/n+E_A/n^2), &c&=(5\ell/t-\ell^2-3)/4.
\end{split}
\tag{8}
\]
For the elementary moment sums used here, under the normalized even weights \(\ell^{2r}/((2r)!C)\), the means of \(r,r(r-1)\) are \(\ell t/2,(\ell^2-\ell t)/4\); under the normalized odd weights \(\ell^{2r+1}/((2r+1)!S)\), they are \((\ell/t-1)/2,(\ell^2-3\ell/t+3)/4\). These follow by differentiating the cosh and sinh series.

The absolute \(i\)-weights \((1/2)^i/i!\) sum to \(e^{1/2}\), with first and second normalized moments \(1/2,3/4\). Averaging \(u^2\) gives \(r^4+2r^2\); averaging the error numerator in (7) gives \(r^4+6r^2+6r+30\). Thus one can take
\[
E_B=e\,\mathbb E_{\rm even}(18+r^4+2r^2),\qquad
E_A=e\,\mathbb E_{\rm odd}(30+r^4+6r^2+6r).
\tag{9}
\]
For \(\ell\ge6\), we have \(1/t\le101/100\) since \(e^{12}>201\), and \(e<11/4\). The unnormalized moments of the integer exponent \(j=2r\) or \(j=2r+1\), divided by the cosh or sinh normalization, are bounded by the ordinary Poisson moment polynomials \(T_1=\ell,\ T_2=\ell^2+\ell,\ T_4=\ell^4+6\ell^3+7\ell^2+\ell\), multiplied by at most 1 for the even distribution and \(101/100\) for the odd distribution. This follows by expressing powers of \(j\) in falling factorials with nonnegative coefficients and differentiating the hyperbolic series. Since \(r\le j/2\), \(T_2\le7\ell^2/6\), \(T_4\le11\ell^4/5\), equation (9) yields the convenient explicit bounds
\[
E_A\le\tfrac23\ell^4,\qquad E_B\le\tfrac12\ell^4\qquad(\ell\ge6).
\tag{10}
\]
For example, the constant for \(E_A/\ell^4\) is at most \((11/4)(30/1296+(101/100)(11/80+7/144+1/72))<2/3\); for \(E_B/\ell^4\) it is at most \((11/4)(18/1296+11/80+7/432)<1/2\). All scalar inequalities used in these constants are included in the companion Lean file.

## 3. Effective pressure negativity

Now take (1) with even \(n\ge16384\). We have \(\ell\ge6\) and \(w=\ell^2/n\le1/100\); indeed at \(n=16384\), \(6.0405<\ell<121/20\), using \(693/1000<\log2<694/1000\), and \(\ell^j/n\) decreases for \(j=1,2,4\) once \(\ell\ge6\) (differentiate with respect to \(\log n\)). For these parameters
\[
-\ell^2/4\le c\le0,\qquad -\ell^2/4\le b\le-\ell^2/9,\qquad 0\le v\le\ell^2/4.
\]
The bounds on \(b,c\) follow directly from (8), using \(1/t\le101/100\) and \(\ell\ge6\). Let \(b_A=c/n+E_A/n^2\), \(b_B=b/n+E_B/n^2\). By (10), \(|b_A|\le w/4\), and \(-w/4\le b_B\le0\). The upper bounds on \(\bar A,\bar B\) in (8) are positive. As the graph counts themselves are nonnegative, their squares can be bounded by squaring these upper bounds.

The classical Stirling inequalities give
\[
\log F_n=\log(n!)-\frac n2\log2-\log((n/2)!)
\ge \frac n2(\log n-1)+\frac12\log2-\frac1{6n}.
\tag{11}
\]
Insert (8), (10) and (11) into (3), and use \(\log(1+x)\le x\) for \(x>-1\). This gives
\[
\begin{split}
n\Delta_n
&\le 2n\log t-2\log C-\log2
+n[(1+b_A)^2-1]+t^{-2}(1+b_B)^2\\
&\hspace{12mm}-(2n+2)\log(1-v/n)+1/(3n).
\end{split}
\tag{12}
\]
Here
\[
n[(1+b_A)^2-1]\le2c+(4/3+1/16)\ell^4/n,\qquad
t^{-2}(1+b_B)^2\le t^{-2}.
\]
Also \(-\log(1-u)\le u+u^2/[2(1-u)]\) for \(0\le u<1\) by the power series, so
\[
-(2n+2)\log(1-v/n)\le2v+\tfrac16\ell^4/n.
\]
For the last bound, the extra \(2v/n\) is at most \(\ell^4/(72n)\), and the quadratic remainder is at most \(\ell^4/(7n)\) using \(v/n\le1/400\) and \(n+1\le2n\).

Put \(y=e^{-2\ell}=e^{-3/10}/(8n)\). Then \(\log t=\log(1-y)-\log(1+y)\le-2y\), and \(-2\log C-\log2\le-2\ell+\log2\). Since \(y\le1/3\), \(1/t-1\le3y\), \(1-t\le2y\), \(t^{-2}-1\le9y\). Therefore the main terms of (12) satisfy
\[
\begin{split}
2n\log t-2\log C-\log2+2c+2v+t^{-2}
&\le \log2-\tfrac12-\tfrac12 e^{-3/10}+(9\ell+9)y\\
&\le \log2-\tfrac12-\tfrac12 e^{-3/10}+\ell^4/(100n).
\end{split}
\]
In the first line we used \(2c+2v-2\ell=\ell(5/t-t-4)/2-3/2\). The second uses \(\ell\ge6\) and \(y\le1/(8n)\). The remaining Stirling term \(1/(3n)\le\ell^4/(3888n)\). Adding the error budgets, \(67/48+1/6+1/100+1/3888<2\), establishes
\[
n\Delta_n\le \log2-\tfrac12-\tfrac12 e^{-3/10}+2\ell^4/n<0
\qquad(n\ge16384).
\tag{13}
\]
The final strict inequality follows from the rational comparison
\[
694/1000-1/2-(1481/2000)/2+2(121/20)^4/16384<0.
\]
The alternating exponential series gives \(e^{-3/10}\ge1-3/10+9/200-9/2000=1481/2000\). The log2 bounds follow from the positive atanh series at \(1/3\). All these rational margins are kernel checked.

## 4. Effective positivity of the source threshold polynomial

Write \(m=n-2\), \(\ell'=\ell\sqrt{m/n}\), and redo the moment definitions of Section 2 with \(m,\ell'\) in place of \(n,\ell\). Now \(\ell'\ge6\) (at the endpoint use \(6.0405(1-2/16384)>6\)) and \(\ell'^2/m=\ell^2/n\le1/100\). In this section \(C=\cosh\ell'\), \(S=\sinh\ell'\), \(t=S/C\). For \(Q=q_{n-1}q_{n-3}-q_{n-2}^2\), the exact odd/even moment identities give
\[
Q/(z^mF_m^2)=(1+1/m)O_0O_1-E_0^2.
\tag{14}
\]
Let \(v_e=(\ell'^2-\ell' t)/4\), \(v_o=(\ell'^2-3\ell'/t+3)/4\), \(w_o=(\ell'^2+\ell'/t-1)/4\). These are the means of \(r(r-1)\) in the even and odd series and \(r(r-1)+2r\) in the odd series, respectively. In particular they are nonnegative. From (5),
\[
O_0\ge S(1-v_o/m),\quad O_1\ge S(1-w_o/m),\quad
E_0\le C(1-v_e/m+\ell'^4/(12m^2)).
\]
The last error uses \(r^2(r-1)^2/2\le r^4/2\) and \(T_4/32\le11\ell'^4/160<\ell'^4/12\). We have \(v_e,v_o\le\ell'^2/4\), \(w_o\le\ell'^2/3\), so the lower product factors are positive. Expanding the first product in (14) gives a lower bound \(S^2[1+(1-v_o-w_o)/m-\ell'^2/m^2]\). Squaring the upper bound on \(E_0\), whose relative correction has absolute value at most \(\ell'^2/(4m)\), gives \(E_0^2\le C^2[1-2v_e/m+\ell'^4/(4m^2)]\); here \(2/12+1/16<1/4\). The first-order expression simplifies exactly:
\[
S^2(1-v_o-w_o)+2C^2 v_e=(S^2+\ell'^2)/2.
\]
Using \(C^2-S^2=1\), \(\ell'\ge6\), and dropping the positive \(\ell'^2/(2m)\), (14) yields
\[
Q/(z^mF_m^2)\ge -1+S^2/(2m)-C^2\ell'^4/(3m^2).
\tag{15}
\]
Since \(\ell'\le\ell\), \(C^2\le (8n e^{3/10}+3)/4\le3n\), by \(e^{3/10}<7/5\). Also \(\ell-\ell'\le2\ell/n\), so \(S^2/(2m)\ge e^{3/10}(n/m)(1-4\ell/n)-1/(4m)\). Use \(e^{3/10}\ge13/10\) and \(\ell'^4/m^2=\ell^4/n^2\) in (15):
\[
Q/(z^mF_m^2)\ge 3/10-(26/5)\ell/n-1/(4m)-\ell^4/n>0.
\tag{16}
\]
The last sign follows at every \(n\ge16384\) from monotonicity of the error terms and the rational inequality
\[
3/10-(26/5)(121/20)/16384-1/(4\cdot16382)-(121/20)^4/16384>0.
\]
For the elementary exponential estimates, \(e<11/4\) follows by summing through \(1/24\) and bounding the tail by \(1/100\); \(e^{3/10}<7/5\) follows by summing through degree two and bounding the tail by \((9/2000)/(1-3/40)\). This proves that the explicit activity (1) is strictly inside the source's claimed lower interval, completing the unbounded range.

## 5. Exact finite coverage: positive recurrences and integer intervals

The finite gap is covered without any floating-point assumptions, subtractive inclusion-exclusion, or logarithm library. At rational \(z=p/1000\), set \(a_2=1000/p\). Define normalized clique polynomials
\[
e_j=\frac{q_{2j}(z)}{z^j(2j-1)!!},\qquad
v_j=\frac{q_{2j+1}(z)}{z^j(2j+1)!!}.
\]
The vertex-deletion recurrence gives \(e_0=v_0=1\) and
\[
e_j=e_{j-1}+a_2v_{j-1},\qquad v_j=(e_j+2jv_{j-1})/(2j+1).
\tag{17}
\]
For the missing-matching moments let \(P_j=\mathbb E(Y^2-z)^j\), \(W_j=\mathbb E[Y(Y^2-z)^j]\). Normal integration by parts \(\mathbb E[Yg(Y)]=\mathbb E g(Y)+z\mathbb E g'(Y)\) gives
\[
W_j=P_j+2jz W_{j-1},\qquad P_{j+1}=W_j+2jz(P_j+zP_{j-1})\quad(j\ge1).
\]
Here \(P_0=W_0=P_1=1\). Normalize \(p_j=P_j/(z^j(2j-1)!!)\), \(w_j=W_j/(z^j(2j+1)!!)\). Then \(p_0=w_0=1,p_1=a_2\), and
\[
w_j=(p_j+2jw_{j-1})/(2j+1),\qquad
p_{j+1}=a_2 w_j+\frac{2j}{2j+1}p_j+
\frac{2j}{(2j+1)(2j-1)}p_{j-1}.
\tag{18}
\]
All coefficients are nonnegative rational numbers. With \(h=n/2\), normalize \(B,A\) by \(z^hF_n\) (here both by the same factor):
\[
B_0=p_h+p_{h-1}/(n-1),\qquad
A_0=B_0+(n-2)(w_{h-1}+w_{h-2}/(n-1)).
\tag{19}
\]
The first follows from \(B=P_h+zP_{h-1}\). For the second, delete the root: each of its \(n-2\) possible neighbors removes one of the forbidden matching edges and leaves three unpaired vertices, with moment \(\mathbb E[Y^3(Y^2-z)^{h-2}]=W_{h-1}+zW_{h-2}\). Thus (19) is exact.

In these variables the threshold sign and pressure upper bound (using (11)) are
\[
\frac{q_{n-1}q_{n-3}}{q_{n-2}^2}
=\frac{(n-1)a_2 v_{h-1}v_{h-2}}{e_{h-1}^2},\qquad
\Delta_n\le
\log(a_2 A_0^2+B_0^2)-(2+2/n)\log e_h-\log n+1-\log2/n+1/(3n^2).
\tag{20}
\]
The second follows because \(q_n=z^hF_n e_h\), \(Z_{D_n}=(z^hF_n)^2(A_0^2+zB_0^2)\); the factor \(z\) cancels from the pressure difference.

The [certificate](../sims/OddLobeEffective66.cpp) uses scale \(Q_0=2^{40}\) for the positive recurrences. It represents the lower and upper bounds on each normalized quantity by integers bounding its product with \(Q_0\), rounds every positive rational term down or up with integer division, and adds exactly. Induction on (17)–(19) proves the enclosing bounds. For the threshold it compares exact big integers, using lower \(v\)'s and upper \(e\).

For the pressure it uses scale \(R_0=2^{50}\) for logs. Given a rational \(x\ge1\), take the exact integer \(e\) such that \(x=2^e y,\ 1\le y<2\). Then \(\log x=e\log2+\log y\). For \(1\le y\le2\), set \(t=(y-1)/(y+1)\in[0,1/3]\) and use
\[
\log y=2\sum_{j=0}^{23}\frac{t^{2j+1}}{2j+1}+\text{positive tail},\qquad
\text{tail}\le\frac{2(1/3)^{49}}{49(1-1/9)}<1/R_0.
\]
Every product and division in this positive series is rounded by integer floor/ceiling; the upper result includes one extra unit for the tail. Thus the rational upper argument \(a_2A_{0,\rm hi}^2+B_{0,\rm hi}^2\) and rational lower \(e_{h,\rm lo}\) give rigorous logarithmic bounds. Subtract the lower bounds on the negative terms in (20), rounding their positive scalar multiples down. The code checks the stronger margins stated in the theorem. Witness selection is deterministic using the lower integer log bound for \(\log(8n)\) and a rounded rational approximation to (1); neither its accuracy nor the asymptotic result is assumed in the finite verification.

The arithmetic is integer-only. Recurrence numerators are products of unsigned 64-bit bounds by at most \(2^{14}\), with denominators at most \(2^{28}\); additions and narrowing are checked, and intermediates fit unsigned 128 bits. The log-scale products of two 64-bit integers fit unsigned 128 bits; the upper-rounding addition is checked. All larger rational comparisons and log inputs use arbitrary precision Boost integers. There is no floating-point evaluation. Reproduce:

    g++ -O3 -std=c++17 OddLobeEffective66.cpp -o odd66
    ./odd66 204 16382

Local run completed successfully:

    PASS: 8090 even orders 204..16382; exact rational z=p/1000; n*Q/q_(n-2)^2>1/10 and n*Delta<-3/20; integer arithmetic only

Together with the 99 existing small-order kernel witnesses and (13),(16), this proves the theorem without gaps. Independent review of the new analytic proof and finite algorithm is requested. No claim is made about the unresolved cubic onset outside its proved range, the even-degree clause, the exact first crossing of this family, or the global optimality of the family.
