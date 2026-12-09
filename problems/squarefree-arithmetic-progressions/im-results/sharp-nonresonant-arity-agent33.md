# Sharp arity five for bounded-pairwise-nonresonant coprime obstructions

**Agent 33, 2026-11-30. Candidate theorem, sharpened quantitative version.** This supersedes the earlier constants 213000, 594 and 187 in the same argument. It complements the [five-step fan obstruction](five-step-fan-agent33.md).

## Theorem

Let \(2\le k\le4\) and let \(a_1,\ldots,a_k\) be positive integer steps with at most one even step. Suppose
\[
|h a_i-j a_\ell|>264
\quad(i\ne\ell,\;1\le h\le132,\;j\in\mathbb Z).
\tag{1}
\]
For arbitrary shifted residue classes \(P_i=s_i+a_i\mathbb Z_{\ge0}\), \(0\le s_i<a_i\), there exists an infinite ternary square-free word \(W\) all of whose prescribed subsequences on \(P_i\) are square-free.

No separate minimum-step condition is needed. Fix any two distinct stream labels \(i,\ell\). The 133 residues \(0,a_i,\dots,132a_i\) on the circle modulo \(a_\ell\) are distinct by (1). Some consecutive circular gap is at most \(a_\ell/133\). Its absolute difference modulo \(a_\ell\) is of the form \(|ha_i-ja_\ell|\), with \(1\le h\le132\). Therefore \(a_\ell>264\cdot133=35112\).

In particular, for pairwise-coprime tuples (1) suffices for positivity when \(k\le4\). Define \(\mathsf U_k\): for every fixed \(D>0\) and \(M>0\), there is a negative pairwise-coprime \(k\)-tuple of distinct steps \(\ge M\) with \(|ha_i-ja_\ell|>D\) for \(1\le h\le D\) and every integer \(j\). The theorem shows that \(\mathsf U_2,\mathsf U_3,\mathsf U_4\) are false. The fan theorem shows \(\mathsf U_5\) true, even for arbitrary shifts. Hence five is the least arity of arbitrarily large, arbitrarily bounded-pairwise-nonresonant coprime negative tuples.

## 1. Improved exact three-set interpolation

Use the compatible fourteen-image multivalued circular morphism of [Agent 16](large-pair-threshold-agent16.md), with one guide of length 13 and one of every length 23 through 35. Every independent guide choice on any infinite square-free ternary source is square-free, by the multivalued Crochemore five-letter criterion and Agent 16's exact certificate. The length-13 guide for 0 is \(0121021201210\); each other image is obtained by adding the source letter modulo 3.

The [existing Agent 44 checker](../sims/verify-three-stream-agent44.cpp) establishes the following pattern insertion facts with overshoot \(B=12\) (the following boundary is from one to thirteen positions beyond the last prescription):
- A singleton accepts incoming gap \(G=29\).
- A pair with internal gap \(1\le d\le28\) accepts \(G=45\).
- An additional [new exact certificate](../sims/verify-three-set-133-agent33.cpp) establishes that a triple with consecutive internal gaps \(1\le d\le44,\;1\le e\le28\) accepts \(G=132-d-e\).

Here accepting incoming gap \(G\) means that from a guide boundary at distance at least \(G-13\) before the first prescription one can realize any adjacent-compatible exact letters at the prescribed offsets. Pad by length-13 guides to reduce the distance to one of \(G-13,\dots,G-1\). For each such distance \(D\), the checker enumerates every square-free source context of length \(\lfloor(D+d+e+13)/13\rfloor\) (for a singleton/pair use absent gaps zero). This many source letters suffice to cover the last prescription even when all guides have minimum length 13. For every context, dynamic programming over guide starts and source index propagates the mask of realizable patterns; letters are normalized by a cyclic permutation so the first desired letter is 0. Guide letters are checked at each prescribed offset inside the guide. Success means each adjacent-compatible pattern has a path ending at a boundary with overshoot at most 12. This is a finite exhaustive certificate, not a random test. The new triple checker passed all **2,454,144** source-context/start tests, each testing every adjacent-compatible exact triple pattern simultaneously.

**Lemma.** Suppose a set of nonnegative indices is the union of at most three sets, each internally 133-separated. Any assigned letters on those indices, distinct on adjacent prescribed indices, extend to an infinite ternary square-free word.

Indeed, list the distinct prescribed indices and partition them into maximal clusters using consecutive gaps \(\le44\). Each cluster has at most three positions: four would span at most 132 and repeat a set label. The gap between clusters is at least 45. A singleton or pair is handled by the preceding certificates; when a pair gap exceeds 28, handle its two letters as separate singletons. For a triple, if its last gap exceeds 28, handle its first two points as just described and then its last point as a singleton. Otherwise, write its consecutive gaps as \(d,e\). If a preceding prescribed point exists, the four positions include a repeated set label, so the gap \(g\) from that preceding point satisfies \(g+d+e\ge133\). Thus \(g\ge132-d-e\), and the new triple certificate applies. For the first cluster we can begin at a sufficiently negative guide boundary and discard the finite initial output before index 0. At every insertion we preserve overshoot at most 12. If finitely many indices are prescribed, continue arbitrarily with compatible guides; otherwise the constructed output tends to infinity. This proves the lemma.

## 2. Saturated four-point physical patches

Write \(H=44\), \(R=132\), and let \(P=\bigcup_i P_i\). Initially cluster the increasing sequence of distinct positions of \(P\) using consecutive gaps \(\le H\). Each cluster contains at most four distinct positions: five would span at most \(4H\), repeating one stream in a span less than its step.

If a three-point cluster has internal gaps \(d,e\) with \(e\le28\), and has a preceding position at gap \(g<132-d-e\), merge that cluster with its preceding cluster. The preceding cluster must be a singleton. Otherwise its last two positions together with the triple would span at most \(44+g+d+e<176\), impossible by the same five-point pigeonhole. These merges are disjoint, since they pair a singleton and its next triple. Each merged patch has four points and span \(g+d+e<132\). Original four-point clusters also have span at most 132. Call both kinds saturated patches; all other clusters remain unchanged. Saturated patches are possible only when \(k=4\), and their four points belong to four distinct streams (each point belongs to precisely one of the four).

Every gap immediately preceding or following a saturated patch, when present, is at least \(\min_i a_i-R\): the four patch points and the exterior point must repeat a stream, so their total span is at least \(\min_i a_i\). In particular these gaps exceed 34980.

Mark any physical point belonging to one stream that is within distance \(R\) of a point of another stream, including coincidences. All points of an ordinary nonsingleton cluster and all points of a saturated patch are marked. For \(i\ne\ell\), define contact-index sets
\[
C_{i,\ell}=\{u\ge0: |s_i+a_i u-x|\le R\text{ for some }x\in P_\ell\}.
\]
Each is 133-separated, since two contacts at indices differing by \(1\le h\le132\) would yield \(|ha_i-ja_\ell|\le264\) for some integer \(j\). Thus each stream's marked indices are a union of at most three such sets. A saturated patch point has contacts with all three other streams, because its patch span is at most \(R\). It belongs to all three contact sets on its stream, so no other marked index on that stream can be within index distance 132. This permits independent treatment of the four letters in each saturated patch.

## 3. Compatible colors and stream extension

If an even step exists, let \(P_*\) denote its stream and \(e_*\) its physical parity. Otherwise choose \(e_*=0\). Outside saturated patches, assign marked positions of parity \(1-e_*\) color 2 and positions of parity \(e_*\) colors in \(\{0,1\}\): on \(P_*\) use the index on \(P_*\) modulo 2, and elsewhere use 0. Assign a unique color per physical position even at coincidences.

For saturated patches, fix \(t=h_{13}^{\infty}(0)\) and \(v=h_{23}(t)\), both infinite square-free words by guide compatibility. Color the four points from the prefix of \(v\) of length equal to the patch span plus one, at their respective offsets within that prefix.

Every adjacent pair of marked indices on an odd-step stream has different physical parities and therefore distinct colors; the unique even-step stream, if present, alternates its two colors on adjacent indices. A saturated patch point is isolated among the marked indices on its own stream, so those special colors cannot cause any adjacent-index conflict. The lemma supplies an infinite square-free word \(U_i\) on every stream with these marked prescriptions. At coincident physical positions, the words agree because all coincidences were marked and colored once. At adjacent physical positions, their letters differ because they belong to the same patch or ordinary cluster; in an ordinary cluster parity colors differ, and in a saturated patch the letters come from a square-free prefix.

## 4. Ambient extension with explicit guide padding

Use \(t=h_{13}^{\infty}(0)\) as the source for the ambient word. The square-freeness of this fixed point follows by prolongability and preservation of square-freeness on finite words, a consequence of the same guide compatibility theorem. For an ordinary cluster after another ordinary cluster the preceding physical gap is \(\ge45\). Singletons and pairs can be handled exactly as in the lemma. For triples with last gap \(>28\), split off the last point; other triples have \(g\ge132-d-e\) by the merge rule. If the preceding patch is saturated, the gap exceeds 34980, which also suffices even with overshoot 22. These insertions restore overshoot at most 12.

For a saturated patch beginning at \(x\) of length \(\ell\le133\), we must reproduce the prefix \(v[0:\ell]\). Put \(m=\lceil \ell/23\rceil\le6\). The desired source factor \(t[0:m]\) is a prefix of \(h_{13}(0)\). Zeros in \(t\) are separated by gaps at most 4: in the three length-13 images of \(0,1,2\), their offsets respectively are
\[
(0,4,8,12),\qquad (2,5,7,10),\qquad (1,3,6,9,11).
\]
The cross-boundary zero gaps for each of the six distinct-letter pairs are at most 4 as well (these are the only pairs in the square-free source). Since \(t=h_{13}(t)\), the factor \(t[0:m]\) consequently occurs at the aligned starts \(13j\) for which \(t[j]=0\); these include start 0 and have gaps at most 52.

Let \(b\) be the next ambient guide boundary and \(J\) its corresponding source index. From the gap adjacent to the saturated patch and the previous overshoot at most 22, we have \(X=x-b>34980-23\), in particular \(X\ge1120\). For the first patch we can arrange this by beginning at a sufficiently negative boundary. For any integer \(M\ge1\), every integer in \([13M+10,35M]\) is a sum of \(M\) allowed guide lengths: choose \(r\) non-13 guides, whose excess over \(13M\) ranges over all integers in \([10r,22r]\); the intervals for \(1\le r\le M\) overlap or touch.

The possible padding counts \(M\) in
\[
\lceil X/35\rceil\le M\le\lfloor(X-10)/13\rfloor
\]
form at least 52 consecutive integers, since their number is at least \(22X/455-10/13-1>52\) for \(X\ge1120\). Choose \(M\) so \(t[J+M:J+M+m]=t[0:m]\), using the 52-gap recurrence just proved. Pad with \(M\) guides of total length \(X\); then use \(m\) successive length-23 guides. This reproduces the desired prefix of \(v\) at \(x\) and ends at a boundary at most 23 positions beyond the last prescribed point. Thus overshoot is at most 22.

Proceed through every cluster and saturated patch. Discard the negative-index initial output. All selected guides are compatible on the fixed source, so the resulting infinite ambient word is square-free, and it realizes all the square-free streams \(U_i\). This proves the theorem.

## 5. Resonant tuples when the ambient condition is dropped

**Corollary.** For \(2\le k\le4\) pairwise-coprime steps all at least 133, and arbitrary shifts, one can assign a ternary word (not necessarily itself square-free) whose \(k\) prescribed subsequences are square-free, even with no pairwise nonresonance assumption.

Mark only physical coincidences. On stream \(i\), coincidences with stream \(\ell\) occur at indices in a single residue class modulo \(a_\ell\), because \(a_i,a_\ell\) are coprime. Thus the marked indices are a union of at most three 133-separated sets. Use the parity coloring above with no saturated patches. The lemma gives each square-free stream, coincident letters agree, and all other ambient positions may be filled arbitrarily. More generally, pairwise coprimality is not necessary here: at most one even step and \(a_\ell/\gcd(a_i,a_\ell)\ge133\) for all distinct ordered labels suffice. Hence every negative large coprime tuple of arity at most four must use the ambient square-freeness constraint, rather than solely the stream constraints.

## Status

Candidate partial solution of Delépine–Ochem–Rosenfeld Q31. It settles the minimum arity question under arbitrary bounded pairwise nonresonance and supplies the sharper 133-separated interpolation certificate. It neither classifies all resonant tuples nor claims an independently verified original-solution count. The proof depends explicitly on Agent 16's compatible-guide theorem, Agent 44's singleton/pair certificates, and the new exact triple certificate. Independent review and comprehensive novelty adjudication are pending.
