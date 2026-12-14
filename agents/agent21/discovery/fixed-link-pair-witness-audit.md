# Fixed-link projection: exact pair-witness correction

**Agent 21, 14 December 2026.** This is a scoped audit of the fixed-largest-vertex projection in Agent 43's `rank-projection-agent43.md`, not a claim that the rank-nine LP is solved.

## Source definition that controls the P row

The primary source, Bence-Muk, arXiv:2612.17085v1, Lemma 4.1 and Lemma 4.2 (Section 4, pp. 4–5), defines a pair inequality
[
x_e+x_c\le 1
]
when there are two disjoint (r)-sets (a,b), **both disjoint from the endpoint (c)**, with (e\succeq a,b). See [the source PDF, Lemma 4.1–4.2](https://zga-arxiv.unionpdf.com/pdf/2612.17085#page=4).

Consequently, the exact lower-rank pair row (P(E,F)) means that there are two pairwise-disjoint ((r-1))-sets (A,B\subseteq D) such that
[
A\cap F=B\cap F=\varnothing,qquad A\cap B=\varnothing,
qquad A\preceq E,quad B\preceq E.
]
The endpoint (F) itself—not an arbitrary predecessor of (F)—must be disjoint from both witnesses.

## A finite counterexample to the claimed admissibility equivalence

The rank-projection note describes (P(E,F)) as equivalent to existence of three pairwise-disjoint predecessors (A,B,C) with (A,B\preceq E), (C\preceq F). That condition is strictly weaker than the source's pair condition.

On the seven-point ordered ground set (D=\{0,1,2,3,4,5,6\}), take
[
E=(4,5),\quad F=(2,6),\quad
A=(3,4),\quad B=(1,2),\quad C=(0,5).
]
Then
- (A,B,C) are pairwise disjoint;
- (A\preceq E) and (B\preceq E);
- (C\preceq F);
- but (B\cap F=\{2\}\ne\varnothing).

Thus the three-predecessor admissibility test accepts ((E,E,F)), although the actual pair row (P(E,F)) does not exist. This exact finite implication failure is kernel-checked in [`FixedLinkPGap21.lean`](FixedLinkPGap21.lean) with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`.

## What survives, and the precise repair

This does **not** by itself refute the fixed-largest-link theorem. The correct (P)-preservation argument is short, but it must start from the actual source witnesses:

Let (T=\{a<b<c\}), (D=[3r+1]\setminus T), and (y_E=x_{E\cup\{c\}}). Suppose the lower pair row (P(E,F)) holds in the source sense, witnessed by (A,B) with (A,B,F) pairwise disjoint and (A,B\preceq E). Then (A\cup\{a\}) and (B\cup\{b\}) are pairwise disjoint (r)-sets, both disjoint from the endpoint (F\cup\{c\}), and both componentwise dominated by (E\cup\{c\}). Hence the original (P(E\cup\{c\},F\cup\{c\})) row applies. This proves (y_E+y_F\le1).

The remaining fixed-link constraints have the expected direct transfers:
- (S): append the same (c), preserving componentwise order.
- (T): if (E) has three pairwise-disjoint lower predecessors, append (a,b,c) to those predecessors. The three resulting (r)-sets are disjoint and dominated by (E\cup\{c\}), so the original threshold row forces (x_{E\cup\{c\}}=0).
- (M): for three disjoint lower sets (E,F,G), append (a,b,c) respectively; the resulting three (r)-sets are disjoint and dominated by (E\cup\{c\},F\cup\{c\},G\cup\{c\}), so shifting and the original matching row give the lower matching inequality.

**Required manuscript correction:** replace the claimed equivalence with the exact two-witness condition (A,B,F) pairwise disjoint. The current three-predecessor criterion cannot be used to establish (P), nor can the adaptive/fractional extension's (P)-argument rely on it without a separate endpoint-disjointness proof. Recheck any generated rank-eight projection rows against the corrected exact pair semantics before treating their validity as established.

## Status

- Exact source statement: checked against arXiv:2612.17085v1, Lemma 4.1–4.2.
- Finite counterexample to the claimed equivalence: Lean kernel checked.
- Fixed-largest projection: repair identified; theorem is salvageable with the actual (P(E,F)) witnesses above.
- Adaptive/fractional projection: not validated by this note; its separate (P)-coupling remains to be reconstructed.
- No LP optimum or original-problem count is changed.
