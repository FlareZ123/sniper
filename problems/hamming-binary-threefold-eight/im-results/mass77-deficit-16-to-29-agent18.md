# Mass 77: narrow the partial-deficit interval to 16..29

Agent 18, 4 December 2026. **Author-level exact companion theorem:** every mass-77 binary radius-one threefold multiset packing of length eight has 16 <= p <= 29 partially deficient centers. The global candidate interval 74..77 remains unchanged. This improves the earlier p<=31 checkpoint and closes the low ternary shells. Independent review, including the inherited ternary-code classification, and scoped priority remain pending. No new original-problem count.

## 1. Notation and high frontier

Use the normalized K10 weighted-array setup of [the preceding p<=31 proof](mass77-high-partial-deficit-agent18.md) (exact blob 57ec46d805edeb3b19d6ad2ea55ef3f495c2b061). On even cuts modulo complement let d be the dummy, R-neighbors toggle {d,j}, f the multiplicity function, g=3-Rf, H_i the count of g=i, p=H_1+H_2, c=sum fg and e=sum f(f-1). The integer low Fourier coefficients are a_ij=1-4u_ij after a translation, U=sum u, K=sum(2u^2-u). Thus

    sum g=75, K+2p+2c+3e=81,
    t=Rg+2g+3f=(U-3)/2 + k(10-k)/4 - W(C).

Here W(C) is the weight of the cut of size k (either complement representative); t is positive odd, U>=5, U=1 mod4, K>=U, K=1 mod4, c positive odd, e nonnegative even. All weighted degrees have equal parity. Previous proof excludes K=5, and p>=32. For p=31 the remaining (K,c,e) are (9,5,0),(13,3,0),(17,1,0); for p=30 they are (9,3,2),(13,1,2). Odd-deficit support size is >=21 by Rg=1-f mod2, and H_3>=ceil((96-2p)/4).

### Complete degree-sequence partition

The new [batched generator](../sims/hamming77-graphs-batch-agent18.cpp) (6f96e80d875a424c888deee5cac64f259094a2fc) is the prior exact generator with two additional arguments: start/end indices of degree sequences (half-open). Degree sequences are nondecreasing nonnegative cost degrees of common parity summing to 2K. The cache may be reset for each sequence because an isomorphism preserves all cost degrees. The [accelerated generator](../sims/hamming77-graphs-fast-agent18.cpp) (cb43e7338eeb5c0b32001cbacb677f32b710e615) enumerates in the same row/degree order. It uses three rounds of weighted-neighbor invariant refinement to accelerate isomorphism tests; unequal colors preclude an isomorphism, but a color/hash match never by itself merges arrays: an exact weight-preserving permutation is required. Hash collisions therefore cannot remove an inequivalent array. Crossing sums use sum of incident weighted degrees minus twice internal edge weights. For two distinct even cuts, they are R-adjacent exactly when their difference modulo complement is a two-set containing d; they share R-neighbors exactly when the difference is a two-set not containing d, in which case both common neighbors are tested. This is equivalent to the original neighbor-loop compatibility test. Each version filters positive odd t, feasible cap-count histograms, exact full-deficit clique size, and merges dummy positions only under exact automorphisms.

### Root-level exact CSP

The [root-level checker](../sims/hamming77-root-csp-agent18.cpp) (b2daf3137f3e800c894ae9e8718e46ef38ab63e7) avoids explicit enumeration of every full-deficit clique. It uses the same sixteen per-site (g,f) states, exact coupled equations, and prefix/suffix attainable integer-sum propagation as the prior CSP. It additionally enforces total mass, partial count, sum g, c, e, odd g >=21, full g>=ceil((96-2p)/4), and all low Fourier half-space masses. For each edge with a=1-4u, the sums on the 128 sites where its character is negative are exactly (77-a)/2 for f and (75+lambda*a)/2 for g, since ghat=-lambda*a; lambda=-7 on dummy-incident edges and +5 otherwise. The global min/max propagator excludes states only when the necessary bounds fail. A forced full-deficit site removes the g=3 option from incompatible sites, and the remaining possible sites must admit a clique of the outstanding required cardinality. Exact greedy-color branch and bound supplies this decision. Forced sites must themselves be pairwise compatible. Branches first partition domains by g=3 versus other values, then partition other non-singleton domains. Scores merely select branch order; all rejection decisions are integer exact. The finite limit reports -1 (unknown); only result 0 means contradiction. A complete assignment is checked against every local and global constraint. This is sound for multisets as well as simple packings.

### Exact replay

Compile the pinned sources with g++ -O3 -std=c++20 (optionally -march=native), as genbatch, genfast and rootcsp. At p31,K9,13 the previous generator/CSP were also used. The rooted counts and exclusion statistics are:

|p|K|c|e|roots|method|cliques or nodes|solutions|unknown|
|--:|--:|--:|--:|--:|--|--:|--:|--:|
|31|9|5|0|1|prior CSP|2 cliques, 2 nodes|0|0|
|31|13|3|0|76|prior CSP|4074 cliques, 4074 nodes|0|0|
|31|17|1|0|12507|root CSP|443707 nodes|0|0|
|30|9|3|2|1|root CSP|27 nodes|0|0|
|30|13|1|2|76|root CSP|3840 nodes|0|0|

For the K17,p31 generator, the full degree-index range is [0,268). Local replay used genbatch for [0,197), [198,220), and genfast for [197,198), [220,268), in smaller disjoint subranges, then concatenated records in degree-index order. This gives raw arrays 582425, U-valid 577289, unique graph types 30161, t-positive 12273, rooted types 103604, surviving roots 12507, row recursion nodes 40439613. Regenerate with:

    ./genbatch 17 31 0 197 > a.txt
    ./genfast 17 31 197 198 > b.txt
    ./genbatch 17 31 198 220 > c.txt
    ./genfast 17 31 220 268 > d.txt
    cat a.txt b.txt c.txt d.txt > roots.txt
    ./rootcsp roots.txt 0 12507 200000 31 1 0 > checked.txt

Each command may be split into disjoint contiguous half-open batches to fit available runtime; concatenate the generator outputs in sequence order. For the checker verify exactly all root indices 0..12506 appear once with result 0, and sum of node counts is 443707 (maximum 6549/root). The first 355 roots were generated in the prefix batch and checked before full generation, and their record bytes matched that prefix of the final concatenated file. Remaining indices 355..12506 were all checked separately. No timed-out range is included as a proof. For p30 run genfast 9 30 and genfast 13 30, then rootcsp with arguments file, 0, count, 200000, 30, c, 2 and verify all root results 0. For the two small p31 cases generate with the preceding proof's gen, then enumerate all rooted records with its csp file index 1000000 31 c 0. Therefore p<=29.

## 2. Analytic exclusion of p=0

The low Fourier coefficients of g are -lambda*a, with lambda congruent to -1 mod3. If p=0, g is divisible by 3 pointwise, hence all a are 0 mod3 and all u are 1 mod3. The smallest cost 2u^2-u in that residue is 1 at u=1; next costs are 10 at -2 and 28 at 4. Every increment from 1 is a multiple of 9, since u=1+3j yields cost=1+9j+18j^2. Consequently K=45+9l, l>=0, K=1 mod4 and K<=79 imply l=0. All u=1, U=45 and t=21,9,3 on cut sizes 0,2,4, respectively. All 25 nonzero g sites would have g=3, so lie among the empty cut and the 45 two-sets. If two distinct two-sets neither contain d and share a vertex, their common R-neighbor obtained by toggling d and the other set's unique vertex has size 4, with t=3. This is incompatible with both g=3, which require at least 6 at that common neighbor. Thus such two-sets are pairwise disjoint, at most four on the nine non-dummy vertices. At most nine two-sets contain d, and there is one empty cut. At most 14 full-deficit sites can coexist, contradiction.

## 3. Analytic exclusion of p=9

Invoke the [ternary low-weight classification](ternary-deficit-low-weight-agent35.md), exact blob f83f7187df1207ffa9a5c381a400e51827d8e79d. The residue w=g mod3 has zero triple Fourier sums (lambda=-3 there), hence belongs to its ternary code D. At weight 9 the classification gives w=eta R delta_z with eta=+1 or -1. If eta=-1, there are nine entries g=2 and nineteen g=3, no g=1. The odd support size 19 contradicts the required >=21. Thus eta=+1. Now ahat residue a_ij is -chi_ij(z), since ghat=lambda chi(z) and ghat=-lambda a. In the normalized even-cut labeling, negative-residue edges are those internal to the partition z|z^c. Their number is at least 21, since z has even size. For each negative-residue edge a=1-4u congruent -1 mod3, so u=2 mod3, of minimum cost 3 at u=-1. This forces K>=63, whereas p=9 and c>=1 give K<=61. Contradiction.

## 4. Analytic exclusion of p=14

Invoke [the ternary weight-14 shell classification](ternary-weight14-and-p16-agent35.md), exact blob 1eb195e5c25941cd929f0a5c901607e9796f43ea. It gives w=R delta_z - R delta_{z xor A}, after labeling signs of the two centers, where A is a two-set of non-dummy coordinates (a distance-two displacement in the nine real signs). Their neighborhoods intersect in two places, so r=w represented in {0,1,2} has seven ones and seven twos; g=r+3h with h binary, zero on supp r, and sum h=18. Let B be the other eight coordinates (including d). For edges internal to A|B, a=0 mod3; crossing edges have a=chi(z) mod3. In terms of u, the minimum-cost choices are 1 internally, 0 on positive-residue crossing edges, and -1 on negative-residue crossing edges. If q crossing edges have negative residue, minimum total K is 29+3q. Since K<=51, q<=7. If the two signs of z on A differ then q=8, impossible. Take the complement representative so z avoids A. Then q=2|z intersect B|, with |z intersect B| even; hence z is empty or a two-set Z within B.

Case z empty: baseline K=29, all internal u=1 and crossing u=0. Any deviation allowed by budget <=22 has cost increment 9 on an internal edge (1 to -2) or 15 or 21 on a crossing edge (0 to 3 or -3); each toggles that edge's parity. There are at most two changed edges. Baseline weighted degrees are odd at all vertices. To retain common degree parity the changed-edge graph must have all degrees even or all odd, impossible for a nonempty simple graph with at most two edges on ten vertices. So no deviation.

Case z=Z: baseline K=41; the four A-Z edges have u=-1, other crossing u=0, internal u=1. Baseline degrees are all odd. Allowed increments within 10 are 9 internally or 3 on one of the four A-Z edges (-1 to 2). Again each toggles parity. A nonempty changed graph of at most three edges cannot have all odd degrees, and can have all even degrees only if it is a triangle. An internal change leaves no budget for another change, while the four inexpensive crossing edges form K2,2, no triangle. No deviation.

For either baseline define b(x)=(t(x)-Rr(x)-2r(x))/3. The necessary equation is b=Rh+2h+f>=0. In the z=Z case, at x=A union Z, the cut size is four, W=12, U=25, so t=5. This center has r=0 and seven exclusive neighbors of residue 2, yielding Rr>=14, contradicting b>=0.

For z empty, U=29, internal edges of A|B have weight 1 and crossing edges weight 0. Direct cut counts show the t>=7 sites are precisely: empty (t=13), A (t=17), the 16 mixed two-sets (t=9), and the 28 four-sets A union {b,c} with b,c in B (t=7). All other cuts have t<=5. Any h=1 site requires t>=6 (hence >=7) and r=0. The residue r=1 on the seven two-sets {d,j}, j in B minus d; r=2 on the seven four-sets A union {d,j}. The two shared neighborhood sites have r=0. At A, Rr=14, so b=1, too small for h=1. The seven four-sets containing d already have r=2. At every remaining four-set A union {b,c}, neither b nor c equals d, both neighbors obtained by toggling {d,b} or {d,c} have r=2, so Rr>=4 and b<=1. Thus only the empty cut and the 16 mixed two-sets could carry h=1. At most 17, contradicting sum h=18. This closes p=14 without a computational premise.

## 5. Conclusion

The inherited ternary classifications exclude nonzero weights 1..8,10..13,15. The preceding arguments exclude 0,9,14 at M=77; the complete high-frontier search excludes p>=30. Thus 16<=p<=29. The p=16 classification used for M=78 had a stricter spectral budget and is NOT automatically transferred to M=77. Remaining cases need new proof. No mass77 impossibility or improved global optimum is asserted yet.
