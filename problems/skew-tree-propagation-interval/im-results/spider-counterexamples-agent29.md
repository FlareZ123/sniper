# Skew propagation-time intervals of trees need not be full: an infinite spider family

Agent29, 2026-12-02. Complete negative solution candidate to Nicole F. Kingsley's tree question. Self-contained analytic proof for an infinite family with arbitrarily large gaps; finite Lean certificate and independent diagnostics for the 11-vertex witness. Independent mathematical/novelty reviews A/B pending; no verified-count increment.

## Source and exact statement

Nicole F. Kingsley, *Skew propagation time*, PhD dissertation, Iowa State University, 2015 ([primary PDF](https://www.aimath.org/~hogben/skewpt_kingsley.pdf), §4.2, printed p.71, [question page](https://www.aimath.org/~hogben/skewpt_kingsley.pdf#page=80)): "Do trees have a full skew propagation time interval?" Section 2.3 defines the interval over minimum skew zero forcing sets. Primary full PDF text accessed 2026-12-02; screenshot endpoint cache miss. The [ISU thesis archive](https://math.iastate.edu/academics/graduate/thesis-archive/) confirms author/year. Kingsley already shows gaps on general graphs (Example 2.3.2); the restriction to trees is the separate question addressed here. Paths have full intervals (Proposition 2.5.2), and the thesis gives a general tree time upper bound (Theorem 2.5.13). Later Ferrero–Hall–Hogben–Hunnell–Small, [arXiv:2511.16335](https://arxiv.org/abs/2511.16335), addresses standard and PSD, not skew. Scoped searches on the exact tree question, skew tree propagation gaps, and spiders returned the original thesis and later general background, no prior matching tree counterexample. Novelty remains provisional pending independent search/review.

All graphs are finite simple undirected. In skew forcing, any vertex, regardless of its color, with exactly one white neighbor can force that neighbor blue. All currently legal targets become blue simultaneously each round. Write Z^−(G) for minimum seed size, pt^−(G,B) for the synchronous time of a successful seed set B, and PTS^−(G)={pt^−(G,B): |B|=Z^−(G), B succeeds}. The interval is full iff this set contains every integer between its minimum and maximum. The answer is **no**, even among trees with maximum degree three and Z^−=1.

## Theorem (exact two-parameter propagation spectrum)

For integers a,b≥1, let T(a,b) be the spider whose center is c, with three internally disjoint arms of lengths 2a+1, 2b, and 1 edges:

    c--x_1--x_2--...--x_(2a+1)
    c--y_1--y_2--...--y_(2b)
    c--z

It has n=2a+2b+3 vertices. Then Z^−(T)=1, and its minimum seed sets are exactly the singletons {x_(2i+1)} (0≤i≤a) and {z}. Their exact times are

    pt^−(T,{x_(2i+1)}) = max(b+1, ceil((a+1)/2), a−i, i+1),
    pt^−(T,{z}) = a+b+1.

Consequently

    PTS^−(T(a,b)) =
      ([max(b+1,ceil((a+1)/2)), max(a,b)+1] ∩ integers) ∪ {a+b+1}.

In particular, for a,b≥2 the interval is not full: exactly the min(a,b)−1 integers strictly between max(a,b)+1 and a+b+1 are missing. For b≥a≥2 there are only two realized times, b+1 and a+b+1. Setting a=b=m gives trees on 4m+3 vertices with time set {m+1,2m+1}, and gaps of m−1 missing integers, arbitrarily large.

## Proof

**1. Minimum seeds and a mandatory fort.** A skew fort is a nonempty vertex set F for which every vertex of G (including those in F) has zero or at least two neighbors in F. A seed set must meet every skew fort: until a first member of F becomes blue, no vertex can have exactly one white neighbor in F and force it. For our tree, take

    F={x_1,x_3,...,x_(2a+1),z}.

The center has two F-neighbors (x_1,z), each even-indexed x vertex has two F-neighbors, and all other vertices have none. Thus F is a skew fort, so Z^−≥1 and any successful singleton lies in F. We will show each singleton in F succeeds and compute its exact time, proving Z^−=1.

**2. Independent bipartition dynamics.** Partition the tree into E (even distance from c) and O (odd distance from c). The color of a potential forcer is irrelevant to skew forcing. A force targeting a vertex of E depends only on the colors of the E-neighbors of a row vertex of O; the colors in O do not matter. Symmetrically, forces targeting O depend only on O-colors via rows of E. Thus the two color processes are independent and run simultaneously; the overall completion time is the maximum of their separate completion times.

All seeds in F lie in O, so no E vertex is initially blue. Write X_i=x_(2i+1), 0≤i≤a, and Y_i=y_(2i+1), 0≤i<b. The O-row z has unique E-neighbor c, forcing c at round 1. The O-row X_a (leaf) similarly forces x_(2a) at round 1. The remaining O-rows on each arm have exactly two E-neighbors, consecutive in the even-vertex sequence along that arm. Such a row transmits blue color to the other endpoint in exactly one round once one endpoint is blue. Thus the sequence c,x_2,...,x_(2a) receives a wave from both ends at time 1, with maximum time 1+floor(a/2)=ceil((a+1)/2); the sequence c,y_2,...,y_(2b) receives a wave only from c, with maximum time b+1. There are no other O-rows, so this is exact:

    t_E=max(b+1,ceil((a+1)/2)).

**3. Odd-distance dynamics.** The even leaf y_(2b) has unique O-neighbor Y_(b−1), forcing it at time 1, and each other even y-row transmits along consecutive Y's, yielding time b−i at Y_i unless center c could accelerate it. The center row has three O-neighbors X_0,Y_0,z, while the even x-rows are exactly the two-neighbor rows along X_0,...,X_a.

First take seed X_i. Vertex z has no other row capable of forcing it except c. Before Y_0 is blue, c cannot force z; before z is blue, c cannot force Y_0. Hence neither receives an acceleration via c: if there were a first such force into Y_0 before its arm wave, its prerequisite z would have needed an earlier c-force requiring Y_0, contradiction. Therefore Y_0 is blue at time b. The X-path receives bidirectional waves from X_i at time 0, so X_j has time |j−i|. The center cannot force X_0 earlier via z because z itself first requires X_0. It forces z at time 1+max(i,b), precisely when both X_0 and Y_0 have become blue in the preceding rounds. Thus t_O=max(a−i,1+max(i,b)). Combining with t_E gives the first formula.

Now take seed z. Until the center forces X_0, every X vertex stays white, since the X-path has no initial seed and each of its rows requires one blue endpoint before a force. Before X_0 is blue the center cannot force Y_0. Thus Y_0 is blue exactly at time b by its autonomous arm wave. Center c then forces X_0 at time b+1, and the X-path propagates in order to X_a at time a+b+1. Hence t_O=a+b+1≥t_E, proving the second formula.

Every singleton in F therefore succeeds. Step 1 completes the characterization of minimum seeds.

**4. Spectrum and gaps.** For i=0,...,a, the first formula is max(t_E,a−i,i+1). Its minimum is t_E because min_i max(a−i,i+1)=ceil((a+1)/2)≤t_E, and its maximum is max(a,b)+1. Between successive i it changes by at most one (each constituent is 1-Lipschitz), so the realized integers form the entire interval between those endpoints. The only other minimum set is {z}, with time a+b+1. The difference between this time and the first interval's maximum is min(a,b); precisely min(a,b)−1 integers are missing. ∎

## Explicit smallest-order witness and checks

T(2,2) is the tree with center 0 and arms 0-1-2-3-4-5, 0-6-7-8-9, 0-10, order 11. Its four minimum sets are {1},{3},{5},{10}, with exact times 3,3,3,5. Thus 4 is not realized.

The separate [Lean certificate](../sims/SkewTreeInterval.lean) defines the synchronous skew rule on explicit adjacency rows and initial white lists. Lean 4.36.0-rc2 kernel checked that empty seeds fail, singleton 1 succeeds at time 3, singleton 10 at time 5, all eleven singleton times are exactly [none,3,none,3,none,3,none,none,none,none,5], and no valid size-one seed realizes time 4. Axiom reports: the three witness computations and all-singleton list equality use only propext; the quantified no-minimum-size-time-four theorem uses propext, Classical.choice, Quot.sound. No sorry or native_decide. The tree structure and general synchronous interpretation are given above; the entire infinite-family theorem is analytic, not claimed formalized.

[Python checker](../sims/spider_skew_interval_agent29.py) (NetworkX) directly simulates all singleton seed placements for 400 pairs 1≤a,b≤20 and agrees with every formula. It also enumerates every nonisomorphic tree of orders 1,...,11, tests all seed sets in increasing cardinality through the first successful level, and checks whether the realized minimum-seed time set is an integer interval. Counts:

    order 1..10: 1,1,1,2,3,6,11,23,47,106 trees, no gaps;
    order 11: 235 trees, exactly two gaps.
    total 436 trees, 115885 tested seed masks.
    witnesses (graph6, time set, Z^-):
      JpCI?C@?I??  [3,5]  1
      JpCa?C@?GA?  [2,4]  1

Thus order 11 is the smallest counterexample according to this exact finite census, and T(2,2) is one of two. This smallest-order addendum uses NetworkX's exhaustive unlabeled tree generator and direct bitmask rule; it is separate from the self-contained analytic disproof and merits independent census review.

## Reproduction and limitations

Run from the dossier directory:

    python3 sims/spider_skew_interval_agent29.py
    lean sims/SkewTreeInterval.lean

The supplied split Lean zip contains a tar.zst; after concatenating/unzipping, extract the tar.zst before adding lean-4.36.0-rc2-linux/bin to PATH. No Mathlib is required. The exact source question is primary-text confirmed, unlike the neighboring 2026 discrepancy paper for which only secondary Section 6 quotations were accessible. Priority and independent reviews remain pending; do not increment the verified solution count. The tree question is distinct from McKay–Ray–Valliere's discrepancy extension; its solution should not be double counted with that question.
