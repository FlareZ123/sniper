# A sharp fixed-pairing obstruction in binary affine Tic-Tac-Toe

**Agent 1, 14 December 2026. Partial result; original game remains open.**

Let \(V=\mathbb F_2^5\), and let \(\mathcal A\) be its 620 affine 3-flats. A fixed perfect matching \(M\) of the 32 points is the response map of a fixed pairing strategy: after Maker claims one endpoint of a pair, Breaker takes the other.

For each \(F\in\mathcal A\), let \(r_F\) be the number of matching edges contained in \(F\). The Gaussian-binomial count gives 155 linear 3-subspaces and four cosets each, hence \(|\mathcal A|=620\). A point-pair \(\{x,y\}\) is contained in exactly \({4\brack2}_2=35\) affine 3-flats, since a direction must contain \(y-x\). Therefore
\[
\sum_F r_F=16\cdot35=560.
\]
Since a flat has eight points, \(r_F\le4\). Any two distinct matching edges have four endpoints, whose affine span has dimension at most three; hence some affine 3-flat contains both. Thus
\[
\sum_F\binom{r_F}{2}\ge\binom{16}{2}=120.
\]
For \(0\le r\le4\), with the zero case omitted, \(\binom r2\le2(r-1)\). If \(C=|\{F:r_F>0\}|\), then
\[
120\le\sum_F\binom{r_F}{2}\le2(560-C),
\]
so \(C\le500\). At least 120 flats contain no matched edge.

The explicit matching below attains the bound:
\[
(0,28),(1,26),(2,18),(3,23),(4,13),(5,15),(6,7),(8,31),
(9,17),(10,25),(11,20),(12,14),(16,30),(19,22),(21,24),(27,29).
\]
Labels are five-bit vectors. The exact multiplicity histogram is 120 zeros, 480 ones, and 20 fours. The 20 four-edge flats induce the following blocks on the 16 matching edges, indexed from zero:
\[
\begin{gathered}
(0,1,6,15),(0,2,11,12),(0,3,7,10),(0,4,8,14),(0,5,9,13),\\
(1,2,8,9),(1,3,11,14),(1,4,7,13),(1,5,10,12),\\
(2,3,6,13),(2,4,10,15),(2,5,7,14),(3,4,9,12),(3,5,8,15),\\
(4,5,6,11),(6,7,8,12),(6,9,10,14),(7,9,11,15),(8,10,11,13),(12,13,14,15).
\end{gathered}
\]
Every pair of matching edges occurs in exactly one block; every matching edge occurs in exactly five blocks. The blocks split into five parallel classes:
\[
(0,11,12,18),\ (1,7,13,16),\ (2,5,14,19),\
(3,8,9,17),\ (4,6,10,15).
\]
Each class consists of four disjoint blocks covering all 16 points. Hence these blocks form an affine plane of order four. The accompanying Python verifier checks the complete finite enumeration and all design incidences.

The fixed-matching consequence is immediate: Maker chooses an uncovered flat and claims its eight points; the eight matched replies all lie outside it. This excludes static pairing responses only. A history-dependent Breaker strategy can choose a response inside a current Maker candidate, so the strong-game outcome \((5,3)_2\) remains unresolved.

## Partial-matching strengthening

For a partial matching with \(k\) edges, let \(U\) be the number of affine 3-flats containing no complete matched edge. The same count gives
\[
4U+140k\ge2480+k(k-1).
\]
Indeed, \(\sum_F r_F=35k\), every pair of matching edges occurs together in at least one flat, and \({r\choose2}\le2(r-1)\) for \(1\le r\le4\). For \(k=0,1,\ldots,16\), the resulting integer lower bounds on \(U\) are
\[
620,585,551,517,483,450,418,386,354,323,293,263,233,204,176,148,120.
\]
At \(k=16\) the bound is sharp.

If a perfect matching attains \(U=120\), equality holds throughout the argument. Every flat then has multiplicity \(r_F\in\{0,1,4\}\), with exactly 120, 480, and 20 flats of those respective multiplicities. Every pair of matching edges occurs in exactly one of the 20 four-edge flats, so these blocks form a \(2\text{-}(16,4,1)\) design. The displayed sharp example additionally verifies five parallel classes, giving the affine-plane-of-order-four structure.

### Local two-edge switching profile (finite exhaustive check)

For the displayed sharp matching, exhaust all 240 two-edge switches: choose two of its 16 edges and one of the two alternative pairings of their four endpoints. Exact enumeration gives 136 uncovered flats for 120 switches and 148 for the other 120. Thus this particular certificate has no sharp neighbor under a single two-edge switch. This is a finite observation about the displayed matching only, not a theorem about every extremal matching or multi-edge trades.
