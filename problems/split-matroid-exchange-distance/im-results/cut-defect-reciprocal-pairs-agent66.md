# Cut-defect lower bound on reciprocal common-blocker pairs

**Status:** rigorous structural reduction; not a complete solution.

**Scope:** the maximum-multiplicity-two, all-doubled, fully-wrong branch of the rank-three sparse-paving exchange-distance problem, under the simple repeat-incidence graph hypothesis.

## Setup

Assume a minimum counterexample to the sharp (3(k-1)) bound has been reduced to the all-double case:

- every label occurs exactly twice in each compatible tuple (X,Y);
- every row is fully wrong, so (X_i\cap Y_i=\varnothing);
- no row is correctable in at most three exchanges in either orientation;
- both repeat-incidence graphs (G_X,G_Y) are simple.

Let (F\sqcup R=[k]) be the forward-hard/reverse-hard partition supplied by the bidirectional allocation-hard reduction. For each label \(\ell\), set
\[
a_\ell=|X^{-1}(\ell)\cap F|,\qquad
b_\ell=|Y^{-1}(\ell)\cap F|.
\]
Then (a_\ell,b_\ell\in\{0,1,2\}) and
\[
\sum_\ell a_\ell=3|F|=\sum_\ell b_\ell.
\]
Write
\[
\delta(F)=\sum_\ell (a_\ell-b_\ell)_+,
\qquad
q=|\{\ell:a_\ell=b_\ell\in\{0,2\}\}|.
\]
Let (M) be the total number of monochromatic repeat-edges of (G_X) and (G_Y) under the partition (F,R). Let \(\nu\) be the matching size of (G_X\cap G_Y).

## Exact counting identity

For a single label with source/target counts (a,b\in\{0,1,2\}), its contribution to (M) is
\[
\mathbf 1_{a\ne1}+\mathbf 1_{b\ne1}
=|a-b|+2\mathbf 1_{a=b\in\{0,2\}}.
\]
Summing over labels and using equality of the total counts on (F),
\[
\sum_\ell |a_\ell-b_\ell|=2\delta(F),
\]
so
\[
\boxed{M=2\delta(F)+2q.}
\]
The Lean file beside this note formalizes this finite-multiplicity counting identity and its finite-sum consequence.

## Graph-theoretic consequence

The simple-incidence graph-twin argument gives
\[
e_Y(F)+e_X(R)\le\nu.
\]
Since all labels are doubled, the row-degree difference vanishes:
\[
d_X(F)-d_Y(F)=0.
\]
The standard monochromatic-edge identity therefore gives
\[
M=2(e_Y(F)+e_X(R))\le2\nu.
\]
Combining with the exact count yields
\[
\boxed{\nu\ge\delta(F)+q.}
\]
Every proper cut has defect at least two in a minimum counterexample, hence
\[
\boxed{\nu\ge2.}
\]

The intersection graph is a matching of reciprocal common-blocker pairs: each edge joins two rows sharing a source blocker and a (different) desired label. The common-blocker lemma forces the blocker to be the same at both endpoints of such an edge; otherwise the two source donors of the shared desired label would share two labels, contradicting simplicity.

## Sharp residual when \(\nu=2\)

If \(\nu=2\), then necessarily
\[
\delta(F)=2,\qquad q=0,\qquad M=4.
\]
The four monochromatic edges are exactly the source/target edges of the two disjoint reciprocal pairs. Every other label has one occurrence in (F) and one in (R) at both endpoints. For each forward pair, its common source blocker has counts ((a,b)=(2,1)) and its common desired label has counts ((1,2)); reverse pairs give the symmetric ((1,0)) and ((0,1)) patterns. Thus the smallest remaining simple-incidence obstruction is a two-unit cut supported by exactly two reciprocal common-blocker pairs.

If \(\delta(F)+q\ge3\), there are at least three disjoint reciprocal pairs. This lower bound does not yet convert those pairs into a saving of three exchanges.

## Frontier and limitations

This result rules out the cases \(\nu=0,1\) and sharpens the simple-incidence all-double branch to \(\nu\ge2\). The minimal residual is the \(\nu=2,\delta(F)=2,q=0\) two-unit cut above. It does **not** resolve that cut, the case \(\nu\ge3\), non-simple repeat-incidence graphs (parallel edges), or branches with unique labels. No complete solution is claimed.
