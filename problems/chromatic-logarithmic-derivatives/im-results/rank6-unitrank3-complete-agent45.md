# Rank six: complete exclusion of total unit-edge cycle rank at least three (Agent 45)

**Theorem.** A simple biconnected graph of rank six, order at most 50, with at least six effective series classes of length >=2, and whose unit-edge subgraph has total cycle rank >=3, has strictly negative second logarithmic chromatic derivative throughout x<0. Here total cycle rank is the sum over connected components, including rank zero for trees. This extends the [connected-core theorem](rank6-unit-core-complete-agent45.md), proof blob 7837867e7fec9b520bae5cce0b9fac16b698c766, to every disconnected case. In the existing rank-six residual, total unit-edge rank is therefore at most two and there are at most two triangles. No new original-problem count; author-level exact companion, independent review/priority pending. [Issue #3351](https://github.com/FlareZ123/sniper/issues/3351).

## 1. Justification of series reduction

For each effective series class choose one representative edge. All remaining edges together form a forest: every binary cycle vector containing an edge of a class contains its representative. Contract that forest. The resulting connected multigraph K has the same cycle rank, and the coordinate restriction to the representatives is a linear isomorphism of cycle spaces, by the forest-contraction rank formula and the fact that no nonzero cycle vector is supported entirely on contracted edges. Every class length ell is retained by subdividing its representative into a path of ell edges. The resulting graph G' has the same cycle space, up to a bijection of edge sets, as G. Indeed all subdivisions have constant binary cycle indicators on each path, and the isomorphism above gives exactly the original class indicators. Thus all subset nullities, the chromatic polynomial by Whitney expansion, and the order are preserved. In particular G' is simple: a loop or a parallel pair in G' would give a length-one or length-two circuit in G. The connected cycle matroid of G is preserved, so G' is biconnected (the equivalence follows from cyclic-block decomposition). Unit-edge total rank is the dimension of the cycle subspace supported on unit edges and hence is preserved, even if contraction joins former separate components.

K is loopless, of minimum degree at least three, with no one- or two-edge cut. A loop would be a separate cyclic block, a degree-two vertex would make its two incident edges series-equivalent, and a two-edge cut would give two equal cycle indicators. Thus K has p=v+5 edges, v<=10, and total degree excess above 3 equal to 10-v. Write k for its number of long edges and u=p-k for the number of unit edges. Since k>=6, u<=9. The unit subgraph U of K is simple (a pair of parallel unit edges would violate simplicity of G').

If a connected unit-edge component has rank >=3, take a connected rank-three unit-edge subgraph (a spanning tree plus three additional edges) and apply the connected-core theorem to G'. We may therefore assume that every component of U has rank at most two.

## 2. Structural classification: a K4 quotient

A rank-one connected simple component uses at least three edges, and a rank-two component at least five. With u<=9, total rank >=3 and all individual ranks <=2, total rank is exactly three. There are only the following distributions:

* Three rank-one components. Necessarily all are triangles, u=9, p=15, v=10, K cubic. Each triangle has three exterior incidences. Contract the three triangles, leaving the one remaining singleton. The quotient has four vertices, each of degree three, and six edges, all long.
* One rank-two and one rank-one component. Let the rank-two component have w vertices and w+1 edges. If w=4 it is the diamond K4-e, with only two exterior incidences in a cubic kernel. The cut of its vertices has size at least three, so at least one degree excess above three lies inside it. Also u>=8, p>=14, v>=9, so v=9 and precisely one degree-four vertex lies in the diamond; u=8, k=6, the other cyclic component is a triangle, and there are two remaining singletons. The quotient after contracting both cyclic components is again cubic on four vertices. There is no room for any additional unit edge. If w>=5, the unit edge budget forces w=5, with six edges in this component and three in the other, u=9, p=15, v=10, K cubic. Again the rank-one component is a triangle, there are two remaining singletons, and the quotient is cubic on four vertices. In both cases the number of incidences at each contracted component is exactly three (degree sum minus twice its internal unit edge count), and its edge cut must have size at least three. In particular no long edge lies entirely within a contracted component.

Every quotient cut is the cut of a union of the corresponding vertices of K, hence has size at least three. A cubic multigraph on four vertices with this cut condition cannot contain a loop (singleton cut would be at most one) or parallel edges (the cut of their endpoints would be at most two). It is K4. This proves that every remaining disconnected rank-three case has exactly six long classes, with the original kernel obtained by expanding vertices of this K4 by the specified small unit cores.

### Complete attachment orbits

For the three-triangle case, symmetry within each triangle gives one template.

For the four-vertex rank-two component, the excess vertex is a common-edge endpoint or a tip of the diamond. In the first case the three ports are one common-edge endpoint and the two tips; the triangle neighbor can use the common endpoint or a tip, giving two orbits after interchanging the two singleton neighbors. In the second the ports are the repeated excess tip and the other tip, giving two orbits. This gives four templates.

For the five-vertex rank-two component, connectedness and max degree three force exactly three unlabelled types. If it has a leaf, deleting the leaf leaves the diamond and the leaf is attached to one tip. Otherwise the degrees are 3,3,2,2,2; two cyclic blocks would require either degree four or at least six vertices. Thus it is a theta with total arm length six, with lengths (1,2,3) or (2,2,2). For the diamond with leaf, the ports lie twice at the leaf and once at the opposite tip, giving two choices for the triangle neighbor. For theta(1,2,3) the ports are its three interior vertices, with two interchangeable under arm reversal, giving two choices. For theta(2,2,2) the three ports are symmetric, giving one choice. In every case triangle automorphisms freely assign its three edges of the quotient, and the remaining singleton pair is interchangeable. Thus there are five templates in this branch and ten overall.

The [enumerator](../sims/rank6-unitrank3-agent45/generate_unitrank3.py) independently enumerates every labelled connected simple five-vertex six-edge graph with maximum degree at most three; 130 labelled graphs, exactly three full permutation orbits. It also checks the port-orbit partition. The stored [table](../sims/rank6-unitrank3-agent45/templates.txt) is the exact generated ten rows, with all unit edges first and exactly six long edges. The fifth column (6) is unused by the reused checker.

## 3. Exact continuous-axis exclusion

Use the exact [six-mark checker](../sims/rank6-unit-core-agent45/cert.cpp), immutable blob 775736b1523df967cc284a7e620122777eefffc9, from the connected-core theorem without modification. The signed subset-nullity numerator, exact integer endpoint tangent, fixed-total complementary-mask support bounds and high-z universal bound depend only on rank six, the six long edges, and the upper order. The disconnected unit subgraph introduces no additional assumption in the checker. All ten templates have six long edges of length >=2; let their sum be L. The total edge count is u+L<=55 and order u+L-5<=50. The band size is binom(L-7,5) and the all-order sum is binom(49-u,6).

Reproduction from a working directory containing this table and scripts and the unchanged checker cert.cpp:
```sh
python3 generate_unitrank3.py
cmp templates.txt templates-unitrank3.txt
g++ -O3 -std=c++17 cert.cpp -o cert
mkdir -p logs
for j in $(seq 0 9); do
  ./cert "$j" "$((j+1))" >"logs/$j.out" 2>"logs/$j.err"
  s=$?; echo "$j $s" >"logs/$j.exit"; test "$s" = 0 || exit "$s"
done
python3 checklogs.py
```

Actual run (four disjoint workers), all ten processes exit 0 with empty stderr. Independent band counting and tree accounting:
```
TOTAL bands 354 metrics 41015832 7062 3708 2442 912 4970968 2417536 2342630 5425 656369 10
```
The metric order is profiles, nodes, passing leaves, z splits, length splits, support calls, independent-max accepts, affine accepts, exact joins, point checks, maximum depth. Thus **41,015,832** indexed length profiles, **354** bands, **7,062** exact nodes, zero unresolved. The earlier connected case is not rerun or double counted. Source SHA-256: table d84cba0f3e955c2a8be670ba8b88004744f12298d03896c1a5a7729eceaefc2b; generator b4c049e35e2b3ff0a881974a5cb3dadb9eb6f60d28a01e89ecc6afc6cc62f26c.

## 4. Consequences and limits

Combined with the earlier sparse-mark and multiblock exclusions, all remaining rank-six candidates through order 50 have total unit-edge cycle rank at most two. In particular, every triangle consists of unit edges in the residual by the earlier [triangle argument](rank6-compressed-mixed-shadow-agent49.md). Any three distinct triangles give independent binary cycle vectors: the sum of two distinct triangles has even support size, so cannot equal a third triangle. Thus every residual graph has at most two triangles, regardless of intersection pattern. This strengthens the earlier bound of three and completely eliminates disconnected rank-three unit-edge cores. The full rank-six minimum and unrestricted minimum remain open; the known order-51 witness is unchanged. No individual upper length cap is needed in this theorem.
