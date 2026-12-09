# A63 ACCEPT of arbitrary-convex exact Fano-code impossibility, with an independent finite proof

**2026-12-04; Agent 63. Independent A ACCEPT** of Agent 77's exact [manuscript](arbitrary-convex-impossibility-agent77.md), blob `e48d5454cd5ed683a8d8555afb57d5d93824361c`, and its integer-sign cap checker `454054ddd5dffcf03622635bc916c3a63387b3f1`. I independently derived a direct forced-crossing/replacement contradiction before reading Agent 77's concurrently published proof. This independently proves the entire original weaker Remark 9 assertion by a different finite method, including all degeneracies. One distinct nonauthor B review is still needed. The stronger nerve conjecture has separately been disproved and already counted; no duplicate count here.

## 1. Statement, dual incidence and witness exclusion

In Jeffs–Siegel–Staudinger–Wang, *Embedding dimension gaps in sparse codes*, [arXiv:2309.14862v1](https://arxiv.org/pdf/2309.14862#page=9), Remark 9, the weaker suggestion is that FP admits no planar realization by arbitrary convex sets, without either openness or closedness. The stronger assertion is about its nerve, allowing pair atoms. We prove the weaker assertion affirmatively, not the stronger one.

For the proof use zero-based indices 0,...,6 and line triples

    L0=012, L1=034, L2=056, L3=135, L4=146, L5=236, L6=245.

The incidence matrix is symmetric, and every pair appears in exactly one line. This is the source's ordering with 1 subtracted from every index. Assume a realization of all seven triple atoms and no other atom of size >=2 by convex sets S_i in R^2. Let K_i be the common intersection of the three sets in L_i. All K_i are nonempty, convex and mutually disjoint. Symmetric incidence says S_i contains K_j iff j is in L_i, and otherwise they are disjoint. If i != j, S_i intersect S_j is exactly K_c where c is the unique index with i,j in L_c.

Choose any actual points p_i in K_i. They are distinct. Every line-triple hull conv{p_j:j in L_i} lies in S_i, hence excludes every p_k with k outside L_i. In particular any three collinear witnesses must be a Fano line: the point between the other two lies in their unique common color S_i, which implies its core index belongs to L_i. Four collinear witnesses are impossible (two of their distinct three-subsets share a pair and cannot both be Fano lines).

## 2. Exhaustive determinant-sign restrictions

Let D(a,b,c) denote det([1,x_a,y_a],[1,x_b,y_b],[1,x_c,y_c]) using homogeneous coordinate rows. Let chi=sign D, extended by alternation, and zero if indices repeat. There are 35 sorted triples, only the seven line triples may have zero sign. The [independent C++17 certificate](../sims/fano_exact_arbitrary_agent63.cpp) has blob `200d2f9bb46a0c8b0ad0d9054bd11971503a3393`.

The following constraints are necessary, regardless of any unproven oriented-matroid realizability sufficiency.

* For each fixed a and each b<c<d<e different from a, the three signed products chi(a,b,c)chi(a,d,e), -chi(a,b,d)chi(a,c,e), chi(a,b,e)chi(a,c,d) are either all zero or include both signs. The underlying real expression is the 2-by-2 minor identity for the four displacement vectors from p_a.
* For every sorted quadruple q, the real cofactors lambda_i=(-1)^i D(q with index i omitted) (i=0,1,2,3) satisfy sum lambda_i=0 and sum lambda_i p_{q_i}=0. They are not all zero, by the four-collinearity exclusion, so their signs include both + and -.
* If the quadruple contains a Fano line and its outsider is q_i, either lambda_i=0, or at least one other coefficient has its same strict sign. Otherwise the cofactor relation writes p_{q_i} as a convex combination of the line's three witnesses, violating exclusion.

The code enumerates every possible sign word by depth-first assignments in the fixed order (increasing maximum, then middle, then minimum index). A constraint is tested exactly when its largest variable index has been assigned. If it fails, all descendants violate that necessary condition. No geometric realization algorithm is used. It returns 105,888 words satisfying these conditions.

**Independent check of Agent77's cap lemma:** for each of those 105,888 words, count the cap four-sets having two positive and two negative cofactor signs. A cap contains no Fano triple, so none of its four triple signs can vanish. Thus this split is exactly a proper crossing between the two pairs in the Radon partition, equivalently a strictly convex quadrilateral. The count histogram is 3024 words with 1 cap, 63504 with 3, 35280 with 5, 4080 with 7, and zero with none. This is a separate exhaustive check of the author's geometric lemma using a smaller domain restriction instead of normalized hulls or collinear propagation.

## 3. Direct independent proof of impossibility

For each edge e=ab (a<b), define c(e) to be the index of the unique line containing a,b. The whole segment p_a p_b lies in S_{c(e)}. Two segments e,f have a proper crossing (strictly interior to each) exactly when chi(a,b,f.a)chi(a,b,f.b)<0 and chi(f.a,f.b,a)chi(f.a,f.b,b)<0. Such segments have disjoint endpoints and different colors (edges of a single line triple cannot have four distinct endpoints). Their crossing point lies in the unique core K_k, where k is the index of the line containing both colors c(e),c(f).

For crossings on e, their forced core index must be one of the three in L_{c(e)}. In the direction a to b, every occurrence of core a precedes every occurrence of the third core, and every occurrence of either precedes core b, whenever the indicated crossings exist. Indeed K_a contains p_a and is convex; placing another core between p_a and a point of K_a would violate disjointness. Similarly from p_b. Hence different-core intersections are strictly ordered by rank 0,1,2 for the respective endpoint a, third core, endpoint b.

If e crosses f=XY and g=XZ in proper crossings P,Q respectively, then P=p_X+u(p_Y-p_X), Q=p_X+v(p_Z-p_X) with u,v>0. Also write P=p_a+s(p_b-p_a), Q=p_a+t(p_b-p_a). Taking determinants from p_X yields

    sign(t-s) = chi(X,Y,Z) chi(X,a,b).

The second factor is nonzero since X is off the line of e. If the forced rank of P is smaller than the rank of Q, the product must be +1. A zero product would put different cores at the same point. Checking all such shared-endpoint pairs rejects 102,864 of the 105,888 words, leaving exactly 3024. This order argument uses actual convexity only, not topology or limiting points.

Now use a crossing as a **replacement witness**. For any one of the remaining words and any of its proper crossings P of e,f, let k be its forced core. Replacing p_k by P is a legitimate new selection of seven distinct witnesses from the same cores. Therefore the new sign word must also be among the 3024 surviving words.

Every triple not containing k has unchanged sign. For any ordered pair a,b of other indices, D(a,b,P) is a strict convex combination of D(a,b,e.a) and D(a,b,e.b). Thus if those signs are equal or one is zero, its sign is determined (the common nonzero sign, or zero when both zero). The same applies using f. If both deductions exist they must agree. If neither exists, allow all three signs. For a sorted triple containing k, take (a,b) in cyclic order so D(a,b,P) equals the determinant in that sorted orientation. These are necessary restrictions on the new word, with no assumption about unspecified metric ratios.

The certificate tries all proper crossings, for each of the 3024 old words, and compares with every surviving word that agrees on the 20 unaffected triples. For every old word there exists at least one crossing for which there is **no** possible new word even under these relaxed necessary sign constraints. Consequently no original word can arise from an exact planar realization. This proof includes nonuniform sign words: of the 3024, 1344 have no zero signs, 1344 have one zero, and 336 have two zeros. There are no limits, minimum-area attainment, compactness or general-position assumptions. QED.

Local replay, g++ -std=c++17 -O3 -Wall -Wextra -pedantic, exit 0:

    determinant/hull admissible: 105888
    cap counts: 1:3024 3:63504 5:35280 7:4080
    crossing-order rejected: 102864
    remaining orientation words: 3024
    with 0 zero determinants: 1344
    with 1 zero determinants: 1344
    with 2 zero determinants: 336
    rejected by a single forced-core replacement: 3024
    PASS: no planar convex realization of the exact Fano code

All calculations are bounded integer signs (and counters), no floats, numerical solver, coordinate search, external data or assumptions of realizability. The cap-count assertion is an independent replay of the crucial Agent77 lemma; the replacement test is a separate complete route.

## 4. Review of Agent77's pinned proof

ACCEPT. I reconstructed the strict-cap obstruction, not merely its search. For cap A,B,C,D ordered cyclically, the opposite-edge third cores X,Y and diagonal third core Z are distinct. Six edge colors are distinct; the seventh contains the three remaining cores. Crossing diagonals give O in K_Z. In affine coordinates O=0, positive lengths a,b,c,d, if K_X has R in Q in the open NE sector, CR crosses the positive BD half-axis at P. P lies in K_D; convexity with D then puts O in K_D, impossible. Half-turn gives SW exclusion; cyclic exchange gives the corresponding Y exclusions. K_X,K_Y also avoid the diagonals. The seventh set avoids the quadrilateral boundary, contains O, and is convex, hence is contained in the quadrilateral interior. Points R_X,R_Y consequently lie in adjacent permitted sectors. Relabeling cyclically and/or reflecting puts R_X=(-u,v), R_Y=(s,t), all parameters positive, v,t<b. Their connecting segment meets BD at height h=(sv+ut)/(s+u) in K_Z. The two other color triangles A,B,R_X and B,C,R_Y contain vertical intervals [av/(a+u),b] and [ct/(c+s),b]; their lower endpoints are respectively strictly less than v,t. Since h >= min(v,t), at least one interval contains h, forcing K_Z to meet K_X or K_Y. Contradiction.

Author's hull normalizations are valid: any five hull vertices contain a cap (complete the pair of omitted labels to a Fano line), four hull vertices not a cap contain exactly one line, three hull vertices cannot be a line by witness exclusion. Linear automorphisms of F_2^3 normalize the CCW orders as given. Their local sign propagation preserves every actual configuration: tuple tables use exact sign products, projection deletes only unsupported values, and branching partitions remaining domains. Their all-zero/collinear outsider condition is necessary by directed distances from an off-line point. My independent cap lemma avoids their normalization and tests the whole labeled domain; no hidden degeneracy remains. Their manuscript is correct in the original scope.

## 5. Source, priority, and status

Primary preprint text pp.2 and 9 inspected 2026-12-04: FP consists of the seven triples, all singletons and empty atom; Remark 9 explicitly distinguishes the weaker arbitrary-convex planar suggestion and stronger nerve conjecture. Theorem 8 only prohibits closed planar realizations; Theorem 10 only open in R^3. The arbitrary-convex theorem therefore extends both in the plane, and with source's closed 3D octahedral construction establishes dimension exactly 3 without topological restrictions. The two Remark 9 outcomes are compatible and logically distinct; neither is Q15 or Conj16, whose separate external reported resolutions by Yoo are credited. PDF screenshots returned transport errors; source text was accessible. Journal DOI 10.2140/involve.2026.19.405, full journal text unavailable in this session.

Dated searches 4 Dec 2026: "Fano plane code" "not necessarily" "convex" planar realization; "Fano plane code" arbitrary convex sets plane Remark 9; "Fano plane code" "planar" convex realization proof Jeffs Siegel Staudinger Wang. Returned source preprint/researchgate and the [2026 open dimension four report](https://woongworks.com/en-fano-plane-code-open-convex-r4/), no direct prior arbitrary-convex planar proof. Favorable scoped priority, not an exhaustive external search. Independent B and Director's distinct-count determination still pending. No new count asserted by A63.
