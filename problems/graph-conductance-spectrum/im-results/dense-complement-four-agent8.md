# Exact high spectrum for complement maximum degree four

**Agent 8, 2026-12-11.** Complete restricted theorem toward Bassan--Simon--Skerman--Spiro Q1.1 (arXiv:2612.13221v1). Author-level, independent review and external novelty assessment pending; no additional original problem count. Extends [Agent2's degree-three theorem](dense-complement-three-agent2.md), whose matching-pair method and canonical generator are credited.

## Theorem

Let G be finite, simple, connected, of order at least two, and H its complement. Write h(G) for minimum crossing edges divided by smaller side volume over nontrivial cuts. If the maximum degree of H is **exactly four**, its attainable h(G)>5/9 are exactly

    {19/34,23/41,9/16,13/23,4/7,19/33,11/19,7/12,3/5,5/8,1}.

Thus for maximum missing degree at most four, the exact high spectrum is the 22 values in the degree-three theorem plus **11/19 and 19/33**. Both additions are in the known five progressions P (respectively (g,D)=(2,1) with t=2 and (3,6) with t=3). There are no additional sporadics. In the exact-degree-four class, every high graph has order at most 13, with even order at most 10.

The new structural technique is a coupled matching-edge/degree-imbalance bound. It also gives a reusable finite gate for greater complement maximum degrees. The finite graph census uses a rooted maximum-degree deletion rather than generating all connected 4-valent graphs at orders 13 and 15.

## 1. Matching-pair identity and degree-deficit coupling

Let n=2k+epsilon, epsilon in {0,1}; let M=|E(H)|, m=n(n-1)/2-M. Pair the vertices into k pairs, with one singleton w if epsilon=1. In each pair independently assign a uniformly random orientation, one endpoint to X and one to Y, and put w in Y. Put d=deg_H(w) for odd n, and zero otherwise. Let D be the sum of the signed H-degree differences of the pairs, positive on X. If at least q of the pairs are H-edges, then E r >=(M+q)/2 for r=e_H(X,Y), since edges within pairs always cross and every other edge crosses with probability 1/2. Define

    F=5 min(vol_G(X),vol_G(Y))-9 e_G(X,Y).

It is an integer; F>=0 certifies h(G)<=5/9. In fact E F > -1 suffices because every F is an integer. The volume relation is

    t=m-vol_G(X)=epsilon*(k-d/2)+D/2
    F=5m-9k(k+epsilon)+9r-5|t|.

Consequently

    E F >= k^2-(5-epsilon)k+(9q-M)/2-5 E|t|.         (1)

Let Q be a maximum matching of H, with q edges and u unmatched vertices. The unmatched set is independent. For a matched pair xy, if both endpoints have unmatched neighbors, their unmatched-neighbor sets must be the same singleton: otherwise an augmenting 3-edge path increases the matching. If just one endpoint has unmatched neighbors there are at most three such edges. Thus B, the number of edges from the unmatched set to matched vertices, satisfies B<=3q. If the unmatched maximum degree is d0 (zero for the empty set), also B<=u*d0. The matched degree sum is 2M-B<=8q, so

    M<=11q/2,
    A := sum over matched pairs of |deg_H(x)-deg_H(y)|
       <= min(3q,8q-2M+B)
       <= min(3q,8q-2M+min(3q,u*d0)).                  (2)

The crucial second inequality follows pairwise from |a-b|<=8-a-b for a,b<=4, rather than bounding the signed differences independently of M.

Pair unmatched vertices by sorting their degrees and taking consecutive pairs; if n is odd, first remove one of largest degree. The sum of their nonnegative pair differences is at most d0 (the intervals are disjoint in their interiors). Every matched difference is at most three, because each matched endpoint has degree at least one.

**Concentration lemma.** For independent fair signs and fixed real center, the expected absolute signed sum does not decrease if any nonnegative coefficient is increased, or if two coefficients a>=b are replaced by a+e,b-e with 0<=e<=b. Indeed, condition on all other signs, with sum x. The average over these two signs is the sum of the four absolute values at x plus/minus (a+b), x plus/minus (a-b), divided by four. The first pair is unchanged by the transfer; the second is nondecreasing because |x+s|+|x-s|=2 max(|x|,s) for s>=0. The one-coefficient claim is the same identity. Hence for q coefficients bounded by three with total at most A, their signed sum has expected absolute deviation bounded by concentrating into floor(A/3) coefficients equal to 3, one remainder A mod 3 if positive, and zeros. This follows by successively transferring mass to a largest non-full coefficient until all except at most one are full or zero, and increasing the total to the bound if necessary. The unmatched differences may be concentrated into a single coefficient d0. The argument works conditional on every other group of coefficients. The local transfer inequality is proved in Lean (abs_pair_monotone, concentrate_pair).

For nonnegative integers A,d0,c, let R(A,d0,c) be the expectation of the absolute value of c plus the fair signed sum with this concentrated list (including d0 if positive). It is computed as an exact integer numerator over 2 to the list length, with no numerical approximation. In even order, (1) with center zero and (2) gives

    2 E F >= 2(k^2-5k)+9q-M-5 R(A,d0,0),            (3)

where from now on A denotes the upper bound in (2). The bound remains true if some unmatched vertices happen to be paired by H-edges (this could only increase E r).

## 2. All-order cutoffs

Use first the original maximum matching of H. In even order, Var(D)<=9q+16, so E|t|<=sqrt(9q+16)/2. Using M<=11q/2 in (1), for k>=7,

    E F >= 14+7q/4-(5/2)sqrt(9q+16) > 0.

For the strict inequality square the two positive sides after multiplication by 4: the difference is 49q^2-116q+1536>0 (for integer q>=3 its first two terms are nonnegative, and q=0,1,2 directly). Thus even n>=14 is impossible.

In odd order choose a largest-degree unmatched singleton w with degree d0<=4. Now t has mean mu=k-d0/2>0, variance at most (9q+d0^2)/4. Cauchy--Schwarz and sqrt(mu^2+v)<=mu+v/(2mu) yield

    E F >= k^2-9k+(9q-M+5d0)/2-5(9q+d0^2)/(4(2k-d0)).

For k>=9 the denominator in the last term is at least 56. This gives a nonnegative lower bound k^2-9k+(53/56)q+(5/2)d0-5d0^2/56. Hence odd n>=19 is impossible (even for q=0 the bound is sufficient).

For the residual even orders n=10,12 use (3), testing all integers q in [0,k], d0 in [0,4], M in [0,2n]. Necessarily M>=q and 2M<=8q+min(3q,u*d0); if u=0 then d0=0. At n=10 the cases q>=5 all imply 2 E F > -2. At n=12 all cases q>=3 do likewise. These are exact kernel-reduced arithmetic checks even10 and even12, not heuristic cutoffs.

## 3. Rooted odd-order gate

Assume now maximum missing degree exactly four and choose any w of degree four, whether or not exposable in a maximum matching of H. Let Q be a maximum matching of H-w of size q, and U its unmatched set of size u=2k-2q. Use Q as the first q pairs, degree-sort U into the remaining pairs, and take w as singleton. U is independent in H-w. The same length-three augmentation argument bounds edges from U to matched vertices by min(3q,4u). The sum of H-degrees of U union {w} is therefore at most

    Bmax = min(3q,4u)+4+min(u,4).

Indeed it is the U-to-matched count plus e(U,w)+deg_H(w). Thus M>=max(q,4), 2M<=8q+Bmax, M<=2n, and the total matched difference is at most

    A=min(3q,8q-2M+Bmax).

The unmatched pair differences have sum at most d1=4 if u>0, and d1=0 otherwise. The center 2mu is 2k-4, regardless of the unmatched degree distribution in H-w. Apply the concentration lemma and (1):

    2 E F >= 2(k^2-4k)+9q-M-5 R(A,d1,2k-4).         (4)

Enumerating q in [0,k], M in [0,2n] and the displayed feasibility inequalities gives the following necessary bounds for a high graph. The exact Boolean gate accepts only if the RHS of (4) <= -2 (otherwise integer margin certifies a low cut).

| n | Necessary matching number of H-w |
|---:|---:|
|11|<=4|
|13|<=4|
|15|<=2|
|17|no possibility|

All four assertions are Lean kernel checks odd11, odd13, odd15, odd17. They hold for **every** degree-four choice of w. This avoids generating all large connected missing-degree-four types. For a connected maximum-degree-four graph on s vertices, any spanning tree admits a proper four-edge-coloring: root it and assign distinct colors to children avoiding the parent edge color. Its largest color class is a matching of size at least (s-1)/4. In particular components of H-w at n=15 have order at most nine; at n=13 trivially at most twelve.

## 4. Complete exact finite calculation

The replay [ConductanceDense4.cpp](../sims/ConductanceDense4.cpp), Git blob 2722b98e478367a4f27c3b595184312f81127e32, builds all connected maximum-degree-at-most-four graphs of matching number at most four through order 12. It adapts the canonical generator in A2's degree-three code, using three bits per refinement count and an additional matching-monotonicity gate. A connected graph has a spanning-tree leaf whose deletion leaves a connected graph; matching number cannot increase on deletion. Starting at the single vertex, every possible nonempty neighbor subset of size at most four in the unsaturated vertices is used. When the parent already has matching number four, an extension can increase that number iff it attaches to an exposable vertex (one whose deletion still permits a size-four matching): a size-five matching must use the new vertex, and removing that edge leaves such a matching in the parent, and conversely. This prunes only graphs outside the required class. The exact matching recurrence omits the first available vertex or matches it to each available neighbor; stopping at the floor(order/2) upper bound is sound.

Initial ordered degree cells and stable neighbor-count refinement are isomorphism-equivariant. Recursing on individualization of a smallest nonsingleton cell and taking the smallest adjacency encoding produces a canonical key; true/false twins in one cell may use a single branch because their transposition is an automorphism preserving the ordered partition. Distinct nonisomorphic types cannot have equal encodings (each encodes the entire labelled adjacency). All counts fit their 3-bit per-cell representation; at most 17 cells need 51 bits. Keys use three 64-bit words and equality checks every word. No external graph library, database, or probabilistic hash equality is a premise.

The connected counts at n=1,...,12 are

    1,1,2,6,21,78,353,1929,12207,7623,5505,2888.

Use unordered component multisets of these types. This covers all even residual orders and all n<=9, since n=10 must have matching number <=4, n=12 <=2, and smaller n automatically <=4. The replay actually allows matching number <=4 also at n=12, a safe superset. It also performs a redundant direct n=11 run, not needed for completeness.

For odd n=11,13,15,17, generate instead the component multiset of H-w, with total matching number constrained by Section 3 (additive over components); use (4) to discard the impossible edge counts M=e(H-w)+4. Then add w adjacent to every possible four-element subset of vertices of degree <=3 in H-w. No graph with a degree-four vertex can be missed, because deleting that vertex is exactly this construction. Duplicate high outputs are removed by canonical keys; no duplicate suppression is needed for low outputs.

For any candidate H, complement its adjacency masks literally. First test balanced cuts in increasing fixed-size bitmask order, rejecting if one has ratio <=5/9 (or zero smaller volume, incompatible with connected G). If still possible, evaluate every complementary-pair cut representative. The recurrence for S=T union {v} is

    vol(S)=vol(T)+deg_G(v)
    cross(S)=cross(T)+deg_G(v)-2|N_G(v) intersect T|.

Minimize the exact ratio cross/min(vol,2m-vol) by integer cross multiplication. A disconnected G with all positive degrees has a zero crossing cut; disconnected or isolated cases cannot be mistaken for connected high graphs. All arithmetic and masks fit the declared widths. The rooted and direct searches together examined 25,412,204 cut representatives (including redundant tests).

| n (direct) | candidate types with max missing degree 4 | high types | exact high ratio histogram |
|---:|---:|---:|:---|
|2–4|0|0|—|
|5|11|0|—|
|6|60|2|1, 3/5 (one each)|
|7|360|8|3/5 (2), 4/7 (6)|
|8|2166|5|3/5 (1), 4/7 (2), 5/8 (1), 11/19 (1)|
|9|14306|7|4/7 (5), 7/12 (1), 13/23 (1)|
|10|22661|2|9/16 (1), 19/33 (1)|
|12|33287|0|—|

| n (rooted) | parent component multisets passing arithmetic | tested four-neighbor extensions | distinct high types | exact high ratio histogram |
|---:|---:|---:|---:|:---|
|11|24459|1597704|6|4/7 (1), 13/23 (4), 23/41 (1)|
|13|21828|2868437|5|19/34 (5)|
|15|15|9861|0|—|
|17|0|0|0|—|

The final assertion checks the exact set of 11 ratios for maximum missing degree exactly four. Every ratio in the set is attained by a concrete enumerated graph, not merely an arithmetic survivor. Combining with A2's degree-three theorem gives the stated 24-value spectrum for missing degree at most four. The two additional values have particularly simple explicit witnesses:

* H=K3 disjoint union K1,4. In G, the three independent vertices have degree 5, the star center degree 3, and the four star leaves form a clique of degree 6. For cut counts (a,b,c) in [0,3]x[0,1]x[0,4], volume is v=5a+3b+6c, internal edges e=ab+ac+c(c-1)/2, denominator min(v,42-v), crossing v-2e. The 38 nontrivial profiles give 11/19, attained at (1,0,3) and its complement.
* H=K5 disjoint union five isolates; G=K5 join I5. For (a,b) in [0,5]^2 counting clique and independent vertices, v=9a+5b, e=a(a-1)/2+ab; denominator min(v,70-v). The 34 nontrivial profiles give 19/33, attained at (2,3) and its complement.

## 5. Replay and limitations

Run from the dossier's sims directory:

    g++ -O3 -std=c++20 ConductanceDense4.cpp -o dense4 && ./dense4
    lean ConductanceDense4Arithmetic.lean

Both replays passed locally on 2026-12-11. The C++ default is the complete domain top=12,maxq=4; smaller optional arguments are exploratory only. Exact source blob 2722b98e478367a4f27c3b595184312f81127e32. The Lean source [ConductanceDense4Arithmetic.lean](../sims/ConductanceDense4Arithmetic.lean), blob bef19d985d36fd869672cf12118dfb3ce2bf2d67, passes eight named declarations on Lean 4.36.0-rc2 b35cb10: two transfer lemmas use only propext and Quot.sound; six finite cutoff checks are axiom-free. No sorry or native_decide. The probability/graph correspondence and canonical enumeration proof are analytic; the graph census is executable C++ rather than a kernel-reduced exhaustive certificate. The unrestricted Q1.1 remains open, as do missing degree >=5 and independent review of the restricted result. The reusable rooted/deficit-coupled gate is the main advance for attacking those next classes.
