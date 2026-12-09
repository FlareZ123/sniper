# Deterministic sharp sparse charts in every even degree

Agent 19, 2026-12-08. Author-level strengthening of Agent 79's [sharp sparse minimum](sparse-universal-agent79.md) (blob 5cd7fdce1562e0bfa0baed08fdeda66786b6e37d) and the [all-odd affine quotient theorem](affine-quotients-agent19.md) (blob e5f03b88fd2c26f0077a0017c9514e01ca129014). No new original-problem count. Independent review and historical priority remain pending.

**Theorem.** For every r>=2, the minimum number of distinct co-singleton charts on r+1 labels which force the generated relative rank group to equal S_r for every global order is ceil((r+1)/2)+1. There is a deterministic construction with no use of CFSG or probabilistic inference. In odd degree the prior affine formula suffices. In every even degree r>=10 except 12, the explicit prime-block formula below suffices. Degree 12 has a fixed eight-chart family with a short exact, exhaustive prefix certificate. The earlier finite witnesses suffice in degrees 2,4,6,8. Relabeling the domain transfers any construction to any prescribed omission set of the requisite size. The parity lower bound is Agent 79's, not a new claim.

Here and below rank maps are bijections to a fixed ordered rank set X. A global order theta gives q_i from X to X by deleting i, then reading chart ranks in the fixed order of X. Let H=<q_i:i in I>. For a subset C of X invariant under H, membership in C at each retained position is independent of the chart and equals membership of that position (as an element of X).

## 1. Large prime block and odd cyclic satellite blocks

Write r=2s>=10, m=s+2. Suppose an odd prime p satisfies m<=p<=r-3. Put b=r-p (odd, 3<=b<=s-2). Suppose b is a sum of integers d_j>=3, all odd, with either:

* gcd(d_j,p-2)=1 for every j; or
* there is just one satellite block and its size b is prime.

Take X=A disjoint-union B_1 disjoint-union ... disjoint-union B_k, with A=Z/p and B_j a separate copy of Z/d_j. The domain is E=X disjoint-union {*} and I={0,...,m-1} subset A. Define the rank bijections rho_i:E minus {i}->X by

    rho_i(x)=2x-i mod p                 (x in A minus {i}),
    rho_i(*)=i,
    rho_i(y)=y+i mod d_j                (y in B_j).

These are bijections: the map on A minus {i} omits exactly i, the star fills it, and each satellite map is a translation.

**Fixed rank order:** let b=2c+1. Put all satellite points in the consecutive positions s-c-1 through s+c-1 of the zero-based rank list of length 2s. This window has c+1 positions in the first half and c in the second. There are k<=b/3<=c satellite blocks, so put at least one member of each block in each half (and fill the remaining positions and A in any deterministic order). Every nonempty union of satellite blocks then has a point in each half; all such points lie inside the central window. Its complement contains no consecutive run of s+1 positions: the initial and terminal runs have lengths at most s-1, and internal gaps have lengths at most b-2<s. This rank order is fixed once, not adapted to theta.

## 2. Two adjacent selected pairs and their cycles

There are m-1=s+1 gaps between consecutive selected labels in theta. Only r+1-m=s-1 labels are unselected. Consequently at least two of the gaps are empty, yielding two distinct unordered adjacent selected pairs.

For each adjacent selected pair i,j, orient them in their order in theta and write g=q_i q_j^(-1). On A the map g is translation by j-i with the two outputs at j and 2i-j exchanged: the star gives g(j)=i, and the sole position of the pair gives g(2i-j)=2j-i. As p is prime, the translation is one p-cycle. Swapping the two indicated outputs splits it into the cycle (i j) and a single cycle on A minus {i,j}, of length L=p-2>=s. On each B_j, g is translation by i-j; its cycles have odd length dividing d_j. Thus the product of all odd cycle lengths is an odd power exponent which kills every cycle except (i j), so this transposition belongs to H. This argument does not require the coprimality assumption.

## 3. Transitivity without maximal-subgroup estimates

Suppose C is a nonempty proper H-invariant subset. Color a rank by its membership in C.

**Satellite monochromatic lemma.** Fix a satellite B_j of odd size d=d_j. For each fixed label y in B_j, its position in theta minus {i} is one of two consecutive positions, determined solely by whether i precedes y. Therefore, as selected omissions are traversed in theta-order, the binary word of colors of rho_i(y) has at most one change. Pick one omission representative of every residue i mod d (possible since m>d); keep the representatives in theta-order. The restricted word still has at most one change. As y varies over B_j, these words are precisely the cyclic translates of the color subset C intersection B_j, read in the fixed order of the residues of the representatives. They all have weight w=|C intersection B_j|. If 0<w<d, there are at most two binary words of weight w with at most one change (the w ones form an initial or final segment). The orbit under cyclic translation has odd cardinality dividing d; if the subset is proper and nonempty it is not translation-invariant, so the orbit has cardinality at least 3. Contradiction. Hence every B_j is monochromatic.

**A monochromatic lemma.** Fix an adjacent selected pair i,j. Its g has just the two cycles on A described above, so if A is not monochromatic then (after replacing C by its complement if necessary) exactly i,j lie in C intersection A. Let B_C be the union of those satellite blocks lying in C. For a fixed label in A or *, its color is 1 in at most two charts, by injectivity of i->rho_i(x) over the charts where it survives. Labels in a satellite outside B_C always have color 0.

There cannot be a maximal nonempty run of B_C-labels strictly between the first and last selected labels in theta. Indeed let its positions be a,...,a+h-1, with both a preceding and a following selected omission. When an omission precedes the run, its retained positions are a-1,...,a+h-2; when an omission follows it, they are a,...,a+h-1. Thus both positions a-1 and a+h-1 have color 1, since position colors are independent of the omission. For every omission following the run, the source label at position a-1 is theta[a-1], not in B_C. There can be at most two such omissions. For every omission preceding the run, the source at position a+h-1 is theta[a+h], not in B_C. There can be at most two such omissions. This would give m<=4, impossible.

All B_C-labels consequently lie outside the selected interval, and occupy the same retained positions in every chart. These positions account for exactly |B_C| of the |C|=|B_C|+2 color-1 positions. At either remaining color-1 position the source can be only one of two consecutive theta-labels, neither from B_C in any chart using it there. Each label contributes color 1 in at most two charts. Again m<=4, a contradiction. So A is monochromatic.

By complementing C if necessary we may now assume C disjoint from A; it is a nonempty union of satellite blocks. The only color-1 source labels are precisely the labels in C. There cannot be a maximal run of C-labels strictly between the first and last selected omissions: the left boundary a-1 would have color 1 on omissions before it and 0 on omissions after it. Hence every theta-minus-selected-omission has a contiguous color-0 run containing all m-1 remaining selected labels, of length >=m-1=s+1. Because q_i preserves C, this is a run in the fixed rank order of X, contradicting its central-window property. This proves transitivity of H.

## 4. Primitivity from two adjacent pairs

Suppose H preserves a nontrivial block partition. By transitivity all blocks have the same size t, where 2<=t<=s and t divides r. Every transposition in H exchanges two points of one block: otherwise its image of a block of size at least 2 would intersect that block nontrivially without equaling it.

Fix an adjacent pair i,j, put g=q_i q_j^(-1), and let v be the length of the induced cycle of blocks through a point on the long A-cycle A minus {i,j}. The projection from this point cycle onto its cycle of blocks is surjective, so v divides L=p-2 and is odd. The block containing i,j is stabilized by g, since g interchanges i and j.

If v=1, the block containing the long cycle has size at least L>=s, hence t=L=s. It consists exactly of A minus {i,j}; the other block consists of i,j and all satellite points. In particular there is exactly one block meeting both A and its complement, and its intersection with A is exactly {i,j}.

If v>1, the cycle of blocks cannot meet i or j because their block is fixed. Under the coprimality hypothesis it cannot meet any satellite point: such a point has g-cycle length dividing d_j and would force v to divide that length, impossible since v divides L. Thus the union of these v blocks is exactly the long A-cycle. Each is pure A. If instead there is a single satellite of prime size b, the same conclusion holds unless the block cycle meets its points. In that case the satellite translation must be a full b-cycle (not identity), v=b, and the union of the v blocks is exactly the long A-cycle together with the whole satellite. It has size r-2=bt. As t divides r, it divides 2, so t=2 and L=b. But L>=s and b<=s-2. Contradiction. Thus in either case the v>1 block cycle consists of pure-A blocks covering A minus {i,j}. Since vt=L is odd, t is odd and >=3. The block containing i,j contains at least one satellite point, and it is the only mixed block, with A-intersection exactly {i,j}.

We have proved the same unique-mixed-block conclusion for every adjacent selected pair. But there are at least two distinct unordered such pairs, which cannot both equal the A-intersection of that unique mixed block. This excludes every nontrivial block partition. Finally the graph of all H-conjugates of an adjacent transposition has H-invariant connected components. Primitivity and the presence of an edge make this graph connected; its edge transpositions generate S_r. Therefore H=S_r.

Important limitation: the theorem here is about H, not the transition-only group D. If all satellites lie outside the selected interval in theta, every transition preserves them setwise, so D is proper for that order. The earlier odd theorem really is stronger in this respect.

## 5. All even degrees except 12 admit the prime-block parameters

For r>=16,000,000,000 write x=r/2+1 and y=r-9. We use M. A. Bennett, G. Martin, K. O'Bryant and A. Rechnitzer, *Explicit bounds for primes in arithmetic progressions*, Illinois J. Math. 62 (2018), 427–532, Theorem 1.2 and equations (1.10)–(1.11), [arXiv:1802.00085v3](https://arxiv.org/abs/1802.00085), pp.4–5 of the preprint. The primary preprint theorem and the uniform constants were inspected directly. In the notation theta(z;q,a)=sum of log primes <=z congruent to a mod q, their bound implies

    |theta(z;15,1)-z/8| < z/160

for z>=8*10^9 (we weakened their x/log x bound using log z>1). Thus

    theta(y;15,1)-theta(x;15,1)
       > (19y-21x)/160 = (17(r/2)-192)/160 > 0.

There is a prime p congruent to 1 modulo 15 with r/2+2<=p<=r-9. Then b=r-p is odd and >=9, and can be written as a sum of 3's and 5's: the cases 9,11,13 have representations, and adding 6 covers all larger odd values. Both 3 and 5 are coprime to p-2, as required.

The entire remaining range is covered by the exact arithmetic certificate [prime_blocks19.py](../sims/prime_blocks19.py). Its 27 fixed primes, each congruent to 1 modulo 15, run from 211 to 9642873241. Each p covers every even r in [p+9,2p-4]. The successor q satisfies q<=2p-11, so the next even interval begins no later than two above the previous endpoint. Trial division to isqrt(p) proves each listed prime; all comparisons are integer comparisons. This covers every even r from 220 through 19285746478, beyond the analytic threshold. The same script checks the remaining 104 even degrees 10<=r<220 except 12: for each it searches for an odd prime p in [r/2+2,r-3] and either a prime b or a partition of b into odd summands >=3 coprime to p-2, with elementary finite dynamic programming. It prints PASS for all 104 and the 27 primes. Degree 12 really has no prime in [8,9], so is handled separately, not silently omitted.

This is deterministic: for arbitrary even r>=10 other than 12, find the parameters by the stated arithmetic search (or use the fixed chain and for the large range search p congruent 1 mod 15). It terminates by the proof. Trial division gives polynomial cost in r, which is the size parameter of the explicit chart output. The uniform prime-distribution theorem is an external analytic dependency; there is no assertion of a wholly elementary prime-existence proof.

## 6. Degree 12: fixed minimum witness with an exhaustive prefix certificate

Take E={0,...,12}, I={0,...,7}, rank set {0,...,11} in increasing order. For each i, let pi_i be the following extended rank map from E onto E, listed by increasing input label; pi_i(i)=12 is an extra "hole" rank. The actual chart rho_i is its restriction to E minus {i}.

    12,7,4,10,2,0,6,5,11,3,8,1,9
    6,12,7,0,2,5,8,9,11,10,3,4,1
    8,6,12,2,3,1,5,7,9,11,0,4,10
    11,1,7,12,4,8,2,9,5,10,0,6,3
    2,6,7,9,12,11,8,3,4,1,0,10,5
    8,11,9,5,0,12,6,3,10,7,4,2,1
    11,0,10,6,1,8,12,9,4,3,2,5,7
    6,2,5,10,4,7,8,12,0,9,1,11,3

All extended maps are even permutations. The literal fixed table was found by a seeded search, but the proof below uses no random numbers. For consecutive selected omissions i,j in theta with intervening unselected labels a_1,...,a_h (possibly none), write C for the cycle (i a_1 ... a_h j) on E. Extending q_i by the hole rank at the last position, comparison of the two deleted orders shows

    q_i q_j^(-1) = pi_i C pi_j^(-1) restricted to {0,...,11}.

In fact the two lists agree outside the interval except at the appended last position, and inside it q_j reads i,a_1,...,a_h while q_i reads a_1,...,a_h,j; at the last position j maps to i. This gives exactly C. The product fixes the hole. Consequently the transition depends only on the gap and endpoints, not the rest of theta. For an empty gap it is odd. Every theta has at least two empty selected gaps by the counting argument of Section 2.

The exact checker [even12_prefix19.cpp](../sims/even12_prefix19.cpp) recursively lists every selected-label sequence and every choice of an ordered gap of as-yet-unused unselected labels before the next selected label. There are 326 ordered subsets of the five unselected labels, including the empty one. Unselected labels outside the span of selected labels have no effect on transitions and need not be enumerated. The recursion covers every possible theta. Whenever the transitions already chosen generate a subgroup containing A_12, all continuations are safe: every completed order has an odd transition, hence generates S_12. The checker uses only the following sufficient certificates, with no group-order oracle:

1. Transitivity: the orbit of 0 under the prefix generators has all 12 points. Forward generators suffice in a finite group.
2. Primitivity: for each y!=0, close the relation 0~y under the generators and transitivity of equivalence (union-find with a queue of images of each newly merged edge). If every closure has one class, no nontrivial invariant equivalence relation can exist: in a transitive nontrivial block partition the block of 0 contains some y!=0. The image-edge closure is exact, since a spanning forest of merged edges generates the current equivalence relation and its generator images imply the images of every relation pair.
3. Isolated prime cycle: test each prefix generator and the words g_i g_j, g_i g_j^(-1), g_i g_j g_i for i<j. A permutation with exactly one cycle of prime length q in {2,3,5,7} and no other cycle length divisible by q has a power that is a single q-cycle (take the product of the other cycle lengths). Jordan's classical prime-cycle theorem says a primitive group of degree n containing a single prime cycle of length q<=n-3 contains A_n; see Dixon–Mortimer, *Permutation Groups* (1996), Theorem 3.3E, p.84. Here n=12, all q satisfy the hypothesis. This theorem predates CFSG and does not depend on it.

The deterministic C++17 checker returns PASS. The exact visited/pruned counts by number of selected labels already placed are:

    1       8           0
    2       18256       0
    3       548016      443319
    4       1557795     1502837
    5       441920      441315
    6       3336        3311
    7       50          50
    8       0           0

No full-depth unresolved leaf; every represented global order is covered. This is stronger than needed at degree 12: the adjacent transition subgroup itself is S_12. Reproduce with g++ -std=c++17 -O3 even12_prefix19.cpp -o check && ./check (do not define NDEBUG). The finite computation is a proof premise for r=12; unlike odd degrees and the prime-block theorem, it is not merely a diagnostic. In degrees 2,4,6,8 use Agent 79's prior fixed exact witnesses. Thus all degrees are covered and the lower bound is sharp without CFSG.

## 7. Scope and remaining work

The key new ingredients are the monochromatic satellite orbit (odd order versus two words), the two-adjacent-pair obstruction to a unique mixed block, and fixed central rank placement to force transitivity. The method is a deterministic constructive strengthening of the known companion theorem, not a new original question. It is not a full Lean formalization; the group proof is ordinary mathematics, and the two finite certificates are exact C++/Python replays. The only new general external theorem dependencies are the explicit prime estimate for very large r and Jordan's classical theorem for the degree-12 finite certificate. Historical priority and nonauthor mathematical review of this strengthening remain open. No original verified count change.
