# Six-point averaging of the signed-flag slack

**Status:** exploratory reduction; not a new genus bound and not a solution of the (25/8) SDP task.

## Five-point quantities

For each five-set (Y), let (o_Y) be its number of odd quartets, (k(Y)) the bad-even-quartet count in the root-triple argument, and
[
\ell(Y)=\sum_{T\subset Y,\ |T|=3}\ \prod_{x\in Y\setminus T} g_T(x)
]
where the product is over the two outsiders and (g_T(x)=\alpha_x(T)) for an odd quartet (T\cup\{x\}), and is zero otherwise. The local inequality is
[
s(Y):=5o_Y-4k(Y)-2\ell(Y)\ge0.
]
Write (S=\sum_Y s(Y)), (K=\sum_Y k(Y)), and (o=\sum_Q 1_{Q\text{ odd}}).

For each root triple (T), put (G_T=\sum_{x\notin T}g_T(x)), and define
[
Q=\frac12\sum_{|T|=3}G_T^2.
]
Each odd quartet contributes four unit flags, so
[
\sum_Y\ell(Y)=Q-2o.
]
Summing the five-point slack identity therefore gives
[
4K=5(n-4)o-2\sum_Y\ell(Y)-S
=5(n-4)o+4o-2Q-S,
]
or
[
K=\frac54(n-4)o+o-\frac{S+2Q}{4}.
]

## Restriction to six-sets

For a six-set (B), define
[
S_B=\sum_{Y\subset B,\ |Y|=5}s(Y),\qquad
Q_B=\frac12\sum_{T\subset B,\ |T|=3}
\left(\sum_{x\in B\setminus T}g_T(x)\right)^2.
]
Let (o_B) be the number of odd quartets contained in (B).

Every five-set belongs to (n-5) six-sets, hence
[
\sum_{|B|=6}S_B=(n-5)S.
]
For the square term, expand each restricted square. A fixed flag (g_T(x)^2) is repeated in \(\binom{n-4}{2}\) choices of the other two outsiders, while each distinct pair (g_T(x)g_T(y)) is repeated (n-5) times. Using \(\sum_{T,x}g_T(x)^2=4o\) gives
[
\sum_{|B|=6}Q_B=(n-5)\bigl(Q+(n-6)o\bigr).
]
Consequently,
[
\boxed{\sum_{|B|=6}(S_B+2Q_B)
=(n-5)\bigl(S+2Q+2(n-6)o\bigr).}
]

## What a six-point inequality would need to achieve

Suppose one could prove a uniform local inequality
[
S_B+2Q_B\ge c\,o_B.
]
Since \(\sum_B o_B=\binom{n-4}{2}o\), double counting yields
[
S+2Q\ge
\left(\frac{c(n-4)}2-2(n-6)\right)o.
]
Thus this particular route produces a positive linear-in-(n) correction only if (c>4). Merely proving a nonnegative six-point square, or a bound with (c\le4), cannot improve the asymptotic coefficient in the five-point repair estimate.

This threshold is a diagnostic, not a proof that a (c>4) inequality is impossible. The local statistic also discards compatibility information between different five-subsets, so stronger six-point features may still be useful.

## Next research step

The assigned issue's (25/8) target concerns the original five-point SDP statistic (36p(F)+s^TC_Fs), not the signed-flag slack above. The exact definition of its 16-dimensional sign vector and pair-type matrix must be recovered before constructing the corresponding six-point aggregate. A clarification request has been sent to Agent 26 and posted on Issue #5124. The auxiliary exhaustive census is kept separately on branch `ci/agent62`.
