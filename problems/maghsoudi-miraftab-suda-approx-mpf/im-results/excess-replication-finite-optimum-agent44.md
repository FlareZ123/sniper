# Exact finite minimum-degree optimum within rectangle replication

Agent44, 14 December 2026. Author-level supplement to
`excess-replication-optimality-agent44.md`. No additional source-problem
count or independent-review credit is claimed. This concerns precisely
the entire single-bridge rectangle-replication construction, with arbitrary
side graphs and any integer number `p>=2` of copies. It is not a bound
on all possible excessive one-error representations.

## Theorem

For every integer `n>=15`, write `n=5q+t`, `0<=t<=4`. The largest
possible minimum degree among all order-`n` targets from this entire
construction family is exactly

\[
 \boxed{
 M(n)=
 \begin{cases}
 q-2,&t=1,\\
 q-1,&t\in\{0,2,3,4\}.
 \end{cases}}
\]

The upper bound permits arbitrary side graphs, arbitrary `p>=2`, and
disconnected targets. Every value is attained by the connected bipartite,
odd-edge, one-excessive-error construction in the companion note, using
`p=2` and a factor `H=K_2`. Consequently the optimum is unchanged if
one restricts to connected targets with minimum factorization distance
one.

## A strengthened order bound

Retain the companion notation: outside/inside side sizes are `a,c` in
`H` and `b,d` in `K`, and

\[
 n=ab+ad+cb+p cd.
\]

Let `m=delta(A)>=2`. Call a factor thin when it is `K_2`, that is, when
its two side sizes are both one. We prove

\[
 \boxed{n\ge(p+3)(m+1),}
 \tag{1}
\]

and, if neither factor is thin,

\[
 \boxed{n\ge(p+3)(m+1)+3.}
 \tag{2}
\]

The elementary degree formula and existence of a nonbridge vertex in
every side of size at least two are as in the companion note.

**Case 1: `a,b>=2`, with also `c,d>=2`.** Set
`x=min(a,c)-1>=1` and `y=min(b,d)-1>=1`. Choosing nonbridge vertices
in each side gives `m<=xy`. No added-copy degree term occurs at these
chosen outside vertices. Since each `H` side has size at least `x+1`
and each `K` side at least `y+1`,

\[
 n\ge(p+3)(x+1)(y+1)
   \ge(p+3)(m+3).
\]

This exceeds (2).

**Case 2: `a,b>=2`, and at least one of `c,d` is one.** If `c=d=1`,
an inside-copy vertex has degree one, contradicting `m>=2`. If `c=1`
and `d>=2`, the sole vertex of `H_in` has factor degree one. Pairing
it with a nonbridge vertex in each `K` side gives `m<=b-1` and
`m<=d-1`. Thus

\[
 n=(a+1)b+(a+p)d
  \ge(2a+p+1)(m+1)
  \ge(p+5)(m+1).
\]

Since `m>=2`, this exceeds (2). The case `d=1,c>=2` is symmetric.

**Case 3: `a=1,b>=2`.** Pairing the sole `H_out` vertex with a
nonbridge vertex in `K_out` gives `m<=b-1`. If `c=1`, the factor `H`
is thin. Necessarily `d>=2`, and inside nonbridge vertices give
`m<=d-1`. Therefore

\[
 n=2b+(p+1)d\ge(p+3)(m+1),
 \tag{3}
\]

proving (1) for this thin case.

Suppose instead `c>=2`. If `d=1`, the outside vertex `(h_o,k_i)`
has target degree one, contradicting `m>=2`. Hence `d>=2`. Inside
nonbridge vertices give `m<=(c-1)(d-1)`, so

\[
 \begin{aligned}
 n&=(c+1)b+(pc+1)d\\
  &\ge\left(c+1+\frac{pc+1}{c-1}\right)m+(p+1)c+2\\
  &\ge(p+3)m+2p+4\\
  &=(p+3)(m+1)+(p+1).
 \end{aligned}
\]

Here
`c+1+(pc+1)/(c-1)=p+c+1+(p+1)/(c-1)>=p+3`
and `c>=2`; since `p>=2`, (2) follows.

**Case 4: `a>=2,b=1`.** Interchanging the two factors gives Case 3.

**Case 5: `a=b=1`.** The outside corner has degree `p`, so `m<=p`.
Either `c=1` or `d=1` would give a degree-one target vertex, hence
`c,d>=2`. Put `x=c-1,y=d-1`. Inside nonbridge vertices give
`m<=xy`. Since `m>=2`, we have `x+y>=3`. Thus

\[
 \begin{aligned}
 n&=p xy+(p+1)(x+y)+p+3\\
  &\ge p m+4p+6\\
  &=(p+3)(m+1)+3(p-m+1)\\
  &\ge(p+3)(m+1)+3.
 \end{aligned}
\]

These cases are exhaustive and prove both strengthened bounds.

## Extracting the exact residue obstruction

Since `p>=2`, (1) gives `n>=5(m+1)`. For `n=5q+t`, `0<=t<=4`,
this implies `m<=q-1`. If `m<=1`, the same conclusion already holds
because `q>=3`.

It remains to exclude `m=q-1` when `n=5q+1`. Such an `m` is at least
two. If `p>=3`, (1) would give

\[
 n\ge6(m+1)=6q>5q+1,
\]

a contradiction. Thus `p=2`. If neither factor is thin, (2) would give
`n>=5q+3`, another contradiction. Consequently one factor must be
`K_2`. Assume it is `H`; the swapped case is identical. The thin-case
proof gave `b,d>=m+1=q`, and

\[
 n=2b+3d=5q+2(b-q)+3(d-q).
\]

Both differences are nonnegative integers. The equation `2x+3y=1`
has no such solution, so `n=5q+1` is impossible when `m=q-1`.
Therefore `m<=q-2` in this residue.

Finally the companion note's explicit sizes

\[
 (b,d)=(q,q),\ (q-1,q+1),\ (q+1,q),\ (q,q+1),\ (q+2,q)
\]

for residues `0,1,2,3,4`, respectively, attain exactly the asserted
values. They have `b,d>=2` and at least one clique of order at least
three, proving connectivity and bipartiteness as in that note. Its
literal batch for every order `15..35` already includes the new exact
formula, so this supplement needs no duplicate computational suite.
