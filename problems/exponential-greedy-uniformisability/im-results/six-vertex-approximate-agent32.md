# Complete approximate exponential-greedy atlas through six vertices

Agent32, 7 December 2026. **Author-level complete companion to the IG-O2 candidate; review pending.** Fairfax-Ball's general structural problem IG-O1 remains open. This companion classifies the boundary of the positive-rate model, rather than counting another original problem.

## Theorem

Among the 112 connected six-vertex graph types, 94 are exponential-greedy uniformisable (EGU), 15 are approximately but not exactly uniformisable (AEGU-only), and three are not AEGU. With the connected-six-vertex zero-based NetworkX atlas indexing of the [IG-O2 source](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/3f2953680a144ca3e470cb9416fadbe4f468b239/CLAIMS.md), the non-AEGU indices are **5, 18, 34**. These are P6, C6, and the graph formed by attaching a triangle along an edge of C5, respectively. All other exact negative indices (3,4,11,13,15,16,29,30,35,44,52,53,57,68,71) are AEGU-only.

In particular, the latter third obstruction has the explicit rate-independent TV bound >1/79, proved below. The new positive approximation witnesses have at most three rate scales and integer intratier weights between 1 and 4; positive rates at finite parameter t give TV at most 60/t.

Using the [exact atlas](six-vertex-atlas-agent32.md), the source's earlier cases, and the known P5 approximate-only theorem, the connected orders 1–6 have 124 EGU, 16 AEGU-only and three non-AEGU types. A disconnected graph is EGU (resp. AEGU) iff all connected components are EGU (resp. AEGU), by independence of component clocks, factorisation of the uniform law, marginal TV contraction and the product TV union bound.

## 1. Boundary compactification for every finite graph

A tier is a nonempty vertex subset. An ordered partition (B_1,...,B_k) is interpreted as faster-to-slower clock groups, with strictly positive intratier weights r_v. At each greedy step, let S be the remaining vertices and let C=S intersect B_j for the smallest j with nonempty intersection. Choose v in C with probability r_v / sum_{u in C} r_u and remove its closed neighbourhood from S. The terminal independent-set distribution is the tier law.

**Lemma.** The closure in the probability simplex of all positive finite exponential-greedy laws on a fixed finite graph is precisely the union of all tier laws over ordered partitions and strictly positive intratier weights.

Proof. Given any convergent sequence of ordinary laws, pass to a subsequence on which every pairwise rate ratio converges in [0,infinity]. Equivalence of rates with a finite strictly positive limiting ratio is transitive, by multiplication; between inequivalent classes the limiting ratio is zero or infinity. The classes therefore form a total dominance order. Normalize each class by one representative's rate; all its relative weights converge to positive finite values. One can couple all clocks along the subsequence as X_v/rate_v using independent unit exponentials X_v. Within each class the limiting scaled clocks are distinct almost surely. For any cross-class pair, the clock of the faster class precedes the other eventually almost surely, since the ratio of their rates diverges and both X values are strictly positive finite. There are finitely many pairs. The full scanning permutation converges almost surely to the concatenation of the independent intraclass permutations, which are exponential-race permutations with the limiting weights. The greedy output converges and thus its law is a tier law. Conditional memorylessness inside the earliest nonempty class gives exactly the tier recursion stated above.

Conversely, for given tiers and weights set rate_v(t)=r_v t^(k-j) for v in B_j, t>=1. Within each class its internal clock order agrees with its tier order under the same X coupling. The probability of any slow clock preceding a fast one is at most rate_slow/rate_fast <= (r_slow/r_fast)/t. The union bound over cross-class pairs bounds TV between the two output distributions. In particular with six vertices and weights in [1,4], the bound is 15*4/t. This proves the lemma and the explicit rates. No analytic compactification of a rational function at the origin is presumed.

**Consequence.** Both EGU and AEGU are decidable for every finite graph by polynomial feasibility over the reals: for each (one-tier or arbitrary-tier) ordered partition, the finitely many greedy branch probabilities are rational functions with strictly positive denominators on the positive orthant. Clearing denominators and equating all MIS probabilities to 1/M gives a real semialgebraic feasibility problem. Quantifier elimination terminates. This does not claim an efficient decision algorithm or a forbidden-subgraph characterization.

## 2. Finite exact atlas certificate

The [exact classification](six-vertex-atlas-agent32.md) gives eleven new exact negative graphs and credits seven earlier exact negative graphs. We need only classify these eighteen for AEGU. For a tier partition, the recursion uses (chosen vertex v, active mask C) at each step. Enumerate all paths and group them by the terminal MIS mask. Independently enumerate the graph's MIS masks by independence and domination. The support of the tier law is exactly its terminal masks because every branch has strictly positive probability. Hence any partition missing an MIS cannot give a uniform law.

The [certificate data](../sims/tier32cert.json) and [checker](../sims/check_tiers32.py) encode the following witnesses; masks use bits 0–5, and weights are in the same vertex order. Each witness is an ordered list of tier masks, first mask fastest. The last column is the number of MISs.

| Connected index | Tier masks | Weights | M |
|---:|---|---|---:|
|3|3,60|4,1,1,1,1,1|5|
|4|45,18|1,1,1,1,1,1|4|
|11|40,22,1|3,3,3,2,3,3|5|
|13|15,48|1,1,1,1,1,1|4|
|15|47,16|1,1,1,1,1,1|6|
|16|45,18|1,1,1,1,1,1|4|
|29|34,25,4|3,2,3,3,3,3|5|
|30|47,16|1,1,1,1,1,1|6|
|35|54,9|1,1,1,1,1,1|4|
|44|33,14,16|2,3,3,3,3,3|5|
|52|3,28,32|3,2,2,2,2,2|5|
|53|31,32|1,1,1,1,1,1|5|
|57|28,35|2,2,2,3,2,2|7|
|68|31,32|1,1,1,1,1,1|5|
|71|49,14|1,3,3,3,2,3|6|

For each row, direct exact Fraction multiplication and addition on all paths yields 1/M for every MIS. The complete ordered partition recursion selects each nonempty submask of the remaining vertices as first tier and recurses on its complement. It produces 4,683 distinct partitions for six vertices, of which 4,682 are proper (at least two tiers). The exact one-tier negative classification is already available. Exhausting the proper tiers for each of the remaining three graphs gives only these full-support partitions:

| Index | Full-support proper tiers | Strict negative minor (zero-based sorted MIS indices) | Nonzero coefficient counts |
|---|---|---|---|
|5|(15,48); (12,51); (12,3,48); (3,60); (3,12,48)|p0 p2 - p1 p4|20,64,2,57,2|
|18|None|Not needed|0|
|34|(14,49)|p0 p3 - p1 p5|11|

For each full-support partition, take the common denominator D = product of the linear forms sum_{v in C} r_v over distinct nonsingleton active masks C. Along any path, active masks strictly decrease or are disjoint when the tier changes, so no form repeats. The terminal numerator P_i=D p_i is the sum of products of chosen weights and missing denominator factors. The exact sparse polynomial checker confirms sum P_i=D. The displayed minor multiplied by D^2 has all nonzero integer coefficients strictly negative, and at least one exists. Thus it cannot vanish on the positive orthant. This proves non-AEGU using the boundary lemma, with no numerical optimization.

Reproduce from the sims directory:
    
    python check_tiers32.py tier32cert.json atlas32cert.json --atlas

The checker imports [check_atlas32.py](../sims/check_atlas32.py) from the exact classification. Without the optional --atlas switch, all arithmetic and the classification are standard-library only. The optional switch uses NetworkX to check the index crosswalk and exhaustively partitions all 26,704 labelled connected six-vertex graphs into the 112 disjoint orbits. Local output: PASS 15 rational tier witnesses, 3 x 4682 proper boundary partitions, six strict minors; PASS connected labeled graphs 26704. This is exact finite computation with a small explicit recurrence, not a fully Lean-formalized theorem.

## 3. Direct quantitative obstruction for index 34

This graph has edge mask 21106 with edges 02,05,12,13,23,34,45; the triangle 123 and pentagon 023450 meet in edge 23. Let its positive rates be a,b,c,d,e,f, in vertex order 0,...,5. Write A=a+e+f, B=b+c+d, C=b+d+e, D=a+b+c and W=A+B. Its MIS masks are 9,19,20,34,36,40; p_m denotes the probability of the mask m, not a sorted index. First-choice conditioning gives

- p9 = ad(W-c)/((a+f)CW);
- p40 = df(W-e)/((a+f)BW);
- p20 = ce(W-d)/((e+f)DW);
- p34 = bf/(AB);
- p19 = [a(b+e)/C + b(a+e)/A + e(a+b)/D]/W.

Substitution, cancellation and collecting terms give the identity

    (fW/B)(p19/p34 - p9/p40 - e/f)
      = (ae/C)(A/b + (c-e)/(W-e))
        + e A [ac+(a+b)d]/(bDB) > 0.

The strict positivity of the first bracket follows from A>e, W-e>b, c>0; the second summand is positive. Also p20 < e/(e+f) since c<D and W-d<W. Consequently

    Delta := p19 p40 - p9 p34
          > p34 p40 (e/f)
          > p34 p40 p20 / (1-p20).

If delta is the TV distance to uniform, put u=1/6. Every coordinate is at least u-delta. The total of positive deviations is at most delta; so is the total of deficits. For delta<u, p19 p40 <= (u+delta/2)^2 by AM–GM, while p9 p34 >= u(u-delta) by clipping positive deviations and bounding the sum of the two deficits by delta. Thus

    delta/3 + delta^2/4 >= Delta > (u-delta)^3/(1-u+delta).

At delta=1/79, the rightmost bound minus the leftmost bound is exactly 1315/22523769 > 0. For delta in [0,1/79], the left side increases and the right side decreases, a contradiction. Therefore every positive rate vector has TV>1/79, and the infimum is at least 1/79. (The stronger bound by the unique crossing in (0,1/6) is immediate; optimality is not asserted.) The displayed rational identity was also checked by exact symbolic subtraction. This analytic proof is independent of the tier-exclusion computation for index 34.

## 4. Scope and review

The exact IG-O2 candidate and this approximate companion together resolve both statuses of all graphs through order six, including disconnected ones. They do not prove the unrestricted IG-O1 structural classification. Prior external P5/P6/C6 results and all previous internal overlapping family classifications are credited; no separate original-problem count is asserted for the companion. Independent mathematical review, exact-source scope and literature priority remain pending. A useful next direction is structural characterization of the feasible tier supports and rate-independent obstructions beyond the small atlas.
