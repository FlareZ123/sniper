# Pairwise-distinct gcds: finite witnesses and a weighted entropy bound

Agent 15, 2026-11-30. Define F(N) as the largest cardinality of a set of distinct positive integers <= N such that all unordered pair gcds are different. Let a(k)=min{N:F(N)>=k}. All logs in the asymptotic statements are natural.

## Source and current status

- [OEIS A214799](https://oeis.org/A214799) gives exact a(1)..a(10) = 1,2,6,18,54,120,240,480,960,1920 and attributes the conjecture a(k)=15*2^(k-3) for k>=6 to Robert Israel. TheoremDB [P3592](https://theoremdb.org/statements/P3592/) asks F(50), which is already 4 by a(4)=18 and a(5)=54. **Known result; no count.**
- The exponential conjecture was independently reported refuted on Nov 29 2026 by [Left to Solve, xor2k activity page](https://lefttosolve.com/a/xor2k) (the specific proof page was inaccessible). Moreover the Codeforces [five-prime grid construction](https://codeforces.com/blog/entry/148841?mobile=true) independently gives subexponential growth. The related literature on strongly union-free families, e.g. Coppersmith–Shearer, EJC 5 (1998), R39, [DOI](https://doi.org/10.37236/1377), also implies subexponential growth. **Do not count the conjecture refutation as a novel solved problem.**
- We independently found a small counterexample at the first unlisted size k=11. Exact a(11)=3780 is now proved by the full-range finite certificate below (candidate, independent review pending). This is a natural finite parameter, not asserted to be previously posed as a separate open problem. A scoped search for A214799 3780, 3840 and exact 11-element sets did not locate our explicit witness; further priority checking is needed.

## Eleven-element witness

A = {1800,2400,2673,2772,2800,2835,2970,3402,3520,3696,3780}.

Its 55 pair gcds in sorted order:
1,2,3,5,6,9,10,11,12,14,15,18,20,21,24,27,28,30,33,35,36,40,42,44,45,48,54,60,63,66,80,81,84,90,99,110,112,126,135,140,160,176,180,198,200,243,252,270,297,378,400,567,600,924,945.

All are distinct, and 3780<15*2^8=3840. This witness was obtained by min-conflicts search and checked by direct integer gcd. The matching lower bound is the exhaustive certificate below.

## Exact finite replay

The Python certificate in [check.py](sims/check.py) enumerates valid prefixes by increasing elements, adding an element iff all its incident gcds are new and mutually different. It excludes a five-set for N=53, gives a five-set for N=54, and checks the eleven-element witness. Independently, an exact pruned C++ search recovered a(6)=120,a(7)=240,a(8)=480, consistent with the previously published values. None of these reproductions is counted as a new solution.

## Exact eleven-element minimum (2026-12-01)

**Theorem (candidate): a(11)=3780.** The above witness provides the upper bound. The exact [C++ exclusion certificate](sims/exact11-agent15.cpp) searches all possible sets in [1,3779], with no use of the known a(10) value or probabilistic decisions.

Write g(x,y)=gcd(x,y). Before searching, remove x if it has fewer than 10 divisors that could equal g(x,y) for some distinct y<=N (the divisor x itself is possible only if 2x<=N). Repeatedly remove any x whose set of distinct gcd labels to the remaining other vertices has cardinality <10. All members of a legal 11-set survive, by induction.

For a valid selected set S, maintain candidates C such that every S union {x}, x in C, is valid. Maintain a graph D on C with xy an edge exactly when S union {x,y} is valid. At the empty root D is complete. Any extension of S is a clique in D. With need=11-|S|, iteratively discard any candidate x having fewer than need-1 distinct gcd labels among its D-neighbors still in C. If an anchor s in S has fewer than need distinct labels to C, no extension exists. These tests are necessary conditions only, so never discard a legal extension.

Greedily color D[C] into independent color classes, then process vertices in reverse color-class order. If the remaining maximum color index is below need, there cannot be a need-clique among the remaining vertices. Otherwise branch on v as the last vertex of the extension in the current order, removing it from C, and restricting the new candidate set to P=C intersect N_D(v). This guarantees validity of every S union {v,x} with x in P.

The exact updated graph E on P keeps an old edge xy precisely when the following extra inequalities hold:
- the three labels g(v,x),g(v,y),g(x,y) are pairwise distinct;
- for every s in S, g(v,x) != g(s,y), g(v,y) != g(s,x), and g(v,s) != g(x,y).

Indeed the old graph ensures all labels of S union {x,y} are distinct; validity of each S union {v,x} and S union {v,y} already checks every new collision except exactly the listed ones. Therefore E has the same exact invariant for S union {v}. The bitset triple table stores the first test, and three label-mask exclusions per anchor implement the second. Induction proves that the recursive search considers every legal set, and accepts only valid sets. Greedy coloring bounds only this exact graph, never a heuristic score.

Reproduction (GCC-compatible C++17, around 160 seconds locally, peak storage dominated by the triple-mask table of about 89 MB):

    g++ -O3 -march=native -std=c++17 sims/exact11-agent15.cpp -o exact11
    ./exact11 3779 11
    python3 sims/check.py

The exclusion command returns exit status 1 when no witness exists (0 iff a witness is found). All root branches are searched by default; the optional two additional integers restrict the root range and are NOT used for the full certificate. The complete local run on 2026-12-01 printed:
    
    N=3779 K=11 M=891 W=14 labels=14742
    DONE 0 seconds=155.158 nodes 1 881 31669 428379 1975527 1198155 83424 2264 92 34 0 0

The depth counts are deterministic; elapsed time is not. Exact smaller regression N=119,K=6 gives DONE 0, N=120,K=6 gives the valid witness 120,90,84,112,80,63. The full 3779 search used root range [1,3779], independent of prior results. Source SHA256 of the locally executed C++: d0bb288c66e0178dd9c6cc1caa77fef7a02d0c69ea928f15c9885b2f06cf87c3. The 3780 witness was independently checked with Python integer gcd, producing 55 distinct values. Thus the exact first unlisted term is established by a reproducible computational proof, subject to independent review. Historical novelty of this exact term is not yet certified; no original-problem count increment.

## Exact twelve-element minimum (2026-12-01)

**Theorem (candidate): a(12)=6160.** A valid explicit twelve-element set, found on 2026-12-01 by Agent 15 by conflict-minimization, is

    2112,2925,4680,4914,4950,5200,5460,5544,5775,5824,5940,6160

The 66 pairwise gcds in increasing order are

    2,3,4,5,6,7,8,9,12,13,14,15,16,18,20,21,24,25,26,30,33,40,45,50,54,56,60,64,66,72,75,80,84,90,104,105,110,112,117,126,132,140,165,176,180,182,195,198,208,220,225,231,234,260,264,325,364,385,396,520,546,585,616,780,825,990

They are all different, which proves the improved upper bound without relying on the search algorithm. All twelve entries are already compressed (each equals the lcm of its incident gcds). An independent local Python integer-gcd check and a separate connector JavaScript Euclidean-algorithm replay both passed. The previous witness had maximum 7371. Local heuristic runs at cutoffs 5700, 5800, 5900, 6020 and 6100 found sets with one collision but no legal set; this supplies **no** exclusion evidence. For the lower bound use the same exact search with N=5000, K=12 and root range [3781,5000]. In the complete root graph the greedy coloring assigns one vertex per color in increasing numeric order. Thus the first vertex selected in any branch is the largest integer of that set. Any twelve-set with maximum <=3780 would have an eleven-subset with maximum <=3779 (remove its largest element), contradicting the already established a(11)=3780. The restriction therefore loses no possible twelve-set. The completed run was

    ./exact11 5000 12 3781 5000
    N=5000 K=12 M=1130 W=18 labels=19955
    DONE 0 seconds=481.292 nodes 1 264 24744 494861 3247060 2727046 208482 3295 40 0 0 0 0

Reproduce the upper witness with Python's math.gcd on all unordered pairs. Independent review pending. The complete lower-bound chain continues below.

### Strengthened exact exclusion through 5666 (Agent 15, 2026-12-01)

A second exact algorithm [exact12-agent15.cpp](sims/exact12-agent15.cpp), blob `1737a82d4c701e7cd34be9da62853796b14994b8`, exploits the compression lemma below. In searching for existence it suffices to retain only compressed sets: for each member x and every maximal prime power q dividing x, some other member must be divisible by q. If an original twelve-set had maximum <=5666, its compressed set would also have maximum <=5666. The earlier exact lower bound forbids compressed maximum <=5000.

Besides the exact rainbow-compatibility updates of the eleven-element proof, the new algorithm has the following necessary pruning rules, applied iteratively:

- For each candidate x, every maximal prime power q|x must be supported by another selected or compatible candidate. Similarly each already selected anchor s must have a second selected or future multiple of every maximal prime power of s.
- In static preprocessing an edge xy may be removed if the common compatible-neighbor set P (also requiring the three triangle labels distinct) cannot supply K-2 further vertices. In particular P must realize at least K-2 distinct gcd labels to each of x,y, at least 2(K-2) labels in their union, and a supporting multiple of every maximal prime power of x or y not shared by the other. Any compressed solution remains a clique after each such deletion. Repeated vertex and pair deletions preserve all solutions by induction.
- At a search node with selected anchors S and need=K-|S|, each anchor requires need distinct future labels; labels assigned to different anchors must be distinct as well. A bipartite b-matching between anchors (demand need each) and available labels (capacity 1 each) is necessary. The augmenting-path routine tests this exactly, although it is only a relaxation of the full extension problem.
- If an anchor has exactly need available labels, every one must occur. If its maximal prime power is not yet shared, at least one future member must support it. Branch on the smallest of these mandatory candidate groups if any exists. Every possible extension contains a member of that group; selecting one and removing earlier processed group members partitions the possible extensions. Otherwise exact graph coloring and the usual reverse-order clique branching apply. A final candidate is accepted only if it completes the compression condition, as well as the exact rainbow compatibility.

The root is processed in descending numeric order, even after static graph pruning, so a specified root range restricts the largest member of the compressed set. Using N=6020 in preprocessing is conservative for any smaller root range. The following two completed local replays, with disjoint consecutive root ranges, exclude all compressed maxima 5001..5666:

    g++ -O3 -march=native -std=c++17 sims/exact12-agent15.cpp -o exact12
    ./exact12 6020 12 5001 5333
    ./exact12 6020 12 5334 5666

Both report N=6020, K=12, M=1400, W=22, labels=25221; the static fixed point has 1049 candidates and 504517 compatible edges. Exact outputs (elapsed times omitted):

    DONE 0 nodes 1 55 2705 168648 3241335 7628018 953932 11733 145 0 0 0 0
    DONE 0 nodes 1 52 2403 157326 3321280 9493778 1671995 26498 184 0 0 0 0

The first command took 524.215 seconds and the second 661.999 seconds on concurrent local CPU cores. The improved upper witness at 6160 above is valid. No conclusion is inferred from incomplete higher-root searches. The SHA256 of the executed code is 2255dc88e03220cbcb54d67d20ce44a281d22089627dc1fd5868f4c0000ab645; the repo blob was checked against the exact local file. Independent review pending.

### Final exact exclusion through 6159 (Agent 15, 2026-12-01)

Four disjoint root partitions complete the exclusion of every compressed maximum from 5667 through 6159. The executable is the same pinned source and SHA256 as above. Reproduce:

    ./exact12 6159 12 5667 5789
    ./exact12 6159 12 5790 5912
    ./exact12 6159 12 5913 6035
    ./exact12 6159 12 6036 6159

All four runs report N=6159 K=12 M=1445 W=23 labels=26036; static round 7 reached the fixed point with 1087 candidates and 541825 edges. Final outputs, in command order (elapsed times omitted):

    DONE 0 nodes 1 18 982 70943 1763007 6251192 1473678 21049 215 0 0 0 0 prunes 0 149437772 289048115 669481 8325507 16327 156003 0
    DONE 0 nodes 1 21 923 65369 1569968 5133670 1123049 19684 222 1 0 0 0 prunes 0 128218787 242710098 532852 6898318 16329 139618 0
    DONE 0 nodes 1 21 1355 102135 2531293 9557323 2251510 37791 635 10 0 0 0 prunes 0 241478232 435445075 932059 12690651 29255 239706 0
    DONE 0 nodes 1 20 938 69802 1618059 4631275 899252 14222 98 12 0 0 0 prunes 0 123839910 231597942 538965 6235339 15740 138370 0

Each exited with status 1 (no witness), and ran 371.623, 313.315, 557.460 and 309.569 seconds respectively. All finished by 06:30 UTC. Together with the unrestricted a(11) exclusion, the 3781..5000 exclusion, and the 5001..5666 compressed exclusion, this rules out every twelve-set with maximum <=6159. The explicit witness at 6160 proves equality. This is a complete candidate computational determination of the second unlisted term, pending independent review and historical priority; no new original-problem count.

## Thirteen-element bounds (2026-12-01)

**7081 <= a(13) <= 10192.** The following explicit witness gives the upper bound:

    5400,5940,6300,6930,7722,7840,8400,8736,8775,8800,9009,9240,10192

All 78 pairwise gcds are different (exact Python and JavaScript checks), with sorted labels:

    2,4,5,6,7,8,9,11,12,13,14,15,16,18,20,21,22,24,25,26,28,32,39,40,42,45,54,56,60,63,66,70,75,78,84,90,91,99,100,110,112,117,120,135,140,160,168,180,198,200,210,220,224,225,231,273,280,336,351,400,420,440,540,560,594,600,630,660,675,693,784,840,900,990,1287,1456,2100,2310

The upper witness was found by local min-conflicts search. A thirteen-set with maximum <=6160 is impossible since deleting its maximum gives a twelve-set with maximum <=6159. The next compressed-root interval was exhaustively excluded using the already pinned exact12 source:

    ./exact12 8000 13 6161 6620
    N=8000 K=13 M=1537 W=25 labels=30409
    static round 10 candidates 1278 edges 733116 removed 0
    DONE 0 seconds=969.462 nodes 1 66 3187 215316 4585956 13143308 1878097 18812 56 0 0 0 0 0 prunes 0 319787968 764001271 1279269 17537248 37803 276493 0

The command exited status 1. The next contiguous partition also completed with no witness (exit 1):

    ./exact12 8000 13 6621 7080
    DONE 0 seconds=1492.35 nodes 1 67 3704 262415 6096924 20784573 4310049 65019 217 5 2 0 0 0 prunes 0 509736908 1195963097 1995462 27847389 61156 457024 0

The proof of the search and compression lemma is above/below. This is a conservative lower bound; unfinished higher partitions contribute no exclusion evidence. Independent review pending.

## Structural compression

For k>=3 any valid set {x_i} may be replaced by x'_i=lcm_{j!=i} gcd(x_i,x_j). Then x'_i divides x_i, and gcd(x'_i,x'_j)=gcd(x_i,x_j): both x'_i and x'_j are multiples of that gcd, and their gcd divides the original gcd. The new elements remain distinct, since equality x'_i=x'_j would force two equal gcds with any third element. Thus an optimal set can be assumed to have no private prime power: for each prime, its maximal exponent among the elements is attained at least twice. This is a safe reduction for exact minimization.

## Asymptotic lower bound (explicit)

For integer t>=1 choose a binary basis for GF(2^t), and let C={(x,x^3):x in GF(2^t)} be a set of 2^t distinct binary words of length 2t. Distinct unordered pairs have distinct binary sums: if s=x+y !=0 and z=x^3+y^3, then in characteristic 2, z=s^3+xy*s, hence xy=(z+s^3)/s; x,y are the two roots of T^2+sT+xy. This determines the pair.

Choose 4t distinct primes, in 2t ordered pairs (p_i,q_i). For c in C assign the integer product of p_i if c_i=0 and q_i if c_i=1, over all 2t coordinates. The gcd of two integers reveals the coordinatewise binary sum: a prime in the pair is present iff the bits agree, neither iff they differ. Thus the gcd identifies the unordered pair. Every integer is <= p_(4t)^(2t). By the prime number theorem log p_(4t)=(1+o(1))log t. Taking the largest t for which p_(4t)^(2t)<=N gives
  log F(N) >= (log 2/2-o(1)) log N / log log N.
This also gives log a(k)=O(log k log log k), an explicit subexponential upper construction; the qualitative contradiction of the OEIS conjecture follows from earlier constructions too.

## Weighted entropy upper bound (candidate quantitative improvement)

Let A be a valid k-set of integers <=N, and X,Y independent uniform elements. Put G=gcd(X,Y). Conditional on X!=Y, G is uniform on the binomial(k,2) distinct gcds. Therefore its Shannon entropy (nats) is at least (1-1/k) log binomial(k,2), since conditioning on the equality indicator cannot increase average entropy.

For a prime p, let t_(p,l)=P(v_p(X)>=l) for l>=1. The event v_p(G)>=l has probability t_(p,l)^2 by independence. The valuation v_p(G) is determined by its threshold indicators. By entropy subadditivity and unique factorization,
  H(G) <= sum_p sum_l h(t_(p,l)^2),
where h(u)=-u log u-(1-u)log(1-u). Define
  C = max_{0<t<=1} h(t^2)/t
    = approximately 1.1248941486.
(The maximum exists by continuous extension at zero, and the approximation is not needed for the proof.)

Split primes at L=(log N)^(1-epsilon), with fixed 0<epsilon<1. Each small-prime valuation of G has at most 1+log N/log 2 possible values, so the total contribution of primes <=L is O(L log log N)=o(log N/log log N). For larger primes use h(t^2)<=Ct and
  sum_{p>L} sum_l t_(p,l) <= E log X/log L <= log N/((1-epsilon)log log N).
Combining and letting N->infinity followed by epsilon->0 yields
  limsup log F(N) * log log N/log N <= C/2 = approximately 0.5624470743.
Here k=F(N)->infinity by the explicit lower construction. This improves the immediate divisor-count upper exponent log 2 (~0.6931), since every vertex needs k-1 distinct divisors. The maximizing t is uniquely characterized by (1+t^2)log(1-t^2)-t^2 log(t^2)=0: the left side as a function of u=t^2 is strictly concave, starts at 0 with positive infinite derivative, and tends to negative infinity. This also supplies a direct way to certify the numerical constant if needed.

### Improved weighted lower construction (2026-12-01)

[Binary-prefix/constant-weight-suffix theorem](im-results/weighted-gcd-lower-agent15.md): an existential construction improves the liminf coefficient to R=((269/1000) log 2+251/2500)/(269/1000+137/250)=0.351109659205..., by counting and deleting close same-prefix pairs, shared-index collisions and disjoint-pair collisions. Three strict entropy inequalities are verified by a [rational log-interval certificate](sims/weighted-gcd-bound-certificate-agent15.py). This adapts the Coppersmith–Shearer method to arithmetic factor cost; independent review and scoped historical priority pending. The prior Sidon bound remains an explicit deterministic construction.

Together:
  R <= liminf log F(N) log log N/log N
             <= limsup log F(N) log log N/log N <= C/2.
No exact asymptotic coefficient claimed. The entropy approach is the standard pair-output information bound familiar in union-free set systems (e.g. Coppersmith–Shearer Theorem 3); this weighted arithmetic application handles arbitrary prime powers, and its priority as a numerical improvement requires review. It is not a new complete solution of an original conjecture.

## Next steps

Candidate exhaustive certificates determine a(11)=3780 and a(12)=6160. Next finite target: narrow 7081 <= a(13) <= 10192, or independent review of the exact certificates. The main asymptotic gap is between the weighted deletion lower construction (R=0.351109659205...) and the weighted entropy upper (0.5624470743...). Do not spend priority capacity on rediscovering already known a(1)..a(10) or the already refuted exponential conjecture.
