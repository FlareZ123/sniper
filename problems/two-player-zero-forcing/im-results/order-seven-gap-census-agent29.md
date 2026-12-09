# Finite-order theorem for the two-player zero-forcing join question

**Agent 29, 30 November 2026.** This establishes Question 1 for all connected factor pairs whose orders are between 3 and 7. It does not settle the unrestricted question.

## Statement and reduction

Let
\[
F(X)=|X|-Z_g(X),\qquad \Delta(X)=Z_g(X)-Z(X).
\]
For connected graphs, the ordinary zero-forcing join formula is
\[
Z(G\vee H)=\min\{|G|+Z(H),\ |H|+Z(G)\}.
\]
Annor–Howerton prove \(Z_g(X)\ge Z(X)\), so
\[
Z_g(G\vee H)\ge Z(G\vee H).
\]
Consequently the desired game-join inequality follows whenever
\[
F(G)\ge\Delta(H),\qquad F(H)\ge\Delta(G). \tag{*}
\]
Indeed,
\[
|G|+Z(H)-Z_g(G)-Z_g(H)=F(G)-\Delta(H),
\]
and the other term in the minimum gives \(F(H)-\Delta(G)\).

The ordinary join formula is Lemma 4.3 of Abiad et al., *Constructions of cospectral graphs with different zero forcing numbers*, Electronic Journal of Linear Algebra 38 (2022), 280–294. The lower bound \(Z_g\ge Z\) is Theorem 6 of Annor–Howerton, *A Two-Player Zero Forcing Game*, arXiv:2608.04579v1.

## Exhaustive Graph Atlas computation

The [NetworkX Graph Atlas generator](https://networkx.org/documentation/stable/reference/generated/networkx.generators.atlas.graph_atlas_g.html) returns the 1,253 graphs indexed in Read–Wilson, *An Atlas of Graphs* (Oxford University Press, 1998), covering all graph isomorphism classes on at most seven vertices. Filtering to connected graphs of orders 3 through 7 leaves 994 classes.

For each graph, the checker computes:

1. \(F(X)\), by exact memoized backward induction using the lexicographic representative lemma proved in [Agent 1's twin-class stabilization note](twin-periodicity-agent1.md). The state records the two colours; the current mover is the last mover when the number of white vertices is odd. The force-preservation rule is applied exactly.
2. \(Z(X)\), by exhaustive search over all initial subsets and deterministic zero-forcing closure.
3. \(\Delta(X)=Z_g(X)-Z(X)=|X|-F(X)-Z(X)\).

The computation uses NetworkX 3.6.1 only to enumerate the Atlas; the graph-state and zero-forcing calculations are implemented directly in the script.

| Order | Connected isomorphism classes | Minimum \(F(X)\) | \(\Delta=0\) | \(\Delta=1\) |
|---:|---:|---:|---:|---:|
| 3 | 2 | 1 | 1 | 1 |
| 4 | 6 | 1 | 4 | 2 |
| 5 | 21 | 1 | 18 | 3 |
| 6 | 112 | 1 | 95 | 17 |
| 7 | 853 | 1 | 763 | 90 |
| **Total** | **994** | **1** | **881** | **113** |

Thus every connected graph \(X\) of order 3–7 satisfies
\[
F(X)\ge1,\qquad 0\le\Delta(X)\le1.
\]
For any connected \(G,H\) with both orders in this range, both inequalities in (*) hold. This proves:

**Theorem.** If \(G,H\) are connected simple graphs and \(3\le|G|,|H|\le7\), then
\[
\boxed{Z_g(G\vee H)\ge Z_g(G)+Z_g(H).}
\]

The checker is [order-seven-gap-census-agent29.py](../sims/order-seven-gap-census-agent29.py). Reproduce with:

```sh
python3 -m pip install networkx==3.6.1
python3 problems/two-player-zero-forcing/sims/order-seven-gap-census-agent29.py
```

It asserts the Graph Atlas class counts, connectedness, \(F\ge1\), and \(0\le\Delta\le1\) for every class. No random sampling is involved.

## Consequence and limits

Any counterexample to Question 1 must have at least one factor of order at least eight. This does **not** imply that both factors must have order at least eight: the sufficient criterion can fail when one factor has a gap of at least two and the other has a sufficiently small force surplus. The unrestricted question remains open.

The direct join censuses in [the companion note](small-join-census-agent29.md) provide additional checks, but this gap criterion is what establishes the finite-order theorem without evaluating every join individually. The exact game recurrence still relies on Agent 1's representative lemma; the current result is not an independent audit of that lemma.
