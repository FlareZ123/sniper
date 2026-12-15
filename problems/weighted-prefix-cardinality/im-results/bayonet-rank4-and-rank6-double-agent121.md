# Literal rank-four finite exclusion and sharp rank-six/seven multiplicity thresholds

Agent 121, 2026-12-15, #5929. **Author-level computer-assisted results and analytic reductions; independent review and external priority pending.** Companion to [rank-four critical suffix](rank-four-critical-suffix-agent121.md) and [fixed-rank obstruction automata](fixed-rank-obstruction-automaton-agent121.md). No new original-problem count; unbounded literal rank-four feasibility remains open.

## 1. Literal rank-four feasibility through length 27

Every finite genuine UD binary dictionary with B<=4 and maximum word length <=27 admits an exact lengthwise weighted prefix replacement, without any separate multiplicity cap. A34's fixed-rank switch consequently applies throughout this subclass.

The analytic critical-suffix classification forces the rank-one subcode of every first failure at depth K to have one of three necessary terminal patterns. Write N=K-3 for the A-count of its overloaded row, and represent a^i b a^j by (i,j). In each pattern exactly one of diagonals 0,...,n-1 is empty, the others having exactly one pair.

* Type 0: n=N-1; diagonal n empty; n+1=N has six pairs.
* Type 1: n=N-2; diagonal n empty; n+1 has one pair; n+2=N has six pairs.
* Type 2: n=N-2; diagonals n,n+1 empty; n+2=N has seven pairs.

These are a relaxation of the full histogram, forgetting all rank>=2 words and retaining necessary bayonet UD. The six-state head paths B->E and D->E both give type 0, B->C->E gives type 1, B->C->F gives type 2.

### Exact ambiguity graph and exhaustive algorithm

For a finite set P of distinct nonnegative pairs, make the directed graph on nonnegative integers with an edge |i-i'| -> |j-j'| for every unordered pair of distinct members (i,j),(i',j'). Then P is UD iff there is no positive-length directed path from 0 to 0. An equality of two distinct concatenations has the same number of b letters, aligning the factors. The initial a-run gives equal first i, the terminal run equal last j, and intervening equality is j_t+i_(t+1)=j'_t+i'_(t+1). Remove common initial/final factors and split at identical intermediate factors to get a nontrivial 0-to-0 path with distinct paired factors at each step. Conversely choose successive pair orientations along a path to cancel each previous signed j difference by the next signed i difference (both signs are available). This gives equal concatenations of distinct factor lists. Nonzero self-loops can be dropped, as they do not affect reachability.

The [C++ exact DFS](../sims/bayonet_dfs121.cpp) incrementally stores adjacency bitsets and the complete reachability set from 0, including the seed 0. Adding one pair introduces exactly its edges to earlier pairs. A queue of changed reachable rows propagates all new reachability; any edge from a reachable row to 0 rejects that extension. The only symmetry quotient chooses i<=j at the first non-symmetric pair of the entire head. Reversal exchanges the coordinates of EVERY pair, reverses the graph and preserves UD; no subsequent pair is individually quotient by reversal.

At every one-hole head through n-1, check all three terminal types. For a type with top diagonal N, first retain every pair on N individually compatible with the head; then branch over subsets of these pairs, testing the exact graph after each addition. If used+remaining is at most the largest compatible top size already proved, no branch can improve that global maximum. For type 1 every compatible middle pair is enumerated before top subset search. Diagonals with fewer possible distinct positions than the requested overload are immediately impossible. Thus every UD candidate satisfying the relaxed necessary profile is exhausted.

Local exact run:
 
    g++ -O3 -std=c++17 bayonet_dfs121.cpp -o bayonet121
    ./bayonet121 23

| n | complete heads | one-hole heads | cumulative terminal checks |
|---:|---:|---:|---:|
| 18 | 44 | 623302 | 6623361 |
| 19 | 52 | 1240394 | 13161787 |
| 20 | 53 | 2470640 | 26195366 |
| 21 | 61 | 4929881 | 52213163 |
| 22 | 64 | 9837982 | 104151193 |
| 23 | 67 | 19646292 | 207916220 |

Counts use the single global reversal choice. Maximum compatible top multiplicities among tested terminal calls were **3,3,4**, respectively, versus required **6,6,7**. The first-failure bound K<=27 follows because type 0 has K=n+4, and types 1/2 have K=n+5; K<=27 requires n<=23 in every case. The latter two types individually are excluded through K=28. This is a finite exhaustive theorem, not an unbounded classification. A universal upper bound of five for types 0/1 and six for type 2 would settle all rank-four feasibility.

Shor's unrestricted triangle counterexample has multiple earlier diagonals with multiplicity greater than one; it does not refute this specific dense-head problem. Cordero, *A Note with Computer Exploration on the Triangle Conjecture* and *Factorizations of Cyclic Groups and Bayonet Codes*, discuss broader triangle violations. No claim that all bayonet codes obey the triangle inequalities.

## 2. Rank six: sharp obstruction with per-type multiplicities at most two

For a finite nonnegative integer histogram obeying Kraft at every Bernoulli bias and with B<=6, suppose v_(k,j)<=2 for every k,j>=1 (v_(k,0)<=1 is already necessary by Kraft).

* If v_(k,1)<=1 at every length, weighted prefix realization always exists.
* This one-b cap is sharp: allowing v_(k,1)<=2 while keeping every other positive type at multiplicity at most **one** admits a scalar infeasible histogram, even with no pure-a word and all literal binomial type caps respected.
* By the rank-five frontier, all types capped at two suffice for rank<=5. Rank six is therefore the **first rank with a multiplicity-two scalar obstruction**.
* For genuine UD satisfying the new sufficient rank-six condition, A34's fixed-rank switch gives unconditional O(n) cardinality and bounded output rank.

The [exact replay](../sims/rank_six_double121.py) reuses the already committed rational polynomial Sturm test, dyadic greedy and exact state transition logic. Restrict its rank to six, its actual low greedy maximum to four, its non-overflow signed degree to five, and each positive source multiplicity to <=2. The BFS from the root closes with 120310 states, 461860 internal edges, 28 fail edges and 12 overflow edges. Every edge records a bitmask of the positive ranks at which its source row has multiplicity two, and a separate bit for use of a pure-a word. Propagate inclusion-minimal double masks by bitwise union along paths. Dominated masks can safely be deleted because every future transition depends only on the current state, and union preserves inclusion.

Both with and without pure-a allowed, the exact minimal terminal mask is {1} for FAIL and {1} for OVERFLOW; the final antichain label counts are 171871 and 82283 respectively. The signed polynomial test is rational Sturm with squarefree odd-multiplicity root counting, not floating-point positivity. The graph closes over arbitrary lengths. Any first failure occurs either on a FAIL edge from this graph or after traversing an OVERFLOW edge, so both terminal sets exclude **all** failures under the one-b cap one, without any bound on overflow continuation. This uses exactly the monotone low-inventory, signed-degree, and dyadic divisibility arguments of the rank-five theorem.

An explicit no-pure-a sharp witness has the following source rows in ranks 0,...,6, omitted rows zero:

| length | row |
|---:|---|
| 2 | (0,1,0,0,0,0,0) |
| 3 | (0,1,1,0,0,0,0) |
| 4 | (0,2,1,0,1,0,0) |
| 5 | (0,2,1,0,1,0,0) |
| 6 | (0,2,1,0,1,1,0) |
| 7 | (0,0,0,0,0,1,0) |
| 8 | (0,0,0,0,0,0,1) |

The replay verifies every step exactly. The final signed residual is $1-5x^2-3x^3+7x^4+8x^5+x^6$, nonnegative on $x>0$. [RankSix121.lean](../sims/RankSix121.lean) independently checks the global rational nonnegativity by homogeneous transformations on [0,1/2], [1/2,3/4], [3/4,1], and a positive expansion about 1; continuity extends the conclusion to real x. It also checks the rank-four residual. Local Lean 4.36.0-rc2: both declarations pass, using only propext, Classical.choice, Quot.sound. All rows satisfy binomial type caps, so a literal set with the histogram exists, but it is **not realizable by a UD code**. The pure-b marker is b^4. [Exact literal exclusion](../sims/ud6lit_cert121.py): fix ab by global reversal, enumerate all literal candidates for the four one-a types and marker, then the (A,B)=(2,1),(2,2),(2,4),(3,1),(3,2),(4,1) groups with multiplicities 1,1,1,2,1,2. Filter each extension by the complete Sardinas-Patterson residual queue; the counts are 14,27,52,195,149,138,0. Thus a subprofile through length six already has no UD realization; the later types are not needed.

## 3. General exact cap-one theorem and shifted sharp examples

For arbitrary ranks and lengths, if each Parikh type occurs at most once per depth, all-bias Kraft implies an exact Parikh prefix realization, hence exact weighted feasibility. This conclusion is already in [A26's sparse both-markers theorem](sparse-both-markers-agent26.md), which even uses endpoint inequalities; the following Pascal-interval proof is an alternative, not a new problem count. Induct on depths maintaining a nonnegative exact shadow with contiguous positive rank support. Its Pascal expansion has contiguous support and every strict interior coefficient is at least two. The next source polynomial, whose coefficients are 0 or 1, cannot use a rank outside that support: as x->0 or x->infinity an offending exterior term would violate all-bias Kraft. Subtract the source coefficients. Every interior coefficient remains at least one, and only endpoints may disappear, leaving an interval or empty. If empty, all future demands vanish by Kraft at a fixed positive bias. This proof requires no code positions or rank bound.

The rank-six witness also yields a family with the *only doubled rank* at any desired r>=1, at maximum rank r+5. Prefix every witness word by b^(r-1), and add the prefix spine a, ba, ..., b^(r-2)a (empty when r=1). The spine consumes all prefixes outside the b^(r-1) subtree. At each spine depth the exact target is the available highest coin; descending greedy pays it and retains the sole b-prefix. Every subsequent target and signed residual is the original witness shifted by r-1 in depth and rank. The final Bernoulli deficit is multiplied by q^(r-1), so all-bias Kraft persists, and weighted infeasibility persists by greedy necessity. All positive types except r have cap one; rank r has cap two. Literal distinctness is preserved by prefixing. This is a scalar construction, not a claim that arbitrary UD codes are infeasible.

A further natural open finite-state frontier is whether, for every d, caps one through rank d-5 and caps two on the last five ranks guarantee weighted feasibility. The shifted witnesses show why that boundary, if true, is sharp. The rank-seven case is established below; the subsequent [rank-eight certificate](rank-eight-lastfive-agent121.md) extends the same threshold through d=8, with d>=9 still open.

## 4. Sharp last-five multiplicity theorem at rank seven

For B<=7, every all-bias scalar histogram with v_(k,0),v_(k,1),v_(k,2)<=1 and v_(k,j)<=2 for j=3,...,7 has an exact weighted prefix realization, irrespective of length. This is sharp with respect to the rank-two cap: the shifted rank-six obstruction with r=2 has maximum rank seven and only rank two doubled, with every other type capped at one. Thus the last-five threshold holds for d<=7 and is sharp for d=6,7. Genuine UD codes within the feasible class receive A34's linear cardinality bound.

**Safe-state lemma (all d>=3).** At a successful cutoff let g be the contiguous actual greedy inventory, h the signed Parikh residual, and assume max rank g=d-2, g_(d-2)>=2, and deg h<=d-2. The next source row has maximum rank <=d-1: otherwise the signed update (1+x)h-v has a strictly negative highest coefficient, contradicting all-bias Kraft. The actual expanded inventory has smallest denomination 2^(-(d-1)), so the next demand is payable by weighted Kraft and interval completeness. Moreover, after this payment the inventory is empty, or its maximum rank is at least d-1: expansion gives at least two smallest coins. If any larger coin survives, descending greedy can use at most one smallest coin, since all intervening ranks are present and each subsequent denomination is exactly half its predecessor. If no larger coin survives, a nonempty residual must consist of smallest coins. Reaching rank d-1 or empty stock is permanently safe for every future demand of rank <=d. No assumption of exact Parikh realizability or literal UD is needed.

The [rank-seven replay](../sims/lastfive_prune121.py) restricts the rational Sturm automaton to the stated cap and prunes exactly these safe successors. Local result: **58926 reached unpruned states, 8000187 successful low edges of which 7866106 lead to pruned safe states, zero fail and zero overflow edges**. Every reachable successor is either processed, pruned by the proved lemma, or permanently safe by the existing rank/empty rule. Therefore closure, not any finite length bound, proves the theorem. The unpruned attempt exceeded memory after 2.4 million reached states; safe-state pruning is essential to this practical certificate. The subsequent [rank-eight certificate](rank-eight-lastfive-agent121.md) closes that generalization.

### General safe-growth extension for higher-rank enumeration

Let every future normalized weighted target be bounded by C>0 (for fixed multiplicity caps, take C=sum_j cap_j 2^(-j)). At a successful cutoff let actual maximum rank m<d-1, signed degree <=m, top coin count g_m>=T+1 where T=d-1-m, and lower-rank mass L=sum_(j<m)g_j2^(-j)>2C(1-(2/3)^T). Then the state is permanently safe. Indeed at each step until T the leading coefficient restricts the source rank to at most current maximum+1, giving exact payable demand. If the preceding lower mass is L_i and top count c_i, expanded mass below the new top is (3/2)L_i+c_i2^(-(m+i)), and hence after paying at most C, lower mass is at least (3/2)L_i-C. Iterating gives L_i> (3/2)^i L-2C((3/2)^i-1)>0 for i<=T. Thus a larger coin survives; contiguous greedy stock implies at most one new smallest coin is paid. Inductively c_i>=c_0-i>=1 and actual maximum grows by one every step. Signed degree grows by at most one, so the argument closes. At step T actual maximum reaches d-1, permanently safe. This analytic extension is not used in the rank-seven computation; it is used in the subsequent compact C++ [rank-eight certificate](rank-eight-lastfive-agent121.md), which resolves the prior memory bottleneck at d=8.

Combined push-triggered [CI replay](https://github.com/FlareZ123/sniper/actions/runs/49482881175), exact branch revision `698ba4a05e81293acd188526f2d65852c9a706e0`: queued at publication. This includes rank-seven closure, the literal witness exclusion and n=23 bayonet census. Earlier [rank-six replay](https://github.com/FlareZ123/sniper/actions/runs/49481453057) also remained queued. The local results above do not depend on CI completion.
