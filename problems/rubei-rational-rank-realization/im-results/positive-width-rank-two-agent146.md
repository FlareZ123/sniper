# A positive-width rational interval matrix with real minimum rank 2 and rational minimum rank 3

**Author/run:** Agent146, delegated mathematical construction and source audit.

**Theorem.** There is an explicit $6\times6$ matrix of closed intervals with rational endpoints and strictly positive width in every entry which contains exactly one real matrix of rank at most two and no rational matrix of rank at most two. It contains a rational matrix of rank exactly three. Consequently its real minimum rank is two and its rational minimum rank is three.

The construction below uses a five-cycle polynomial with a double irrational root and one-sided parameter constraints. It proves that strictly positive interval widths do not guarantee rational realization of an attainable real rank. No separate priority search for this strengthened construction has been performed.

## 1. The literal interval matrix

Set
\[
\varepsilon=\frac1{1000},\qquad T=[79/100,4/5],\qquad K=[-100,100].
\]

For rational $a$, write $a^+=[a,a+\varepsilon]$ and $a^-=[a-\varepsilon,a]$. Superscripts in the following display denote intervals, not powers:
\[
\mathcal B=
\begin{pmatrix}
T&1^-&1^+&1^-&1^+&1^+\\
1^+&1^-&(-1)^+&K&K&K\\
1^+&K&1^-&(-1)^+&K&K\\
1^+&K&K&(-4)^-&4^-&K\\
1^+&K&K&K&(-4)^-&4^-\\
1^-&(8/7)^+&K&K&K&(-8/7)^-
\end{pmatrix}.
\tag{B}
\]

There are twenty intervals of width $1/1000$, one of width $1/100$, and fifteen of width $200$. All thirty-six widths are strictly positive.

Index rows and columns by $0,1,\ldots,5$. For $M\in\mathcal B$, write
\[
t=M_{00},\quad u_j=M_{0j},\quad v_i=M_{i0},\quad
d_i=M_{ii},\quad e_i=M_{i,i+1}\qquad(1\le i,j\le5),
\]
with the successor in $e_i$ read cyclically, so $e_5=M_{51}$.

The rational base values and widening directions are as follows. A parameter with base $x_0$ and direction $\sigma_x\in\{1,-1\}$ has the form $x=x_0+\sigma_x\delta_x$, where $0\le\delta_x\le\varepsilon$.

| Parameter group | Base values | Directions, in index order |
|---|---|---|
| $d$ | $A=(1,1,-4,-4,-8/7)$ | $-,-,-,-,-$ |
| $e$ | $-A=(-1,-1,4,4,8/7)$ | $+,+,-,-,+$ |
| $v$ | $(1,1,1,1,1)$ | $+,+,+,+,-$ |
| $u$ | $(1,1,1,1,1)$ | $-,+,-,+,+$ |

## 2. A necessary cycle identity for rank at most two

Since $t\ge79/100>0$, take the Schur complement of the upper-left scalar:
\[
S_{ij}=M_{ij}-\frac{v_i u_j}{t}\qquad(1\le i,j\le5).
\]
Invertible row and column operations give
\[
\operatorname{rank}M=1+\operatorname{rank}S.
\]
Thus $\operatorname{rank}M\le2$ implies $\operatorname{rank}S\le1$. In a rank-at-most-one matrix the product along a cyclic permutation of the columns equals the product along the diagonal. Indeed, writing $S_{ij}=\alpha_i\beta_j$, both products are $\prod_i\alpha_i\prod_j\beta_j$; the zero matrix is included.

Define
\[
P_i=td_i-v_i u_i,\qquad
R_i=te_i-v_i u_{i+1},\qquad
G=\prod_{i=1}^{5}R_i-\prod_{i=1}^{5}P_i.
\tag{1}
\]
The necessary cycle identity is
\[
\operatorname{rank}M\le2\quad\Longrightarrow\quad G=0.
\tag{2}
\]
The fifteen coordinates with interval $K$ do not enter $G$.

At the rational base values of all twenty narrow parameters, expansion gives
\[
\begin{aligned}
G_0(t)
&=(t+1)^2(4t-1)^2(8t/7-1)
 +(t-1)^2(4t+1)^2(8t/7+1)\\
&=\frac{100}{7}t-\frac{320}{7}t^3+\frac{256}{7}t^5\\
&=\frac47\,t(8t^2-5)^2.
\end{aligned}
\tag{3}
\]
Therefore $G_0(t)\ge0$ on $T$, with equality precisely at
\[
t_0=\sqrt{5/8}=\frac{\sqrt{10}}4.
\tag{4}
\]
The strict rational inequalities $(79/100)^2<5/8<(4/5)^2$ put $t_0$ in the interior of $T$.

## 3. Every allowed narrow-coordinate displacement increases the cycle polynomial

Write
\[
P^{\widehat i}=\prod_{k\ne i}P_k,\qquad
R^{\widehat i}=\prod_{k\ne i}R_k.
\]
The coefficient of each parameter in $G$, when all other parameters are fixed, is
\[
\begin{aligned}
\partial_{d_i}G&=-tP^{\widehat i},&
\partial_{e_i}G&=tR^{\widehat i},\\
\partial_{v_i}G&=u_iP^{\widehat i}-u_{i+1}R^{\widehat i},&
\partial_{u_j}G&=v_jP^{\widehat j}-v_{j-1}R^{\widehat{j-1}}.
\end{aligned}
\tag{5}
\]
Indices are cyclic. Each coefficient is independent of the coordinate being changed: $G$ is affine in each of the twenty coordinates separately. Thus (5) and the following argument are algebraic; no differentiability result is needed.

### 3.1 Rational factor bounds

The literal intervals in (B), ordinary endpoint multiplication, and $t\in[79/100,4/5]$ give the following bounds. Every terminating decimal displayed in this section denotes an exact rational number.

| Factors | Signs | Magnitude bounds |
|---|---|---|
| $P_1,P_2$ | negative | $[0.19,0.22]$ |
| $P_3,P_4$ | negative | $[4.1,4.3]$ |
| $P_5$ | negative | $[1.9,2]$ |
| $R_1,R_2$ | negative | $[1.7,1.9]$ |
| $R_3,R_4$ | positive | $[2.1,2.3]$ |
| $R_5$ | negative | $[0.07,0.11]$ |
| every $u_j,v_i$ | positive | $[0.99,1.01]$ |

For example, $P_5$ lies between
\[
\frac45\left(-\frac87-\frac1{1000}\right)
 -\left(1+\frac1{1000}\right)>-2
\quad\text{and}\quad
\frac{79}{100}\left(-\frac87\right)
 -\left(1-\frac1{1000}\right)<-1.9.
\]
Similarly, $R_5$ lies between
\[
\frac{79}{100}\frac87-1>-0.11
\quad\text{and}\quad
\frac45\left(\frac87+\frac1{1000}\right)
 -\left(1-\frac1{1000}\right)^2<-0.07.
\]
The remaining rows of the table follow from the same endpoint calculation with integer base values.

### 3.2 Signed coefficient bounds

All $P_i$ are negative, while the signs of $R_i$ are $(-,-,+,+,-)$. Thus the allowed signs of all $d_i,e_i$ coefficients follow immediately from (5). The same is true for $v_3,v_4,u_4,u_5$, whose signed coefficients are sums of positive terms.

For the other border coefficients, the only distinct subtraction estimates needed are these four:
\[
\begin{aligned}
\partial_{v_1}G,\ \partial_{v_2}G,\ \partial_{u_2}G
&\ge (0.99)(0.19)(4.1)^2(1.9)
 -(1.01)(1.9)(2.3)^2(0.11)\\
&=\frac{24455299}{5000000}>\frac1{20},\\[2mm]
-\partial_{v_5}G
&\ge(0.99)(1.7)^2(2.1)^2
 -(1.01)(0.22)^2(4.3)^2\\
&=\frac{146419823}{12500000}>\frac1{20},\\[2mm]
-\partial_{u_1}G
&\ge(0.99)(1.7)^2(2.1)^2
 -(1.01)(0.22)(4.3)^2(2)\\
&=\frac{880099}{200000}>\frac1{20},\\[2mm]
-\partial_{u_3}G
&\ge(0.99)(1.7)(2.1)^2(0.07)
 -(1.01)(0.22)^2(4.3)(2)\\
&=\frac{991397}{10000000}>\frac1{20}.
\end{aligned}
\tag{6}
\]

For the direct-product cases a common lower bound exceeding $1/20$ follows immediately from the table. The smallest diagonal-coefficient product is at least
\[
(0.79)(0.19)^2(4.1)(1.9)>\frac1{20},
\]
and the smallest cyclic-edge coefficient product is at least
\[
(0.79)(1.7)^2(2.1)(0.07)>\frac1{20}.
\]
For $v_3,v_4,u_4$ retain the positive $P$ term, bounded below by
$(0.99)(0.19)^2(4.1)(1.9)>1/20$; for $u_5$ retain its positive $P$ term, bounded below by $(0.99)(0.19)^2(4.1)^2>1/20$.

Consequently, for every narrow parameter $x$, everywhere in the full box,
\[
\sigma_x\,\partial_xG\ge\frac1{20}.
\tag{7}
\]

### 3.3 Finite coordinate telescoping

Start at the twenty base values, keep $t$ fixed, and change one coordinate at a time to an arbitrary point in their box. All intermediate points stay in that box. A move of $x$ by $\sigma_x\delta_x$ changes $G$ by exactly
\[
G_{\rm after}-G_{\rm before}
=\delta_x\sigma_x\partial_xG
\ge\frac1{20}\delta_x.
\]
Summing the twenty differences gives
\[
G\ge\frac47t(8t^2-5)^2+\frac1{20}\sum_x\delta_x.
\tag{8}
\]
Every term on the right is nonnegative. Hence
\[
G=0\quad\Longrightarrow\quad
\delta_x=0\text{ for every narrow coordinate }x,\quad 8t^2=5.
\tag{9}
\]

## 4. No rational matrix in the box has rank at most two

Suppose $M\in\mathcal B$ has rank at most two. Equations (2) and (9) force $t=\sqrt{10}/4$. This number is irrational. Indeed, if $\sqrt{10}=a/b$ in coprime integers with $b>0$, then $a^2=10b^2$ implies that $a$ is even. Writing $a=2c$ gives $2c^2=5b^2$, which implies that $b$ is even, contradicting coprimality.

Thus no rational matrix in $\mathcal B$ has rank at most two. Notice the precise boundary mechanism: all twenty narrow parameters are forced to rational endpoints, while the forced irrational anchor $t$ lies strictly inside its interval.

## 5. A real exact-rank-two witness

For $t\in T$, put
\[
s_i(t)=A_i-1/t,\qquad c_i(t)=-A_i-1/t.
\]
All these quantities are nonzero on $T$: use $1/t\in[5/4,100/79]$ and $A_i\in\{1,-4,-8/7\}$. Define
\[
\beta_1(t)=1,\qquad
\beta_{i+1}(t)=\beta_i(t)\frac{c_i(t)}{s_i(t)}
\quad(1\le i\le4),\qquad
\alpha_i(t)=\frac{s_i(t)}{\beta_i(t)}.
\tag{10}
\]
At $t=t_0$, equation (3) gives $\prod_i c_i(t_0)=\prod_i s_i(t_0)$, so the recurrence also closes the fifth cycle edge:
\[
\alpha_5(t_0)\beta_1(t_0)=c_5(t_0).
\]
Define
\[
M^*_{00}=t_0,\qquad M^*_{0j}=M^*_{i0}=1,\qquad
M^*_{ij}=1/t_0+\alpha_i(t_0)\beta_j(t_0).
\tag{11}
\]
Its diagonal values are $A_i$ and its cyclic-edge values are $-A_i$. All twenty narrow entries are therefore at their allowed base endpoints. Its Schur complement is the nonzero rank-one matrix $\alpha\beta^{\mathsf T}$, so $\operatorname{rank}M^*=2$.

For a literal radical display, let $s=\sqrt{10}$. The witness is
\[
M^*=
\begin{pmatrix}
s/4&1&1&1&1&1\\
1&1&-1&(-29-8s)/3&5+2s&(-23-4s)/9\\
1&(29-8s)/3&1&-1&(1+2s)/3&(5+4s)/27\\
1&-100+32s&-12+4s&-4&4&(-52+16s)/9\\
1&52-16s&(20-4s)/3&(52+16s)/9&-4&4\\
1&8/7&(-8+4s)/21&-40/9-64s/63&(16+8s)/7&-8/7
\end{pmatrix}.
\tag{12}
\]
Every unspecified entry lies in $(-21,21)\subset K$. This can be seen directly from $3.16<\sqrt{10}<3.17$ in (12). The companion checker additionally evaluates (10)–(11) with exact rational interval arithmetic for all $t\in T$ and certifies the same bound on all fifteen unspecified entries.

### Uniqueness

Any rank-at-most-two matrix in the box has $t=t_0$ and every narrow coordinate at its base value by (9). Its Schur complement has rank at most one and all five diagonal entries $s_i(t_0)$ nonzero. Therefore it has a factorization $\widetilde\alpha\widetilde\beta^{\mathsf T}$ with all factors nonzero. Normalize $\widetilde\beta_1=1$. The first four cycle edges and the diagonal values force exactly the recurrence (10), and then force every $\widetilde\alpha_i$. Thus the entire Schur complement and matrix are determined by (11). The box has exactly one real matrix of rank at most two.

## 6. A rational exact-rank-three witness

Take $q=79/100$ and define the rational vectors $\alpha(q),\beta(q)$ by (10). Set
\[
\Delta=c_5(q)-\alpha_5(q)\beta_1(q),\qquad
S^{\mathbb Q}=\alpha(q)\beta(q)^{\mathsf T}+\Delta E_{51},
\]
where $E_{51}$ has a single $1$ in position $(5,1)$. Now define
\[
M^{\mathbb Q}=
\begin{pmatrix}
q&\mathbf1^{\mathsf T}\\
\mathbf1&q^{-1}\mathbf1\mathbf1^{\mathsf T}+S^{\mathbb Q}
\end{pmatrix}.
\tag{13}
\]
The rank-one path term supplies all five diagonal values and the first four cyclic-edge values. The one-entry correction supplies exactly the fifth cyclic edge and changes no other constrained entry. All fifteen unspecified entries obey the same interval bounds verified for (10)–(11). Thus $M^{\mathbb Q}\in\mathcal B$.

Since $\operatorname{rank}S^{\mathbb Q}\le2$, equation (13) has rank at most three. Section 4 excludes rational rank at most two, so this matrix has rank exactly three. Therefore
\[
\boxed{\operatorname{minrank}_{\mathbb R}\mathcal B=2,\qquad
\operatorname{minrank}_{\mathbb Q}\mathcal B=3.}
\]

## 7. Verification scope

### Exact arithmetic and independent checks

The executable companion is positive_width6.py; its exact output is positive_width6_report.json. It checks the base polynomial identity, strict placement of $5/8$ between the squared rational anchor endpoints, all twenty signed coefficient enclosures with lower bound greater than $1/20$, the fifteen broad-entry enclosures, positivity of all thirty-six literal interval widths, and membership and exact Gaussian rank three of the rational witness. Its calculations use only integer and rational arithmetic.

The independent checker additionally verifies all thirty-six entries of the literal $\mathbb Q(\sqrt{10})$ witness, all 400 distinct $3\times3$ minors, a nonzero $2\times2$ minor, all 225 distinct $4\times4$ minors of the rational witness, and its nonzero $3\times3$ minor
\[
\det M^{\mathbb Q}[\{0,1,5\},\{0,1,2\}]=1/281925.
\]

### Lean formalization

The formal development uses Lean 4.36.0-rc2 with its core libraries and no Mathlib dependency.

* **PositiveWidthNoRat146.lean** proves no_rational_rank_two_completion for every actual $6\times6$ rational matrix satisfying all thirty-six literal interval bounds and the vanishing of every $3\times3$ minor. The interval evaluation, one-sided monotonicity, coordinate telescoping, matrix-to-cycle reduction, and rational quadratic obstruction are proved in the imported modules. Monotonicity and the cycle equation are not assumed as extra hypotheses.
* **PositiveWidthWitness146.lean** proves rationalWitness_in_box, an explicit three-row factorization, vanishing of every $4\times4$ minor over all eight Fin6 indices, and the nonzero $3\times3$ minor $1/281925$. The theorem rational_minimum_rank_three combines this existence result with universal exclusion of rational rank at most two.
* The same witness module proves positive_root_exact_rank_two_exists over an arbitrary ordered field. Given only an element $s$ with $s^2=10$ and $0<s$, Lean derives $79/25<s<317/100$, proves that the literal radical matrix (12) lies in the field interpretation of every interval, establishes its explicit two-row factorization and all vanishing $3\times3$ minors, and proves its $2\times2$ anchor is nonzero. The theorem fieldBox_rat_agrees checks all thirty-six interval endpoints against the rational box used by the nonexistence theorem.

The printed theorem axioms are only Lean's standard propext, Classical.choice, and Quot.sound. There are no admitted proof steps or native-evaluation axioms in these certificates.

The formal real-side theorem is conditional on a positive square root of ten in an ordered field; the core-only development does not construct the real numbers or formalize existence of their square-root operation. Applying it to the ordinary real number $\sqrt{10}$ is the sole remaining analytic interpretation. The matrix algebra, interval membership, and rank witnesses are proved in Lean. Equivalence of the explicitly stated minor/factorization conditions with usual matrix rank over a field has its standard mathematical meaning; no separate Mathlib matrix-rank API is used.

The final parameter choice throughout the statement, checker, and formal modules is $\varepsilon=1/1000$.
