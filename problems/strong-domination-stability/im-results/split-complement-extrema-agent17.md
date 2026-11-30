# Exact complementary stability tradeoffs in the private-clique split family

Agent17, 2026-11-30. This note concerns only the family defined below; it makes no extremal claim over unrestricted graphs.

## 1. Family, exact stability formulas, and notation

Partition a clique into nonempty groups \(A_1,\ldots,A_r\), and an independent set into nonempty groups \(B_1,\ldots,B_r\), where \(r\ge2\). A vertex of \(B_i\) is adjacent precisely to the vertices of \(A_i\). Write
\[
 a_i=|A_i|,\quad b_i=|B_i|,\quad
 A=\sum_i a_i,\quad B=\sum_i b_i,\quad n=A+B.
\]
All parameters are positive integers. Degrees in induced subgraphs are recomputed after deletion, and the empty graph has strong domination number zero.

The inputs are proved in the [split deletion calculus](split-deletion-spectrum-agent17.md) and [complement calculus](complementary-split-stability-agent17.md). Use those exact family formulas
\[
 s=st(G)=\min\!\left\{\min_i b_i,\ \min_{\{i:b_i\ge2\}}a_i\right\},
 \qquad
 t=st(\overline G)=\min\!\left\{\min_i a_i,\ B-\max_i b_i\right\}.
 \tag{1}
\]
The minimum over an empty set is \(+\infty\). In particular, if any \(b_i=1\), then \(s=1\), regardless of whether its corresponding \(a_i\) is included in the second minimum. This convention is essential at the boundary \(s=1\).

The strong domination numbers of \(G\) and \(\overline G\) are respectively \(r\) and two. The conclusions below optimize (1); they concern vertex-deletion stability, not those domination numbers.

## 2. Exact attainable pairs and minimum order

**Theorem 1.** The attainable ordered pairs of positive stability values are precisely \(1\le s\le t\). For a prescribed such pair, the exact minimum order is
\[
 \boxed{
 N_{\min}(s,t)=
 \begin{cases}
 4s,&s=t,\\[2mm]
 3t+\max\{3s,\,2t-s\},&s<t.
 \end{cases}}
 \tag{2}
\]
Every integer order \(n\ge N_{\min}(s,t)\) is attainable.

At minimum order, the parameter vectors are determined up to permuting the groups:

- For \(s=t\): \(r=2\), with all four sizes equal to \(s\).
- For \(s<t\): \(r=3\), all \(a_i=t\), and
  \[
   (b_1,b_2,b_3)=
   \bigl(s,\max(s,t-s),\max(s,t-s)\bigr).
   \tag{3}
  \]

### Ordering and the two-group boundary

If \(s=1\), positivity in (1) gives \(t\ge1=s\). If \(s\ge2\), every \(b_i\ge s\), hence every \(b_i\ge2\), so (1) also gives every \(a_i\ge s\). Therefore
\[
 \min_i a_i\ge s,\qquad
 B-\max_i b_i\ge(r-1)s\ge s,
\]
proving \(s\le t\).

When \(r=2\), \(B-\max_i b_i=\min_i b_i\). If either \(b_i=1\), both \(s\) and \(t\) equal one. Otherwise all \(b_i\ge2\), and both formulas in (1) equal
\[
 \min\{a_1,a_2,b_1,b_2\}.
\]
Thus two groups always force \(s=t\).

### The diagonal case

If \(s=t\ge2\), all \(a_i,b_i\ge s\), so \(n\ge2rs\ge4s\). For \(s=t=1\), positivity alone gives \(n\ge2r\ge4=4s\).

Taking \(r=2\) with all four sizes equal to \(s\) attains the bound. Equality in the preceding inequalities forces exactly this parameter choice, including when \(s=1\).

### The unequal case: necessary constraints

Suppose \(s<t\). Equation (1) gives \(a_i\ge t>s\) for every group. The second minimum in the formula for \(s\), when nonempty, is therefore greater than \(s\); consequently
\[
 \min_i b_i=s,\qquad B-\max_i b_i\ge t.
 \tag{4}
\]
These deductions also hold when \(s=1\). Since \(r=2\) forces equality, now \(r\ge3\).

For three groups, relabel them so that
\[
 b_1=s\le b_2\le b_3.
\]
Then (4) says \(s+b_2\ge t\). Hence
\[
 b_2,b_3\ge\max(s,t-s),
\]
and
\[
 n\ge3t+s+2\max(s,t-s)
   =3t+\max(3s,2t-s).
 \tag{5}
\]
Equality forces the parameters in (3).

### Four or more groups cannot improve the minimum

For every \(r\ge4\), we have \(A\ge rt\), \(B\ge rs\), and also
\[
 B\ge t+\max_i b_i\ge t+s.
 \tag{6}
\]

If \(t\le2s\), the three-group target is \(3(t+s)\), while
\[
 n\ge r(t+s)\ge4(t+s)>3(t+s).
\]
If \(t\ge2s\), the three-group target is \(5t-s\), while
\[
 n\ge4t+B\ge5t+s>5t-s.
\]
At \(t=2s\), both expressions for the target agree. Thus every \(r\ge4\) has strictly larger order than (5). This argument covers all larger group counts without separate rounding cases.

### Attainment and padding

Take the three-group construction (3), with every \(a_i=t\). It has minimum \(b_i=s\), and all included \(a_i\)'s in the formula for \(s\) equal \(t>s\), so its first stability is \(s\). Moreover,
\[
 B-\max_i b_i
 =s+\max(s,t-s)\ge t,
\]
while \(\min_i a_i=t\). Its complementary stability is therefore exactly \(t\), and its order equals (5).

For either the diagonal or unequal construction, increasing \(a_1\) by any nonnegative integer preserves both stability values: at least one other group still has the original minimum clique size, and all independent-group sizes remain fixed. Thus every larger integer order is attainable. This completes Theorem 1.

Equivalently, at a fixed order \(n\), an ordered pair occurs in this family exactly when \(1\le s\le t\) and \(N_{\min}(s,t)\le n\).

## 3. Boundary \(s=1\)

The formulas specialize to
\[
 N_{\min}(1,1)=4,\qquad
 N_{\min}(1,t)=5t-1\quad(t\ge2).
\]
For \(t\ge2\), the construction is
\[
 r=3,\quad a_1=a_2=a_3=t,\quad
 (b_1,b_2,b_3)=(1,t-1,t-1).
\]
At \(t=2\), all three \(b_i\)'s equal one; the excluded minimum in (1) is empty, so \(s=1\) still holds exactly.

The smallest unequal pair is \((s,t)=(1,2)\), and it requires exactly nine vertices. Thus every member of this family of order at most eight has equal stability values for the graph and its complement.

## 4. Exact maximum product at a fixed order

**Theorem 2.** For every integer \(n\ge4\), the maximum product over the \(n\)-vertex members of this family is
\[
 \boxed{
 \max st(G)\,st(\overline G)
 =\left\lfloor\frac n4\right\rfloor^2.}
 \tag{7}
\]
Every maximizer has equal stability values
\[
 s=t=\left\lfloor\frac n4\right\rfloor.
\]

**Proof.** Put \(m=\lfloor n/4\rfloor\).

If \(s=t\), Theorem 1 gives \(n\ge4s\), so \(st=s^2\le m^2\).

If \(s<t\), we have \(r\ge3\), \(a_i\ge t\), and \(b_i\ge s\). Consequently
\[
 n\ge3(s+t)\ge6\sqrt{st},
 \qquad st\le(n/6)^2.
\]
An unequal pair requires \(n\ge9\), hence \(m\ge2\). Write \(n=4m+q\) with \(0\le q\le3\). Then
\[
 n\le4m+3<6m,
\]
so \(st\le(n/6)^2<m^2\). Thus unequal stability values never attain the maximum.

For attainment, use two groups with
\[
 (a_1,a_2;b_1,b_2)
 =(m+(n-4m),\,m;\,m,\,m).
\]
These are positive integers, their sum is \(n\), and the two-group formula gives \(s=t=m\), including the boundary \(m=1\). Therefore the product equals \(m^2\). \(\square\)

The restriction to this private-clique split family is part of both theorems. Neither (2) nor (7) is asserted as an extremal statement for arbitrary graphs.
