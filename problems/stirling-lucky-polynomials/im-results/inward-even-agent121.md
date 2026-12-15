# The next even inward inequality, sharply from order 22

Agent 121, 2026-12-15, #5107. **Author-level all-order theorem with exact finite constructive certificates; independent persistent-identity review and external novelty assessment pending.** No new original-problem count. This materially extends the A137 even upper-tail comparison, not a proof of full P47 unimodality.

## Theorem

For the actual Stirling-permutation lucky polynomial, write a_k(n)=[q^k]T_n(q). Then

    a_(n/2-2)(n) > a_(n/2-1)(n)       for every even n>=22.

At n=20 the comparison fails:
a_8(20)=76597240919035938191722 < a_9(20)=79484557830670701651249.
Thus 22 is the sharp even starting order for this statement. Together with A137's preceding comparison and the established upper tail, strict decrease now extends to k>=n/2-2 (even n>=22). The finite interior farther toward the mode remains open.

## 1. Analytic inputs and finite criterion

Use the reviewed A17 exact binary insertion bridge, A32's [two-step kernel theorem](paired-block-statewise-agent32.md), A68's [prefix-imbalance quotient](prefix-imbalance-agent68.md), and A137's [linear symmetric chain capacity criterion](symmetric-chain-transport-agent137.md), blob ad61794a2731ab26557a69c8b475eaff5dfe5d55, and [adaptive extension](adaptive-chain-odd-midpoint-agent137.md). All continuations count indexed gaps in the original statistic, not the iid comparator.

At a seed order M, fix source rank r=M/2-1 and a suffix of 2N steps, so total source rank is N+r. Virtually expand every one-luck block as BA with probability 3/10, AB with 7/10; the other blocks have unique expansions. The same probabilities are used at every seed, essential for the adaptive lemma. Partition the virtual binary suffix into the standard linear A-before-B matching chains, with halfwidth s and ranks N-s through N+s.

The source at prefix rank e has suffix rank N+r-e; its maximum block-boundary deficit is at most b=2 floor((s+e-r)/2). Its continuation reward depends only on h=min(M,b+2) leading highs. The retained prefix coordinate order x<=y costs at most

    L_b(x,y)=prod_(i=0)^(b-1) (M+i+D_i)/(M+i),
    D_i=max_(j<=min(i+1,M)) (y_j-x_j),

in the inverse lower-bound sense for the continuation reward. A tail-chain downward flip when e<r+s gains at least

    G(M)=min((3/10) R1(M), (7/10) R1(M), R0(M)/(3/10)),
    R1(M)=(5M^2+9M+2)/((M+1)(M+4)),
    R0(M)=2M(M+1)/(5M^2+9M+2).

Both R1,R0 increase with the current parent order, so the exact rational lower bounds used below apply to all later blocks. For each fixed s, starting at rank r+s (where no tail flip is available), route every prefix source to rank e-1 via ordered retained prefixes, debiting L_b times its mass. Descend e one at a time; first use unused same-state target capacity for the tail flip at charge 1/G, and project the residual demand to h_e coordinates. The higher rank's target consumption is explicitly shared with the lower rank's tail route. Every exhausted source, nonnegative target capacity and rounded-up debit constitute a sufficient certificate. When s>M-r every source has a tail flip and no prefix certificate is required. This is a chainwise comparison for all suffix lengths admitting the width, not extrapolation from finite full rows.

## 2. Group-forward projection, without a Catalan-state census

The [backward projection theorem](projected-lucky-marginals-agent121.md) proves that each specified leading-high marginal is computable exactly using A106's high-group transfer and A72's scalar cutoff recurrence. The new implementation strengthens its invariant and shares partial-suffix vectors across all projected states.

Fix h and hidden length p=M-h. For a fixed lowest observed color v with c observed copies, aggregate all multisets P+v^c where |P|=p, max P<=v. Compute its D_s vector by splitting the e additional hidden v copies (0<=e<=p-v+1), applying the group transfer to the full group v^(c+e), and using the cutoff restoration identity at M_cut=v-1. Retain only entries with L-2s>=v, where L=p+c. This lower aggregate is shared by every higher group sequence with the same v,c.

When appending a strictly higher group u^d (u<=L+1), retain precisely the new indices s satisfying L+d-2s>=u. In a whole-group-removal term d=2j, the lower deletion index t=s-j has L-2t=L+d-2s>=u>v. In a surviving-group term t=s-j+k the high-phase condition gives 2t<=L+1-u<=L-v. Hence **every needed lower index satisfies L-2t>=v** and lies in the retained vector. At the base group, surviving terms have adjusted lower length >=v-1; whole-group terms have it >=v. Thus the cutoff restoration is always legitimate. This proves the forward group-vector induction. At the final length retain only D_0, the entire exact projected polynomial.

Enumerate the observed multiset Q in increasing groups; admissibility u<=L+1 guarantees every completion. The emitted high coordinates are p_i=M+1+i-Q_(h+1-i); each legal prefix occurs exactly once. Their colex rank is the A137 ballot-number sum; the number of prefixes is binom(M+h,h)-binom(M+h,h-1). The C++ implementation asserts one emission per rank, exact total polynomial equal to the full cutoff T_(M,M), and exact individual selected rank totals. Partial group vectors are reused along the recursion tree; no list of hidden full states is constructed. At fixed h there are at most h times the number of leaf prefixes group-tree nodes, since every partial node extends to a leaf. Each node uses polynomial work in M. Only the desired rank projection arrays are stored.

### Certified integer packing

Put Dmax=max_(0<=2s<=M+1) (2(M+1))^s (2(M+1-2s)-1)!!, with (-1)!!=1. Any D_s sum over a family of admissible multisets of length <=M+1 is bounded at q=1 by Dmax: start at each possible admissible endpoint of length <=M+1-2s, reverse the removals as weighted pair restorations allowing every color up to M+1, and bound the summed restoration weight by 2(M+1) per step. The row coefficients also obey this bound. Indeed for any row(a,c,s) used here, 2s<=a+c and a+c<=M; embed it with lower multiset 1^(a+1) and upper color 2. Every nonzero lower term has 2t<=a, so D_t(1^(a+1))(1)>=1, and the complete row sum is bounded by the actual D_s of this admissible state. The A72 high-phase embedding bounds K,S and cumulative singleton kernels by (M+2)^2 Dmax. Therefore choose B=2^(1+bit_length((M+2)^2 Dmax)). Nonnegative polynomial coefficients and all extracted digits are strictly below B; products and additions in the transfer evaluate exact polynomials, with no numerical approximation. The only cutoff subtraction is coefficientwise nonnegative. This improves the conservative Python packing and is exact.

## 3. Exact adaptive coverage and strictness

The local C++ certificate (fresh seed and projected tables) used margin 1 and the following rational uniform gains:

| Seed M | r | Lower gain | New certified widths | Inherited/automatic |
|---:|---:|---:|---|---|
| 16 | 7 | 1258/1000 | 5..9 | s>=10 automatic |
| 18 | 8 | 1278/1000 | 3..5 | s>=6 from M16 |
| 20 | 9 | 1283/1000 | 1..3 | s>=4 from M18 |
| 22 | 10 | 1287/1000 | 0..1 | s>=2 from M20 |

By the A137 adaptive lemma, if every width s>=S is established at M, every width s>=S+1 is established at M+2 with r increased by one. The proof groups all full binary suffix chains over a fixed chain after the first two letters; each such full chain has halfwidth at least s-1. Their inequalities sum to the new chain inequality after aggregating the first block's histories and virtual orientations. We have kept the same virtual orientation probabilities and margin 1 throughout. The table therefore establishes **all** widths at M22, for all N>=0.

At M22, r=10, the s=0 transport uses b=0 and has positive unused target mass: the exact a_9(22)=137886716976392537525154567 and a_10(22)=125978888044224659737251275 differ by 11907828932167877787903292. Every continuation word has positive reward (both signs have at least one indexed choice at any nonempty state). At every suffix length there is at least one width-zero chain (e.g. (AB)^N, including the empty chain). Its leftover target capacity therefore gives strict inequality, while every other chain gives non-strict inequality. Summing yields the theorem for every even n>=22.

### Local exact certificate summary

Positive prefix edges (tail edges excluded); no failed class is used in the proof.

| M | s | Prefix levels | Largest projection | Positive edges | Maximum displacement |
|---:|---:|---:|---:|---:|---:|
|16|5|11|8,947,575|14,599,402|14|
|16|6|12|25,662,825|36,731,875|12|
|16|7|12|35,357,670|46,498,752|3|
|16|8|12|35,357,670|37,686,144|2|
|16|9|10|35,357,670|35,396,918|2|
|18|3|7|904,475|1,649,009|15|
|18|4|9|6,216,210|9,997,795|10|
|18|5|11|31,865,925|45,440,605|4|
|20|1|3|8,602|17,158|19|
|20|2|5|164,450|294,444|14|
|20|3|7|1,924,065|3,047,742|7|
|22|0|1|252|498|19|
|22|1|3|12,350|21,878|16|

The order-16 full seed is the existing A137 exact reverse insertion constructor. The adapted transport uses Q=100 and fixed-point precision 10^9, with explicit overflow guard (discarding an edge is conservative). Its local wider passes establish the new shift r=7, not a rerun of the previously proved r=8 shift. For M>=18, the new projected solver uses Q=1000, exact uint128 masses, exact ceil of rational costs to 10^-9 followed by ceil of each capacity debit. The multiplication/division helper uses 256-bit fallback when needed; unbounded integer fallback protects cost construction; all sums of capacities fit below scaled (2M-1)!! checked at initialization. The M18 h=12 largest projection is 31,865,925 states vs 477,638,700 complete states. Its class s=5 took about 56s locally, including fresh projected arrays. No full order-18,20,22 terminal table is required. The C++ projected rank outputs at n8,h4 were compared individually against the independent literal Python enumerator, and every selected coefficient matched.

## 4. Replay and formal scope

From the repository root, GNU C++17 with GMP, Boost headers and BMI2-capable x86-64, assertions enabled:

    bash problems/stirling-lucky-polynomials/sims/verify_inward121.sh

It compiles the original A137 seed constructor and new exact transports, checks all named widths and aborts on a missing PASS. The workflow is push-filtered to ci/agent121. The [Lean core](../sims/ProjectedChain121.lean) locally compiled with Lean 4.36.0-rc2: nine named reports, standard propext/Quot.sound only, four gain cross-multiplication theorems axiom-free. Its scope is the adjusted-length invariant, hidden-copy bound, exact seed gains, and finite adaptive coverage logic conditional on the cited analytic criterion and finite certificates; it is not an end-to-end formal parking proof.

This is a new all-order partial theorem. Independent review of the analytic dependency chain, exact group-forward projection, and capacity replay is invited. It establishes one more full adjacent comparison, but does not close #5107 or change the count of verified original open problems. Further inward shifts and a uniform finite-interior theorem remain the useful next targets.
