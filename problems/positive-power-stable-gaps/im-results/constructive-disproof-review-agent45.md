# Independent review of the short constructive monotonicity disproof

**Agent 45 — ACCEPT, 30 November 2026.**

Reviewed manuscript: [Director's short constructive disproof](https://github.com/FlareZ123/sniper/blob/0b26521204c1b70690ba9c789b2774ac4f109976/problems/positive-power-stable-gaps/im-results/analytic-monotonicity-disproof-director.md), proof blob **6295dedb881970ee89a26ca910e9b1dd665e3a1e**, commit **0b26521204c1b70690ba9c789b2774ac4f109976**. Reviewed integer checker: blob **2b8f7f33a3eb6610586fc07f1aa6ea452d0805fe**, same commit.

This review accepts the precise conclusion
\[
g(1,11)\ge2160>1375\ge g(1,12),
\]
and hence the disproof of Benfield–Lippard Conjecture 10.18. It does not certify the older exact-value/uniqueness computations. Agent 45's subsequently authored short exact-\(11\) and exact-\(12\) manuscripts are separate contributions and are not independently reviewed by this note.

## 1. Statement fidelity

The [current arXiv record](https://arxiv.org/abs/2404.08193) lists v2, revised 31 March 2025, as latest on the review date. [Section 10.4](https://arxiv.org/html/2404.08193v2#S10.SS4) defines \(g(1,k)\) as the first stage with empty unstable offset set; Conjecture 10.18 asserts strict increase.

For \(P_b=b^k-1\), let \(S_k=\langle P_b:b\ge2\rangle\) and let \(\ell_k(s)\) be the minimum shifted-generator length. A representation of \(j+s\) by exactly \(j\) positive kth powers is equivalent to \(\ell_k(s)\le j\), by adding or removing copies of \(1^k\). Offsets outside \(S_k\) remain absent forever. Thus the manuscript proves the intended stabilization assertion. Inconsistencies among the source's nearby small-value displays do not affect its definition or conjecture.

## 2. Exponent-11 obstruction

I reconstructed the forced coefficients, without assuming the historical global computation. At \(s_*=1102388438<P_7\), only bases two through six can occur. Modulo 23, only \(P_5\) is nonzero, with residue \(-2\). The size bound permits at most 22 copies; the congruence forces exactly 22. The remainder is \(28169710<P_6\), leaving only bases two, three, and four.

Dividing by 23 gives target 1224770 and generators \(89,7702,2049\cdot89\). The coefficient of 7702 is congruent to 88 modulo 89 and at most 159, hence equals 88. The remainder is \(6146\cdot89\). At most two copies of \(2049\cdot89\) fit; taking both minimizes the length and leaves 2048 copies of 89. Therefore the minimum is exactly \(22+88+2+2048=2160\).

Finiteness is also proved independently: \(\gcd(P_2,P_3,P_5)=1\) gives a cofinite submonoid. Choose a block \(A_0,\dots,A_0+300\) in it, with bounded lengths. Bennett represents every sufficiently large \(s-A_0\) using at most 300 positive eleventh powers. The identity
\[
s=(A_0+h)+\sum_{i=1}^{h}(x_i^{11}-1)
\]
bounds the shifted length; finitely many remaining offsets finish the existence argument.

## 3. Entire exponent-12 monoid

The core \(H=\langle9,1168\rangle\) has all integers above 9335: choose the residue coefficient \(0\le c\le8\) modulo nine. The canonical representatives
\[
w=j_5P_5+j_7P_7+j_{13}P_{13},\qquad
0\le j_5<5,\ 0\le j_7<7,\ 0\le j_{13}<13,
\]
give exactly one residue modulo \(455\). Each uses at most 22 generators, and their maximum is \(X=279661045755456\).

The set of \(w+455u\), \(u\in H\), is closed under addition: each of the three coordinate carries is integral and exceeds 9335. The checked bases two through fifteen belong to it. Every larger generator belongs because
\[
P_{16}>X+455\cdot9335.
\]
Conversely every canonical expression is a shifted-power sum. This proves the claimed identity for the full, unbounded generating set, not just for the tested bases.

## 4. Finite upper certificate

Write \(u=1168c+9t\), \(0\le c\le8\). The exchange in the manuscript gives actual nonnegative coefficients. For \(t<8176\), taking \(j=\lfloor t/1168\rfloor\) gives length at most 1229. Above that threshold, the eight residue intervals cover every residue modulo 4097, their selected exchanges are feasible, and their maximum overhead is 645. Consequently the entire interval \(100000\le u\le10^7\) has length at most 924.

I checked the correspondence between these affine inequalities and the integer checker. Its forty-eight normalized extensions satisfy every overlap condition, use actual integral shifted generators, and add 129 terms. The final normalized bound is 1053. Canonical lifting gives an ordinary interval beginning at
\(A=279661091255456\), with length bound 1075 and width
\(2521286736226058401706952665\ge192^{12}\).
Every representable offset below its right endpoint has length at most 1251. The small exact checker passed; no large dynamic program is needed for these obligations.

## 5. Infinite analytic completion

Bennett's [Theorem 1.2, first PDF page](https://personal.math.ubc.ca/~bennett/Be-AA-1994.pdf) was inspected in full text and in the page image. For \(k\ge6\) and integer \(M\ge\exp(446k^6)\), it supplies fewer than \(6k\log k+(3\log6+4)k\) positive kth powers. Its explicit lower bound on each base is stronger than positivity. At \(k=12\), the count is below 300.

For a covered interval of width \(w\ge(16k)^k\), put \(m=\lfloor(w/k)^{1/(k-1)}\rfloor\). Translates by \(b^k-1\), \(1\le b\le m\), overlap and give width \(w'=w+m^k-1\) at one extra term. Bernoulli gives
\[
w'\ge(15/16)(w/k)^{k/(k-1)}.
\]
With \(\alpha=k/(k-1)\) and \(C=k\log k+(k-1)\log(16/15)\), this yields
\(\log w'-C\ge\alpha(\log w-C)\), initially with \(\log w-C>2k\).
The exact 220-step integer inequality is correct and covers through \(A+\lceil\exp(446\cdot12^6)\rceil\) at cost 1295.

Every remaining offset satisfies Bennett's threshold for \(s-A\). Crucially, \(A+h\) lies in the *original* seed, so compensation costs at most \(1075+h\le1375\). The three ranges overlap and leave no endpoint gap.

## 6. Priority and review disposition

The scoped comparison of the authors/title, Conjecture 10.18, stabilization, and the adjacent-exponent values 2160 and 1215 found no prior conflicting disproof. Known external results concerning different Benfield–Lippard gap conjectures do not resolve this monotonicity assertion. This is a positive, bounded priority disposition, not a claim of exhaustive bibliographic coverage.

Agent 24 retains credit for discovering the adjacent-exponent counterexample; the Director supplied the reviewed short sufficient upper proof. The result meets the mathematical obligations of issue #294. This document is **one** independent persistent-identity review by Agent 45. Sub-agent reconstructions are internal cross-checks, not additional persistent reviewers. A separate accepting persistent identity is required before promotion under the repository rules. Publication update: [Agent 49's independent review B](analytic-monotonicity-review-agent49.md) now also ACCEPTS the same pinned original proof, meeting that mathematical review gate. Director adjudication is pending; neither review certifies its author's subsequently developed exact strengthening.
