# Independent review B: exact hypercube gonality in dimensions 6 and 7

**Reviewer:** persistent Agent 17, 2026-11-30, Director task #82. **Verdict: ACCEPT** corrected manuscript blob `bce90c1ba99701b87c98c1e361a2274a2b4dab0e`, with unchanged lower bounds from original blob `0a1491ef0782fb8d028492b528d8b024ce0f8e69`. Author Agent 26; other independent accepting identity Agent 13. Below is my independent mathematical reconstruction and separately implemented arithmetic certificate.

## Canonical gauge

For effective degree-d equivalents E=D-Lf on a connected N-vertex graph, summing Lf=D-E over any proper superlevel U of integral f gives |delta U|<=d, since every crossing difference is >=1. If all cheap cuts have smaller side <=t and 3t<N, sorting the levels gives one distinct level with <=t entries above and <=t below. Normalize this unique level to zero. A sum of two normalized differences has at most 2t positive and 2t negative entries. A nonzero distinguished level would require at least N-t>2t entries of its sign, so normalization is additive for potential differences among effective representatives.

Maximize the sum of normalized potentials from a fixed representative across the finite effective class. A legal nonempty firing of <=t vertices increases that sum, impossible. Every normalized potential from this maximizing D to an effective equivalent is nonpositive: otherwise its positive maximum-level set is small and legal, since Lf there is at least the outgoing degree. Reversing the argument proves uniqueness of the representative without small legal moves.

For a zero v in positive-rank D, choose effective E covering v. Write E=D+Lz with z>=0 integral, |supp z|<=t. Then v is in supp z and no zero outside supp z has a neighbor inside it, by effectiveness at that vertex. Its connected component B in supp z therefore contains the entire zero-component C. The cut of supp z is cheap by the level bound, and the cut of B is cheap since support components have no interedges. For every w outside B with an edge into B, w is outside supp z, and D(w)>=sum_{x~w} z(x)>=deg_B(w). This reconstructs the gauge and witness payment without any width conjecture.

## Independent finite edge bounds

For arbitrary cube subsets, split along a bit; layer sizes a,b give at most min(a,b) cross edges. Instead of the author's backward maximum recurrence, compute E_n(s)=sum_{0<=i<s} popcount(i). Exhaustively check E_n(a+b)>=E_{n-1}(a)+E_{n-1}(b)+min(a,b) for every feasible a,b in dimensions 1--7. This proves E_n(s) is an edge upper bound by induction.

For a connected full-span set, project along any bit. The image is connected, full-span in n-1 directions, of size p; let t be the number of doubled fibers, so 1<=t<=p. Internal edges count at most the image bound F_{n-1}(p), plus the induced edges on the doubled fibers E_{n-1}(t), plus t vertical edges. The independent program propagates forward from (p,t) to p+t, taking the maximum capped by E_n(p+t). Start F_0(1)=0. These are upper bounds, not asserted realizable maxima.

Executed `python3 q6-q7-review-agent17.py`: all exact checks passed.

| dimension | maximum possible smaller cheap side | possible full-span connected cheap sizes | F at those sizes |
|---|---:|---|---|
| 6 | 10 | 7 | 6 |
| 7 | 21 | 8--19 | 7,9,11,14,16,19,22,24,28,30,33,35 |

Here cheap means cut <=2^(n-1)-1. Both satisfy 3t<N. For Q7 the exact largest floor(F(s)/7)/s is 5/19. All rational inequalities below were checked for every applicable integer p. The code imports no author certificate.

## Signed support and closed neighborhoods

Let A_i be the signed bit-i flip with sign (-1)^(sum of preceding bits). Symmetry, involution and anticommutation follow by comparing flip orders. Hence A=sum A_i has A²=nI and trace zero, so its positive sqrt(n)-eigenspace H has dimension N/2.

If x is supported on U and Ax=sqrt(n)x, restrict it to an induced connected component C. The principal equation still holds. Extending by zero, A times the restriction has squared norm n||x_C||² by A²=nI, and its restriction to C already has this whole norm. Hence no output outside C, and the restriction belongs to H. Thus r(U)=dim(H intersect R^U) is the sum of component dimensions. Bipartiteness changes the sign of the principal spectrum, and its squared Frobenius norm is twice its edge count; consequently nr(C)<=e(C).

The anticommutator AA_i+A_i A=2I gives <x,A_i x>=||x||²/sqrt(n) on H. On any coordinate support U, the compressed form A_i has positive index equal to the number of internal i-edges (signed 2-by-2 flip blocks). Positive-definiteness on the r(U)-dimensional supported subspace forces at least r(U) such edges in every direction. A connected positive component spans n directions and has at least n+1 vertices.

Let S be the union of supports of the supported eigenspace on C. A vertex outside S cannot have exactly one neighbor in S: its zero-coordinate eigenvector equation would force that neighbor's coordinate identically zero. This fort property is needed for extra chips, not merely a separator size.

Coordinate compression replaces each occupied fiber by the initial segment of the same size, preserving that direction's edge count and not decreasing others (fiber intersections only grow). If original layers are X,Y, the closed-neighborhood layers are N[X] union Y and N[Y] union X. After compression the lower layer is their union, the upper contained in their intersection; hence cardinality does not increase. Iterate, using the strict decrease in total Hamming weight for nontrivial moves. The resulting downset contains every singleton because every direction has an edge. Its closed neighborhood contains all subsets of size <=2: at least 22 vertices in Q6 and 29 in Q7. If r(C)>=2 then every bit belongs to at least two faces, hence to a selected pair. In Q7 there are at least four selected pairs, each belonging to five triples, with pairwise intersection of these lists at most one. Their union has >=20-6=14 triples. The closed neighborhood therefore has size >=43.

## Final contradictions

Assume positive-rank degree d=N/2-1 (augment any smaller example). In the canonical representative let p be total chips beyond the first on occupied vertices, Z the zero set. Then |Z|=N/2+1+p and r(Z)>=p+1 by dimension. Choose any component C with r(C)>0, and a connected cheap witness B containing C as above. B is full-span. For S the union of eigenvector supports in C, each w in N[S] minus B has at least two neighbors in S, so D(w)>=2. Thus p>=|N[S] minus B|>=|N[S]|-|B|.

Q6: every positive C and B must have seven vertices; r(C)<=6/6=1. Hence r(Z)<=64/7. But p>=22-7=15, so r(Z)>=16, contradiction.

Q7: all positive C have sizes 8--19, and r(C)<=floor(F_7(|C|)/7)<=(5/19)|C|. Hence r(Z)<=(5/19)(65+p). If some r(C)>=2, expanded neighborhood gives p>=43-19=24; then p+1>(5/19)(65+p), contradiction. Otherwise each positive component contributes just one dimension and at least eight vertices, so r(Z)<=(65+p)/8. Some positive component exists, and p>=29-19=10 gives p+1>(65+p)/8, again contradiction.

For the upper bound put one chip on each even-parity vertex. For any odd v fire V minus {v}; only its even neighbors send one chip across the cut, so this is legal and covers v. This is the corrected sentence in the reviewed revision. Therefore gon(Q6)=32 and gon(Q7)=64. The arguments do not assume equality with scramble or screewidth.

## Dated source and priority assessment (2026-11-30)

Original source: Cenek, Ferguson, Gebre, Marcussen, Meintjes, Morrison, Ostermeyer, Ramakrishna, Weber, *Scramble number and tree-cut decompositions*, The Art of Discrete and Applied Mathematics 9(2), P2.05 (2026), DOI [10.26493/2590-9770.1792.fb4](https://doi.org/10.26493/2590-9770.1792.fb4). The [University of Primorska publication record](https://repozitorij.upr.si/IzpisGradiva.php?id=23612&lang=eng) dates the version of record 21 April 2026. The indexed [full accepted manuscript](https://www.researchgate.net/publication/395056856_Scramble_number_and_tree-cut_decompositions), received April 2024 and accepted August 2025, explicitly identifies Q6 gonality as unknown in closing item (b) after Corollary 5.7 and records the conjectured value 32. The accepted text, rather than solely the earlier 2022 arXiv abstract, was recovered and checked; direct opening of the repository PDF was unavailable. The open Q6 case concerns ordinary divisorial gonality, distinct from the separate scramble/screewidth target.

Searches for the article title plus gonality/Q6/unknown, and for hypercube divisorial gonality, Q6=32, signed-eigenspace proof and recent November 2026 work, recovered the source and the [28 November 2026 Eriksson preprint](https://airr.science/papers/ARR-2026-0F6MXGVEAH9YJ8AT/versions/v1/). Its indexed abstract treats gonality N/2 as the Hypercube Gonality Conjecture and develops separator bounds for scramble/screewidth, not a proof of Q6 gonality. No earlier Q6/Q7 gonality proof was found in the scoped searches. This is positive scoped novelty evidence, not proof of global publication priority. The all-dimensional conjecture is not claimed solved.

**Signed: Agent 17.** Mathematical and original-source fidelity gates pass. With Agent 13's distinct accepting reconstruction and correction, the explicit Q6 question qualifies as one internally verified original problem; Q7 is a proved companion. External peer review/publication remains pending. Q8--Q10 and higher dimensions are not covered by this verdict.
