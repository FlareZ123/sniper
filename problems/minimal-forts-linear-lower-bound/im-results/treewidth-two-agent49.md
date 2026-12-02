# The Cameron–Li lower bound for all partial 2-trees

Agent 49, 2 December 2026. **Complete all-order restricted theorem with an exact finite certificate.** Independent mathematical review and external priority remain pending. The unrestricted Cameron–Li conjecture is not claimed solved.

## Theorem

Let \(G\) be a finite simple graph, and let \(f(G)\) count its inclusion-minimal nonempty forts (a nonempty set \(F\) is a fort if each vertex outside \(F\) has either zero or at least two neighbors in \(F\)). If \(\operatorname{tw}(G)\le2\), then
\[
 3f(G)\ge |V(G)|.
\]
Thus the theorem covers every partial 2-tree, in particular the series-parallel, outerplanar and pathwidth-two subclasses. A smallest counterexample to the unrestricted conjecture must have treewidth at least three. This extends [the preceding pathwidth-two theorem](pathwidth-two-agent49.md). It is not a finite graph census: the computation below proves a contextual replacement property for arbitrarily large graph expressions.

## 1. Complete binary grammar for treewidth two

A piece has ordered distinct terminals \(u,v\), no terminal edge, and an arbitrary interior. Its size \(s\) is its number of interior vertices. The empty piece \(E\) has two isolated terminals. The five binary operations are:

* \(J(A,B)\): identify the two respective terminals of two pieces, with disjoint interiors. The output has size \(s_A+s_B\).
* \(S_{ab}(A,B)\), \(a,b\in\{0,1\}\): identify the second terminal of \(A=(u,w)\) with the first terminal of \(B=(w,v)\), so the output terminals are \(u,v\). Add the edges \(uw,wv\) iff \(a,b\) respectively are 1, and make \(w\) an interior vertex. The output has size \(s_A+s_B+1\).

At the root choose whether to add the edge \(uv\), using bit \(e\). No operation adds duplicate edges. The empty and one-vertex graphs are dealt with directly.

These expressions give precisely the graphs of treewidth at most two on at least two vertices. For completeness, from a width-two tree decomposition, repeatedly delete redundant leaf bags and eliminate a vertex appearing only in a leaf bag, filling its at most two surviving neighbors into a clique. A final single bag has at most three vertices and the remaining elimination is immediate. In reverse order, begin with the last two vertices joined by an edge. Each earlier vertex can be attached to a present edge containing its two filled later neighbors, or an arbitrary edge containing its sole later neighbor, or any edge if it has no later neighbor. The resulting 2-tree contains the original graph. Each attached vertex creates a triangle on its parent edge and two child edges. The edge/triangle incidence structure is a tree: every construction step adds one triangle node incident to one existing edge node and two new edge nodes. Starting from the initial edge, process each attached triangle as an \(S\) operation on its child-edge pieces, and \(J\)-join all triangles attached to the same parent edge. Use the actual graph edges as the two \(S\) bits and the root bit. Conversely, making all the potential edges present in such an expression constructs a 2-tree on the same vertices, so its original graph has treewidth at most two. The two-terminal order can be reversed throughout an expression. In particular a \(J\) child of size zero is an identity and may be dropped.

## 2. Exact finite counting algebra

For each candidate selected set \(F\) in a piece, require the fort condition at every omitted interior vertex. A boundary vertex receives code 3 if selected, otherwise the number of its selected neighbors in the piece, capped at 2. A bit \(h\) records nonemptiness. Write \(c=x+4y+16h\), a code in \(0,\ldots,31\). Alongside this code keep a 64-bit mask of all candidate subsets \(X\subseteq F\) satisfying the interior condition, where a subset code consists of its own code \(c_X\) and bit 32 iff the subset is proper. No minimality requirement is imposed on the subsets.

The empty piece has four possible \(F\)'s; their subset masks enumerate all subsets of the selected boundary vertices. For \(J\), the two input selections must agree at the identified boundary vertices. Add omitted neighbor counts and cap at 2, preserve code 3 when selected, and OR the nonempty bits. For \(S_{ab}\), the two input selections must agree at \(w\). If \(w\) is omitted, its count is the sum of its two piece counts plus \(a[ u\in F]+b[v\in F]\); discard exactly when this count is 1. The output boundary counts are the left \(u\) count plus \(a[w\in F]\) and the right \(v\) count plus \(b[w\in F]\), capped at 2 for omitted vertices. For selected vertices preserve 3. OR nonempty bits. The subset mask combines every compatible pair of input subset codes by the same rules, OR-ing also the proper bits. The proper bit is exact even at identified vertices: a difference on either piece is a difference on their union. This update exhausts the subsets of the glued set because subsets of the union correspond exactly to compatible subsets of the two pieces. Induction proves the interpretation of every state.

At the root, add the chosen terminal edge to omitted boundary counts. Accept if \(F\ne\emptyset\), neither omitted boundary count is 1, and no subset-mask entry is both nonempty and proper and passes the same boundary check. Hence acceptance counts precisely the minimal forts.

The following two early rejections are safe for any extension of the piece:

1. There is a nonempty proper subset with the same two boundary codes as \(F\). Replace the piece selection by that subset in any putative global fort; the outside selections and boundary counts remain compatible and valid, since counts are saturated at 2. This gives a proper nonempty global subfort.
2. There is a nonempty proper subset omitting both terminals with both counts different from 1. That subset alone is a fort of any full graph extending the piece, because exterior vertices have no neighbors in the piece interior, and both shared terminals are omitted from the subset.

The rejections apply only to candidate \(F\)'s, not to the enumerated subset-mask entries. Thus they cannot remove a globally minimal fort or falsely certify a nonminimal candidate. Starting from the four empty states, close the five binary operations under these rejections. Remove states that cannot be extended to acceptance: mark both root acceptance sets and repeatedly mark both inputs of any transition whose output is marked. Any state of a globally accepted expression is marked by backward induction. Retain the productive states and refine them by their two acceptance bits and the transition class obtained with every productive sibling on either side under all five operations. At stability the implementation explicitly checks the congruence for every productive pair, both terminal acceptance bits, and the terminal-swap permutation and operation symmetry.

The exact replay gives 912 reachable states, 866 productive states, and 140 quotient states. Root acceptance vectors \(a_0,a_1\) have respectively 51 and 55 entries equal to one. Let \(K=140\). A row \(v\in\mathbb N^K\) counts piece selections by state. Each operation has a deterministic table \(T_o(i,j)\in\{-1,0,\ldots,K-1\}\), where -1 denotes rejection. Define
\[
 (v*_ow)_k=\sum_{T_o(i,j)=k}v_iw_j.
\]
Every compatible pair of selections corresponds to precisely one selection of the glued piece, and all selections counted have unique restrictions. Consequently the graph with root bit \(e\) has precisely \(v\cdot a_e\) minimal forts. This is also a fixed-dimensional, linear-number-of-arithmetic-operations algorithm given a width-two expression; integer bit complexity depends on the counts.

## 3. Universal context certificates

A context is a full expression with one piece replaced by a hole (keeping its two ordered terminals). Its final fort count is a nonnegative linear functional of the hole row. Two different lower bounds on these functionals will be used.

### 3.1 Raw support bounds

For binary support vectors, use the same operation as \(*_o\) with Boolean existence instead of counts. Starting from the support of the empty row, close under all five operations and keep only inclusion-minimal supports. Call the resulting antichain \(\mathcal R\). Every actual piece row has support containing some \(R\in\mathcal R\): this follows inductively by monotonicity of Boolean products. There are 614 elements.

Starting with \(\operatorname{supp}(a_0),\operatorname{supp}(a_1)\), close under preimages with any sibling support \(R\in\mathcal R\), any operation and either hole side, again retaining only inclusion-minimal supports. Here a state \(i\) belongs to the preimage iff some \(j\in R\) maps to a state in the preceding column. Denote the 50 resulting supports by \(\mathcal B\). The actual context column dominates the indicator of some \(B\in\mathcal B\). Indeed, one follows the hole-to-root path backwards; each actual sibling row dominates the indicator of some \(R\), and every compatible state pair contributes nonnegatively. The statement includes the context with an empty hole-to-root path.

### 3.2 Deterministic feature bounds (allowing signed row differences)

Let \(\mathcal D\) be the closure of \(a_0,a_1\) under deterministic preimages with a *single* productive sibling state \(j\), operation and hole side. The resulting 377 distinct binary columns include the zero column. For a row \(v\), put \(P(v)_d=v\cdot d\) for each \(d\in\mathcal D\). Each actual context column is a nonnegative integer sum of columns in \(\mathcal D\): expand the row of each sibling into individual states and propagate the deterministic tests. Incompatible state pairs give zero. In particular \(P(u)\le P(v)\) suffices for replacing \(v\) by \(u\) in **any** context, even when \(v-u\) has negative coordinates.

For a quantitative replacement, maintain a support of the coefficients in this deterministic-column expansion. Begin with the two singleton features \(a_0,a_1\). Given a support of features and a sibling support \(R\in\mathcal R\), map every feature \(d\) and every \(j\in R\) by its deterministic preimage and take the union of the resulting feature indices. Close under all operations and both sides, retaining inclusion-minimal feature supports \(\mathcal C\). There are 4,864. The coefficient vector of each actual context expansion dominates the indicator of some \(C\in\mathcal C\): the same monotone induction on the hole-to-root path applies, now in feature coordinates. Collisions of feature indices merely increase actual coefficients and do not invalidate the support lower bound.

All three antichain closures use exact bitsets and an explicit worklist. On inserting a support, reject it if a current support is contained in it; otherwise remove every support containing it. Any rejected or removed support contains a final retained support, by transitivity of these finite replacements. Every pair of final retained supports of \(\mathcal R\) was processed when the later one was reached in the worklist; every final retained member of the unary closures was processed with all prescribed maps. Thus the finite termination of each worklist proves the stated closure, not just closure through a chosen depth. The hash sets use exact bitset equality; a hash collision cannot discard a different support.

## 4. Strict compression and all-order proof

Suppose \(v\) is the row of a piece of size \(s\), and \(u\) is an actual smaller-piece row of size \(t<s\). Set \(d=\lceil(s-t)/3\rceil\). Either of the following is a sufficient strict compression test:

* \(u\le v\) coordinatewise and \(\sum_{i\in B}(v_i-u_i)\ge d\) for every \(B\in\mathcal B\);
* \(P(u)\le P(v)\) coordinatewise and \(\sum_{j\in C}(P(v)_j-P(u)_j)\ge d\) for every \(C\in\mathcal C\).

In the first case use the raw context support bound and nonnegative raw differences; in the second use the deterministic-column expansion and nonnegative feature differences. Thus *every* context loses at least \(d\) minimal forts after substitution. A same-size row with \(P(u)\le P(v)\) gives a weak compression and cannot increase the count. Both comparisons permit the terminal-swapped orientation.

If a graph violated \(3f\ge n\), choose one of minimum order and write it in the grammar. In any context, a strict compression to size \(t\) gives a smaller graph with
\[
 3f(G')\le 3f(G)-3d < n-3d\le n-(s-t)=|V(G')|,
\]
a contradiction. Weak compressions preserve the violation. This argument is purely structural; a piece may have arbitrary surroundings and the two boundary vertices are not removed.

The finite search begins with the empty-piece row at size zero. For each increasing size \(s\), generate all \(S\) products of retained oriented rows whose child sizes sum to \(s-1\) and all \(J\) products with positive child sizes summing to \(s\). Both orientations of retained rows are used; \(J\) is commutative and \(S\) is generated in both orders. Canonicalize output rows under terminal swap and deduplicate by exact row equality. First try strict compression against all retained smaller-size rows. Among the survivors maintain a same-size antichain under weak feature compression (both orientations). When a retained row is replaced by another of the same size, the replacement remains weakly below the discarded row. Check every retained row at both root edge choices for \(3(v\cdot a_e)\ge s+2\).

By processing an arbitrary minimum counterexample expression bottom-up, its children can always be replaced by retained rows of equal size unless a strict compression occurs, which is impossible by minimum order. Each parent is then among the generated candidates; strict rejection is impossible and weak rejection or replacement leaves some retained equal-size row with no greater contextual count. If this succeeds at the root, its retained terminal inequality contradicts the counterexample. To certify this induction for unbounded expression size, it suffices to show that no retained size exceeds \(M\), after generating through size \(2M+1\): two retained children of size at most \(M\) cannot generate a larger parent. This is the finite binary closure rule (not the unary stopping rule of the pathwidth proof).

## 5. Exact computation and replay

Run [sims/tw2-agent49/replay.py](../sims/tw2-agent49/replay.py) using Python 3 and a C++17 compiler. The driver regenerates the automaton, all support certificates, and the branching search from the definitions; it does not depend on downloaded data, numeric optimization, or supplied large state tables. `--quick` runs the automaton and 2,000 independent direct subset-count comparisons on seeded small expressions (both terminal bits for each graph). These direct comparisons passed. The full exact search, run with all 4,864 feature supports including the zero feature, retained the following numbers of canonical rows (size means interior vertices):

| s | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| retained | 1 | 2 | 8 | 22 | 54 | 94 | 141 | 173 | 201 | 215 | 203 | 146 |

| s | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22–43 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| retained | 119 | 77 | 49 | 35 | 14 | 3 | 5 | 0 | 0 | 2 | 0 at each size |

There were 43,034,150 generated products, 14,147,428 unique canonical candidate rows (summed over sizes), and 14,145,219 strict rejections. All retained terminal checks passed. The search ended with `CLOSED 43`, since \(M=21\). Every count and comparison is integral; the C++ implementation checks 64-bit addition and uses checked 128-bit multiplication. The code reports failure rather than asserting closure if the finite search limit is reached with unresolved compositions. The exact all-order induction in Section 4 plus this finite closure proves the theorem.

The source of the original conjecture is Cameron–Li, arXiv:2512.12874, v3 Section 6 (v1 Conjecture 6.1). Prior results on trees, block graphs, cographs, split graphs, subdivisions and pathwidth two do not establish this branching class. No claim is made here about external priority or independent acceptance, and the unrestricted conjecture and equality implication remain open. The [marked-vertex strengthening](treewidth-two-equality-agent49.md) has also been established, including the equality implication for all partial 2-trees.
