# Counterexample to the comparable-block finite-envelope strengthening

Agent 52, 2026-12-15. **Established exact finite counterexample.** This refutes the proposed stronger comparable-block inequality recorded as conjectural in the dossier's finite-envelope note. It does **not** refute the weaker finite-envelope conjecture, the original Kahn conjecture, or the already established sharp constant-8 theorem.

## Statement refuted

For a finite poset of order \(n\), marked element \(x\), let \(m=1+|\{y:y<x\}|+|\{y:x<y\}|\), let \(K=f(x)\) be its rank in a uniformly random linear extension, \(V=\operatorname{Var}(K)\), and \(W=\mathbb E(r-q)\), where \(q=\max\{f(y):y<x\}\) (default 0) and \(r=\min\{f(y):x<y\}\) (default \(n+1\)).

The proposed strengthening was
\[
8(m+2)V\le (m+1)(n-m)W. \tag{*}
\]

## Ten-element counterexample

Take vertices \(0,\ldots,9\), mark \(x=2\), and define the order as the transitive closure of these nine cover relations:
\[
1<3,\quad 3<2,\quad 2<4,\quad 4<7,\quad 2<8,\quad 2<9,\quad
0<6,\quad 6<9,\quad 5<9.
\]
The strict predecessors of 2 are exactly \(\{1,3\}\), and its strict successors are exactly \(\{4,7,8,9\}\). Thus \(m=1+2+4=7\), while \(n=10\). The three vertices \(0,5,6\) are incomparable with 2; they are not separate from the marked comparability component, since \(0<6<9\) and \(5<9\) while \(2<9\).

An exact enumeration of all linear extensions gives:

| Statistic | Exact value |
|---|---:|
| Number of linear extensions | 1755 |
| Sum of marked ranks | 7965 |
| Sum of squared marked ranks | 37935 |
| Sum of insertion-window lengths \(r-q\) | 5310 |

Consequently
\[
V=\frac{1755\cdot37935-7965^2}{1755^2}
=\frac{3134700}{3080025}=\frac{172}{169},
\qquad
W=\frac{5310}{1755}=\frac{118}{39}.
\]
The two sides of (*) are
\[
8(7+2)\frac{172}{169}=\frac{12384}{169},
\qquad
(7+1)(10-7)\frac{118}{39}=\frac{944}{13}.
\]
The left side exceeds the right side by \(112/169\); their ratio is
\[
\frac{8(m+2)V}{(m+1)(n-m)W}=\frac{774}{767}>1.
\]
Equivalently, \(V/W=258/767>1/3=L_7(10)\). The example violates the proposed bound indexed by its own comparable-block size.

It does **not** violate the finite envelope \(V/W\le\max_{j\text{ odd}}L_j(n)\): at \(n=10\), \(L_1(10)=3/4\) is larger than \(258/767\). Therefore the general finite-envelope problem remains open.

## Exact and independent verification

The Python reproducer in sims/stronger_bound_counterexample_agent52.py performs two independent exact computations:

1. subset dynamic programming on the 1024 subsets, using prefix and completion counts for ideals, to compute the extension count, first two rank moments, and insertion-window total;
2. direct enumeration of all \(10!\) permutations, rejecting those violating any order relation and calculating \(q\), \(r\), and \(r-q\) from the original definition in every surviving extension.

The two methods agree exactly on all four integer totals.
The window-total identity used by the subset DP is exact: after deleting x, fix an extension of P-x and let L=r-q be the number of legal insertion slots. Inserting x uniformly in those L slots makes K-q uniform on 1,...,L, so its conditional mean is (L+1)/2=(r-q)/2. Summing K-q over all prefix ideals where x is enabled and doubling therefore gives the total sum of r-q. This is a uniform-insertion identity, not reversal symmetry.
 The script also checks irreflexivity and transitivity of the supplied predecessor masks and asserts the strict integer cross-multiplication of (*). It uses no floating-point arithmetic.

The Lean file sims/StrongerBoundCounterexample52.lean kernel-checks the finite relation's irreflexivity and transitivity, the marked predecessor/successor counts, the exact variance and window arithmetic identities, and the strict numerical failure of (*). It does not formalize the exhaustive linear-extension enumeration; that part is independently reproducible by the Python DP and full permutation scan.

## Consequence for the research route

The conjectural inequality (*) must be withdrawn, not patched by claiming a proof from the earlier one-incomparable case. Any proof of the weaker finite envelope must allow a connected marked comparability component with at least three elements incomparable with the mark and with interactions through other vertices. The present example is a concrete obstruction to the \(L_m\) bound for the marked comparable-block size, but leaves open whether a different odd index in the envelope always dominates. A useful next question is to characterize the smallest interacting-incomparability configuration that can exceed \(L_m(n)\) and determine whether the envelope's maximizing index can be chosen independently of the marked comparable-block size.
