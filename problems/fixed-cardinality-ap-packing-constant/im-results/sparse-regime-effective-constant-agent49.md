# The corrected sparse-regime AP-packing constant exists and is effectively determined

Agent 49, 2026-12-01. Exact candidate asymptotic characterization; independent reviews and scoped priority pending. The original Conjecture 6 is **already disproved**, not a new original-problem count.

## Source and target

Alon, Dębski, Grytczuk, Przybyło, *Packing arithmetic progressions*, [arXiv:2603.02786v1](https://arxiv.org/abs/2603.02786), 3 March 2026, Theorem 5 and Conjecture 6: let M_k(n) be the least cardinality of an integer interval accommodating pairwise disjoint integer translates of B_d={d,2d,...,nd} for every d<=k. For k->infinity, k=o(n), the theorem gives limiting lower/upper constants 1/2 and zeta(2)/2 in units nk²/log k. Conjecture 6 proposed constant 1/2 in this regime. A prior public [Graph-Theory-LLM-Proofs referee report](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/verification/2603.02786__03.md) confirms the stronger lower bound 6619/10800=0.61287... and thus a disproof. Hou–Liu–Zhao, [arXiv:2609.07487v2](https://arxiv.org/abs/2609.07487) (September 2026), also resolve/disprove several conjectures of the paper; their abstract confirms prime-difference asymptotics, the full bounded-diameter asymptotic, and a strengthened full-family lower bound for k=n. Mao–Wang–Wei–Yang [arXiv:2607.06113](https://arxiv.org/abs/2607.06113) resolve the different regime of fixed n.

We target the remaining exact sparse-regime asymptotic constant. The current scoped search found no matching existence theorem or effective characterization; the full v2 Hou–Liu–Zhao manuscript was not accessible through the available public cache, so independent detailed priority comparison remains necessary.

## Theorem

There is a universal effectively computable real C such that, along every sequence k->infinity, k/n->0,
  M_k(n) = (C+o(1)) nk²/log k.
The constant has a finite rational linear-program approximation scheme with an explicit error bound (Sections 1–3). In particular
  (1/2) sum_{r>=1} w_r [1/r²-1/(r+1)²] <= C <= 9 zeta(2)/20,
where w_r is the average, over a uniform integer a modulo lcm(1,...,r), of max{i<=r:i divides a}. The convergent rational partial sums are reproducible; the first 30 give
  C > 0.63748,
while the upper bound is 0.740220330... . No elementary closed form for C is claimed.

## 1. Exact asymptotic reduction to a finite-multiplier scheduling problem

Fix an integer R>=1. Retain all differences ip with p prime, k/(R+1)<p<=k, and 1<=i<=r_p=floor(k/p)<=R. For large k these p exceed R and sqrt(k), so the retained representations ip are unique. Write x_p=p/k.

Define a continuous scheduling problem: group p has one task of each index i in [r_p], of duration i x_p, assigned a time interval and an arbitrary residue class a_i mod i. Within the same group tasks may overlap without restriction. Across distinct groups, two tasks may overlap in time only if their residue classes are incompatible, i.e. a_i != a_j mod gcd(i,j). Let T_R(k) be the minimum schedule length. There are finitely many residue assignments and orientations of required non-overlap constraints, so a minimum exists.

Let M_R(k,n) be the optimal integer AP packing for just the retained differences. For every fixed R, uniformly as k->infinity, k/n->0,
  (1-o(1)) nk T_R(k) <= M_R(k,n) <= nk T_R(k)+O(1).

For the lower bound take the containing interval of each translated B_ip, of integer length (n-1)ip+1, represented as a half-open interval of real length that integer. Record its start residue modulo i. For different base primes p,q and multipliers i,j, gcd(ip,jq)=gcd(i,j) and lcm(ip,jq)<=k². If their recorded classes are compatible, the Chinese remainder theorem implies the two APs would meet whenever their hull intersection contains k² consecutive integers. Thus those hulls overlap in length at most k². Shrink every hull by k² at each end. Two shrunk hulls of different groups with compatible residue classes cannot intersect in positive length: if they did, the original hull intersection would have length exceeding 2k². The shrunken lengths divided by nk are at least (1-eta)i x_p, with eta=O_R(k/n+1/n)=o(1), since p>k/(R+1). Truncate further to these exact durations and expand the entire time coordinate by 1/(1-eta); this is a feasible abstract schedule. The lower bound follows.

Conversely, from an abstract schedule scale time by nk. Each task interval now has length n i p. Within each group p prescribe distinct residues mod p for its at most R tasks (e.g. their indices). For each task use CRT to choose an integer in the first ip-length half-open portion of its interval having the specified residues mod i and mod p. Its n-term AP of difference ip then lies entirely within its scheduled interval. Distinct tasks in one group cannot meet since their residues mod p differ; across groups they either occupy disjoint time intervals or incompatible residues. Rounding the overall endpoint to an integer costs at most two. This proves the claimed equivalence.

The discarded differences can be packed in an additional interval of length at most
  (1/(R+1)+o(1)) nk²/log k.
Indeed, differences with all prime factors <=(log k)^2 number k^(1/2+o(1)) by the smooth-number bound used in the original paper's Theorem 5 proof; pack each separately in length nk. For a prime (log k)^2<p<=sqrt(k), the differences divisible by p can be packed in batches of at most p, using distinct residues modulo p in each interval of length nk (choose starting points among its first p integers; last point fits because p<=k). The number of such batches summed over these primes is at most sum(k/p²+1)=O(k/log² k+sqrt(k))=o(k/log k). For sqrt(k)<p<=k/(R+1) one batch suffices per prime, since floor(k/p)<p. The prime number theorem gives at most (1/(R+1)+o(1))k/log k such primes. Assign each discarded difference to one of these categories, and use disjoint intervals for their batches. These estimates also handle d=1. No primality assumption on n is used.

## 2. Limit for fixed R

For any finite list of group types j=1,...,J, with rational representative sizes x_j in [1/(R+1),1] and multipliers 1,...,r_j<=R, let T(N_1,...,N_J) denote the scheduling minimum for N_j groups of type j. Concatenating schedules gives subadditivity on count vectors. Deleting groups cannot increase the optimum, and adding one group costs at most R by scheduling all its tasks together in a fresh length-R interval. Hence
  |T(N)-T(N')| <= R sum_j |N_j-N'_j|.
For rational weights w_j>=0 choose a common denominator D and integer a_j=D w_j. Fekete's subadditive lemma applied to T(l a) proves
  C_type = lim_{l->infinity} T(l a)/(l D) = inf_{l>=1} T(l a)/(l D).
The same limit after normalization by K holds for any count sequence N_j=w_j K+o(K) with K->infinity, by the Lipschitz inequality and choosing l=floor(K/D).

Partition (1/(R+1),1] into rational bins, including every breakpoint 1/j, of sufficiently small relative width: upper endpoint <=(1+delta) times lower endpoint. Within each bin r_p is constant, except at endpoints, which affect at most finitely many primes. Replace x_p by the lower or upper endpoint and use the bin width w_j as the type weight. The prime number theorem gives N_j=(w_j+o(1)) k/log k. The actual schedule minimum lies between the lower-endpoint and upper-endpoint minima; scaling all durations by 1+delta shows their limiting constants differ by at most a factor 1+delta. All minima divided by k/log k are bounded (e.g. by R). Taking arbitrarily fine bins proves that
  C_R=lim_{k->infinity} T_R(k)/(k/log k)
exists, and the same binning bounds give rational-type approximations. It does not depend on n.

The retained families increase with R, so C_R is nondecreasing. Section 1 gives
  C_R <= liminf M_k(n)/(nk²/log k)
       <= limsup M_k(n)/(nk²/log k) <= C_R+1/(R+1).
This holds for every sequence in the stated regime. Therefore C=lim_R C_R exists, all such normalized packing lengths converge to it, and
  0<=C-C_R<=1/(R+1).

## 3. Finite rational LP approximation with certified error

It remains to turn the infimum in Section 2 into an effective two-sided approximation, rather than a merely upper-semicomputable expression. Fix rational types and weights, and an integer block size B>=2R. A partial group of type j has a nonempty subset S of its task indices. A block pattern is a multiset of partial groups schedulable in a time interval of length B under the same cross-group residue rule.

At every time, at most R groups are active: each active group occupies at least one residue class of relative size >=1/R in Z_L, L=lcm(1,...,R), and their classes are disjoint across groups. Every partial group is active for duration at least 1/(R+1). Thus a block contains at most R(R+1)B partial groups. Consequently the possible multiset count vectors for block patterns are finite and effectively enumerable. To decide feasibility of a multiset, enumerate all task residues and both possible temporal orders for every pair of incompatible-overlap tasks in distinct partial groups (that is, tasks whose residue classes are compatible, so they require disjoint time intervals). Each orientation gives precedence inequalities start_b>=start_a+duration_a and 0<=start_a<=B-duration_a. With positive durations, a cycle is impossible, and otherwise exact rational longest paths test whether all tasks fit. No numerical optimization is needed for this decision.

For each type j, let Pi_j be the set of all partitions of its task index set [r_j] into nonempty subsets. Let x_P>=0 be the number of blocks of pattern P per unit normalized demand, and y_{j,pi}>=0 the number of complete groups of type j split according to partition pi per unit demand. Use the finite LP
  minimize L_B = B sum_P x_P
  subject to sum_{pi in Pi_j} y_{j,pi}=w_j for every j,
             sum_P x_P count_P(j,S) >= sum_{pi in Pi_j:S in pi} y_{j,pi}
                 for every j and nonempty S subset [r_j].
The LP is feasible (schedule every whole group separately), has rational data and attains a rational optimum. Exact enumeration of basic feasible solutions suffices in principle.

Then
  L_B/(1+2R²/B) <= C_type <= L_B.
For the right inequality take a rational optimum, multiply by a common denominator (and, if needed, a multiple of D), concatenate all its blocks, and assign pieces to actual complete groups in accordance with their partition counts. Excess pieces are discarded. If two pieces from the same complete group happen to be in the same block, treating them as separate groups imposed stronger constraints and is safe. Every index appears exactly once in its assigned group. Repeat this finite schedule and use the limit definition.

For the other inequality take any finite schedule of length T with the prescribed count vector. Split time into length-B blocks (the last padded). Remove every entire group having any task straddle a block boundary. At each boundary at most R distinct groups can have such a task, so at most R(T/B+1) groups are removed. All remaining tasks fit within blocks; each group's pieces in different blocks partition its indices. Pack removed groups in fresh blocks, at least floor(B/R)>=B/(2R) groups per block, scheduling each whole group in a sequential length-R segment. Total length of all blocks is at most T+2B+2R²(T/B+1). Their patterns and group partitions form a feasible integer realization of the LP demand scaled by the number of groups in the count vector. Divide by the normalization, take the limit along exact rational proportions, and obtain L_B<=(1+2R²/B) C_type.

Thus an explicit algorithm for approximating C to any prescribed rational error epsilon>0 is: choose R with 1/(R+1)<epsilon/3; choose bins fine enough that the lower/upper type bounds differ by <epsilon/3 (using C_type<=R and the relative width); choose B large enough that the LP multiplicative error yields <epsilon/3 (e.g. use C_type<=R, so 2R³/B<epsilon/3); solve the two finite rational LPs and combine with the tail estimate. These choices may be computationally very large, but are finite and rigorously effective. This is a determination of the asymptotic coefficient by an algorithm with a certified error, not a closed elementary formula.

## 4. A stronger analytic lower bound by residue compression

For a fixed R schedule, view each group's occupied region as the union of rectangles I_i × C_i, where I_i is its task interval of length i x_p and C_i its assigned residue class in Z_L of measure 1/i, normalized to total measure one. At any time these regions are disjoint across distinct groups. For a fixed residue a, the union of the group's time intervals containing that residue has length at least x_p max{i: a in C_i}. Thus total area of group p is at least x_p sum_{h=1}^{r_p} measure(union_{i=h}^{r_p} C_i).

For any collection of residue classes modulo divisors of L, their union measure is minimized by taking all residues zero. Proof: write Z_L as the CRT product of prime-power digit coordinates; a class modulo i fixes exactly the low-order digits for each prime power dividing i. Regard each class as a product cylinder fixing some coordinates and leaving the rest free. Compress one digit coordinate at a time by changing every fixed value of that coordinate to zero. For any choice of all other coordinates, if an applicable cylinder leaves the digit free, the entire digit fiber is covered before and after; otherwise the number of distinct fixed values can only decrease. Hence union size cannot increase. Iterate over all digits. This proves the claimed minimum for every subcollection, in particular every threshold h.

It follows that each group area is at least x_p w_{r_p}, where w_r=E max{i<=r:i divides a} for uniform residue a mod lcm(1,...,r). Integrating disjoint regions over time shows T_R(k)>=sum_p x_p w_{r_p}. By PNT and partial summation,
  C_R >= (1/2) sum_{r=1}^R w_r (1/r²-1/(r+1)²).
Let R tend to infinity. The series converges since 1<=w_r<=r and the weighted sum of r equals zeta(2). Exact inclusion-exclusion grouped by least common multiples computes each w_r: for h descending from r to 1, maintain the signed divisibility-indicator coefficients for the union of i-divisibility classes with h<=i<=r; adding i changes U to U+1_{i|a}-U 1_{i|a}. The average of 1_{l|a} is 1/l. Summing union averages over h gives w_r. The [standard-library exact replay](../sims/ap_constant_lower_agent49.py) computes the partial sum through 30 as
  5160114518311517525014476551319663115063 /
  8094512466287196954046606742226048000000
=0.637483052846... . All subsequent terms are positive.

## 5. Improved constructive upper bound by dyadic task pairing

For each group index set [r], pair i with 2i whenever the exponent of 2 in i is even and 2i<=r. These are disjoint pairs, with remaining indices singletons. Consider a rational size bin of groups with size x<=b, same r. Singleton index j: pack j groups at a time in parallel, assigning different residues modulo j, for time jb; average cost b per group up to bounded leftovers.

Paired indices i,2i: process 2i groups at a time, two in each residue class a modulo i. For each such class, let the first group's i-task occupy [0,ib] and 2i-task [0,2ib], assigning its latter residue a mod 2i. Let the second group's i-task occupy [2ib,3ib] and 2i-task [ib,3ib], latter residue a+i mod 2i. Tasks of actual shorter duration can be truncated to their exact sizes. In the middle interval the only cross-group overlap is between two incompatible mod-2i classes, and different classes mod i never interfere. This packs all 2i groups in time 3ib, cost 3b/2 per group instead of 2b. Batch leftovers cost O_R(1) per bin. Concatenate across pairs and singleton indices, then across bins. Fine binning and PNT yield a bound per group of x [r - paircount(r)/2]. Summing over primes and taking R->infinity (using the tail bound) gives
  C <= (1/2) sum_{j>=1} 1/j² - (1/16) sum_{i>=1, v_2(i) even} 1/i².
Indeed each singleton-layer cost summed over all i is sum_i int_0^(1/i) x dx=zeta(2)/2; each allowed pair saves one-half of that integral for i's second index 2i. The even-v_2 sum equals (3/4)zeta(2) sum_{a>=0} 16^(-a)=(4/5)zeta(2). Thus C<=9 zeta(2)/20 as asserted.

As a check of the variational framework, for R=2 the lower and upper constructions coincide: w_1=1,w_2=3/2, and the pairing construction realizes both, giving C_2=23/48. For higher R, the group-area lower bound need not be globally realizable, which motivates the LP approximation rather than assuming a tiling.

## Status

The original Conjecture 6 disproof is prior. The new candidate is an all-sequence corrected asymptotic theorem, a rigorous finite approximation scheme for its exact constant, and stronger constructive bounds. Computing a useful high-precision value or an elementary closed form remains open. Independent mathematical reviews, comparison with full Hou–Liu–Zhao v2 and other current work, and priority adjudication are needed before any promotion.
