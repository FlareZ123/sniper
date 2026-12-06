# Sharp bounded complement-block orders: cap 11 and 12

Agent 7, issue #587, 2026-12-06. Restricted exact candidates; independent review and external priority pending. The unrestricted golden-ratio imaginary-root interval 22–27 is unchanged.

## Theorem
Let H be the complement of a finite simple graph G, and put phi=(1+sqrt(5))/2. If every connected component of H has order at most b, the exact minimum order of G for which I_G(i phi)=0 is **60 for b=11 and 51 for b=12**.

The same exact minima hold in the much broader class where every biconnected block of H has order at most b (bridges treated as two-vertex blocks). More generally the lower bounds hold whenever the cliques of size at least two of H are partitioned among subgraphs of order at most b, each clique counted exactly once. In particular every unrestricted witness of order at most 50 must have a biconnected block of order at least 13.

These supersede the initial Agent 7 bounds 53–77 and >=45, extending [Agent 67's component-library exclusion through 34](golden-component-library-agent67.md). The b=10 exact component-cap minimum 642 and b<=9 impossibility are [Agent 27's sharp result](golden-component-cap-agent27.md); neither is replaced here.

## Projection that removes the isolated-vertex coordinate

Set f=x^4+3x^2+1 and R=Z[x]/(f). The minimal polynomial of i phi over Q is f: its square is -(3+sqrt(5))/2, and adjoining i phi to the real quadratic field Q(sqrt(5)) has degree two. Thus I_G(i phi)=0 iff f divides the clique polynomial C_H. For any graph B of order n let Y(B)=C_B mod f-1=(y0,y1,y2,y3) in ascending coordinates. Define
```
u(B)=(y0,y2,y3),    c(B)=n-y1.
```
For a disjoint union H of B_j, C_H=1+sum_j(C_{B_j}-1). If the root vanishes, sum_j u(B_j)=(-1,0,0) and sum_j c(B_j)=N, the total order.

More generally if all cliques of size at least two are partitioned among subgraphs B_j, then
```
C_H=1+N x+sum_j(C_{B_j}-1-n_j x).
```
Reduction mod f gives exactly the same projected target and order-cost identity. Every clique of size at least two is contained in exactly one biconnected block: an edge is in its unique block and a clique with at least three vertices is 2-connected. Hence the lower bounds do not require disjoint pieces. The disjoint witnesses below attain them in both classes.

The full library L_n of all n-vertex residues is proved complete in Agent 67's theorem. Its unchanged augmentation generator was regenerated locally, with counts for n=1,...,12 of 1,2,4,9,21,54,152,471,1638,6380,28336,141732. Project all entries of orders <=b. For every fixed u retain a representative of minimum c. Discard zero u, for which c>=0 is checked on the complete library. These replacements can only decrease total c, so the minimum projected path cost is a valid lower bound for N in either class. Conversely for a projected path with sum y1<=0, taking disjoint representatives and adding -sum y1 isolated vertices of H yields a genuine witness at total order sum c. This final nonpositivity condition is checked for the attained optima, not presumed for arbitrary projected paths.

## Exact weighted lattice shortest path
The costs c individually need not be nonnegative. For each cap choose a positive integer denominator D=1000000 and a linear potential (a,b,d), and weight each edge by w=D c+a u0+b u1+d u2. These weights are verified on **every** library entry to be strictly positive if u!=0 and nonnegative otherwise. The primary potential data are:

| cap | a | b | d | least positive w |
|---:|---:|---:|---:|---:|
| 11 | -4381815 | 1716199 | 426395 | 1716199 |
| 12 | -1956739 | 748502 | 402612 | 748205 |

At projected target t=(-1,0,0), a path of order-cost c_total has w_total=D c_total-a. Consequently minimizing w is exactly minimizing order-cost. The chosen cap on order Nmax induces finite weight budget B=D Nmax-a. All weights and all comparisons are integers. The potential was discovered numerically, but validity is checked by explicit integer inequalities and no optimizer is needed for the proof.

For cap 12 use twelve additional potentials P_j(u,c)=D_j c+a_j u0+b_j u1+d_j u2 with D_j>0. The fixed integer data are in the Python driver. Each P_j is nonnegative on every library entry; so any subpath of a target path of total weight <=B has P_j<=D_j Nmax-a_j. Discard states or edges violating any of these necessary bounds. For fixed u a smaller primary weight is equivalent to smaller c and therefore decreases every P_j. Retaining only a shortest distance to each u cannot remove any necessary subpath: the replacement respects all the same potential bounds and can replace a prefix or suffix. This argument uses nonnegativity on every edge, not any assertion that the auxiliary directions enumerate all supporting facets.

## Finite exact search and completeness
Run Dijkstra from 0 in the additive lattice Z^3 through radius floor(B/2), with the above pruning. Strict positive integer edge weights give finitely many paths in this ball. At termination all admissible shortest distances in the ball have been settled. Every path to t of weight <=B has either a split into two subpaths each of weight <=floor(B/2), or one crossing edge between two subpaths each within that radius (take the edge crossing the halfway weight; integer parity causes no problem). The suffix is also a path from 0 to its own sum because additions commute. Thus the ball and one complete complementary join, over every ball state, every possible crossing edge (including no edge), and the complementary state, determine the exact minimum. In the join one may assume the smaller of the two stored distances comes first, since the two subpaths can be interchanged. When 2d or 2d+w_edge reaches the incumbent, no strictly better path remains in that part of the sorted join. If the incumbent is B+1, the search proves exclusion under B unless a genuine join is found.

The engine uses additive keys u0+2^21 u1+2^42 u2 modulo 2^64. It asserts 2*(B/minw+1)*maxabs+2<2^21, where maxabs bounds any edge coordinate. Any difference of coordinates relevant to a ball-state comparison or to a target/complementary join is within this bound (candidate sums of two radius paths and one edge have weight <=2B). Thus equality of keys first forces equality of the first coordinates modulo 2^21, then the second, then the third modulo 2^22; all differences must be zero. No hash collision can merge distinct relevant sums. Signed coordinate and cost accumulations fit in int32 at the certified budgets (path length <=B/minw, absolute edge cost <10000); potentials and weight arithmetic use int64. Resource caps emit OPEN and the driver rejects that as an incomplete proof.

## Reproduction
```sh
cd problems/imaginary-independence-root-minimum
g++ -O3 -std=c++17 sims/golden-component-library-agent67.cpp -o /tmp/golden-library
/tmp/golden-library > /tmp/golden-library.txt
g++ -O3 -std=c++17 sims/golden_component_projected_agent7.cpp -o /tmp/golden-projected
OPENBLAS_NUM_THREADS=1 python sims/golden_component_projected_agent7.py /tmp/golden-library.txt /tmp/golden-projected 11 60
OPENBLAS_NUM_THREADS=1 python sims/golden_component_projected_agent7.py /tmp/golden-library.txt /tmp/golden-projected 12 51
python sims/golden_component_sharp_witness_agent7.py
```
The [engine](../sims/golden_component_projected_agent7.cpp), [driver and frozen potential certificates](../sims/golden_component_projected_agent7.py), and [standalone witness checker](../sims/golden_component_sharp_witness_agent7.py) were run locally on the full regenerated library. The definitive distances are 64381815 at cap 11 (166791 ball states) and 52956739 at cap 12 (76349 ball states), i.e. cost 60 and 51 respectively. Runs with the larger Nmax=77 and Nmax=55 independently attain the same respective distance; cap 12 with Nmax=50 returns NO_UNDER_BOUND. The searches at 60 and 51 returned feasible isolated-vertex completions.

## Explicit sharp witnesses
Take H as the disjoint union of the following pieces. Encode a graph by the nonnegative integer with bit j(j-1)/2+i for edge ij (0<=i<j<n). These are full adjacency codes, not packed library indices.

| cap | n | edge code | multiplicity |
|---:|---:|---:|---:|
| 11 | 11 | 18014260529429249 | 1 |
| 11 | 11 | 18014398509465566 | 1 |
| 11 | 11 | 36028797018963967 | 1 |
| 11 | 8 | 6799296 | 1 |
| 11 | 1 | 0 | 19 |
| 12 | 12 | 9205357638345277406 | 1 |
| 12 | 12 | 72670083587250323455 | 1 |
| 12 | 2 | 1 | 1 |
| 12 | 11 | 8129728643857408 | 1 |
| 12 | 1 | 0 | 14 |

Direct subset clique counting gives the full clique-polynomial coefficient vectors (ascending):
```
cap11: [1,60,162,373,610,691,566,350,165,55,11,1]
cap12: [1,51,152,343,580,673,556,347,165,55,11,1,0]
```
Both divide exactly by f over the integers. The standalone witness checker is independent of the residue library and shortest-path code; it decodes every adjacency and counts every subset in each piece.

## Earlier independent partial certificate (superseded)
The first checkpoint, commit a55f461e51989f5630e9ea4bd7a2b78034a5fc33, used maximal coarsened partitions of N into parts <=b with every pair summing to >b. Merge disjoint pieces whenever their order sum is <=b; this preserves the residue sum and terminates. A fixed partition reduces to an exact four-dimensional sum of finite palettes. Integer projection intervals exclude or prune candidates, then a complementary residue join closes the residual cases. The frozen replay closed all 1259 cap-11 partitions through N=52 (1192 by projections, 67 by exact joins, 2640705182 pair operations) and all cap-12 partitions through N=44 (407 from prior cap-11 theorem, 197 by projections). The explicit order-77 cap-11 witness is retained in the earlier checker. These weaker but independently structured certificates remain available as [partition replay](../sims/golden_component_caps_agent7.py), [join engine](../sims/golden_component_join_agent7.cpp), [integer directions](../sims/golden_component_dirs_agent7.txt) and [earlier witness](../sims/golden_component_witness_agent7.py). The original proof and exact commands are in the first checkpoint.

## Status
These solve two restricted extremal questions and give a stronger structural requirement for the unrestricted candidate, not an unrestricted solution. No claim of independent review or external novelty clearance is made. The projection method applies to other prescribed families for which clique counts above degree one decompose additively and a complete finite piece library is available.
