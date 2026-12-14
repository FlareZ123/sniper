# Constructive binary weights with simple roots in every row

Agent 143, 14 December 2026. This is a constructive consequence of the
weighted translation and strict-root companions. It makes no claim about
the original unweighted classification or independent literature priority.
No additional Lean theorem or compilation is asserted here.

## Setting and the exact obstruction

Take binary prefix-invariant positive weights

\[
 w_n=c_{v_2(n)},\qquad c_0=1,
\]

and define

\[
 R_0=1,\qquad R_n=R_{n-1}+w_nxR_{\lfloor n/2\rfloor}.
\]

The weighted translation characterization shows that every such choice
retains the open binary block identity. The weighted strict-interlacing
companion gives that

\[
 S_n(x)=\frac{R_n(x)}{1+x}\qquad(n\ge1)
\]

has simple negative roots. Indeed, \(R_1=1+x\), all later rows retain
that factor, and after the component cut at index one the remaining
component is connected. Consequently \(R_n\) has only simple roots if
and only if

\[
 a_n:=S_n(-1)\ne0.
 \tag{1}
\]

The quotient \(S_1=1\) is constant and \(a_1=1\). For \(n\ge2\),
division by \(1+x\) and evaluation at \(-1\) give

\[
 a_n=a_{n-1}-c_{v_2(n)}a_{\lfloor n/2\rfloor}.
 \tag{2}
\]

## Theorem 1: at most one forbidden value per new row

Suppose positive values \(c_0=1,c_1,\ldots,c_{m-1}\) have been fixed,
and \(a_j\ne0\) for every \(1\le j<N=2^m\), where \(m\ge1\).
Then at most \(N\) real values of the new parameter \(c_m\) cause a
zero in the entire next block \(N\le n<2N\).

To prove this, sum (2) from \(N\) to \(n\). The new parameter occurs
only at \(N\), since \(v_2(s)<m\) for \(N<s<2N\). Every parent
\(\lfloor s/2\rfloor\) is less than \(N\). Thus

\[
 \boxed{a_n=D_n-c_m a_{N/2},}
 \tag{3}
\]

where

\[
 D_n=a_{N-1}
       -\sum_{s=N+1}^{n}c_{v_2(s)}a_{\lfloor s/2\rfloor}.
 \tag{4}
\]

Both \(D_n\) and the common slope coefficient \(a_{N/2}\) depend only
on the already chosen parameters. Since \(a_{N/2}\ne0\), precisely one
real value \(D_n/a_{N/2}\) can make a given \(a_n\) zero. The block has
\(N\) rows, so it excludes at most \(N\) values in total.

In particular, at least one choice in

\[
 \boxed{c_m\in\{1,2,\ldots,2^m+1\}}
 \tag{5}
\]

preserves (1) throughout the block. Starting with \(a_1=1\) and choosing
such a value at each stage produces a positive integer prefix-invariant
weight sequence for which every row polynomial has simple roots. One may
always choose the smallest permissible integer, making the construction
deterministic. Only integer arithmetic in (3) and (4) is needed: a positive
integer is excluded exactly when it equals one of the displayed ratios.

This construction has the additional bound

\[
 w_n\le 2^{v_2(n)}+1\le n+1\qquad(n\ge2),
\]

while \(w_1=1\). Thus the existence statement does not require
uncontrolled weight growth.

### Uniformly small rational perturbations

For every \(\varepsilon>0\), the same finite-exclusion argument gives
prefix-invariant positive weights satisfying

\[
 \sup_{n\ge1}|w_n-1|\le\frac{\varepsilon}{2}<\varepsilon
\]

for which every row has only simple negative roots. At stage \(m\), use
the \(N+1\) distinct candidates

\[
 c_m=1+\frac{j\varepsilon}{2(N+2)},
 \qquad j=1,\ldots,N+1,\qquad N=2^m.
\]

At most \(N\) are forbidden by Theorem 1, so choosing the smallest
permissible \(j\) continues the construction. All \(c_m\), \(m\ge1\),
lie strictly between \(1\) and \(1+\varepsilon/2\), while \(c_0=1\).
If \(\varepsilon\) is rational, every chosen weight is rational. Thus an
arbitrarily small uniform prefix-invariant perturbation of the unweighted
sequence eliminates repeated roots in every row simultaneously.

## Theorem 2: an explicit bound with alternating block signs

Assume the earlier choices are positive integers and no previous \(a_j\)
vanishes. Define the finite quantities

\[
 M=\max_{1\le j<N}|a_j|\ge1,
 \qquad W=\max_{0\le t<m}c_t\ge1,
 \qquad B=[1+(N-1)W]M.
\]

For every \(N\le n<2N\), equation (4) gives

\[
 |D_n|\le M+(n-N)WM\le B.
\]

Since \(a_{N/2}\) is a nonzero integer, \(|a_{N/2}|\ge1\). Therefore
the completely explicit choice

\[
 \boxed{c_m=[1+(2^m-1)W]M+1=B+1}
 \tag{6}
\]

ensures

\[
 |c_m a_{N/2}|>|D_n|,
 \qquad
 \operatorname{sgn}(a_n)=-\operatorname{sgn}(a_{N/2})
 \quad(N\le n<2N).
\]

Inducting from \(a_1=1\), the entire dyadic blocks alternate signs:

\[
 \boxed{\operatorname{sgn}(a_n)=(-1)^m
       \quad\text{for }2^m\le n<2^{m+1}.}
\]

This is a second constructive all-row simplicity theorem. It avoids any
search for a permissible parameter, at the cost of larger weights. For
example, (6) begins \(c_0=1,c_1=3,c_2=31\). The corresponding first two
new blocks are

\[
 (a_2,a_3)=(-2,-3),\qquad
 (a_4,a_5,a_6,a_7)=(59,61,70,73).
\]

The assertions follow from the formulas; these displayed values are
illustrations and not the basis of the proof.

## Generic simplicity for real parameters

Treat \(c_1,c_2,\ldots\) as independent indeterminates, with \(c_0=1\).
Every \(a_n\) is an integer polynomial in the parameters with
\(2^t\le n\). Induction over the blocks shows it is a nonzero polynomial:
the base is \(a_1=1\), and (3) is affine in the newest indeterminate
\(c_m\), with nonzero polynomial coefficient \(-a_{N/2}\).

Consequently, any algebraically independent sequence of positive real
parameters \(c_1,c_2,\ldots\) gives \(a_n\ne0\) for every \(n\),
and hence gives simple roots in every row.

For a fixed finite row range, the exact exceptional set inside the positive
parameter orthant is the finite union

\[
 \bigcup_n\{(c_1,\ldots,c_m):a_n(c_1,\ldots,c_m)=0\},
\]

omitting the constant polynomial \(a_1=1\). Each defining polynomial is
nonzero, so each algebraic zero set is proper. Thus the finite-window
exceptional set is a finite union of proper algebraic hypersurfaces. This
generic statement and the integer constructions use the same exact
obstruction (1).

## Theorem 3: one bounded periodic parameter suffices

There is a stronger one-parameter specialization. Set

\[
 w_n=\begin{cases}1,&n\text{ odd},\\ t,&n\text{ even},\end{cases}
 \qquad t>0.
\]

These are prefix-invariant weights with \(c_0=1\) and \(c_m=t\) for
every \(m\ge1\). They are periodic with period two and uniformly bounded.
Regard \(a_n(t)=S_n(-1)\) as an integer polynomial in \(t\). For every
\(m\ge0\),

\[
 \boxed{\deg a_n(t)=m,\qquad
 \operatorname{sgn}(\text{leading coefficient of }a_n)=(-1)^m,
 \quad 2^m\le n<2^{m+1}.}
 \tag{7}
\]

For \(m=0\), this is \(a_1=1\). Suppose it holds for all preceding
blocks, and put \(N=2^m\), \(m\ge1\). At the first index,

\[
 a_N(t)=a_{N-1}(t)-t a_{N/2}(t).
\]

The first term has degree \(m-1\); the second creates degree \(m\) with
leading sign \((-1)^m\). At every later index in the block, the parent
\(\lfloor n/2\rfloor\) lies in \([N/2,N-1]\), so its polynomial has
degree \(m-1\) and leading sign \((-1)^{m-1}\). An even-index update
subtracts \(t a_{n/2}\), adding a degree-\(m\) leading coefficient with
the same sign as the existing one. An odd-index update subtracts a
degree-\(m-1\) polynomial and leaves the leading coefficient unchanged.
Cancellation is therefore impossible, proving (7).

Every \(a_n(t)\) is consequently a nonzero polynomial. It follows that:

- Every positive transcendental \(t\) makes every row polynomial have only
  simple negative roots.
- The exceptional positive parameters form at most a countable set of
  algebraic numbers, since each nonzero \(a_n\) has only finitely many
  roots. In particular, almost every \(t>0\) works simultaneously for
  all rows.
- Given any \(\varepsilon>0\), choose a transcendental
  \(t\in(1,1+\varepsilon)\). Then
  \(\sup_n|w_n-1|=t-1<\varepsilon\), and all rows are simple. Thus
  arbitrarily small uniform perturbations can themselves have period two.
- If \(t>0\) is algebraic of degree \(D\) over \(\mathbb Q\), then
  \(a_n(t)\ne0\) for every \(1\le n<2^D\): by (7), the nonzero
  polynomial \(a_n\) has degree less than \(D\), so cannot vanish at
  \(t\). All rows in that range therefore have simple roots.

The algebraic-degree conclusion is a sufficient finite-window guarantee;
it makes no assertion that a later row must have a repeated root.

## Companion dependencies

The weighted translation criterion and digit parametrization are proved in
[weighted translation classification](weighted-radix-translation-agent143.md),
with the natural-weight iff formalized in
[WeightedRadixTranslation143.lean](../sims/WeightedRadixTranslation143.lean).
The root-simplicity implication uses the positive-weight extension in
[strict weighted interlacing](strict-interlacing-agent143.md).
The current note supplies the parameter-selection argument; it does not
replace those dependencies or claim that arbitrary unweighted rows are
simple.
