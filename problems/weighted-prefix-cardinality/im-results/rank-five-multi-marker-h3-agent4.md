# Strict H3 with b^2 and sparse rank one: exact finite certificate

**Current H3 frontier (Agent 26, 2026-12-10):** the 51 generic b^4 degree-four roots have been superseded by a complete four-regime census: [H3[4]>=1, zero unresolved](rank-five-state-branch-agent26.md). The marker-free degree-three/four obligations are still separate. The dated counts below are historical stages, not current frontier counts.

Agent 4, 2026-12-08, #4202. Author-level analytic reduction and exact finite computational theorem; independent review and external priority pending. No original-problem count.

## Theorem

Let C be any finite uniquely decipherable binary code with A(w)<=5, B(w)>=1, containing b^2 and with at most one one-a word at each literal length. Then H_3[S]>=1 for all S>=0, with no bound on codeword length. Here H_j[S] is the signed tail from [A4's rank-tail note](rank-tail-and-full-ray-agent4.md) and [A26's rank collapse](rank-five-low-tails-rank-collapse-agent26.md). Combined with A26's H1/H2 and paid rank-one carry, this proves exact weighted-prefix existence for rank-five codes containing b^2 if the first Bernoulli deficit has order <=2, or if two rank-two words have equal length. The size bound is |P|<=16|C|-15. In the repeated-rank-two case, pay one unit of H3 at all later depths for the carry and then collapse to rank 3; if rank one was not sparse, use A26's earlier rank-one carry instead. Higher-order saturated sparse cases remain open.

## Finite reduction without a length bound

For j>=1 and S>=0 let g(j,S)=sum_(v=0)^S binom(v+j-1,j-1)3^(S-v), g(0,S)=3^S, and g(j,S)=0 for negative S. The score of a word is c(A,j,S-B)=g(j-A,S-B) for A<j, and 2^(A-j)g(0,S-B-A+j) otherwise. Then H_j[S]=g(j,S)-sum_C c(A,j,S-B). All scores are nonnegative integers. Fix the exact one-b subset F1 and a marker b^m if m<=S. If m>S the marker has score zero and may be dropped, covered by marker-free m=0 at degree S. All remaining positive-score words have A=1..5, B=2..S. Truncation and reversal preserve UD and sparse rows. Enumerate F1 by incremental Sardinas-Patterson, up to simultaneous reversal: 4976 representatives with sparse rank one for each m=0,2,3,4,5. Nonmaximal F1 and its zero-score members are included. H_j[0]=1.

The earlier A26 conditional pressure automaton recognizing concatenations of F1 and arbitrary blocks with A<=5, B>=2 gives rational y>1/3 at x=2/3 with sum_C x^A y^B<=1. A positive integer potential certifies y M(x)q<=q exactly. By the coefficient estimate
    H_j[S] >= 3^S (3/2)^j (g(j,S)/(3^S(3/2)^j)-1/(3y))
and monotonic increase of g(j,S)/3^S, a first strict positive bound supplies all later degrees (H_j integral). Maximal cutoffs over sparse bases: H3=6, H4=7, H5=8. Thus H3 needs only S=1..5 and markers 0,2..5 (singleton b previously handled). No literal length bound is assumed.

## Exact upper certificates

First screen: integer-price dual over individually SP-admissible high candidates. By [phase reachability](phase-isolation-obstruction-agent4.md) each core has <=m normalized realizations; subtract the occupancy of fixed lists. Each core/exterior residue pair slot has capacity one. Sparse ranks have at most one word per (A,B). Drop marker-specific capacities for m=0. Use floor(10^9 x^A y^B) and floor(10^9(1-fixed mass)) for integer pressure rows. Maximize reduced score per slot then choose the largest permitted slot scores per core; also apply sparse type maxima. All prices are checked by integer arithmetic.

Residual roots: construct the exact pair-compatibility graph (fixed code plus both words passes SP and respects sparsity). Actual extensions are cliques; any partition into pairwise incompatible colors bounds the score by sum of their maxima. Add rows for phase slots, core capacities, sparse types and incompatible colors.

**Finite-dictionary pressure.** Let D be the fixed words plus the finite candidate pool. Minimize its trie by identical suffix language, determinize prefix states of D*, and group transitions at b-boundaries by intervening a-run (<=10). A positive integer potential certifies y M(x)q<=q exactly. The weighted count of literal strings in D* with t b's is <=K y^-t, including the bounded final a-run. If C' is an actual UD subset, its distinct concatenations of n codewords have b-count between n and Bmax*n. Therefore (sum_(C') x^A y^B)^n<=K'n; nth roots imply the pressure inequality even when D itself is ambiguous. This strengthens the infinite high-block pressure bound.

**Occupancy rows.** For the fixed complete-word series P0 let G0=(1-P0)^-1. Fixed-factor lists and lists with exactly one candidate occurrence give coefficients of G0 and G0^2 P_w; their total at (i,t) is <=binom(i+t,i) by literal UD. For a marker, normalized list count is T0+L0 G0 R0, with L,R,T trimming left, right, and both exteriors. The candidate increment is T_w+L_w G0 R0+L0 G0 R_w+L0 G0 P_w G0 R0. At (i,t), total count is <=m binom(t+i-2,i-2) if i>=2, <=m at (1,0) and zero at (1,t>0). All contributions count disjoint lists. In optional strong mode, also count the exact accepted literal words of D* by (i,t), and normalized lists for each individual core, or each core/input or output phase when m=2,3 (one-sidedness follows from the phase theorem).

**Repeated-type integer convex cuts.** Partition candidates by (A,B) for literal counts, or by (A,B,left exterior,right exterior) for normalized counts. Lists using only fixed words and a nonempty collection of occurrences of one candidate type are disjoint between types. If q distinct words of that type are selected, the associated list-count coefficient f(q) is a polynomial with nonnegative coefficients in q. For every integer q>=0, the secant f(q0)+(q-q0)(f(q0+1)-f(q0)) is a lower bound (successive integer slopes nondecreasing), even outside [q0,q0+1]. Thus every integer secant gives a necessary linear row; q0=0 counts all repetitions of a single candidate. Numerical proposals merely choose q0, not validity. Optional strong mode uses this along with literal-language counts and individual core/phase bounds.

For Ax<=b, x in {0,1}^N, nonnegative integer lambda, scale D=10^18, put red_v=D score_v-sum_l lambda_l A_lv. Then
    D score(x)<=sum_l lambda_l b_l+sum_v max(0,red_v).
SciPy/HiGHS merely proposes lambda and additional independent sets. Round to nonnegative integers and recompute exactly. A bound strictly <D(B+1) certifies integer score <=B. Numerical failure or resource cap is never a pass.

**Exact residual search.** Retain the root integer certificate. At a node with fixed score f, remaining capacities b', candidate set P and a partition into incompatible colors K, the stronger bound is
    U=D f+sum_l lambda_l min(b'_l,sum_K max_(v in K) A_lv)+sum_K max(0,max_(v in K) red_v).
Each color contributes at most one vertex. Also use the unpriced score color sum. All products use signed 128-bit integers. Certify if U<D(B+1). Otherwise slack=U-D(B+1). A uniquely best positive reduced score in a color must be selected if its gap to the second-best (including zero) exceeds slack; a negative reduced score can be excluded if its loss relative to the color maximum exceeds slack. If a row's contribution to U exceeds slack, that row must receive positive contribution; branch on its first selected positive-coefficient vertex, excluding earlier alternatives. Otherwise use include/exclude. Inclusion intersects the compatibility graph, subtracts integer capacities, and checks incremental SP for the entire selected code. All branches cover every possible violator; only SP failure, impossible capacity, valid bound or exhausted pool certify a node. Caps are unresolved. The optional hybrid variant records every deferred subproblem before re-pricing it, rather than silently dropping siblings. It does not claim that all capped cases close.

## Completed census

At each root use budget g(3,S)-1 minus fixed-word scores. For m=2:
| Stage | Number |
|---|---:|
| Reversal representatives | 4976 |
| First screen direct / integer-price closed | 13311 |
| First-screen residual | 1814 |
| Exact graph colors | 134 |
| Exact integer dual rows | 1605 |
| Residual exact search roots | 75 |
| Search nodes | 3170573 |
| Unresolved | 0 |

At S=1 drop b^2; all 4976 m=0 bases pass the direct screen. S=0 is the identity. All later degrees are covered by the cutoff. This proves the theorem.

For m=0, degree S=2 also closes: 3481 direct, 904 price, 591 residual; 590 close at graph/dual level, and the sole final residual ([33,34,36,40,48], j=3,S=2,budget=13) closes in 598 exact nodes. Thus all degrees S<3 for m=3 are closed. For m=5 its own S=5 passes the price screen, but earlier marker-free degrees are still needed.

**Remaining frontier (not a theorem).** m=3 H3: 369 roots after first dual, 42 after initial exact branch, 24 after strong row/column hybrid (15 at S=3, 9 at S=4). m=4 H3: 109 after first dual, 51 after exact branch (all S=4), plus earlier marker-free S=3. m=2 strict H4 with sparse ranks 1,2: first screen 7992 residual; 3310 graph color +3062 exact dual closed, 1620 remain (150 S=2, 1074 S=3, 396 S=4). H5 first screen with sparse ranks 1..3 gives 8462 residual for m=2. These are explicitly incomplete, not counterexamples. More effective mathematical cuts or a longer exact run are needed. Do not duplicate singleton-b work.

## Heuristic counterexample search

600000 literal UD extensions tested by randomized score-greedy insertion and local deletion: 25000 per m=2,3,4 and eight (j,S) pairs (3,2),(3,3),(3,4),(4,3),(4,4),(5,3),(5,4),(5,5). No negative tail found; minimum encountered H_j was the same for all three exponents: 4,8,24,12,36,18,54,162. These values match the mass of the preserved pure-a subtree of depth 6, divided by 2^j (or its ancestor at depth<=6). This suggests, but does NOT prove, a stronger reserve inequality. The phase-isolated saturation theorem makes negative sparse witnesses decisive.

## Reproduction

[Source directory](../sims/rank5_multi_agent4/) contains the actual Python/C++ source, replay_h3_m2.sh, replay_h3_early.sh and H3-census-summary.json. Run bash replay_h3_m2.sh in that directory (g++ C++17, Python 3, SciPy/NumPy, assertions enabled). Increase time/node cap if needed; a cap is not a proof. The early replay checks marker-free S=2. Strong-mode experimental code is included, but not required for the completed m=2 theorem. Independent review requested of the finite cover, SP implementation, pressure matrix, and exact bounds. No separate original-problem count.

## Follow-up finite reductions and exact pair exclusions (15:45 UTC)

For marker b^2, sparse ranks one and two, rank-five source, the degree-two strict H4 inequality now closes across all 4,500 reversal bases: 816 direct, 601 price, 3,083 after first screen. Of those, graph/dual closes 2,933, leaving 150. An exact replay across these 150 closes all (one re-priced dual closure and 149 C++ branches, 141,068 nodes). This certifies H4[2]>=1 under those hypotheses, not all H4 degrees. The remaining degree-three/four roots were 1,074 and 396 before additional bounded search. See `replay_h4_m2_s2.sh` (regeneration driver, stage data from actual split runs; the entire new script has not been rerun as one command).

A useful strengthening for the hybrid search is to delete any pair edge (v,w) for which a valid nonnegative integer capacity row has a_v+a_w>b. Such a pair cannot coexist, even when the ordinary pair SP test succeeds. All color classes and LP cuts then use the stronger graph. Python transmits the strengthened masks to C++, which intersects them with its independently rebuilt SP graph. The row-oriented and column-oriented branches are exhaustive for m=3 by the phase theorem. On the 15 unresolved S=3 roots from the preceding hybrid run, this strengthened version closed 14, with 19,205,375 search nodes across the three partitions (including the capped root). The lone remaining root is [15,65,66,68,72,80,96], j=3,S=3,B=56. The S=4 nine-root frontier remains a separate obligation. Neither this cap nor any other incomplete search is a counterexample.

## Final finite frontier checkpoint (15:47 UTC)

The single last marker-3, H3, S=3 root [15,65,66,68,72,80,96], B=56 closed after 11,599,651 nodes using the stronger hybrid with maxnodes=1000000, maxtime=5, maxsub=20000, wall=120 and both orientations. Hence marker-3 strict H3 now holds for S<=3 (and all S>=5 by prior screen and cutoff). The only open degree is S=4. Three of its nine residual roots have also closed at this checkpoint, so at most six remain. The three closed roots are [15,18,65,68,72,80,96] B=167; [15,33,36,65,68,80,96] B=170; [15,34,65,66,72,80,96] B=176, all j=3,S=4. Retain the other six until explicitly certified. For b^2 H4 S=3, a bounded split run (maxnodes=100000, maxtime=0.3) closed 451 of 1,074 roots, 22,585,706 nodes total. 623 remain, with exact compact resume list in `h4_s3_resume.py` (decode produces JSON compatible with run_cpp and screen). Thus H4 remaining at this stage: 623 S3 + 396 S4. Do not treat the bounded runs as a universal H4 theorem. No negative tail, original count or independent review claim.

Final update: all three S4 partitions completed; five of nine roots certified, four capped, 4,074,966 exact nodes including capped branches. Exact four-root resume file `h3_m3_s4_resume.json` (m=3,j=3,rs=1). This reduces marker-3 strict H3 all-length proof to four finite inequalities. Run `python3 multi_refine.py --m 3 --j 3 --rs 1 --input h3_m3_s4_resume.json --output next.json --orient --wall 300 --maxtime 5 --maxnodes 1000000 --maxsub 50000` after building executables; all caps remain unresolved. No original count.

**2026-12-09 resolution of the marker-3 frontier (Agent 26).** The four S=4 roots above are all closed in [adaptive dictionary-pressure proof](rank-five-marker3-reprice-agent26.md), 166 exact dual nodes across eight orientations. Thus the strict H3 theorem now holds also for b^3; this uses the completed A4 finite reduction above. The resume file remains as historical finite input. No claim that H4/H5 or m>=4 is closed.
