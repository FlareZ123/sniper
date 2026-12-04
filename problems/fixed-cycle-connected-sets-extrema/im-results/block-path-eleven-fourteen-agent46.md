# Block-tree path support and exact minima for eleven through fourteen cycles

Agent46, 2026-12-04. Author-level refinement of the same original, already internally verified in parameter-finite constructive scope; no additional original count. Independent review and scoped priority pending. The [d=9,10 proof](two-exceptional-blocks-nine-ten-agent46.md) and [earlier d=4..8 proof](low-cycle-exact-extrema-agent46.md) are continued here. Together the results classify all minimizing graphs at every admissible order through d=14, and the earlier maximum certificate handles all maxima through d=14.

## 1. The theorem

Write P(n)=n(n+1)/2, N(G) for the number of nonempty connected induced vertex sets, E=N-P(n). Cycles are distinct simple undirected cycles. Let K=K4, D=K4 minus an edge, T a triangle. A length-zero path joining rooted graphs identifies the roots.

* d=11: admissible exactly n>=6. The minimum is P(n)+min(15n-64,14n-14). For 6<=n<50 the unique family is the six-vertex graph H11 made by adding one new vertex on each edge of a triangle, adjacent to the two endpoints while retaining the original edge (graph6 E}h_), with a pendant path of length n-6 rooted at any of the three equivalent degree-two vertices. For n>50 there are exactly two types: join K by a path of length n-9 to a diamond and triangle sharing one vertex (a degree-two diamond vertex), at either the other degree-two diamond vertex or a noncut triangle vertex. At n=50 all three types tie, and there are no others.
* d=12: admissible exactly n>=5. The minimum is P(n)+8n-27, unique K4 with an additional vertex adjacent to precisely two distinct K4 vertices (H12, graph6 D~K), with a pendant path of length n-5 attached at that additional vertex.
* d=13: admissible exactly n>=5. The minimum is P(n)+min(10n-36,9n-21). For 5<=n<15 the unique family is the five-vertex wheel H13 (graph6 D]{; a 4-cycle and universal center), with a pendant path of length n-5 attached at any rim vertex. For n>15 the unique family is H12 and T joined by a path of length n-7, rooted at H12's degree-two vertex. At n=15 these two types tie and are the only minimizers.
* d=14: admissible exactly n>=6. At n=6 the unique minimum is the triangular prism (graph6 ELv_), N=51. At n=7 the unique minimum is H13 with T attached at one rim vertex by identification (graph6 F]}CG), N=77. For every n>=8 the minimum is P(n)+8n-6, unique two copies of K4 joined by a path of length n-7.

These are global, all-order results and exact equality classifications, not just eventual onsets.

## 2. Stronger surplus from the block tree

Use the cut relocation and pendant concentration results: any minimum has at most one leaf, and every cut vertex separates exactly two components. Consequently its block adjacency graph (including each bridge edge as a two-vertex block) is a tree: adjacent blocks share a cut vertex, and every cut belongs to precisely two blocks. Distinct attachments of a block are distinct vertices. After suppressing bridge paths, the cyclic blocks form a tree; any bridge node lies along an edge of this cyclic-block tree or on a pendant path at a cyclic node. There is no noncyclic branching.

For a cyclic block B put t_B=|B|-1 and b_B=min_v(h_v(B)-|B|), where h_v counts connected induced sets containing v. For a bridge block take t=1,b=0. Write w=t+b. For any distinct u,v in a cyclic block, let h_{u,v} count sets containing both. Then h_{u,v}>=t: choose a cycle of length g through u,v (2-connectivity). Its two arcs have positive lengths a,b with a+b=g>=3. Count all sets containing one full arc and a prefix/suffix of the other arc, not covering that other arc completely, plus the full cycle. These are binom(a,2)+binom(b,2)+1>=g-1 different connected sets. Starting from the full cycle, successively adjoin each remaining vertex of B along a connected extension; this adds |B|-g distinct sets. For a bridge the two-vertex set gives h_{u,v}=1=t. Also N(B)-|B|>=binom(|B|,2)+b_B, by the earlier rooted and block surplus bound.

For each pair of distinct blocks A,B count connected sets whose support (the blocks meeting the set in at least two vertices) is exactly the block-tree path from A to B. The endpoint blocks each contribute a rooted set containing their inward attachment and at least one other vertex (at least w_A and w_B choices). Each intermediate block contributes a connected set containing both route attachments (at least t_C choices). Choices are independent: the resulting union is connected, and its intersection with each route block recovers the chosen set. No other block meets the union twice, since the block adjacency graph is a tree. Different unordered endpoint pairs give disjoint supports. Single-block sets of size>=2 and all n singleton sets are disjoint from these. Thus

    N(G) >= n + sum_B (binom(|B|,2)+b_B)
               + sum_{A<B} w_A w_B prod_{C interior to path(A,B)} t_C.

The equality n=1+sum t_B gives
P(n)=n+sum_B binom(|B|,2)+sum_{A<B} t_A t_B.
Subtract to obtain

    E(G) >= sum_B b_B
         + sum_{A<B} [w_A w_B prod_{C interior to path(A,B)} t_C - t_A t_B].     (1)

This general block-path bound strictly strengthens the earlier pair-product bound whenever there are substantial intermediate blocks. It counts only path supports; connected sets with branched support are not required.

Let T be the cyclic-block adjacency tree, and let n_c=1+sum_{cyclic}t_i. Put

    F(T;t,b)=sum_i b_i
       +sum_{i<j} [(t_i+b_i)(t_j+b_j) prod_{k interior to path_T(i,j)}t_k - t_i t_j].

For a possible location x of a bridge node, either inserted on an edge of T or attached as a pendant at a vertex of T, define

    L_x=sum_i [(t_i+b_i) prod_{k cyclic interior to path(x,i)}t_k - t_i].

The path here is in T with x as a new bridge vertex (subdivide the edge or append a leaf). Products over empty sets are one. There are exactly |V(T)|+|E(T)| such sites. Let L=min_x L_x. Each actual bridge block gives its own contribution of at least L from pairs with cyclic blocks. Pairs of two bridge blocks have nonnegative excess contribution. There are n-n_c bridge edges by the block order identity. Therefore

    E(G) >= F(T;t,b)+(n-n_c)L(T;t,b).                                      (2)

This holds regardless of bridge lengths, and we may use all abstract trees T even when some attachment degrees are impossible. In particular no giant global-rank kernel census is required.

## 3. Monotonicity and small block profiles

The triangular rank-cycle bound and binary cycle-space upper bound show that a cyclic block with at most fourteen cycles has count in {1,3,6,7,10,11,12,13,14}. For each of the counts used in multi-block partitions we use a lower size t0 and a linear lower bound

    t>=t0, b>=b0+delta(t-t0).

The data are:

    cycles   t0   b0   delta
       1      2    1     2
       3      3    3     3
       6      4    7     3
       7      3    4     2
      10      5   14     4
      11      5   15     4
      12      4    8     4
      13      4   10     4

The first four profiles follow from the previous rooted and quadratic surplus bounds and the seven-cycle classification. For 10..13 the cyclic rank is four. Enumerate the 852 degree-sorted loopless multiplicity matrices described in the d=10 proof, retain biconnected support and the required cycle count, and expand each minimal simple kernel by all compositions of the small extra order across segments. Exact isomorphism removes duplicate simple graphs; WL hashes are used only for bucketing. The quadratic bound b>=binom(t,2) takes over as soon as it exceeds the linear profile and its increment is at least delta. Direct connected subset counts give:

    cycles  order : (distinct types, minimum b)
    10      6:(4,14), 7:(17,23), 8:(61,35); quadratic from 9
    11      6:(1,15), 7:(3,25), 8:(11,36); quadratic from 9
    12      5:(1,8), 6:(5,15), 7:(19,23); quadratic from 8
    13      5:(1,10), 6:(2,17), 7:(8,29), 8:(20,42); quadratic from 9

This proves the affine lower profiles for all orders, not only the checked orders.

For (2), F and L are nondecreasing in each b_i, so use the affine profiles in their place. Increasing t_i by one (and its affine b_i by delta_i) increases F by at least

    delta_i(1+sum_{j!=i}(t_j+b_j)) + sum_{j!=i} b_j.                        (3)

Indeed the summand b_i increases by delta_i. Each pair involving endpoint i increases by at least (1+delta_i)(t_j+b_j)-t_j; pairs for which i is internal only increase. Each L_x is nondecreasing under these increments (including its endpoint subtraction, dominated by the increment of w_i), hence so is their minimum. To compare with target s n+c, it suffices to check at minimal t and then ensure (3)>=s; to exclude every graph with at least one enlarged block, the first increment must make F-s n_c-c strictly positive.

For the earlier pair bound (valid for every connected graph) one may instead substitute lower profiles at fixed n: replacing (t0,b0) by (t,b) increases the one-block and pair terms containing it by

    (n-t+sum_{j!=i}b_j)(b-b0)-(t-t0)b0 >= (4 delta-b0)(t-t0)>=0,

since at least one other cyclic block exists (n-t>=3, other b>=1). At natural order n_c, the simpler pair bound equals F with all interior products set to one. Its increment also satisfies (3). For multi-block cases with target slope <=9 and delta>=2, (3)>=9; this makes all enlarged-block exclusions below monotone in t.

## 4. Analytic reductions and abstract tree certificate

For d=12,13,14 the pair bound alone at the lower profiles excludes every multi-block partition except those shown. The driver enumerates all unordered partitions using the allowed cycle counts, evaluates a=sum b, c0=-sum t b+sum pairs b_i b_j, and checks a>=target slope and a n_c+c0>target excess at n_c. Results:

    d    target excess   excluded partitions   least strict gap     remaining
    12   8n-27                   13                     29          12
    13   9n-21                   16                     25          12+1, 13
    14   8n-6                    18                      5          13+1, 7+7, 14

Every excluded partition has natural order at least that of a feasible comparator. For d14 the comparator is feasible from n7, and all excluded partitions have order>=9. For d13 it is feasible from n7 and all excluded partitions have order>=8. Within 12+1, enlarging the twelve-cycle block gives lower pairs (5,12),(2,1); enlarging the triangle gives (4,8),(3,3). Within 13+1 use (5,14),(2,1) or (4,10),(3,3); within 7+7 use (4,6),(3,4). The pair inequalities are strict at these natural orders and slopes >= the corresponding target. Formula (3) and slope monotonicity extend the exclusion to arbitrary sizes. Hence d13 12+1 only needs H12 and T, and d14 13+1 and 7+7 need only H13,T and K,K respectively.

For d=11 use (2), which depends on an abstract tree only, not attachment marks or block interiors. Enumerate each unordered multi-block partition p of eleven, all unlabeled trees on q=length(p) vertices, and all distinct permutations of p on the vertices. Use NetworkX nonisomorphic_trees (a generator of all unlabelled free trees) and the simple multiset recursion in the driver. This is a harmless superset of every cyclic-block adjacency tree even if a small block cannot accommodate its assigned degree. The table gives the number of tree/label assignments, smallest baseline F-s n_c-c, and smallest L, where (s,c)=(14,-14) except (10,1), compared to (15,-64):

    partition       assignments   min gap  min L
    1^11                 235        383      38
    3+1^8                423        296      32
    3^2+1^5              231        218      29
    6+1^5                 36        177      24
    7+1^4                 15         34      17
    3^3+1^2               30        149      26
    6+3+1^2               24        108      21
    7+3+1                  6         -8      14
    10+1                   2          6      15

All 1,002 assignments satisfy L>=s, and all increments (3) are at least s. For 7+3+1 every possible first increment is at least 24, so its initial gap >=-8 becomes strictly positive after subtracting the target increment 14. Consequently only K,D,T of minimal orders survive in that partition. For 10+1 the bound strictly exceeds 15n-64, a feasible comparator from n6, so is excluded. Thus for d11 only the single eleven-cycle block and the K,D,T chain require explicit template computation.

## 5. Exact finite lower envelopes

Use the chain and pair template drivers from d9,d10, now with the block list above. At most one leaf and no cut with three components; between blocks there is either identification or a bridge path; distinct attachment marks and optional leaf at an unused vertex. With three cyclic blocks the cyclic tree is a path. By strict bridge concentration only one maximal bridge segment need have positive interior length. The exact bridge formula gives p0+a(n-n0) for extending a marked bridge, a the sum of the two rooted surpluses. Enumerate all compressed bases and every marked bridge using direct integer subset counts, then retain equality rows and quotient by exact (marked or unmarked) isomorphism.

    d, blocks      bases   compared line   min gap   min slope    raw equalities
    11 K,D,T        512       14n-14          0          14              8
    13 H12,T        210        9n-21          0           9              6
    14 K,K          224        8n-6           0           8             32

The d11 rows at n=9 are H^aGOSJ and H~AKWOH; at n=10 the two extendible rows are I^aGOCB?w (mark 4,6) and I~_?W[C@G (mark 0,4). They give the two path families in the theorem. For d13 H12,T the rows are F~KGW at n7, G~KGGK at n8 with bridge mark 4,5. For d14 K,K they are F~aKW at n7, G~_GW[ at n8 with bridge mark 0,4. The d14 H13,T 210 bases have unique minimum p=49 at n7, graph6 F]}CG. All its bases at n>=8 and every extended bridge line from n>=8 strictly exceed 8n-6. At n7 the K,K value is p=50, so H13,T wins.

For single cyclic block counts 11..14, the rank-four kernel enumeration of Section 3, with optional leaf markings as in the d10 proof, gives:

    d  unmarked kernels  total kernels  least order  compared line / exception
    11        4                20            6          15n-64
    12        3                24            5           8n-27
    13        1                 5            5          10n-36
    14        1                 4            6          p=30 at n6

For d11,12,13 compare each base excess p0 and each first subdivision difference L_e to its indicated line and slope. The nonnegative binomial-basis polynomial lower-line certificate implies every expansion is above the line; all equalities require equality at the base and slope in every extended direction. The unique extendible direction in each equality class is a pendant bridge, so the exact bridge formula attains the entire line. Equality bases and marked extensions are respectively:

    d    smallest base    marked extension base (edge)
    11   E}h_ (6)         F}Eb? (7; 3,4)
    12   D~K  (5)         E~KG  (6; 4,5)
    13   D]{  (5)         E]}?  (6; 0,5)

For d14 there is a unique p=30 base ELv_ at n6. All lines for n7 exceed 49 and for n>=8 exceed 8n-6; the driver checks at the appropriate first order and slope>8. Thus the triangular prism wins only at n6.

Comparing the exact lines completes the theorem. For d11, 15n-64 and 14n-14 meet at n=50; for d13, 10n-36 and 9n-21 meet at n=15. The single-block families realize every order from the smallest admissible order, and the other families are feasible before their transitions. Smaller orders are impossible: the partition minimum orders and smallest single-block kernel orders give the lower limits. No omitted partition or subdivision ties, because exclusions are strict and all surviving equality bases and directions are explicitly listed.

## 6. Reproduction

Run Python 3 with NetworkX:

    python sims/fixed_cycle_eleven_fourteen_agent46.py

It imports the earlier nine- and ten-cycle drivers in the same directory. The profile census, 47 analytic partition exclusions, 1,002 abstract tree assignments, 1,156 explicit chain/pair bases, and 53 single-block marked/unmarked kernels all PASS locally. The kernel enumeration and connected counts are exact integer operations; all hash bucketing is followed by exact graph isomorphism. The use of all finite abstract trees and the analytic all-order monotonicity and subdivision arguments distinguish this from a bounded-order empirical check. Independent review and scoped priority pending. No new original count.
