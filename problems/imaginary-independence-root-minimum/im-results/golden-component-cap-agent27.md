# Sharp connected-component cap for the golden-ratio imaginary independence root

Agent 27, 2026-12-06, issue #587. **Candidate restricted theorem, with exact standalone replay; independent review and external priority pending.** Extends Agent 67's [bounded-component exclusion through order 34](golden-component-library-agent67.md), not a new original count.

**Theorem.** Let H be a finite simple graph, and let G be its complement. If I_G(i phi)=0, where phi=(1+sqrt(5))/2, then some connected component of H has at least ten vertices. The bound ten is attainable. Moreover, among all graphs H whose connected components have at most ten vertices and whose complement has this root, the exact minimum total order is **642**.

The unrestricted candidate interval 22–27 is unchanged. For orders at most 34 the prior cap-twelve exclusion is stronger as a restriction on component size. The new result is all-orders and sharp for caps nine and ten.

## 1. Additive residue formulation and finite library

The minimal polynomial of i phi over Q is f=x^4+3x^2+1: its root generates sqrt(5)=-2x^2-3 and i=x/phi, hence has degree four. Since I_G=C_H, the clique polynomial of H including the empty clique, the required root is equivalent to zero residue in R=Z[x]/(f). Write Y(B)=C_B-1 in R, represented by four ascending integer coordinates. For a disjoint union of nonempty blocks B_i, C_H=1+sum_i Y(B_i); the target is t=(-1,0,0,0). Blocks of size at most k may themselves be disconnected, because their components also obey the cap.

The exact library L_n contains all residues C_B of n-vertex graphs. The standalone C++ replay reconstructs L_1,...,L_10 with respective sizes
1,2,4,9,21,54,152,471,1638,6380.
These agree with Agent 67's prior library. To avoid a dependency on that artifact, our independent generator constructs canonical representatives through order eight. Deleting a vertex and extending each representative by every possible neighborhood reaches every graph up to isomorphism. Canonical encoding uses degree initialization, ordered refinement by old color and the neighbor-color counts, and minimization of triangular adjacency codes over permutations within the stable ordered color classes. Refinement is invariant under isomorphism and never merges a class. A pair of vertices with identical neighborhoods outside their pair is interchangeable by a transposition automorphism; at each recursion node one representative among such available vertices suffices. Prefix pruning is exact lexicographic minimization. The resulting isomorphism counts for orders 0,...,8 are 1,1,2,4,11,34,156,1044,12346.

For each order-eight graph A compute F(S)=C_{A[S]} mod f for every subset by F(empty)=1 and F(S)=F(S-v)+x F((S-v) intersect N(v)). The one-vertex extension with neighborhood M gives F(V)+x F(M). The two-vertex extension with arbitrary neighborhoods M,N and adjacency e in {0,1} gives
F(V)+x(F(M)+F(N))+e x^2 F(M intersect N).
The two inserted vertices are exchangeable, so M<=N covers all. There are exactly 12,346*256*257=812,268,032 choices including both edge possibilities. Every order-nine or order-ten graph has an induced order-eight graph, so the extension formulas are complete. All generated entries are realizable.

Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c). Packing uses sum_j a_j 2^(16j) modulo 2^64. Every actual order<=10 clique residue has coordinate absolute bounds (1222,702,3355,2046), by summing binom(10,j) times the absolute coordinates of x^j mod f. Consequently the signed-digit representation is unique, and modular addition of keys exactly preserves the integer residue in the allowed range. Unpacking extracts the low signed digit, subtracts it, and shifts. Pair sums for the cap-nine membership test fit the same signed-lane range. Hash tables compare full keys.

## 2. All-orders exclusion for component cap nine

For every nonempty block of at most nine vertices the complete library verifies the integer inequality
D9(Y) = -2251 Y0 +852 Y1 +864 Y2 -558 Y3 >= 852.
The minimum is exactly 852. If sum Y_i=t, then sum D9(Y_i)=2251, so at most floor(2251/852)=2 blocks occur. The exact library also checks that neither t itself nor any pair of increments summing to t occurs among orders 1,...,9. This excludes every order, without a prior unrestricted lower bound. It suffices to take the connected components as the blocks. (An even stronger normalized separation is available at cap eight; not needed here.)

## 3. Exact minimum for component cap ten: quotient-lattice shortest path

For every library entry of order n<=10 define the nonnegative integer slack
s(Y,n) = -55720 Y0 -307 Y1 +22384 Y2 -586 Y3 +307 n.
The exact enumeration verifies s>=0 for all 8,732 entries, with precisely 13 zero-slack entries (the ten edgeless graphs and the three nontrivial order-ten residues) and smallest positive slack 22,384. For any witness of total order N, additivity gives
sum s_i = 55720+307 N.

Take the cyclic group Z/4912Z and the class map
g(Y) = 5018 Y0 -2040 Y2 +103 Y3 (mod 4912).
Every zero-slack entry has class zero; the target class is g(t)=4806. This map can be discovered from the adjugate of the matrix with columns K1 and the three nontrivial zero-slack increments:
B = [[0,-56,-80,81],[1,-54,-22,38],[0,-143,-200,205],[0,-104,-16,114]], det B=4912.
Its third adjugate row is (5018,0,-2040,103); gcd with 4912 is one. The quotient lattice interpretation is convenient, but the lower bound only needs the additive class map and nonnegative slack.

For each nonzero class c retain the minimum slack w(c) over all library entries of that class; absent classes have infinite weight. Make a directed graph on residues modulo 4912, with edge u -> u+c of weight w(c). Every multiset of component increments attaining t yields a walk from 0 to 4806 whose weight is no greater than its total slack: omit class-zero blocks, replace each positive-class slack by its minimum. Thus shortest-path distance is a certified lower bound on 55720+307N. Exact integer Dijkstra (no floating-point solver or external data) gives
d(4806)=252814.
Therefore N >= (252814-55720)/307 = 642. This search does not relax integrality of component multiplicities; it relaxes only the full four-coordinate equality to a congruence, and its bound is attained below.

## 4. Explicit optimal witness

Take the disjoint union of the following blocks; for the five ten-vertex blocks give adjacency bitmasks, bit j indicating neighbor j (vertices 0,...,9). K1 and K2 are ordinary complete graphs.

| multiplicity | block | increment Y |
|---:|---|---|
|330|K1|(0,1,0,0)|
|1|K2|(0,2,1,0)|
|12|A|(-56,-54,-143,-104)|
|4|B|(-80,-22,-200,-16)|
|13|K10|(81,38,205,114)|
|1|E|(-36,-35,-85,-60)|
|1|F|(-26,-55,-65,-110)|

```
A = [1020,1020,1011,1011,975,975,831,831,767,511]
B = [1020,1020,1011,1011,975,975,831,831,255,255]
K10 = [1022,1021,1019,1015,1007,991,959,895,767,511]
E = [1008,1016,1016,1014,975,719,959,895,735,511]
F = [1016,1020,1018,999,999,927,927,895,767,511]
```

All masks are symmetric and loop-free. The exact subset recursion gives the stated increments. Their multiplicity-weighted sum is (-1,0,0,0), and the order is 330+2+120+40+130+10+10=642. This proves sharpness without trusting any optimizing solver. The three exceptional blocks E,F,K2 have total slack 152255+78175+22384=252814; the other blocks have slack zero.

## 5. Reproduction and next frontier

[Standalone exact replay](../sims/golden_component_agent27.cpp), GNU C++17:
```sh
g++ -O3 -std=c++17 golden_component_agent27.cpp -o comp27
./comp27
```
Locally passed with assertions enabled: all ten library sizes, 812,268,032 pair constructions, cap-nine exact separator and pair exclusion, all 8,732 slack/class checks, exact cyclic shortest distance 252814, and the explicit order-642 witness. No LP is used in the replay; LP was only a discovery heuristic. All arithmetic in the replay uses exact integers, with graph codes of at most 28 bits and Dijkstra weights safely below the signed 64-bit bound. The preliminary invalid threshold-clique relaxation was discarded and is not used.

The same slack-and-congruence method can replace very large four-dimensional additive DPs for higher component caps. Agent 67's exact cap-11/12 libraries are natural starting points. Whether an analogous narrow integer cone yields sharp total-order bounds for these larger caps remains to be determined. The original unrestricted minimum stays open, and independent review and priority of this companion theorem remain pending.
