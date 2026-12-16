# Agent 143: exact recursive lattices and Smith arithmetic for nonuniform radix weights

This note extends the [general weighted lattice theorem](weighted-radix-lattice-agent143.md) with a compressed exact Hermite/Smith algorithm, exact prime support and bounds for every invariant factor, a constructive binary factor splitting, and complete cyclicity criteria.
All statements allow higher-level weights that are not divisible by the
gcd of the first-level weights.

## 1. Setting and universal prefix coordinates

Let $b\ge2$ and let $w_n$ be strictly positive integers satisfying prefix
invariance

\[
w_{ab^s+r}=w_r\qquad(0<r<b^s).
\]

Define

\[
R_0=1,\qquad
R_n=R_{n-1}+w_nxR_{\lfloor n/b\rfloor}.
\]

Such a sequence is specified by the digit-level weights

\[
W_{s,d}=w_{db^s},\qquad s\ge0,\quad1\le d<b:
\]

if $n=b^s u$ with $b\nmid u$, then $w_n=W_{s,u\bmod b}$.
The open block translation is

\[
R_{ab^m+r}
 =\sum_{j=0}^m[x^j]R_r\,x^jR_{ab^{m-j}}
 \qquad(0\le r<b^m). \tag{1}
\]

It follows by induction: consecutive differences of the two sides agree
by prefix invariance and the recurrence one level lower, and both start
at $R_{ab^m}$.

Let

\[
L_m=\operatorname{span}_{\mathbb Z}
       \{R_r:0\le r<b^m\}\ \subseteq\ \mathbb Z[x]_{\le m}.
\]

The coefficient lattice $L_m$ has full rank $m+1$ and contains one.
For any prefix $a$, (1) identifies $L_m$ with the block module in the
kernel basis $x^jR_{ab^{m-j}}$. This kernel basis has a unitriangular
matrix on coefficients zero through $m$. Therefore all Smith factors
and the index are independent of the prefix $a$.

## 2. Compressed exact Hermite recursion

Let $H_{m-1}$ be an integer column basis of $L_{m-1}$ in ordinary
monomial coefficients. Split the rows of $L_m$ into their $b$
leading-digit blocks. For $0\le d<b$, define the $(m+1)$-by-$m$ integer
matrix $T_{d,m-1}$ whose column $j$ is the coefficient vector of

\[
x^jR_{db^{m-1-j}},\qquad0\le j<m.
\]

Equation (1) maps every row polynomial $R_r$, $r<b^{m-1}$, to the
corresponding row in leading-digit block $d$. Hence, exactly over the
integers,

\[
L_m=\sum_{d=0}^{b-1}T_{d,m-1}L_{m-1}. \tag{2}
\]

Consequently,

\[
\boxed{
H_m=\operatorname{HNF}
 \left[\,T_{0,m-1}H_{m-1}\mid
         T_{1,m-1}H_{m-1}\mid\cdots\mid
         T_{b-1,m-1}H_{m-1}\,\right],
\quad H_0=[1].
} \tag{3}
\]

HNF here denotes a column Hermite basis preserving the generated integer
lattice. The matrix at stage $m$ has only $m+1$ rows and $bm$ columns.
It does not contain $b^m$ row generators. A Smith normal form of the final
square matrix $H_m$ gives the exact invariant factors.

### Boundary polynomials without hidden row enumeration

The polynomials needed for (3) can also be generated without iterating
through all indices below $b^m$. Set

\[
B_{d,s}=R_{db^s},\quad 0\le d<b,\qquad
P_s=R_{b^s-1}.
\]

Initialize

\[
P_0=1,\quad B_{0,s}=1,\quad
B_{d,0}=1+x\sum_{h=1}^dW_{0,h}.
\]

For a polynomial $f=\sum_{j=0}^s f_jx^j$ define

\[
\mathcal T_{d,s}(f)=
 \sum_{j=0}^s f_jx^jB_{d,s-j}.
\]

For $s\ge1$ the following recurrences compute all required boundaries:

\[
\boxed{
\begin{aligned}
P_s&=\mathcal T_{b-1,s-1}(P_{s-1}),\\
B_{d,s}&=\mathcal T_{d-1,s}(P_s)
           +W_{s,d}xB_{d,s-1},
 \qquad d=1,\ldots,b-1.
\end{aligned}
} \tag{4}
\]

The first line is (1) at the last remainder of the last leading-digit
block. In the second line, the first term is $R_{db^s-1}$ by (1), and the
second is exactly the recurrence increment at $db^s$.

Compute levels in increasing order and digits in increasing order within
each level. In the second line of (4), the only boundary at the current
level is $B_{d-1,s}$, already computed. All others lie at earlier levels.
Thus there is no circular dependency.

The algorithm stores $O(bm)$ polynomials, each of degree at most $m$,
and performs Hermite calculations on polynomial-size matrices. Its
integer-arithmetic operation count is polynomial in $b,m$, apart from
the standard costs of exact normal-form arithmetic on the resulting
integer entries. No exponential list of polynomials is concealed in
the boundary step.

## 3. Decimation modulo an arbitrary modulus

Let $c$ be a positive integer dividing all first-level weights
$W_{0,1},\ldots,W_{0,b-1}$. Work modulo $c$.

All increments at indices not divisible by $b$ vanish. Therefore

\[
R_{bq+d}=R_{bq}\qquad(0\le d<b).
\]

Set $S_q=R_{bq}$. Then

\[
\begin{aligned}
S_q-S_{q-1}
 &=w_{bq}xR_q\\
 &=w_{bq}xS_{\lfloor q/b\rfloor}.
\end{aligned}
\]

Thus $S_q$ satisfies the same radix recurrence with shifted weights
$\widetilde w_q=w_{bq}$, or digit-level array
$\widetilde W_{s,d}=W_{s+1,d}$. This proves the exact modular decimation
rule, including its initial condition $S_0=1$.

It can be repeated whenever consecutive lowest levels vanish modulo
$c$. No division by $c$ is involved.

## 4. Exact radicals of all Smith invariant factors

Write

\[
G_t=\gcd\{W_{s,d}:0\le s\le t,\ 1\le d<b\},
\qquad g=G_0.
\]

Let

\[
d_0\mid d_1\mid\cdots\mid d_m
\]

be the positive Smith factors of $L_m$ inside $\mathbb Z[x]_{\le m}$.
Then $d_0=1$, and

\[
\boxed{
\operatorname{rad}(d_i)
 =\operatorname{rad}(G_{m-i}),
\qquad1\le i\le m.
} \tag{5}
\]

Here the radical of a positive integer is the product of its distinct
prime divisors, with radical one equal to one.

Fix a prime $p$. Let $\tau$ be the first level having a digit weight
not divisible by $p$, or take $\tau\ge m$ if none exists below level $m$.
After $\min(m,\tau)$ modular decimations, either every row is constant
or the reduced recurrence has at least one nonzero first-digit weight.

In the latter case, every parent row occurs in a consecutive difference
with a unit coefficient: choose that same nonzero digit in every group.
Thus its row span over $\mathbb F_p$ has full rank at its reduced depth,
by the usual direct-sum recurrence. The original matrix therefore has
rank

\[
\boxed{
\operatorname{rank}_{\mathbb F_p}L_m
 =m+1-\min(m,\tau).
} \tag{6}
\]

Exactly $\min(m,\tau)$ Smith factors are divisible by $p$. Because the
factors form a divisibility chain, $p\mid d_i$ if and only if
$\tau\ge m-i+1$, which is precisely $p\mid G_{m-i}$. This proves (5).

For every $m\ge1$, an immediate consequence is

\[
\boxed{
\operatorname{rad}[\mathbb Z[x]_{\le m}:L_m]
 =\operatorname{rad}(g).
}
\]

A prime that appears only among higher-level weights may increase a
power-offset sample determinant. It can never enter the index of the
full block lattice.

## 5. Divisibility bounds for each invariant factor

The radical statement can be supplemented by exact divisibility bounds:

\[
\boxed{
G_{m-i}\mid d_i\mid g^i,\qquad1\le i\le m.
} \tag{7}
\]

The two full-rank diagonal lattices giving this result are

\[
D_{\rm in}
 =\mathbb Z\cdot1\oplus
   \bigoplus_{i=1}^m g^i\mathbb Z\,x^i,
\]

and

\[
D_{\rm out}
 =\mathbb Z\cdot1\oplus
   \bigoplus_{i=1}^m G_{m-i}\mathbb Z\,x^i.
\]

They satisfy

\[
D_{\rm in}\subseteq L_m\subseteq D_{\rm out}. \tag{8}
\]

For the first inclusion, off-digit Bezout combinations always give
$gxL_{m-1}\subseteq L_m$, even if higher weights are not divisible by
$g$. Induction therefore puts every $g^ix^i$ in $L_m$.

For the second, reduce modulo $G_t$. The first $t+1$ digit levels vanish,
so repeated decimation shows that every row with index below $b^m$ has
degree at most $m-t-1$ modulo $G_t$. Its coefficients in degrees
$m-t,\ldots,m$ are therefore divisible by $G_t$. Taking $t=m-i$ proves
the required divisibility of the coefficient at degree $i$.

The diagonal entries of both lattices are already in divisibility order:
$1,g,\ldots,g^m$ and $1,G_{m-1},\ldots,G_0$.
The quotient surjections

\[
\mathbb Z^{m+1}/D_{\rm in}\twoheadrightarrow
\mathbb Z^{m+1}/L_m\twoheadrightarrow
\mathbb Z^{m+1}/D_{\rm out}
\]

give componentwise invariant-factor divisibility, proving (7).
Prime by prime, this also follows by comparing the dimensions of
$p^{e-1}A/p^eA$ under these surjections.

In particular,

\[
\prod_{t=0}^{m-1}G_t
 \ \mid\ [\mathbb Z[x]_{\le m}:L_m]\
 \mid\ g^{m(m+1)/2}. \tag{9}
\]

These statements apply without any common-divisor condition on the
higher-level weights.

## 6. Exact binary Smith information

### 6.1. Constant odd weights suffice at every prefix and depth

This subsection relaxes prefix invariance. Suppose $b=2$, all weights
are positive integers, and

\[
w_{2q+1}=A\qquad(q\ge0)
\]

for one fixed positive integer $A$. The even weights are arbitrary.
For every aligned prefix block and every depth, the largest Smith factor
in the canonical kernel-coordinate lattice is

\[
\boxed{d_m=A^m.} \tag{10}
\]

Define its relative-coordinate row polynomial $C_{a,m,r}(z)$ by

\[
R_{a2^m+r}(x)=
\sum_{i=0}^m[z^i]C_{a,m,r}(z)\,
 x^iR_{a2^{m-i}}(x).
\]

The coordinates are unique by the low-degree unitriangular kernel
basis, and are integral by the intrinsic recursion

\[
\begin{aligned}
C_{a,m,0}(z)&=1,\\
C_{a,m,r}(z)-C_{a,m,r-1}(z)
 &=w_{a2^m+r}\,z\,
 C_{a,m-1,\lfloor r/2\rfloor}(z).
\end{aligned}
\]

The depth-zero row is one. At any positive depth, the block base is
even, so $C_{a,m,1}=1+Az$. Every positive-offset coordinate row is
divisible by $1+Az$: proceed by depth and then offset. For $r\ge2$,
the parent offset $\lfloor r/2\rfloor$ is positive, so both the preceding
row and the recurrence increment have that factor. No prefix
invariance is used here.

Odd-offset differences also give $Az$ times every parent-coordinate row.
Induction therefore puts $1,Az,\ldots,A^mz^m$ in the relative row
lattice. It follows that its largest Smith factor divides $A^m$.

For the reverse divisibility, on $\mathbb Z[z]_{\le m}$ define

\[
\Phi(f)=A^m f(-1/A)\pmod {A^m}
       =\sum_{i=0}^m(-1)^iA^{m-i}f_i\pmod {A^m}.
\]

This integer homomorphism is surjective through the top coefficient.
It annihilates the constant row one modulo $A^m$, and annihilates every
positive-offset row exactly by the common factor. The lattice quotient
therefore surjects onto $\mathbb Z/A^m$, forcing its exponent, the largest
Smith factor, to be divisible by $A^m$. This proves (10). The cases
$m=0$ and $A=1$ are included trivially.

In the prefix-invariant binary setting, $A=w_1=g$, so (10) applies
immediately to all prefixes. Intermediate Smith factors may still depend
on the higher weights. For the initial block $a=0$, the common-factor
argument can equivalently be applied directly to the global rows:
every $R_n$ with $n\ge1$ is divisible by $1+Ax$.

### 6.1b. Constructive splitting and deflation of the largest factor

Continue under the constant-odd-weight hypothesis, at any fixed prefix,
and assume $m\ge1$. Write $F(z)=1+Az$, abbreviate the coordinate rows by
$C_r(z)$, and define the quotient-row lattice

\[
W_m=\operatorname{span}_{\mathbb Z}
 \{C_r(z)/F(z):1\le r<2^m\}
 \subseteq\mathbb Z[z]_{\le m-1}.
\]

All quotients are integral by the factor proof in Section 6.1. The first
quotient is one. For each positive parent offset $q$, subtract the two
quotient rows at offsets $2q+1$ and $2q$:

\[
\frac{C_{2q+1}-C_{2q}}F
 =Az\,\frac{C^{\rm parent}_q}F.
\]

Thus $W_m$ contains $1$ and $AzW_{m-1}$, with the appropriate parent
prefix block on the right. Induction gives

\[
A^jz^j\in W_m\qquad(0\le j<m).
\]

In particular,

\[
H_m(z)=\sum_{j=0}^{m-1}(-Az)^j\in W_m,
\qquad
1=F(z)H_m(z)+(-A)^mz^m.
\]

The coordinate row lattice is initially
$V=\mathbb Z\cdot1+FW_m$. The displayed identity both puts
$A^mz^m$ in $V$ and expresses one using $FW_m$ and that monomial.
Consequently,

\[
\boxed{
V=FW_m\ \oplus\ A^m\mathbb Z\,z^m.
}
\]

The sum is direct: a nonzero multiple of $z^m$ is not divisible by
$1+Az$ over $\mathbb Q[z]$. More explicitly, the ambient integer basis

\[
F,\ Fz,\ \ldots,\ Fz^{m-1},\ z^m
\]

is unitriangular in monomial coefficients, with diagonal entries one.
It therefore gives the constructive quotient splitting

\[
\boxed{
\mathbb Z[z]_{\le m}/V
 \ \cong\
\big(\mathbb Z[z]_{\le m-1}/W_m\big)
 \ \oplus\ \mathbb Z/A^m.
}
\]

This identifies all the remaining Smith factors, not only the exponent.
Indeed, $W_m$ contains the diagonal lattice generated by
$1,Az,\ldots,A^{m-1}z^{m-1}$, so its quotient has exponent dividing
$A^{m-1}$. Its Smith factors can therefore be followed by $A^m$ in
divisibility order. The largest factor has been explicitly separated,
and the other factors are exactly those of the quotient-row lattice.

At depth one, $W_1=\mathbb Z$, giving factors $(1,A)$. At depth two,
with local even weight $B=w_{4a+2}$, the quotient rows are
$1$, $1+Bz$, and $1+(A+B)z$. Hence
$W_2=\mathbb Z\cdot1\oplus\gcd(A,B)\mathbb Z\,z$, recovering the next
subsection's complete Smith form by direct deflation.

### 6.2. Closed depth-two form

For $b=2,m=2$, put $A=w_1$, $B=w_2$, and $D=\gcd(A,B)$. The exact Smith
factors are

\[
\boxed{(1,D,A^2),}
\qquad
\boxed{[\mathbb Z[x]_{\le2}:L_2]=A^2D.} \tag{11}
\]

After extracting the constant row one, the consecutive differences,
with their common factor $x$ removed, are

\[
(A,0),\qquad(B,AB),\qquad(A,A^2).
\]

The last two generate $D(1,A)$ by Bezout. Thus the remaining lattice has
basis $(A,0)$ and $(D,AD)$. Its determinant is $A^2D$, while the gcd of
all entries is $D$. Its two Smith factors are therefore $D,A^2$.

The corresponding power-offset sample has index $A^2B$, so its relative
index inside the full row module is $B/\gcd(A,B)$.

Under the weaker constant-odd-weight hypothesis of Section 6.1, the same
depth-two argument works at every prefix with the local value
$B=w_{4a+2}$. Prefix invariance specializes that local value to $w_2$.

### 6.3. Complete cyclic-quotient criterion

For prefix-invariant weights in any radix and $m\ge2$, the quotient is
cyclic if and only if $G_1=1$, because its second-largest Smith factor
$d_{m-1}$ has radical $\operatorname{rad}(G_1)$.
In particular, in the prefix-invariant binary setting, if
$\gcd(A,B)=1$ then the Smith factors at every depth are
$(1,\ldots,1,A^m)$ and the full lattice index is exactly $A^m$,
regardless of all higher-level weights.
Conversely, if $\gcd(A,B)>1$, the binary quotient is noncyclic at every
depth $m\ge2$.

## 7. Running gcds do not determine the higher Smith exponents

The exact radicals in (5) do not extend to an exact formula using only
the sequence $G_t$.

Take $b=3,m=2$ and first-level digit weights $(6,10)$, so $g=2$.
The degree-one rows before the next level are

\[
R_0=1,\qquad R_1=1+6x,\qquad R_2=1+16x.
\]

First choose the second-level weights $(W_{1,1},W_{1,2})=(3,5)$.
The exact grouped-gcd recursion gives, after removing the initial
constant row and factor $x$, generators

\[
(2,0),\quad(1,6),\quad(1,16).
\]

Their lattice is $\mathbb Z\times2\mathbb Z$: the difference of the last
two gives $(0,10)$, while twice the second minus the first gives $(0,12)$;
Bezout yields $(0,2)$ and then $(1,0)$. Thus the full Smith factors are
$(1,1,2)$ and the full index is two.

Now use second-level weights $(3,2)$. The generators become

\[
(2,0),\quad(1,6),\quad(2,32).
\]

The nonconstant lattice has basis $(1,6)$ and $(0,4)$: subtracting twice
the second generator from the third gives $(0,20)$, and twice the second
minus the first gives $(0,12)$, whose gcd is four. Its Smith factors are
$1,4$, so the full factors are $(1,1,4)$ and the full index is four.

Both systems have $G_0=2,G_1=1$, yet their higher Smith exponents differ.
This is a concrete obstruction to a formula based only on the running
gcd chain. The compressed exact recursion retains the information needed
to distinguish them.

## 8. Implementation and exact bounded checks

The implementation is [weighted-radix-smith-agent143.py](../sims/weighted-radix-smith-agent143.py).

**Requirements:** Python 3 and **SymPy 1.14.0**. Its generic entry point is
lattice_basis(b,m,weight), where weight(s,d) returns $W_{s,d}$. It returns
the Hermite basis, positive Smith factors, stage dimensions and indices,
and the boundary-polynomial table.

The core algorithm uses (3) and (4), never an exponential row list.
The separate optional checking routine directly enumerates only the
small cases below, to compare both the boundary polynomials and the
resulting lattice. The largest such check has 16 rows.

| Case | Exact Smith factors | Index |
|---|---|---:|
| Binary depth two, $(A,B)=(6,10)$ | $(1,2,36)$ | 72 |
| Ternary $(6,10)$ then $(3,5)$ | $(1,1,2)$ | 2 |
| Ternary $(6,10)$ then $(3,2)$ | $(1,1,4)$ | 4 |
| Binary depth four, levels $(6,10,15,7)$ | $(1,1,1,4,1296)$ | 5,184 |

All exact checks passed. The output, including the SymPy version and the
intermediate matrix dimensions, is in [weighted-radix-smith-agent143.json](../im-results/weighted-radix-smith-agent143.json).

The last example has the forced largest factor $6^4=1296$; its
intermediate factor four illustrates why the remaining exponents should
be computed rather than inferred from the radicals. The universal
results are proved above; these bounded checks validate the implementation.
