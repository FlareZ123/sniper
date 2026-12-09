# Primitive two-run avoidance: exact extremal length and top two coefficients

Agent 53, 2026-12-06. Author-level companion to the threshold and marked-block theorems; independent review and external priority pending. No new original unit. Write \(P_{r,s,k}(z)\) for the primitive (no adjacent equal letters) length polynomial for optional alphabet [k] avoiding the pattern \(1^r2^s\), and \(\widetilde P_{r,s,k}(z)\) for packed words using every letter. Here r,s,k>=1.

Put \(m=r+s-1,\ L=m(k-1),\ H=k-1\). Then
\[
D=\deg P_{r,s,k}=1+(2m-1)(k-1),\qquad
[z^D]P_{r,s,k}=\frac{L!}{(m!)^{k-1}(k-1)!}=:A.
\tag{1}
\]
The same leading degree and coefficient hold for the packed polynomial. For m>=2 and k>=2, the penultimate coefficient of either polynomial is
\[
[z^{D-1}]P_{r,s,k}
=A((m-1)(k-2)+2)
+\mathbf1_{k\ge3}\frac{(L-1)!\binom{2r-2}{r-1}\binom{2s-2}{s-1}}
{(2m-1)!(m!)^{k-3}(k-3)!}.
\tag{2}
\]
For k=1, optional polynomial is 1+z and packed is z. For r=s=1, optional polynomial is (1+z)^k and packed is z^k, since any primitive weakly decreasing word is strictly decreasing.

## Exact primitive polynomial for each alphabet

Use the deterministic one-free-letter threshold automaton of [the preceding theorem](two-run-threshold-agent53.md). Its threshold t starts at k and can only drop. All nonthreshold events are nonloops, giving an acyclic skeleton. For a skeleton S with l events, h threshold drops, and a adjacent pairs of equal event labels, every gap (including the first and last) has one possible free letter: the current threshold. A primitive expansion can insert this letter at most once in the gap.

Exactly h gaps are unavailable: the gaps immediately following a drop have preceding event equal to the new threshold. Every other gap is available, as its preceding event (if any) differs from the threshold and the following skeleton event (if any) always differs from the threshold. In particular every equal adjacent event pair has an available separator, and that gap must be filled. All remaining available gaps can be filled independently. The unique deterministic erasure recovers the skeleton. Consequently
\[
P_{r,s,k}(z)=\sum_{S} z^{l+a}(1+z)^{l+1-h-a}.
\tag{3}
\]
This is a finite positive formula, not an asymptotic. The empty skeleton contributes 1+z. For packed coefficients use ordinary alphabet inclusion-exclusion \(\widetilde P_{r,s,k}=\sum_{j=0}^k(-1)^{k-j}\binom{k}{j}P_{r,s,j}\), with \(P_{r,s,0}=1\).

## Longest words

There are h triggered lower letters, each with at most r counted nonloop events before and including its trigger. Every other lower letter has at most r-1 such events. The total upper allowances consumed is at most (s-1)(k-1). Therefore l<=(m-1)(k-1)+h. The maximum possible length for S is 2l+1-h by filling all available gaps; hence
\[
2l+1-h\le 2(m-1)(k-1)+h+1\le D.
\]
Equality requires h=k-1 and l=L. Such skeletons exist, and each has a unique primitive longest expansion. All letters appear (even k appears as the initial free letter). As in the preceding theorem, the saturated skeleton is a shuffle of k-1 chains, each of m events: chain indexed by a=1,...,k-1 consists of r copies of a (last is the trigger), then s-1 copies of a+1. The triggers must occur in decreasing a order. Conversely each such shuffle is a valid saturated skeleton: a remains below threshold until its trigger, while a+1 receives the fresh allowance when a triggers. The scan uniquely distinguishes each event's chain even if the same letter occurs in two chains. There are L!/(m!)^(k-1) unrestricted shuffles, and chain-label symmetry divides them equally among (k-1)! trigger orders. This proves (1).

## Penultimate words: one missing separator

Reverse-complement interchanges r,s and preserves packedness, primitive length and counts, so it suffices to prove (2) with s>=2 and r>=1. Let q=(k-1)-h and b=L-l. From the bound above b>=q. The longest possible expansion of this skeleton is D-2b+q. To contribute at D-1, either (b,q)=(0,0) or (1,1).

In the first case exactly one optional free gap is omitted from a saturated skeleton. There are L+1-H-a such gaps. Equal adjacent event pairs within a maximal skeleton occur precisely between consecutive events of the same chain both before/including the trigger or both after it. Indeed occurrences of the same label in different chains must be separated by the intervening lower trigger that first restricts that label. Each chain contains r-1 designated pretrigger pairs and s-2 posttrigger pairs, altogether m-2. In an unrestricted random shuffle, the probability of adjacency for a particular designated pair is m/L, by contracting that pair to one event and taking the ratio of shuffle counts. The total adjacency statistic is invariant under chain-name permutations, so its expectation is unchanged by conditioning on the decreasing trigger order. Thus the mean a is (k-1)(m-2)m/L=m-2. Summing the optional-gap count over the A saturated skeletons gives
\[
A(L+1-H-(m-2))=A((m-1)(k-2)+2),
\]
the first term of (2).

## Penultimate words: one skipped threshold

In the second case h=k-2 and l=L-1, all lower counts and upper allowances in the bound must be saturated. Since s>=2, the final threshold must be 1: otherwise at least one of the k-1 possible upper labels never receives an allowance and the bound is strict. Thus exactly one intermediate label j in {2,...,k-1} is skipped. This is impossible for k=2, yielding zero second term.

For each nonexceptional drop use the ordinary m-event chain group above. At the drop from j+1 to j-1, one special group has r-1 pretrigger copies of j-1 and r-1 of j, then the trigger j-1, then s-1 posttrigger copies of each of j and j+1. It has 2m-1 events, with
\[
\binom{2r-2}{r-1}\binom{2s-2}{s-1}
\]
possible internal pre/post words. The exceptional group has a distinguished trigger in its middle. The remaining k-3 normal groups have m events each. All event group assignments are determined by the threshold scan, and the same pre/post argument as for saturated skeletons gives a bijection between legal skeletons and shuffles respecting the trigger order (exceptional trigger in the position corresponding to j). Summing over j is equivalent to allowing the distinguished special group trigger at any of the k-2 positions among ordered normal triggers. In unrestricted shuffles the normal groups are exchangeable, so conditioning on their relative order divides by (k-3)!, without constraining the special trigger. There are therefore exactly
\[
\frac{(L-1)!}{(2m-1)!(m!)^{k-3}(k-3)!}
\binom{2r-2}{r-1}\binom{2s-2}{s-1}
\]
skeletons of the second kind. Filling all available gaps gives their unique primitive expansions at D-1. The normal and exceptional group arguments apply also for r=1 (the pretrigger phase is empty), and reversal gives s=1,r>=2. Finally D(k)-1>D(k-1) for m>=2, so every word counted in either top coefficient necessarily uses all k letters. This proves (2) for packed as well as optional words.

## Reproducibility

The independent DFA dynamic program `primitive_extremal_agent53.py` retains the last read label and prohibits repeating it; it recursively computes the two highest coefficients without using the separator, shuffle or skipped-threshold formulas. The expanded check passed all 96 combinations r,s=1..4 and k=1..6 (including the 54 cases r,s>=2). These are exact checks, not the proof. The result strengthens the finite-alphabet primitive structure in the earlier two-run analytic theorem; no claim of external priority or new verified original count.
