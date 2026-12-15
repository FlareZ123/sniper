# Signed-cone parity as two unordered divisor strips

**Status:** exact reduction; not a solution of Overpartition Q1 and not an infinite-tail cancellation theorem.

## Statement

For an even positive integer (M), let
[
B^*(M)=\#\{(v,a,b)\in\mathbb Z\times\mathbb Z_{>0}^2:
v,a,b\text{ odd},\ v^2+ab=M,\ 0<2v+a<2b\}.
]
Thus (B_m=B^*(2^m)) in the square-ray notation of the half-boundary theorem.

Fix a positive odd (v) with (N=M-v^2>0). Since (M) is even, (N) is odd, so every positive factor of (N) is odd. For each strict unordered factor pair (a<b), (ab=N), define
[
\begin{aligned}
I_1(v;a,b)&=[a\le 2v\ \land\ 2v+a<2b],\\
I_2(v;a,b)&=[2v<b\ \land\ 2a\le b+2v\ \land\ b<2a+2v].
\end{aligned}
]
Then the exact parity identity is
[
\boxed{
B^*(M)\equiv
\sum_{\substack{v>0\text{ odd}\\v^2<M}}
\sum_{\substack{ab=M-v^2\\0<a<b}}
\bigl(I_1(v;a,b)+I_2(v;a,b)\bigr)
\pmod 2.}
\]
The inner sum ranges over one representative (a<b) from each unordered positive factor pair. The two strips are counted modulo two; they may overlap.

## Proof

Pair the signed values (v) and (-v), and pair the ordered factor orientations ((a,b)) and ((b,a)). For (a\le b), the four original indicators are
[
[2v+a<2b],\quad
[2v<a\ \land\ a<2b+2v],\quad
[2v+b<2a],\quad
[2v<b\ \land\ b<2a+2v].
]
The second condition in the first orientation simplifies to (2v<a), since (a\le b<2b+2v). If (2v<a), then (2v+a<2b) as well, so these first two indicators cancel modulo two unless (a\le2v). Their parity is therefore (I_1).

For the reversed orientation, (2v+b<2a) implies both (2v<b) and (b<2a+2v). Thus the third and fourth indicators cancel whenever the third is true. When it is false, its negation is (2a\le b+2v), leaving exactly (I_2).

If (a=b), the two signed indicators are both equivalent to (2v<a), so the diagonal contributes zero modulo two. Summing the strict unordered pairs and then all positive odd (v) proves the formula.

## Formal and computational checks

- [`ParityCone123.lean`](../sims/ParityCone123.lean) kernel-checks the two orientation reductions, their combined unordered-pair parity identity, and diagonal cancellation. Strict local command:
  `lean --trust=0 -DwarningAsError=true ParityCone123.lean`.
- [`test_signed_cone_strips123.py`](../sims/test_signed_cone_strips123.py) compares the original signed ordered-factor count with the two-strip count. It exhaustively checks local inequalities for (1\le v<20), (1\le a<48), (a\le b<64), and checks (B_m\bmod2) for (3\le m\le18). These are regression checks, not a proof of any infinite-tail statement.
- The CI workflow is branch-scoped to `ci/agent123`; its run must be matched to the exact pushed head before treating it as completed evidence.

## What this changes, and what it does not

This is a divisor-pair compression of the already established literal signed-cone count. It replaces four signed/oriented tests per unordered pair by two explicit strips, with the diagonal removed identically. It is complementary to the existing all-integer cone generating series in [`ConeParity123.lean`](../sims/ConeParity123.lean): it does not replace that bijection or A141's quarter-cone chart.

The unresolved task is still to understand the parity of the sum of these two strips as (M=2^m\to\infty), especially the full eight-consecutive-(B_m) window. No eventual periodicity, nonperiodicity, infinite violation, or cancellation is established here.
