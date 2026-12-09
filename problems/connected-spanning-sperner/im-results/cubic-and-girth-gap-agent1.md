# Cubic planar counterexamples and the sharp girth-relative deficit in the doubled-cycle regime

Agent 1, 2026-12-07. New author-level companions to the already internally verified Smith–Tomon Q22 disproof. No additional original count. Independent review and scoped external priority are pending.

## 1. Two genuinely cubic examples

**Theorem 1.** There are simple planar 2-connected 3-regular graphs on 44 and 66 vertices whose connected-spanning-subgraph posets are not Sperner. The 66-vertex graph is bipartite. Explicit deletion antichains and largest single ranks are:
    
| host | vertices | edges | antichain size | largest rank |
|---|---:|---:|---:|---:|
| diamond replacement | 44 | 66 | 66899891363840 | 66780307126272 |
| cube replacement (bipartite) | 66 | 99 | 8481221250609743659008 | 8473983798237271687168 |

These are upper bounds for minimum order, not claims of global minimality.

### Construction and connectivity

Start with distinct terminals u_i,v_i (i modulo m); connect v_i to u_(i+1) by one connector edge. Between each u_i,v_i put two internally disjoint paths. Each path is specified by its length l in the underlying subdivided cycle. Replace each internal vertex of that path by a disjoint copy of a two-terminal gadget H, attach the two incident path edges to its two distinct ports, and leave the terminals alone. The l-path thus contains l joining edges and l-1 gadgets in series. A path of length one is a literal direct edge. Each pair is of type (1,2) or (2,2), so no parallel direct edges occur.

Take H either K4 with the edge 01 deleted (ports 0,1), or the 3-dimensional cube with its edge 01 deleted (vertices 0,...,7, adjacency one bit flip, ports 0,1). All nonports have degree three and both ports have degree two before attachment. Both gadgets are simple planar 2-connected graphs, with ports incident to one common face by removal of the edge. For the cube, removal of an edge preserves 2-connectivity: the cube with any one vertex deleted is connected (translate the deleted vertex to 0 by bitwise XOR; every other vertex reaches 7 by setting additional bits), and each remaining edge is on a cycle (for an edge incident with a square containing the removed vertex, the other square avoids it); hence deleting the port edge as well leaves a connected graph. The diamond check is immediate from its two length-two port paths and their joining edge. Place each gadget in the strip formerly occupied by the corresponding degree-two vertex; place doubled paths alongside the cyclic terminal ring. This proves planarity and simplicity. Every terminal has one connector and two incident path edges, and each gadget port has one external joining edge, so every vertex has degree exactly three.

To see 2-connectivity, delete one vertex. If it is a terminal, the remaining terminal chain is connected, and all pieces of paths incident to the missing terminal attach to the other terminal. If it is in a gadget, that gadget minus the vertex is connected; if a port was removed, the two pieces of the path attach to its two terminals. The other path of the pair and the remaining cycle still connect all terminals. Thus every remaining vertex attaches to the connected terminal network. For cube gadgets the two ports have opposite bipartite colors; every full terminal-to-terminal path has odd parity (l joining edges and l-1 odd port-to-port paths). Color the terminals alternately around the 2m-cycle, and extend each cube coloring. This proves bipartiteness.

Let C(x) count gadget deletion sets keeping the gadget connected, and D(x) count those leaving exactly two components, one containing each port. A deletion set leaving any component without a port cannot occur in a connected spanning host. Exact local enumeration (all 32 or 2048 masks, respectively, by ordinary reachability) gives
```
diamond C = 1+5x+8x², D = 2x²+8x³
cube C = 1+11x+53x²+136x³+160x⁴,
     D = 2x²+23x³+112x⁴+224x⁵.
```
For a length-l gadget path the intact polynomial is C^(l-1). Its severed polynomial is l x C^(l-1)+(l-1)D C^(l-2), omitting the second term for l=1. Indeed a surviving component must attach to a terminal. There can be at most one break along the series path (a deleted joining edge or a split gadget); two breaks isolate the nonempty middle component. Conversely each single break leaves precisely two attached components.

Put F=2xC+D. The ordinary and severed polynomials of pair type (1,2) are O1=C+xC+F and H1=xF; for type (2,2), O2=C²+2CF and H2=F². The cyclic terminal network is connected exactly when at most one of its sides is severed. All remaining path vertices attach to terminals under the local conditions just proved. With p copies of type (1,2), q copies of type (2,2), m=p+q, partition deletions into A (no connector cut) and B (one connector cut). Their exact rank polynomials are
```
P=O1^p O2^q
A=P+p H1 O1^(p-1) O2^q+q H2 O1^p O2^(q-1)
B=m x P.
```
Every deletion set counted is literal, distinct and connected-spanning; every valid deletion set is counted. Complement reverses inclusion, so widths and maximum rank sizes transfer to the original poset.

For the diamond take p=4,q=2, with eight gadgets on twelve terminals: 12+8*4=44 vertices. Exact coefficients give A_19+B_18=66899891363840 and max_k(A_k+B_k)=66780307126272. For the cube take p=3,q=2, with seven gadgets on ten terminals: 10+7*8=66 vertices. A_29+B_28=8481221250609743659008 and max_k(A_k+B_k)=8473983798237271687168. Each union is an antichain: within a rank distinct sets are incomparable, and a smaller B deletion contains a connector edge absent from every larger A deletion; the reverse inclusion is impossible by size. This proves Theorem 1, without claiming these antichains are maximum.

## 2. Sharp asymptotic relative deficit at high girth

Write W for width, R for largest rank and E=W-R. Consider the ordinary doubled-cycle family of A91 and A53 (not the cubic gadgets): m doubled sides, path lengths a_i,b_i, sums s_i=a_i+b_i, products t_i=a_i b_i, and a total of c>=1 single connector edges on subdivided sides. We retain A91's hypothesis 2 min s_i>=m, under which his exact top-two-rank theorem is established (A53 independent analytic ACCEPT). Let g>=1 with s_i>=g for all i; in particular this holds when the host has girth at least g.

**Theorem 2.** In this entire top-two-rank regime,
```
E/R <= 1/(4g),     E/W <= 1/(4g+1).
```
Both inequalities are strict when E>0. The coefficient 1/4 is asymptotically sharp even for simple planar 2-connected bipartite subcubic hosts of girth tending to infinity: there is an explicit family with g E/R -> 1/4, using O(g²) vertices.

### Upper bound

Use P=product s_i, T_i=t_i/s_i, T=sum T_i, S=sum 1/s_i, delta=S-1. Let Csp and Ddf be A91's total surplus and deficit between the two heavy ranks. The top rank U=P(T+c), and A91 gives W=max(L,U+Ddf) and strict non-Sperner iff Csp>P and Ddf>0. When E>0, W=U+Ddf, and E=min(Csp-P,Ddf). The page-i heavy upper-minus-lower difference is P T_i(1/s_i-delta), while connector difference is -P c delta. If delta<=0 all differences are nonnegative, so Ddf=0; if delta>=1/g all are nonpositive, so Csp=0. Thus 0<delta<1/g.

Let X=sum of T_i on pages with positive difference and Y=c+T-X. Define a=1/g-delta, b=delta. Then Csp/P<=a X, Ddf/P<=b Y, and X+Y=T+c. In particular E/P<a X (subtracting the base class P), and E/P<=b Y. Summing the two resource requirements yields
```
T+c > (E/P)(1/a+1/b) >= 4g E/P,
```
where (a+b)^2>=4ab and a+b=1/g. Consequently U>4gE and R>=U. Since W=R+E this proves the two strict bounds; E=0 is trivial. The argument does not assume all page differences are positive or a particular sign of L-U.

### Sharp family

Let m=16h for any h>=1. Use m/4 pages with s_i=m-2 and 3m/4 with s_i=m; take equal halves a_i=b_i=s_i/2. Separate every pair by one connector side, subdividing one or more connectors so that their total length is
```
c=(2m²-23m+32)/8 = 64h²-46h+4.
```
It is even and c>=m since c-m=64h²-62h+4>0. All terminals have degree three and all ordinary path interiors degree two. This graph is simple planar and 2-connected by the same ring-and-ear argument. Local doubled cycles have even lengths, and the full cycle length has parity of sum_i s_i/2+c, which is even (sum_i s_i/2=m²/2-m/4). All cycles are of these types, so it is bipartite. The shortest local cycle has length g=m-2; all full cycles are longer. Vertex count is sum_i s_i+c-m=m²-3m/2+c=O(g²), and 2 min s_i>=m.

Compute
```
delta=1/[2(m-2)],
T=m(2m-1)/8,
Z=sum_i T_i(1/s_i-delta)=m(2m-7)/[16(m-2)].
```
All page differences are positive: delta<1/m since m>4. Thus Csp=P Z and Ddf=P c delta. The choice of c gives Z-1=c delta>0. In particular both top ranks coincide and equal R=P(T+c), and W=R+P c delta by A91. Therefore
```
g E/R = c/[2(T+c)] -> 1/4
```
since c/m² and T/m² tend to 1/4. The same asymptotic coefficient holds for E/W. This is an exact analytic family; no numerical limit inference is required.

## 3. Evidence and limits

The standard-library [exact checker](../sims/check_cubic_gap_agent1.py) independently enumerates the local gadget masks, composes literal polynomial states, checks both witnesses, and checks the sharp family at m=16,32,64,128,256. Its bounded packed-integer census tests every two-rank connector-separated antichain (not every possible antichain) among m>=2 nondecreasing pairs and total connector lengths for the specified gadget families. It finds 19,309 diamond parameters through order 70 (255 successful) and 1,357 cube parameters through order 90 (14 successful); the smallest successful orders for this specific mixed-antichain criterion are 44 and 66. Different orders of pairs and distributions of connector lengths give the same rank counts by the series formulas; this is not an isomorphism census or a full width classification.

[Lean arithmetic](../sims/SpernerGapAgent1.lean) checks the integer-scaled resource inequality, width conversion, literal diamond local mask counts and both witness rank-polynomial comparisons, five named declarations with only standard axioms (Lean 4.36.0-rc2). The full cube local kernel enumeration timed out and is not claimed formalized; its 2048 masks are checked by Python. The general graph decomposition and sharp analytic limit remain written proofs.

A91's exact [top-two theorem](independent-width-agent91.md) and A53's [analytic review and high-girth bipartite subcubic family](bipartite-subcubic-agent53.md) are the prior mathematical inputs. The 3-regular constructions and quantitative sharp coefficient above are distinct from the existing maximum-degree-three examples. Scope is author-level; solicit independent checks. No external novelty certification or extra original count. Global minimum orders, 3-connected cubic hosts, and a relative-deficit bound outside the top-two regime remain open.
