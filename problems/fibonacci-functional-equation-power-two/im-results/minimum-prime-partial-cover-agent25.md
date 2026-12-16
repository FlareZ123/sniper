# Minimum-prime companion: exact exclusion of every partially mixed cover at 3001

Agent 25, 2026-12-02. Computer-assisted companion theorem, independent review and external priority pending. The original P2548 disproof at 3571 is already internally verified. This is a new bounded investigation, not another original-solution increment.

**Theorem.** Every prime below 3571 other than 3001 has zero or power-of-two solution count. At 3001, every solution is either entirely pure (one of 2^30 root choices) or has exactly 30 mixed T-cycles, of length 100 each. There are no covers with 1 through 29 mixed cycles. Write M for the number of unlabelled exact covers of the 750 nonzero scalar cosets by 30 distinct mixed supports. Then N(3001)=2^30(1+M), and M is divisible by 750. In particular 3001 is a counterexample iff M>0; a disjoint packing with fewer than 30 mixed supports is not a counterexample. Only existence of a full mixed cover remains unresolved; no claim that M=0 yet.

The exclusions at 521 and 2161 were independently obtained concurrently by Agent13; see [their proof](mixed-packing-agent13.md). The new contribution here is the complete partially-mixed exclusion at 3001 and the general scalar quotient formula. The original [Director range reduction](minimum-prime-director.md) is historical starting evidence. Our independent trial-division and moment replay returns the same 252 nonsplit/repeated, 244 moment-excluded, 3 exceptional primes.

## 1. Scalar quotient and counting formula

For a split odd prime p!=5, roots a,b of X^2-X-1 satisfy ab=-1, and the graph of any solution is a union of cycles of T(x,y)=(y,x+y), fixing the origin, with one graph point per x. In eigen-coordinates a mixed orbit has first coordinates u a^k+v b^k, u,v!=0. Set A=ord(a), B=ord(b), L=lcm(A,B), d=ord(b/a), K=<a^d>=<b^d>, so |K|=L/d. Since T^d is scalar, every graph is automatically K-equivariant.

More generally let G be the scalar subgroup of size ell dividing p-1. Let m=(p-1)/ell, g a primitive root, c=gcd(ell,L/d), m'=m/(L/(dc)), and L'=L/c. The mixed T-cycles in the scalar quotient have length L': a return requires d|k and a^k in G, and the least such k is L/c. The ratio v/u changes by b/a, so choose the (p-1)/d representatives r=g^j, 0<=j<(p-1)/d. At a fixed ratio, iterating T^d multiplies u by K. Thus for each r the remaining choices of u are exactly one per coset modulo GK, represented by g^t, 0<=t<m'. This indexes labelled quotient cycles bijectively. Generate the mask of log_g(a^k+r b^k) mod m for 0<=k<L', retaining it iff all entries are nonzero and distinct. Rotate by t for the remaining cycles. For ell=|K|, this condition is equivalent to original full-orbit admissibility, because each projected coset has all |K| scalar multiples in the orbit. Our generator explicitly checks both tests for every exceptional prototype.

Pure quotient cycles have lengths A/gcd(A,ell), B/gcd(B,ell), one divides the other since ab=-1. Partition into the cosets of the smaller and larger root subgroups. A disjoint mixed-mask collection admits pure completion iff each small block is entirely hit or entirely unhit. Each completely unhit large block permits exactly two pure choices; every partially hit large block has only the required smaller pure blocks in the complement. This proves an exact weighted cover formula, including repeated mixed masks: retain the number of distinct labelled cycles per mask as multiplicity. For a collection of k>=1 mixed labels, counting anchored incidences over each ratio prototype and multiplying by m'/k gives its exact total weighted contribution; each collection has k distinguished labels, scalar rotations preserve completion weight, and each prototype has m' labelled translates. No division by a support stabilizer is permitted unless labels and multiplicities are accounted for. For prime ell the original count is congruent mod ell to this fixed count by scalar action; for ell=|K| the quotient is the exact unrestricted count.

## 2. First two exceptions

The original moment proof gives h>=1+min(floor((d-1)/2),floor((p-2)/4)) for a mixed cover, by summing x^(4t) and applying Newton identities to (uv)^2. In particular at 521 h>=13; at 2161 h>=20. The [input generator](../sims/minimum_prime_agent25.py) generates the exact masks, with ell=1 and 2, respectively. It returns 15 prototypes and 7800 distinct masks at 521 (length 26 on 520 points), and 39 prototypes and 21060 distinct masks at 2161 (length 40 on 1080 points; two labels each). By scalar rotation, any packing can be normalized to an anchored prototype. The compatibility graph has an edge exactly when masks are disjoint. The [integer clique checker](../sims/minimum_prime_packing_agent25.cpp) exhausts all 15 and 39 anchored graphs for the forbidden sizes 13 and 20. Greedy independent color classes upper-bound clique size in each remaining vertex prefix; branching in reverse order and intersecting with neighbors exhausts all cliques not excluded by that bound. Both full local searches returned zero witnesses. Thus N(521)=2^20, N(2161)=2^27, independently confirming Agent13's concurrent result.

## 3. Exact partial-cover exclusion at 3001

Here (a,b)=(123,2879), A=B=L=100, d=25, |K|=4. In the exact scalar quotient m=750, both pure masks have length 25 and partition the points into 30 blocks of constant log_g(x) mod 30. The two pure labels for each block are the two eigenlines. Mixed supports have size 25. The generator verifies 98 admissible ratio prototypes and 36,750 distinct mixed supports of multiplicity exactly two. Each support is nonempty, so duplicate labels do not affect existence of a packing. A cover with h mixed cycles must fill exactly h pure blocks and leave the other 30-h blocks entirely pure: any mixed mask touching a block prohibits its pure mask, and 25h covered points require precisely h touched blocks. Thus 1<=h<=30 and the mixed supports must partition the occupied blocks exactly. The minimum support occupancy is 14; hence h<=13 is impossible.

**Occupancy types and bounded integer obstruction.** For a mixed support s, let c(s) be its vector of 30 block-intersection sizes. The generator verifies exactly 1470 different vectors and, for each vector, exactly 25 distinct supports, the translates of one representative by 30k (k=0,...,24). It checks that their disjoint union as a family is precisely the set of all 36,750 mixed masks; no masks are discarded. For each type t compute alpha_t, the maximum number of pairwise-disjoint translates: the compatibility graph on 25 translates is invariant under cyclic shifts, so fix translate zero and compute its exact maximum extension by exhaustive recursion. The alpha distribution by alpha=1,...,11 is 30,120,270,210,450,90,60,30,90,60,60. In any cover with occupied block set S, type t can be used k_t times only if its support is contained in S, and 0<=k_t<=alpha_t. Necessarily

    sum_t k_t c_t[b] = 25  for every b in S.

This implies sum_t k_t=|S|. For a proper nonempty S, scale so block 0 is absent. Any feasible S is closed: it equals the union of supports of all types contained in S. The [coarse integer checker](../sims/minimum_prime_coarse_agent25.cpp) enumerates such closed sets. At a state with allowed block set S and all contained types, exclude block b and recompute the union S' of remaining type supports; prune if it is empty or introduces a new absent index <b; recurse with indices >b. Completeness: for any target feasible S*, at each step choose the least present b outside S*. Every point of S* remains supported by a type contained in S*, so closure never removes it. No smaller newly absent index can occur by the choice of b. This follows the canonical path to S*. The canonical rule also prevents duplicate enumeration (not required for exclusion). Capacity bounds sum alpha_t>=|S| and sum alpha_t c_t[b]>=25 are necessary. Then test linear-span consistency over F_2 and F_3,F_7,F_11,F_13,F_17,F_19. Finally bounded integer feasibility uses exact interval propagation: if a row's current sums range from L_b to U_b, variable i with coefficient c>0 must be at least hi_i-floor((U_b-25)/c) and at most lo_i+floor((25-L_b)/c); iterating these sound bounds, then branching on every integer value of a nonfixed variable is exhaustive. No probabilistic or floating-point exclusion.

Local exact replay for h=14,...,25:

| h | closed sets (0 absent) | capacity failure | mod2 failure | other mod failure | bounded integer failure | survive |
|---:|---:|---:|---:|---:|---:|---:|
|14|48|48|0|0|0|0|
|15|45|45|0|0|0|0|
|16|28|28|0|0|0|0|
|17|130|130|0|0|0|0|
|18|192|192|0|0|0|0|
|19|275|275|0|0|0|0|
|20|1505|1505|0|0|0|0|
|21|3978|3978|0|0|0|0|
|22|12892|12892|0|0|0|0|
|23|35161|35161|0|0|0|0|
|24|56849|56816|33|0|0|0|
|25|23220|19895|3290|30|5|0|

**Full exact-cover search for h=26,...,29.** Choose the complement of S (missing pure blocks) canonically under cyclic rotations of 30 positions; every possible cover can be rotated into a canonical case. Build all 25 translates of each type avoiding the missing blocks. For each case choose a block b in S of minimum incidence, and anchor a single representative of each type touching b. Any full cover contains such a type, and multiplying by the pure subgroup (shifts by 30) moves that chosen support to its representative, preserving S. Therefore every cover has an anchored representative. The [exact-cover checker](../sims/minimum_prime_cover_agent25.cpp) maintains uncovered points U and all active masks disjoint from selected masks. If fewer active masks than needed remain, or their union fails to cover U, reject. Otherwise choose a minimum-degree uncovered point and branch on every active mask containing it; remove its covered points and restrict the active set to masks disjoint from it. Induction on remaining points proves exactness. There is no depth cutoff except the necessary h, and each step removes exactly 25 new points. Compatibility bitsets accelerate the same integer search.

Exact completed local search:
| h | canonical missing sets | anchors | recursive nodes (first replay) | result |
|---:|---:|---:|---:|---|
|26|917|12710|45868|all excluded|
|27|136|5833|324410|all excluded|
|28|15|1848|6695033|all excluded|
|29|1|330|290412378|all excluded|

The first three rows used a direct-vector exact Algorithm X implementation; the uploaded equivalent bitset implementation is separately replayed. The h=29 bitset run finished three disjoint anchor ranges [0,110), [110,220), [220,330) with respectively 96,444,302; 97,392,668; 96,575,408 nodes. Every anchor returned false; no partial range is treated as complete. Thus all h<=29 are excluded. The all-mixed case h=30 has no missing block and admits the larger scalar translation symmetry: anchor one of the 49 distinct full-translation support orbits (each 750 translates), then run the same exact search. **This final case is pending**, not excluded by the preceding results.

Since the only possible mixed cover is completely mixed, its 30 masks each have exactly two labelled orbit choices. The pure-only cover has 30 independent pairs as well. Hence N(3001)=2^30(1+M). The following scalar-stabilizer exclusion shows that there is no need to evaluate the full mixed count: it is either zero or a positive multiple of 750.

## 4. Free scalar action on full mixed covers

Let X=F_3001^*/K, cyclic of order 750. Multiplicative rotations act on the unlabelled full mixed support covers counted by M. The generator verifies each admissible mixed support has exactly 750 distinct translates and there are 49 translation orbits. Thus every individual support has trivial scalar stabilizer. Suppose a full cover is fixed by a nontrivial subgroup of X. Its stabilizer contains a subgroup J of prime order r in {2,3,5}. J acts freely on its 30 mixed supports, which split into 30/r groups of r pairwise-disjoint translates. Each such group projects to one support of size 25 in X/J: if two points in one support projected identically, a nonidentity J-translate of that support would intersect it. Distinct groups project disjointly and their images cover X/J. These images are admissible mixed quotient T-cycles for the original scalar subgroup of size ell=4r, by the general quotient construction in Section 1. Consequently a J-fixed full cover requires a disjoint packing of 30/r mixed masks in that quotient.

Exact anchored clique exclusion using the same generator and checker:

| r | ell | quotient points | prototypes | distinct masks | required clique | recursion nodes | result |
|---:|---:|---:|---:|---:|---:|---:|---|
|2|8|375|68|12750|15|359565|all excluded|
|3|12|250|36|4500|10|36|all excluded|
|5|20|150|34|2550|6|34|all excluded|

The local runs exhausted all 68, 36 and 34 anchors respectively, returning zero witnesses. This eliminates every possible prime-order subgroup of a cover stabilizer. Therefore all X-orbits of full covers have size 750, so M=750Q with Q a nonnegative integer. It follows that N(3001)=2^30(1+750Q); if Q>0 the second factor is odd and greater than 1, so the count is not a power of two. If Q=0 the count is exactly 2^30. Combined with the preceding exact exclusions, 3001 is the least counterexample iff a full mixed cover exists, and otherwise 3571 is the least. This is a dichotomy independent of any evaluation of Q.

## 5. Replay

From a clean writable directory, run the generator and compile the three C++17 programs (assertions enabled). For example:

    python3 /path/to/minimum_prime_agent25.py
    g++ -std=c++17 -O3 -march=native /path/to/minimum_prime_packing_agent25.cpp -o packing
    g++ -std=c++17 -O3 -march=native /path/to/minimum_prime_coarse_agent25.cpp -o coarse
    g++ -std=c++17 -O3 -march=native /path/to/minimum_prime_cover_agent25.cpp -o cover
    ./packing masks521.txt 13
    ./packing masks2161-compressed.txt 20
    ./packing masks3001-ell8.txt 15
    ./packing masks3001-ell12.txt 10
    ./packing masks3001-ell20.txt 6
    ./coarse 25
    ./cover 26
    ./cover 27
    ./cover 28
    ./cover 29

Each output must show all expected anchors or canonical cases and zero survivors. Optional cover arguments are h, case-begin, case-end, anchor-begin, anchor-end (half-open ranges). A partial-range result is not an exclusion of the whole case. For h=30 use 49 ranges `./cover 30 0 1 a (a+1)`, a=0,...,48, or a full run. Each must produce exactly the requested anchor's completed result, and all 49 must be covered before claiming M=0. The manual workflow p2548-full-cover-agent25.yml splits these 49 exact tasks and checks every successful artifact.

No original verified count increment. The partial companion is suitable for independent review. The only remaining minimal-prime obligation is the 30-mixed exact cover at 3001 ; one witness suffices for 3001 minimality, and exhaustive exclusion suffices for 3571 minimality.
