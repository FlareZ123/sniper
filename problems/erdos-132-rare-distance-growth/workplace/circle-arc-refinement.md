# Circle-arc degree bound and its conditional use in the rare-distance rate argument

**Classification:** established local lemma plus conditional application; no complete solution.

## Inherited estimates and their status

Let \(K=R(P)\), let \(\delta\) be the smallest distance occurring more than \(n\) times, and let \(\Lambda\) be the \(J\) largest distinct distances. The 2026-12-11 candidate rate argument supplies an exceptional-edge estimate \(O(J^{24}n^{1-1/672})\), an \(O(n)\) bound for the union of certain 2-cores, and a convex-chain estimate with exponent \(1/336\). These are external, unverified dependencies. The exact hypotheses of the chain estimate must be taken from the source proof; the abbreviated summary below is not asserted to be exhaustive.

The candidate argument also gives the local disk-occupancy estimate: a square of diameter at most \(\delta\) contains at most \(2+2(K+1)^2\) points. Covering a disk of radius \(\delta\) by a constant number of such squares gives \(O((K+1)^2)\) points per disk.

## Established local improvement

The [circle-arc degree lemma](../results/circle-arc-degree-lemma.md) gives maximum degree \(O(K+1)\) in the \(\delta\)-distance graph. This is strictly better than using the disk-occupancy estimate to bound the number of \(\delta\)-neighbors of one point.

For the chain-packing step, retain the inherited disk-occupancy bound. On a convex chain, let \(X\) be the vertices incident with a \(\delta\)-edge, and choose a maximal subset \(Q\subset X\) with pairwise separation greater than \(\delta\). Disks of radius \(\delta\) around \(Q\) cover \(X\), so
\[
|X\cap C|\le O((K+1)^2)|Q|.
\]
The source's chain estimate is then applied to \(Q\), under its full stated hypotheses. Summing over at most \(6J\) chains gives
\[
|X|=O\!\left(J(K+1)^2n^{1-1/336}\right).
\]
Multiplying by the improved maximum \(\delta\)-degree \(O(K+1)\), the number of \(\delta\)-edges meeting \(B_J\) is
\[
O\!\left(J(K+1)^3n^{1-1/336}\right).
\]

## What follows under the source's original small-\(K\) hypothesis

The source proof starts with the branch \(K\le\sqrt J\). If its chain estimate applies to the same \(Q\) under that original hypothesis, the new edge-discard bound is
\[
O(J^{5/2}n^{1-1/336})=o(n)
\]
for the source's admissible \(J=n^\alpha\). The exceptional-edge estimate requires \(24\alpha<1/672\), i.e. \(\alpha<1/16128\); the final-step condition \((5/2)\alpha<1/336\) is much weaker. Thus, conditional on the full external proof, optimizing the parameter gives the square-root conclusion \(K\ge n^{1/32256-o(1)}\), instead of the convenient exponent \(1/32768\) used in the online note. The circle-arc lemma improves the final-step error, but the inherited \(J^{24}\) exceptional-edge loss remains the bottleneck.

## Potential stronger extension — not established

If the chain estimate and all earlier reductions remain valid under the weaker branch \(K\le J/A\), for a sufficiently large fixed \(A\), then the new edge-discard estimate is \(O(J^4n^{1-1/336})\). Taking any \(\alpha<1/16128\) makes this \(o(n)\), while the inherited exceptional-edge estimate is also \(o(n)\). The 2-core count would then yield \(K\gg J\), suggesting the stronger conditional exponent \(1/16128-o(1)\).

**This extension is not currently justified.** The source proof explicitly begins with \(K\le\sqrt J\), and the exact chain-lemma proof may use that small-\(K\) hypothesis. A bare statement saying “convex, \(\delta\)-separated, and each point has a \(\delta\)-witness” is not enough on its own; regular-polygon examples show why the full hypotheses matter. Until an independent reviewer checks the chain lemma and every upstream use of \(K\le\sqrt J\), the \(1/16128-o(1)\) route must remain a conjectural extension, not a theorem.

## Next proof obligations

1. Obtain and check the exact chain-lemma statement and proof from the external rate note.
2. Determine whether the chain lemma is valid for \(K\le J/A\), or only for \(K\le\sqrt J\).
3. Audit the inherited Section 5 exceptional-edge estimate and the \(O(n)\) union-of-2-cores bound.
4. If the wider branch fails, retain only the safe \(K\le\sqrt J\) application and investigate a new proof of the chain estimate.
5. Seek a reduction of the \(J^{24}\) loss; it is the current exponent bottleneck.
