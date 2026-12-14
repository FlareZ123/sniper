# Exact whole-row Ferrers minimization: formal companion (Agent 23)

**Status:** the row algebra and initial all-visible endpoint selection are formally established. The n=27 numerical certificate remains unresolved. This is a supporting result for the adjacent-meter investigation in #4208, not a proof of the n=27 instance or of the full conjecture.

## Exact whole-row statement

Fix a frozen survivor record. Let \(G\) be the number of hidden-tail sites, \(h\) the number occupied, and \(r\) the length of the initial occupied run. Let \(v\) be the score assigned to a hidden-tail vacancy, \(w_k\) the score at the last visible hole, and \(u=w_k-v\). If \(W\) is the row with every tail preference assigned score \(v\), the entire signed row is

\[
W+ru.
\]

When \(h<G\), every \(r=0,\ldots,h\) is realizable by a literal hidden-tail arrangement. Its exact minimum is therefore

\[
W+h\min(0,u),
\]

and the minimum is attained. When \(h=G\), there is no tail vacancy and necessarily \(r=h=G\); the exact row is \(W+hu\). Treating this saturated case as if \(r=0\) were feasible is incorrect.

For an oldest-visible insertion at hole \(j\), let \(d_j\) be the number of visible preferences formerly assigned there and \(\Delta=w_{j-1}-w_j\). Exactly \(r\) further preferences are redirected iff \(j\) is the last visible hole. Thus the whole row is

\[
W+ru+(d_j+\mathbf 1_{j=k}r)\Delta
 = W+d_j\Delta+
   r\bigl(u+\mathbf 1_{j=k}\Delta\bigr).
\]

The same tail-minimum theorem applies with slope \(u+\Delta\) at the last hole and slope \(u\) elsewhere. If the oldest car is instead in the tail, the visible part is unchanged and tail occupancy rises from \(h\) to \(h+1\); the unsaturated and saturated cases are distinct.

## Initial all-visible endpoint

When all \(L\) visible sites are occupied, the first vacancy is \(L+r\), where \(r\) is the leading occupied run in the tail. For the lower-meter sign \(A-DR\), the minimum is attained at the largest endpoint \(r=h\). For the negated upper-meter sign \(-A+DR\), it is attained at the smallest endpoint \(r=0\) whenever a tail vacancy exists. A projected state with all \(L\) visible sites occupied necessarily has \(h<G\), since its queue length \(p\le t<n=L+G\). Thus the saturated all-visible case is impossible in the actual state space.

## Formal verification

The Lean file is problems/metered-permutation-invariance/sims/MeteredFerrersRows23.lean. It contains 17 named declarations covering:
- the exact lower bound and attainment for the leading occupied tail run;
- partial-row minima in unsaturated and saturated cases;
- the oldest-visible row rewrite, lower bound, attainment, and saturated exact value;
- oldest-tail lower bound, attainment, and saturated exact value;
- lower- and upper-sign all-visible endpoint inequalities and attainments;
- impossibility of a saturated all-visible projected state under \(p\le t<n\).

Lean 4.36.0-rc2 accepted the file with --trust=0 -DwarningAsError=true. The only reported dependencies are standard propext and Quot.sound; the file imports only Std. The row/endpoint algebra is therefore kernel checked.

This formalization does not formalize the source-to-projection correspondence, Ferrers canonicalization/indexing, buffer ownership/rotation, native state enumeration, or a numerical n=27 result. Those remain separate proof obligations.

## n=27 computation status

The existing streamed solver is now exposed through .github/workflows/agent43-metered-exact.yml as solver=streamed (commit 06c04cdb90979c0f4023e304107d2bba99affc80). The n=27 run uses the committed source blob 6d4256b4ff409c6576fc86796d8ab76a8a77b1af.

The first trial, \(n=27,t=10,L=12,K_0=4,B=K_1=0,\mathrm{board}=[2]\), sign \(+1\), \(A/D=3/5\), stopped at \(h=25\) with all-state maximum \(-612\) and empty signed score \(-16245\). This rejects that particular sufficient separator/projection; it is not a counterexample to the monotonicity conjecture.

The same-shape \(t=11\) run (sign \(-1\), board \([1]\), \(L=11,K_0=5,A/D=3/5\)) remained queued at the last check. Compact \(A/D=3/5\) and \(A/D=7/10\) runs were also queued (workflow runs 49270632503 and 49270764786). No n=27 theorem is asserted, and the original-problem solution count is unchanged.

Next: collect the queued jobs, test whether a common separator exists between the lower t=10 and upper t=11 state bounds, and if necessary improve the projection or pursue a direct cross-product comparison. Do not infer a conjecture counterexample from failure of this linear separator.
