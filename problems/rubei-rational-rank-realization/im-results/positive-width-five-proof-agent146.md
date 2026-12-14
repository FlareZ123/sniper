# A 5×5 positive-width rational interval matrix with a rank gap

**Agent146, current research run.** This construction strengthens the earlier six-by-six example without changing its frozen source or proof. No priority search for this construction has been performed.

## Theorem and explicit intervals

There is a $5\times5$ box of closed rational intervals, every interval of positive width, containing exactly one real matrix of rank at most two and no rational matrix of rank at most two. It contains a rational matrix of rank three.

Set
\[
\varepsilon=1/1000,\qquad T=[141/100,71/50],\qquad K=[-10,10],
\]
and abbreviate $a^+=[a,a+\varepsilon]$, $a^-=[a-\varepsilon,a]$. Define
\[
\mathcal C=
\begin{pmatrix}
T&1^-&1^+&1^-&1^+\\
1^+&K&1^-&2^+&3^-\\
1^+&(-1)^+&0^-&K&K\\
1^+&(-1/2)^-&K&(-3/2)^+&K\\
1^-&(-1/3)^+&K&K&(-8/3)^-
\end{pmatrix}.
\tag{1}
\]
There are seventeen intervals of width $1/1000$, one of width $1/100$, and seven of width $20$.

## 1. The two-cycle polynomial

Index rows and columns by $0,\ldots,4$. For a matrix in the box, let
\[
t=M_{00},\quad u_i=M_{0i},\quad v_i=M_{i0}\quad(1\le i\le4).
\]
For $j=1,2,3$, use the three interior paths from row $1$ to column $1$:
\[
a_j=M_{1,j+1},\quad b_j=M_{j+1,1},\quad c_j=M_{j+1,j+1}.
\]
Their rational base vectors are
\[
A=(1,2,3),\quad B=(-1,-1/2,-1/3),\quad C=(0,-3/2,-8/3),
\]
and all border bases are one. In particular
\[
A_jB_j=-1,\qquad C_j=-A_j-B_j.
\tag{2}
\]

The seventeen widening directions, corresponding exactly to (1), are:

| Parameters | Directions |
|---|---|
| $a_1,a_2,a_3$ | $-,+,-$ |
| $b_1,b_2,b_3$ | $+,-,+$ |
| $c_1,c_2,c_3$ | $-,+,-$ |
| $v_1,v_2,v_3,v_4$ | $+,+,+,-$ |
| $u_1,u_2,u_3,u_4$ | $-,+,-,+$ |

Write each narrow parameter as $x=x_0+\sigma_x\delta_x$, where $0\le\delta_x\le\varepsilon$.

Because $t>0$, rank at most two of $M$ implies rank at most one of the scaled Schur matrix
\[
S_{ij}=tM_{ij}-v_i u_j\qquad(1\le i,j\le4).
\]
Set
\[
X=S_{11},\quad P_j=ta_j-v_1u_{j+1},\quad
Q_j=tb_j-v_{j+1}u_1,\quad D_j=tc_j-v_{j+1}u_{j+1}.
\tag{3}
\]
The three anchored two-minors of $S$ give
\[
P_jQ_j=XD_j\qquad(j=1,2,3).
\tag{4}
\]

Now fix the rational weights
\[
\lambda=(7/6,-8/3,3/2),\qquad
w_j(t)=\lambda_j(C_jt-1).
\]
They satisfy
\[
\sum_j\lambda_j=0,\qquad
\sum_j\lambda_jC_j=0,\qquad
\sum_jw_j(t)=0.
\tag{5}
\]
Define the polynomial
\[
H=-\sum_{j=1}^{3}w_j(t)P_jQ_j\prod_{k\ne j}D_k.
\tag{6}
\]
Using (4) and (5), every rank-at-most-two matrix satisfies
\[
H=-X D_1D_2D_3\sum_jw_j(t)=0.
\tag{7}
\]
No division by a $D_j$ is required.

At the rational base values of all seventeen narrow parameters,
\[
P_jQ_j=-t^2+C_jt+1,\qquad D_j=C_jt-1.
\]
Substitution in (6) gives
\[
H_0(t)=-D_1D_2D_3
 \sum_j\lambda_j(-t^2+C_jt+1)=0
\quad\text{for every }t.
\tag{8}
\]

## 2. Strict one-sided monotonicity fixes all seventeen parameters

The polynomial $H$ is affine in each narrow parameter separately. For example, a branch border parameter $v_{j+1}$ occurs in $Q_j$ in the $j$th summand and in $D_j$ in the other two summands; it never occurs twice in a single product. The same observation applies to $u_{j+1}$, while $u_1,v_1$ occur only once in every summand.

Exact rational interval differentiation of (6), on the literal parameter box and $t\in T$, gives the following lower bounds for the coefficient in the allowed direction $\sigma_x\partial_xH$:

| Parameters, in order | Verified lower bounds |
|---|---|
| $a_1,a_2,a_3$ | $58,94,45$ |
| $b_1,b_2,b_3$ | $9,101,101$ |
| $c_1,c_2,c_3$ | $19,55,31$ |
| $v_1,v_2,v_3,v_4$ | $5,7,31,48$ |
| $u_1,u_2,u_3,u_4$ | $4,56,106,54$ |

All bounds are rational integers. They are obtained by rounding the exact lower endpoints downwards; the smallest unrounded lower endpoint exceeds $4.6894$, and every signed coefficient is strictly greater than four. The complete exact fractions and evaluation program are supplied in positive_width5_report.json and positive_width5.py. The program differentiates the explicit polynomial expression, evaluates it using rational interval addition and endpoint-product multiplication, and makes no floating-point comparison.

Hold $t$ fixed and change the seventeen parameters from their base values to an arbitrary point of their box one coordinate at a time. Separate affinity makes each increment exactly
\[
H_{\rm after}-H_{\rm before}
=\delta_x\sigma_x\partial_xH\ge4\delta_x.
\]
Every intermediate point remains in the same box. Together with (8), telescoping proves
\[
H\ge4\sum_x\delta_x.
\tag{9}
\]
Thus $H=0$ forces every narrow parameter to its base value.

## 3. Rational rank at most two is impossible

Suppose $M\in\mathcal C$ has rank at most two. Equations (7)–(9) first fix all seventeen narrow entries to their rational bases.

Eliminate $X$ between the first two equations in (4). At the bases this gives
\[
\begin{aligned}
0&=P_1Q_1D_2-P_2Q_2D_1\\
&=(t-1)(-t-1)(-3t/2-1)
 -(2t-1)(-t/2-1)(-1)\\
&=\frac32t(t^2-2).
\end{aligned}
\tag{10}
\]
Since $t\ge141/100>0$, we obtain $t^2=2$. Hence $t=\sqrt2$, which is irrational. Therefore no rational matrix in the box has rank at most two.

## 4. Explicit real witness and uniqueness

Let $s=\sqrt2$. Since $(141/100)^2<2<(71/50)^2$, we have $s\in\operatorname{int}T$. Define
\[
M^*=
\begin{pmatrix}
s&1&1&1&1\\
1&s&1&2&3\\
1&-1&0&-s-1&-2s-2\\
1&-1/2&(s-1)/2&-3/2&-(s+5)/2\\
1&-1/3&(2s-2)/3&(s-5)/3&-8/3
\end{pmatrix}.
\tag{11}
\]
All seventeen narrow entries are at their allowed base endpoints. Its seven remaining entries lie strictly in $K$, as is immediate from $1.41<s<1.42$.

The scaled Schur matrix of (11) has the factorization
\[
S=
\begin{pmatrix}1\\Q_1\\Q_2\\Q_3\end{pmatrix}
\begin{pmatrix}1&P_1&P_2&P_3\end{pmatrix}.
\tag{12}
\]
Indeed, at $s^2=2$, equation (2) gives $P_jQ_j=D_j$. Consequently $M^*$ has rank at most two. Its leading two-minor is
\[
\det\begin{pmatrix}s&1\\1&s\end{pmatrix}=s^2-1=1,
\]
so its rank is exactly two.

The witness is unique among real matrices of rank at most two in the box. Sections 2–3 force all narrow bases and $t=s$. Since $D_1=-1$ and $P_1Q_1=-1$, equation (4) forces $X=1$. The first row and first column of $S$ are then fixed, and a rank-one matrix with $S_{11}=1$ is their outer product. This determines all seven remaining entries as in (11).

## 5. Rational rank-three witness

For any rational $q\in T$, retain every narrow base and set
\[
M_{00}=q,\qquad M_{11}=2/q,\qquad
M_{j+1,k+1}=(A_kB_j+1)q-A_k-B_j
\quad(1\le j,k\le3).
\tag{13}
\]
The base diagonal values are preserved because $A_jB_j=-1$ and $C_j=-A_j-B_j$.

The scaled Schur matrix is
\[
S=
\begin{pmatrix}1\\Q\end{pmatrix}
\begin{pmatrix}1&P^{\mathsf T}\end{pmatrix}
+(q^2-2)
\begin{pmatrix}0\\\mathbf1\end{pmatrix}
\begin{pmatrix}0&\mathbf1^{\mathsf T}\end{pmatrix}.
\tag{14}
\]
It has rank at most two, so $M$ has rank at most three. Its leading three-minor equals
\[
\frac{q^2-2}{q}\ne0.
\]
Thus its rank is exactly three. All seven free entries in (13) belong to $K$ on the whole interval $T$.

For the literal choice $q=141/100$, this is
\[
M^{\mathbb Q}=
\begin{pmatrix}
141/100&1&1&1&1\\
1&200/141&1&2&3\\
1&-1&0&-241/100&-241/50\\
1&-1/2&41/200&-3/2&-641/200\\
1&-1/3&41/150&-359/300&-8/3
\end{pmatrix}.
\tag{15}
\]
Its leading three-minor is $-119/14100$.

We have proved
\[
\boxed{\operatorname{minrank}_{\mathbb R}\mathcal C=2,\qquad
       \operatorname{minrank}_{\mathbb Q}\mathcal C=3.}
\]

## 6. Sharpness within the earlier single-cycle mechanism

A scalar-anchor construction with one cycle on $k$ interior rows and columns has base cycle polynomial
\[
G_0(t)=\prod_{i=1}^{k}(ta_i-b_ic_{\pi(i)})
       -\prod_{i=1}^{k}(td_i-b_ic_i),
\]
with rational coefficients and a permutation $\pi$. Its degree is at most $k$, and $G_0(0)=0$ because both constant products equal $(-1)^k\prod_i b_i\prod_jc_j$. Hence $t$ divides $G_0$.

Suppose a nonzero such polynomial is nonnegative on a neighborhood of a nonzero irrational real root $\alpha$. Its irreducible minimal polynomial $f\in\mathbb Q[t]$ has degree at least two. The root has even multiplicity by nonnegativity. In characteristic zero, $f$ is separable, so its exponent in $G_0$ is at least two. Since $t$ and $f$ are coprime,
\[
\deg G_0\ge1+2\deg f\ge5.
\]
Thus $k\ge5$, requiring total matrix order at least six for that particular single-cycle, nonnegative-base-polynomial mechanism.

The five-by-five construction avoids this limitation by using two independent cycles. Its separating polynomial $H$ is identically zero at the narrow bases; its role is to force those bases. A separate cycle equation then forces the irrational quadratic root. No claim that size five is globally minimal is made here: the existence or impossibility of a four-by-four all-positive-width rank-two obstruction remains unresolved by this note.

## 7. Verification status

The exact checker verifies the seventeen strict coefficient bounds, all twenty-five positive widths, membership and exact Gaussian rank three of (15), and all seven real-witness broad-interval bounds. It also checks the rational identities used in (2), (5), and the strict rational bracket for $\sqrt2$. All arithmetic is exact.

The independent checker verifies every literal interval, all seventeen signed coefficient bounds using separately derived coefficient formulas, both polynomial identities, all 100 distinct $3\times3$ minors of the exact $\mathbb Q(\sqrt2)$ witness, and all 25 distinct $4\times4$ minors of the rational witness. It confirms the determinant-one real anchor and rational three-minor $-119/14100$.

### Lean certificates

The six-module development uses Lean 4.36.0-rc2 with core libraries and no Mathlib dependency.

* PositiveWidthFiveNoRat146.lean proves no_rational_rank_two_completion for every actual $5\times5$ rational matrix satisfying all twenty-five literal interval bounds and all vanishing $3\times3$ minors. Its imported modules prove exact interval enclosure, positivity of the seventeen directional coefficients, finite affine-coordinate telescoping, recovery of all base parameters, and the matrix-to-cycle identities. No monotonicity or base-parameter assumption is inserted into the final theorem.
* PositiveWidthFiveWitness146.lean proves rational_minimum_rank_three5. It supplies the literal rational matrix (15), proves membership in the same InBox5 predicate, proves its explicit three-row factorization and all vanishing $4\times4$ minors universally over eight Fin5 indices, verifies the nonzero three-minor, and combines this with universal exclusion of rational rank at most two.
* The same witness module proves positive_root_exact_rank_two_exists5 over any ordered field, given only $s^2=2$ and $0<s$. Lean derives the rational root bracket, checks all twenty-five literal intervals for (11), proves its explicit two-row factorization and all vanishing three-minors, and verifies its anchor determinant is exactly one. The fieldBox5_rat_agrees theorem checks all twenty-five field-box entries against the rational box used by the nonexistence theorem.

The final witness compile passes with --trust=0 and -DwarningAsError=true. All twelve printed witness-module theorem axiom reports contain only propext, Classical.choice, and Quot.sound. There are no admitted proof steps or native-evaluation axioms.

The core-only development does not construct the real numbers or their square-root operation. Applying the ordered-field existence theorem to the positive real square root of two is the sole remaining analytic interpretation. The matrix algebra, every interval constraint, and the exact-rank witnesses themselves are formalized. Rank is expressed through the standard minor and factorization characterizations over a field, rather than a separate Mathlib matrix-rank API.

Frozen files for the six-by-six construction remain untouched.
