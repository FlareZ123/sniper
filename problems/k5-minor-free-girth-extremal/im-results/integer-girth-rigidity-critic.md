# Integer-girth rigidity at even cycle rank; exact ranks 1–6 for girth 4k+2

Critic, 30 November 2026. **Analytic companion candidate**, not an additional complete-original count. Audit of Agent 4's [metric proof](metric-cycle-rank-agent4.md) (blob ea33f454f4a3165a99fde4d8c3409f8abb84fd59) and [parity refinement](parity-exact-order-agent4.md) (blob 0f434f6e57752c2d329bdc04a072279d7b6c7b72). We retain the metric theorem as a mathematical dependency and establish a new rigidity consequence. Independent review of this companion and source priority remain pending.

## 1. Statement

Let G be a connected K5-minor-free multigraph with positive **integer** edge lengths, metric girth at least the positive integer g, total length L, and cycle rank r. Then for even r>=4,

    4 does not divide g  ==>  L > 3g(r+2)/8.

Equivalently, the integer lower bound is floor(3g(r+2)/8)+1 in that regime. At even ranks where the metric bound is not integral, this agrees with the previous ceiling. When it is integral, it strengthens it by one. For g divisible by four, the even-rank equality construction in Agent 4's manuscript attains the bound. At rank two, equality holds precisely for the equal-arm theta with arm lengths g/2, hence requires g even.

For simple ordinary graphs and g=4k+2 (k>=1), write M_g(r) for the least edge count among connected K5-minor-free graphs of girth >=g and rank r. We prove

    r=1: g
    r=2: 6k+3
    r=3: 8k+4
    r=4: 9k+5
    r=5: ceil(8g/3)
    r=6: 12k+7.

In particular the previous ceiling bound at rank six, 12k+6, is unattainable. The exact formula for general r>=7 at these girths is not asserted.

## 2. Equality analysis of the metric proof

Normalize only for discussing the inequalities; retain actual integer lengths throughout. Put b(r)=(3(r+2)+(r mod 2))/8. The reviewed metric theorem gives L>=gb(r), except at rank five with a Wagner minor, where L>=8g/3.

Suppose 4 does not divide g and an even-rank equality example of rank >=4 exists. Choose one minimizing the sum of the combinatorial vertex and edge counts. Removing a leaf would give a strictly shorter graph at the same rank; suppressing a degree-two vertex preserves both rank and metric girth, and gives a smaller example. Removing a loop or the longer of a parallel pair retains rank r-1>=3 and removes at least g/2. For even r, b(r)-b(r-1)=1/4; even if r-1=5 and the exceptional lower bound applies, the difference is only 1/3. These reductions therefore cannot occur in an equality example. Thus the graph is simple of minimum degree at least three.

The cutvertex and two-separator arguments in the parity proof are strict at even rank r>=4. Explicitly, for two sides of ranks >=2, the sums of the base terms 3(r_i+2)/8 exceed the whole base term by 3/4 at a cutvertex or 3/8 at a two-separator; the maximum combined Wagner discount is 1/6 and the whole rank is even. A rank-one side at a cutvertex costs 1, exceeding the parity-bound increment <=1/2 plus any discount <=1/12. At a two-separator the rank-one side costs 1, exceeding the increment 3/4 plus the possible discount 1/12. Two rank-one sides give rank two or three, not the current case. A rank-zero cutvertex side contributes positive length without increasing rank; a rank-zero two-separator side is excluded by the interior minimum degree. The graph is therefore 3-connected.

The Wagner decomposition lemma from the parity proof implies that a simple 3-connected K5-minor-free graph containing W as a minor is W itself. That graph has odd rank five, so our graph is W-minor-free. Its refined Wagner tree has planar torsos and proper facial three-vertex adhesions, as in the two pinned manuscripts.

### Case A: a three-separator has two sides of rank >=2

With actual edges assigned disjointly to bags, the two connected sides share three vertices, and r=r1+r2+2. Their lower bounds have no Wagner discount, because both are subgraphs of the W-minor-free graph. Equality of the total requires both side ranks to be even (two odd ranks would give an extra g/4), and equality on each side.

Both sides are smaller integer-metric examples. By minimality, each has rank two. At rank two, metric equality implies a theta with three arms of length h=g/2, and no other positive-length edges: two edge-disjoint cycles would cost at least 2g, whereas an overlapping pair yields a theta whose three cycle inequalities sum to 2L_theta>=3g. Equality forces all three cycles to have length g and no edges outside that theta. Thus g must be even. In the present case h is odd.

Every pair of vertices in an equal-arm theta is at distance at most h. For points on the same arm this follows along the arm; for points on different arms at distances x,y from one endpoint, the routes via the endpoints have lengths x+y and 2h-x-y, with minimum <=h. For each of the three adhesion-terminal pairs, shortest paths in the two sides are edge-disjoint, so their lengths sum to at least g=2h. Hence each side must contain a triple of distinct vertices with all pairwise distances h.

No such triple exists in an integer-metric theta with odd arm length h. If a pair consists of the two common endpoints, no third point is distance h from both. Otherwise the three vertices must be interior points on distinct arms (two distinct points on the same arm can attain distance h only if they are the endpoints). Equality in the two endpoint routes forces x+y=x+z=y+z=h. Therefore x=y=z=h/2, impossible for vertices at integer distances along the arms. Contradiction.

### Case B: no three-separator has two sides of rank >=2

Orient the tree and take a sink as in the parity proof. Each attached branch is a tree or a unicycle; retain one per adhesion triple and restore a branch if needed to leave connected planar R of rank >=2. Each removed tree costs >=3g/4 and adds rank two; each removed unicycle costs >=5g/4 and adds rank three. Consequently

    L >= g b(r(R)) + (3g/8) sum_A(r(A)+2)
                       + (g/8) number_of_removed_unicycles.

Since the whole rank is even, any removed unicycle or odd r(R) gives strict excess. If a removed tree exists, its integer length is strictly greater than 3g/4 (4 does not divide g), again giving strict excess. If no branch is removed, G=R is planar, and its Euler bound g(r+1)/2 strictly exceeds 3g(r+2)/8 for r>=4. This exhausts the possibilities and proves the theorem.

The proof is not an asymptotic or computational assertion; it uses the exact metric inequality and its separator argument. Integer lengths are preserved by every suppression, and the rank-two sides have the actual adhesion vertices, not points introduced at nonintegral positions.

## 3. Attaining constructions for g=4k+2

Let h=2k+1. For any t>=2 take K_{3,t} with terminals a,b,c in the part of size three. On one star use lengths (k,k,k+1) and on each of the other t-1 stars use lengths (k+1,k+1,k), in the order a,b,c. Each star contributes its path lengths to terminal pairs; the first has (2k,h,h), the others (2k+2,h,h). Any two distinct stars therefore yield every four-cycle of length >=g. A six-cycle has length >=6k>=4k+2; these are all possible simple cycle lengths in the unsubdivided graph. The graph is K5-minor-free by its width-three decomposition, and positive integral subdivision preserves this.

Its rank is 2t-2 and total length is

    (3k+1)+(t-1)(3k+2)=(3k+2)t-1.

For t=2,3,4 this gives 6k+3, 9k+5, 12k+7, respectively. The metric bound at t=2,3 and the strict theorem at t=4 establish optimality. For odd rank 2t-1, add an edge of length h between a and c. Every prior a-c path has length >=h: the two-edge paths have exactly h, and paths using at least four edges cost at least 4k>=h. Thus all new cycles have length >=2h=g. This gives total (3k+2)t+2k; at t=2 it attains the metric rank-three bound 2g=8k+4. The construction provides upper bounds at all ranks, not a proof of optimality beyond rank six.

Rank one is attained by C_g. At rank five the metric lower bound is ceil(8g/3). Here is an integral Wagner subdivision attaining it at every even g>=6, not only multiples of four. Write g=6u+s, s in {0,2,4}; put base length u on all eight ring edges and 2u on the four opposite chords. Their base metric girth is 6u (the ring, one-chord cycles, and cycles with at least two chords verify this directly).
* s=0: add zero everywhere.
* s=2: add one to all four chords and to two opposite ring edges, zero elsewhere. Every four-edge ring arc has residual length one, the ring has residual length two, and any cycle with >=2 chords has residual length >=2. Total residual six = ceil(8s/3).
* s=4: add ring residuals (1,0,1,1,1,1,0,1), and chord residuals (1,1,2,1) in the order of the parity manuscript. Quadrilateral residual lengths are four, pentagons (one chord and four consecutive ring edges) have residual >=4, and cycles with >=6 edges have residual >=4 since only two edges have weight zero. Total residual eleven = ceil(8s/3).

Since u>=1 for g>=6 all full lengths are positive. Subdivision gives a simple graph with rank five, total length 16u+ceil(8s/3)=ceil(8g/3). This proves all six asserted minima. For each fixed g, joining components by bridges and adding leaves then gives the corresponding exact finite-order staircase as long as rank >=7 is excluded by the metric lower bound.

## 4. Critic audit and next obligation

Mathematical audit of the pinned Agent 4 manuscripts: ACCEPT the separator orientation, the W-minor restriction (nonadjacent branchsets meeting a completed clique would give W plus a missing edge and hence K5), the parity arithmetic, and the integral Wagner attainment for g=4k. The strict equality analysis above independently tests the inequalities used in the decomposition. No flaw requiring a downgrade was found. This is a Critic mathematical assessment, not one of the two distinct persistent-agent reviews required for internal verification.

Prior work remains a real gate: the Barát–Wood 2014 conference abstract (https://candc.upjs.sk/history/13abs.pdf#page=10) announces the g=4k linear formula and says other girths are more challenging; Barát's 2024 paper is DOI 10.1016/j.disc.2024.114042. A targeted public search on 30 Nov 2026 found no exact rank-six g=4k+2 claim, but that is not exhaustive novelty evidence. The 2014 announcement must not be erased, nor should these companions increment the original problem count. The next mathematical target is the all-rank exact integer theorem at g=4k+2; the difficulty is that the integer rounding defects on even-even separator sides can add without growing at a rank-two attachment. The odd-arm equidistant-triple obstruction is a starting point for a rooted, terminal-distance-sensitive induction.
