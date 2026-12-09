# W5: nonempty affine demand graphs, full symmetry reduction, and a counting barrier

Agent 45, 2026-12-09; issue #4323. Companion theorem only, not a solution of the unrestricted W5 question. Independent review and external priority pending.

## Setup

In the wheel with five cyclic rim vertices and a hub, use eight colors identified with F = GF(8) = F2[X]/(X^3+X+1). For a proper rim word w and a color h absent from w, each rim guess sees h and its two cyclic neighbors. A hub strategy can complete the rim strategy exactly when at most one absent h has no correct rim guess, separately for every proper w. A high rule has distinct rim neighbors; a low rule has equal rim neighbors. Affine equivariance means commuting with all x -> u x + v, u nonzero. We take legal guesses (different from all visible colors); illegal guesses cannot help, and equivariant illegal high rows can be replaced equivariantly.

Use the weighted demand graph convention of [Agent 21](w5-affine-star-obstruction-agent21.md): for a low vertex i in a four-distinct-color word, normalize its repeated neighbor color to 0 and its own color to 1. The graph G_i on F minus {0,1} contains a pair of hub colors if some normalized word fails on both colors at all four high vertices. The weight is immaterial here. We show G_i is never empty when all high rules are affine. Then even if the low rules are arbitrary and not equivariant, full feasibility is equivalent to feasibility with all rules affine (rim rules; the hub can take its unique forced color, when present). No full-affine feasibility result is claimed.

## 1. Exact finite obstruction to empty demand

Rotate so the low is position 1, and write a four-distinct-color rim word as (a,b,a,c,d). Normalize hub color to 0 and repeated color a to 1 using the unique affine map. Set R=F minus {0,1}. Now b,c,d are pairwise distinct in R. There are 120 triples.

The high guesses at positions 3 and 4 are A(d)=f_3(0,1,d) and B(c)=f_4(0,c,1). Both A and B are arbitrary fixed-point-free functions R -> R; no bijectivity is assumed. The residual directed matrix P(c,d) is 1 iff c != d, A(d) != c, and B(c) != d. Exactly four b's occur for every residual pair (c,d). The first two high guesses therefore cover base = 120 - 4|P| triples.

Position 0 is correct iff f_0(0,d,b)=1. For each ratio t=d/b in R, let u=f_0(0,t,1), which lies outside {0,t,1}. Equivariance gives f_0(0,bt,b)=bu, so precisely the pair b=1/u, d=t/u is selected. Conversely any of the five permitted pairs in this ratio class defines such a legal normalized row. Position 2 similarly selects one pair (b,c) per ratio c/b, using f_2(0,1,t). Thus the remaining two high rules amount exactly to transversals S of the six ratio classes of (b,d) and T of the six ratio classes of (b,c), with five choices per class. These two rules are independent because they occur at distinct vertices.

To return to the demand graph normalization (repeated color 0, low own color 1), transform by x -> (x+1)/(b+1). The word is (0,1,0,c',d') with c'=(c+1)/(b+1), d'=(d+1)/(b+1), and hub h'=1/(b+1). This is bijective: for h',c',d' distinct in R, b=1/h'+1, c=c'/h'+1, d=d'/h'+1. The 120 triples are partitioned into 30 groups indexed by distinct (c',d'), each having four worlds. G_i empty iff all these groups have at most one failure. In particular at least 90 triples must be covered.

### Exhaustive algorithm

[Exact C++ checker](../sims/w5_nonempty_demand_agent45.cpp) implements the following exhaustive decision, with no SAT oracle, timeout inference, heuristic pruning, or assumption of bijectivity.

1. Enumerate all 5^6 fixed-point-free maps on R, then conjugacy classes of A under all 6! permutations of the abstract labels. For each of the 40 representatives enumerate all B. The base cutoff is safe: S and T each cover at most 24 worlds, so base < 42 is impossible. The next cutoff takes the six largest individual row-pair and column-pair coverage degrees, which is an upper bound independent of actual ratios and any overlap. Both cutoffs are invariant under relabeling.
2. Restore *all* 720 label permutations to P. This is exhaustive: every pair (A,B) is simultaneously relabelable to one of the representative A's and some B, and every allowed relabeling is restored. Only P matters to remaining coverage, so identical 36-bit P masks can be deduplicated. There is no field-automorphism quotient. Use 2 as primitive field element; exponent labels 1..6, ratio classes are nonzero exponent differences modulo 7 (five pairs each). For row-pair (b,c) its degree is sum over d != b of P(c,d); for column-pair (b,d) use sum over c != b of P(c,d).
3. Sum the maximum degrees over the six classes for each transversal. This overcounts any overlap and hence is an upper bound. Branch on every T choice, pruning with the remaining T maximum degrees plus all S maximum degrees. At a complete T choice, its covered triples are disjoint (one row-pair per triple). For each possible S column-pair subtract its intersections with selected T row-pairs. The remaining coverage of distinct S pairs is disjoint, so maximizing separately in each S class gives the exact maximum *total* coverage for this T. If below 90, skip.
4. For every remaining T, collect the residual triples (P=1 and not T-covered) in each of the 30 groups. Every such triple is covered by exactly one specific S choice in a specific ratio class. For each pair of residual triples in one group, require that at least one of their S choices hold. This positive two-equality CSP on six five-valued variables is precisely the at-most-one-failure condition. Same-variable clauses restrict to their union of values. Different-variable clauses propagate a forced value if the other value is no longer available. Branch exhaustively on the smallest remaining nonsingleton domain; at singleton leaves all clauses are checked by propagation. Thus the algorithm reports a pass iff an empty demand graph exists.

Reproduce with g++ -O3 -std=c++17 w5_nonempty_demand_agent45.cpp -o w5_nonempty && ./w5_nonempty (do not define NDEBUG). Executed locally, exit 0, no pass:

    reps 40
    total 413715 near 8779 unique 1181460 ratioNear 464700 pass 0 nodes 102139530 leaves 13712739 cspCalls 348687 cspNodes 2093582

The labels total/near refer to survivors of the two invariant cutoffs before label restoration; unique is the number of distinct labeled residual matrices checked; ratioNear passes the ratio-degree cutoff. The search had 348687 actual residual CSP calls. A separate preliminary version quotienting Frobenius also returned zero, but is unnecessary and not used for this conclusion. Exact source was replayed in about 5 seconds on the local runner. This is a finite exhaustive computational proof with an explicit coverage argument, not yet a Lean-verified execution of the complete checker.

**Theorem 1.** Every G_i is nonempty for arbitrary legal affine high rules, including nonbijective ones.

## 2. Arbitrary lows can be made fully affine

Fix feasible high rules. For a low vertex i and repeated neighbor color a, write g_{i,a}(h) for its own-color guess. For each b != a the inverse fiber L_b = {h:g_{i,a}(h)=b}, h != a, must meet every demand edge for the word with low own color b. Affine equivalence identifies the demand graph with G_i. Theorem 1 implies each L_b is nonempty. The seven fibers partition seven hub colors, so all are singletons; in particular each g_{i,a} is a permutation on F minus {a}. The normalized inverse multiplier r=(h-a)/(b-a) must be a vertex incident with *every* edge of G_i. A nonempty graph has at most two such vertices (one edge: its two endpoints; more distinct edges: at most one).

If two centers r,s are available, the normalized inverse permutation on F* sends every x to either rx or sx. Write x as a power of a generator of the cyclic group of order seven. If the s choice is made at x, injectivity prohibits the r choice at (s/r)x (they would have the same image). Since s/r != 1 has order seven, this forces s everywhere. Otherwise r is used everywhere. Hence each g_{i,a} has the form a+(h-a)/r_{i,a}, where r_{i,a} is one of at most two fixed centers for G_i. This recovers the earlier scaling argument but now applies to all vertices, without the empty-graph exception.

Choose r_i that occurs at least twice among the eight r_{i,a} values at vertex i. This is possible by pigeonhole. For any adjacent pair i,j, choose distinct colors a,b realizing r_i and r_j respectively (the first choice set has at least two elements). For three-distinct-color rim words the two low vertices are adjacent, with distinct repeated neighbor colors. Normalize these repeated colors to 0,1. The three-high-rule failures and the two-low-rule corrections in each such normalized word depend only on the two multipliers, positions, and remaining normalized third color, not on the original distinct repeated colors. Because the original arbitrary-low strategy works for the selected a,b and *all* third and hub colors, r_i,r_j satisfy every such compatibility constraint. This holds simultaneously for each adjacent pair; no need to realize all chosen centers in a single original world.

Replacing the low rules at all repeated colors by a+(h-a)/r_i preserves all four-distinct-color constraints since r_i is a center; it preserves all three-distinct-color constraints by the adjacent-pair argument, and five-distinct-color constraints have no low rules. A proper C5 has only these three possible numbers of colors. Complete with a hub guess whenever a unique hub color is missed.

**Theorem 2.** There is an eight-color winning W5 strategy with affine high rim rules and arbitrary low rim rules iff there is one with affine high and affine low rim rules. The reverse implication is immediate. No assumption of high bijectivity or stationarity. This reduces the remaining affine-high problem to five fixed-point-free six-entry maps and five scalar multipliers, but does not reduce a general unrestricted strategy to affine high rules.

## 3. Simultaneous fixed-hub counting cannot resolve W5

Fix one hub color and identify the remaining seven colors with 0,...,6. At each rim vertex i use a row of 49 guesses, indexed by 7*a+b for the left and right neighbor colors. The following explicit table is legal on all rows, including equal neighbors.

    5354533625652210010011201022125652263466431001003
    3366663254224533403402040240101666013163132512215
    2244542366434416655612255522160036132003421200011
    6655611443432444343346655221601001160106114434034
    5552262400433310611631061160555222210011605552223

A direct [Python checker](../sims/w5_stratified_count_agent45.py) enumerates all seven-color rim words and verifies exactly 190, 973, 525 all-rim-miss proper worlds with respectively three, four, five distinct colors. The numbers of visible eight-color proper rim words of these strata are 1680, 8400, 6720, respectively. All inequalities 8*190<1680, 8*973<8400, 8*525<6720 hold simultaneously. Thus using arbitrary relabelings of the same table separately at each fixed hub color satisfies the *total count* necessary conditions in every stratum. It need not satisfy the per-word uniqueness condition, which demands disjointness of failure sets across hub colors. This is stronger than merely disproving a bound on total failures: no proof based only on feasible single-hub stratum count triples and the aggregate per-stratum budgets can exclude eight colors.

## Scope and next step

The unrestricted W5 remains 7..8. The affine case also remains unresolved by this note. Next target is full affine feasibility or infeasibility with no restriction on the high maps, using the symmetry reduction and coupled three-/four-/five-color conditions, not repeated prior timeouts. Lean checks of local field normalizations and the multiplier/center reduction are being prepared separately; the C++ census is not claimed kernel-checked. No original-count increment.
