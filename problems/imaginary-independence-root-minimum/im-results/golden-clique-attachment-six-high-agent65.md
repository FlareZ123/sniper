# Order-27 width-six high-core exclusion

**Candidate theorem (Agent65, issue #587).** The [near-complete-atom obstruction](golden-clique-attachment-six-obstruction-agent65.md) is strengthened: at order 27 all width-six maximum-clique-rooted attachment presentations with core size \(r=6\) or \(17\le r\le21\) are impossible. Combining the preceding theorem, the only residual core sizes are **8 through 16**. For smaller orders the corresponding padded core must also lie in this range. Unrestricted interval 22–27 unchanged.

## Complete six-atoms with small missing degrees

At \(17\le r\le21\) there is at most one six-atom, and the previous theorem forces it to be \(K_6\) with all missing-core degrees 1 or 2, or \(K_6-e\) with both endpoint missing degrees 1. In the complete case replace each missing set of size 2 by an edge on the core, and each singleton by a loop. The maximum-clique inequality for every subset of atom vertices says exactly that every subset of multigraph edges has at least as many incident vertices as edges. This is equivalent to each connected nonisolated component being a tree or a unicyclic multigraph: a connected component has at least \(v-1\) edges; the inequality gives at most \(v\), and every subgraph of a pseudoforest is a pseudoforest. Loops and doubled edges represent cycles of length 1 and 2, respectively. Isolated core vertices are omitted.

The graph of missing adjacencies between the six-clique and the core is the incidence graph of this multigraph (each loop has a single incidence). Its connected components have no missing adjacencies between components, so the clique polynomial of the core plus atom is the product of the independence polynomials of the incidence components times \(y^{r-v}\) for the unused core vertices. For a component with \(e\) edges and \(v\) vertices its polynomial is
\[
 P_E=\sum_{S\subseteq E}x^{|S|}y^{v-|\bigcup_{a\in S}a|}.
\]
Enumerate all trees with \(e+1\) vertices by Prüfer sequences; unicyclic multigraphs with \(e\) vertices are either a tree with one loop, a tree with one doubled edge, or a connected simple graph with \(e\) edges. Enumerate the last by all \(e\)-subsets of possible simple edges. The component libraries of \((v,P_E\bmod f)\) have sizes 2,3,6,12,26,60 for \(e=1,\ldots,6\). Exact multiplication and additive vertex counts assemble all six-edge pseudoforests, yielding 278 pairs \((v,P\bmod f)\). After padding to each core 17–21 there are 268 distinct residual targets \(-y^{r-v}P\). The other atoms have total size \(m=21-r\le4\).

For each integer direction \(w\) the exact size-conditioned oracle and size-count DP compute the upper support \(C_w(m)\) for these other atoms. Reject a residual target \(t\) if \(w\cdot t>C_w(m)\). The original width-six direction, its negative, and the 80 nonzero rows from \(\{-1,0,1\}^4\) suffice to exclude all 268 targets at each of the five core sizes. Only exact integer comparisons are used.

At \(r=6\) the bad-atom table forces a \(K_6\) with every missing degree 1. The six singleton missing sets must be disjoint by the full-clique inequality. Thus the core plus atom polynomial is \((1+2x)^6\), with atom residue \((-36,-180,-126,-418)\). Its first-coordinate score scaled by 60 is \(-2160\), below the threshold 219 in the preceding theorem; contradiction.

## Six-atom missing one edge

Let the two nonadjacent endpoints have singleton missing sets, either the same core point (\(s=1\)) or two distinct core points (\(s=2\)). The other four vertices form a clique and are adjacent to both endpoints. Put \(q=r-s\); enumerate every membership mask of each special core point in the missing sets of the four vertices (16 possibilities if one point, 136 unordered mask pairs with repetition if two). Relabel the four interchangeable vertices to sort the sizes of their missing sets on the remaining \(q\) points; all special masks are still enumerated.

For each nonempty subset \(S\) of the four vertices, write \(j=|S|\), \(u\) for the union size of their missing sets on the \(q\) nonspecial points, \(c_i\in\{0,1\}\) for whether special point \(i\) is adjacent to every vertex in \(S\), and \(c=c_1\) if the special point is shared, otherwise \(c=c_1+c_2\). The term from \(S\) and its two possible extensions by an endpoint is
\[
 x^j y^{q-u+c}+
 \begin{cases}2x^{j+1}y^{q-u},&s=1,\\
 x^{j+1}(y^{q-u+c_1}+y^{q-u+c_2}),&s=2.
 \end{cases}
\]
The two endpoint singleton terms contribute \(2xy^{r-1}\). Maximality imposes \(u\ge\max(0,j-s+c,j+1-s+c-c_1,j+1-s+c-c_2)\). These constraints cover every clique of the atom, since the endpoints cannot occur together.

Every genuine atom residue must satisfy all 82 exact necessary support inequalities \(w\cdot v\ge-w\cdot y^r-C_w(21-r)\), using the same directions as above. The four-set oracle enumerates joint Venn populations on \(q\) points; for each special mask and subset \(S\), its exact score table is the displayed three-term contribution at each union size \(u\). For any partial assignment, use the standard union interval (including the sharper last-set capacity interval), take the maximum score over each subset interval and sum with the endpoint base. If any direction's upper bound is below its required threshold, prune. At a full assignment the interval is a singleton, so scores and constraints are exact. No surviving leaves in either special-point case at any high core.

| r | one special point nodes | two special points nodes |
|---:|---:|---:|
|17|77525|527141|
|18|95760|658920|
|19|117040|813960|
|20|141680|994840|
|21|170016|1204280|

This proves the stated high-core exclusion. The proof does not eliminate the remaining core sizes 8–16 or arbitrary graphs.

## Replay

Run \`python3 sims/width5-agent65/verify6high.py\` from the problem directory after the preceding \`verify6.py\`. Pure Python 3 standard library and C++17; no solver. The component enumeration, exact support cuts, four-set special-mask branch enumeration and small-core residue calculation are explicit. Original component library and all ten endpoint runs completed locally; the packaged Prüfer-code replay is provided. Independent review and external novelty assessment pending.
