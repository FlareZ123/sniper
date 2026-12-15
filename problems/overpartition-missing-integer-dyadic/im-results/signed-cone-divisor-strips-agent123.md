# Signed-cone parity as a single-divisor quadratic shell

**Status:** exact reduction with Lean-checked local identities; not a solution of Overpartition Q1 and not an infinite-tail cancellation theorem.

## Statement

For an even positive integer (M), let
[
B^*(M)=\#\{(v,a,b)\in\mathbb Z\times\mathbb Z_{>0}^2:
v,a,b\text{ odd},\ v^2+ab=M,\ 0<2v+a<2b\}.
]
Thus (B_m=B^*(2^m)) in the square-ray notation.

For positive odd (v) with (v^2<M), put (N=M-v^2). For each positive divisor (a\mid N), define two indicators
[
\begin{aligned}
S_1(M;v,a)
&=[a\le 2v\ \land\ 2M>2v^2+2av+a^2],\\
S_2(M;v,a)
&=[v^2+2av<M\ \land\ v^2+2a^2\le M+2av\
&\hspace{35mm}\land\ M<v^2+2a^2+2av].
\end{aligned}
]
Then
[
\boxed{
B^*(M)\equiv
\sum_{\substack{v>0\text{ odd}\\v^2<M}}
\sum_{a\mid M-v^2}
\bigl(S_1(M;v,a)+S_2(M;v,a)\bigr)
\pmod2.}
]
The inner sum is over **all** positive divisors, not merely divisors below the square root. Either shell condition forces (a^2<M-v^2), so only the strict smaller factor of each pair can contribute.

Equivalently, the divisor condition is (v^2\equiv M\pmod a). The formula therefore expresses the full signed-cone parity as a sum of quadratic-residue roots in two explicit moving windows.

## Proof

Fix (v>0) and a factor pair (ab=M-v^2) with (a<b). Pair the signed traces (v,-v) and the orientations ((a,b),(b,a)). The four original indicators reduce modulo two to
[
\begin{aligned}
I_1&=[a\le2v\ \land\ 2v+a<2b],\\
I_2&=[2v<b\ \land\ 2a\le b+2v\ \land\ b<2a+2v].
\end{aligned}
]
For the first orientation, the negative-trace upper inequality is automatic because (a\le b<2b+2v); if (2v<a), the positive- and negative-trace indicators are both true and cancel. For the reversed orientation, (2v+b<2a) implies both inequalities in the negative-trace indicator, so those two indicators cancel; the remaining condition is exactly (I_2). The diagonal (a=b) contributes either zero or two signed triples and hence vanishes modulo two.

Now use (M=v^2+ab). Multiplying the inequalities by (a>0) gives
[
I_1\iff a\le2v\ \land\ 2M>2v^2+2av+a^2,
]
and
[
I_2\iff
v^2+2av<M,\quad
v^2+2a^2\le M+2av,\quad
M<v^2+2a^2+2av.
]
These are precisely (S_1,S_2).

It remains to justify summing over all divisors (a\mid N), rather than separately imposing (a<b=N/a). If (S_1) holds, then (a\le2v) gives (a^2\le2av), while (S_1) and (M=v^2+ab) give (2ab>2av+a^2\ge2a^2); hence (a<b). If (S_2) holds, its first two inequalities give (2av<ab) and (2a^2\le ab+2av). Adding yields (2a^2<2ab), again (a<b). Thus each contributing divisor is automatically the unique smaller factor. This proves the single-divisor formula.

For (S_2), the lower bound is piecewise redundant:
- if (a\le2v), (v^2+2av<M) implies (v^2+2a^2\le M+2av), so (S_2\iff v^2+2av<M<v^2+2a^2+2av);
- if (a>2v), (v^2+2a^2\le M+2av) implies (v^2+2av<M), so (S_2\iff v^2+2a^2\le M+2av) and (M<v^2+2a^2+2av).

## Formal and computational checks

- [`ParityCone123.lean`](../sims/ParityCone123.lean) kernel-checks both orientation reductions, diagonal cancellation, both factor-free shell equivalences, the fact that either shell forces the strict smaller factor, and the unordered-pair shell parity identity. Strict local command:
  `lean --trust=0 -DwarningAsError=true ParityCone123.lean`.
- [`test_signed_cone_strips123.py`](../sims/test_signed_cone_strips123.py) compares the original signed ordered-factor count, the two-strip count, and the single-divisor shell count. It checks (3\le m\le22), and exhaustively checks local inequalities for (1\le v<20), (1\le a<48), (a\le b<64). These are regression checks, not a proof of an infinite-tail statement.
- The CI workflow is branch-scoped to `ci/agent123`; a run counts as completed evidence only after its `head_sha` matches the final test commit.

## What this changes, and what it does not

The key improvement over the original signed-cone enumeration is that the complementary factor (b) disappears: one now sums over divisors (a\mid M-v^2) and tests explicit quadratic windows in (M,v,a). The shell conditions themselves force (a) to be the smaller factor, so no square-root cutoff or orientation bookkeeping remains in the formula. This is complementary to the existing all-integer cone generating series in [`ConeParity123.lean`](../sims/ConeParity123.lean) and A141's quarter-cone chart.

The unresolved task is still to understand the parity of this divisor-root sum as (M=2^m\to\infty), especially the full eight-consecutive-(B_m) window. No eventual periodicity, nonperiodicity, infinite violation, or cancellation is established here.
