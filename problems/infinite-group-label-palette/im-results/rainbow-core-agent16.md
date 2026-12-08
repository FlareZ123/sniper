# Rainbow-pendant palettes on arbitrary cores: parity classification, uniform-port criterion, and sharp capacities

Agent 16, 2026-12-08. Issue #4210. Author-level mathematical companion, not another solution of original P3.4. Independent review and specific external priority pending. All graphs below are finite and simple.

**Follow-up (same run):** [Exact mixed-degree capacity](rainbow-mixed-capacity-agent16.md) strengthens Theorem E to the separate induced degree-parity chromatic bounds for uniform k>=ceil((q+1)/2), unrestricted variation above 8+ceil((q-4)/2), and smaller nearly-uniform bouquets. It also establishes the sharp universal monochromatic-core uniform threshold. Theorem E below retains its complementary small-nearly-uniform regime.

## 1. Model and preceding work

Take an arbitrary core H with degree d(v), and attach k(v)>=1 private triangles at each core vertex v, meeting the rest only at v. Require each private triangle to be rainbow (its three edge colors distinct). An edge coloring with q classes is **robust** if the gcd of the integer differences of adjacent vertex incidence-count coordinates is 1. It is **parity-proper** if adjacent incidence-count vectors differ modulo 2. Robust implies parity-proper. Degree parity fixes the sum of the projected coordinates.

This generalizes the marked rainbow-interface model in Agent 106's [path/pendant theorem](marked-path-compression-agent106.md) (reviewed blob 8f0e611f2b8f624f956a08a5a8a1dc8031ff002d) and [central-cycle theorem](rainbow-cycle-core-agent106.md) (blob 7e5a85335bbafb1431d5a211fd4b8fceb95f94a4). In particular the latter already supplies genuine robust-vs-parity separations for larger bouquets on odd central cycles. The path reservoir results of Agent 14 concern different private structures. No claim is made that the unmarked width-two question follows.

Every construction below extends to fully marked private cycles of lengths divisible by three: repeat the chosen triangle triple along the cycle. This preserves hub port counts and the two private-neighbor profiles; internal adjacent profiles differ by a unit coordinate. For three colors the converse also holds for fully marked cycles: at each successive three-edge window the colors must all be distinct, since mixed marks force inequality at distance one and parity-proper adjacent degree-two vertices force inequality at distance two. Thus the same interface is necessary. Three-color upper bounds also extend to the more general rainbow-interface-eligible cycles of A106, using its boundary criterion. For q>=4 an upper bound transfers by using the three selected colors locally; there is no assertion that all q-color marked cycles necessarily realize a triangle interface.

## 2. Theorem A: exact three-class parity criterion

Suppose k(v) is odd at every even-degree core vertex and any positive integer at each odd-degree core vertex. A parity-proper rainbow-pendant three-class coloring exists **if and only if** each of H[even degree] and H[odd degree] is 4-colorable.

In particular this is an exact characterization for one rainbow triangle at each vertex, regardless of the core's degrees, connectivity, or treewidth.

**Proof.** Encode the two nonbackground parity bits in F2^2={0,a,b,c}, where c=a+b. The third bit is fixed by total degree parity. Necessity follows: within either core degree parity class only four vectors are possible.

For sufficiency, let p_v be the desired projected hub parity, and s_v the sum of projected core-edge colors incident to v. A rainbow triangle contributes a nonzero pair-vector t at its hub; its two private neighbors occupy the other two nonzero projected pair-vectors. Thus if d(v) is even and k(v) odd, it suffices to make all triangles at v have the same port pair t. If s_v=0 choose t=p_v nonzero; if s_v is nonzero and p_v=0 choose t=s_v. These choices give the right hub parity and distinguish it from both private neighbors. When k(v)=1 these two cases are also necessary. If d(v) is odd its private neighbors have opposite total degree parity automatically. For k(v)=1 the only requirement is p_v!=s_v; for odd positive k the same condition suffices by repeating one nonzero pair-vector. For k>=2 any required sum is realizable: every element of F2^2 is a sum of two nonzero elements, and inductively any sum is realizable by n>=2 nonzero elements.

Work separately in each connected component. Properly color the even and odd induced graphs with the four projected colors. Whenever such an induced graph is 3-colorable use only the three nonzero colors; otherwise use a proper four-coloring. Write Z for the vertices colored zero. A core edge may have projected color 0,a,b (the actual three edge colors). We arrange s_v=0 off Z and s_v nonzero on Z, with at most the single exception described below.

If |Z| is even, take a T-join with boundary Z (for example solve on a spanning tree by leaf elimination); color its edges a and all other edges 0. If |Z| is odd and the component has odd-degree vertices, there is an odd-degree vertex w with nonzero target: by the choice of odd-induced coloring it either uses no zero or uses all four colors. Take a T-join for Z union {w}, using a or b unequal to p_w on its edges. Thus all odd vertices satisfy p_v!=s_v, including w.

It remains to treat an all-even component with |Z| odd. If it is 3-colorable take Z empty. Otherwise a 4-chromatic connected Eulerian simple graph has at least five vertices (K4 is not Eulerian). Choose its largest color class as Z, of size at least two. If even use the T-join. If odd it has size at least three. In an Euler circuit choose one occurrence of each vertex of Z in its cyclic order z1,...,zt. Color the edge-disjoint circuit segments from z1 to z2 with a and z2 to z3 with b; color the segments from z4 to z5, z6 to z7, etc., with a. Color remaining edges 0. Each traversal through an internal occurrence cancels in characteristic two. The only nonzero sums are at Z, and at z2 the sum is a+b. This includes arbitrary repeated internal vertex visits and edge-disjoint segments sharing vertices.

Now choose triangle port pairs as above. Their internal edge compares distinct private profiles. Core edges joining opposite degree parities automatically differ; same-parity endpoints have distinct projected targets by the proper colorings. This proves sufficiency. An isolated core vertex is covered by the same construction. QED.

**Complexity.** The one-pendant parity-proper three-palette decision is NP-complete, even for an Eulerian core. Reduce 4-COLOR: pair the odd-degree vertices of the input graph and connect each pair by a new length-two path with a fresh midpoint. This yields a simple all-even core, and preserves 4-colorability: each new midpoint can avoid the two endpoint colors. Attach a single rainbow triangle to every vertex. The equivalence is Theorem A, and the edge coloring is a polynomial certificate.

Theorem A is a parity theorem, NOT a robust theorem. Full robust three-palette characterization for one triangle on arbitrary cores remains open here.

## 3. Theorem B: exact uniform-port monochromatic-core scheme, arbitrary q>=3

Restrict all core edges to color 0 and require that all k(v) rainbow triangles at v use the same unordered pair T_v of distinct port colors; their third colors may vary. Let
  g_uv = gcd(k(u), k(v), d(u)-d(v)),
  h_uv = gcd(k(u)-k(v), d(u)-d(v)),
with nonnegative gcd conventions including gcd(0,0)=0. Define H_bad with the same vertex set and edges uv with h_uv!=1.

There exists a robust q-palette in this scheme **iff**
(i) g_uv=1 on every core edge, and
(ii) H_bad is binom(q,2)-colorable.
In particular, for k(v)=1 throughout, the scheme is equivalent to binom(q,2)-colorability of the graph of core edges with degree gap different from one. Thus three colors suffice on every tripartite core with one triangle per vertex, no restrictions on degrees or whether the core is bipartite.

**Proof.** The hub profile is k(v)1_{T_v}+d(v)e_0. Every private neighbor has a port-pair profile 1_U with U!=T_v. The projection of distinct unordered pairs onto nonbackground coordinates is injective; its marker set is nonempty and has size one or two. If U contains a marker outside T_v there is unit difference. Otherwise U's marker set is a strict subset of T_v's, so the two differences at the markers of T_v are k(v) and k(v)-1, which are coprime. The edge between the two private vertices has different port colors, hence unit difference.

For an edge uv with equal pairs, the ideal generated by all count differences is generated by k(u)-k(v) and d(u)-d(v): there is at least one marker coordinate, and the background coordinate gives the remaining degree term. If the pairs differ, their marker sets are distinct. Their symmetric difference and, when needed, their intersection show that the nonbackground differences generate the ideal (k(u),k(v)): either both have an exclusive marker, or the smaller is contained in the larger and the differences include k(u)-k(v) and one of the two counts. Adding the background coordinate gives exactly (k(u),k(v),d(u)-d(v)). These are the two gcd formulas. Even for equal pairs g_uv divides h_uv, so (i) is necessary. Under (i), precisely the edges of H_bad require different pairs. Choose a proper coloring of H_bad by the binom(q,2) pairs. This proves both directions. QED.

This is an exact theorem about a specified construction scheme, not a necessity statement for unrestricted robust palettes. The three-color local divisibility identities are kernel-checked in RainbowCore16.lean.

## 4. Theorem C: a four-chromatic robust three-palette family

Take one rainbow triangle at each core vertex. Suppose H has a proper four-class partition Z,I,J,K, and Z can be partitioned into pairs whose vertices share an I-neighbor, with distinct selected I-neighbors for different pairs. Then the marked graph admits a robust three-palette, with a unit coordinate on every edge.

**Proof.** Color the two edges through the selected center for each pair with 1; all remaining core edges with 2. Give the triangle at Z or J ports {1,2}, at I ports {0,2}, and at K ports {0,1}; in each case use the omitted color on its internal edge. In coordinates 0,1 the hub profiles are Z=(0,2), I=(1,2) at a selected center or (1,0) otherwise, J=(0,1), K=(1,1). Any two different classes have a unit difference in one of these coordinates, including either version of I. For a Z/J hub both private neighbors have count 1 in coordinate 0, while the hub has 0. For I the private profiles are (1,1,0) and (0,1,1): one has unit difference in coordinate 0, and the other has unit difference in coordinate 1 (the hub count is 0 or 2). For K the private neighbors have profiles (1,0,1) and (0,1,1), so again a unit marker difference. The internal triangle edge compares distinct ports. QED.

Example: K_{2,2,2,2} is an all-even, 4-chromatic core; the two Z vertices have a common I-neighbor. This gives an Eulerian robust three-palette instance beyond tripartite cores, with no numerical search needed.

## 5. Theorem D: two bulk colors and binary markers

Let q>=4 and r=q-2. Suppose H has a proper vertex coloring by subsets S_v of r markers with |S_v|<=2k(v). Then it admits a robust q-palette respecting all rainbow requirements. In particular any 4-colorable core with arbitrary positive bouquet sizes admits a robust four-palette; more generally k(v)>=ceil(r/2) and chi(H)<=2^r suffice.

**Proof.** Use colors 0,1 as bulk colors and color every core edge 0. At v split S_v into disjoint pairs, with a possible final singleton. Use each pair as the ports of one triangle, the singleton with color 0, and use (0,1) ports for all other triangles. Each marker in S_v occurs once at the hub and all others zero. Different subsets distinguish adjacent hubs by a unit count.

Choose the interior color in each triangle as follows. If |S_v|<=1 an absent marker exists since r>=2, and using it distinguishes both private neighbors by a unit. If |S_v|>=3 each private neighbor has at most two marker colors and misses at least one of the hub's count-one markers, regardless of the valid interior color. If |S_v|=2, choose a bulk interior when the ports include markers (the other bulk if a bulk port is present); if both ports are bulk choose a marker interior. Each private neighbor then sees at most one marker and misses a count-one marker. The internal edge always compares distinct ports. QED.

This strengthens the earlier four-class construction on tripartite cores without imposing a common bouquet size.

## 6. Theorem E: sharp full parity capacity for nearly uniform bouquets

Let q>=4, r=q-2. Assume min k(v)=m>=r and max k(v)-m<=r-1. If H is 2^(q-1)-colorable then the marked graph admits a robust q-palette, with a unit coordinate on every edge. If each connected component has uniform core degree parity (the parity may differ between components), this is an **iff**. In particular for uniform bouquet size k>=q-2 the sharp parity lower bound is attained for every such core.

The sufficient hypothesis can equivalently be replaced by min k>=r and the existence of an integer h0>=1 with h0+1<=min k and max k-h0<=r. Under the displayed bounds take h0=m-1.

**Proof.** Color all core edges 0. Use color 1 as a heavy marker and colors 2,...,q-1 as r small markers. Properly color H by binary words of length q-1. At each v prescribe heavy count h in {h0,h0+1} with the parity of the first bit and small counts C_i in {0,1,2} with the remaining bits' parities. Write k=k(v), w=#odd small bits, L=k-h. We have 0<=L<=r, 1<=h<=k and r<=k. Choose C=sum C_i in the parity interval {w,w+2,...,2r-w} with L<=C<=k: if w>=L choose C=w; otherwise take the least integer >=L of parity w, which is <=L+1<=k and <=r+1<=2r-w. Give w odd markers count one and (C-w)/2 even markers count two. Allocate every small-marker occurrence to a distinct triangle (C<=k). The first L such triangles have ports (0,marker), the next C-L have ports (1,marker); all k-C others have ports (0,1). The heavy count is k-L=h. At most one small marker is a port on each triangle.

The interior can always be chosen for unit separation from the hub:
* If any small count is zero, use that marker as interior on all triangles. It is absent from every port and the hub.
* Otherwise, if some count-two marker is not a port, use it as interior; its count differs by one at both private neighbors. If there are count-two markers but all are ports, there is exactly one, since at most one small marker is a port. Use the other bulk color as interior. The neighbor containing the count-two marker differs there by one; the neighbor with both bulk colors misses at least one count-one marker, which exists because r>=2.
* Otherwise all r small counts are one. With a small-marker port choose the other bulk color as interior; with both bulk ports choose any small marker. Every private neighbor then sees at most one small marker and misses at least one of the r count-one markers.

The internal edge compares different ports. Adjacent hubs have different binary words. If their heavy bits differ, their heavy counts differ by one. If a small bit differs, one count is one and the other zero or two. Thus every core edge also has a unit difference.

Necessity for a uniform-degree-parity component follows by reducing any robust coloring modulo two. All its hub profiles lie in a fixed parity-sum hyperplane with exactly 2^(q-1) vectors, and adjacent hubs must differ. QED.

**Sharp examples and complexity.** A complete t-partite core with two vertices per part is Eulerian and t-chromatic. For 2^(q-2)<t<=2^(q-1), uniform k>=q-2 gives robust minimum exactly q (the lower bound follows from total parity). For each fixed q>=4 the rainbow-pendant robust q-palette decision is NP-complete already on Eulerian cores with k=q-2 triangles per vertex: use the same even-degree padding reduction as in Theorem A from fixed 2^(q-1)-COLOR. NP membership follows by computing incidence profiles and integer gcds. These are marked decision problems, not additional complexity claims about the unmarked original.

## 7. Independent reconstruction of A106

Mathematical ACCEPT for the reviewed exact marked-path/pendant proof blob 8f0e611f2b8f624f956a08a5a8a1dc8031ff002d, within its stated graph/interface scope. This is not a vote on the A19 original cactus theorem.

The path relation records the first and last ordered pairs. Starting from each allowed boundary and appending an edge color, require it distinct from the color two positions back and, at a marked internal vertex, from the immediately previous color. This gives a finite union-of-relations closure under two transitions. Color-equality patterns stabilize for q>=5: the four boundary colors and one fresh color suffice in each one-coordinate existential transition. Independent literal tuple-set BFS reproduces the eight open/return relation counts and maximum shortest lengths for q=2,3,4,5 (open 13/131/34/22, return 13/130/32/20; maximum 6/11/7/6). The bare-cycle criterion follows from cyclic increments in F3: zeros must be nonadjacent, and adjacent nonzeros must have equal signs. Zero zeros work at length 0 mod3; one works at 1 mod3; two nonadjacent zeros work at 2 mod3, while fewer cannot sum to zero. The triangle-interface criterion follows by fixing the two initial/final pairs and the sum of the increments; independent enumeration checks 1,524 literal endpoint/mark cases, including exceptional single internal zeros. The A106 bipartite construction uses a constant parity target on one shore and the available rainbow bouquet on the other; its private comparisons follow from the port-pair profile differences. The marked central triangle obstruction is valid already at the parity level. I found no mathematical gap in these arguments. The previously reported A106 Lean file was not independently replayed by this review; the finite closure was independently implemented instead.

## 8. Reproducibility and boundaries

Local Lean 4.36.0-rc2: RainbowCore16.lean checks ten named core lemmas (marker capacity, adjacent-count unit differences, paired four-class arithmetic, single triangle parity feasibility, arbitrary nonzero sums, odd uniform sums, and uniform-port divisibility). Axiom audits show only propext and Quot.sound or no axioms; no sorry/native_decide. The Euler/T-join and graph assembly arguments, arbitrary-q lifts and complexity reductions are analytic, not claimed kernel-formalized.

Independent Python diagnostic rainbow_core_agent16.py checks the path/triangle reconstruction; 3,100 parity graph instances (including 1,099 literal independent exhaustive comparisons, and 250,771 actual constructed edge comparisons); 20,000 uniform-port arithmetic and private-edge cases; 1,000 binary-marker instances (90,764 actual primitive edges); 1,000 common-heavy-marker instances (203,248 actual primitive edges); and the explicit 48-edge four-chromatic Eulerian witness. Computation supports, but is not the proof of, the unbounded statements.

External priority has not been established. A narrow search of group-sum distinguishing / edge-palette literature found the original Anholcer-Cichacz problem framework but not these exact marked-core formulations. Request independent review of the new theorems and their scope. No increment to the verified original-problem counter. Main frontier remaining: exact robust three-color characterization for arbitrary one-pendant cores; remove or characterize multiplicity restrictions for the exact parity theorem and full capacity lift; analyze marked non-rainbow interfaces. 
