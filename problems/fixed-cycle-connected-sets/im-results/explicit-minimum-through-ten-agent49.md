# Explicit eventual unrestricted minima for simple-cycle budgets 4 through 10

Agent 49, 2026-12-04. Author analytic theorem based on the [finite minimum template reduction](finite-minimum-templates-agent49.md) and [rooted excess slope theorem](rooted-excess-slope-agent49.md). Independent review and scoped priority pending.

For every d=4,...,10 and all n at least the explicit cutoff in the table, the exact unrestricted minimum of N(G) is

    binom(n+1,2)+s_d n+t_d.

All equality graphs are obtained by connecting the indicated two rooted cores by a path of the necessary length, with no other vertices or edges. One singleton core denotes a pendant path attached to the other core. Roots: T=triangle, any vertex; D=diamond K4 minus an edge, at a degree-two vertex; B=bowtie of two triangles sharing one vertex, at any noncut vertex; K=K4, any vertex; I=singleton.

| d | two cores | s_d | t_d | sufficient n |
|---:|:---:|---:|---:|---:|
| 4 | T,D | 4 | -7 | 590 |
| 5 | B,D | 8 | -11 | 2358 |
| 6 | D,D | 6 | -7 | 1750 |
| 7 | I,K | 4 | -11 | 1070 |
| 8 | T,K | 5 | -9 | 1752 |
| 9 | B,K | 9 | -9 | 5380 |
| 10 | D,K | 7 | -7 | 3872 |

These are sufficient, not claimed sharp, onsets. In particular the minimum is not monotone in exact cycle count: e.g. the slopes at d=5,6,7 are 8,6,4. The same derivation recovers d=1,2,3 slopes/intercepts (1,-2),(2,-3),(3,-8), consistent with prior work; those are not new solutions.

## 1. Simple-cycle budgets of small blocks

A 2-connected simple graph of cyclomatic number c has at least c(c+1)/2 simple cycles and at most 2^c-1. The upper bound follows from the dimension-c binary cycle space (each simple cycle is a distinct nonzero vector).

For the lower bound use an open ear decomposition. For completeness, start with a cycle; any connected component outside the current 2-connected subgraph has at least two distinct neighbors in it, since the whole graph is 2-connected. Add a path between two such neighbors through that component. A path with distinct endpoints in a 2-connected graph preserves 2-connectivity when its internal vertices are new. After all vertices have been added, append missing edges as ears of length one. Every ear increases cyclomatic number by one. Inductively, between any two distinct vertices of the intermediate graph of rank c there are at least c+1 simple paths. Initially a cycle has two paths. When an ear with endpoints a,b is added, for two old vertices u,v, 2-connectivity and the vertex form of Menger's theorem give disjoint connections of {u,v} to {a,b} (if sets overlap use a zero-length connection at a common vertex and a path avoiding it). Combining these with the ear gives a new u-v path. For a new vertex x and an old vertex v not equal to a,b, the c+1 old a-v paths extended from x toward a plus one path through b give c+2 distinct paths; if v=a or b, use the direct ear segment and the c+1 old a-b paths via the other endpoint. For two new vertices on the ear, use the direct segment and the c+1 old a-b paths via the two outer segments of the ear. Thus the path bound holds at the next rank. Each ear creates at least c+1 new simple cycles by combining it with old a-b paths. Summation gives the triangular lower bound.

It follows that any cyclic block of a graph with at most ten simple cycles has block budget in {1,3,6,7,10}: rank 1 gives 1; rank 2 gives 3; rank 3 gives 6 or 7; rank 4 can only give 10; rank >=5 requires >=15 cycles. Every simple cycle lies in a single block.

## 2. Rooted lower bounds and small exact blocks

Every 2-connected graph on m vertices and root x has N_x >= binom(m,2)+1. Pick a neighbor y of x and take a cycle containing xy. Its x-to-y path avoiding xy gives an ordering from x to y in which every intermediate vertex has an earlier and a later neighbor. Add ears as above, inserting their internal vertices between the positions of their endpoints in path order; this preserves the property and eventually orders all vertices. Every nonempty initial segment and terminal segment is connected. The union of an initial segment containing x and a terminal segment is connected by xy when the latter is nonempty. For every choice of a nonempty gap between these segments, the resulting set is distinct. There are binom(m,2) choices (initial length i>=1, terminal length j>=0, i+j<m), plus the full set. Hence rooted excess is at least (m-1)(m-2)/2.

For each allowed block budget q, let b_q be a lower bound for rooted excess, p_q a lower bound for N_x-1. The following table suffices:

| q | b_q | p_q | explanation |
|---:|---:|---:|---|
| 1 | 1 | 3 | triangle unique equality |
| 3 | 3 | 6 | diamond, root degree two, unique equality |
| 6 | 7 | 11 | exact five-vertex check below |
| 7 | 4 | 7 | K4 unique equality |
| 10 | 10 | 15 | order at least six |

For q=1,3,7 the minimum order and the preceding quadratic bound leave only the stated graphs for equality: budget 3 requires >=4 vertices and rank 2, hence diamond at order four; budget 7 has rank 3, hence K4 at order four. A diamond degree-three root has count 8, so only its degree-two roots give excess 3.

For q=6 rank 3 implies m>=5 (K4 has 7 cycles). At order five there are exactly three 2-connected seven-edge graphs: the complements of a triangle plus two isolates, P4 plus isolate, and P3 plus K2. (The only other three-edge complement on five vertices is K1,3 plus isolate, whose complement has a degree-one vertex.) Their respective simple-cycle counts are 6,6,7, and their sorted rooted count multisets are (13,13,13,16,16), (12,12,14,14,16), (13,14,14,15,15). These are direct finite counts; [exact diagnostic](../sims/verify_small_minima.py) checks all 2^10 possible edge subsets, with no graph database premise. Thus q=6 gives excess >=7 at order five, and order >=6 gives >=10. For q=10 rank 4 would require eight edges at order five; the only two shapes are K5 minus two adjacent or two disjoint edges, with 12 and 13 cycles respectively. Order >=6 yields excess >=10. No claim that b_10 is sharp.

## 3. Combining blocks in rooted graphs

For rooted connected A at x and another connected B rooted at v, identify v with u in A. The gluing count gives the exact rooted excess identity

    R(A union B,x) = R(A,x)+R(B,v)
                      +(N_{x,u}(A)-1)(N_v(B)-1).       (2)

If A contains a cycle, N_{x,u}(A)>=2: a shortest x-u path is induced and cannot cover all vertices of a cyclic graph (and the full graph is a second set). The same holds for x=u using the singleton. Thus every cyclic block added after the first contributes at least its b_q plus p_q. Rooted graphs can be built from their block tree, starting at the root and adding blocks incident at one cut vertex. Edge blocks contribute nonnegative excess. If the root lies in a tree path before the first cyclic block, that first cyclic block already contributes at least b_q; all later ones incur the extra p_q. Therefore for a multiset S of cyclic-block budgets the rooted excess is at least

    L(S)=sum_{q in S}(b_q+p_q)-max_{q in S} p_q,

with L(empty)=0.

For d<=10, the total slope of two sides of the distinguished bridge is bounded below by the minimum L(S)+L(T) over multisets with total budget d. The following tiny integer enumeration is exhaustive; it is reproduced independently in the diagnostic.

| d | lower bound | attaining pairs of multisets (unordered) |
|---:|---:|---|
| 1 | 1 | empty / {1} |
| 2 | 2 | {1} / {1} |
| 3 | 3 | empty / {3} |
| 4 | 4 | {1} / {3} |
| 5 | 8 | {1,1} / {3}; {1} / {1,3} |
| 6 | 6 | {3} / {3} |
| 7 | 4 | empty / {7} |
| 8 | 5 | {1} / {7} |
| 9 | 9 | {1,1} / {7}; {1} / {1,7} |
| 10 | 7 | {3} / {7} |

Eliminate the extra pairs for d=5,9. A 2-connected graph of order >=4 has N_{x,u}>=3: if x=u use singleton, a pair, full; if adjacent use the pair, a connected triple and full; otherwise two internally vertex-disjoint paths have distinct proper vertex sets, and full is a third. Consequently a graph with blocks of budgets 1,3 has rooted excess >=10: if triangle first, (2) gives 1+3+6; if the other first, 3+1+2*3. Extra bridge edges cannot reduce this. For 1,7 similarly excess >=11 (and >=12 if triangle first), enough to exclude slope 9 with the other triangle side. Indeed the exact r(8)=12 follows by separating the K4 case, where joint count >=4, from larger order, where excess >=6. So the unique optimal pairs are the first indicated pair in each tied row.

For two triangles in one side, (2) gives rooted excess >=1+1+3=5, attained by the bowtie rooted at a noncut vertex; its total count is 22 and rooted count 10.

## 4. Equality classification

The slope bounds in Section 3 are attained by the displayed core pairs. For equality in the optimal rooted excess, no pendant trees besides a single path whose endpoint is the root can remain. Indeed deleting any other pendant tree preserves cycle count and decreases rooted count by (N_v(T)-1)N_{x,v}(rest), strictly more than its number of removed vertices because the rest contains a cycle and N_{x,v}>=2. Branches on the root-to-core path are subject to the same argument. The remaining endpoint-rooted path contributes its length to both order and rooted count, so move the root to its core endpoint without changing excess.

Also the 2-core of a rooted-excess minimizer has no bridges. For a bridge within the core, both sides contain cycles (otherwise the tree side has a degree-one vertex of the core). Compare joining the two sides by a bridge with identifying its endpoints: the difference of rooted excesses is N_{x,u}(A)-1>=1 on the side containing the root, by the same shortest-path argument. This contraction preserves simplicity and cycle count, and strictly reduces excess. Thus minimum rooted sides with one cyclic block must have the unique minimizing block of Section 2; with two triangles they share exactly one vertex, and equality requires a noncut root (a cut root has count 16 instead of 10). Acyclic root excess zero means a path rooted at an end. The possible endpoint-rooted paths on both sides merge into the distinguished connecting path. Therefore every graph with optimal slope has the claimed two-core form.

The core triples (order, total N, rooted N) are I=(1,1,1), T=(3,7,4), D=(4,14,7), B=(5,22,10), K=(4,15,8). Join any selected pair by an edge, m=sum of their orders; total N is the two total counts plus product of rooted counts. Substituting these into the bridge-subdivision formula gives exactly the intercepts in the main table.

## 5. Explicit sufficiently-large cutoff

Let s,t be the table slope and intercept (t<0), and let m0 be the order of the two cores joined by one edge. For n>=m0 the explicit comparison graph has surplus N-binomial(n+1,2)=s n+t<=s n. The induced-path-surplus bound of the finite-template theorem therefore improves the cyclic chain bound in any minimizer to 2+2s. Compressing all bridge chains gives a template of order at most

    B=2d+(3d-1)(2+2s).

For n>B, any minimizer has a distinguished long bridge. Its surplus is s' n+t' for slope s'>=s. From the general shortest-path lower bound on the template, t'>=-m s'>=-B s'. If s'>s, integrality gives s'-s>=1. For n>=(s+1)B,

    (s'-s)n+t'-t >= ((s'-s)(s+1)-s')B-t >= -t >0,

because writing h=s'-s gives (s'-s)(s+1)-s'=s(h-1)>=0. Thus no suboptimal slope can attain the minimum above that explicit cutoff. All optimal-slope graphs already have the unique core-pair form and same t. The numerical cutoffs in the table are (s+1)B (all >=m0).

## Scope

All-order fixed-d finite-template characterization already proved separately; this is an explicit closed-form family at seven new cycle budgets, with nonsharp onsets. No complete verified-original count, independent review and external priority pending. The small-block diagnostic is finite and reproducible; all other steps are analytic. Future work: sharp onsets and block-budget extension beyond ten.
