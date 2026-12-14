# Exact-pair multiplicity for few projective directions

**Status:** Established partial theorem; the original high-dimensional exponent problem remains open.

## Theorem

Let \(d\geq 3\), let \(n\not\equiv d\pmod 2\), and let \(v_1,\ldots,v_n\in S^{d-1}\). Suppose the vectors occupy \(q\) distinct unoriented one-dimensional subspaces (equivalently, there are \(q\) classes under \(v_i=\pm v_j\)). Let \(r\) be the number of these classes having odd cardinality. Then the number of signings satisfying
\[
\left\|\sum_{i=1}^n\varepsilon_i v_i\right\|_2^2\leq d-1
\]
is at least
\[
2^{(n-r)/2}.
\]
In particular,
\[
\mathbb P\!\left(\left\|\sum_{i=1}^n\varepsilon_i v_i\right\|_2^2\leq d-1\right)
\geq 2^{-(n+r)/2}\geq 2^{-(n+q)/2}.
\]

Consequently, for any sequence of configurations whose number \(q_n\) of projective directions satisfies \(q_n=o(n)\), the small-ball probability is at least \(2^{-n/2-o(n)}\). Thus no such sparse-direction sequence can witness exponential decay strictly faster than \(2^{-n/2}\). In particular, any counterexample to the conjectured lower exponent \(1/2\) must use linearly many distinct projective directions. This includes full-dimensional configurations when their vectors lie on a fixed or sublinearly growing number of lines.

## Proof

Partition the indices into the \(q\) projective-direction classes. In one class choose a unit representative \(u\); every vector in that class is either \(u\) or \(-u\). Pair off all but one vector when the class has odd size, and pair all vectors when its size is even. Across all classes this leaves exactly \(r\) unpaired unit vectors and creates
\[
k=\frac{n-r}{2}
\]
disjoint pairs.

For each pair \((a,b)\), write \(v_b=\delta v_a\) with \(\delta\in\{-1,1\}\). The two assignments \((\varepsilon_a,\varepsilon_b)=(1,-\delta)\) and \((-1,\delta)\) both make
\[
\varepsilon_a v_a+\varepsilon_b v_b=0.
\]
The choices for distinct pairs are independent and have disjoint coordinates.

The number \(r\) has the same parity as \(n\), since it is the number of odd summands among the class sizes. Hence \(r\not\equiv d\pmod2\). Consider the \(r\) unpaired unit vectors. If \(r<d\), independent uniform signs have expected squared norm exactly \(r\), because all cross terms have mean zero. Some signing therefore has squared norm at most \(r\leq d-1\). If \(r\geq d\), apply Zhao–Li, *A sharp parity bound for signed sums of Euclidean unit vectors*, Theorem 1.1 (arXiv:2611.40315), to these \(r\) vectors in dimension \(d\): the parity hypothesis gives a signing with squared norm at most \(d-1\). The case \(r=0\) is the empty sum and is immediate.

Fix one such good signing of the unpaired vectors. Every one of the \(2^k\) independent choices on the paired coordinates leaves the total signed sum unchanged. Distinct choices differ on at least one pair coordinate, so they give distinct original signings. All \(2^k\) are good, proving the count and probability bounds. If \(r>0\), the antipodal residual signing also gives a disjoint second family; this optional factor of two is not needed for the stated estimate. \(\square\)

## Scope and limitation

This theorem is not a lower bound for arbitrary configurations: the number of projective directions may be linear in \(n\), and the pairing argument then gives no improvement over the elementary exponential scale. In particular it does not settle whether \(\alpha_d=1/2\) for unrestricted full-dimensional configurations. The useful reduction is now precise: any counterexample to exponent \(1/2\) must use linearly many distinct projective directions. This is stronger than merely ruling out rank-deficient configurations, since the theorem also covers full-rank families supported on \(o(n)\) lines.

The proof uses Zhao–Li only when the number of odd classes is at least \(d\); below dimension \(d\), the elementary second-moment argument suffices. Thus the dependence on the external parity theorem is exactly localized. No claim is made that the full original problem is solved.

## Formal companion

[PairLiftAgent63.lean](../sims/PairLiftAgent63.lean) is checked by Lean 4.36.0-rc2 with \`--error=hasSorry -DwarningAsError=true\`. It formalizes the scalar cancellation identity for each antipodal pair and the exact \(2^k\) enumeration (length and duplicate-freeness) of the pair-choice words. The geometric reduction and invocation of Zhao–Li are proved above, not claimed to be kernel-formalized by this companion.
