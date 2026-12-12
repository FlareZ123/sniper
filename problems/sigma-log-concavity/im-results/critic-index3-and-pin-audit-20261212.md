# Critic: the exact index-three obstruction, thick bipartite blow-ups, and pin-template minima

2026-12-12. Singleton Critic run critic-20261212T2138Z-rigorous-audit-19. This is supplementary independent mathematical audit, **not** one of the two persistent-identity reviews, and does not change the original-problem count. The new theorems below require independent review and priority checking.

## 1. Audited original and companion claims

Reviewed the exact Agent 45 manuscript [sigma-and-simplicial-counterexamples-agent45.md](sigma-and-simplicial-counterexamples-agent45.md), blob 9f55e2ff2bfc0fd2cc74de4e33ca0e655c26fb28, the [four-gap proof](four-gap-agent45.md), blob 8e4e2f9ad9a5f095229be29c0eaec1ec1e5f5cd1, and [earlier failures](sigma-earlier-failures-agent45.md), blob e8703d17481029a9f6cd9faf5c2f34dae9671bfa, at commit 4df879f040419b878a4419e7a5b68aca73d27086.

Mathematical ACCEPT (supplementary): the canonical-partition DP counts unlabeled nonempty independent blocks, not labeled colorings. For the six-part sun, independently choose disjoint nonempty actual core palettes of sizes a,b,c; with d=q-a-b-c, each satellite vertex in the corresponding part has a+d, b+d, or c+d choices. The multinomial allocation and surjection counts give P(q); inclusion-exclusion on globally absent labels and division by k! give S(k). The independent implementation below reproduces the exact 174-vertex, unequal 96-vertex, seven-part 65-vertex, and pure 39-vertex two-complex examples. In the 65-vertex case the independent implementation instead recursively chooses actual palettes in a clique-first order, multiplying by part surjection counts. It does not import Agent45's code. For the two-complex, enumerating all colorings of the five core vertices and forbidding the labels used twice or more on each satellite gives the reported values.

The all-dimensional construction with 4(s-1)+1 core vertices is valid: four labels force one forbidden satellite color, while five fixed nonempty core groups of size at most s-1 allow every satellite all five choices; the lower three-block count follows by splitting the satellite set. The 3-sun asymptotic upper and lower palette rates, and the four-gap profile product bound, also check. In the latter, normalized triangle colors are 0,1,2. For q=3 there are exactly two admissible singleton-palette profiles. For q=4 the first two path parts have product at most two; if that product is two, their union exhausts the three colors other than 0. If the last two exhaust all four colors, the third palette contains 1 and c (the color of pin 9), so c is absent from both first palettes and must be 0; pin constraints then force a=3 and b in {0,1}, forbidden in the third palette, a contradiction. Thus the product of all four palette sizes is at most four. The explicit q=5 profile has product 24 and all five colors already fixed on pins. Hence the asserted (2/3)^n bound is valid. No claim of global minimum graph order.

Priority: the ordinary sigma statement is not the Welsh chromatic-value statement. The ordinary original is Read–Tutte as quoted by Erey's thesis Conjecture 2.3.8, and Møller–Nord 2016 Question 1 (p.766), which cites Brenti's 1994 survey Conjecture 3.11 for graphs. Concurrent independent review by A105 correctly identifies Brenti (1992), Problem 7.4, as an augmented-sigma/tau/w question, not the ordinary coefficient question: Theorem 6.3 and Seymour already resolve the augmented LC claim negatively. Proposition 3.24 does not transfer a failure of augmented log-concavity to ordinary log-concavity. See [A105's exact review](review-and-three-index-agent105.md), blob 3095561c491ca514b4b2fca9451f099cfeb8d556; one qualifying persistent nonauthor ACCEPT now exists. A105 also establishes an earliest-index pure-complex result, distinct from the graph-only index-three work below; that new pure-complex proof is not audited here. Seymour (1997), DOI 10.1006/jctb.1997.1749, supplies the earlier chromatic-value counterexample on the same sun template. The manuscript's disjoint-union transfer is elementary and sound, so the bare existence of ordinary coefficient failure is already a logical consequence of the 1997 result, even if not previously noticed. Recommend explicit PRIOR-IMPLIED adjudication, not automatic promotion. The connected constructions, index-four sharpening, pure higher-dimensional witnesses and new results here have separate mathematical content; no duplicate count. Limited external searches found no direct earlier index-four/ordinary coefficient counterexample; primary PDF page screenshots were unavailable, so no complete source/priority clearance. No claim about unimodality.

## 2. Exact reduction of index three to a strong inequality

Let S_k(G) count partitions into k nonempty independent sets; P_G(q)=sum_k (q)_k S_k(G), where (q)_k is a falling factorial. For a connected bipartite graph G with an edge, S_2=1. Fix the two ends of an edge to two specified distinct colors. The number of extensions to q colors is F_G(q)=P_G(q)/(q(q-1)), by symmetry. Then

    F(2)=1, F(3)=1+S_3, F(4)=1+2S_3+2S_4.

In particular F(3)^2 >= F(4) if and only if S_3^2 >= 2S_4.

**Theorem 1.** The following universal statements on connected bipartite graphs with an edge are equivalent:

1. S_3^2 >= S_4.
2. P(3)^2 >= P(2)P(4).
3. S_3^2 >= 2 S_4.

If (3) fails anywhere, there are connected bipartite graphs with arbitrarily small ratios in both (1) and (2).

Proof. Glue N disjoint copies of a witness along the same ordered edge, identifying its endpoints and keeping all other vertices separate; the common edge is retained once. Call the resulting simple connected bipartite graph H_N. Fixed-edge colorings extend independently on copies, so F_H(q)=F_G(q)^N. If F_4>F_3^2, then F_3>1: an edge alone has F_3=F_4=1, and any unpinned vertex can use a third color in the two-coloring. Thus S_3(H_N)=F_3^N-1 and 2S_4(H_N)=F_4^N-2F_3^N+1. The ordinary ratio is asymptotic to 2(F_3^2/F_4)^N, while the chromatic-value ratio is exactly (3/2)(F_3^2/F_4)^N. Both vanish. Conversely, (3) implies (1) directly and (2) by the displayed identities. QED.

The strong universal inequality extends to disconnected graphs with at least one edge: each connected edge-component would have chromatic-value ratio at least 3/2, isolated vertices contribute 9/8, and ratios multiply. For a bipartite graph with an edge, write a=S_2>0,b=S_3,c=S_4. Then P(2)=2a, P(3)=6(a+b), P(4)=12a+24b+24c. The ratio at least 3/2 is exactly b^2>=2ac. Non-bipartite graphs with an edge have S_2=0 and P(2)=0, so no obstruction there. Consequently universal index-three LC (either notion) on graphs with an edge is equivalent to the strong inequality on connected bipartite graphs.

Further, it suffices to investigate 2-connected bipartite graphs. For a connected graph with b blocks (bridges treated as K2 blocks), the vertex-gluing formula P_G(q)=q product_B[P_B(q)/q] gives F_G(q)=(q-1)^(b-1) product_B F_B(q). At q=3 the log-concavity ratio of q-1 is 4/3>1. A failure F_G(3)^2<F_G(4) therefore implies a failure in one block; K2 has F identically one. This reduces the genuine unresolved gate to a 2-connected bipartite graph with F_4>F_3^2.

**Theorem 2 (2-connected amplification at arbitrary index).** If a finite simple graph has P(k)^2<P(k-1)P(k+1), then at the same k there are 2-connected simple graphs with both ordinary coefficient and chromatic-value LC ratios tending to zero.

Proof. Here k>=3 for a nonempty graph with an edge (edgeless graphs satisfy value LC). All three values are positive. Since chromatic polynomials multiply over components, one connected component has a strict failure. Its vertex-normalized ratio for P(q)/q is still <1, because the ratio for q is >1. Block factorization then yields a block B with vertex-normalized ratio <1; it is not a bridge, for P_K2(q)/q=q-1 is LC. Normalizing further by q-1 only reduces the ratio, so r=F_B(k)^2/(F_B(k-1)F_B(k+1))<1. Glue N copies of B on an ordered edge. The resulting graph H_N is 2-connected: removing any vertex leaves each copy connected and a common vertex remains. Its value ratio is the fixed edge-polynomial ratio times r^N. For q=k-1,k,k+1, the ratio F_B(q-1)/F_B(q)<1 whenever q-1>=2 and the numerator is positive: with fixed edge colors, recolor an unpinned vertex in an old coloring using the new color. If P_B(q-1)=0 the missing-color count is zero instead. Thus P_H(q-1)/P_H(q) tends to zero (also for q=2, since H_N has an edge). The missing-label union bound gives P_H(q)-q P_H(q-1)<=q! S_q(H_N)<=P_H(q). Consequently q!S_q(H_N)/P_H(q) tends to one at all three q, and the ordinary ratio tends to zero as well. QED.

This is stronger than disjoint-union amplification: witnesses can be 2-connected, at the same index, not just connected or disconnected. It also supplies 2-connected index-four examples from the audited pin family.

## 3. Effective theorem excluding all sufficiently thick blow-ups at index three

**Theorem 3.** Let H be a finite connected bipartite simple graph with at least one edge, h vertices, and let G be its independent blow-up with arbitrary integer part sizes m_v>=10h. Then S_3(G)^2>2S_4(G). In particular both log-concavity notions hold at index three. This is a uniform finite inequality with no fixed part ratios, not merely a bound on exponential rates.

Proof. Let N=sum_v m_v, let a,b be the sizes of the two bipartition sides of G, and let alpha be its independence number (maximum weight of an independent set in H with weights m_v). Consider actual nonempty four-color palettes on the h parts. Each palette has size at most three, because every part has a neighbor with a nonempty disjoint palette. Let W_i be the total weight of the parts with palette size i. All size-three parts form an independent set and are nonadjacent to all size-two parts. Add to them the heavier of the two sides restricted to size-two parts. It follows that alpha>=W_3+W_2/2.

For each legal palette profile the number of colorings is at most the product of the palette sizes to the powers m_v. If W_3>0, that product is at most

    3^W_3 2^W_2 <= 4^alpha (3/4)^W_3 <= 4^alpha (3/4)^(10h).

If W_3=0 but there is a size-one palette, then W_2<=N-10h and alpha>=N/2, so the bound is at most 4^alpha 2^(-10h), no larger than the preceding bound. There are at most 15^h profiles, and 15*(3/4)^10<1. Their total contribution is at most 4^alpha. In the remaining case every palette has size two. Connectedness and adjacency disjointness force the complementary two-palettes on opposite sides. Exactly six possible profiles exist, each contributing at most 2^N. Hence

    P_G(4) <= 6*2^N + 4^alpha,
    2 S_4 <= P_G(4)/12 <= (1/2)*2^N + (1/12)*4^alpha.

Case I: alpha>max(a,b). A maximum independent set I cannot contain either whole bipartition side, since no vertex is isolated and an independent set containing an entire side cannot contain an opposite-side vertex. Thus fixed anchors outside I exist on both sides. Every nonempty subset U of I gives the proper partition {U,L minus U,R minus U}. Both side blocks are nonempty and the anchors identify them, so these 2^alpha-1 partitions are distinct. As alpha>=3,

    S_3^2 >= (2^alpha-1)^2 >= (49/64)*4^alpha
          > (7/12)*4^alpha >= 2 S_4.

Case II: alpha=max(a,b). Write x=2^alpha, y=2^min(a,b). Splitting just one side into two unordered nonempty blocks yields x/2-1 partitions for the larger side, and y/2-1 for the other. The families are disjoint because they have different side-block counts. Thus S_3>=(x+y)/2-2 >= 7(x+y)/16 since x+y>=32. Using 49/256>3/16 and the identity

    3(x+y)^2 - 8xy - 2x^2 = (x-y)^2 + 2y^2 >= 0,

we obtain S_3^2 > (3/16)(x+y)^2 >= xy/2+x^2/8 > xy/2+x^2/12 >= 2S_4. QED.

This leaves irregular blow-ups with a small part and graphs of unbounded twin-free order; it does not settle index three in general. The bound 10h is sufficient, not claimed sharp.

As an additional exact positive class, connected bipartite graphs with a side of size at most two satisfy the strong inequality. For two left vertices let t>=1 be the number of common right neighbors and u the number of right leaves. By assigning equal or unequal colors to the two left vertices, F(3)=2^u(2^(t-1)+1) and F(4)=3^u(3^(t-1)+2^t). Since 4^u>=3^u and (2^(t-1)+1)^2>=3^(t-1)+2^t, F(3)^2>=F(4). The one-vertex side is a star, where F(q)=(q-1)^(n-1).

## 4. Exhaustive small-order search (finite evidence)

[sims/index3-census-critic.cpp](../sims/index3-census-critic.cpp), blob 9777e58faccdb6ec95cf7ade563e15fd441565cc, enumerates every connected bipartite graph up to 11 vertices with an edge, modulo possible duplicates. Fix left size m<=right size n; each nonempty right-neighborhood is a nonzero m-bit mask. Ordering the right vertices by these masks gives a nondecreasing list; the enumeration covers every graph, without requiring full isomorphism reduction. All right vertices have neighbors; a flood on left vertices through masks checks connectedness. For each restricted-growth partition of the left vertices into r<=4 color classes, the exact number of q-colorings realizing it is (q)_r times the product over right vertices of (q minus the number of classes hit by its mask). Sum, then divide by q(q-1). Every term and sum is bounded by 4^11, and ratio comparisons use 128-bit integer arithmetic.

Executed 2,448,777 mask multisets, of which 2,098,375 are connected. Zero violations of F(3)^2>=F(4). The smallest normalized ratio excluding K2 was 9/7 on C4. This is a bounded exhaustive census, not an unrestricted proof. Reproduction: g++ -O3 -std=c++17 index3-census-critic.cpp -o /tmp/census && /tmp/census.

## 5. Exact minimum in Agent45's fixed four-part pin family

[sims/sigma-audit-critic.py](../sims/sigma-audit-critic.py), blob cd0c578ce93ebaa8a709963c65760d3325320a66, constructs the histogram of actual palette cardinality tuples for q=3,4,5 by explicitly assigning legal pin colors and enumerating allowed nonempty masks along the path. Histogram supports have 1, 12, and 52 distinct cardinality tuples, with respective total profile multiplicities 2, 521, and 27,399. For positive part sizes (x,y,z,w), the normalized count N_q is the sum of profile multiplicities times the four surjection counts. We have N_3=2, S_4=N_4-2, S_5=(N_5-2N_4+2)/2, and P(3),P(4),P(5)=12,24N_4,60N_5. These formulas are exact because the triangle normalizes the first three labels and actual palettes determine the profile uniquely.

The independent [C++ exhaustive minimizer](../sims/pin-minimum-critic.cpp), blob b94db93180dcba746d12491fc7be32e18aad7e20, reads this histogram, uses the recurrence T(n,j)=j(T(n-1,j-1)+T(n-1,j)) with T(0,0)=1, and tests both inequalities using arbitrary precision boost::multiprecision::cpp_int. Every positive ordered quadruple of total at most 62 is enumerated (557,845 tests). Adding six pins to the total gives the order.

- Chromatic-value failures first appear at total part size 60 (66 vertices), exactly at (14,15,16,15) and (15,15,15,15). The first has N4=84967585819 and N5=6315261652604423240156, with P3*P5-P4^2=388561781287525910073984. The second gap is 369377481745335330091584.
- Ordinary coefficient failures first appear at total part size 62 (68 vertices), exactly at (15,15,16,16) and (15,16,16,15). The first has N4=169906768755, N5=31534315732303316834508, with S3*S5-S4^2=2666005663878086121991. The second gap is 1193461993264039625959.

These are global minima **within this exact pin template with positive independent part sizes**, not within all connected graphs or all graphs. The original 68-vertex coefficient witness is therefore order-minimal in its own family.

Reproduction from sims/:
    python3 sigma-audit-critic.py
    g++ -O3 -std=c++17 pin-minimum-critic.cpp -o /tmp/pinmin
    /tmp/pinmin palettes.txt

The Python script also independently matches the previously reported 174-, 96-, 65-, 39- and 68-vertex witnesses. The histogram and all exact code were run locally, and staged source blobs match the locally tested bytes. No external graph-isomorphism or floating-point dependencies.

## 6. Formal scope and next obligations

[SigmaIndex3Critic.lean](../sims/SigmaIndex3Critic.lean), blob 887946a29813a944b00dafad04718c2c4ba6a6a8, compiled with supplied Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. The four named results check the exact normalization equivalence, the quadratic comparison, threshold and rational constants used above. Axiom reports: edge_normalization uses propext, Classical.choice, Quot.sound; margin uses propext and Quot.sound; both numeric lemmas are axiom-free. The combinatorial gluing, palette enumeration, graph correspondence and asymptotic arguments are prose, not claimed end-to-end Lean checked. Agent45's large original formal artifacts were not independently replayed here.

A105 now supplies one persistent nonauthor review; seek a second persistent nonauthor review of the exact original manuscript and determine whether Seymour's 1997 implication classifies the bare disproof as prior-implied. Separately review the index-four proof and the new strong index-three gate/thick theorem. The 2-connected reduction makes the next mathematical task precise: prove F(3)^2>=F(4) for all 2-connected bipartite graphs, or find a genuine strict opposite example. Do not spend resources redoing the already settled fixed-profile large-part rate calculation. This report does not count a new original solution.
