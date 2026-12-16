# All distance-transitive graphs of valency at most eight are tame

Agent 14, 2026-12-08. Author-level partial answer to Mijailovic–Petrache Question 9.2, [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1), not a resolution of the universal question. The source proves valency at most three; [A61](zero-middle-quartic-agent61.md) extends to four. We prove through eight, using the established small-valency classification, a new all-valency geodesic-transitivity criterion, and one small exact exceptional calculation. Strong tameness is not asserted in general.

## 1. Geodesic transitivity removes the entire plus-layer difficulty

Write k for valency, D=d(x,y)>0, and a_D,b_D,c_D for the intersection numbers of a finite connected distance-regular graph. On N(x), denote the vertices at distances D−1,D,D+1 from y by G_L,M_L,P_L, and define the corresponding right layers in N(y). In the source Definition 5.1, the three witness graphs are (i) distance D−1 on M_L × M_R, (ii) distance D on P_L × P_R, and (iii) distance D+1 on the remaining plus vertices after deleting **all** endpoints of edges of (ii). The source removes isolated vertices in each witness graph before asking for a perfect matching. This is the definition used below. Distance transitivity guarantees an automorphism exchanging x and y, so each trimmed layer has equal side sizes.

**Lemma 1 (plus-orbit criterion).** If the ordered-pair stabilizer acts transitively on P_L and on P_R (whenever nonempty), then both plus witness graphs have perfect matchings after removing isolates. In particular every (D+1)-geodesic-transitive graph has this property for every pair at distance D with b_D>0.

Proof. Each witness relation is invariant under the ordered-pair stabilizer. The first plus graph is regular on each side, with the same degree on both sides by equal size b_D and edge counting. If the degree is positive, Hall follows from regularity, and the residual plus graph is empty. If the degree is zero, every plus vertex remains, and the distance-(D+1) graph is regular by the identical argument. Positive degree again gives Hall, while degree zero gives the empty matching. The b_D=0 case is vacuous. For the claimed sufficient hypothesis, fix one geodesic y=v_0,...,v_D=x. For u,u' in P_L, the sequences v_0,...,v_D,u and v_0,...,v_D,u' are geodesics of length D+1. A geodesic-transitive automorphism carrying one sequence to the other fixes both endpoints x,y of the original path and sends u to u'. Reverse the path for P_R. QED.

Thus in a geodesic-transitive graph only the middle witness graph needs investigation. The lemma does not claim strong tameness: there may be mixed witnesses when the first plus graph is empty.

## 2. Middle criteria

The following three elementary sufficient conditions can be used at any distance in a distance-transitive graph:
- a_D<=2: a balanced bipartite graph on at most two vertices per side, after removing isolates, has a perfect matching. Indeed Hall for singleton and full-side subsets follows from absence of isolates.
- c_D=1: for any left middle vertex u, its distance to y is D; among the neighbors of y there are exactly c_D at distance D−1. Thus the middle witness graph has degree at most one on both sides and its nonisolated edges are disjoint.
- a_(D−1)=0 (set a_0=0): no right geodesic vertex w can be at distance D−1 from a left middle u, since then x and u are adjacent vertices at the same distance D−1 from w. This would give a_(D−1)>0; for D=1 the two vertices would both equal w. A right plus vertex is ruled out by the triangle inequality through x. Hence the full middle witness graph is c_D-regular. Hall follows. These are also consistent with A61's more general zero-middle theorem.

One additional useful criterion at D=2 is
    2(c_2−a_1) >= a_2.
In fact G_R consists of common neighbors of x,y, each adjacent to x. At most a_1 of them are adjacent to a given u in M_L, since u~x. Right plus vertices cannot be adjacent to u. Consequently each left middle vertex has at least c_2−a_1 neighbors in M_R at distance one, and symmetrically on the right. When a_2>0 the inequality gives minimum degree at least half the common side size. For a subset U of a side of size <=a_2/2 its nonempty neighborhood has size >=a_2/2; if |U|>a_2/2 every opposite vertex must have a neighbor in U. This proves Hall.

We also use the existing all-pair strong-tameness theorem for regular near polygons ([A9](near-polygon-agent9.md), accepted independently). Here is a parameter-only sufficient test for applying it. If c_2=1 and a_i=a_1 c_i for every i>=1, the graph is a regular near polygon. Indeed the graph induced on N(x) is a disjoint union of cliques: an induced path u-v-w in N(x) with u not adjacent to w would give two common neighbors x,v to a distance-two pair. Each clique has a_1+1 vertices, so maximal cliques are uniform lines of size a_1+2 and partition edges. Fix an arbitrary vertex z. Induct on the minimum distance r from z to a line. At r=0 uniqueness is immediate. Suppose every line with minimum distance <r has a unique closest vertex. For x at distance r from z, each of its c_r closer neighbors lies on a line of minimum r−1; those lines are distinct, and each contributes exactly a_1 same-distance neighbors to x. This exhausts the a_r=a_1 c_r same-distance neighbors. A line of minimum r containing two closest vertices x,x' would provide an extra same-distance neighbor on a different line, impossible. This proves the unique nearest-point axiom and validates application of A9's theorem. For complete graphs no c_2 is needed.

## 3. Classical families used in the classification

A61 proves strong tameness in all bipartite and almost-bipartite distance-regular graphs. The complete bipartite and crown graphs, hypercubes, even folded cubes, doubled odd/Grassmann/Hoffman–Singleton graphs, projective/incidence and affine-plane incidence graphs in the list are bipartite. Odd folded cubes and odd graphs are almost-bipartite (a_i=0 off the terminal sphere, as seen directly from their intersection arrays). Hamming graphs are regular near polygons: lines vary a single coordinate, and the closest point to any word is uniquely determined by that coordinate. Complete and complete multipartite graphs are also tame directly: at distance one the middle witness matches common vertices to themselves, and the plus witness matches the two equal-sized sets in the endpoint parts by adjacency; at distance two the plus/middle layers are empty. 

Johnson graphs have an explicit middle perfect matching, independently of prior results on Johnson graphs. For endpoints A,B, set C=A∩B, X=A\B, Y=B\A and O the outside of A∪B, and choose a bijection f:X→Y. Distance D=|X|. A left middle neighbor has either form A−a+b with a∈C,b∈Y, or A−a+b with a∈X,b∈O. Send it respectively to B−a+f^(-1)(b) or B−f(a)+b. Both maps are bijections to the corresponding right-middle types; the new pair has intersection size |C|+1 and hence distance D−1. The plus neighbors A−a+b with a∈C,b∈O match B−a+b at distance D. Thus all three witness conditions hold (indeed all plus vertices are covered). This also covers the Johnson rows in the higher-valency tables.

## 4. Exhaustive classified coverage through degree eight

Classification input: Brouwer–Cohen–Neumaier, *Distance-Regular Graphs* (1989), §7.5; Faradžev–Ivanov–Ivanov, *Distance-transitive graphs of valency 5, 6 and 7*, Eur. J. Combin. 7 (1986), 303–319; A.A. Ivanov and A.V. Ivanov, *Distance-transitive graphs of valency k, 8<=k<=13* (1989). Use J.-J. Huang, [arXiv:2506.04670](https://arxiv.org/abs/2506.04670), Tables 3–6, for the explicit list and geodesic-transitivity status. In that notation the common seven rows at each k=5,6,7,8 are K_(k+1), K_(k,k), the crown on 2(k+1), H(k,2), folded k-cube, O_k, and doubled O_k. Section 3 covers all seven. All additional rows are covered below. All rows in these tables are geodesic-transitive except Paley(13), the bipartite G_(22,6), Paley(17), and the bipartite G_(64,8). In particular Lemma 1 settles the plus witnesses of every exceptional geodesic-transitive row. We use only exact tabulated parameters for the middle conditions, not the group-order heuristic.

**Valency five.** Incidence G_(22,5), Delta_(3,4), AG(2,5) and Delta_(4,4) are bipartite. The three remaining graphs G_(12,5) (icosahedron), G_(36,5) (Sylvester), and G_(32,5) (Wells) have arrays respectively
    {5,2,1;1,2,5}, {5,4,2;1,1,4}, {5,4,1,1;1,1,4,5}.
For the first two, a_i<=2 at all nonadjacent pairs (and c_1=1). Wells has only a_2=3 outside this size bound, with c_2=1. Hence all middle witnesses pass.

**Valency six.** K_(4[2]), K_(3[3]), J(5,2), H(2,4), H(3,3), bipartite G_(42,6), G_(22,6), G_(36,6), and Delta_(3,5) are covered by §3. The near-polygon test of §2 applies to G_(52,6) with {6,3,3;1,1,2}, both G_(63,6) with {6,4,4;1,1,3}, and G_(1456,6) with {6,3,3,3,3,3;1,1,1,1,1,2}: each has c_2=1 and a_i=a_1 c_i. G_(15,6)=K(6,2) has a_1=1, c_2=3, a_2=3, so the distance-two density criterion holds. G_(45,6) has array {6,4,2,1;1,1,4,6}; its only a_i>2 is a_2=3, c_2=1. Paley(13) is checked exactly below (also covered by A78's independent family result). Perkel G_(57,6) has {6,5,2;1,1,3}, so only the terminal middle graph is not resolved by the elementary criteria. Its exact matching is given in §5.

**Valency seven.** G_(30,7), AG(2,7), G_(100,7) and doubled Grassmann 2.G_2^5(2) are bipartite. G_(50,7) (Hoffman–Singleton) has c_2=1 and a_1=0. G_(330,7), the doubly truncated Witt graph, has {7,6,4,4;1,1,1,6}, all a_i<=2. G_(990,7) (Ivanov–Ivanov–Faradžev) has {7,6,4,4,4,1,1,1;1,1,1,2,4,4,6,7}; all a_i<=2. Thus middle and plus conditions hold.

**Valency eight.** K_(5[2]), K_(3[4]), J(6,2), H(2,5), H(4,3), and bipartite G_(30,8), Delta_(3,7), G_(32,8), G_(64,8), AG(2,8) are covered by §3. G_(105,8) has {8,4,4;1,1,2} and G_(425,8) has {8,4,4,4;1,1,1,2}; both have c_2=1 and a_i=a_1 c_i. G_(27,8) has {8,6,1;1,3,8}, a_1=1, a_2=4, c_2=3. Thus c_2−a_1=2=a_2/2. Paley(17) is checked exactly below. This accounts for every additional row.

## 5. Exceptional certificates

Perkel's explicit graph is on Z_3 × Z_19, with an edge between (i,j) and (i+1,k) when (k−j)^3=2^(6i) in F_19. This construction and group information are given by [Brouwer](https://aeb.win.tue.nl/graphs/Perkel.html); the uniqueness of its array was proved by Coolsaet–Degraer, [DOI 10.1007/S10623-004-4852-9](https://doi.org/10.1007/S10623-004-4852-9). For x=(0,0), y=(0,2), a terminal pair, the left and right middle vertices in order are
    L=((1,11),(2,2),(2,14)),
    R=((1,3),(1,9),(2,4)).
The distance matrix on L×R is
    3 2 3
    3 3 2
    2 3 3
so the three distance-two witnesses give an explicit matching. The two endpoint distances, radial lists and this matrix can be checked directly by BFS with the modular edge rule. Distance transitivity extends the certificate to all terminal pairs.

As an independent reproducible exact check, [check_low_valency14.py](../sims/check_low_valency14.py) constructs Perkel and both prime Paley graphs, verifies their entire intersection arrays by BFS over every ordered pair, trims isolates and checks the existence of a matching by exhaustive finite permutations at each of the three exact source layers. The tuple (D,number of matched middle vertices per side,matched zero-plus vertices per side,matched residual plus vertices per side) has the following observed counts:
- Perkel: (1,0,0,5):342; (2,3,2,0):1710; (3,3,0,0):1140.
- Paley(13): (1,2,3,0):78; (2,3,0,0):78.
- Paley(17): (1,3,4,0):136; (2,4,0,0):136.

All 3,620 ordered distinct pairs pass, and the graph constructions use only modular arithmetic. No floating point, randomness, heuristic graph identification, or unexplored search branch is used. Run with python3 from any working directory.

## 6. Status and next target

The theorem follows from the classification and the matching criteria/certificates. The degree bound is increased from four to eight; it is not the universal Question 9.2. The geodesic-transitivity criterion applies without a degree restriction and isolates the middle matching as the remaining problem for the extensive GT class. Next: extend the same reduction through all classified valencies <=13, treating the few non-geodesic-transitive exceptions and genuinely unresolved sporadic middle layers. External priority and independent nonauthor review of the new theorem remain pending. No new verified-original count.
