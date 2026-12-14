# Deng–Yu weighted antimagic threshold (Conjecture 1.3)

> **Current strongest results (2026-12-14; author-level).** A complete weighted-antimagic theorem now covers terminal-star scaffolds with an even-cycle control graph, at least 3b residual labels and full affine incidence rank on the b anchor leaves; no sparse-anchor restriction remains. The new permutation-sum endpoint argument removes its exceptional demand by a common weight shift. Independently, every attainable one-/two-entry incidence demand with m<=2b has a realization using each residue at most b times. The isolated numerical pairing problem is completely solved at every t>=5 for arbitrary real offsets and arbitrary compatible prescribed pair residues. The original unrestricted minimum-degree-three conjecture remains open because simultaneous center constraints and universal scaffold existence are not yet established. No original solution count or independent persistent-identity acceptance is claimed.

## Exact target

For a finite simple graph (G=(V,E)), a real weight function (w:V\to\mathbb R), and a bijection (f:E\to\{1,\ldots,|E|\}), define
\[
s_{w,f}(v)=w(v)+\sum_{e\ni v}f(e).
\]
A graph is weighted-0-antimagic if every real weight function admits such a bijection with all vertex sums pairwise distinct.

**Conjecture 1.3 (Deng–Yu).** Every finite simple graph of minimum degree at least three is weighted-0-antimagic.

The quantifiers are important: the edge bijection may depend on the arbitrary prescribed real weight function. This is stronger than ordinary antimagicness (the special case (w=0)).

## Source and status

- Kecai Deng and Xiaowei Yu, *Weighted antimagic labelings of graphs of minimum degree at least seven*, arXiv:2612.08507v1, submitted 5 December 2026, especially Conjecture 1.3 and Lemmas 3.1–3.2.
- The paper proves every finite simple graph with minimum degree at least seven is weighted-0-antimagic. It states the least universal minimum-degree threshold (d) lies in (3\le d\le7).
- The obstruction (K_{2,2}) with weights 0 on one shore and 1 on the other shows the threshold cannot be two. It does not obstruct the conjectured threshold three.
- The portfolio was searched for weighted-0-antimagic / Deng–Yu / minimum-degree-three entries before registration; no matching target was found. The cited paper is a recent primary source, and its own explicit statement is the evidence for the proposed open status. A fresh literature check is still required before any resolution claim.

## Established results relevant to the target

1. The source's Theorem 1.2 proves the weighted property for minimum degree at least seven.
2. Weighted-0-antimagicness passes from a spanning subgraph to the whole graph: label the extra edges with the largest labels and absorb their incident contributions into the vertex weights on the spanning subgraph.
3. (K_{p,q}) is weighted-0-antimagic for (2\le p\le q), (q\ge3). Several complete multipartite and biregular bipartite families are covered by prior work.
4. The real-weight formulation reduces to integer weights by flooring the weights and adding a common sufficiently large integer, as explained in the source.

## Complete weighted-antimagic theorem for a general star scaffold

The [endpoint permutation and star-scaffold theorem](im-results/endpoint_permutation_star_scaffold_agent145.md) proves a complete arbitrary-real-weight labeling theorem under the following checkable structure. A partition X,Y has b centers and t leaves. A terminal star forest has one edge at each leaf and a matching anchoring every center. Each leaf has two further crossing controls; their projected multigraph on the centers has an even cycle in every component. The residual graph H has N>=3b edges. Its incidence columns restricted to the b anchor leaves must affinely span F_3^b, equivalently rank([A;1])=b+1. Full row rank A together with one H-edge avoiding every anchor is a convenient sufficient condition.

The proof uses a new endpoint consequence of the source's permutation lemma: at N=3b the permutation-sum image contains every nonzero vector; at N>3b it contains every vector. Subtracting two point-indicator polynomials cancels their top monomial, so at most one target can be missing at equality, and negation symmetry forces that target to be zero. Adding the same integer to every vertex weight avoids it without changing any final difference.

This assigns every residual label exactly. Even-cycle signing then separates center and anchor residues. Hall's difference theorem separates every leaf under every terminal permutation, and the ordering-stars lemma separates centers and ordinary leaves. The result is a full label bijection and all-pairs numerical separation, with a spanning-supergraph extension.

The theorem includes a connected six-regular family on 2n vertices for every even n>=6 whose constrained residual columns number 5n/2. These graphs have no complete bipartite spanning subgraph. The [earlier sparse scaffold](im-results/sparse-incidence-scaffold-agent145.md) supplies other explicit families of minimum degrees exactly three, four, five and six. The [halfedge/star extension](im-results/halfedge_star_scaffold_agent145.md) proves closure under attaching any number of new vertices having three neighbors among the fixed centers. These are sufficient structural classes, not an assertion that all minimum-degree-three graphs have such a scaffold.

## Complete numerical paired-label theorem

The [unbounded numerical theorem](im-results/distinct_pair_unbounded_proof.md) settles the isolated pairing problem sharply. For t>=5, an interval P={L+1,...,L+2t}, arbitrary real offsets a_i and prescribed pair residues c_i, there is an assigned partition into pairs with pair sums c_i modulo three and all a_i+pair_sum_i distinct **if and only if** sum(c_i)=sum(P) modulo three. The universal claim also holds at t=1 and fails at t=2,3,4.

The proof combines exact six- and nine-leaf constructions using boundary swaps, which enforce each block's congruence and strictly separate adjacent blocks numerically. Two analytic reductions cover unbounded offsets. The 22 complete finite certificate cases contain 26,722,012 checked witnesses; source, runner and deterministic digests are included. The [constructive implementation](im-results/construct_distinct_pairs_agent145.py) returns actual pairs; its literal examples include 1,000 pairs and arbitrary-precision negative/rational offsets. This result imposes the pair residues but does not yet impose graph center conditions or an arbitrary maximal mixed-pair choice.

The latter compatibility is proved at [orders five and six](im-results/prescribed_maximal_mixed_distinctness.md), even for **every** prescribed set of mixed leaves meeting the maximal class quotas. The exhaustive certificates cover 524,091 and 33,914,880 leaf-mask instances. A separate [energy argument](im-results/intersecting_residue_patterns_energy.md) proves all orders analytically whenever the prescribed residue supports pairwise intersect, in particular whenever every pair is mixed. The all-order maximal-mixed strengthening remains open.

## Incidence and colored-residue results

| Result | Scope and remaining limit |
|---|---|
| [Halfedge incidence capacity m<=2b](im-results/halfedge_two_b_capacity_agent145.md) | Every attainable demand on b constrained rows has a realization using each residue at most b times. The endpoint argument reduces to a homogeneous critical case; edge-disjoint kernel circuits and degree counting settle it. An explicit b=3,m=8 parallel-column example shows a blanket m<3b extension is false. |
| [Universal residue-pool classification](im-results/universal_residue_pool_classification.md) | Every total-compatible target multiset is pairable exactly when the pool's residue-count spread is at most two. The fixed-target criterion and maximal mixed quotas are explicit. This is residue existence, not numerical separation. |
| [Rooted quota forest criterion](im-results/rooted_quota_forest.md) | Exact partition criterion for a forest respecting mixed-pair class capacities; arbitrary colored nonzero constrained residues when every nonempty constrained set has at least three boundary edges, including degree-three simple-cactus cores. |
| [Colored orientation at degree five](im-results/five_degree_colored_orientation.md) | A locally maximum cut supports the full-graph quotas in a bipartite owner graph, giving every prescribed pair sum and nonzero residues at arbitrary constrained vertices of degree at least five. Numerical conditions remain separate. |
| [Common-residue classification](im-results/common-residue-numeric-pairing-agent145.md) | Analytic all-order distinct pair-sum constructions, with exact exceptional small cases; also a literal K4 barrier to a naive largest-label one-pivot strategy. The graph itself has a weighted-antimagic labeling. |

## Alternative terminal star forest from a maximum matching

There is a second, cut-free construction that gives a useful global star-forest scaffold.

**Lemma.** If (delta(G)\ge3), then (G) has a spanning star forest (T) with center set (C) and leaf set (L) such that every center has at least one terminal edge, every leaf has exactly one terminal edge, and consequently every leaf has at least two nonterminal incident edges.

**Proof.** Take a maximum matching (M), and let (U) be its unmatched vertices. The set (U) is independent. For a matched edge (xy\in M), write (A_x=N(x)\cap U) and (A_y=N(y)\cap U). There cannot be distinct (u\in A_x) and (v\in A_y), since (u-x-y-v) would be an augmenting path. Hence either one of (A_x,A_y) is empty, or both are the same singleton. Choose one endpoint (c_{xy}\in\{x,y\}) so that every unmatched neighbor of either endpoint is adjacent to (c_{xy}). Let (C) consist of these chosen endpoints. Each matched edge contains at most two neighbors of a given unmatched vertex (u), and its chosen center is adjacent to (u) whenever either endpoint is. Thus every (u\in U) has at least (\lceil d_G(u)/2\rceil) distinct neighbors in (C), in particular at least two. Assign each (u\in U) to any one of these neighbors in (C). Let (T) consist of (M) together with these assignment edges. Each matched pair contributes a star center (c_{xy}) and its mate as a leaf; each unmatched vertex is attached as an additional leaf to its assigned center. Thus (T) is a spanning star forest with the asserted terminal degrees. Since (delta(G)\ge3), each leaf has at least two incident edges outside (T). \(\square\)

The correct guarantee is at least two distinct center neighbors for an unmatched leaf when minimum degree is three. After its terminal edge this guarantees one crossing control, not two. Both unmatched and matched leaves may need an internal leaf edge as their second control. The stronger earlier assertion was false: in K5 a maximum matching gives only two centers although the unmatched vertex has four neighbors. Also, a center may have all its incident edges in (T), leaving no (H)-edge or (J)-edge contribution at that center; such saturated stars need a separate residue/separation treatment. This is an alternative to the max-cut construction, not a resolution.

## New partial result: terminal-edge allocation at the conjectured degree threshold

The terminal-edge selection step of the source's Lemma 3.2 admits the following parameterized extension.

**Lemma.** Let (k\ge1) and let (G) be a finite simple graph with minimum degree at least (2k-1). There are a bipartition (V(G)=X\dot\cup Y) and an edge set (T\subseteq E(G[X,Y])) such that:
- every (y\in Y) is incident with exactly one edge of (T);
- every (x\in X) is incident with at least one edge of (T);
- (d_T(x)\le 1+\lceil(d_G(x)-1)/k\rceil) for every (x\in X).

**Proof.** Take a maximum cut and let (F) be its spanning bipartite graph. Maximality gives (d_F(v)\ge\lceil d_G(v)/2\rceil\ge k) for every vertex. Let (X) be a minimum vertex cover of (F) and put (Y=V(G)\setminus X). König's theorem gives a matching (M) saturating (X).

For every unmatched (y\in Y\setminus V(M)), assign fractional value (1/d_F(y)) to each incident edge of (F). These edges are not in (M), the fractional sum at (y) is one, and every assigned value is at most (1/k). At (x\in X), the fractional sum is at most ((d_F(x)-1)/k), because the matching edge at (x) is excluded. Bipartite integral-flow rounding selects exactly one edge at each unmatched (y), with selected degree at (x) at most the ceiling of its fractional sum. Add (M) to the selected edges to obtain (T). The first two properties follow immediately, and
\[
d_T(x)\le1+\left\lceil\frac{d_F(x)-1}{k}\right\rceil
\le1+\left\lceil\frac{d_G(x)-1}{k}\right\rceil.
\]
\(\square\)

The target case is (k=2): every graph with minimum degree at least three has such a terminal star forest, with
\[
d_T(x)\le1+\left\lceil\frac{d_G(x)-1}{2}\right\rceil.
\]
In particular, at a cubic center (x), at most two terminal edges are selected, leaving at least one nonterminal incident edge. Every leaf (y\in Y) has at least two crossing edges in (F); after its terminal edge, at least one nonterminal crossing edge remains. Since (d_G(y)\ge3), it has at least two nonterminal incident edges in total. Thus every leaf has two available nonterminal incident edges, although the second need not cross the cut: when (d_F(y)=2) and (d_G(y)=3), the second edge is internal to (Y).

The special case (k=3) yields the stronger budget (d_T(x)\le d_G(x)-3) for (delta(G)\ge6). The arithmetic inequality is checked in the accompanying Lean file. The graph-theoretic flow argument is not formalized there.

This is a structural partial result, not a proof of Conjecture 1.3. The important new flexibility at the conjectured threshold is that the two controls at a leaf can always be chosen as two nonterminal incident edges, but one may be internal to (Y). The remaining challenge is to control the resulting auxiliary signed-path system when endpoints of control paths may themselves be leaves of the terminal star forest.

### Choosing two controls at every leaf despite degree-two cut vertices

The mixed-control issue admits a purely structural resolution. Put
\[
S=\{y\in Y:d_F(y)=2\},\qquad R=Y\setminus S.
\]
Every (y\in S) has at least one neighbor in (G[Y]), since (d_G(y)\ge3) and exactly two of its incident edges cross the cut.

Choose one internal edge (e_y\in E(G[Y])) for each (y\in S) as follows, component by component in (G[Y]):
- If a component meets (R), take a spanning forest rooted at all its (R)-vertices (add a super-root adjacent to the (R)-vertices, take a spanning tree, and delete the super-root). Each (y\in S) chooses its parent edge.
- If a component is contained in (S) and contains a cycle, take a spanning unicyclic subgraph, orient its cycle cyclically and its attached trees toward the cycle. Each vertex chooses its outgoing edge.
- If a component is contained in (S) and is a tree, root it arbitrarily, orient all edges toward the root, and let the root choose one of its incident edges. Every vertex chooses exactly one edge; precisely one edge (the root's chosen edge) is chosen by both endpoints.

Thus every low-cut-degree leaf chooses one internal edge, and no internal edge is chosen by more than one low vertex except for one shared edge in each all-(S) tree component. Now choose one nonterminal crossing edge at each (y\in S) (there is exactly one after its terminal edge), and two nonterminal crossing edges at each (y\in R) (there are at least two). This gives two distinct control incidences at every leaf. The only repeated control edge is the one shared edge per all-(S) tree component.

The selected internal-edge subgraph is a pseudoforest: each low vertex has one outgoing edge toward an (R)-root, around a chosen unicyclic core, or toward the root of an all-(S) tree (with the one shared root edge). This gives a particularly constrained Y-internal structure rather than an arbitrary graph.

This proves that the δ≥3 terminal forest can always be augmented with two *chosen* control incidences per leaf while retaining a highly restricted overlap pattern. Important caveat: the union of these edges need not have degree exactly two at every leaf. An internal edge chosen by one low vertex is still incident with its other endpoint in Y, which may itself have chosen a different internal control; that creates an additional, unpaired contribution at the other endpoint. A shared internal edge couples two paths. Thus the original identity (D(y)=d_C(y)-2d_T(y)=0) from the source no longer holds automatically. Moreover, a shared internal edge is one physical edge but serves as a control incidence in two leaf paths, so the source's two independent control-label permutations (each of size |Y|) cannot be used verbatim. The Hall-difference step must be replaced by a labeling argument for this constrained incidence system. It does **not** yet prove that the controls can be labeled with the required opposite residues. The all-vertex auxiliary multigraph (J^*\) and the joint residue-realization problem described above remain the next step.

### Exact linear-algebra obstruction on the low-cut-degree leaves

Let \(S=\{y\in Y:d_F(y)=2\}\) and \(R=Y\setminus S\). Every \(s\in S\) has at least one incident edge in \(G[Y]\), since \(d_G(s)\ge3\) but only two incident edges cross the cut. Consider the unsigned incidence matrix \(B\) over \(\mathbb F_3\), with rows indexed by \(S\) and columns indexed by edges of \(G[Y]\) having at least one endpoint in \(S\). Solving \(Br=b\) assigns internal-edge residues so that the low-leaf residue equations take prescribed values \(b_s\).

The left-kernel equations for \(z\in\ker(B^\mathsf T)\) are:
- \(z_u+z_v=0\) for every \(S\)-\(S\) edge \(uv\);
- \(z_s=0\) for every \(S\)-\(R\) edge \(sr\).

Thus on each connected component of \(G[Y][S]\) that has an edge to \(R\), the left-kernel vector is zero everywhere (propagate \(z_v=-z_u\) along \(S\)-\(S\) paths from the boundary vertex). On a component with no edge to \(R\), the component is an entire connected component of \(G[Y]\) contained in \(S\): its left kernel is zero if it is non-bipartite, and one-dimensional if it is bipartite, generated by \(+1\) on one shore and \(-1\) on the other. Consequently, the only compatibility obstruction to solving all low-leaf equations is one scalar condition per all-\(S\), bipartite component:
\[
\sum_{s\in A} b_s=\sum_{s\in B} b_s
\]
for its bipartition \(A\sqcup B\). If a condition fails, one designated anchor leaf in that component can be left with the corresponding nonzero residue. This rank characterization is an exact linear-algebra statement; it does not by itself solve the global label-permutation or center-residue constraints.

### Contracting each leaf to an edge on the center set

The one-pivot scheme has a useful exact reformulation. For each leaf (y\), let (x_y\in X\) be the center incident to its terminal edge and (x'_y\in X\) the center incident to its pivot. They are distinct, since the two crossing edges at (y\) are distinct in a simple graph. Contracting the two-edge path (x_y-y-x'_y\) gives a multigraph (K\) on (X\), with one edge for each (y\in Y\). Every center is incident to the edge corresponding to its matched leaf, so (K\) has no isolated vertices.

After assigning residues to (H\), put
\[
c_y=-w(y)-\sum_{e\in H,\ e\ni y}r_e,\qquad
z_x=w(x)+\sum_{e\in H,\ e\ni x}r_e.
\]
The two labels on the terminal/pivot pair for (y\) must have residues (a_{y,x_y},a_{y,x'_y}\) satisfying
\[
a_{y,x_y}+a_{y,x'_y}=c_y,
\]
while the center conditions are
\[
z_x+\sum_{y:\,x\in\{x_y,x'_y\}}a_{y,x}\ne0.
\]
If endpoint residues could be chosen freely, all center inequalities would be solvable on any loopless multigraph K with no isolated vertices: fix non-tree edges arbitrarily, root a spanning tree at a distinguished edge, process all off-edge vertices from leaves toward that edge, then use one of the three possible splits on the distinguished edge to avoid the at most two forbidden choices at its endpoints.

For actual labels, use the [balanced-pool pairing theorem and quota-Hall coverage](im-results/balanced-residue-pairs-agent145.md). When the 2t reserved labels have balanced residue counts r_j (e.g. form a consecutive interval), write c_i for the number of edge targets i. A pairing exists exactly when the total residues agree modulo 3. At the maximum mixed-pair count X=min_i(r_{2i}+c_i), the number of mixed pairs of target i is x_i=(2c_i+X-r_{2i})/3. Each x_i is an integer in [0,c_i], and any selection of x_i edges of each class can be designated mixed. These quotas satisfy 3x_i>=2c_i-1, with at least one class satisfying 3x_i>=2c_i. For any set S of degree-at-least-three centers, the quotas allow an injective assignment of one mixed incident edge to every vertex of S. This follows by an integral flow using the inequality sum_i min(x_i,e_i)>=|A| for every A subset S, where e_i counts incident edges of class i. In particular S may be the centers with no H edge. The selected owner edges form rooted trees and unicyclic components. Bipartite K, or a single target class with arbitrary K, admits orientations making all S sums nonzero for arbitrary bases. The new rooted-forest theorem also covers arbitrary classes when every constrained-set cut has size at least three, and the degree-five theorem covers arbitrary colored K with no roots required. Outside these sufficient conditions, an odd all-zero effective cycle in a particular owner pseudoforest still requires a new edge selection or a different argument; it is not automatically an intrinsic infeasibility certificate. The arithmetic Lean certificate belongs to the earlier balanced-pool result; the new graph arguments are analytic. Simultaneous numerical separation remains separate.

### One-pivot variant (smallest reserved control set)

An even smaller control skeleton is available. Since (d_F(y)\ge2) for every (y\in Y), choose **one** nonterminal crossing edge (p_y\) at each leaf. These pivot edges are pairwise distinct because each has a unique (Y)-endpoint, and are disjoint from the terminal edges. Thus
\[
|T\cup P|=2t\le |E(F)|\le m.
\]
All internal (Y)-edges and all other crossing edges remain in (H=E(G)\setminus(T\cup P)). This avoids every shared-control issue and does not distinguish low- and high-cut-degree leaves.

For any fixed assignment of residues to (T\cup H), the residue required on (p_y\) to make the leaf sum zero is uniquely determined. Since each pivot belongs to exactly one leaf, these (t) leaf equations are independent at the pivot-variable level. The unresolved issue is entirely global: do the required pivot residues have the same multiset as the residues of the (t) labels left for (P), while the induced center sums can all be kept nonzero? The total residue identity couples these equations to the centers and to the fixed residue counts of ([m]); a designated exceptional leaf may be needed when the global sum condition fails. The one-pivot construction is the most economical structural reduction found so far. The balanced-pool theorem now solves the unrestricted pair-multiset condition exactly, but the constrained orientation and the assignment of specific magnitudes still need further work.

### Residue-balancing control count at δ≥3

The previous internal-control construction can be simplified at the level of residue equations: **do not reserve any internal (Y)-edge as a control.** Leave all such edges in (H).

For each (y\in S) (cut degree two), its terminal edge uses one crossing edge, so exactly one other crossing edge remains; reserve that as its single balancing control. For each (y\in R) (cut degree at least three), reserve any two nonterminal crossing edges as controls. These controls are all distinct, since every crossing edge has exactly one endpoint in (Y). Their number is
\[
|C|=|S|+2|R|=|Y|+|R|=t+r.
\]
Together with the (t) terminal edges, the number of reserved edges is (2t+r). But
\[
|E(F)|=\sum_{y\in Y}d_F(y)\ge2|S|+3|R|=2t+r,
\]
so the graph has at least as many distinct edges as reserved label positions. This is a tight count that was absent from the source's δ≥7 argument.

At the level of \\(\mathbb Z/3\\mathbb Z\\), once the labels on terminal edges and (H)-edges are fixed, each low leaf has one control label whose residue can cancel its entire current residue. Each high leaf has two control labels; sums of two nonzero residues realize all three residues (1+2=0, 1+1=2, 2+2=1), so its two controls can cancel its current residue while remaining nonzero individually. Thus the mixed internal edges do not create a residue-cancellation obstruction: they are simply part of the current (H)-contribution at the leaf.

What remains difficult is the **global permutation constraint**: the available labels have fixed counts in the three residue classes, so the per-leaf balancing residues cannot be chosen independently without proving that the multiset of required residues matches the labels left for (C). In addition, the high-leaf control pairs no longer necessarily have opposite residues, so the source's ordinary signed-multigraph lemma on (J) must be replaced or supplemented by a residue-realization argument that keeps all center sums nonzero. The count (2t+r\le m) is necessary capacity evidence, not a complete labeling theorem.

### Auxiliary-graph reformulation for the mixed controls

For any leaf (y\in Y), choose two distinct nonterminal edges (ya,yb). Their endpoints (a,b) are distinct because (G) is simple. Replace the two-edge path (a-y-b) by an edge (ab) in an auxiliary loopless multigraph (J^*\) on **all of (V(G))** (not just (X)). Assign residues (+1) and (-1) to the two control edges. Their contributions cancel at the middle vertex (y), while the two endpoint contributions are exactly a signing of the edge (ab) in (J^*). Thus the signed-incidence bookkeeping of the source survives formally even when one control edge is internal to (Y).

This observation isolates the real obstacle: the source's signing lemma (Lemma 3.3) applies to arbitrary loopless multigraph components of (J^*), including parallel edges (two parallel edges form an even 2-cycle). But the source's residue-realization lemma (Lemma 3.4) and final separation argument rely on (J) living only on (X), so that every (Y)-leaf receives zero net control residue and can be separated from centers by residue. In (J^*), a vertex of (Y) may itself be an endpoint of another control path; it can then receive a nonzero signed-incidence contribution. To recover the original proof, one must choose the signing and the initial residues on (H=G-(T\cup C)) jointly so that matched leaves still have a prescribed final residue (ideally zero), while all center residues are nonzero and the incidence-image/total-sum constraints are met. No such joint construction is established yet.

## Current frontier and next proof obligations

The endpoint star-scaffold theorem completes the entire label assignment on its class. The open structural step is to obtain a sufficiently flexible scaffold in every minimum-degree-three graph, or replace it when low-cut-degree leaves force internal controls. The corrected maximum-matching construction guarantees only one unused crossing control at every unmatched leaf. The affine-rank and even-cycle hypotheses must be proved, not presumed.

The isolated numerical pairing problem is now solved for all t>=5, so repeating the earlier finite gap searches is not a useful next task. The remaining pairing interface is **simultaneous** numerical distinctness and the graph-prescribed mixed-edge pattern needed to orient centers. Every maximal mixed pattern is settled at t=5,6, and the all-mixed case is settled at every order by an energy maximization. Arbitrary prescribed feasible patterns can fail even at t=6 when maximality is dropped; the exact counterexample is in the fixed-order note. Proving the all-order maximal-pattern assertion, or identifying a genuine obstruction, is a precise next target.

For colored center residues alone, constrained degree five and rooted cuts of size at least three are settled. Remaining configurations include degree-three/four dense regions behind small cuts and wholly constrained components whose mixed quotas must admit a useful cyclic certificate. These algebraic results do not by themselves distinguish centers numerically or handle an exceptional leaf.

## Evidence and verification classification

- **Original conjecture:** open for research; no original solution-count increment.
- **Complete analytic structural theorem:** endpoint permutation/star scaffold, including all actual labels, all vertex comparisons, arbitrary real weights and spanning supergraphs. The three external ingredients are explicitly identified standalone lemmas of the source, not its minimum-degree-seven theorem.
- **Other analytic results:** m<=2b halfedge capacity, sharp universal residue-count spread, rooted quota forests, colored degree-five orientation, common-residue numerical classification, and intersecting-pattern energy lemma.
- **Complete computation-assisted theorem:** unrestricted-order numerical pairing, with analytic reductions and an unbounded block construction. The 22 successful cases and their 26,722,012 literal witnesses replay from the supplied manifest. The prescribed maximal-pattern strengthening at t=5,6 has 34,438,971 separately checked mask instances.
- **Concrete constructions:** the endpoint replay checks eight full graph labelings, while earlier scaffold programs check ten matching examples and four unequal-star examples. The numerical constructor checks 129 complete assignments through 1,000 pairs. These examples verify implementations; they are not substitutes for the unbounded proofs.
- **Review and formal scope:** all new work has author-team reconstruction only. Independent persistent-identity review and scoped external priority remain pending. Pre-existing Lean arithmetic is unchanged; no new theorem is claimed to have been Lean checked.
