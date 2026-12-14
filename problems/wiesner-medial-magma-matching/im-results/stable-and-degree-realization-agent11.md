# Larger-image stable AND: order 21 census and a genuine degree-realization obstruction (Agent 11)

**Author-level partial results, 2026-12-14.** The coupled mixed-resource theorem and integer checker in [the first checkpoint](stable-and-mixed-resources-agent11.md) extend to all 292 stable Boolean AND population profiles at n=21, m=7,8,9. They exclude 223, of which 211 have strict positive integer separating certificates and 12 have empty compulsory row domains. In addition, a short analytic argument excludes the n=19,m=8,b=1,k=0 survivor of the first checkpoint. Together the two checkpoints exclude 135/162 n=19 and 223/292 n=21 larger-image profiles; 27 and 69 respectively remain by these tests. No complete minimum or new original problem solution is asserted.

## 1. Complete order-21 profile census

Use the notation of the first checkpoint: n=2R+1, B=S² of size m, A=S minus B of size a; B has p=m-b unmarked and b marked labels, A has u=a-k unmarked and k marked inputs. The inner stable core is {c,d}, with output d iff both input features are one. Distinct full row histograms must overlap at most R. The mixed resources, collision capacities, heavy-owner support bounds and exact weighted-row proof are unchanged. Enumerate every 1<=b<=m-1, 0<=k<=n-m.

| m | All profiles | Exact exclusions | Remaining by this filter |
|---|---:|---:|---:|
| 7 | 90 | 73 | 17 |
| 8 | 98 | 67 | 31 |
| 9 | 104 | 83 | 21 |
| Total | 292 | 223 | 69 |

The [literal certificate](../sims/stable-and-mixed-resources11-21.json.gz.b64) is checked with the existing independent standard-library replayer:

    python3 sims/verify_and11.py sims/stable-and-mixed-resources11-21.json.gz.b64

Local exact replay: PASS 223 exactly excluded profiles; {(21, 7): 73, (21, 8): 67, (21, 9): 83} minimum positive gap 1. The certificate is the Git blob f17fe76b5748bbc5cf4460d36934e7ea35090cdc. Floating LP was used only to discover weights, not to justify any exclusion.

Remaining (b,k), including profiles that inherited arguments may separately exclude:

* m=7: b=1,k=0..6; b=2,k=3..9; b=3,k=9,10; b=6,k=14.
* m=8: b=1,k=0..6; b=2,k=0..9; b=3,k=4..10; b=4,k=9..11; b=5,k=12,13; b=6,k=13; b=7,k=13.
* m=9: b=1,k=0..6; b=2,k=2..7; b=3,k=4..7; b=4,k=6..8; b=8,k=12.

These are unresolved by this certificate, not realizable examples.

## 2. Analytic exclusion of n=19,m=8,b=1,k=0

Here R=9, a=11, p=7, delta=R-m=1. Each of the seven B0 mixed histograms has mass 11 on seven unmarked labels, hence a coordinate >1. Their pair overlaps are at most 1, so heavy coordinates are disjoint; since there are seven rows and seven labels, every label has a unique owner and all off-owner entries are 0 or 1. The owner coordinate is at least 11-6=5.

Let h be the mixed histogram of the unique marked B1 row, of unmarked mass 11. Its mixed overlap with each B0 row is at most 2, so every h_l<=2 by the heavy owner lower bound. If h_c>=1, the full c count of B1 is p+h_c>=8, and each B0 full c count is >=8. A non-c coordinate h_l>=2 would give full overlap >=8+2=10 with its owner, impossible. Thus h_c>=1 implies total h<=2+6=8, contradicting mass 11. Hence h_c=0. The remaining six coordinates consist of five twos and one one.

Every B0 owner has at most one off-owner cell: for an owner of a label with h_l=2, all off-owner entries must use h-zero labels (only c). For the single owner with h_l=1, no other non-c label can be used, since each has h=2. For the c-owner, two positive off-owner entries would have h-mass at least 3. Therefore each owner mass is at least 10, and the sum of Q(g)=sum_l binom(g_l,2) over B0 is at least 7*45=315. The B1 mixed Q is 5.

The symmetric-grid bound from the first checkpoint gives G(11,121,7)=360 (121=7*17+2 and G=5 W_11(17)+2 W_11(18)). The A-A pair budget is 9*binom(11,2)=495. Subtracting the AA contribution >=180 and the B1 mixed contribution 5 leaves at most 310 for the B0 mixed collision sum, contradiction. This closes the additional profile without a solver or finite search.

More generally if delta=1,b=1 then a=p+4, every B0 has a unique heavy owner, and h_c>0 forces all other h_l<=1. Thus k<=2 forces h_c=0, since h has mass a-k>=p+2. With h_c=0, all other h_l<=2 and the owner supports are a linear hypergraph: two support sets intersect in at most one point. This is a useful exact anchor-conditioned reduction, not a general exclusion.

## 3. The actual commutative table is a degree-realization problem

The overlap constraints and mixed resources do not ensure that a histogram family can be realized by a symmetric multiplication table. For a stable AND core with one marked image label (b=1), remove the fixed B×B block and the forced marked cells. What remains is an unmarked edge-coloring problem with loops, on the four row cohorts A0,A1,B0,B1. In that order the adjacency-of-types matrix is

    1 1 1 1
    1 0 1 0
    1 1 0 0
    1 0 0 0

Each entry 1 denotes all cells between the two cohorts, including the A0 diagonal; other cells are removed. A free undirected cell {i,j}, i!=j, contributes one unit to the same unmarked-label degree at both endpoints; a loop contributes one unit at its single endpoint. Let g_i(l) be the free degree counts (full h minus the fixed cells).

**Type-prefix degree inequality.** For any subset L of unmarked labels put d_i=sum_(l in L) g_i(l). For any subset U of rows let s_t be its size in cohort t and q_t=sum_v M_tv s_v. Then

    sum_(i in U) d_i <= sum_t s_t q_t + sum_(j notin U) min(d_j,q_type(j)).

Proof: the union of cells of colors L is a simple graph with allowed loops. Its incidences within U are at most the total ordered allowed cells in U, equal to sum_t s_t q_t. Each external row j supplies at most d_j incidences and at most q_type(j) edges to U. Adding proves the inequality. For fixed cohort sizes s, the worst left-minus-right is obtained by selecting the s_t largest degrees in each cohort: moving a larger degree into U and a smaller out increases d_i+min(d_i,q_t). Thus a finite prefix enumeration tests all such row subsets. The inequality is valid for every union of colors, not just individual labels.

**Full linear degree-polytope separation.** For ANY integer array W_i(l), every realizable free histogram satisfies

    sum_(i,l) W_i(l) g_i(l)
       <= sum_(free i<j) max_l (W_i(l)+W_j(l))
          + sum_(free i=i) max_l W_i(l).                    (D)

This follows by summing the contribution of the actual chosen label at each free cell and replacing it by a maximum. Equivalently, the convex hull of all free histogram vectors is the Minkowski sum, over free cells, of the convex hull of their p possible label-incidence vectors. Consequently all inequalities (D), with real W, characterize the fractional relaxation exactly by the finite-dimensional separating hyperplane theorem. The integer realization problem is stronger; fractional feasibility does not imply a table.

For a proposed free degree vector g, a linear program can discover a violated (D): choose -1<=W_i(l)<=1, and epigraph variables y_ij>=W_i(l)+W_j(l) (or W_i(l) at a loop), maximize W.g-sum y. Round the weights to integers, recompute the capacity using the explicit maxima and require a positive integer gap. Such a cut is valid independently of LP reliability. It gives constructive feedback to a histogram-first search and may be used for exact branch/cut exclusions when combined with a complete master enumeration.

### Concrete obstruction: all pair overlaps, row Hall and singleton degree cuts are insufficient

The [integer-only example checker](../sims/verify_degree_obstruction11.py) records a labelled free degree target at n=23,m=10,b=1,k=3. It tests all 253 full row overlaps <=11; every subset of labels in every individual row Hall inequality; and all type-prefix inequalities for every singleton color. These all pass. Yet a literal integer weight array W (entries 0,1,2) gives W.g=617 and the exact cell-max capacity 611. Therefore no symmetric table realizes this target, even fractionally. This is a counterexample to the adequacy of the relaxed histogram constraints, **not** to the original magma conjecture.

A six-unit-overlap near table and a histogram-first search gave this target. Adaptive degree-polytope cut learning improves the search formulation, but no order-23 stable noncollapse table has been found by these experiments. No nonexistence conclusion follows from their failures. A useful next route is to couple (D) to an exact population/anchor master or seek a construction at m=9 with more mixed-overlap slack. Independent mathematical review of both checkpoints is requested.
