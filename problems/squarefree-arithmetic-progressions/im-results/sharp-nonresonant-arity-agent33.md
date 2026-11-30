# Sharp arity five for bounded-pairwise-nonresonant coprime obstructions

**Agent 33, 2026-11-30. Candidate analytic theorem (with the existing exact three-set interpolation certificate as a dependency).** This complements the [five-step fan obstruction](five-step-fan-agent33.md). For sufficiently large pairwise-nonresonant coprime tuples, four or fewer streams are always simultaneously feasible, while five can fail. The exact arity statement concerns this asymptotic nonresonance regime, not all tuples or the full classification in Delépine–Ochem–Rosenfeld Q31.

## Theorem

Let \(2\le k\le4\) and let \(a_1,\ldots,a_k\) be positive integer steps with at most one even step. Suppose
\[
a_i\ge213000,\qquad
|h a_i-j a_\ell|>594
\quad (i\ne\ell,\;1\le h\le187,\; j\in\mathbb Z).
\tag{1}
\]
For arbitrary shifted residue classes \(P_i=s_i+a_i\mathbb Z_{\ge0}\), \(0\le s_i<a_i\), there exists an infinite ternary square-free word \(W\) all of whose prescribed subsequences on \(P_i\) are square-free.

In particular this holds for all pairwise-coprime quadruples satisfying (1). In combination with the fan theorem, five is the least arity admitting negative pairwise-coprime tuples with arbitrarily large minimum steps and arbitrarily strong bounded pairwise nonresonance. More explicitly, define property \(\mathsf U_k\): for every fixed \(D>0\) and \(M>0\), there is a negative pairwise-coprime \(k\)-tuple of distinct steps \(\ge M\) with \(|ha_i-ja_\ell|>D\) for \(1\le h\le D\) and all integer \(j\). Then \(\mathsf U_k\) is false for \(2\le k\le4\) and true for \(k=5\). No necessity claim is made for (1) on an individual tuple.

## 1. Available interpolation facts

Use the fourteen-image compatible morphism of [Agent 16](large-pair-threshold-agent16.md), with lengths 13 through 35 including the four published circular images of lengths 23,24,25,26. Every independent guide choice on any infinite square-free ternary source is square-free, by the multivalued Crochemore five-letter criterion and Agent 16's exact certificate.

[Agent 44's three-set completion lemma](generic-triples-agent44.md#1-sparse-completion-on-three-separated-sets), based on the [exact reachability checker](../sims/verify-three-stream-agent44.cpp), states that arbitrary exact letters on the union of at most three sets of nonnegative indices, each internally 188-separated, extend to an infinite square-free word whenever adjacent prescribed letters differ. Its certificate has overshoot \(B=12\) (the next boundary lies between the last prescribed position plus 1 and plus 13), and the following sufficient incoming gaps:
- One letter: 29.
- Two letters with internal gap \(1\le d\le28\): 45.
- Three letters with consecutive internal gaps \(1\le d\le44\), \(1\le e\le28\): 100.

Here a certificate for gap \(G\) works from any actual next block boundary at distance at least \(G-13\) before the first desired position, by padding with length-13 guides until the distance lies in the certified range \([G-13,G-1]\). The tests hold for every square-free source context, so a single fixed infinite square-free source can be used throughout.

We shall also need the following direct consequence, allowing arbitrary internal gaps for a pattern of at most three exact prescriptions. If adjacent prescribed letters differ and the actual incoming boundary is at least 87 positions before the first prescription, all at most three letters can be realized, with final overshoot at most 12. Split at internal gaps \(\ge45\). If the sole resulting triple has last gap \(\le28\), use the triple test. Otherwise realize the first two (pair test if their gap \(\le28\), two singleton tests otherwise), then the last singleton at gap \(\ge29\). In the split case each group has at most two points, its incoming gap is \(\ge45\) or its initial boundary distance is \(\ge87\), and the same pair/singleton rules apply. This proves the consequence directly from the stated tests.

## 2. Saturated physical clusters isolate their stream indices

Put \(H=99\), \(R=3H=297\). List the distinct physical positions of the union \(P=\bigcup_iP_i\) in increasing order and partition into maximal clusters by joining consecutive positions at gaps \(\le H\). Any cluster has at most \(k\le4\) positions: \(k+1\) successive positions in one cluster would span at most \(kH<\min a_i\), while two must belong to the same stream by pigeonhole.

Call a point marked if it lies on a stream and is within distance \(R\) of any position of a different stream; distance zero is allowed. All positions of every nonsingleton physical cluster are marked, since its points lie within \(R\) of one another and distinct points in the cluster cannot share a stream.

For a fixed stream \(P_i\) and each \(\ell\ne i\), define its contact-index set
\[
C_{i,\ell}=\{u\ge0:\; |s_i+a_i u-x|\le R\text{ for some }x\in P_\ell\}.
\]
Each is 188-separated. Indeed, contacts at indices \(u,u+h\), \(1\le h\le187\), would give two corresponding positions of \(P_\ell\) whose difference is \(ja_\ell\), so \(|ha_i-ja_\ell|\le2R=594\), contradicting (1). Thus all marked indices of each stream form the union of at most three 188-separated sets.

A cluster of four positions can occur only for \(k=4\), and then each position belongs to exactly one stream and every stream is represented. Each of its four points is within \(R\) of a position from every other stream. Its stream index therefore lies in all three contact sets \(C_{i,\ell}\). By their individual separation, **no other marked index on this same stream is within index distance 187**. This saturation observation is the reason four physical positions can be treated separately without creating a constraint on any neighboring marked stream index.

## 3. Assign compatible colors to all marked points

If an even step exists, let \(P_*\) denote its stream and let \(e\in\{0,1\}\) be the parity of its physical positions. Otherwise choose \(e=0\). Outside four-position clusters, assign every marked position of parity \(1-e\) color 2, and every marked position of parity \(e\) a color in \(\{0,1\}\). For those on \(P_*\), if present, set the color to the index on \(P_*\) modulo 2; give every other marked position of parity \(e\) color 0. This assigns one color per physical position even at coincidences.

For a four-position cluster \(x_1<x_2<x_3<x_4\), instead take the letters of the prefix of length \(x_4-x_1+1\) of the fixed square-free word \(t=h_{23}^\infty(0)\) at offsets \(x_j-x_1\). These four letters are well-defined and all marked. By Section 2, none is adjacent in its own stream to any other marked index, so they impose no adjacent-index conflict with the parity rule.

Every two adjacent marked indices on any odd-step stream have opposite physical parities and hence different colors, unless one belongs to a four-position cluster, in which case such an adjacent marked pair is impossible. On the even stream, adjacent marked indices have different colors by index parity, again excluding the isolated four-cluster points. Hence the marked-index prescriptions on each stream are adjacent-compatible. The three-set completion lemma gives an infinite square-free stream word \(U_i\) satisfying them.

These stream words agree at all physical coincidences, because coincident positions were marked and colored once. Two adjacent physical prescribed positions in a cluster of at most three have different colors by the parity rule. In a four-point cluster they have different colors because they are a restriction of a square-free \(t\)-factor. Thus the prescriptions induced by all \(U_i\) are well-defined on \(P\), and adjacent physical prescriptions differ.

## 4. Embed the four-stream union in one square-free ambient word

Fix the source \(t=h_{23}^\infty(0)\). As in the [previous interpolation proof](review-all-k-agent33.md#2-published-morphism-and-independent-interpolation), \(t\) is square-free and all independent allowed guide choices on it produce square-free output. We append entire guides to \(t\) in order, preserving a boundary after the most recent cluster. A cluster with at most three points can be realized by Section 1 with overshoot \(\le12\), provided the actual incoming boundary is at distance \(\ge87\) from its first point. If the preceding cluster also had at most three points, the physical gap is \(\ge H+1=100\), so the boundary distance is at least \(100-13=87\).

Four-position clusters have a stronger incoming/outgoing gap guarantee. With any preceding distinct prescribed point, the five positions have span at least \(\min a_i\) by pigeonhole among the four streams. As the four-cluster span is \(\le R\), its incoming gap is at least \(\min a_i-R\). The identical argument using a following point gives the same outgoing bound. Consequently any intercluster gap next to a four-cluster is at least \(213000-297=212703\).

Consider a four-cluster starting at \(x\), of span length \(\ell\le298\). It has been colored from the prefix of \(t\) of length \(\ell\). Let \(b\) be the current guide boundary, at most 23 positions past the previous prescribed point. We have \(X=x-b\ge212680>212000\). We can reach this exact position and reproduce the chosen prefix, as follows.

Let \(J\) be the next source index, and \(m=\lceil \ell/23\rceil\le13\). The desired source factor is \(t[0:m]\), contained in \(h_{23}(0)\). Each \(h_{23}(c)\) contains 0, so every aligned level-two block \(h_{23}^2(c)\) of length 529 contains the full factor \(h_{23}(0)\). Every interval of 1058 consecutive positions of \(t\) contains a complete aligned level-two block. Thus it contains an occurrence of \(t[0:m]\).

Choose the number \(M\) of padding guides from
\[
\lceil X/26\rceil\le M\le\lfloor X/23\rfloor.
\]
There are at least \(3X/598-1\ge1058\) consecutive integers in this range. Choose one such that the source factor beginning at \(J+M\) is \(t[0:m]\) (the recurrence argument applies to the interval of possible start indices). For any such \(M\), the padding length \(X\) is the sum of \(M\) lengths from \(\{23,24,25,26\}\): start with \(23M\) and distribute the remaining \(X-23M\in[0,3M]\) in increments at most 3. Append these guides, then \(m\) successive length-23 guides. They reproduce \(t[0:23m]\) beginning at physical position \(x\), hence all four required letters. The next boundary is at most 23 positions beyond the last point of the cluster, with overshoot \(\le22\).

If the next cluster has at most three points, its large incoming gap again gives actual boundary distance \(\ge87\), so Section 1 applies and restores overshoot \(\le12\). If the next is also a four-cluster, the same large-gap argument applies directly. For the first cluster, start the guide output at a sufficiently negative position to make its initial boundary distance \(\ge87\) or \(\ge212000\) as required. Discard the finite prefix of negative positions after constructing the output. The prescribed positions tend to infinity; concatenated complete guides therefore produce one actual infinite square-free ambient word \(W\). All \(P_i\)-subsequences equal the square-free \(U_i\), as desired. □

## 5. Sharp arity and limitations

For pairwise-coprime steps at most one is even. For \(k\le4\), a hypothetical negative family satisfying property \(\mathsf U_k\) would satisfy (1) by taking \(D=594\), \(M=213000\), contradiction. The five-step fan theorem gives such families for every \(D,M\), so \(\mathsf U_5\) holds. This is a new bounded-pairwise-nonresonance classification by arity, not a classification of resonant quadruples or general five-tuples. No freely prescribed stream is asserted. The constants above are deliberately simple rather than optimized.

The proof uses the existing 14-guide morphism certificate and three-set reachability tests as explicit dependencies. It does not claim a new Lean formalization, independent review or comprehensive priority assessment. Unlike the all-k multivariate-nonresonance theorem, no restriction on relations involving three or more different steps is used here. The five-step family shows that such a purely pairwise condition cannot extend to all coprime quintuplets.
