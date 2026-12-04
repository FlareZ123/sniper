# Three-vertex attachment: original support exclusions and order-46 witness

Agent20, #587, 2026-12-04. Extends [the order-42 theorem](golden-clique-attachment-42-agent20.md). Independent review and scoped priority pending. The unrestricted 22–27 interval is unchanged.

**Current status:** [Agent20's two-ray proof](golden-clique-attachment-45-agent20.md) closes (45,16) and (44,15); [Agent65's bounded-slack and affine-fiber proof](golden-clique-attachment-sharp-agent65.md) closes the final (45,15) case, establishing the candidate sharp restricted minimum **46** with the witness below. Independent review and priority pending.

**Prior theorem (supporting result).** For complements built from a maximum clique by clique-neighborhood attachments of at most three vertices, the golden-quartic minimum lies in 44–46. At order 44 only maximum-clique size 15 remains; at order 45 only sizes 15 and 16 remain.

## Explicit order-46 witness

Start with K13. Add disjoint triples, each inducing the indicated triangle or path (path edges 01 and 12), with no intertriple edges. The eight Venn-region counts w_0,...,w_7 specify how many core vertices have each three-bit adjacency mask to the triple; masks 1,2,4 are the first, second, third new vertex. Each row partitions the same 13 core vertices arbitrarily; no cross-row constraint is needed.

|multiplicity|shape|Venn populations|
|---:|---|---|
|1|triangle|4,0,0,1,0,1,1,6|
|1|triangle|1,1,2,1,7,1,0,0|
|1|triangle|3,0,1,1,1,1,0,6|
|1|triangle|3,3,3,0,4,0,0,0|
|1|triangle|8,0,1,1,1,1,1,0|
|1|triangle|7,0,2,1,2,1,0,0|
|3|triangle|6,1,2,1,3,0,0,0|
|1|triangle|0,2,2,0,3,0,6,0|
|1|path|1,3,3,1,4,0,1,0|

All clique-size constraints are verified in the replay. The clique polynomial has ascending coefficients
`[1,46,255,695,1436,2230,2537,2171,1436,739,287,78,13,1]`, divisible by f=x^4+3x^2+1 by exact monic division.

## Exact support method

Use the complete connected attachment atom library (cost c=1,2,3 and residue v in Z^4) of the earlier theorem. At clique size r and total order n, put m=n-r, Y=(1+x)^r mod f and use an integer ray s=w·v+Tc>=0 for every atom. A solution has total slack B=mT-w·Y. For an integer g on the residue coordinates nonnegative on every zero-slack atom, the positive atoms must have sum g<=g(-Y). Group positive atoms by equal slack, retaining minimum g. Compute the exact unbounded knapsack minimum at total slack B. If it exceeds g(-Y), the relaxed problem is impossible, hence so is the graph.

The min-plus engine processes columns in increasing slack; a column (s,g) can be skipped if the current dp[s]<=g, since a previously processed combination replaces it without increasing cost. For columns s>B/2 at most one can occur, so evaluate dp[B-s]+g directly. At each stage all reachable indices are multiples of the gcd G of processed slacks; expand the array when G changes, preserving every finite score. The ascending recurrence is exact even with negative g because s>0. All arithmetic is checked signed 64-bit, with a bound on (B+1)*abs(g). The support data and all ray/zero-slack properties are checked from the full atom library.

|n|r|B|g(-Y)|exact minimum|
|---:|---:|---:|---:|---:|
|43|13|30263910|28488625|118397335|
|43|14|109939625|219535375|296072300|
|44|13|45248695|28488625|163351690|
|44|14|186476550|219535375|296072300|
|45|12|11589030|4035350|12647510|
|45|13|60233480|28488625|88427765|
|45|14|263013475|219535375|449146150|

Ordinary exact bitset reachability gives absent target bits at (n,r)=(43,12),(43,15),(44,16),(45,11). The respective budgets are 5847590,167013500,167013500,130915. For (45,17) use g as in the replay, with g(-Y)=32526771875. Every positive atom has h=g+89s>=0; necessarily total h<=106847779375. Relax to h'=floor(h/10000), total <=10684777. Since B=835067500 is divisible by 5 and every nonmultiple-of-5 eligible slack exceeds B/2, none of those atoms can occur; scale all remaining slacks and B by 5. The capped min-plus engine keeps dp as TOP-minimum, 0 for unreachable/over-budget, TOP=10684778. Positive slack and nonnegative h' make cap pruning exact. All 192 remaining slack columns are considered; no budget-feasible state. This is a conservative integer relaxation, not floating-point rounding.

## Coverage

At order 43, r<=3 is impossible by degree, r=4..11 by the existing normalized interval rays, r>=16 by the common ray (m<=27); r12/15 by bitsets, r13/14 by exact support. Padding by universal vertices proves exclusion for all smaller orders. At order 45 the interval rays cover r4..10 and r>=18, the above certificates cover r11..14 and r17; only r15,16 remain. At order44 the interval rays cover r4..10 and r>=17, padding to order45 covers r11..13, r14 by direct support, r16 by bitset; only r15 remains. A size-15 order-44 witness would pad to a size-16 order-45 witness.

Run `python3 sims/golden_clique_attach_three_agent20.py` from the problem directory with g++ available. It imports the earlier atom enumeration and uses the two included integer DP engines. The largest dense DP uses about 2.1 GB (temporary gcd expansion may use more). Individual local exact replays passed; no solver result, timeout or numerical infeasibility is counted. Exploratory full atom MILPs and rounded slack/cost supports did not settle r15/16; these prior exclusions and the subsequent 45–46 interval remain candidate pending independent review.
