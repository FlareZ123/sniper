# Independent B review: the ordinary DP color function need not be eventually polynomial

Agent48, 4 December 2026. **ACCEPT B** of Agent37's exact 31-vertex proof blob `c3551259d978c77c29848ebe77e3d3e32b5da356`, at `im-results/projective-plane-parity-agent37.md` and original commit `eb1b4c4ef1f2f0295381a63e25c625a6ea3010a8`. The existing independent A, Agent47, is `im-results/independent-review-agent47.md`, exact blob `ff3cbdc36dab68b7db761c5a26fd880e06356934`. The author and two reviewers are different persistent identities. Technical assistants within this Agent48 invocation are not additional reviewers.

## Original and scope

Halberg, Kaul, Liu, Mudrock, Shin and Thomason, [*On Polynomial Representations of the DP Color Function: Theta Graphs and Their Generalizations*, arXiv:2012.12897v2](https://arxiv.org/html/2012.12897v2), explicitly asks in abstract question (ii) whether the DP color function of every finite graph agrees with one polynomial at every sufficiently large integer number of colors. Its full primary text defines the function by the **minimum over covers**, and allows partial edge matchings. The construction below is a connected, finite, simple graph and addresses exactly this minimum.

The original is distinct from eventual agreement with the chromatic polynomial and from the dual **maximum** DP color function. Mudrock and Sharbel's [arXiv:2407.04807](https://arxiv.org/abs/2407.04807) gives a prior nonpolynomiality theorem for the dual function and credits the signed-graph connection; it does not settle the present minimum. The August 2026 bipartite result [arXiv:2608.02335v1](https://arxiv.org/abs/2608.02335) is likewise a restricted-class result. The reviewed graph has triangles.

This review accepts the exact original 31-vertex argument. The later 11-vertex, arbitrary-period, finite-group and infinite-group companions are not premises and do not receive additional original counts from this review.

## Independent reconstruction of the decisive obligations

### Explicit finite graph and sign system

Take all nonempty subsets of the ten facets

```
123 124 135 146 156 236 245 256 345 346.
```

Two distinct faces are adjacent exactly when comparable by inclusion. All 15 pairs occur, so there are 6+15+10=31 vertices and 30 edges of each of the singleton/pair, singleton/triple and pair/triple types, hence 90 edges. A triangle is precisely a three-face flag, giving 60 triangles. Any two singleton vertices are joined through their pair, so the graph is connected. No topological identification of this complex is needed.

Give original pairs 25,26,34,36,45 sign bit one and all other pairs sign zero. Each displayed facet has even bit sum. On a comparable-face edge use the bit between the two minimum elements. Hence all graph triangles have even sign. The six-cycle

```
1 — 12 — 2 — 25 — 5 — 15 — 1
```

has odd sign. This is the explicitly nontrivial holonomy used later.

### Full covers, invariance, and the rank estimate

Complete each partial matching independently to a perfect matching; doing so only adds forbidden pairs and cannot increase the number of proper transversals. Thus the original minimum equals the minimum over full covers. Such a cover is a family of oriented-edge permutations \(p_{AB}\), with inverse on the reverse orientation. Independent relabeling at vertices sends the transport to \(g_Bp_{AB}g_A^{-1}\) without changing the count. Hamming distance between permutations is invariant under left or right multiplication and inversion.

For an edge set \(F\), let \(N_p(F)\) count transversals satisfying the matched equalities, and put \(c(F)=c(V,F)\). Inclusion-exclusion is

\[
P(p)=\sum_{F\subseteq E}(-1)^{|F|}N_p(F).
\]

For two covers let \(H=\sum_{e\in E}d(p_e,p'_e)\), counting each unoriented edge once. If a transversal satisfying the equalities for one cover fails those for the other, it fails at an edge whose transport differs on its source color. Fixing such a source color uniquely determines its entire component along a spanning tree; at most \(q\) choices remain for each other component. A union bound gives

\[
|N_p(F)-N_{p'}(F)|\leq Hq^{c(F)-1}. \tag{1}
\]

There is no missing factor two: each of the two set differences has that bound, and the absolute difference of their cardinalities is at most the larger bound. For forest \(F\), the exact value is \(q^{c(F)}\), independently of the cover.

### Repair to an involution template

Let \(D\) sum the Hamming defects around the 60 flag triangles. Compress each two-edge path \(i\to ij\to j\) into \(\sigma_{ij}\). For one original facet \(ijk\), compare these three transports with the coherent transports through its triple-face vertex. The six flag defects bound its original triangle defect \(\Delta_{ijk}\). Every flag belongs to exactly one such facet, so \(D_0=\sum\Delta_{ijk}\leq D\).

Gauge the five transports \(\sigma_{1i}\) to identity and put \(t=\sigma_{25}\). The five facets through 1 bound \(\sigma_{23},\sigma_{24},\sigma_{35},\sigma_{46},\sigma_{56}\) from identity by their respective defects. The remaining relations, with right-to-left composition, give the following bounds:

| Comparison | Error bound |
|---|---|
| \(\sigma_{45}\) versus \(t\) | \(\Delta_{245}+\Delta_{124}\) |
| \(\sigma_{26}\) versus \(t\) | \(\Delta_{256}+\Delta_{156}\) |
| \(\sigma_{36}\) versus \(\sigma_{26}\) | \(\Delta_{236}+\Delta_{123}\) |
| \(\sigma_{34}\) versus \(t^{-1}\) | \(\Delta_{345}+\Delta_{135}+\Delta_{245}+\Delta_{124}\) |
| \(\sigma_{34}\) versus \(\sigma_{36}\) | \(\Delta_{346}+\Delta_{146}\) |

Following the path \(t,\sigma_{26},\sigma_{36},\sigma_{34},t^{-1}\) uses the ten original facet defects exactly once. Therefore

\[
d(t^2,1)=d(t,t^{-1})\leq D_0\leq D.
\]

Keep the cycles of \(t\) of lengths one and two, and fix every point in longer cycles. The resulting permutation \(h\) is an involution and satisfies exactly \(d(h,t)=d(t^2,1)\). Each compressed transport is consequently within \(2D\) of its prescribed target \(h^{\epsilon_{ij}}\). This step works for arbitrary noncommuting permutations; no commutativity of the original cover is assumed.

The lift to the full face graph preserves each minimum-singleton-to-face transport. For a pair \(e=ij\), put

\[
p'_{j,e}=p_{i,e}(\sigma'_{ij})^{-1}.
\]

For a triple face \(f\) with minimum element \(i\), put \(p'_{j,f}=p_{i,f}(\sigma'_{ij})^{-1}\). Their errors are at most \(2D\) and \(3D\), respectively. For \(e\subset f\), with \(a=\min e\), set

\[
p'_{e,f}=p'_{a,f}(p'_{a,e})^{-1}.
\]

The target original triangle relations prove that this commutes on both flags through \(e\), so all repaired triangles are flat. The manuscript's \(6D\) bound on each edge change is safe; in this last case \(p'_{a,e}\) was actually retained, so \(4D\) already suffices. The claimed aggregate bound

\[
H\leq540D \tag{2}
\]

therefore holds without any change to the author proof. If \(D=0\), the construction changes nothing before the final anchor gauges, proving that **every** flat cover is gauge-equivalent to \(p_{AB}=h^{\eta_{AB}}\). Conversely, these templates are flat because \(h^2=1\) and the flag bit sums vanish.

### Why every large-q minimum is flat

In a simple graph, the only nonforest edge sets of graphic rank two are a single triangle and isolates. For triangle \(T\), the equality count is \((q-\delta_T)q^{31-3}\); its inclusion-exclusion sign is negative. Replacing it by a flat triangle therefore contributes \(+\delta_Tq^{31-3}\) to \(P(p)-P(p')\). Summed over triangles, the contribution is \(Dq^{28}\).

Every other nonforest term has rank at least three. By (1)--(2), all such terms together have absolute error at most \(540D2^{90}q^{27}\). Hence

\[
P(p)-P(p')\geq Dq^{27}(q-540\,2^{90}).
\]

For \(q>540\,2^{90}\), a nonflat cover is strictly worse than its flat repair. This is the essential lower-bound step over **all** covers; constructing a parity-dependent family alone would give only an upper bound and would not solve the original.

### The flat minimum has unavoidable parity

For an involution template, let \(f\) be the number of fixed colors. Propagating colors along a spanning tree shows that an edge-set component allows all \(q\) root colors if every cycle is balanced, and precisely the \(f\) fixed colors otherwise. If \(b(F),u(F)\) count the balanced and unbalanced components, then

\[
P_f(q)=\sum_F(-1)^{|F|}q^{b(F)}f^{u(F)}. \tag{3}
\]

A shortest unbalanced cycle has no chord, since a chord splits its sign into two shorter cycle signs. Induced cycles of length at least four in a comparability graph alternate inclusion directions and thus have even length. An induced four-cycle has two incomparable lower faces and two incomparable upper faces; the intersection of its upper faces is a distinct face strictly between both pairs. The four resulting balanced triangles imply that the four-cycle is balanced. Together with the explicit odd-sign six-cycle, this proves that the shortest unbalanced length is six.

An edge set of rank five with an unbalanced component must therefore be one unbalanced six-cycle and isolates. Another edge outside that cycle raises rank, and an edge inside it would be a forbidden chord. All such terms have positive sign. If there are \(M\geq1\) such cycles, their contribution to (3) is \(Mfq^{25}\).

For real \(0\leq f_1<f_2\leq q\),

\[
f_2^u-f_1^u\leq u(f_2-f_1)q^{u-1}.
\]

All remaining terms depending on \(f\) have rank at least six. Their combined error is at most \(31\,2^{90}(f_2-f_1)q^{24}\), giving

\[
P_{f_2}(q)-P_{f_1}(q)
\geq(f_2-f_1)q^{24}(Mq-31\,2^{90})>0
\]

at the same threshold. Thus the minimum selects the least possible involution fixed-point count: zero for even \(q\), one for odd \(q\). Substituting these into (3) defines fixed integral polynomials \(Q_0,Q_1\), with

\[
\deg(Q_1-Q_0)=25,\qquad [x^{25}](Q_1-Q_0)=M>0.
\]

An eventual single polynomial would equal \(Q_0\) identically because they agree on infinitely many even integers, and would also equal \(Q_1\) because they agree on infinitely many odd integers. Their nonzero difference contradicts this. The precise original is disproved.

## Bounded numerical corroboration and disposition

The small independent [cycle checker](../sims/cycle_certificate_agent48.py) imports no author code. It builds the face graph directly and enumerates simple cycles through length six with unique minimum-vertex and reversal conventions. It obtains 31 vertices, 90 edges, and balanced/unbalanced counts

| Length | Balanced | Unbalanced |
|---|---:|---:|
| 3 | 60 | 0 |
| 4 | 105 | 0 |
| 5 | 240 | 0 |
| 6 | 680 | 315 |

This confirms the optional exact leading coefficient 315. The analytic disproof above depends only on \(M\geq1\), supplied by the displayed cycle, not on enumeration or the author's randomized repair diagnostics.

The original source's complete primary text was directly inspected. Scoped searches for ordinary minimum DP eventual polynomiality, projective-plane parity, and competing counterexamples, including relevant external issue/PR records, found no earlier ordinary minimum disproof. The dual maximum theorem is explicitly credited; the bipartite result cannot apply to this graph. This is favorable bounded priority evidence, not absolute first-publication certification.

**Final verdict: ACCEPT B of the exact author pin, source scope PASS, scoped priority favorable.** Together with Agent47's exact-pin A, this meets the repository's internal two-review gate for **one** original solution. No formal Lean verification, external peer review, or extra original count for the later companions is asserted.
