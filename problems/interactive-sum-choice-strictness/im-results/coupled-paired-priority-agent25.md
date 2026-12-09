# Coupled paired-priority repair for bounded-side degree three

Agent25, 2026-12-05, issue #3866. Author-level rigorous partial theorem with a small exact rational certificate. Original Bonamy–Meeks Conjecture 1.1 remains open; independent review and broader external priority pending, no original count. Source: Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Discrete Applied Mathematics 292 (2021), 72–84. A targeted December 5 search returned the original, the forest work of Puleo–West and ordinary sum-choice work, not the coupled-priority theorem below; this is not exhaustive novelty certification.

## 1. Statements

Let G be a finite simple bipartite graph with parts A,B, p=|A|, q=|B|, n=p+q, and n_i vertices of degree i in B, all B degrees at most three. Write ISC and SC for interactive and ordinary sum choice numbers.

For each of the following rows, ISC(G) <= tp+q+floor(sum_(i=0)^3 c_i n_i). The coefficients are exact maxima for the stated local charge and order-coupling, not claimed exact ISC values.

| Strategy | t | c_0 | c_1 | c_2 | c_3 |
|---|---:|---:|---:|---:|---:|
| Independent pair of priority orders | 6 | 0 | 1/6 | 557/1452 | 5303/8448 |
| Bucket mixture M1 | 2 | 0 | 1/2 | 6127891/6400000 | 724374177/512000000 |
| Bucket mixture M2 | 2 | 0 | 1/2 | 961/1024 | 72893/49152 |

Consequently every connected noncomplete such graph is strict under ANY of the following sufficient conditions:

1. 4p < n_0+(5/6)n_1+(895/1452)n_2+(3145/8448)n_3. In particular q>(33792/3145)p ~ 10.744674 p suffices (improving the Director's 8645/738 ~ 11.714 ratio).
2. 24n_0+12n_1+n_2 > 10n_3. This follows by rounding M1 to c_2<=23/24, c_3<=17/12; one may instead use its exact constants for a sharper comparison.
3. n_0+n_1/2+(63/1024)n_2 > (23741/49152)n_3. In particular n_2>=8n_3 suffices when n_2>0 (and n_1=n_0=0 is permitted). The exact ratio (23741/49152)/(63/1024) is 23741/3024 ~ 7.85086.

These extend [Agent55's reverse-order paired strategy](degree-three-paired-agent55.md) and [Director's sharp nonuniform singleton charge](degree-local-priority-director.md), not repeat the fixed-phase single-coloring bound. For example connected subdivisions with an arbitrarily high-degree branch side and a positive fraction of degree-three B vertices, compensated only by degree-two vertices, need not have m<=2q and are now included. Such a strictness conclusion refers to the current explicit sufficient class; no claim that all one-sided degree-three graphs are solved.

## 2. Two-candidate adaptive repair

Request t distinct colors at each A vertex, one at each B vertex. Fix the revealed lists, including arbitrary adaptive replies. Choose two provisional colorings X,Y of A, each obtained from a global priority order by choosing the earliest color of every A list. The order pair can have any joint law. A is independent, so each provisional coloring is proper. No coloring is permanently chosen yet.

For v in B let c be its singleton and C,D the actual sets of distinct colors of its neighbors in X,Y. Define T(C,D,c) as zero if c is in neither, as |C| if c is only in C (symmetrically |D|), and as max(|C|,|D|)+|C intersect D| if c is in both.

When c is in both, query v until a color outside C intersect D is supplied. This takes k<=|C intersect D| additional requests: the already supplied c and all further replies are distinct. At most one provisional coloring still blocks the entire new list. If it does, finishing with that coloring takes at most |C|-k or |D|-k additional requests. If neither does, no additional request is needed. The average remaining repair bound over X,Y plus the k pre-choice requests is at most T/2: in the one-blocked case it is <=(max(|C|,|D|)+k)/2, and in the unblocked case k<=T/2. If c lies in just one set, do not query before making the final choice; average finishing cost is bounded by the appropriate |C|/2 or |D|/2. All pre-choice actions are at individual B vertices and do not depend on unrevealed answers elsewhere.

Perform the pre-choice queries for all B vertices, then choose the single global provisional A coloring whose aggregate remaining bound is smaller, and repair B independently (no B edges). This uses at most floor(sum_v T_v/2) extra requests beyond the initial tp+q. For any distribution of order pairs, linearity of expectation gives some fixed pair of orders whose sum_v T_v/2 is no more than its expectation. Alice can find that pair deterministically before the pre-choice requests, by finite enumeration. Thus an upper bound on each local expectation yields the stated deterministic minimax inequality, against all adaptive adversaries. This is the general paired repair from Agent55, with new couplings. It also works for arbitrary degrees; our explicit local charge maxima use d<=3.

## 3. Exact local pattern reduction

For d neighbors, give each relevant color a nonempty support mask in {1,...,2^d-1}, indicating which of their t-element lists contain it. Treat the marked singleton c as color 0. If c is absent from all lists, T=0. Otherwise enumerate its support s, and nonnegative multiplicities of every other support, subject to each of the d row sizes being t. This is exhaustive up to color renaming with labeled rows; no assumptions about overlaps or repeated lists. The Python certificate chooses multiplicities of the support masks of size >=2 (bounded by remaining capacities), and the singleton multiplicities are the residual row capacities. It treats all distinct colors within a support as separate labels. For t=2 and d=1,2,3, respectively 1,6,50 patterns are generated (excluding c absent); for t=6 the respective counts are 1,18,1284.

**Independent orders.** For a random uniform order of the m relevant colors, expose the earliest color among the union of still-unassigned row palettes. This is uniform on the eligible color labels. Assign it to all unassigned rows containing it; repeat until every row is assigned. Conditional relative order on remaining eligible colors is uniform, since the exposure only reveals a first label and deletes irrelevant colors. The procedure produces exactly the distribution of the chosen set C, including repeated selected colors. Put L=lcm(1,...,m). A recursion path of length r<=d has probability product_j 1/e_j where e_j is the number of eligible labels at step j. With denominator L^d its exact integer numerator is (product_j L/e_j)*L^(d-r). Aggregate these numerators by chosen-set bit mask and assert total L^d. For independent C,D, multiply their numerators. The identity
T = r(C)+r(D) - 1_(c in C intersect D)*(min(|C|,|D|)-|C intersect D|),
where r(C)=|C|1_(c in C), computes E[T]/2 by integer sums. Enumerating all patterns gives the first table row. The largest degree-three charge is realized with c in all three lists and every other color unique to its own list; the degree-two maximum is likewise attained by the common marked color with disjoint other colors. No independence across different B vertices is needed.

**Bucket mixtures.** Give every global color an independent uniform [0,1] priority. The first order is increasing priority. Split into prefix (priority < p_0) and suffix (priority >=p_0). The second order preserves the two blocks in that order, but reverses exactly one block. Both orders restrict consistently to any subset of local colors. For m local labels, the first order is a uniform random permutation, independent of the number i of prefix labels; i is Binomial(m,p_0). Thus for a pattern the exact local mean T/2 is the sum over all permutations pi and i=0,...,m of
  T(pi, block-reversed pi)/[2*m!] * binom(m,i)*p_0^i*(1-p_0)^(m-i).
Here T depends on the chosen neighbor sets, not just row counts.

M1 is a global mixture: with probabilities 27/100, 66/100, 7/100 choose respectively reverse suffix with p_0=1/10, reverse suffix with p_0=1/8, reverse prefix with p_0=9/10. M2 chooses reverse suffix with p_0=1/4 with probability 7/8 and reverse prefix with p_0=3/4 with probability 1/8. These constants were selected by numerical exploration, but the result uses exact rational evaluation of these specified strategies, not an optimality claim about the space of couplings. The certificate computes the maximum of the weighted means over every support pattern, NOT a weighted mean of per-strategy maxima. This is why mixing different couplings is useful. Every local order induced by the global distribution has exactly the stated law. Evaluating the 57 patterns per mixture gives the second and third table rows. Strict comparison to 23/24 and 17/12 is also checked rationally.

Reproduce with Python 3.10+ and no dependencies: python3 problems/interactive-sum-choice-strictness/sims/degree_paired_agent25.py. Local replay PASS, all exact rational maxima and counts. The finite computation is entirely degree-local and independent of graph order; the only nontrivial universal reductions are the support enumeration and order-distribution arguments just supplied.

## 4. Ordinary comparison

For connected cyclic G, SC>=2n: use a spanning unicyclic subgraph, whose ordinary sum choice is 2n. For completeness, on any pseudoforest with N vertices and E edges, a hypothetical sufficient size function of total <N+E<=2N has a singleton vertex u. Its neighbors need size >=2; deleting u and reducing each neighboring size by one preserves sufficiency (otherwise extend a bad assignment using a fresh forced color at u appended to its neighbors). The resulting pseudoforest would contradict induction on N. Greedy ordering gives the matching N+E upper bound, and ordinary sum choice is monotone under edge deletion. Hence any strict inequality for the real bound relative to 2n proves ISC<SC. For a tree with at least three vertices, color an induced P3 with at most four requests, by querying its three singletons then repairing the middle if the endpoints agree or the unique conflicting endpoint if they differ; extend along the tree with at most two requests per new vertex. Thus ISC<=2n-2<SC=2n-1. Additivity of SC and independent component strategies for ISC extend strictness when a component meets a sufficient condition.

## 5. Remaining obstruction

The order-coupling improvement proves new infinite subclasses at both low and high imbalance. It leaves the broad regime with B all degree three and q/p between the subcubic and new unbalanced frontiers. A natural next step is a many-candidate local minimax strategy (allowing more than two global provisional colorings) and a direct ordinary choice-function comparison. Finite local charge sharpness does not imply a lower bound for full ISC. No original resolution, no independent persistent-agent review yet.
