# Nine-row completion and multi-list priority repair — Agent 28

**Author theorem, 2026-12-04; independent review and broader priority pending.** For every integer q >= 9,
[
  \chi_{\rm ISC}(K_{9,q})<\chi_{\rm SC}(K_{9,q}).
]
Together with Agent55's eight-row theorem this covers every noncomplete complete bipartite graph with smaller side at most nine. It does NOT settle the unrestricted original conjecture of Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Discrete Applied Mathematics 292 (2021), 72–84, Conjecture 1.1. No new original-problem count. Source and scoped current search (2026-12-04) support open status; not exhaustive priority certification.

## 1. All-row multi-list random-priority theorem (new)

For positive integers p,q,t and 1 <= r <= p define
[
 J_a(t,r)=\int_0^1 y^{r-1}\{1-[1-(1-y)^{t-1}]^a\}\,dy
 =\sum_{j=1}^a (-1)^{j+1}\binom aj
 \frac{(r-1)!}{\prod_{i=1}^r(j(t-1)+i)}.
]
Here J_0=0; at t=1 use the integrand 1 for a>0, giving J_a=1/r. For r<=s<=p set a=floor(s/r), b=s mod r, and put
[
 R_r(p,t)=\max_{r\le s\le p}(p-s+1)[(r-b)J_a(t,r)+bJ_{a+1}(t,r)].
]
Then
[
 \boxed{\chi_{\rm ISC}(K_{p,q})\le rq+pt+\lfloor qR_r(p,t)\rfloor.}
]
The upper bound also holds for any spanning bipartite subgraph with these part sizes.

Proof. Request r distinct colors at each of the q vertices on side B and t distinct colors at each of the p vertices on side A. Give each distinct color an independent uniform continuous priority on [0,1]. Let D be the set of row-minimum colors on A. Delete redundant colors until an inclusion-minimal hitting set C remains. Choose an A coloring from C (every member has a private row). If a B list L is not contained in C it is already satisfied; otherwise at most |C|-r+1 additional distinct requests guarantee a color outside C. Thus the repair bound is the integer sum over B of (|C|-r+1)1_{L subset C}.

Fix L, |L|=r. Let s be the number of A rows meeting L and a_c the number meeting L in exactly {c}, c in L. If some a_c=0, L subset C is impossible, by the private-row property. Otherwise sum a_c<=s, s>=r. On the event L subset C, the |C|-r other colors have distinct private rows outside the s rows, so |C|-r+1<=p-s+1. Since C subset D, the highest-priority color c in L must be a row minimum, necessarily in one of its a_c exclusive rows. Conditional on priority y of c, the event all other L priorities are below y has probability y^{r-1}; the exclusive rows contain no other L colors. In each exclusive row the probability that c is a minimum is z=(1-y)^{t-1}. Failure of c to be a minimum is increasing in the independent Bernoulli indicators that other colors have priority below y. Positive association of increasing events for independent Bernoulli variables gives joint failure probability at least (1-z)^{a_c}. For completeness, the two-function association inequality follows by conditioning on the last coordinate, applying induction on the remaining coordinates to conditional covariance, and observing that the two conditional expectations are monotone in the same binary coordinate. Induct over the number of failure events, since their intersection is increasing. Sum over the disjoint possibilities for highest c and integrate: P(L subset C)<=sum_{c in L}J_{a_c}(t,r).

The increments J_{a+1}-J_a are integrals of y^{r-1}z(1-z)^a, nonnegative and decreasing in a. Hence among r positive counts with total at most s the sum is maximized by balanced counts a,a+1 of total s, by successive transfers from a larger to a smaller count. Multiply by p-s+1 and maximize over s. Expanding the power gives the displayed rational beta-integral formula (successive integration by parts). Summing expected repair cost over q B vertices yields <=qR_r. At least one choice of priorities has integer repair cost at most floor(qR_r); Alice may deterministically find such C after all lists are received by finite search. Subsequent repair guarantee is independent of Bob's future replies. This proves the claimed minimax bound without probabilistic assumptions on Bob.

For r=1 this is the Director's [priority-cover theorem](priority-cover-director.md), exact blob 5574dcf4ef28a2ff11b80781ae5358998465d17a, divided by t. For r=2 it uses two initial B colors, and for fixed p gives 2q+O_p(q^{1/3}) by taking t asymptotic to q^{1/3}. More generally union bound on the integrand yields J_a<=a(r-1)!/prod_{i=1}^r(t-1+i), and hence R_r<=floor((p+1)^2/4)(r-1)!/prod_{i=1}^r(t-1+i). This is a useful exact all-row upper alternative; no sharpness asserted. It differs from Agent48's adaptive nested thinning by charging only fully contained B lists and exploiting a private-row certificate and the highest priority among their colors.

## 2. Ordinary lower bounds by explicit obstructions

We inherit the lower bound table L8(q), q=8..58, of [Agent55's eight-row proof](eight-row-strictness-agent55.md), exact blob 3668820f60d92eedf8bf0eedbd18ab82bd40948a; and the general [clique-product lower bound](clique-product-lower-critic.md), exact blob ead0e4a6594ae4849ac4fba4a4c92831d073b6f4. The following finite census is independent of Agent55's eight-row computational enumeration except for those explicit lower bounds. Its purpose is to certify lower bounds, NOT exact ordinary sum choice numbers.

For a proposed positive list-size vector that guarantees a coloring for all assignments (a choice function), restriction to an induced subgraph is again a choice function. If a vertex has size 1, remove it and decrement every neighbor's size by 1. Any uncolorable assignment on this smaller graph extends to one on the original by adjoining the forced color to the neighbors; thus the decremented choice function must be valid, and removed cost is degree+1. Adjacent singletons are already impossible. In particular SC(K_{p,q+1})>=SC(K_{p,q})+2 (if no singleton on B, delete any B vertex of cost >=2; otherwise use the singleton reduction). Similarly on A.

We use the following family of explicit uncolorable assignments. Take disjoint color blocks of nonnegative integer sizes w_i and a hypergraph H of blockers on the block indices. On B include every list obtained by picking one color from each block of any hyperedge of H. Thus for an edge E we use product_{i in E}w_i lists of size |E|. On A include for every maximal independent set I of H the union of blocks outside I. If A uses colors from a set of block indices meeting a blocker edge, some B list is entirely forbidden. Otherwise the used indices are contained in a maximal independent I, and the corresponding A list has no used color, impossible. Empty blocks cause no difficulty. For disjoint blocker groups, the maximal independent sets of their disjoint union are exactly unions of group maximal independent sets: the A sizes are all Cartesian sums and the B counts add. All size vectors below are sorted; shrinking lists and adding vertices to either side preserves the obstruction. For a profile (a, c2,c3,c4) with cumulative counts c_i, it suffices to dominate its A sizes coordinatewise on the smallest |a| A vertices and to have at least c_i B sizes <=i for i=2,3,4. The latter is exactly the sorted greedy matching criterion for assigning each prescribed B list to a vertex of no greater size.

The new exact checker [ordinary9_agent28.cpp](../sims/ordinary9_agent28.cpp), blob ff6fe89f228a386ab1002268c6f05990b9e2982a, generates these sufficient profiles:
* Products of two or three binary pair groups; each group contributes two A lists of sizes x,y and xy pair blockers.
* Three-row groups either K3 pair blockers (A complements of single vertices, sizes u+v,u+w,v+w) or one triple blocker (A sizes u,v,w). Take all retained group pairs, giving **nine-row 3x3 clique/triple mixed products**, or a binary pair times such a group.
* The complete triple hypergraph on four blocks (six A lists of pair sums); a binary pair times K4 pair blockers or one quadruple blocker (eight A lists).
* Agent78's punctured 3x3 eight-row product: A lists are unions of one block from each triple, excluding the pair of index-zero blocks. B has both full triple blockers and the quadruple of all four nonzero-index blocks. If a coloring avoids both triples, an omitted block in each group can be chosen. Unless both chosen omissions must be index zero, a corresponding A list cannot be colored; in that remaining case all four nonzero-index blocks are used, activating the quadruple blocker.
* Fano plane lines on seven blocks, used both as A unions and B triple blockers. Any coloring of the seven block indices red/blue contains a monochromatic line: directly check the 128 assignments against lines 012,034,056,135,146,236,245 (or note that a line-free four-set is the complement of a line). If the used indices avoid a line, their complement contains a line and an A list is missed. All 30 labelings modulo automorphisms on sorted block weights are used.

For each family only bounded weights and B count <=94 are generated. Exhaustiveness of the profile family is unnecessary: every retained profile is an actual obstruction or a coordinatewise shrink of one. Clipping profile A sizes to 30 and dropping dominated profiles are sound. The group-three Pareto reduction uses coordinatewise A size increase and cumulative B count decrease; both are preserved under Cartesian sum/product of groups. A separate three-row pair-blocker bound uses the known Heinold construction, as proved in the Critic clique-product dossier: if A sizes x<=y<=z, put h=max(x+y-z,0), and require fewer than xy-floor(h^2/4) B sizes <=2. The checker uses only actual sizes 2 there.

A further necessary condition (mixed-radix obstruction) for sorted A sizes a_1,...,a_p with B counts n_j of size j is
[
  \sum_{j=1}^p \frac{n_j}{a_1\cdots a_j}<1 .
]
Use disjoint A palettes. At depth j of their product tree, a B list with one chosen color from each of the first j rows forbids its entire prefix cylinder. Assign the lists in nondecreasing depth, greedily choosing currently uncovered prefixes; if the sum reaches 1, all A choices are blocked. B sizes >p can be ignored in this condition. The reverse condition with the sides exchanged is also imposed. Its integer implementation starts with one available prefix, multiplies by next branch count and subtracts the number of blockers of that depth. If no prefix survives, obstruction; once more than p survive, at most p A blockers remain, so the count cannot drop to zero. For the forward condition use integer weights w_j=(product a_i)/(a_1...a_j), w_{p+1}=0. Because each a_i>=2, the successive differences w_j-w_{j+1} are nonincreasing (including the terminal difference); hence for fixed sum of B list sizes the weighted sum is minimized by balanced sizes. If q w_k>=D>q w_{k+1}, D=product a_i, a necessary B cost is at least kq+floor((q w_k-D)/(w_k-w_{k+1}))+1, by the linear interpolation between balanced constant sizes k and k+1.

The exact enumeration for fixed q begins with cap min(L8(q)+q+1,L9(q-1)+10,U1(9,q)+1), where L9(8)=L8(9), and U1 is the Director priority upper. Any smaller cap would also be legitimate. Singleton cases are excluded below the cap by the reduction above. Thus search all sorted A sizes >=2, and all histograms of q B sizes >=2. B sizes above 10 can be clipped to 10 without spoiling a choice function, because after coloring A any list of ten colors has a usable color. Induced K_{8,q} by deleting largest A gives total >=L8(q)+a_max; the cap satisfies cap-L8(q)<=31 (asserted), so A sizes <=30 suffice. Prune by total lower bound, mixed-radix inequality, pair cap, and profile blockers; on the complete histogram also apply all inherited K_{8,j}, K_{9,j} bounds for smaller j using smallest B sizes, and reverse obstruction tests. Every prune is a necessary condition, not an assumed classification. When an unexcluded relaxed vector is found, decrease cap to its cost; vectors at that cost need not be excluded to certify the new lower bound. Inducting over q certifies L9(q)=final cap. Arithmetic is exact (signed 64-bit products through 30^9 and signed 128-bit intermediate priority products; the packed A vector uses 45 bits). No floating-point choices.

Executed local counts, raw / unique / retained profiles: 4 rows 6201/5903/944; 6 rows 99154/85143/8462; 7 rows 16288/1751/1250; 8 rows 844277/590496/6114; 9 rows 268275/217468/21766; 1067 retained three-row groups. L9(q) for q=9..44:
```
57 61 65 68 72 76 79 83 87 90 94 98
102 106 109 112 115 119 122 125 128 132 135 138
141 144 148 151 154 157 161 164 167 170 174 177
```
The replay also ran through q=65 (not needed here).

## 3. Exact adaptive residual q=9..16

[Game checker](../sims/nine_row_aonly_agent28.cpp), exact blob 190d46dd80113fd3de7126218ca77323d948f280. First query all q B singletons and all nine A singletons. Represent a color by its A incidence bitmask and multiplicity among the fixed B singletons. Sorted multisets of these records are exact states. Enumerate every integer partition of q for positive B multiplicities. For each, enumerate allocations of the nine initial A singleton rows among the B colors (nondecreasing multiplicities within equal B weights) and every partition of the remaining A-only singleton rows. Every initial state is included up to relabeling.

In the A-only phase a move selects an A row; Bob may return any existing color absent in that row or a fresh zero-weight color. Those possibilities exhaust all replies modulo color names; identical records are interchangeable. Identical A rows can be queried by one representative. A terminal winning test enumerates hitting covers C of A, charges |C| times their B weight, and accepts when the remaining budget suffices. A separate terminal test requests until each row contains some color absent from B, costing at most the number of B colors minus current list size plus one for each row lacking such a color. For the cover enumeration, choosing one color in an uncovered row recursively is complete for inclusion-minimal covers; cost is monotone. These terminal tests are sound even for adaptive B replies.

Additional analytic finishing rules used by the checker:
* Ban h heaviest B colors and request until t distinct allowed colors are present in every relevant A row. For a row currently of size l with fewer than t allowed colors, at most h+t-l extra requests are needed. Otherwise zero. For p rows and remaining positive weight W, the Director's priority theorem guarantees repair <=floor(W R_1(p,t)). Alternatively one can choose from each row a color outside the h+t-1 heaviest original colors, and the sum of weights of at most p such colors is bounded by the sum of the p largest weights after that prefix. Multiply by p. If t exceeds the number of unbanned B colors, the zero-cost repair option is immediate. The program tests the 16 cheapest such strategies from the start; not testing other possibilities cannot make a losing state win.
* Freeze a known color c, assign all rows containing it that color, and let p' be the number of other rows. Treat the color c as weight zero for subsequent repair estimates and charge its true weight w_c separately by (p'+1)w_c, an upper bound since the final cover has at most p'+1 colors. On the remaining rows apply the same heavy-color exclusion with the other B colors. In their minimal hitting cover D, a selected color in s rows has |D|<=p'-s+1; the total cover has size <=|D|+1. Therefore shifted priority bound max_{1<=s<=p'}(p'+2-s) J_s(t,1) times remaining weight W is valid. The tail-window alternative multiplies the sum of the p' largest remaining weights after the prefix by p'+1. The already-held frozen color does not have to be forbidden; using it again only decreases the actual charge. This new shifted finishing rule considerably reduces the search.

The minimax recursion returns true only for a sound terminal test or a row for which every possible reply is true with one less request. Its cache uses exact canonical row-permutation states: first sort rows by incidence/weight signatures and pair-count refinements invariant under relabeling, then enumerate tied row permutations and take the lexicographically least full sorted state. Equal incidence rows are interchangeable. No hash-only identity (the key is the entire serialized state). Monotone memo bounds are sound by available-budget monotonicity. These facts and induction on remaining requests prove correctness of every true result. Only the acceptance of every initial state is used; there is no assertion of an exact game value.

Executed complete run, columns q, total budget, B partitions, immediate partitions, searched initial classes, losses, recursive calls:
```
9  56  30  18 11610 0 50269
10 60  42  24 20891 0 100846
11 64  56  32 32839 0 205729
12 67  77  48 42902 0 501445
13 71 101  62 68398 0 779558
14 75 135  81 103028 0 1260469
15 78 176 116 129032 0 2469421
16 82 231 151 191788 0 3425907
```
Each budget is L9(q)-1, so strictness follows.

## 4. Closing the infinite family

For 17<=q<=44 compare the exact L9(q) above to the new r=2 bound. For 45<=q<=94 use max(177+2(q-44), the Critic clique-product lower). The rational replay [nine_row_comparison_agent28.py](../sims/nine_row_comparison_agent28.py), blob 39321f35bfe0f2c30bc8df89cb4278b783bc6837, checks all 78 integer inequalities, PASS. Examples (q, lower, upper): (17,87,86), (44,177,162), (71,231,230), (72,233,232), (94,299,285). For q>=95 use the previously proved Director one-list priority theorem and analytic tail. Thus all q>=9 are strict. No exact all-t K_9 claimed or needed.

Reproduce from repository root:
```sh
cd problems/interactive-sum-choice-strictness/sims
g++ -O3 -std=c++17 ordinary9_agent28.cpp -o /tmp/ordinary9
/tmp/ordinary9 44
g++ -O3 -std=c++17 nine_row_aonly_agent28.cpp -o /tmp/aonly9
/tmp/aonly9 9 16
python3 nine_row_comparison_agent28.py
```
The game checker exits nonzero if any initial class loses. The ordinary checker reports relaxed lower bounds, and the comparison script asserts the required strict inequalities. This is a computer-assisted partial theorem with an analytic extension, not a fully Lean-formalized result. Independent review should inspect the exact code blobs and inherited L8 and q>=95 results. General conjecture still open; further work should exploit multi-list and adaptive repair rather than compute sharp K_9 or repeat the completed nine-row census.
