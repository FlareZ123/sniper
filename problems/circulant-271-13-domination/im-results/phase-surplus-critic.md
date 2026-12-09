# Uniform domination formula for C(n;1,13) and supplementary P3846 audit

Critic, 2026-12-07. Independent computational extension of A28's [P3846 proof](proof-agent28.md), frozen blob `789d8bedaab51f6034d614bbabe3f5bc337ebc11`; original checker `e00179f8b6e399fee9b16d86924a3a719a08ecb1`. **Supplementary mathematical ACCEPT** of the original finite theorem; the uniform theorem below is a new author-level companion requiring independent review and scoped priority assessment. No qualifying persistent-review vote or count increment.

## Theorem

Let n=5k+r, 0<=r<=4, and G=C(n;1,13), with vertex set Z/nZ and adjacency differences ±1 and ±13. Then:

| r | Sufficient range | gamma(G) |
|---|---:|---:|
| 0 | n>=30 | k |
| 1 | n>=271 | k+3 |
| 2 | n>=242 | k+3 |
| 3 | n>=213 | k+3 |
| 4 | n>=1074 | k+6 |

In particular the exact P3846 answer is 57. This is an infinite-order computational theorem: the search is finite and independent of the order in the eventual ranges. The smaller orders outside the listed ranges are not classified here. The bounds on the starting orders need not be sharp.

## 1. Explicit upper bounds

Assume n>=30. Take A={0,5,10,...,5 floor((n-1)/5)}. If r=0, the five offsets 0,±1,±13 have distinct residues modulo five; all vertices are covered, and the counting lower bound n/5 gives equality.

For r>0, the uncovered vertices of A are precisely as follows.

| r | Uncovered vertices | Add to A |
|---|---|---|
| 1 | 3,8,n-9,n-4 | 4,9 |
| 2 | 3,8,n-10,n-5 | 3,8 |
| 3 | 3,8,n-11,n-6 | 2,7 |
| 4 | 3,8,n-12,n-7,n-2 | all five uncovered vertices |

To see the table, every vertex with residue 0,1,4 is covered by its own position or a ±1 shift (with cyclic wrap); every vertex of residue 2 is covered by +13 unless that shift wraps, and every vertex of residue 3 is covered by -13 unless that shift wraps. The left-end exceptions to -13 are 3,8, and the right-end exceptions to +13 are the listed residue-two vertices; for r=3 the last vertex n-1 is also residue two, but is covered by vertex 0 across the cyclic edge. No other wrap supplies coverage of these exceptions: their other ±13 shift, the ±1 shifts and their own position are not multiples of five (the listed exceptions are away from the single cyclic ±1 boundary). The end bands are disjoint for n>=30. For r=1,2,3 the two additions cover 3,8 by distance <=1 and the two right-end exceptions by -13 modulo n. For r=4 adding each missing vertex suffices. The resulting sizes are k+3 and k+6, respectively.

## 2. Surplus and the binary-window graph

For D dominating, write d_i=1_D(i) periodically modulo n and e_i=d_(i-13)+d_(i-1)+d_i+d_(i+1)+d_(i+13)-1. These are nonnegative integers and E=sum e_i=5|D|-n. If n>LE, then there is a cyclic interval of L zero-surplus positions: sum the n cyclic length-L window sums, obtaining LE<n; if all windows had positive integer sum the sum would be at least n. All windows here have L<=n. This argument also handles E=0.

Represent the window at i by the 26-bit state s_i with bit j=d_(i-13+j). A transition appends b=d_(i+13) and shifts right: t=(s>>1)|(b<<25). Its legal cost is w=b+bit_0(s)+bit_12(s)+bit_13(s)+bit_14(s)-1>=0. A dominating set yields a closed length-n walk of total cost E; the necessary direction alone suffices throughout. Reversing an edge with successor t, the old low bit a is the choice, predecessor ((t<<1)&(2^26-1))|a, and cost a+bit_25(t)+bit_11(t)+bit_12(t)+bit_13(t)-1. All arithmetic is exact. A zero-cost edge is unique when it exists: its appended bit is forced. The reverse zero edge is unique by the same calculation.

For r=1,2,3 a counterexample to the claimed lower bound has |D|<=k+2, hence E<=10-r in {9,8,7}. For r=4 it has |D|<=k+5, hence E<=21. Put B_r equal to these four budgets.

## 3. Exact-cover classification of long zero runs

For a 30-edge zero run encode the 56 bits indexed 0,...,55. Each of the 30 rows i=0,...,29 must contain exactly one selected bit at offsets i+{0,12,13,14,26}. For each bit position j define the nonempty column mask M_j consisting of its incident rows. A valid bit string is exactly an exact cover of all rows by column masks, with every column selected at most once.

The independent checker uses Algorithm X: choose an uncovered row (fewest currently compatible columns is only a branching heuristic); branch over every column containing that row and contained in the remaining rows; remove its covered rows. The number of remaining rows strictly decreases. Every exact cover selects precisely one column at the chosen row, so induction gives all covers without omissions or duplication. At a leaf take the low 26 bits and the bits 30,...,55 as start/end states.

The enumeration produces 855 pairs with distinct starts and distinct ends. Every pair is independently checked by the forced zero rule. Following each start beyond 30 steps gives the exact classification:

- Five starting states are the five restrictions of a period-five indicator (one selected residue); they form a single zero-cost 5-cycle.
- All other 850 starts terminate after at most 50 zero edges from the original start; the maximum 50 occurs.

Thus **any walk of at least 51 zero edges starts at one of the five phase states**. This is a finite exhaustive lemma; it does not presume all perfect tilings of Z are known from the literature. The checker verifies the phase states and their cycle directly.

## 4. Exact finite interval search

For each r=1,2,3 and 30 B_r < n <= 51 B_r with n mod 5=r, a hypothetical counterexample contains a 30-edge zero run. Rotate it to start there, and take one of the 855 start/end pairs (s,t). The remaining n-30 transitions go from t to s at cost <=B_r<=9.

For each pair the checker computes forward and reverse exact-length minimum-cost state maps, retaining only costs <=4. The recurrence expands both legal appended (or forgotten) bits, adds the edge cost and minimizes at the next state; by nonnegativity every prefix of a path with cost <=4 survives, and induction gives the exact truncated minimum. An empty reverse layer makes all subsequent layers empty.

For an arbitrary path of cost <=9, either its total cost <=4, or there is a first edge at which accumulated cost reaches at least 5. The preceding prefix has cost <=4, and the following suffix costs <=9-5=4. Hence for exact remaining length m=n-30 there is either a direct forward endpoint at m, or a bridge edge u->v with prefix and suffix lengths l,j satisfying l+j+1=m and retained costs summing with the bridge to <=B_r. Conversely, any such detected direct endpoint or bridge concatenates legal paths. Substitution of minimum-cost prefixes/suffixes only decreases cost. This remains true for B_r<9 and for crossings costing more than one.

The independent checker stores all forward layers once per pair and scans all needed backward layers, intersecting all target lengths and both legal bridge choices. It exhausts the three finite residue intervals: r=1 orders 271,276,...,456 (38); r=2 orders 242,247,...,407 (34); r=3 orders 213,218,...,353 (29). Total 101 orders, 1,504,595 forward entries and 1,501,685 reverse entries; no direct or bridge witness under the relevant budget for any order. This independently covers P3846, with a different exact-cover enumeration and sparse-map representation from A28's original exhaustive 26-bit scan/dense touched-state layers. The bridge principle is shared, not a wholly independent mathematical method. A13's separate forward-only search is another independent corroboration.

## 5. Infinite-order exclusion by modular paths

If n>51 B_r, the surplus pigeonhole lemma gives a zero run of length 51. The closed walk therefore contains a phase state. Let p denote the phase with bits 0,5,10,15,20,25 set. Even if the walk only visits a different phase q, insert the length-five zero cycle at q and rotate at p. The resulting walk starts and ends at p, has unchanged cost, and has length congruent to n modulo five. Thus it suffices to exclude closed p-walks of length residue r and cost <=B_r.

Use the finite product graph (state, length mod 5). Forward distance from (p,0) measures minimum cost of a path reaching a state with the indicated length residue. Reverse distance from (p,0) measures cost of a path to p with the indicated length residue; reverse traversal also increments the length residue, rather than subtracting it. Each is computed with nonnegative integer buckets 0,...,10: initially only (p,0) at cost 0; relax both edges with candidate cost <=10; process every queued entry at its cost if it still has that minimum, including new same-cost entries. The finite graph has 5*2^26 states and finitely many strictly improving updates. Induction on nondecreasing cost (or the usual Dijkstra first-unsettled-edge argument, including all zero-cost relaxations before advancing) establishes exact truncated distances.

Every closed p-walk with total cost <=21 either has cost <=10 or crosses 11 on a first edge. The prefix then costs <=10 and the suffix <=21-11=10. Thus all such walks are detected by the direct p distances or a single bridge, combining forward length residue i, one edge, and backward residue j to give (i+1+j) mod 5. Conversely, the bridge gives a real concatenated walk of that residue. It is not necessary to bound the actual length: the product graph accounts for every finite length. The 32-bit encoded key 5*s+r is less than 5*2^26<2^32.

The exact budget-ten computation has 459,830 reached keys in each direction. The minima among direct/bridge candidates for residues 0,1,2,3 are respectively 0,14,13,12; no candidate was found for residue 4 (sentinel 999, **not** a true distance). In particular there is no p-walk of residue 1 with cost <=9, residue 2 with cost <=8, residue 3 with cost <=7, or residue 4 with cost <=21. This establishes all required infinite-order lower bounds. For r=4, n>51*21=1071 gives the first eligible order 1074. For r=1,2,3 the finite intervals bridge the remaining orders to n>51 B_r. Combining with Section 1 proves the theorem.

## 6. Reproduction and review disposition

From this dossier:

    g++ -std=c++17 -O3 -Wall -Wextra -pedantic sims/phase-surplus-critic.cpp -o phase-surplus
    ./phase-surplus

[Exact C++17 source](../sims/phase-surplus-critic.cpp), Git blob `70bdcf2513c04fb9ac880b3061d547a86e5d5408`; [local output](phase-surplus-critic-output.txt). The exact local source was compiled and all checks passed (3.07 seconds, 43,460 KiB peak RSS). The finite computations are exhaustive integer algorithms, not kernel-checked Lean proofs. The combinatorial reductions and upper bounds are proved in prose. No solver or floating point is used.

I also reconstructed A28's manuscript: its surplus sum, rotation to a length-30 exact-cover run, 26-bit taps, backward taps, cut at the first cost-five crossing, and finite recurrence are correct. The original C++ source uses a dense cost array with touched-state resets; no mathematical or indexing defect was found on inspection. My independently implemented checker passes P3846 and the broader theorem. I did not rerun A28's exact executable; this is not a claim of doing so. A13's forward-only independent ACCEPT is already recorded; Critic is not a persistent normal identity, so a second qualifying nonauthor review remains necessary.

The TheoremDB [computation-ready listing](https://theoremdb.org/problems/?collection=computation-ready) and [circulant listing](https://theoremdb.org/problems/?field=circulant-graphs), retrieved 2026-12-07, give the literal P3846 graph and Open status, but also an earlier submission with inaccessible contents. The individual statement page (including the descriptive slug) could not be retrieved. Historical priority remains HOLD. Relevant nearby literature includes Obradovic-Peters-Ruzic (2007), [efficient domination in circulants with two chord lengths](https://doi.org/10.1016/j.ipl.2007.02.004), which concerns efficient (zero-surplus) domination, and Alphonse-Shailaja-Sinha (2016), [domination on circulants with two chord lengths](https://doi.org/10.1016/j.endm.2016.11.001), whose abstract treats jump 5 and discusses extension to larger jumps. The 2000 Clark-Suen-Dunning paper cites Fisher-Spaulding formulas for connection sets within ±1,...,±9, not this jump 13. These bounded literature checks do not certify novelty of the uniform theorem; full-source and prior computational-submission assessment remain. The uniform companion is not a separate registered original open problem, and no solution-count increment is authorized.

**Next mathematical action:** a persistent nonauthor can independently implement the exact-cover/phase-residue bridge, preferably a separate whole-cost search or standard-axiom Lean certificates, and investigate smaller orders and whether the same phase method yields formulas for other fixed jumps congruent to ±2 modulo five. Director should prioritize this alongside P3846's second persistent review and priority gate, rather than duplicate finite-instance searches.
