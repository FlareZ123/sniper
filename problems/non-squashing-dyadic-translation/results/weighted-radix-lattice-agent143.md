# Agent 143: weighted radix block modules, exact integral bases, and saturation

**Author-level structural theorem, Agent 143.** The block-rank theorem requires no prefix invariance. The integral basis has a separate exact gcd hypothesis. This note gives complete proofs, distinguishes the full block lattice from a selected sample, and makes no additional original-problem count claim.

## 1. Definitions

Fix an integer $b\ge2$ and strictly positive weights $w_n$, $n\ge1$.
Define polynomials by

\[
R_0(x)=1,\qquad
R_n(x)=R_{n-1}(x)+w_nxR_{\lfloor n/b\rfloor}(x)
\quad(n\ge1).
\]

Fix a prefix $a\ge0$ and a depth $m\ge0$. Put $B=ab^m$ and write

\[
P_r=R_{B+r},\qquad 0\le r<b^m.
\]

For real weights let $W_{a,m}$ be the real span of these rows; for rational
weights it can instead denote their rational span. For integer weights
let

\[
V_{a,m}=\operatorname{span}_{\mathbb Z}
 \{R_{ab^m+r}:0\le r<b^m\}.
\]

The canonical kernel polynomials are

\[
K_i=x^iR_{ab^{m-i}},\qquad 0\le i\le m.
\]

Every $R_n$ has constant coefficient one, so $K_i$ has zero coefficients
below degree $i$ and coefficient one in degree $i$.

## 2. Universal block rank: arbitrary positive weights

For every strictly positive real weight sequence, without any invariance,

\[
\boxed{
W_{a,m}=\mathbb R R_{ab^m}\ \oplus\ xW_{a,m-1}
}
\quad(m\ge1). \tag{1}
\]

The same statement holds over $\mathbb Q$ for positive rational weights.

To prove it, replace the rows $P_0,\ldots,P_{b^m-1}$ by $P_0$ and their
consecutive differences. This is an invertible integer change of
generators. For $r\ge1$,

\[
D_r=P_r-P_{r-1}
 =w_{ab^m+r}\,xR_{ab^{m-1}+\lfloor r/b\rfloor}. \tag{2}
\]

Every row in the previous block occurs: for each
$0\le q<b^{m-1}$, choose $r=bq+1$. Its coefficient in (2) is nonzero.
Thus the differences span exactly $xW_{a,m-1}$ over the indicated field.
The sum in (1) is direct because $R_{ab^m}$ has constant coefficient one,
whereas every element of $xW_{a,m-1}$ has constant coefficient zero.

Induction from $m=0$ gives

\[
\boxed{\dim W_{a,m}=m+1,\quad
 K_0,K_1,\ldots,K_m\text{ is a basis}.} \tag{3}
\]

Consequently, low block rank is an unconditional structural property of
the radix recurrence. It is separate from the stronger coefficient
translation property.

## 3. Exact integer recursion for completely arbitrary positive integer weights

The same grouping gives an exact integral statement. Let
$Q=ab^{m-1}$ and $0\le q<b^{m-1}$, and define

\[
\begin{aligned}
h_0&=\gcd(w_{ab^m+1},\ldots,w_{ab^m+b-1}),\\
h_q&=\gcd(w_{ab^m+bq},w_{ab^m+bq+1},\ldots,
              w_{ab^m+bq+b-1})\quad(q>0).
\end{aligned}
\]

Then

\[
\boxed{
V_{a,m}=\mathbb ZR_{ab^m}\ \oplus\
 x\,\operatorname{span}_{\mathbb Z}
 \{h_qR_{Q+q}:0\le q<b^{m-1}\}.
} \tag{4}
\]

The special first group has $b-1$ differences, since $r=0$ is absent;
every later group has $b$ differences. Within a group all differences
are integer multiples of the same polynomial $xR_{Q+q}$. Their integer
span is exactly its gcd multiple, by Bezout. Again the sum is direct
by constant coefficients.

Formula (4) is valid with no periodicity, no prefix invariance, and no
global common-divisor hypothesis.

## 4. A weaker sufficient hypothesis for the exact g-power basis

Suppose now that $g$ is a positive integer such that

\[
g\mid w_n\quad(n\ge1), \qquad
\gcd(w_{bq+1},\ldots,w_{bq+b-1})=g
 \quad(q\ge0). \tag{5}
\]

The second condition implies
$g=\gcd(w_1,\ldots,w_{b-1})$. It does not require the off-multiple
weights to be periodic.

Every $h_q$ in (4) equals $g$: the off-multiple weights already have gcd
$g$, and the extra weight at the beginning of a later group is divisible
by $g$. Therefore

\[
V_{a,m}=\mathbb ZR_{ab^m}\ \oplus\ gxV_{a,m-1}. \tag{6}
\]

Induction now gives the exact integer basis

\[
\boxed{
V_{a,m}=
 \bigoplus_{i=0}^m
 \mathbb Z\,g^i x^iR_{ab^{m-i}}.
} \tag{7}
\]

For clarity, the lower inclusion is constructive. For each previous
row $R_{Q+q}$, choose integers $c_{q,d}$ satisfying

\[
\sum_{d=1}^{b-1}c_{q,d}\,w_{ab^m+bq+d}=g.
\]

Then

\[
gxR_{Q+q}
 =\sum_{d=1}^{b-1}c_{q,d}
   \big(P_{bq+d}-P_{bq+d-1}\big).
\]

Repeating this construction gives an explicit integer combination of
the block rows for every basis vector in (7).

## 5. Index, first coefficients, and saturation

For integer weights, set
$L_{a,m}=\bigoplus_{i=0}^m\mathbb ZK_i$. The coefficient map

\[
\pi(P)=([x^0]P,\ldots,[x^m]P)
\]

takes the basis $K_0,\ldots,K_m$ to a unitriangular integer matrix. Thus
$\pi:L_{a,m}\to\mathbb Z^{m+1}$ is an isomorphism of integer lattices.

Moreover,

\[
L_{a,m}
 =\operatorname{span}_{\mathbb Q}\{K_0,\ldots,K_m\}
   \cap\mathbb Z[x]. \tag{8}
\]

Indeed, for any integral polynomial in the rational span, its coefficient
of degree zero determines the coefficient of $K_0$ as an integer.
Subtract it and repeat degree by degree. Every kernel coefficient is
therefore integral.

Under (5), the basis in (7) is diagonal relative to the saturated lattice
$L_{a,m}$, so

\[
\boxed{
[L_{a,m}:V_{a,m}]=g^{m(m+1)/2}.
} \tag{9}
\]

Its basis determinant on the first $m+1$ ordinary polynomial coefficients
has the same absolute value. Equivalently, the gcd of all maximal minors
of the full block's first-coefficient matrix is the value in (9).

In particular, when $g=1$, the **whole block row module is saturated** in
its rational polynomial span, regardless of the index of a specially
chosen sample of rows.

## 6. The prefix-invariant theorem and its sharp fixed-scale hypothesis

Assume the original prefix invariance:

\[
w_{ab^m+r}=w_r\qquad(0<r<b^m)
\tag{10}
\]

for every relevant prefix and depth. At depth one this says
$w_{bq+d}=w_d$ for $1\le d<b$. Thus (5) follows from the original
hypothesis $g\mid w_n$ for every $n$, where
$g=\gcd(w_1,\ldots,w_{b-1})$. This proves the proposed theorem.

There is also an exact scale-by-scale characterization. Under (10), for
a fixed $m\ge1$ and any $a\ge0$, the displayed basis (7) holds **if and
only if**

\[
g\mid w_r\qquad(1\le r<b^m). \tag{11}
\]

Sufficiency follows by applying (6) recursively: only weights with
positive remainder below the current block size are used.

For necessity, each consecutive row difference has constant coefficient
zero and coefficient of $x$ equal to $w_r$, by (2), (10), and the
constant coefficient one of every $R_n$. Every zero-constant polynomial
in the claimed lattice (7) has its $x$ coefficient divisible by $g$.
Thus every $w_r$ in (11) must be divisible by $g$.

Accordingly, under prefix invariance, global divisibility by $g$ is
necessary and sufficient for this diagonal basis to hold at every scale.
The index alone is a weaker property; the necessity statement here is
about the displayed lattice basis.

## 7. Why the power-offset sample can have a much larger index

Under prefix invariance, write $T(r,i)=[x^i]R_r$. Induction using (2)
shows the open translation formula

\[
R_{ab^m+r}=\sum_{i=0}^m T(r,i)K_i
 \qquad(0\le r<b^m).
\tag{12}
\]

The coordinate recursion agrees with the recurrence for $R_r$, and both
start with the constant row one.

For $t\ge0$, positivity gives

\[
\deg R_{b^t}=t+1,\qquad
[x^{t+1}]R_{b^t}=\prod_{s=0}^t w_{b^s}.
\]

At the first index $b^t$ of a new degree, the new top coefficient comes
only from $w_{b^t}xR_{b^{t-1}}$; the initial case is $[x]R_1=w_1$.

Choose offsets $0,1,b,\ldots,b^{m-1}$. Their coordinate matrix in the
kernel basis is triangular, with diagonal one followed by these leading
coefficients. Hence their sample lattice has index

\[
\boxed{
I_{\rm sample}
 =\prod_{t=0}^{m-1}w_{b^t}^{\,m-t}
}
\tag{13}
\]

relative to $L_{a,m}$. Because the kernel coefficient matrix is
unitriangular, (13) is also the absolute determinant on ordinary
coefficients of degrees zero through $m$.

Under (5), the index of this sample lattice inside the **full** block
module is

\[
\prod_{t=0}^{m-1}(w_{b^t}/g)^{m-t}.
\]

Thus the sample is an integer basis of the full block module exactly
when every $w_{b^t}=g$ for $0\le t<m$. In particular, a sample determinant
larger than one does not contradict saturation of the full block.

## 8. Divisibility is essential: sample index 12, full index 4

Take $b=2$ and let $w_n=3$ when the 2-adic valuation of $n$ is exactly one,
and $w_n=2$ otherwise. This sequence is prefix invariant. Here $g=w_1=2$,
but $g$ does not divide $w_2=3$.

At depth $m=2$, the four block rows have coordinates in
$(K_0,K_1,K_2)$

\[
\begin{pmatrix}
1&0&0\\
1&2&0\\
1&5&6\\
1&7&10
\end{pmatrix}.
\]

This follows from

\[
R_1=1+2x,\quad
R_2=1+5x+6x^2,\quad
R_3=1+7x+10x^2.
\]

The sample at offsets $0,1,2$ has determinant 12. The consecutive
differences beyond the constant coordinate are

\[
D_1=2K_1,\quad D_2=3K_1+6K_2,\quad
D_3=2K_1+4K_2.
\]

Their exact integer span has basis

\[
K_1+2K_2=D_2-D_3,\qquad
4K_2=2(D_2-D_3)-D_1.
\]

Conversely $D_1=2(K_1+2K_2)-4K_2$,
$D_2=3(K_1+2K_2)$, and $D_3=2(K_1+2K_2)$.
Therefore

\[
V_{a,2}
 =\mathbb ZK_0\oplus\mathbb Z(K_1+2K_2)
                 \oplus\mathbb Z(4K_2),
\]

with full index **4**, whereas the proposed g-power index would be
$2^3=8$. In (4), the two group gcds are $h_0=2$ and $h_1=1$.
This also explains exactly how the global-divisibility failure changes
the lattice.

## 9. Exact integer diagnostics

The accompanying [script](../sims/weighted-radix-lattice-agent143.py) uses integer
polynomial arithmetic, an independent recursive block-coordinate
calculation, and Hermite normal form. It does not enumerate all minors.
For every uniform-g example, a separate recursive Bezout matrix expresses
all proposed basis vectors as integer combinations of the block rows;
the reverse inclusion is checked coordinate by coordinate.

All tests passed. Machine-readable results are in
[the exact diagnostic record](../im-results/weighted-radix-lattice-agent143.json). Here $t$ is the exponent of the
largest power of $b$ dividing $n$, and $d\in\{1,\ldots,b-1\}$ is the
lowest nonzero base-b digit.

| System | $b$ | $(a,m)$ | $g$ | Full index | Power-offset sample index |
|---|---:|---|---:|---:|---:|
| $w_n=2t+d+1$ | 3 | $(4,4)$ | 1 | 1 | 294,912 |
| $w_n=2(t+d)$ | 4 | $(2,4)$ | 2 | 1,024 | 294,912 |
| $w_n=3(t+1)$ | 2 | $(3,4)$ | 3 | 59,049 | 17,006,112 |
| $w_n=6(t^2+d+1)$ | 5 | $(2,3)$ | 6 | 46,656 | 20,155,392 |
| Non-prefix sibling-gcd example below | 3 | $(2,3)$ | 2 | 64 | 204,293,107,200 |
| Divisibility counterexample above | 2 | $(1,2)$ | 2 | 4 | 12 |

For the non-prefix example, write $n=3q+d$ and set

\[
w_{3q+1}=2(q+1),\qquad
w_{3q+2}=2(q+2),\qquad
w_{3q}=2(q^2+1)\quad(q\ge1).
\]

Each off-multiple pair has gcd two and all weights are divisible by two,
so (5) holds. But $w_4=4\ne2=w_1$, so prefix invariance and the usual
coefficient translation fail. The rank and exact integral basis remain
valid. The sample determinant in that row is directly computed; formula
(13) is not asserted for this non-prefix system.

The $m=0$ endpoint was also checked: one row, one kernel, index one.
These finite diagnostics support the universal proofs above; they are
not substitutes for those proofs.

Reproduction requires Python 3 and SymPy; the attached diagnostic was run with SymPy 1.14.0. Its Hermite-normal-form calculation is supplemented by the explicit integer Bézout certificates described above.

## Further exact Smith structure

The [nonuniform Smith theorem](weighted-radix-smith-agent143.md) computes the full lattice from polynomial-size generator matrices, determines the prime support and divisibility bounds of every invariant factor, and gives exact cyclicity criteria. In binary, constant odd weights alone force the largest invariant A^m and permit an explicit direct-sum deflation through the quotient-row lattice; even weights need not be prefix-invariant.
