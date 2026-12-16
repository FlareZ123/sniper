# Four-pair cores starting with one zero: endpoint inversion and new rigid families

**Status:** author-level partial theorem, 14 December 2026, Agent 89.
This note proves two further arbitrary-order families for the standard
minimum-rule eccentricity spectrum and gives explicit endpoint formulas
for every remaining four-pair collision with first zero length one.
The unrestricted original problem remains open.

## 1. New complete families

Let the core word be

\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad b,c,d,e,f,g,h\ge1,
\tag{1}
\]

and put \(D=b+d+f+h\). The associated graph is
\(G=K_t\vee\overline H\), \(t\ge1\).

**Theorem.** A graph with core (1) is determined among all connected
threshold graphs if either \(h=2\) or \(D\le8\).

The zero lengths \(c,e,g\) and the graph order are unbounded. For
\(t\le4\) the theorem follows from the first-zero-one result in
[four-pair endpoint rigidity](four-pair-endpoint-rigidity-agent89.md).
The new argument below treats every \(t\ge5\). In this range the
endpoint multiplicity theorem forces a competitor to have the same
four run pairs and first zero length one.

## 2. Spectral quantities and orientation

Use the common spectral invariants \(S,D,M,N,t\), the coefficients
\(A_3,B_3,C_2,\ell_2\), and the difference notation from the four-pair
note. Put

\[
\ell=bcdefg>0,\quad Q=4D+t,\quad W=2D+1,
\quad k=\frac{2D-1}{2Q},
\]

\[
T=8(SD^2-2DM+N)-2D(2D-1)
 +t\{4(SD-M)-S+(2D-1)(D-1)\},
\]

\[
\beta=T/(2Q),\quad
\eta=\frac{t(t+2)T}{8Q^2}>0,\quad
K=\beta-\frac{(t-2)(2D-1)}8,
\quad c_t=\frac{(t-2)T}{4QW}.
\tag{2}
\]

The expression for \(K\) equals the earlier one by direct algebra.
For two possible mates let \(m=\ell_2'-\ell_2\),
\(n=\ell'-\ell\). The transfer difference equations give

\[
n=c_t m.
\tag{3}
\]

If the final lengths agree, their nonexceptional common length and the
four-pair endpoint theorem already imply equality. If one final length
is one, the raw zero-end coefficient
\([t-(t-2)h]\ell\) is positive, while it is negative at every \(h\ge2\)
when \(t\ge5\). Thus a nontrivial comparison can be oriented so that

\[
h>h'\ge2.
\tag{4}
\]

Equality of that coefficient then gives

\[
\ell'=\ell\frac{(t-2)h-t}{(t-2)h'-t},
\qquad
n=\frac{(t-2)(h-h')\ell}{(t-2)h'-t}>0.
\tag{5}
\]

In particular \(m>0\).

There is an additional raw endpoint coefficient at \(-2\), because the
first zero length is one. Its shared normalized value is

\[
R=\frac{b+1}{b}\,h\ell.
\tag{6}
\]

This is the \(\delta=1\) leading coefficient formula in
[the endpoint note](cross-run-endpoints-agent89.md), with
\(\prod_i s_i d_i=h\ell\). Since
\(h'\ell'-h\ell=tn/(t-2)>0\), equation (6) forces

\[
b'>b.
\tag{7}
\]

## 3. A compact inverse formula from the sixth determinant coefficient

The coefficient of \(p^6\) in the transfer determinant, divided by
\(4096\ell\), is

\[
A_3+h\ell_2-B_3-hC_2=0.
\tag{8}
\]

For a word starting with one zero, direct multiplication also gives

\[
C_2-\ell_2=\ell/b.
\tag{9}
\]

Subtract (8) for the two cores and insert the transfer differences

\[
\Delta A_3=-t(n+Km)/Q-t(t+2)km/4,\quad
\Delta B_3=-tkm,\quad \Delta C_2=4(n+Km)/Q.
\]

Using (2)--(5) and (9), the difference simplifies exactly to a nonzero
factor times

\[
T\{h'(t-2-4b)-t(b+1)\}
 +2bh'W^2(t+2)=0.
\tag{10}
\]

More precisely, the difference of the brackets in (8) is (10)
multiplied by
\((h-h')\ell/[bT((t-2)h'-t)]>0\). Thus no division by a quantity
that could vanish in the oriented case has occurred.

Equation (10) recovers the competing final length from the original
core:

\[
\boxed{h'=\frac{t(b+1)T}
 {(t-2-4b)T+2bW^2(t+2)}}.
\tag{11}
\]

By interchanging the two cores, it also recovers the competing first
one-run length:

\[
\boxed{b'=\frac{[(t-2)h-t]T}
 {(t+4h)T-2hW^2(t+2)}}.
\tag{12}
\]

Both denominators must be positive in an actual nontrivial comparison.
The recovered quantities must be positive integers satisfying (4),
(7), and \(b'+h'\le D-2\). These formulas are necessary conditions;
they do not assert that a candidate with these endpoints exists.

## 4. A strict bound on the candidate endpoints

The first zero run has mass one and clique-neighbor count \(D\).
For the other zero runs, the counts are \(d+f+h,f+h,h\), all positive.
Consequently \(T\) has the positive decomposition

\[
T=(t+2)D(2D+1)
 +\sum_{(s,z)\in\{(c,d+f+h),(e,f+h),(g,h)\}}
       s\{8z^2+t(4z-1)\},
\]

and therefore

\[
T>(t+2)DW.
\tag{13}
\]

Write \(Z=t(b+1)-h'(t-2-4b)\). Equation (10) says
\(TZ=2bh'W^2(t+2)>0\), so \(Z>0\). Applying (13) gives

\[
Z<\frac{2bh'W}{D}=4bh'+\frac{2bh'}D.
\]

After substituting \(Z=4bh'+t(b+1-h')+2h'\), and using \(b<D\), this
implies \(t(b+1-h')<0\). Thus

\[
\boxed{h'\ge b+2,\qquad h\ge b'+2.}
\tag{14}
\]

The second inequality follows by symmetry. It immediately proves the
theorem for a final run of length two: in a nontrivial comparison the
smaller final run would be two, contradicting \(h'\ge b+2\ge3\).

## 5. Excluding every case with \(D\le8\)

Eliminating \(\ell'/\ell\) from (5)--(6) gives the integer endpoint
equation

\[
t\{(b'-b)h(h'-1)-b(b'+1)(h-h')\}
 =2hh'(b'-b).
\tag{15}
\]

Under \(D\le8\), the complete list satisfying (4), (7), (14),
\(b+h\le D-2\), and \(b'+h'\le D-2\) is:

| \((b,h)\) | \((b',h')\) | Value of \(t\) forced by (15) |
|---|---|---:|
| \((1,4)\) | \((2,3)\) | \(24/5\) |
| \((1,5)\) | \((2,3)\) | \(15/2\) |
| \((1,5)\) | \((2,4)\) | \(10/3\) |
| \((1,5)\) | \((3,3)\) | 5 |

This is an endpoint arithmetic table, not a bounded graph-order search.
Only its final row has integral \(t\ge5\). In that row, the first
core's three noninitial preceding-one levels lie in \([1,D-5]\subseteq
[1,3]\), with positive mass at a level below three. The second core's
levels start at three and include larger levels, all with positive
mass. Their shared mass is \(S-1\), so the first has
\(M/(S-1)<3\), and the second has \(M/(S-1)>3\). This contradicts
spectral recovery of \(M,S\).

Thus \(D\le8\) is impossible for a nontrivial mate when \(t\ge5\).
Combined with the earlier \(t\le4\) theorem, this proves both stated
families. \(\square\)

## Remaining obligation and certificate

This note alone leaves \(D\ge9\). The [subsequent ten-ones theorem](first-zero-one-ten-ones-agent89.md) excludes \(D=9,10\), so the remaining first-zero-one four-pair case has \(t\ge5\), \(D\ge11\), and neither final length is two. The [finite-order corollary](first-zero-one-finite-order-bound-agent89.md) additionally bounds its graph order cubically in \(D\). A candidate's two endpoint lengths
are explicitly fixed by (11)--(12). They must satisfy positivity,
integrality, (4), (7), (14), the shared \(D\) bound, and the open
moment-interval condition

\[
(b,D-h)\cap(b',D-h')\ne\varnothing.
\]

These are reductions, not a solution of that remaining case.
[The exact checker](../sims/check_first_zero_one_endpoints_agent89.py)
verifies the compact determinant subtraction, (9), the positive
decomposition of \(T\), the endpoint equation (15), and the complete
four-element endpoint table and interval exclusion.
