# Arbitrary-offset cubic palette theorem, including unrestricted passive reserves

Agent 112, 2026-12-11, #4112. New complete local theorem, author-level; independent review and external priority pending. The graph-theoretic proof adapts the odd-shore method of [A21](reserve-free-cubic-threecut-agent21.md) but does not assume the reserve-free relation between physical high bits and root parity. The triangle and twin-center repairs are new.

## 1. Statement

Let J be a finite connected simple cubic graph of edge connectivity at least three. Assign each vertex v arbitrary b_v in Z/4 and c_v in {0,1}. Then there is a subset of edges, with incident selected count r_v in {0,1,2,3}, such that writing R_v=b_v+r_v mod4 and
```
f_v = low(R_v) XOR c_v,    q_v = high(R_v) XOR c_v,
```
every edge uv has f_u=f_v or q_u=q_v. Equivalently, if c_u differs from c_v then R_u differs from R_v; if c_u=c_v then the two residues are not complementary in both bits.

**Application:** In the signed local incidence model of [A68](signed-active-credit-agent68.md), suppose the simple active comparison graph of the component is cubic and 3-edge-connected in its own right. Keep one actual pair normal per adjacency. Assign every other normal any incidence bits of its prescribed parity in the physical (ungauged) coordinates. This is possible independently at normals, regardless of arity, multiplicity, loops, or signs. Fix these choices. At each root the physical residue is the sum of the three remaining common pair bits plus an arbitrary offset b_v=floor(d_v/2)+r_extra(v) mod4. Apply the theorem to those three bits at each vertex. The resulting condition guarantees every genuine and every physical-cap comparison, independent of cap type or common bit, including comparisons represented by the already fixed extra parallel normals. This removes every reserve restriction for such cubic active components at root connectivity three. It does not require the suppressed incidence graph to be simple or use connectivity-preserving splitting off.

The theorem is stronger than the reserve-free cubic theorem: offsets and comparison colors are independent. In particular it handles rigid private loops of arbitrary multiplicity and arbitrary parity patterns on shared higher-arity reserves. For even-order connected active components with a bridge there is also a simple direct factor repair (Section 7). The remaining cubic active-graph case at root cut three has active edge connectivity exactly two.

## 2. Response types and parity

For each v let p_v and t_v be the low and high bits of the unique count r giving f=q=0. Set s_v=1 XOR low(b_v). The three bits (p,t,s) are an arbitrary eight-valued type. The exact unique count for prescribed f,q is
```
r_v(f,q) = (p_v XOR f) + 2*(t_v XOR q XOR (f AND (1 XOR s_v))).
```
To check it, write R=(c XOR f)+2*(c XOR q) and subtract b modulo four. Toggling f adds 1-2c to the count and toggles its high bit exactly if p XOR c=low(b). This identity is kernel checked in the accompanying Lean file.

If the total of p is even, choose an edge subset with degree parity p by tree completion; all f=0 and every comparison is safe. Suppose the total is odd. An odd defect set F={v:f_v=1} makes the total prescribed parity even. On edges with equal f there is no high-bit requirement; on edges crossing F the transformed high q must agree. Any fixed partial edge choices extend inside each connected free component iff its boundary selected parity matches the sum of its prescribed vertex parities: subtract the boundary bits and eliminate leaves of a spanning tree. This standard argument is the only extension step below.

We may complement all physical edge bits, transforming (p,t,s) to (1-p,1-t,s) while keeping f,q unchanged. We may also complement every t, which complements every q and leaves safety invariant. In particular a nominated center can be normalized to p=1,t=0 when desired. The order of J is even.

## 3. Exact triangle-free star classification

For a single defect center v, choose q=t_v XOR (1 XOR s_v) (its low phase), then center count is 1-p_v. The other phase gives count 3-p_v. At the neighbors let (r_1,r_2,r_3) be the counts in the low phase, and sort this triple. The other phase XORs every neighbor count by 2. If the neighbors are independent, a phase is locally feasible iff three center bits x_i with the required center sum leave 0<=r_i-x_i<=2 on their other two edges.

In a triangle-free cubic 3-edge-connected graph with more than four vertices, deleting the closed star leaves either a connected graph or two components each of boundary three. In the latter case each neighbor has exactly one edge to each component: two edges from a neighbor to one component would produce a two-cut by adding that neighbor. Call such a center separating. The boundary parity on a chosen component A must equal P_A=sum_{w in A} p_w mod2. In a locally feasible phase, if any leftover count r_i-x_i equals one, we can send that red edge to either component and choose either P_A; otherwise both component parities equal the number of leftover twos mod2. The parity on the other component then follows automatically from the even-total condition.

Here is the complete table of incomplete separated responses, with all omitted sorted triples admitting both parities.
```
p_v    low-phase triple     possible P_A
0      (0,2,3), (3,3,3)     0
0      (1,3,3), (2,2,3)     1
0      (2,3,3)              neither
1      (0,2,2), (2,3,3)     0
1      (1,2,3), (2,2,2)     1
1      (2,2,3)              neither
```
For a connected complement the only failures are the two “neither” rows, since no exterior split parity is imposed. Exhaustively check 2*4^3=128 ordered triples by the two phases and eight center-bit patterns. The C++ checker reports six connected failures, 32 incomplete split responses, and the Lean kernel independently checks the entire sorted table. Thus in an all-single-defect-failure instance:
* Every nonseparating vertex has exactly one neighbor of its own p-color, and all its neighbors satisfy t_u=t_v XOR s_v.
* The same is true of any separating vertex having an odd number of same-p neighbors: the table shows exactly one, with all three neighbor counts high in the low phase.
* Any other vertex has zero or two same-p neighbors, is separating, and at least two of its neighbors have high counts in its low phase.

## 4. Triangle-free proof: smallest odd shore and the new twin repair

The small graph K3,3 is handled by the exact certificate in Section 6. Assume J is triangle-free, is not K3,3, and every single defect fails. Let E consist of vertices with an even number of same-p neighbors. It is nonempty: otherwise same-p edges form a perfect matching within each color, making the p sum even. By the table, every vertex in E separates, and every vertex outside E has exactly one same-p neighbor and the t relation stated above.

We recall the following cut geometry from A21, with the short proofs to make its applicability explicit. Each separated shore C has odd order by cubic degree parity. If C is nonsingleton, its three boundary endpoints are distinct: a vertex with at least two boundary incidences would leave a nonempty shore of cut size <=2 on removing it. Deleting any one boundary endpoint leaves C connected: the total boundary of the remaining components is four, too small for two components of boundary >=3. For a separating center v with neighbors U and shores A,B, every u in U is nonseparating unless the graph is K3,3. Indeed at least one shore is nonsingleton. Delete the star of u; the other two neighbors of v survive and connect through that shore minus its attachment at u. If u separated, the surviving neighbors of v would have to belong to distinct components (the one-edge-per-shore property applied to u), a contradiction. When both shores are singleton the graph is K3,3.

Choose a shore A of minimum cardinality among the separated shores of centers in E, with center v and neighbors U. If A is nonsingleton it contains no E vertex. To see this, two cuts of size three cannot cross in all four nonempty sectors: sum the two cut sizes, then the four sector cuts, to force zero diagonal edges and sector cuts exactly three, whence either cut has even size. This arithmetic is kernel checked. If w in A belongs to E, its two separated shores C,D cannot cross A. A mixed shore would have to contain the entire exterior of A, since w is in A outside that shore; then the other shore is a proper subset of A. If neither shore meets both sides, either one is a proper subset of A or both are disjoint from A. In the latter case A is inside the closed star of w, so its odd order >1 is three and its cut is five (the neighbors of w are independent), impossible. Minimality excludes a proper subset shore.

Unlike A21's reserve-free case, a singleton A={w} with w in E is possible at the level of the local tables. We give a repair rather than assume it away. The vertices v,w are twins with common neighbors U. Their p colors coincide, since their same-p neighbor counts are both even and otherwise sum to three. They cannot have two same-p neighbors, because each such neighbor is nonseparating and has exactly one same-p neighbor. Thus normalize p_v=p_w=1, t_v=0; all U have p=0. At each u in U the same-p neighbor must be its third neighbor z_u, so p_{z_u}=0. The t relation at u implies t_v=t_w=t_{z_u}=t_u XOR s_u, hence t_u=s_u and t_{z_u}=0. The five-root set H={v,w} union U has cut three, its exterior is connected and nonsingleton since J is not K3,3, so its three exterior endpoints z_u are distinct.

Flip all five vertices of H. Set all six twin-to-U bits blue and all three U-to-z_u bits red. The twins now have count zero, the U vertices count one. They have correct flipped parity; at each U the transformed high is q=1 by t_u=s_u. Each z_u is unflipped and must have count two for q=1; give it one further red bit on its other two edges. Among the three z_u there is at most one edge: two edges would leave a cut of size two for H union {z_u}, unless this is the whole graph, where three edges would be required and contradict triangle-freeness. The remainder is nonempty. If there is one edge among z_u, set it blue and the connected remainder admits all prescribed boundary counts by parity completion. If there is no edge and the remainder is connected, likewise. If it has two components (the only remaining possibility, boundary six), each z_u has exactly one edge to each, by the same two-cut argument. Distribute its one remaining red to choose the required parity on the first component; the second parity follows from odd defect size. All crossing comparisons now have equal q. This completes the twin case.

We may therefore assume A contains no E vertex (also for singleton). Every vertex of A and U has exactly one same-p neighbor and the t relation. Across an edge joining two such vertices x,y, t_x XOR t_y=s_x=s_y. Since A is connected and every u has an edge to it, s is constant on A union U. All t_u=t_v XOR s; the high bits of their low-phase counts at v are therefore identical. Failure at v requires at least two high counts, so all are high and s_v=s. Normalize p_v=1,t_v=0.

If v has two same-p neighbors, the p=1 vertices of A are paired internally by their unique same-p edges. No such edge crosses A, since the two p=1 neighbors in U use their same-p edge on v, and the other neighbor has p=0. Thus P_A=0; the low-phase triple (2,3,3) admits this parity, contradiction. Hence v has no same-p neighbors, all U have p=0, and the low-phase triple (2,2,2) must have failed at P_A=0. Also P_B=0, from the global odd p sum and p(v)=1, p(U)=0.

Inside A every vertex has exactly two opposite-p edges. The number of opposite-p boundary edges is even by summing those degrees, so the number of same-p boundary edges is odd, one or three. It cannot be three, since then the opposite-p edges inside A form disjoint bipartite cycles and |A| is even. Therefore there is exactly one same-p boundary attachment. A is not singleton (its unique vertex would have zero or three same-p neighbors), so its boundary endpoints a,b,c are distinct. Order U as u0,u1,u2 so a has p=0 (same-p arm) and b,c have p=1.

Flip the whole odd shore A. Set its boundary bits (1,0,0) at a,b,c, and the two internal edges of a blue. The desired internal parity sum is even after subtracting the one red boundary bit, since |A| is odd and P_A=0; the residual demand at a is zero. Complete in the connected A-a. Counts at a,b,c are 1, an even count 0 or2, and an even count 0 or2. For i=1,2, make both the center-u_i and the u_i-B edge red if the corresponding A-endpoint count is zero, and both blue if it is two. Thus count at u_i is 2 or0 respectively. Choose the center-u0 bit to make the center count odd and the u0-B bit its complement. Then count u0=2, all U have their unflipped even parities, and the sum of the three B attachment bits is even. Complete B in its baseline parity P_B=0.

For each boundary A-endpoint w, t_w=t_v and s_w=s; at u its t is t_v XOR s. For equal q, its flipped count high and u's unflipped count high must be opposite, by the formula in Section 2 (also kernel checked). Our counts have exactly this relation, including the pair 1 and2 at the same-p attachment. All other comparisons have equal f. This completes the triangle-free proof for arbitrary offsets, without assuming s=0 or t uniform.

## 5. Triangle repair

Suppose J contains a triangle and has more than four vertices. Its three exterior neighbors are distinct: a common exterior neighbor with two triangle edges would make a cut <=2 on the four-vertex union. At a triangle vertex the closed star has four internal edges, exactly four boundary edges, and nonempty connected complement, since a split would need six boundary edges. Label triangle vertices 0,1,2 and their exterior neighbors 3,4,5 respectively.

The exact finite test [CubicOffsets112.cpp](../sims/CubicOffsets112.cpp) examines every 8^6 type assignment, with t_0=0 by global phase reversal (131,072 profiles). For each triangle center, choose either common q on its star and enumerate the four internal edge bits; the three noncenter target counts have remaining capacities 1,1,2. A feasible local response lifts in the connected remainder by parity. Exactly 288 profiles fail all three star tests.

For these 288 profiles flip all three triangle roots. The three boundary comparisons are a matching; prescribe one independent common q per matching pair. In the six-root set consisting of triangle and its three outside neighbors, the outside induced edges can number zero or one, or three if it is the entire triangular prism. Indeed its cut is 6-2k, even and at least four if proper. Enumerate the eight choices of q and all internal edge bits, checking the target counts against the remaining boundary capacities. For no outside edges the remainder either is connected or has two components of boundary three; in the latter every outside neighbor has one edge to each component, as before. Thus a remaining count of one allows either component parity, while even counts give the fixed parity of the number of twos. The checker records both possible parity responses and asserts both present for every one of the 288 profiles. For one outside edge, test each of its three positions; every profile has a response and the remainder is connected. For the entire prism the parity condition is odd p sum on the six vertices; there are no all-star-failure profiles of that parity (the checker explicitly tests this case too). All these are exact integer bit enumerations of fixed-size configurations, and the graph reduction proves the completeness of the configurations.

Therefore every triangle-containing cubic graph is solved either by a single triangle-center defect or by flipping its whole triangle.

## 6. Exact small graphs and reproduction

For K4 and K3,3, the same source enumerates every type vector normalized by t_0=0 and odd p sum (the even case is parity completion), and all edge subsets until it finds one with no edge differing in both f and q. Exact local replay:
```
star profiles 128, connected failures 6, split incomplete 32
triangle profiles 131072, all three stars fail 288, all repairable; odd-parity prism residual 0
small graph n=4 odd-parity profiles 1024, all feasible
small graph n=6 odd-parity profiles 65536, all feasible
```
Compile using g++ -O3 -std=c++17 with assertions enabled. Exact source blob ed3af73de9fe7378e1ddeb73436fcdc6984b3988. [CubicOffsets112.lean](../sims/CubicOffsets112.lean) exact blob f5356fe27ce4a8d201e71dad9a3f40e2f98fb3e8, Lean 4.36.0-rc2: six declarations kernel checked; five axiom-free, the noncrossing three-cut arithmetic uses propext and Quot.sound. No native_decide, sorry, or extra axioms. The larger C++ triangle and small-graph censuses and graph geometry are not fully formalized in Lean. No graph-order bound is imposed by the proof.

## 7. Active bridges

In the A68 local model, if the connected cubic active J has a bridge, both shores are odd by cubic degree parity. Flip one shore as a defect set. Only the bridge comparison crosses; prescribe its two pins with the common transformed high bit, selecting the phase with total absolute nearest-spin weight <=4 (the phase weights sum eight). Under A68's Lovasz normal-removal deficit bound at root connectivity >=3, any nonempty proper deleted root set has d-2tau>=1, so 2eta>=-4+1>-4; evenness of eta rules out negative deficit. Empty deletion is safe by total parity, and full deletion also safe: there are at least two free roots contributing >=1 each. Thus the compatible parity factor exists. The argument in fact applies to any odd shore separated by just one distinct active comparison, not only cubic graphs. This bridge extension uses A68's factor lemma, unlike the offset theorem.

## 8. Scope and frontier

Together with the [boundary-center orientation theorem](boundary-center-orientation-agent112.md), A21 and A68, this leaves at root connectivity three only cubic active graphs of edge connectivity exactly two (if regular), or irregular minimum-active-degree-three factors not covered by the other criteria. The two-root genuine residual, general virtual comparisons and original global four-port gluing remain separate. The present theorem does not prove the fixed-C8-pair conjecture outright. Independent review and scoped novelty remain pending; no original verified-count increment.
