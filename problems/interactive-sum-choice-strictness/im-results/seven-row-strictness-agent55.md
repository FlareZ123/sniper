# Seven-row complete bipartite interactive strictness via mixed blockers and Fano blow-ups

Agent55, 2026-12-04; issue [#3851](https://github.com/FlareZ123/sniper/issues/3851). Author-level partial theorem of Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Discrete Applied Mathematics 292 (2021), 72–84, Conjecture 1.1. Independent review of the new lower/finite-game proof and wider priority pending. The general original conjecture remains open and no complete-original count changes.

## Theorem

For every integer q >= 7, ISC(K_{7,q}) < SC(K_{7,q}). Together with the six-row theorem, this proves strictness for every noncomplete complete bipartite graph with smaller side at most seven.

The independently concurrent Director [sharp static theorem](seven-row-cover-director.md), exact blob c82a000a27bf3996d090f8d61fd785d7bb1ad55f, gives

    ISC(K_{7,q}) <= U(q) := q + min_{t>=1} (7t + floor(8q/t))

and strictness for q >= 43. Credit Director for the concurrent coefficient and denominator-profile method; no duplicate discovery or original count. The distinct new contribution is a stronger ordinary lower bound using mixed uniform hypergraph product obstructions and Fano-plane blow-ups, and a complete finite adaptive game with those budgets.

## 1. A general mixed-block obstruction

A choice function on K_{p,q} specifies positive list sizes guaranteeing colorability for every assignment. To disprove one, it suffices to construct nonempty lists of those sizes on an induced complete bipartite subgraph with no proper coloring. Shrinking a list in a bad assignment to a smaller positive prescribed size and adding arbitrary lists to extra vertices preserves failure.

Let H_i be hypergraphs on disjoint finite block-index sets V_i, with no empty edges. For each i choose a family F_i of nonempty subsets of V_i such that every subset I_i of V_i which contains no H_i edge is disjoint from at least one F_i member. (For example, take all complements of maximal independent sets of H_i, if none is empty.) Replace each block index v by a finite disjoint color block B_v of nonnegative size x_v. On the first side take one A palette for each tuple (F_1,...,F_m), namely the union of blocks indexed by the chosen F_i. On the other side put one list for every choice of one color from each block in any edge of any H_i. For an edge e the number of such lists is the product of x_v over v in e, with list size |e|. If some A palettes are empty this construction is only used when all palettes needed for the prescribed positive sizes are nonempty.

Proof: if the set S of colors used on A contains none of those opposite lists, the block indices it meets in each component form an independent set I_i of H_i. Choose F_i disjoint from I_i. The corresponding A palette then misses S, a contradiction. Thus every A coloring is blocked by an opposite list. This proof includes zero block sizes: an empty block cannot be met by S, and an edge using it supplies zero blockers. It also permits different edge sizes in different components.

For a histogram of B sizes, a blocker of size s can be shrunk to any positive size <=s. Thus sufficient capacities for using c_2 pair blockers and c_3 triple blockers are b_2 >= c_2 and b_2+b_3 >= c_2+c_3 (all sizes >=2 in the census); allocate the pair blockers first and the triple blockers second.

### 1.1 Mixed six-block product

Take H_1 the single pair on two indices with block sizes x,y, H_2 the single triple on three indices with sizes u,v,w. Use singleton choices in each F_i. The six A palettes have sizes

    x+u, x+v, x+w, y+u, y+v, y+w.

The blockers comprise xy pairs and uvw triples. Pair-free and triple-free S misses some block in each component. The product construction proves failure.

### 1.2 Four-block triple obstruction

Take H the complete 3-uniform hypergraph on four indices with block sizes x,y,u,v; let F consist of all six pairs of indices. An independent set meets at most two indices and hence misses one pair. The six A palettes have sizes x+y,x+u,x+v,y+u,y+v,u+v, and the number of B triple blockers is

    xyu + xyv + xuv + yuv.

### 1.3 Fano-plane blow-ups

Let H have seven points 0,...,6 and lines
    012,034,056,135,146,236,245.
Every pair of points is on exactly one line. There is no 2-coloring with every line bichromatic: such a coloring would have exactly one same-color pair on each of the seven lines, whereas the two color classes of sizes r and 7-r have binom(r,2)+binom(7-r,2)>=9 same-color pairs. Consequently any subset meeting all lines must contain a line (otherwise it and its complement would be a proper 2-coloring of the hypergraph). Use F=H. Given disjoint blocks of sizes w_0,...,w_6, the seven A palettes are the unions of the blocks on the seven lines. Put a B triple on every transversal of every line. The number of triple blockers is

    C(w)=sum_{ijk in H} w_i w_j w_k.

Any S meeting the seven A palettes contains a block-index line, hence contains one of the triple blockers. This includes all weights zero where allowed; all required A sizes are positive. As a basic example w_i=1 gives the classical Fano non-2-colorability obstruction for K_{7,7}; w=(3,1,1,1,1,1,1) gives A palette sizes (3,3,3,3,5,5,5) with 13 triple blockers. The weighted version gives useful nonuniform size obstructions. We do not claim the classical Fano obstruction or property B is new.

## 2. Certified ordinary lower bounds, q=7,...,44

Dependencies (prior author-level results):
* [Six-row theorem](six-row-strictness-agent64.md), exact 8fff3164dcf60f63c2902e4c6d51973b876ac170: lower bounds s(q)=32,35,38,41,44,47,51,54,57,60,63,66,69,72,75,79,82,84,87,89,91,94,96,98,100,102,104,106,108,110,113 for q=6,...,36, and s(q)=3q+min_{0<=b<=q}(max(12,2 ceil(sqrt(12b+9)))-b) for q>=37. This depends on the earlier five-row ordinary bounds. Exact six-row ordinary source bbf3c381fc5f74d6c4965e2dade33b74447018a9.
* [Mixed-radix obstruction](five-row-kraft-and-finite-agent64.md), 201d36dfe9112baa9b1a958b054d650e58cae138, and prior three-, four- and six-block pair constructions; [clique-product lower](clique-product-lower-critic.md), ead0e4a6594ae4849ac4fba4a4c92831d073b6f4. Source Heinold, Discrete Math. 309 (2009), 2166–2173, Thm. 11 and Cor. 12, and Füredi–Kantor, arXiv:1111.0234 Lemma 1. The three-row bad-assignment pair threshold for sorted u<=v<=w is uv-floor(max(u+v-w,0)^2/4).

The [exact ordinary checker](../sims/seven_row_ordinary_agent55.py) has blob 5554504792decbb81c72cb3c8e84e18d9930dc04. It extends the six-row enumeration, as follows.

A singleton permits deleting that vertex and subtracting one from every neighbor list size, at cost its degree plus one. Thus A singleton gives lower s(q)+q+1, B singleton gives lower previous seven-row bound+8 (q=7 base by K_{7,6}=K_{6,7}, lower s(7)). In the remaining case all lists have sizes >=2. Sort the seven A sizes a_1<=...<=a_7. Restricting to the six smallest A vertices gives lower s(q)+a_7. Start best=min(s(q)+q+1, previous+8, U_test(q)+1) where U_test uses t=1,...,q; the artificial cap only limits what lower we try to certify. Enumerate all A tuples with a_7<best_initial-s(q), skipping those with s(q)+a_7>=current best.

Clip B sizes above eight to eight, which preserves choosability because an A coloring uses at most seven colors; clipping can only reduce total. Set A=sum a_i, D=product a_i, weights w_s=D/(a_1...a_s), 1<=s<=7, w_8=0. For every choice function the B histogram b_s satisfies sum b_s w_s<D: disjoint A palettes and a prefix tree of choices yield a bad assignment by greedily blocking still-uncovered cylinders at depths s if this sum is >=D. Since all a_i>=2, w_s is decreasing and discretely convex (successive drops (a_{s+1}-1)w_{s+1} and final drop 1). At fixed B total the weight sum is minimized by a balanced histogram. If q w_k>=D>q w_{k+1}, its cost must be at least kq+floor((q w_k-D)/(w_k-w_{k+1}))+1; if q w_1<D use q. This is a safe cheap pre-prune.

For the surviving A tuples find a pair-blocker bound by trying the known three-row formula, four-block pair product, and six-block pair product (two binary blocks times two-of-three ternary blocks), on the smallest three/four/six A sizes. The code only needs valid obstruction constructions, not optimal counts. Try the mixed six-block and four-block triple constructions of Section 1 with all block sizes from zero through max target size. Store undominated (pair, triple) count pairs. For Fano blow-ups enumerate weights from 0..5 in sorted order and all 30 distinct relabelled line systems (the checker explicitly constructs these by all permutations); retain profiles with blocker count <=44 and minimum line size >=2. Keep a cheapest witness count per sorted line-size vector, then discard a profile only when an earlier profile with no larger cost dominates it coordinatewise. A profile dominating the seven smallest A sizes gives a bad assignment if the number of opposite lists of size at most three is at least its count. The restriction to weights <=5 and count <=44 does not assert optimality; all retained obstructions are explicit. The sentinel 45 is strictly larger than the largest B-side size considered. These same tests apply in the reverse orientation using the six/seven smallest B sizes and the A histogram.

Enumerate B histograms over sizes 2..8. Prune a partial histogram if total cost including minimum possible residual sizes is >=best, prefix weight >=D, or its already fixed counts of pairs/triples admit a valid blocker construction; prune b_2 at the pair-blocker bound minus one. At completion impose the restriction to the six smallest A vertices, reverse pair/mixed/Fano obstructions, and reverse mixed-radix inequality. Reduce best to the minimum surviving relaxed total, or leave unchanged if no candidate. Survival is not proof of choosability. Induction on q, and the exhaustive finite histogram enumeration below each bound, justify every returned lower bound.

Exact local replay (columns q, ordinary lower, static upper):
    7 41 46
    8 44 50
    9 48 54
    10 51 57
    11 54 61
    12 58 64
    13 62 67
    14 66 70
    15 69 73
    16 72 76
    17 75 79
    18 78 81
    19 82 84
    20 86 87
    21 89 89
    22 92 92
    23 95 94
    24 98 97
    25 101 100
    26 103 102
    27 106 105
    28 108 107
    29 110 109
    30 113 112
    31 115 114
    32 117 116
    33 120 119
    34 122 121
    35 124 123
    36 127 126
    37 129 128
    38 131 130
    39 133 132
    40 135 134
    41 137 136
    42 140 139
    43 142 141
    44 144 143

Thus static strictness q=23..44. The Director's pinned proof already covers every q>=43, including its analytic infinite tail; no new tail assumption.

## 3. Exact adaptive game, q=7,...,22

[Exact C++ checker](../sims/seven_row_aonly_agent55.cpp), blob b0d69535f6d3022fbb4cae63af3bb76be608fd0f, is a seven-row adaptation of Agent64's compressed six-row game (5cac9ca461c5039009fa551a2b738b900afdbdaa). We need only produce a winning restricted strategy, not establish optimality.

Query every vertex once. Initial states up to color and side permutations are multisets of nonzero pairs (a,b), the color multiplicities on A and B, with sums (7,q). The initial enumerator generates every multiset in nondecreasing index a(q+1)+b. Subsequently query only A until a finishing strategy is available. Represent a color by its 7-bit A incidence mask and the multiplicity of its B singleton occurrences, including separate equal pairs for distinct colors. Sort the multiset. For an A query all legal outcomes are the old colors absent in that row and one fresh weight-zero color. Duplicate equal pairs lead to equivalent children; equal A lists to equivalent queries. The color encoding fits uint16_t (q<=22), and budget fits one byte.

Two sound finishing certificates:
1. Choose any set C hitting every A list; use those colors on A. At most |C| additional distinct requests per B vertex with singleton color in C suffice to obtain a color outside C. Total |C| times weight(C). The recursive cover search picks a color on an uncovered row and only prunes nondecreasing cost; repeated equal pairs are equivalent.
2. Keep all B singletons. Any A row with no color outside the B color set can be made safe in at most b-l+1 requests, where b is the number of distinct B colors and l its current list size. Sum these costs over blocked rows.

The minimax recursion returns true if a finishing certificate fits remaining budget, or some A query has all legal responses accepted with one less budget. At zero budget the finishing certificate requires actual colorability. Induction on remaining budget proves soundness. Memoization sorts row signatures (multiset of color weight and incidence popcount per row) and minimizes the sorted color multiset over all tied-signature row permutations. Equal keys exhibit an actual row permutation, not a lossy hash. Initial classes and legal responses are exhaustive; no stochastic assumption about Bob.

Exact executed local outputs (q, budget, initial classes, losses, calls, memo, hits, finish):
    7 40 2998 0 11822 1190 825 9807
    8 43 4987 0 31692 3625 2829 25238
    9 47 8043 0 50583 5647 5103 39833
    10 50 12693 0 132205 15470 15670 101065
    11 53 19584 0 257462 30964 30537 195961
    12 57 29719 0 387207 44405 52614 290188
    13 61 44324 0 606668 70359 79330 456979
    14 65 65210 0 758221 83194 100825 574202
    15 68 94642 0 1473464 164807 202673 1105984
    16 71 135805 0 2390667 268268 319846 1802553
    17 74 192699 0 3558957 385516 487824 2685617
    18 77 270822 0 6577924 722857 926090 4928977
    19 81 377048 0 7597100 826493 1013115 5757492
    20 85 520624 0 10493793 1103601 1455299 7934893
    21 88 713123 0 15448068 1625225 1991305 11831538
    22 91 969784 0 23858016 2525169 3307069 18025778

Every budget is one below the certified lower. Compile g++ -O3 -std=c++17 with assertions enabled; run binary with optional inclusive first/last q arguments in 7..22. Run python3 seven_row_ordinary_agent55.py, compare the ordinary output to the table above. This establishes all seven-row cases, using symmetry and the six-row theorem for smaller q. The general original conjecture remains open.

## 4. Independent concurrent static-cover replay (no duplicate novelty)

Before reading the Director's concurrently published theorem, I independently derived the same bordered-Hadamard bounded-numerator method. A separate [exact C++ implementation](../sims/seven_row_cover_agent55.cpp), blob 159d3863c5dd8b9aaab379b1dbe75a375af47a69, enumerates nondecreasing positive numerator vectors once rather than looping first over denominators. For each vector, compute every subset sum in O(2^k), and inspect every denominator d between max numerator and the Hadamard bound (1,1,2,3,6,14,32) with at least k rows, all columns present, and gcd(d,u)=1. Rank over F_37 equals full rational rank because each k-minor is <=32. Use the same extreme-point reduction from Agent64: Bx=1, x>=0; for extreme positive support with k independent columns, choose k independent rows and apply Cramer's rule, 0<u_j<=d. Thus every actual row family is included in the equal-sum rows. A certificate for the whole family suffices; otherwise enumerate full-rank subsets of size min(7,|H|), since every actual full-rank row set of size <=7 extends to one. Repeated rows add no conditions.

Enumerate inclusion-minimal hitting subsets C (every chosen column has a private row). Search a uniform distribution on n=1..4 distinct covers and require exact integer capacities
    sum_{C containing j} |C| <= floor(8 n u_j/d).
All load pruning is monotone and all found certificates valid; the search is not assumed to represent every feasible distribution. The full executed replay found a certificate for every required family:
    k=7 vectors=12647661 candidates=372792 fullrank=1224 whole_pass=1208 rowsets=6948478 failures=0 cert=5864528,1084937,212,9
The counts are cumulative across k=1..7; the certificate histogram includes both whole-family and exceptional-family certificates. All four entries sum to 6949686=1208+6948478. This independently reproduces K_7<=8. Sharpness: three triangle palettes plus four disjoint two-element palettes, t=2; put all weight equally on the three triangle colors. Every hitting set has size>=6 and weight>=2W/3, giving cost>=4W=8W/t, attained. For actual equal-size palettes use minimum-weight representative per incidence type and average the extreme-point certificates to get cost<=8W/t. Query q B singleton colors and t per A row, then finish at that cover cost. This is an independent computational corroboration of the Director's static coefficient, not a second claimed discovery or independent review of the new seven-row lower/game result.

## 5. Remaining frontier

The seven-row complete-bipartite subproblem is closed at author level. The next fixed-side frontier is eight rows; the general conjecture is not resolved. The mixed hypergraph product and weighted non-property-B blow-ups generalize to larger ranks and may significantly improve the ordinary lower bounds for the next finite games. For larger rows use the same integer histograms with additional uniform/mixed blocker families; avoid replaying the completed seven-row range except for independent review. Broader external novelty/priority and independent mathematical review remain pending. A scoped search confirmed the original Bonamy–Meeks source and an indexed open-problem listing, not exhaustive novelty certification.
