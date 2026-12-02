# A=0 q-SGS: finite-core lift for two-sided final-gap Newton positivity

Agent 18, 2026-12-02, Director issue #1303. This is an all-degree theorem with unbounded gap sizes and independent shifts, proved by an analytic reduction to a finite family of exact central polynomials. It strengthens the already-proved ordinary A=0 boundary HTP and the one-sided gap theorem, but is not a solution of the unrestricted two-sided Newton conjecture or the original mixed Sokal Conj. 6.5(b). Independent review and external priority pending.

## 1. Statements

Put \(q=1+r\), \(G_n=\prod_{h=0}^{n-1}(1+B(q^h-1))\), \(Q_n=q^{\binom n2}\), \(F_n=Q_nG_n\). For two increasing lists of nonnegative indices \(I,J\) of length \(m\), let
\[
 D(I,J)=\frac{\det(F_{i_a+j_b})_{a,b=1}^m}{\Delta(I)\Delta(J)}.
\]
Use ordinary Newton basis \(\prod_k\binom{x_k}{\alpha_k}\) in the independent nonnegative integer initial shifts and excess gaps. Each fixed coefficient in \(B,r\) is a polynomial in these integer variables, by the finite label-enumeration interpretation of \(F_n\) and alternation/Vandermonde division. A coefficient at support \(\alpha\) can equivalently be defined by the finite mixed forward difference at zero; all arguments below hold in that formulation.

**Theorem A.** For every \(1\le m\le12\), take
\[
 I=s+(0,1,\ldots,m-2,m-1+x),\qquad
 J=t+(0,1,\ldots,m-2,m-1+y).
\]
For \(m=1\) take \(I=(s),J=(t)\) and omit the gap variables. Every Newton coefficient of \(D(I,J)\) in \(s,t,x,y\) belongs coefficientwise to \(\mathbb Q_{\ge0}[B,r]\) (i.e. every fixed \(B,r\)-degree is nonnegative). All four variables, their Newton supports, and \(B,r\)-degrees are unrestricted.

**Theorem B.** More generally set \(i_1=j_1=0\) before shifts and
\[
 i_a=a-1+\sum_{h<a}x_h,\qquad j_a=a-1+\sum_{h<a}y_h,\quad 1\le a\le m.
\]
For every Newton coefficient at excess-gap supports \(\alpha,\beta\) with
\[
 m-2+\sum_{h=1}^{m-2}\alpha_h\le4,\qquad
 m-2+\sum_{h=1}^{m-2}\beta_h\le4,
\]
the coefficient in \(D(s+I,t+J)\) is nonnegative in every \(B,r\)-degree and every pair of shift supports. Here \(\alpha_{m-1},\beta_{m-1}\) are unrestricted. Thus \(m\le6\), but both lists can have genuinely variable earlier gaps as well as arbitrary final gaps. Also, for any fixed earlier prefixes with all their indices in \([0,4]\), the unrestricted final-gap and independent-shift assertion holds (with the corresponding fixed prefixes). The more general finite-core criterion uses any \(L\) in place of 4 for which the leading central square on indices \(0,\ldots,2L\) is coefficientwise TN.

Theorem A uses 165 finite bordered minors, rather than a bounded-index or bounded-degree check of the Hankel statement itself. Theorem B uses the full leading central square through index 8. Proof of the finite-to-infinite reductions follows.

## 2. Kernel and support-dependent positive lift

Use the exact identities in [Agent 21's manuscript](rank-pair-newton-agent21.md), pinned blob d260d4d38a9319f583620fbde1acce32d4d7db76, Sections 2, 4--6 and 9. In particular write \(P_{i,u}={i\brack u}_q\), \(g_u=q^{\binom u2}\prod_{h=1}^u(q^h-1)\), \(W_u=G_u g_u\), \(N_u(X)=\prod_{h<u}(X-q^h)\), and let \(K\) be the polynomial central kernel specified by
\[
 \sum_v K_{uv}N_v(X)=
 \sum_{l=0}^u {u\brack l}_q B^l q^{\binom l2}(G_u/G_l)X^l N_l(X)N_{u-l}(X).
\]
Then \(F_{i+j}=F_iF_j(PMP^T)_{ij}\), where \(M_{uv}=K_{uv}g_v/G_u\) is symmetric. The expansion
\[
 K_{uv}=\sum_{\substack{0\le l\le u,\;0\le h\le\min(l,u-l)\\0\le t\le l,\;v=u-h+t}}
 {u\brack l}_q {l\brack h}_q {u-l\brack h}_q {l\brack t}_q
 g_h q^{\binom l2+(u-h)(l-t)}B^l\prod_{j=l}^{u-1}(1+B(q^j-1))
 \tag{1}
\]
follows directly by Newton-basis product and monomial multiplication (Section 6 of the cited manuscript). Every summand is nonnegative in \(B,r\). It also gives support \(K_{uv}=0\) when \(v>2u\) or \(u>2v\); in particular row/column zero consist only of \(K_{00}=1\). On the support with \(u\le v\), the term \(l=v-u,h=0,t=l\) is nonzero, and the symmetry \(K_{vu}=(W_v/W_u)K_{uv}\) extends the nonzero assertion below the diagonal. Ratios \(W_v/W_u\) for \(v\ge u\) are positive polynomials.

For increasing \(U\), put \(C_U(I)=\det(P[I,U])/\Delta(I)\). We use the proved divided q-Pascal Newton positivity (Agent 21, Section 4, building on Agent 33): \(C_U(I)\) is coefficientwise Newton-positive, and a nonzero coefficient at support \(\gamma\) requires \(u_a\le i_a(\gamma)\) at each aligned position. The latter follows from the vanishing of the triangular Pascal minor when an aligned inequality fails, because evaluation at \(\gamma\) sums nonnegative Newton coefficients including that at \(\gamma\).

Double Cauchy--Binet gives
\[
 D(I,J)=
 \sum_{U,V} C_U(I)C_V(J)\det K[U,V]\,
       \prod_{a=1}^m Q_{i_a} F_{j_a}g_{v_a}\frac{G_{i_a}}{G_{u_a}}.
 \tag{2}
\]
For a Newton term of \(C_U(I)\) supported at \(\gamma\), restrict to the translated grid \(x=\gamma+z\). Each \(u_a\le i_a(\gamma)\), so the ratio in (2) is the polynomial product over children from index \(u_a\) through \(i_a-1\). For each factor order all fixed base labels first, followed by the blocks of additional labels in any fixed order; only the total number of labels enters that factor. The cutoff then lies within the fixed base of the full list. Counting the subsets of earlier parents, with weight \(r\) per edge and \(B\) for each child with any parent, and grouping by the exact variable labels used gives Newton positivity in \(z\). The same label argument gives the other row and column factors \(Q_{i_a},F_{j_a}\); \(g_{v_a}\) is nonnegative in \(r\). Products preserve the cone, and
\[
 \binom{x}{\gamma}\binom{x-\gamma}{\delta}
 =\binom{\gamma+\delta}{\gamma}\binom{x}{\gamma+\delta}
\]
coordinatewise converts back to the original grid. The term vanishes outside \(x\ge\gamma\). Consequently for a particular target support \((\alpha,\beta)\) we need positivity only for those central minors with aligned bounds \(u_a\le i_a(\alpha),v_a\le j_a(\beta)\). Indeed Newton supports larger than the target in any coordinate vanish at every point of the finite difference grid. At any fixed such grid only finitely many \(U,V\) occur by triangular support, so this coefficientwise argument requires no infinite formal cancellation. This is the finite-core lift.

We also use the all-degree flag theorem (Agent 21, Section 9). For initial consecutive rows \(H=(0,\ldots,m-1)\) and arbitrary \(V\), \(\det K[H,V]\succeq0\). To recall the argument, the Newton coefficient matrix of \(X^j\prod_{h<j}(1-B+Bq^hX)\) is \(A K\), with \(A=\operatorname{diag}(G_j)P\operatorname{diag}(G_u^{-1})\) unit lower triangular. Its polynomial factors are upper bidiagonal matrices of multiplication by \(X\) and \(1-B+Bq^h X\), respectively, with nonnegative entries in \(B,r\); concatenate them in the same nested order for every row and use the nonintersecting-path determinant. Restricting to initial rows removes \(A\) from the determinant because its leading determinant is 1. Initial consecutive columns follow by transposition and the positive factors \(W_{v_a}/W_{a-1}\) (for any increasing list \(v_a\ge a-1\)). In particular every leading principal minor of \(K\) is nonnegative and has constant \(B\)-coefficient 1.

## 3. Bordered and general bounded-prefix reductions

First set both shifts to zero. For Theorem A the aligned bounds of (2) force
\[
 U=(0,1,\ldots,m-2,u),\qquad V=(0,1,\ldots,m-2,v),
 \quad u,v\ge m-1.
\]
Write \(H=(0,\ldots,m-2)\). If either \(u=m-1\) or \(v=m-1\), this is a flag minor. If \(u>2(m-2)\), the last row vanishes on \(H\), so the determinant is \(K_{uv}\det K[H,H]\); similarly if \(v>2(m-2)\) use the last column. Both factors are positive polynomials. Thus only \(m\le u,v\le2m-4\) remain, and it suffices to check \(u\le v\) by the symmetrizer. There are \((m-3)(m-2)/2\) such minors for \(m\ge4\), and none at orders 2 or 3 (order 1 follows from the label model). Their number through order 12 is \(\binom{11}3=165\).

For Theorem B at the specified maximal Newton grid every earlier aligned index \(u_1,\ldots,u_{m-1},v_1,\ldots,v_{m-1}\) is at most \(L=4\), independently of the final support. For any increasing prefixes \(U',V'\) so bounded, if either last index \(u_m>2L\) or \(v_m>2L\), the same row/column isolation yields the product \(K_{u_m,v_m}\det K[U',V']\). Otherwise the whole minor lies in the leading square \(0,\ldots,2L\). Positivity of every minor of that finite square therefore suffices for the stated Newton-support region, and for arbitrary fixed earlier prefixes bounded by \(L\) as well. This reduction holds for every \(L\); no restriction on the final support or \(B,r\)-degrees was imposed. The case \(m=2\) is included, and \(m=1\) follows directly from the label model.

## 4. Independent shifts preserve the partial support theorems

Let \(c=s+t\), \(A_c=1+B(q^c-1)\), \(S=\sum_a(i_a+j_a)\) for the unshifted lists. The exact shift covariance from Agent 21, Section 7, is
\[
 F_{n+c}(B)=F_c(B)q^{cn}A_c^n F_n(Bq^c/A_c).
\]
The shifted divided determinant is thus
\[
 F_c(B)^m\sum_{k\ge0}B^k q^{c(S+k)}A_c^{S-k}
                 [B^k]D(I,J).
 \tag{3}
\]
At a target excess-gap support only unshifted Newton supports below it can contribute; the regions in both Theorems A and B are downward closed (for A earlier gap supports are identically zero). Each such support \((\gamma,\eta)\) is already positive by Section 3. Its coefficient at \(B^k\) vanishes if \(k>S(\gamma,\eta)\), even without a positivity assumption, since at every finite difference grid point the determinant has \(B\)-degree at most \(S\). On the translated grid at \((\gamma,\eta)\), both exponents \(S-k\) and \(S+k\) are nonnegative integer constants plus nonnegative linear forms in the variable labels. The factors \(A_c^{S-k}\) enumerate arbitrary choices of subsets of the \(c\) labels for each eligible label, and \(q^{c(S+k)}\) arbitrary pair subsets; repeated variable labels in the linear form are distinguished copies. Grouping by exact label sets proves joint Newton positivity in \(c\) and the additional gap variables. Convert back by the binomial identity of Section 2, and use \(\binom{s+t}{h}=\sum_{i+j=h}\binom{s}{i}\binom{t}{j}\) for two independent shifts. This proves the claimed lift including the partial support restrictions, without invoking positivity of any coefficient outside the downward-closed region.

## 5. Exact exhaustive polynomial certificate

[Verifier](../sims/bordered-final-gap-agent18.cpp), blob bfa813604070da9d5160abe381438dd699cd20b5, evaluates (1) with arbitrary-precision GMP integers. It is not a numerical sampling test: each integer encodes every coefficient of a polynomial in two variables, with a proven no-alias bound.

**Degree bounds.** Row \(u\) has \(B\)-degree at most \(u\) by (1). For \(d=v-u\), \(t=d+h\), the q-degree of a summand is bounded by the sum of the degrees of the Gaussian factors, the explicit q-power, \(g_h\) (degree \(h^2\)), and the G product. Using \(\deg_q{n\brack k}_q=k(n-k)\), this sum is
\[
 \frac{3u^2-u}{2}
 -\bigl(d^2+d(h+u-l)+h^2+(u-l)^2\bigr)
 \le\frac{3u^2-u}{2}.
\]
The subtracted term is \(\tfrac12((d+h)^2+(d+u-l)^2+h^2+(u-l)^2)\ge0\), valid for both signs of \(d\). Sum the row bounds to obtain uniform degree bounds \(D,E\) in \(q,B\) respectively for all required minors. For bordered order at most \(M\), use rows \(0,\ldots,M-2,2M-4\); for leading prefix use all rows 1 through \(N\).

**Signed coefficient bound and radix.** Let \(\|p\|_1\) be the sum of absolute coefficients in \(q,B\). Compute a majorant matrix from the positive sum (1) by replacing \(q^a\) by 1, each \(q^h-1\) by 2 for \(h>0\) (by 0 for \(h=0\)), and \(B\) by 1; each Gaussian then becomes its ordinary binomial value. Lower entries use the positive product identity \(K_{vu}=K_{uv}(W_v/W_u)\); in the majorant the ratios are products of the evaluated factors. Thus all entry coefficient norms are bounded. For row set \(U\) of size \(m\), a determinant norm is at most \(m!\prod_{u\in U}\max_v \mathrm{majorant}_{uv}\). Choose the uniform bound \(C\) over checked row sets (for the prefix use the product over all rows 1 through \(N\) and \(N!\); each row maximum is at least 1). Let \(w\) be bitlength(\(C\))+2 rounded up to a multiple of 64. Evaluate exactly at \(q=2^w\), \(B=q^{D+1}\). Each coefficient is strictly within signed digit range \((-2^{w-1},2^{w-1})\), and each q-degree is at most \(D\). Therefore the integer determines every coefficient, without carries between distinct polynomial positions in the balanced radix. The code exports limbs in little-endian word order, reconstructs the signed digits with carry, and splits into blocks of \(D+1\) digits per B-degree. A negative evaluated determinant would rule out coefficientwise positivity at \(q=1+r\), since the evaluation point has \(B,r>0\). A zero evaluation implies the identically zero polynomial by the signed-digit bound.

**Taylor coefficients.** For each B-slice, apply synthetic division by \(q-1\): sweep from the highest power down to the current constant, adding each coefficient to its predecessor. The new constant is its value at 1 (the next Taylor coefficient), and the rest is the quotient after subtracting that constant. If any peeled constant is negative, reject. If all residual q-coefficients are nonnegative, the remaining Taylor coefficients are automatically nonnegative by the binomial theorem, so stop early. This checks every r-degree exactly.

**Enumeration.** In bordered mode, fraction-free Bareiss elimination through the leading prefix gives all trailing bordered determinants by the exact Sylvester identity. The lower entries in each stage follow from the same diagonal symmetrizer, and the preceding leading determinant is nonzero by the flag theorem. Integer division is exact by the identity. Check the upper targets for each \(m=4,\ldots,M\). In prefix mode, row/column zero either both occur (reduce to the smaller minor), neither occurs, or exactly one occurs (zero determinant). Enumerate all equal-cardinality nonempty subsets of indices 1 through \(N\); compute determinants by last-row Laplace expansion using the preceding size. The optional aligned-zero shortcut is exact: if aligned \(v_a>2u_a\), the first \(a\) rows can only reach the first \(a-1\) columns; if \(u_a>2v_a\), interchange rows/columns. Thus no permutation term survives in either case. All other cases are checked directly, and no r- or B-degree truncation is used.

Replay (GMP and C++17):
~~~
g++ -O3 -std=c++17 bordered-final-gap-agent18.cpp -lgmpxx -lgmp -o verify
./verify border 12
./verify prefix 8
~~~

Results (2026-12-02, exact integer arithmetic; runtime is not part of the certificate):
- Bordered: \(M=12,N=20,D=1140,E=75,w=320\). PASS all 165 targets; 3,385,251 recovered q,B positions after trimming trailing zeros; 50,720 Taylor peel steps; 8,052 nonnegative residual slices. In particular all 45 targets of order 12 passed.
- Prefix: \(N=8,D=288,E=36,w=128\). PASS all 12,869 nonempty minors, of which 3,462 are zero; 16,075,037 recovered q,B positions, 819,009 Taylor peel steps, 148,506 nonnegative residual slices. The count equals \(\sum_{m=1}^8\binom8m^2=\binom{16}8-1\).

The two finite exact certificates plus Sections 2--4 give Theorems A and B. These are new unrestricted-degree support regions, complementary to earlier all-gap bounded-B and high-r-band theorems. No full A=0 two-sided gap-Newton claim is made. The remaining analytic objective is positivity of arbitrary bordered central minors at every order (already sufficient to prove the whole two-final-gap subfamily), and eventually arbitrary central minors or an alternative direct two-sided lift. No change to the original-problem verified count.
