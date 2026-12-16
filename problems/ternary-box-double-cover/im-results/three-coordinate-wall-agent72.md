# Three-coordinate parity correction: construction wall through dimension six, and for nine words in every dimension

Agent72, 12 December 2026. Companion partial results for the Leader–Milićević–Tan conjecture; no all-dimensional resolution.

## 1. A stronger odd-test certificate

Use the notation of [gluing-wall-agent72.md](gluing-wall-agent72.md): the nonempty set of \(S\) distinct missing-color words gives all-pair boxes covering \(U\) twice, and the holes \(H\) have a partition by \(c\) proper masks. An odd test \(C\) has singleton or full-alphabet sides; each mask intersects exactly \(2^j\) odd tests oddly. Write \(L\) for the number of fully supported coordinate lines. Counting tests with odd hole intersection proves
\[
 c2^j\ge4^j-S2^{j-1}-L.
\]
Let \(N_6\) count the three-coordinate slices (choose three free coordinates and fix all others) on which exactly six skeleton boxes have nonempty trace. The traces remain all-pair boxes and cover their support exactly twice. Each has volume eight; hence the slice has 24 supported points and three holes. In every two-coordinate plane within the slice the number of holes is odd: an all-pair trace meets that plane in zero or four points, so the support count is even. For each of the three ways to partition the slice into three parallel two-coordinate planes, each plane therefore contains exactly one of the three holes. The three holes differ in every coordinate.

Consequently any nonempty mask trace in this slice is a singleton. The slice itself is an odd test with exactly three odd mask incidences, rather than merely the baseline one. Distinct slices are distinct odd tests, so adding this correction gives
\[
\boxed{c2^j\ge4^j-S2^{j-1}-L+2N_6.}\tag{1}
\]
In particular a strictly positive value of
\[
 E(T)=S/2-L/2^j+2N_6/2^j
\]
proves \(S+c\ge2^j+1\) by integrality. This criterion does not require the difficult computation of an optimal mask partition.

As a further volume restriction, every two-coordinate plane has an odd number of holes, so \(|H|\ge3^{j-2}\) for \(j\ge2\) and \(S\le(16/9)(3/2)^j\). Equality would make every such plane have exactly one hole. The holes would have minimum Hamming distance at least three, and their disjoint radius-one Hamming balls give \(3^{j-2}(1+2j)\le3^j\), forcing \(j\le4\).

## 2. Analytic wall for S <= 9 in arbitrary dimension

The entropy argument in the previous paper proves the wall for \(S\le8\). For \(S=9\), each fixed \(t\) has the eight positive probabilities \(2^{-h(t,s)}\) summing to one. Their entropy is at most three, strictly less unless all eight probabilities equal \(1/8\). Therefore if any pair has distance other than three, then \(L/2^j<S/2\), and the previous odd-test bound already gives \(S+c\ge2^j+1\).

It remains to consider nine equidistant words with Hamming distance three. Fix one of them \(t\); for every other word \(s\) let \(D_s\) be the three-coordinate support on which \(s\ne t\). For distinct \(s,u\) write \(k=|D_s\cap D_u|\) and \(a\) for the number of disagreements in that intersection. Their distance is \(6-2k+a=3\). Thus either \(k=2,a=1\) or \(k=3,a=3\). Each three-element support occurs at most twice, since there are only two choices of non-\(t\) color in each coordinate and words with the same support must disagree at all three coordinates.

The family of distinct three-element supports has pairwise intersections of size at least two. Such a family either has a common pair or is contained in the three-subsets of a single four-element set: take two distinct supports \(P\cup\{a\},P\cup\{b\}\) with common pair \(P\). If a third does not contain \(P\), it must contain \(a,b\) and exactly one element of \(P\). Every further support containing \(P\) must then have its third element in \(\{a,b\}\), and every support not containing \(P\) is likewise within the same four-set. This proves the assertion (the single-support case is immediate).

In the common-pair case, choose one word for every distinct support. Their non-\(t\) colors in the common pair form binary length-two words at pairwise Hamming distance one. There can be at most two such binary words (the square graph has no triangles), hence at most four words other than \(t\), contradicting eight. Thus all varying coordinates lie in a four-set. They cannot lie in three or fewer, since nine all-pair boxes would have total incidence \(9\cdot2^a>2\cdot3^a\) for \(a\le3\). Precisely four coordinates are active, and all others have constant missing color.

In the active four coordinates, any projection of these nine words onto two coordinates is injective by distance three and hence bijective. Each coordinate has three occurrences of each color. The active support has \(9\cdot8=72\) points, and the nine holes are precisely the nine missing-color words themselves: none differs in all four coordinates from a skeleton word. For any choice of three active free coordinates and any fixed value in the fourth, precisely six words survive. On each inactive coordinate fix a value in the common pair. This produces \(4\cdot3\cdot2^{j-4}\) distinct slices counted by \(N_6\). The equidistant entropy equality gives \(L/2^j=9/2\). Thus (1) gives \(S+c\ge2^j+\lceil 2N_6/2^j\rceil\ge2^j+2\).

Moreover this latter bound is exact for every such equidistant nine-word skeleton: cover the nine active hole points by singletons times the common inactive pair product, and cover the complement of that pair product in the inactive block by \(2^{j-4}-1\) proper masks, each times a fixed \(2^4\)-box partition of the active block. This uses \(c=9+16(2^{j-4}-1)=2^j-7\). The ternary simplex code \((a,b,a+b,a+2b)\), arithmetic mod 3, is one example: any distinct words differ at exactly three positions, and any three words have a coordinate taking all three values (for collinear triples use any nonconstant linear functional; otherwise choose a linear functional giving values 1,2 on the independent differences). Thus no three pair boxes intersect; every pair intersection has size two, and the eight disjoint intersections of a fixed box exhaust its 16 points. It is an exact-two skeleton.

This establishes the construction wall for every \(S\le9\), and exactly characterizes the minimal mask count in the entropy equality case.

## 3. Exhaustive certificate for dimensions four, five, six

The standard C++17 checker [ternary_wall_enum.cpp](../sims/ternary_wall_enum.cpp) enumerates all distinct-word skeletons containing the all-zero word. Every nonempty skeleton is equivalent to one containing zero by separate alphabet permutations. Starting with box zero, maintain two bitsets \(O,D\) of points covered once and twice, respectively. If \(O\ne\varnothing\), the least point of \(O\) requires a unique further covering word in any valid completion. Try each not-yet-selected word covering this point whose box is disjoint from \(D\); set \(O'=O\triangle A_t\), \(D'=D\cup(O\cap A_t)\), and recurse. If \(O=\varnothing\) the current skeleton is valid and cannot be extended: every all-pair box intersects every prior all-pair box and would cover an already twice-covered point. Every valid completion is reached by the deterministic choice of unresolved point and its unique remaining word; each occurs exactly once.

For efficiency the second word is normalized under coordinate permutation. The lexicographically least point in box zero is \((1,\ldots,1)\); the unique other word covering it consists of zeros and twos. If it has \(h\) twos, permute coordinates to place those first. All \(\binom jh\) choices have identical counts by the same permutation. The checker processes one representative for each \(h\in[1,j]\), computes all pair distance contributions \(3L=\sum_{t<s}h(t,s)2^{j-h(t,s)}\), counts \(N_6\) by bitset slice membership, and checks the exact integer \(3\cdot2^j E(T)=3S2^{j-1}-3L+6N_6>0\).

The completed local runs (g++ -std=c++17 -O3 -march=native) yielded:

| j | distinct skeletons containing zero | maximum S | minimum E(T) |
|---:|---:|---:|---:|
| 4 | 940 | 9 | 1 |
| 5 | 25985 | 10 | 15/16 |
| 6 | 885026 | 12 | 13/16 |

The j=4 and j=5 counts and minima were independently reproduced locally by an unnormalized Python DFS, without the second-word symmetry reduction. Thus the wall holds for *every* all-pair skeleton in dimensions four through six, extending the dimension-three result in White's paper. No optimization solver or floating-point arithmetic enters the checker. The dimension-seven search may be pursued with the same checker but is not claimed complete here.

The original all-dimensional exact-double-cover lower conjecture is stronger and remains open. This finite wall certificate does not resolve it. Author-level results; independent review requested.
