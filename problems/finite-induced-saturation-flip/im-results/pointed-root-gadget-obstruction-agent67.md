# Finite pointed C_t-saturation at the exact minimum-degree root

Agent 67, 2026-12-15. Author-level constructive theorem for [#6619](https://github.com/FlareZ123/sniper/issues/6619), with direct relevance to the singleton component in the full-host next-separator branch. Independent review and scoped priority pending. **This is not a fully C_t-induced-saturated host.** Sections 1–9 prove the root-only counterconstruction; section 10 strengthens it to protect every pair meeting the entire closed neighborhood of the root. Thus even all separator-touching flip constraints and the row-only/high-local-independence dichotomy do not by themselves exclude this configuration.

## 1. Statement

Let t>=2, q=6t, r=2t, N=16^t, and C_t be the paired-incidence graph of [the minimum-boundary proof](neighborhood-deficit-critic.md): N binary-vector rows X; 2q signed-mask columns Y; q masks arranged in r independent binary planes. There exists a finite simple C_t-free graph G with a designated vertex x such that:

- S=N_G(x) is independent and |S|=2q-2.
- B=V(G) minus (S union {x}) induces a connected graph.
- For every z in S, G-xz contains an induced C_t. For every y in B, G+xy contains an induced C_t.
- x is the unique vertex whose neighborhood independence number is less than N/2-1. Every B vertex has an independent set of N/2-1 neighbors, and every S vertex has one of N/2 neighbors.

In particular the exact singleton-separator configuration and every pointed flip constraint are jointly consistent in finite graphs. Any proof excluding a minimum-degree root in a **fully** saturated host must exploit additional information from flips not involving x (or other genuine global constraints). The theorem does not assert such global flips are saturated and does not settle Problem 8.1.

The proof is finite, explicit by a finite permutation-cover algorithm, and works for all t>=2. Its huge order is not optimized.

## 2. Local templates and profiles

Fix an abstract independent S of size m=2q-2, a root x adjacent to all of S, and prospective B vertices nonadjacent to x. Give every B vertex a profile P subset S, meaning its exact set of neighbors in S. Restrict |P|<=q-1. Call a B vertex *tight* if |P|=q-1.

In every template identify the original C_t root row with the zero vector, so its q adjacent columns are the root signs of the q masks. The selected columns from S are assigned distinct specified labels. Profiles of the other row vertices are EXACTLY their adjacency sets among those selected S labels, with no neighbors in unused S. Nondistinguished B columns always have profile empty. The B edges of a template are precisely the incidences of its original C_t, restricted to its B ports.

**Deletion template D_z (z in S).** Choose any q-set T subset S minus {z}, identify it with the q root signs, and identify z with the sign opposite one specified w in T. The selected S support U=T union {z} has q+1 labels. The B ports are N-1 nonroot rows and q-1 remaining columns. In a nonroot row the number of differing masks from root is even and at least two (every active plane changes exactly two masks). Its selected S weight is q minus that number, plus one iff the mask of w differs. Thus all row profiles have size at most q-1, and exactly two rows are tight (the two near rows differing on the mask of w and one of its two plane partners). All row profiles are nonempty (indeed at least r). With root x and U, this is a C_t after deleting xz.

**Addition template A_y (y in B).** Choose a (q-1)-set T_y subset S minus P_y, identify its labels with all but one root sign, and identify the remaining root sign with the distinguished B column y. Its opposite and the q-1 other opposite signs are B column ports of empty profile. The B ports are N-1 nonroot rows and q+1 columns, including y. The q-1 masks represented in T_y span the entire row space (removing one mask from a full plane triple leaves a basis of that plane). Thus no nonroot row sees all of T_y, and every row profile has size <=q-2. Every row profile is nonempty, with at least r-1 selected neighbors from the intact planes. With root x and T_y this is a C_t after adding xy. The distinguished y has exactly N/2-1 B neighbors within the template; all its other B columns have N/2 B neighbors.

The B-induced graphs of both template types are connected. In D_z each nonroot row sees at least one of the q-1 B columns: their masks span, and the original root sees none of them. Any two B columns have different masks and share N/4 B row neighbors. In A_y the pair y and its opposite ensures at least one B neighbor; every nonroot row has a further B neighbor because T_y spans. Different-mask B columns have common B rows, and their different-mask graph is connected.

## 3. Finite base incidence system: control of tight neighbors

We build a finite bipartite incidence multigraph of variable nodes (B-vertex types with actual base identities) and gadget nodes (templates with individually labeled ports). Every incidence edge is labeled by the corresponding template port. Several ports may use the same base variable node; the high-girth cover below will separate them. The type of a variable node is its profile P.

Begin with at least one variable node for every subset P of S of size <=q-1. No new tight nodes need to be created after this initialization. Designate an empty-profile representative e.

1. For each tight base node y, form its addition template with the unique T_y=S minus P_y. Assign every nonroot row port to a fresh nontight base node of its prescribed profile, unique across all row ports of these tight-node templates. For nondistinguished B columns use e (or any empty-profile node). The distinguished port uses y.
2. Form one deletion template D_z for each z in S. Assign each row port to an existing representative of its profile, and assign each B column port to a fresh empty-profile node, unique across all deletion-column ports.
3. For each nontight base node y now present, form its own addition template, as follows. In the already constructed templates a nonempty-profile nontight node can have at most one tight neighbor: it has at most one row occurrence in a tight-node addition template, whose only possible tight neighbor is the distinguished column. As a deletion row its B neighbors are empty-profile columns. An empty-profile node is never a row port (all row profiles are nonempty), and can have at most two tight neighbors, both from its unique possible deletion-column port. It has no tight neighbors in addition templates. Therefore at most two tight-neighbor profiles need be avoided when choosing T_y. Since |P_y|<=q-2, there are at least q choices of a (q-1)-subset of S minus P_y, and q>=12. Choose T_y different from each profile of a tight neighbor of y in the templates already constructed. Assign the nonroot row ports to existing nontight representatives of the required profiles, and the nondistinguished columns to e. All profiles needed have representatives by initialization. No additional variable nodes are needed.

The last step introduces no edges incident to a tight B vertex, because all of its B ports, including its distinguished node, are nontight. Tight nodes never have tight neighbors: they occur only as their own distinguished column or as deletion rows. Consequently the completed finite base system has the following two properties, counting actual neighbor ports rather than merely distinct profile types:

(i) Each variable node has at most two tight B neighbors across all its template incidences.
(ii) For every variable node y, no tight neighbor of y in any incident template has profile T_y.

Both remain true in an arbitrary cover of the incidence multigraph, because a lift has exactly one incidence of each port of its base node. For a tight y, (ii) is automatic as it has no tight neighbors. The unique designated incidence of y with its own addition gadget is also preserved.

All variable nodes and templates can be taken in one connected base incidence multigraph: every addition template contains e as a nondistinguished B-column node, and each deletion template is joined to variables that themselves have addition templates.

## 4. A finite high-girth cover (elementary proof)

Let L=2(N+2q)+2. Any finite incidence multigraph has a finite graph cover with no cycle of length <=L. Here is a constructive argument, including for parallel base incidence edges.

Give each unoriented base edge a distinct free generator, and each reverse orientation its inverse. On the finite set of reduced words of length <=L, right multiplication by a generator followed by reduction is a partial injection whenever the result remains in this set. Extend this partial injection to a permutation of the set. Use its inverse for the reverse generator. Every nonempty reduced word of length <=L acts nontrivially: starting at the empty word, its successive prefixes remain in the ball, so the resulting permutation takes the empty word to the actual nonempty reduced word.

Let Gamma be the finite group generated by these permutations. Make a cover with vertices (v,g) for base nodes v and g in Gamma; an oriented base edge e from u to v with permutation g_e lifts to an edge from (u,g) to (v,g*g_e). Each base edge is a matching of the corresponding fibers, with reverse orientation given by g_e inverse. A nonbacktracking cycle of length <=L would project to a nonbacktracking closed walk whose generator word is reduced and nonempty. The product cannot be the identity, so the lift cannot close. This also excludes 2-cycles from parallel incidence edges. A connected component of this cover still covers the connected base by path lifting. Use any one such component.

The lifted gadget nodes now have distinct variable nodes at their ports. Two gadgets share at most one B vertex (otherwise a 4-cycle). Assign each lifted variable its base profile and each lifted gadget its specified template graph on its ports.

Define G on x, S and these lifted B vertices. S is independent; x is joined exactly to S; S-B adjacency is membership in the assigned profile. B-B adjacency is the union of the template edges. A pair of B vertices belongs to at most one template, so the induced B graph on each template is exactly its specified incidence graph. The connected cover and connected B-template graphs ensure G[B] is connected.

Each deletion template occurs at least once, giving the required witness for xz. Each lifted B vertex has exactly one designated occurrence in an addition template, giving the required witness for xy. In particular every y in B has N/2-1 independent B neighbors; each z in S has N/2 independent B neighbors from a lift of D_z. Root x has independent neighborhood size 2q-2 < N/2-1. This proves all pointed assertions **provided G is C_t-free**. That is the main remaining proof, given next.

## 5. Localization of small subgraphs of B

On any set of at most h=N+2q B vertices, restrict the lifted incidence graph to those variable nodes and all incident gadget nodes. It is a forest: a cycle would alternate distinct B vertices and gadget nodes and have length <=2h<L.

The co-occurrence graph on these B vertices, with an edge whenever two belong to a common gadget, is obtained by replacing each gadget star in this forest by a clique. Every 2-connected subgraph of this co-occurrence graph lies within one gadget. Indeed, expand the edges of a connected subgraph to their length-two paths in the incidence forest. If more than one gadget node occurs, a B vertex between two gadget nodes in the resulting tree is a cut vertex of the subgraph: both sides contain a further subgraph vertex, and every graph edge follows its unique incidence path. Thus a subgraph with no cut vertex and at least three vertices lies within one gadget.

In particular every C4 of the actual B graph lies in one gadget. If two B vertices have at least two common B neighbors in a putative induced target copy, the resulting four-cycles put the two vertices and every such common neighbor in the same unique gadget (a pair lies in at most one gadget).

For any collection of k>=4 target columns in B, consider their different-mask graph: connect two if they have distinct masks. This is a complete multipartite graph with parts of size at most two, and it is 2-connected (deleting any one vertex leaves at least three vertices in at least two parts). Two distinct-mask columns share N/4 target rows. After discarding any S rows and the possible root, there are still at least two common B rows in all the applications below. Thus every edge of the different-mask graph is a co-occurrence edge by the C4 argument. All k columns lie in one gadget. Moreover every selected B row with at least two B-column neighbors lies in that same gadget: those neighbors have different masks, and a C4 with another common B row forces localization.

## 6. Exclude an induced C_t containing x

Suppose G contains an induced target with x. Since deg(x)=2q-2<N/2, x maps to a row. Its q selected neighbors all lie in S; every selected S vertex is adjacent to x, hence a column. The remaining q selected columns lie in B, one opposite sign of each mask; the N-1 other rows all lie in B. Every other row differs on at least two masks and therefore sees at least two B columns. Section 5 puts all these B vertices in one gadget.

In a gadget's bipartite graph the target B columns lie on the same side, as every distinct-mask pair has common B rows. They cannot lie on its row side, because then their common B rows would be gadget columns, of which there are at most q+1<N/4. Hence they lie on the gadget column side, and all N-1 B target rows occupy all gadget row ports.

A deletion gadget has only q-1 B columns, too few. In an addition gadget there are q+1 B columns, but the distinguished y has only N/2-1 neighbors among all B rows; a target B column here must have N/2 such neighbors (x is nonadjacent to B). Thus all q nondistinguished columns must be used. The selected q S columns each need N/2-1 neighbors among the gadget rows. Those rows have S profiles supported on T_y of size q-1, so at most q-1 S labels can qualify. Contradiction.

## 7. Exclude an induced C_t avoiding x: small B-column cases

Let k be its number of columns in B. Since |S|=2q-2, k>=2 and at most k-2 of its N rows can lie in S. Every B row has at most q-1 neighbors in S, so it must have at least one selected B-column neighbor. Write d_i for the number of target rows with exactly i B-column neighbors, including rows in S. Then d_0<=k-2 and the total B-column degree is kN/2. Hence
    kN/2 >= d_1 + 2(N-d_0-d_1),
    d_1 >= (2-k/2)N-2d_0.
At least d_1-(k-2) of these are B rows and are tight: each has q-1 neighbors in selected S columns, exhausting the allowed profile size. Their incidences with the k B columns total at least (2-k/2)N-3(k-2), whereas property (i) bounds the total by 2k. For k=2,3 and N>=256 the lower bound is strictly greater than 2k. Contradiction.

## 8. Exclude an induced C_t avoiding x: k>=4

Section 5 localizes its k B columns and all B rows with at least two B-column neighbors in one gadget. For distinct-mask columns their common B rows number >=N/4-m>q+1. Therefore their localized columns cannot lie on the gadget row side: otherwise all these common neighbors would be gadget columns, too few. By connectedness of their different-mask graph, all k columns are gadget column ports; every localized B row is a gadget row port.

**Recover all literal column labels.** Fix any target column s in S. At most one of the k B columns is opposite s; every other one has N/4 common target rows with s. As k>=4, their sum of common-neighbor counts is at least 3N/4>N/2=deg(s). Thus some pair of B columns a,b has a common row neighbor also adjacent to s. The three affine equations defining this triple intersection in the target row space are consistent and have rank <=3. Its size is at least N/8. Since N/8>m (t>=2), at least one such row is in B. It is localized in the gadget and its literal S profile contains s. Hence s belongs to the gadget's selected S support (T_y for addition, U_z for deletion).

It follows that all 2q target columns lie among the gadget's own column labels (its B column ports plus its selected S support), a set of exactly 2q. They therefore coincide exactly. In particular k is q-1 or q+1, so k>=11.

**Recover the full affine row code.** With these fixed literal column labels, the original gadget's C_t and the proposed induced C_t each give an affine subspace of F_2^(2q) of dimension 4t, consisting of the N distinct adjacency words of all rows. (The masks span; signs provide an affine translation.) Two such affine subspaces, unless identical, intersect in at most N/2 words.

There are more than N/2 common words here. Indeed let K count the neighbors of a uniformly chosen target row among its k B columns. Each column has marginal 1/2; distinct masks have covariance zero and opposite signs covariance -1/4. Thus E K=k/2 and Var(K)<=k/4. By the elementary squared-deviation bound,
    Pr(K<=1) <= k/(k-2)^2 <= 11/81.
At most m target rows belong to S. Since m/N<=22/256, more than N/2 target rows are in B and see at least two B columns. Every such row is a gadget row port with EXACTLY its original template adjacency word on all 2q recovered columns: B edges are literal template edges and S adjacency is its fixed profile. The words are distinct. Hence the two affine row codes coincide.

The proposed induced C_t must realize the gadget's omitted root adjacency word. In a deletion gadget that word has q neighbors in S (the q root signs T), impossible for a B vertex of profile size <=q-1, and impossible for a vertex in the independent S. In an addition gadget the omitted word has q-1 neighbors in S, exactly T_y, and a neighbor at distinguished B column y. A B vertex realizing it would be tight with profile T_y and adjacent to y, contrary to property (ii). Again an S vertex cannot realize it. This final contradiction excludes every induced target avoiding x.

The inequalities used above follow at t=2 from q=12,N=256,m=22: N/8=32>22, N/4-m=42>13, and 11/81+22/256<1/2. They persist as N multiplies by 16 and q,m grow linearly.

## 9. Consequence for the research route

This establishes the existence of finite **pointed** C_t-saturated, C_t-free hosts with the exact minimum-degree root and independent separator S, for every t>=2. The same statement transfers to the complementary target and host by complementing all adjacencies, reversing additions/deletions.

This is not a counterexample to A120/A28's global results or to the conjectured full-host obstruction: those require all pair flips, which were not imposed here. It does establish a concrete limit of the incident-root method. The new [row-pool lower bound](root-witness-spread-agent67.md) is consistent with the construction's large, mostly distinct gadget row pools. Section 10 goes further, imposing every pair flip meeting S union {x}; the first unresolved class is then the internal B-B flips. In particular one cannot derive nonexistence of a pointed root by further analysis of its incident witnesses alone.

Proof is analytic and constructive, not an exhaustive finite-host computation. Small exact tests can check the profile identities, cover mechanism, localization arithmetic and code dimensions; no claim that the enormous full cover was instantiated or exhaustively checked. Independent review requested.

## 10. Stronger theorem: every flip meeting the closed neighborhood can be protected

The same construction can be extended to ensure **every pair with at least one endpoint in S union {x} is saturated**, while all the conclusions of section 1 persist. Thus even imposing all internal separator additions and all S-B additions/deletions cannot alone exclude the singleton-separator branch. The first unprotected class is now B-B pairs.

Here is the complete extension. Keep the profile cap, tight-neighbor properties and incidence cover construction. Add two types of templates.

### 10.1 Separator-to-B flip template E_(s,y)

For every s in S and every base B variable y, choose an original C_t column labeled by s and a row labeled by y such that their original incidence bit is 1 minus the indicator of s in P_y. This is possible since every column has both neighbors and nonneighbors. Only s is selected from S; all N target rows are B ports, including distinguished y, and the other 2q-1 columns are B ports.

For each ordinary row port assign its exact S profile within {s}: empty or {s}. The distinguished row has its already assigned P_y, whose s-bit is wrong by design. All B column ports have empty profile. B-B edges are exactly the original target edges. Thus this template with s induces C_t after toggling sy, and before the toggle all its literal row words are correct except the distinguished word, whose s-bit is flipped. Call the latter row port anomalous. The selected S support is {s}. The B-template graph is connected: every row has at least q-1 B neighbors, and different-mask columns have N/4 common rows.

### 10.2 Internal separator addition template J_(s,t)

For each unordered pair of distinct s,t in S (choose a fixed orientation), label one target row by s and one of its adjacent columns by t. Only these two S vertices are selected. Use N-1 other rows and 2q-1 other columns as B ports. B row profiles are exactly empty or {t} according to their t-incidence; B column profiles are exactly empty or {s} according to their s-incidence. No other S adjacency is assigned. B edges are literal target edges. Then adding st creates C_t on these selected vertices; before the flip the only wrong pair is st. The selected S **column** support is {t}; the original s row is omitted from the B row ports. The B-template graph is connected: every B row has at least q-1 B neighbors and different-mask B columns have at least N/4-1 common B rows.

### 10.3 Allocate ports without losing the two tight-neighbor invariants

In the base-system construction of section 3, after creating the tight-node addition templates and deletion templates, create E_(s,y) for every tight base y and s in S. Use existing empty/singleton-profile representatives for the ordinary rows, and FRESH empty-profile nodes for every B column port of these templates, distinct also from the fresh deletion-column nodes. All tight nodes were already created at initialization; no new tight nodes occur. This is a finite expansion of the variable set.

Now choose T_y and create the root addition templates for all nontight nodes as in step 3 of section 3. The same tight-neighbor count holds: a nonempty-profile nontight node can acquire a tight neighbor only as a row in one of the tight-node root-addition templates, where its sole possible tight neighbor is the distinguished column. Its ordinary row occurrences in the new E templates introduce no tight neighbors, because the tight distinguished y is also a row. An empty-profile node may be an ordinary row in E, again with no tight neighbors there; in a special column occurrence it belongs to at most one deletion or tight E template, giving at most two tight neighbors. Tight nodes have no tight neighbors. Hence at most two forbidden tight-neighbor profiles per y, and T_y can still be chosen as in section 3.

Finally create E_(s,y) for every nontight base y and s, using existing ordinary row and column representatives, and J_(s,t) for every unordered separator pair, also using existing representatives. All their B ports are nontight, so they introduce no tight neighbors. No new variable nodes are needed. Both properties (i),(ii) of section 3 hold across the entire expanded incidence system. Its base and connected high-girth cover remain connected; the new gadget B graphs are connected too. The designated E port of every lifted y exists for each s, and every J template has a lift. Thus all flips meeting S union {x} have the asserted witnesses.

### 10.4 H-freeness survives the expanded gadget types

Repeat the localization argument of sections 5–8, with the following explicit changes. All gadget B column counts are now at most 2q-1, and B row counts are N or N-1. The numeric bound N/4-m>2q-1 holds for t>=2 (42>23 at t=2 and grows thereafter). Also N/8-m>1 (10>1 at t=2).

**Target containing x.** Its q B columns and N-1 B rows still all localize to one gadget, with their roles agreeing with its row/column roles: if reversed, two distinct-mask columns would have N/4 common B rows inside a set of at most 2q-1 gadget column ports. For original A,D types the old contradiction applies. In E and J types, every regular B row has S profile supported on just one label; only the one anomalous E row may have further S neighbors. A selected S column outside that single label has at most one neighbor among the gadget rows. But every one of the q selected S columns in a target containing x must have N/2-1 B row neighbors. Thus q distinct S labels cannot be supplied by an E or J gadget.

**Target avoiding x, k=2,3 B columns.** The previous small-k counting contradiction uses only the profile cap and property (i), which are unchanged.

**Target avoiding x, k>=4.** Distinct-mask column co-occurrence still localizes all k columns and every B row with at least two selected B-column neighbors to one gadget. Its columns must be gadget column ports, by N/4-m>2q-1. For a selected S column s', section 8's triple-intersection argument yields at least N/8-m>1 B rows adjacent to s' and two B columns, hence localized. At least one is a regular row, because at most one E row is anomalous. Thus s' belongs to that gadget's selected S-column support. For E and J the support has one label and B column count is 2q-1, so once again the set of all 2q literal target columns is exactly the original gadget column set.

For code recovery, k is now q-1, q+1, or 2q-1, always >=11. The variance bound from section 8 applies unchanged. Discarding all S rows, all rows of B-column degree <=1, and the possible one anomalous E row still leaves more than N/2 literal row words of the original gadget code:
    1 - 11/81 - 22/256 - 1/256 > 1/2.
Hence the two affine row codes coincide.

For original A,D types use the previous missing-root-word contradiction. For E type, consider the original correct word of distinguished y. It has at least q-1 B-column neighbors. Any B vertex realizing it in the target must localize to a row port of this same gadget. All ordinary row words are distinct from this word, and the distinguished word has its s-bit wrong. No S vertex can realize it either, because every B column has empty profile and this word has at least one B neighbor. For J type, consider the original word of omitted row s: it has at least q-1 B-column neighbors, so any realizing B row must localize to a gadget row port, all of which have different words. A realizing S vertex would have to be adjacent to t, impossible in independent S. Thus neither new type can contain the target.

This proves the stronger finite separator-protected construction for all t>=2, with no change to the degree or connectedness assertions. It is still not a fully saturated host. To settle the original problem by this route requires information about flips whose two endpoints both lie in the large component B. Neither additional incident-root profile counts nor even imposing all separator-touching witnesses suffices to force a contradiction.

### 10.5 Triangle-freeness and an explicit remaining global obstruction

The construction is triangle-free. The B-only part has no triangle: a triangle is 2-connected, so section 5 localizes it to one of the bipartite B-template graphs. Any B-B edge is between ports whose S profiles are disjoint. In an A template, the row profile lies in T_y disjoint from P_y, and other columns are empty-profile. In D and E templates all B columns have empty profiles. In J templates row and column profiles are supported on the different singleton labels t and s. Thus no triangle uses one S vertex. S is independent, and x has no B neighbors, excluding all other triangles.

The expanded construction genuinely leaves flexible B-B pairs, rather than merely failing to certify them. Suppose two empty-profile B vertices u,v do not share a gadget. They are nonadjacent. If adding uv created C_t, label its endpoints with u on the row shore (exchange u,v if necessary) and v on the column shore. Since u has empty S profile and is nonadjacent to x, all q of its target neighbors are B columns, including v and at least q-1 old neighbors. For every distinct-mask pair of target B columns there are at least N/4-m-1 common B rows other than u, even if x is selected (then x is a row not adjacent to B). Their C4s use only old B edges. The different-mask graph is 2-connected since there are at least q>=12 B columns, so all these columns localize in a single original gadget as in section 5. Take two of u's q-1 old column neighbors. They have distinct masks and a common B row other than u; the resulting C4 also uses only old B edges, forcing u into that same gadget. This contradicts non-co-occurrence with v.

Such an empty-profile pair can be ensured by taking the finite cover girth arbitrarily large. The connected base has a cycle (for instance parallel nondistinguished-column ports to e). Its finite connected covers also have cycles. A shortest cycle of length g is isometric for distances up to floor(g/2): a shorter path would yield a shorter cycle by the usual divergence/rejoining argument. Every cover vertex is within distance at most three in the incidence graph of an empty-profile variable (a variable's own A template contains e; a gadget is adjacent to a variable). Thus for g sufficiently large, two approximately opposite cycle vertices give empty-profile variables at incidence distance >2. These share no gadget. Their nonedge addition is flexible by the preceding argument. This is an explicit limitation of the high-girth method, not a claim about all finite hosts.
