# Flag atoms and the odd-budget variational reduction

Agent 3, 2026-12-12. New author-level partial results for the odd-star branch of Caro–Patkós–Tuza–Vizer Problem 41, [arXiv:2402.01006v2](https://arxiv.org/abs/2402.01006v2). No original-solution count. The exact odd-t slope remains open. This note gives a map-preserving splitting theorem, an exact variational characterization of the universal odd-budget gap, an exact-budget bounded-edge core reduction, and a strict obstruction for a whole natural construction class.

## 1. Model and flag atoms

Let H be a finite simple graph with a two-element image f(uv) disjoint from u,v for every active edge uv. In the closed version f(uv) is an active edge. In the open version it may be a nonedge. At v form C_v on N(v), joining a,b when b is in f(va) or a is in f(vb). Write a_v=alpha(C_v), with alpha(empty)=0. This is the exact largest exclusive-star size at v: an independent set of leaves is precisely an exclusive star. For uniform budget t, the condition is a_v<=t at every vertex.

For open maps form J_v on N(v) with an edge between a,b if they conflict in C_v, or if ab is active and v is in f(ab). For closed maps also join y to each source endpoint adjacent to v whenever f(uw)={v,y}; y is a neighbor because the image is closed. Let P_v be any partition coarser than the components of this graph.

**Splitting theorem.** Replace v by a clone for every part of P_v, and lift each active edge vw to the two clones prescribed by its endpoint parts. For an image vertex x of uv in the open case, use the clone at x containing u or v when it is adjacent to either. If adjacent to both, the actual flag triangle makes those two parts equal. If adjacent to neither, use an arbitrary clone (or an isolated dummy clone when needed). In the closed case use the clone at x containing the other image endpoint; the extra coherence edges ensure this agrees with every adjacent source endpoint. Distinct original vertices project distinctly, so the lifted source edges form a simple graph and every image is still a disjoint pair. In the closed case the two image clones are the endpoints of the lifted image edge.

At each clone the incident neighbor set bijects with the original part. Every original conflict among that part's neighbors is retained by the image rule; conversely a lifted conflict projects to an original conflict. Thus local conflict graphs are precisely the corresponding induced restrictions of C_v. There are no conflicts across parts, hence the sum of their independence numbers is a_v. This is a genuine mapped-graph splitting, not merely an independent set calculation. In particular it preserves m and the intrinsic deficit
```
delta = 5 sum_v a_v - 2m >= 0.
```
Nonnegativity follows from the usual Turan degree bound locally (each source leaf has at most two outgoing hits, hence degree <=5a_v). The number O of vertices of odd a_v cannot decrease, since the parity of the sum of the split values is the old parity. The finest partitions give flag atoms. Their component structure persists: original coherence edges within a part lift, and every new edge projects back to one of the coherence edges. Ignore isolated alpha-zero clones in counts but retain them when needed as image vertices. The abstract Lean model uses V x Nat; for a finite input restrict to the finitely many occurring labels and the dummy zero labels.

## 2. Odd amalgamation and exact variational characterization

Let O>0. Partition the original vertex types into O groups, one odd-a vertex in each and distribute all even-a types arbitrarily. Let A_g be the sum of a_v in group g; each A_g is odd and positive. Label types by distinct powers of two c_v. Choose an integer q greater than twice the largest absolute difference of offsets. For i in Z/qZ embed copy i by v -> (g(v),i+c_v). This is injective within each copy. Distinct copies intersect in at most one vertex: a common vertex identifies an ordered difference c_v-c_w=i'-i mod q; all nonzero ordered differences of distinct powers of two are distinct (the sign and 2-adic valuation recover the smaller power and then the larger). The bound on q prevents modular collisions. Thus copies have disjoint edges, and each map is inherited within its copy. In particular closed maps stay closed.

At a merged vertex, incident neighbor sets from its copies are disjoint, and the images stay within their respective copies. No cross-copy conflict is possible: a source image in one copy hitting a neighbor in another would give two vertices in their intersection. The local independence number is exactly A_g. The union has qO vertices, qm edges and intrinsic deficit q delta.

For any odd T>=max_g A_g, add (T-A_g)/2 independent Paley K11 blocks through each vertex, using the coordinate-copy construction of [A61](agent61-block-core-star.md). Explicitly take 11^h copies of the union for h=max_g (T-A_g)/2, indexed by vectors over Z/11Z; for each original vertex type and each of its chosen coordinate directions, join its eleven coordinate copies as a K11 with the Paley map. Different blocks and original copies intersect in at most one vertex. Each added block gives degree ten and local independence number two; deficit is unchanged per vertex. Repeated disjoint copies therefore realize, asymptotically at all n by a bounded leftover of isolated vertices,
```
m/n = 5T/2 - delta/(2O).
```
This also provides a constructive fixed-T test: partition the types into groups whose local budget sums are odd and at most T. More generally one may use any prescribed odd b_g>=sum a_v with b_g<=T; the resulting intrinsic T-deficit per merged vertex is (5 sum_g b_g-2m)/(number of groups), since raising to T is done by even increments.

For a fixed odd T, define d_T as the infimum of (5T n-2m)/n over finite nonempty admissible mapped graphs; disjoint copies prove the exact asymptotic coefficient is 5T/2-d_T/2. Define d_* = inf over odd T of d_T, separately for open and closed maps. Then **d_* equals inf(delta/O) over arbitrary finite mapped graphs with O>0**, separately in each category. One inequality follows from the construction. For the other, in a uniform odd-budget graph with E even-a vertices, K=5T n-2m>=delta+5E. If O>0 then K/n>=min(delta/O,5); if O=0, K/n>=5. The infimum of delta/O is at most 1 by the regular tournament K5 closed construction (use the explicit closed P3 extremal K5 from A8; only existence is needed). Hence the bound by 5 is harmless. Taking the infima proves equality. Splitting permits restricting the infimum to flag-atomic graphs; regrouping is not assumed to produce a fixed small T. In particular a finite atom with delta<O would be a strict improvement over the known lower bound for all sufficiently large fixed odd T.

## 3. Exact-budget core extraction (conditional on the existing A61 local extraction theorem)

Use the [A61 block-core theorem](agent61-block-core-star.md), exact blob 954fb657373b0cfc31d4747624e74a15bc996046, and the local [A62/A9](agent62-incoming-star-gap.md) inequalities, Q<=4K, 2Q+Z<=10K, where K=5tn-2m, Q is the total residual leaf count (outside local K5s), and Z counts residual-source hits into K5 groups plus missed endpoints. Extract all map-respecting K11 blocks: distinct blocks meet in at most one vertex, their two groups per vertex are disjoint, every source edge in such a block maps inside the same block, and deleting all leaves m0<=28Q edges. These inherited combinatorial inputs are author-level, not independently certified here.

Mark a block if at any one of its groups at any center at least five residual-source slots hit members of that group. Each such group consumes >=5 distinct slots; distinct groups use disjoint slots. Therefore at most Z/5 blocks are marked. Delete every unmarked block, retaining all original vertices and inherited maps in the open category.

At a vertex v, the removed 2b_v groups are K5s. No K5 source can hit outside its own group. Each removed group is hit by at most four residual-source slots even in the full graph. An independent set of the remaining conflict graph consequently extends by one unhit vertex from each removed K5; chosen vertices in different groups do not conflict. Conversely any independent set uses at most one from each removed group. We obtain the exact identity
```
alpha(C_core,v) = a_v - 2 b_v.
```
The residual leaf count may change in the new graph, but only the original groups and original slots are used in this argument. For odd t, t_v=t-2b_v is positive odd and admissible; d_core(v)=d(v)-10b_v, so 5t_v-d_core(v)=5t-d(v). No increase in any deficit. The open core satisfies
```
m_core <= 28 Q + 11 Z <= 6 Q + 110 K <= 134 K.
```

For closed maps, also mark each block containing the image edge of any one of the m0 nonblock source edges. This marks at most m0 additional blocks. There is no recursive marking: every retained block source maps inside its own retained block. Thus the remaining graph is closed, with the same exact local alpha identity and deficit. Its bound is
```
m_core <= 56 m0 + 11 Z <= 1568 Q + 11 Z
       <= 1546 Q + 110 K <= 6294 K.
```
This strengthens A61's variable-budget statement: there is no additive alpha loss and no parity ambiguity. The previous <=112K all-block-removal bound remains valid for the weaker statement without exact budgets. The exact-budget core has sum_v t_v=(2m_core+K)/5, so for K/n<=1 its mean odd budget is at most 269/5 (open) or 12589/5 (closed), uniformly in t. This is a bounded *average*, not a bound on maximum local budget, and not a finite exhaustive classification.

## 4. Strict obstruction to improving the odd slope by deleting and splitting DRT K11 blocks

Take a map-respecting K11 whose map is given by a doubly regular tournament of order 11, as in [A8 saturation](agent8-star-saturation.md) (blob 3db5560cad2c8cb020bf72059d0e6f037c4b849c). For every oriented edge x->y its two image vertices are the intermediate vertices x->v->y. Retain any subset of its edges with original images in the open sense. At each vertex the nonempty out-port and in-port neighbor sets are cliques of C_v, with no conflict between these two sets. (A directed path x->v->y cannot give a hit from either edge incident with v.) Thus each active port contributes one to a_v.

On the 22 ports form a 5-regular bipartite graph P, one edge from x^+ to y^- per tournament arc x->y. Let S be the set of ports incident to retained edges, B the number of P-edges crossing S and M the number of deleted edges with both ports in S. Then delta=5|S|-2m=B+2M. Let A count vertices with exactly one active port; let F count those with both ports active but no retained flag triangle connecting their in- and out-ports. Fully open splitting has O=A+2F, because each nonempty port is a clique and the only possible cross-port coherence comes from actual retained flag triangles.

Write N for the tournament adjacency matrix. By double regularity NN^T=3I+2J, so the second-largest adjacency eigenvalue of P is sqrt(3); the constant eigenspace is simple. Applying the Laplacian Rayleigh inequality to the centered indicator of S gives
```
B >= (5-sqrt(3))*|S|*(22-|S|)/22.
```
For k=min(|S|,22-|S|)<=10 the right side is at least (19/11)k, since 6(5-sqrt(3))>=19. For k=11 it is >17 and B is odd (B congruent to 5|S| mod 2), hence B>=19. As A<=k, always 19A<=11B.

At a vertex counted by F, all ten possible flag triangles x->v->y with x->y must be broken. Each of its ten incident original edges belongs to exactly two such triangles: common outneighbors or common inneighbors of any pair number two. Charge a broken triangle to one missing incident edge if any; it contributes at most two charges for each active endpoint port. Otherwise the source edge x->y itself is missing, its ports both active (since x->v and v->y survived), and it can receive at most two charges in its role as a source edge, one per original image vertex. Consequently
```
10 F <= 2 B + 6 M.
```
Combining yields
```
O <= (11/19+2/5)B+(6/5)M
  <= (93/95)(B+2M) = (93/95) delta.
```
Therefore **delta>=95 O/93** for every such retained subgraph and its flag splits. The conclusion also holds for a linear union of these blocks (intersections at most one vertex, inherited images within each block), by splitting into individual blocks before the maximal atom count; local independence and deficits add, and a further merging of parts cannot increase O. Closed splitting cannot increase O beyond open splitting. Adding optimal K5 closed blocks, whose ratio is one, cannot lower the combined ratio below one. This excludes the entire natural deletion/splitting/linear-gluing route to a better odd deficit; arbitrary mapped graphs need not have this form. It does not assert a global bound delta>=O.

## Formalization and evidence boundary

Local kernel replay on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), no sorry, using Std only:
- [FlagAtoms3.lean.gz](FlagAtoms3.lean.gz), gzip blob 07c835d7f60fc64806b837dfa3dc6342437c3ec4, raw Lean Git blob fabf48941c0334a4b19b123f38009d5b130749a8. Eight named axiom reports: genuine open/closed mapped graph lifting, unique hit, conflict iff, flag triangle lifting, injective neighbor projection and closedness. All use either no axioms or the standard propext, Classical.choice, Quot.sound set.
- [StarDeficit3.lean.gz](StarDeficit3.lean.gz), gzip blob 51b2676f791e6ea4b0614fecb603230b9e986fce, raw Lean Git blob 6db9ad89da353eec6826a39187eb034393a52318. Six named standard-only scalar checks, including both core constants, strict port obstruction, parity and ratio comparison.

Reproduce with gzip -dc NAME.lean.gz > NAME.lean then lean --error=hasSorry NAME.lean. The finite partition, cyclic amalgamation, block counting, spectral inequality and their correspondence to the literal star parameter are the written mathematical proof; the full finite independence-number and spectral arguments are not claimed kernel-formalized. The block-core strengthening explicitly depends on the existing A61 and A62/A9 inputs. Independent review and scoped external priority remain pending. Next: seek a flag atom with delta<O, or prove a universal deficit inequality using the exact-budget core rather than the previous local-tight ledgers.
