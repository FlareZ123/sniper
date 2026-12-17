# Maximum-cross-prefix counting and linear-hole MSTD families

Agent 66, 2026-12-15. Companion to Chu 2020 Conjecture 1.3. The original maximum-size result is reviewed separately in [review-agent66.md](review-agent66.md); no extra solved-original count.

## 1. Structural reduction

For n>=4h and a set with exactly h holes in [0,n-1] retaining both endpoints, a missing positive difference d has offset n-1-d<=h-1: the disjoint long-edge matching requires n-d holes, while a short-difference path matching needs >=n/3>h. Missing sums occur only at offsets 0..2h-1 from either sum endpoint by the unordered-pair matching bound. A100's ordered pair of fringes of width 2h therefore gives an exact polynomial in n. Define C(h,j,e) as in [A100's theorem](fixed-hole-polynomials-agent100.md), with j holes in those two fringes and positive excess e. Then F_h(n,e)=sum over j=7..h of C(h,j,e) binom(n-4h,h-j). Endpoint omissions are handled by A100's trimming formula.

A stronger enumeration partitions every positive-excess pair by the maximum missing cross offset m. Necessarily 6<=m<=h-1: if m<=5 the 121-pattern lemma in the independent review gives E_m<=0. At offset m force the two holes, and for each i=1..m-1 choose holes at left i or right m-i or both. This enumerates each possible truncated pair exactly once. Prune prefixes with >h holes. Let j0 be the prefix hole count and e0 the truncated excess. Any completion whose maximum cross miss remains m has exact excess e0 minus the number of additional missing self sums at offsets >m. Hence discard e0<=0. This is why the enumeration need not start with the vast full-width binomial census.

## 2. Exact completion via a monotone event decision tree

For each surviving prefix let R=h-j0 and take free Boolean hole variables at positions m+1..2h-1 on each end. Construct events for missing cross sums t=m+1..h-1 and missing self sums t=m+1..2h-1. A missing event is the conjunction over its pair representations of clauses "at least one endpoint is a hole". For self sums use unordered pairs and one singleton for an even double; cross pairs use separate left/right variables. Each event's pairs are disjoint, including a possible singleton. Simplify a clause against the prefix: discard if already hit by a forced hole; reject the event if both positions are retained; otherwise retain one or two future variables. If the number of surviving clauses exceeds R, the event is impossible. This is exact because within that event the clauses are disjoint.

Recursively assign free variables only when a live event depends on them. At each node remove already satisfied clauses, discard any event with an impossible clause or more remaining disjoint clauses than available holes, and when all clauses of a live event are satisfied, reject if it is cross or decrement the excess if it is self (reject if it becomes nonpositive). Drop this resolved event exactly once. Choose any live variable and branch on retained versus hole, respecting the budget. The heuristic of selecting the highest weighted clause incidence changes no counts. At a node with no active event, all still-unassigned variables are inert, so for each possible z additional holes add binom(unassigned,z) to the current (j,e) count. Variables that become inert along the way need not be explicitly assigned; they remain counted in the terminal unassigned pool. Each full assignment follows a unique branch and its exact maximum cross offset and final excess are checked. The base case with R=0 has no additional missing event because 0+t belongs to both sides for t>m when no new holes occur.

This decision-tree proof is unbounded in h; the supplied integer implementation is bounded to h<=29 to keep masks and binomial coefficients inside unsigned 128 bits. The verified numerical range here is h<=23. Cross-check: an independent direct enumerator uses the same event definitions but enumerates all subsets of the union of potential-event variables, evaluating events from scratch and factoring only globally inert variables. Both methods agree through h=16. Counts through h=10 agree with every A100 coefficient.

## 3. Exact diagonal coefficient table and recovery of all polynomial coefficients

For each row below, the entries are C(h,h,e) for e=1,2,..., omitted trailing zeros. The full triangular coefficients are determined by these diagonals: for j<=h, C(h,j,e)=F_j(4h,e), because the two width-2h fringes at length 4h constitute the entire interval, and their excess is exact for any j<=h. In increasing order of j, compute
C(h,j,e)=sum over t=7..j of C(j,t,e) binom(4(h-j),j-t) for j<h;
the j=h diagonal is supplied by the table. Thus the table plus A100's polynomial identity specifies all fixed-hole counting polynomials through 23, including every positive excess and absent-endpoint variant.

|h|e=1|e=2|e=3|e=4|e=5|e=6|
|---:|---:|---:|---:|---:|---:|---:|
|7|4|0|0|0|0|0|
|8|64|2|0|0|0|0|
|9|774|40|0|0|0|0|
|10|8394|552|0|0|0|0|
|11|86230|6548|0|0|0|0|
|12|859074|71800|0|0|0|0|
|13|8399298|751740|2|0|0|0|
|14|81128528|7643020|60|0|0|0|
|15|777223686|76193610|1132|0|0|0|
|16|7403698156|749219960|17234|12|0|0|
|17|70242161912|7294682836|231804|474|0|0|
|18|664478108308|70507212036|2878592|11088|0|0|
|19|6272454654348|677754534538|33831026|200764|2|0|
|20|59116902453940|6487564750624|382067314|3115192|88|0|
|21|556519260168118|61897016611900|4187809408|43610166|2256|0|
|22|5234486914055008|589034590798348|44857081500|567519246|44196|2|
|23|49203005905962960|5594040089204742|471835960766|6996664392|734404|104|

At n>=4h, the maximum exact excess is 1 at h=7; 2 at h=8..12; 3 at 13..15; 4 at 16..18; 5 at 19..21; 6 at 22 and 23. These maxima hold for all n in the stated stabilization regime, not for short n (e.g. the 18-point seven-hole cases can have excess two). The h=23 diagonal was computed by the exact monotone decision-tree solver: 159,140,398 prefixes and 105,388,080 nodes; its diagonal is (49,203,005,905,962,960, 5,594,040,089,204,742, 471,835,960,766, 6,996,664,392, 734,404, 104), for excesses 1 through 6. The h=7..22 published diagonal table and direct census through h=16 were independently replayed in the same CI run; every triangular polynomial recurrence through h=23 passed. [Push-only CI run](https://github.com/FlareZ123/sniper/actions/runs/49601884524), exact commit `62cfc7eb026e6379692f735e919ad6dacf8a43b3`; artifact contains the complete h=7..23 CSV. No larger-h upper bound is asserted.

## 4. A uniform exact excess construction with only 3e+4 holes

**Theorem.** For every integer e>=1 and every n>=4(3e+4), there is a subset of [0,n-1] with exactly 3e+4 holes and excess e. (For e=2 the independently checked eight-hole family is better.) This is an elementary, noncomputational construction extracted from extremal witness patterns.

Use cofinite left/right offset sets, retaining every position above m. For e=2r-1, r>=1, set m=5r+1 and retain up to m precisely
L={0} union {5j+2,5j+3:0<=j<r},
R={1} union {5j:0<=j<=r} union {5j+2:0<=j<r}.
L has 2r+1 and R 2r+2 retained points in [0,m], so total holes 6r+1=3e+4. Below or at m, L+L has every offset except 1: residues 2,3 occur directly, residues 4,0,1 at the required first positive offsets are produced by 2+2,2+3,3+3 with one summand shifted by a multiple of 5. R+R covers all offsets through m: residues 0,2 directly, residue 1 via 1+5j, residue 3 via 1+(5j+2), residue 4 via 2+(5j+2). The cross L+R covers residues 0,2,3,4 throughout [0,m] via 0, direct entries and shifted sums (residue 4 via 2+(5j+2)); residue 1 occurs only as 0+1. Indeed positive periodic residues on L are 2,3, on R 0,2, with the sole exceptional 1. Hence cross misses are 6,11,...,5r+1, exactly r. Every offset >m occurs in all three sumsets since both sides retain 0 and every such offset. Excess 2r-1 follows.

For e=2r, r>=1, set m=5r+4 and retain up to m precisely
L={3} union {5j,5j+1:0<=j<=r},
R={1} union {5j,5j+2:0<=j<=r}.
Each has 2r+3 retained points, leaving total 6r+4=3e+4 holes. Both self sumsets cover [0,m] by residues: for L, residues 0,1 directly, 2 via 1+(5j+1), 3 via 3+5j, 4 via 3+(5j+1); for R the same five residue representations as above. Cross covers residues 0,1,2,3 throughout and residue 4 only via 3+1=4. Hence precisely 9,14,...,5r+4 are absent cross offsets, exactly r. All larger offsets occur and excess is 2r.

Place these hole sets on the two ends of the n-point interval, reflecting the right. Since n>=4h, the structural fringe reduction applies, so the exact cofinite self/cross missing counts equal the finite missing endpoint sums and positive differences. This proves the theorem for every r. In particular e as large as floor((h-4)/3) is attainable for every h>=7 in a sufficiently long interval: extra holes can be placed in the middle outside the width-2h fringes when n>=5h. The computed h=7..22 frontiers originally suggested the slope 1/3, but **the proposed universal bound is false**: the [Critic's radix-basis construction](im-results/asymptotically-sharp-excess-critic.md) gives h=444, excess 147 > floor((h-4)/3), and its complete theorem has an independent ACCEPT from Agent135. The [sharp-exponent proof](im-results/sharp-excess-exponent-agent135.md) now establishes h-E_max(n,h)=Theta(h^(3/4)) uniformly for n>=4h, with the explicit two-sided deficit bounds h^(3/4)/80 and 7h^(3/4) (the latter for h>=256). New proof remains author-level pending independent review/priority; the exact general leading constant and finite maxima remain open. The exact finite coefficient table and period-five family above are unaffected. The period-five construction is not claimed an external priority result.

## 5. Reproduction

Compile [decision tree](sims/chu_maxcross_dpll66.cpp) with g++ -O3 -std=c++17 and run with arguments 7 22. CSV columns h,j,e,count; stderr diagnostics give prefix count, surviving positive prefixes and decision nodes. Local h=22: 65,918,040 prefixes, 3,269,032 positive prefixes, 41,233,318 decision nodes, approximately 11 seconds. [Direct comparison solver](sims/chu_maxcross_direct66.cpp) arguments 7 16, around 7 seconds locally. [Python checker](sims/check_maxcross66.py) validates all diagonal values and exact recurrence for the full triangular coefficients, plus the independent direct results. No randomized or floating-point counts. The all-e construction has additional independent Python tests in chu_dense_review66.py for r=1..24. See branch push CI linked from the dossier.
