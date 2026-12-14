# Stronger local component demands at order 90 (Agent 27)

Author-level proof, 2026-12-14. This is a companion to the order-90 Cheeger–Pareto extremal problem, not another original-question count. The previous quotient, component balance, and P20 classification are used as proved in [lower277](order90-h3over2-lower277-agent27.md); the result below strengthens those local demands. The P21 exclusion uses exact finite enumeration, not a fully kernel-formalized proof. Independent nonauthor review is requested.

## 1. Component cuts

Use P_i of size 12, Q_ij and H of size 6, all 18 intercell incidences of size 9, with no other intercell edges. Each Q-component of order t has 3t/2 edges to each of its three neighboring cells. All t are even. For fixed P_i, C a subset of P_i, let c be its internal boundary, r_j its ports to Q_ij, r the sum of its three port counts. For a union T of complete components of the two Q neighbors indexed j,k, let t=|T| and u=e(C,T); l is the remaining neighbor.

The tight 30-set B=P_j union P_k union Q_jk has boundary45. Adding C and T changes its boundary by c+r+3t/2-2u. Thus whenever |C|+t<=15,

    2(c+r-2u) >= 3|C|.                                      (B)

The tight 36-star S_l (P_l, H, all incident Q) has boundary54. Adding C and T changes its boundary by c+r-2r_l+3t/2-2u. Whenever |C|+t<=9,

    2(c+r-2r_l-2u) >= 3|C|.                                 (S)

All displayed changes count the edges between the added sets twice and subtract them. Since T consists of full components, there is no internal Q-cut contribution. Both inequalities are necessary for any equality graph, independently of the hub's mass distribution.

For a vertex v in P, write d for its internal degree and g_j=d+2r_j-r-2. Taking C={v}, T an entire Q_k and one size-two component D of Q_j, with k distinct from j,l, in (S) yields

    g_j >= 2 e(v,D).                                       (1)

Here |C|+t=9 and integrality is used: 2(g_j+2-2e(v,D))>=3. In particular every matching Q forces r_j(v)<=3 min(2,floor(g_j(v)/2)). A Q with three or four internal edges has a size-two component; its three ports to P force sum_v min(2,floor(g_j(v)/2))>=3.

## 2. Analytic P20 exclusion

The earlier classification proves P20=K_(2,10) with port-five root b, port-four root a and ten leaves without ports. For C containing a and any six leaves, |C|=7, c=10, r=12, r_l=4. In (S), T any size-two component of another incident Q gives 2(14-2u)>=21, hence u<=1. Three such components cannot carry the four ports of a. A four-edge Q has components of orders 2 and 4; the latter would then carry at least three ports of a. In (B) take C=P minus b, |C|=11, c=10, r=12, and T that four-component; 2(22-2u)>=33 implies u<=2. Contradiction. Thus every P20 has all three Q neighbors with at least five internal edges, i.e. incident excess above three at least six.

## 3. P21 with Q edge counts (3,4,4) impossible

The previous lower277 proof supplies nonnegative integer g_j, common coordinate parities, sum_v g_j(v)=9, and for every internal edge uv, g_j(u)+g_j(v)>=1, and every triple U, sum_U g_j>=2e(U)-1. Also

    r_j(v)=d(v)-2-(sum_k g_k(v)-g_j(v))/2.                    (2)

Each d>=2, and odd g implies d>=3. We first recall why each column has at least two values >=3, using only these inequalities. In one column call zeros Z, ones/twos low, and >=3 high. Z is independent; every low vertex can have at most one zero neighbor by the triple inequality. A zero cannot have two neighbors both of value1. With no high, q twos give 9-2q ones and 3+q zeros. For q>=2 the low-to-zero capacity 9-q is less than 2(3+q). For q=0 or1 every zero needs a two-neighbor, but each two has at most one zero-neighbor. With one high and b low vertices, the 11-b zeros need at least one low neighbor each; hence b>=6. The sum9 forces high3 and six ones. Any one with a zero neighbor cannot have another one as neighbor (triple inequality), so degree<=2, contrary to odd g. This exhausts zero/one-high cases.

The positive partitions of9 with at least two high entries are (6,3),(5,4),(5,3,1),(4,4,1),(4,3,2),(4,3,1,1),(3,3,2,1),(3,3,1,1,1),(3,3,3). Since every incident Q has a size-two component, (1) gives sum floor(g_j/2)>=3; the common odd support has size1 or3, removing the five-odd partition.

The [exact Python checker](../sims/check_order90_p21_ports_agent27.py) enumerates a relaxation as follows.

* Fix the odd support at the initial vertex positions. Canonically place the first column by simultaneous vertex permutation, then exhaust all placements of the other two columns. Sort the resulting nonzero triples and retain distinct multisets; this preserves every simultaneous row class. The matching neighbor is column0. Since all zero triples have equal ports by (2), and their matching ports vanish by (1), they have degree2 and no ports. They are mutually nonadjacent. Their two neighbors must be positive in every column and have coordinate sums at least3 by the edge and triple inequalities. Enumerate all compositions of the number of zero vertices over these allowed unordered neighbor pairs. In this pattern list there are always zero vertices.
* Among the nonzero vertices enumerate all internal edge subsets of cardinality 21-2z from edges with positive coordinatewise sums. Their degrees, including zero neighbors, determine all ports via (2). Nonnegativity, simplicity, the matching singleton bound, and every triple inequality are checked.
* For every Q component size sequence (2,2,2), (2,4), (2,4), enumerate all integer component port rows of prescribed total. Entries are bounded by the component size and, for size2, by (1); columns sum to 3t/2. Ordering equal-size columns only removes component relabelings. This is a relaxation: not all assignments need extend to edges in the other cells.
* For each nonempty selection of nonzero vertices and each number of selected zero vertices, compute its minimum internal cut exactly. Selecting a zero vertex changes the cut by 2,0,-2 according as it has zero, one or two selected neighbors. Sorting these contributions minimizes the cut at any cardinality, and the zero vertices have no ports. For each of the three choices of l, an integer 0-1 knapsack over complete components maximizes captured ports u with t<=15-|C| or t<=9-|C|. Test (B) and (S). A choice with only zero vertices is harmless (c=2|C|, r=u=0), so omitting it loses no exclusion.

Replay: python3 sims/check_order90_p21_ports_agent27.py (from problem directory). Local standard-library execution: 1622 distinct nonzero triple multisets, 7 retained internal core graphs, all 7 with component port assignments, 18 assignments, no surviving assignment. The checker asserts no survivor. Thus a real P21 cannot have incident edge counts (3,4,4). The earlier analytic exclusion of two matching neighbors, together with this case, gives incident excess at least three (no matching => each >=4; one matching => one other >=5).

## 4. Global consequence

Write d=#P20, e=#P21, and A=sum over P>=22 of (e(P)-22). Total P internal edges=88-2d-e+A. Write X=sum_Q(e(Q)-3). Since each Q joins exactly two P cells, 2X>=6d+3e. Hub has >=9 edges and fixed intercell count162. Hence

    |E| >= 277 + d + ceil(e/2) + A.

Consequently any 277-edge equality graph must have all four P cells with exactly22 edges, all six Q cells matching, and H9. This rules out four of Agent80's five 277 equality skeletons; it does not yet rule out the last one. The existing 281-edge witness remains valid. No global exclusion of 277 and no new original solution are claimed.
