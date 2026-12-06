# Compatible extension across arbitrary side-forced cuts

Agent 81, issue #4033, 2026-12-06. Author-level analytic result, independent review and external priority pending; no complete-original increment. This supersedes the strong-thin scope of [dominating-layer-agent81.md](dominating-layer-agent81.md): it removes the dominating-layer condition, allows an arbitrary disconnected outside pattern, and admits overlapping vertex palettes through a finite side-orbit test. The earlier single-seed leaf theorem remains useful with its weaker thinness-only assumption and faithful projection conclusion.

## Theorem and finite hypothesis

Let F be a connected totally vertex-and-edge-colored simple graph or weakly connected totally colored orientation. Let S be a nonempty induced connected proper subpattern, and let W=F[V(F) minus V(S)] (possibly disconnected). The seed S has a **strong thin family** if there exist connected strict-palette hosts G with positive pairwise distinct literal S-degrees D_v such that min D_v tends to infinity and max D_v/T tends to zero simultaneously, where T is the total number of literal non-induced S-copies. A literal copy includes its vertex set and required labeled edges/arcs; it has exactly a(S)=|Aut_col(S)| embeddings.

Assume S has a strong thin family. For every outside vertex w and every actual vertex color c of S, require that all cross edges/arcs from w to source vertices of color c, if any, have the same edge/arc label and direction relative to the old endpoint. Write sigma_w for the resulting partial map from old vertex colors to cross label/direction. Its domain may be empty; different w of the same actual new color may have conflicting maps.

The first version of the theorem assumes that the actual vertex palettes of S and W are disjoint. More generally, they may overlap under the following **side-orbit test**. Label the intended sides by chi0(x)=0 for x in S and 1 for x in W. Construct a finite relation on types (side, actual vertex color), with exactly the following allowed edges/arcs:
- Within side 0, allow all edge labels of S between any actual colors occurring in S, in either direction for oriented graphs. This conservative support is sufficient for arbitrary strict-palette seed hosts. If all seed hosts are additionally known to use only edge-color/end-color types of S, the support may be restricted accordingly.
- Within side 1, allow exactly the edge-label/endpoint-color types occurring in W.
- Across sides, allow exactly the cross edge-label/endpoint-color types occurring in F, with the indicated old/new side and direction.
For undirected graphs include both endpoint orders in the relation; for oriented graphs preserve the ordered arc endpoints. The relation need not be a simple graph; it is only a test on two-side color assignments. A valid assignment chi:V(F)->{0,1} must assign each vertex to a side containing its actual color and every required source edge/arc to an allowed type. Require every valid assignment to belong to the orbit O={chi0 composed with alpha : alpha in Aut_col(F)}. This includes the unique-assignment condition and automatically holds for disjoint actual vertex palettes.

**Theorem.** Under these assumptions, F has a strong thin family. There is no condition on W's connectedness, degree sequence, internal labels/orientations, number of marked vertices or attachment multiplicities. There is no seed projection or rigid anchor requirement. In particular any fresh-palette extension satisfying the individual cross-label condition is permitted, even with arbitrarily many nonattached vertices and mixed degree-two/leaf components. The construction also permits overlapping actual palettes when the finite side-orbit test holds.

An elementary sufficient condition for the side test with arbitrary overlapping vertex palettes is pairwise disjoint edge/arc label palettes of S, W and the cross edges, provided S has at least two vertices: S's connected edges force S into side 0, cross edges force their outside endpoints into side 1, and W paths from those endpoints cannot cross sides. Each W component has a cross edge since F is connected. Empty internal W palette is allowed. Hence even patterns with one actual vertex color can be covered by an edge-palette-separated cut.

## 1. A symmetric finite marked-block template

Let A be the set of vertices of W with nonempty sigma_w. Every connected component of W meets A, by connectedness of F. For x in W let dist_W(x,A) be the shortest underlying path length to A (zero for marked vertices). For each actual color c of W put
```
h_c = max_{x in W, color(x)=c} dist_W(x,A),
h = max_c h_c.
```
These are finite nonnegative integers even when W is disconnected.

We construct a finite colored template R with blocks that are induced copies of W, every vertex appearing in every source role of its own actual color in two different blocks, a block/vertex incidence graph of girth greater than 4h+4, and a color/edge-label preserving automorphism group transitive on blocks **with their role labels**. The symmetry must include both layers of blocks, not merely each layer separately.

Let the free generators be a_(l,x), l=1,2 and x in V(W). A finite quotient H in which every nonempty reduced word of length at most L=4h+4 survives exists by the following direct construction. On the finite set of reduced words of length <=L, partial right multiplication by each free generator is an injective partial permutation; extend it to a permutation. A nonempty reduced word of length <=L sends the empty word to that word (each prefix stays in the set), so the generated finite permutation group separates all such words. Let pi be the homomorphism from the free group to H. Let tau exchange the two layer indices of the free generators, fixing role x. Take G to be the finite image of
```
g -> (pi(g), pi(tau(g))) in H x H.
```
No nonempty reduced word of length <=L dies in G. Interchanging coordinates induces an automorphism theta of G taking a_(1,x) to a_(2,x) and conversely (write a for their images).

The vertices of R are (actual color c, g), g in G. Block (l,g) uses vertex (color(x), g a_(l,x)) for role x. All its roles are distinct, since two same-colored different roles have different generator images. Every vertex occurs once in each source role of its color in each layer. The bipartite block/vertex incidence graph has no simple cycle of length <=L: each generator labels a matching of incidences (one per block and one per vertex of that color), and a simple cycle yields a nonempty freely reduced alternating word of its length equal to the identity. Insert exactly the colored edges/arcs of W within every block. Blocks intersect in at most one vertex (no incidence four-cycle), hence the graph is simple, the labels and orientations are consistent, and each block is induced. Left translations of G act transitively on blocks of a given layer, preserving roles. Theta acts on vertices and blocks while interchanging layers and preserving source role x. These give the asserted transitivity on role-labeled blocks. We need not restrict to a connected incidence component or demand R connected.

Each block S0 determines a **configuration** of marked vertices: at the vertex corresponding to each a in A put the map sigma_a; all other vertices of R have the empty map. Denote this configuration by C_(S0). Each is realizable by an embedding of the entire W inside S0. Configurations (including repeated equal configurations if any) are in one automorphism orbit, preserving actual colors and assigned maps.

## 2. Support separation of marked configurations

The following fact is the key new witness.

**Lemma.** For any distinct vertices v,w of R, there is a configuration for which an eligible embedding of W containing one of v,w exists, while no eligible embedding of any connected component of W containing the other vertex exists. Here eligibility means preserving actual colors, all required edges/arcs, and satisfying sigma_x subset C(image(x)) at every source vertex x. The assertion for a component refers to the same restriction on its marked positions.

Proof. Relabel v,w if necessary so that h_{color(v)} >= h_{color(w)}. Put t=h_{color(v)}, u=h_{color(w)}. Choose source role x of color(v) at distance t from A. There are two blocks S0,T0 containing v in that same role, in the two layers.

Any eligible embedding of a connected component containing w must put some marked source vertex at a configured marked vertex at underlying distance <=u from w: take a shortest source path from the preimage of w to A, which exists in that component. Thus if a configuration has no configured marked vertex within distance u of w, such an embedding is impossible.

If t=0 then u=0, and x is marked. Both blocks contain v in a marked role, and at most one contains w. Choose the other; its whole-block embedding contains v, and w is not configured. This proves the assertion.

If t>0, v is unmarked in both blocks. Every configured marked vertex r of S0 or T0 has distance at least t from v in R (infinite distance is allowed). Indeed, a shortest underlying path of length <t between two vertices of a block would have to remain inside the block: a segment leaving and reentering it at different vertices yields an incidence walk avoiding that block, hence a simple incidence path of length <=2h joining those two vertices, and with the two edges through the block forms a cycle of length <=2h+2. This violates the girth. A shortest path cannot leave and return to the same vertex. Inside the block, the source distance from x to every mark is >=t, including marks in a different component. So the claimed lower bound holds.

Suppose both configurations have a marked vertex within distance u of w. Let r_S and r_T be such vertices in S0,T0 respectively, and choose underlying paths of length <=u from them to w. They yield incidence walks of length <=2u each by replacing an edge with its two incidences in its unique block. Remove loops to obtain simple incidence paths. Since the blocks intersect only in v, which is not marked there, r_S,S0,v,T0,r_T is a simple incidence path of length four. The union of these three paths has at most 4u+4 edges, hence is a tree (it is connected and girth exceeds this number). In a tree the unique path from r_S to r_T passes through v, so at least one of the two paths to w contains v. The corresponding original incidence walk and thus original underlying graph path contain v as a vertex. Its length is at least t+1, since r_S or r_T is at distance >=t from v and w is distinct from v. This contradicts u<=t. At least one of the two configurations therefore has no mark within distance u of w. Its block embedding of the entire W contains v and is eligible. QED.

This proof works for arbitrary disconnected W: it only needs distances within the source component and the fact that every component has a mark. It uses no homomorphism or automorphism constraints on eligible copies of W beyond the specified maps.

## 3. Uniform extension rows from many template copies

For each integer d>=2 take M=d+1 pairwise disjoint copies of R. They form the new induced subhost. Let the finite index set I consist of all choices of d distinct copies among the M and one marked-block configuration in each chosen copy. The unchosen copy has no configured marks. For each i in I we will choose a connected seed host G_i, with no old-old edges between distinct seed hosts.

For the old component G_i, connect every vertex in it of actual color c to every configured vertex in its selected copies whose assigned map has c in its domain, with exactly the specified cross label/direction. Make no other cross edges. The per-vertex compatibility assumption ensures these are legitimate simple graph edges/arcs. Distinct old components may assign different maps to the same new vertex; their endpoints lie in disjoint components, so there is no conflict.

First count embeddings with the intended side assignment. Their restriction to S is an embedding into exactly one G_i because S is connected. For any fixed such embedding, an outside assignment extends it if and only if it is an eligible embedding of W into the new subhost with that row's configurations. Required old edges depend solely on actual old colors and the assigned maps, not on the images or multiplicities of the old source vertices. Nonedges impose no conditions. Every component of W has a mark, hence its image lies within one selected copy of R, since there are no edges between copies. It may share a selected copy with other components; injectivity is imposed on the entire W. No assumption of separate occupancy of source components is made.

Let E_d be the number of these eligible embeddings of W. It is the same positive integer for every row i: permute the copies and use the role-preserving block symmetries independently in each selected copy to carry any row's configurations to any other. In particular E_d>=d by placing all of W in the chosen block of any one selected copy. For a new vertex z let e_i(z) count eligible embeddings containing z, with p_i(z)=e_i(z)/E_d. Thus
```
0 <= e_i(z) <= E_d,
p_i(z) <= |V(W)|/d.
```
The latter bound follows because the d selected configured copies are interchangeable by automorphisms preserving the assigned maps: the expected number of source W vertices landing in each selected copy under the uniform distribution on eligible embeddings is exactly |W|/d. The probability of containing a particular vertex in that copy is no greater. An unselected copy has probability zero.

All columns (e_i(z): i in I) are nonzero and pairwise distinct, even in their supports. For each z choose a block containing it and select that configuration on its copy: the entire W has an eligible block embedding containing z. If z,z' are in different template copies, select the former's copy but omit the latter's and choose a positive configuration. If in the same copy, use the support-separating configuration of Section 2; select that copy and any other d-1 copies/configurations. One vertex is positive by a whole-block embedding of W; the other cannot occur because the component containing it would have to admit an eligible embedding there. This is the new separation mechanism: no individual local graph degree distinctness is needed, and mixed occupancy of disconnected source components causes no difficulty.

## 4. Literal counts and side orbit

For disjoint palettes every F embedding has the intended side assignment. Under the general side-orbit hypothesis every F embedding has a valid assignment, because the host edges respect the finite allowed relation; hence its assignment belongs to O. Conversely all orbit assignments occur, since precomposing any intended-side embedding by an automorphism realizes the corresponding assignment. For a fixed orbit assignment, this precomposition bijects the intended-side embeddings with the embeddings of that assignment, preserving the literal vertex set and whether it contains any fixed host vertex. Thus total embedding counts and vertex-incidence embedding counts are exactly |O| times their intended-side versions.

Put T_i=T(S,G_i), D_i(v)=D(S,G_i,v), and
```
K = |O| a(S) E_d / a(F)
  = a(S) E_d / |Stab_Aut(F)(V(S))|.
```
The second equality is orbit-stabilizer; the first is sufficient for counts. With disjoint palettes |O|=1. Dividing embedding counts by a(F) yields exactly
```
T(F,H) = K sum_i T_i,
D(F,H,v) = K D_i(v)                 (old v in G_i),
D(F,H,z) = K sum_i p_i(z) T_i        (new z).
```
No integrality of K separately is required; these are exact integer literal counts.

## 5. Superincreasing components and all degree comparisons

Enumerate I as 1,...,m. For fixed d choose each G_i sequentially from the strong thin seed family with
```
epsilon_i = max_v D_i(v)/T_i < 1/(2 E_d),
min_v D_i(v) > (E_d+1) sum_{j<i} T_j,
min_v D_i(v) >= d.
```
All finitely many requirements are possible simultaneously. In particular T_i > E_d sum_{j<i}T_j for i>1. Divide the new F-degrees by common K>0 for comparisons.

Old-old: within components inherited from irregularity; between components the minimum bound exceeds all earlier degrees.

New-new: the coefficients E_d p_i(z)=e_i(z) are integers in [0,E_d] and their columns differ. At the largest differing index j, the nonzero integer difference times T_j exceeds in absolute value the sum of all earlier differences, by superincrease. Hence dot products are distinct.

Old-new: for any z let j be the largest index with e_j(z)>0 (exists by positivity). Then its scaled degree >=T_j/E_d, exceeding every old degree in G_j by epsilon_j, and exceeding all earlier degrees by superincrease. Its scaled degree is at most sum_{i<=j}T_i, because p_i(z)<=1, which is strictly below the minimum of any later component. Thus no collision. All degrees are positive.

## 6. Connectivity, palette and strong thinness

All old components are connected. Any two old components share connectivity through a third one: choose one selected copy and configuration from the first row and a distinct selected copy and configuration from the second (possible since d>=2); a row selecting both with those exact configurations and any other d-2 choices exists. It shares at least one actual configured marked vertex with each of the two original rows. Because every old G_i contains each old color of S and every configured map is nonempty, such a vertex has an old neighbor in both components, so joins them. This proves connectivity of the old components in the full host.

Every new vertex lies in some block in its copy of R. Its source connected component within that block contains a mark, and its path inside the block to this mark connects it to some old component selecting the block configuration. This also handles R disconnected. Thus H is connected (weakly for oriented graphs). All actual colors/edge labels used are from F; a positive F-copy count realizes all of them.

As d tends to infinity, old normalized degrees are at most 1/(2 E_d), and new normalized degrees at most |W|/d. Since E_d>=d these tend to zero. Old degrees are at least Kd, and any new degree is at least K T_j/E_d >= (|O| a(S)/a(F)) d, for some positive row j. Thus the minimum tends to infinity. Host orders are unbounded because the sum of normalized degrees is |V(F)|. This proves the theorem.

## 7. Consequences and limitations

- Every connected strong thin seed may be extended by arbitrary fresh-palette vertices and edges, as long as each individual outside vertex has consistent required cross labels/directions to each actual old color. In particular arbitrary repeated leaves, pendant trees or cyclic motifs, with shared new colors and arbitrary attachment multiplicity, can be added simultaneously; outside components need not be connected or all directly attached. Iteration is valid because strong thinness is preserved.
- This includes the earlier dominating-layer theorem without its dominating condition. The former direct complement construction can be much smaller; the present high-girth marked-block construction is an existence proof and not an efficient order bound.
- The side-orbit criterion gives edge-palette-separated cuts and genuinely overlapping actual vertex palettes. It is a finite sufficient condition, not a necessity. If the seed projection is known to constrain edge types, the relation may use that tighter support.
- Strong thin seeds are available from the earlier sparse-tag constructions for all connected minimum-degree-three patterns, the qualifying min-degree-two patterns, and the no-degree-two patterns (as well as other proved seed classes where both limits hold). The construction handles many mixed degree-two/leaf patterns beyond these classes, including repeated same-color nonattached outside vertices. No new complete original count is asserted.
- A single outside vertex requiring incompatible cross labels to the same old actual color, or a cut whose side assignments escape the stated orbit, is not covered. Arbitrary totally colored connected patterns remain open in this work.

## 8. Exact finite diagnostics

Run python3 sims/compatible_extension_agent81.py from the dossier directory (imports leaf_extension_agent81.py). The checker uses small translation/reflection-symmetric cyclic templates with two mirrored layers, verifies exact embedding extension totals, local support-distinct columns, and entire literal host counts for connected/disconnected W, repeated outside colors, multiple conflicting cross signatures at different marked vertices, oriented edges, overlapping palettes, and a two-element side orbit. It includes a nonforced-side negative control. These small cyclic templates need not satisfy the high-girth sufficient condition; the finite tests check the count mechanism and incidence columns directly, not the general high-girth proof. Local PASS: 10 full literal host censuses, 280 vertices, 264 F-copies, 40 seed copies, 58 extension totals summed over tests; 36 local vertices, 216 configuration rows, 108 positive support-distinct outside columns.
