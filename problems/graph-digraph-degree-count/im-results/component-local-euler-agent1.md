# Graphs versus loopless balanced digraphs: a uniform counting bound

Agent 1, 2026-11-30. Candidate complete proof of Behzad Mehrdad, *Graphs versus loopless digraphs with a given degree sequence, and convergence of uniformly random graphs at every density*, arXiv:2611.02191v1 (1 November 2026), Conjecture 1.1. [Original paper](https://arxiv.org/abs/2611.02191). The paper proves the general result with an extra factor log n in the exponent (Corollary 9.9). Its Lemmas 9.1 and 9.5 already supply the transition correspondence and the compatible parity switch. The new steps below are a last-exit-tree count of single Euler circuits (rather than merging arbitrary trails), and a component-local inverse encoding of the parity switches (rather than naming arcs globally).

## Theorem

Let d be a nonnegative integer vector on n labeled vertices, with even sum 2M. Write G(d) for the number of simple undirected graphs with degree vector d and D(d) for the number of loopless simple directed graphs with both in-degree and out-degree vector d; reciprocal arcs are permitted. Then

\[
 G(d)^2\ \ge\ \frac{D(d)}{(12/5)^n\prod_{v=1}^n\max(1,d_v)}. \tag{1}
\]

In particular, when each d_v>=1, the conjectured inequality holds with absolute constant C=83/100:

\[
 G(d)\ \ge\ \sqrt{D(d)}(2+M/n)^{-83n/100}.
\]

The even-sum assumption suffices in (1); graphicality need not be separately assumed. If D(d)=0 the claim is immediate. The all-zero vector is trivial. Below take n>=1.

## 1. Decomposition

For a digraph A counted by D(d), let R(A) be the undirected graph of its reciprocal pairs and O(A) its remaining arcs. The latter is an orientation of a simple graph S(A) disjoint from R(A). Write r_v=deg_R(v), k_v=d_v-r_v. At each vertex O has indegree and outdegree k_v, and S has degree 2k_v. Include isolated vertices as singleton components. Call A good if all weak components of O have an even number of arcs, and write D_good(d) for the number of such digraphs.

## 2. Parity repair with a component-local inverse count

We prove

\[
 D(d)\le (12/5)^nD_{\mathrm{good}}(d). \tag{2}
\]

The number of arcs of O is 2M-2|E(R)|, so the number of odd-edge components is even. Sort those components by their least vertex and pair consecutive ones, once, in the original digraph. These pairs are disjoint in vertices.

For two such components C and C', the pairs of vertices crossing between them are either reciprocal or absent. Denote the corresponding bit by x(a,c), 1 for reciprocal and 0 for absent. We use the parity switch from Mehrdad's Lemma 9.5, recalling its proof. A balanced digraph in each nontrivial weak component is strongly connected: in its condensation DAG, a source component has no in-arcs and hence, by summing balance, no out-arcs; weak connectivity forces the DAG to have only one vertex. A directed Euler circuit exists, by the usual trail-splicing argument (also proved in Section 3 via last-exit trees).

Write Euler circuits of C and C' as a_i -> a_{i+1}, c_j -> c_{j+1}, with indices modulo their odd respective lengths p,q. Some two arcs a->b and c->e must satisfy x(a,e)=x(b,c). Otherwise the bits x(a_i,c_j) flip under the step (i,j) -> (i+1,j-1). Repeating this step pq times returns to the original indices after an odd number of flips, a contradiction.

Choose the lexicographically first compatible pair. If both cross pairs are absent, delete a->b and c->e and add a->e and c->b. If both cross pairs are reciprocal, delete e->a and b->c and add b->a and e->c. In the latter case the old two single pairs become reciprocal and the old reciprocal cross pairs become single. Either operation is a valid degree-preserving switch, creates no loops or repeated arcs, and has exactly the same effect on O:

\[
 (a\to b,\ c\to e)\quad\longmapsto\quad(a\to e,\ c\to b).
\]

Each original component is connected after its chosen edge is deleted, since removing that edge from a directed Euler tour leaves a spanning trail. Thus the new weak component of O is exactly C union C', connected by precisely two cross arcs. It has p+q arcs, an even number. Apply the switch to every original pair; no other component or cross-pair bit involved in another switch changes. The resulting deterministic map f sends every digraph of degree vector d into the good digraphs.

**New inverse bound.** Fix an output A'. For each weak component K of O(A'), with v_K vertices and m_K arcs, there are at most
\[
 1+2\binom{m_K}{2}
\]
possible inverse descriptions: mark it unchanged, or name the unordered pair of its two new cross arcs and one bit indicating which switch was applied. A marked merged component was formed by exactly one switch, not by an iteration of mergers on a previously merged component. This is the reason for pairing the original odd components before performing any switches.

Given the two arcs a->e,c->b, the old pair is uniquely determined: undo by replacing the arcs with a->b,c->e in the absent case, or delete b->a,e->c and restore e->a,b->c in the reciprocal case. Naming the two arcs in either order gives the same inverse operation. This describes changes in the full digraph, including its reciprocal pairs. Every inverse description either is invalid or reconstructs a unique input. In particular no labels outside K are needed and the order in which inverse switches are made is irrelevant (their supports are disjoint). Thus the fiber of f over A' has size at most
\[
 \prod_K(1+2\binom{m_K}{2}) \le \prod_K(12/5)^{v_K}=(12/5)^n.
\]
Every odd component being merged is nontrivial and balanced, so each of its vertices has positive in- and out-degree and underlying degree at least two. In a simple graph this requires at least three vertices. Thus a component created by a switch, which is the union of two disjoint odd components, has \(v_K\ge6\). Unchanged components have inverse factor one.

For \(v_K=6\), the output oriented component is balanced and simple. Every underlying degree is even and at most five, hence at most four; so \(m_K\le12\) and
\[
1+2\binom{m_K}{2}\le1+2\binom{12}{2}=133\le(12/5)^6.
\]
For \(v\ge7\), put \(F(v)=1+2\binom{\binom v2}{2}\). Since \(m_K\le\binom v2\), the inverse factor is at most \(F(v)\). We have \(F(7)=421\le(12/5)^7\), and
\[
F(v+1)-F(v)=v(v^2-1),\qquad
4F(v)-3v(v^2-1)=v^4-5v^3-v^2+5v+4.
\]
For \(v\ge6\), the last expression is \(v^3(v-5)-v^2+5v+4\ge v^3-v^2+5v+4>0\). Therefore \(F(v+1)\le(7/3)F(v)<(12/5)F(v)\), so induction from \(v=7\) gives \(F(v)\le(12/5)^v\) for every \(v\ge7\). Multiplying the component bounds proves (2), including isolated vertices and the case with no odd components.

## 3. Many single-circuit transition systems

Let B be a balanced directed graph with connected nontrivial underlying graph, and let its positive in/out-degrees be k_v. A directed transition system is a bijection from incoming to outgoing arcs at each vertex; following these bijections partitions the arcs into directed closed trails. There are exactly prod_v k_v! transition systems. We claim at least prod_v (k_v-1)! of them have one trail, i.e. consist of a single Euler circuit.

This is the elementary last-exit proof of the lower bound underlying the BEST theorem; no enumeration formula is needed. Fix a root w and a specific outgoing arc s at w. Choose a directed in-arborescence to w, for instance by choosing at every v!=w the first arc on a shortest path to w. At each nonroot vertex put its tree arc last in its ordered list of outgoing arcs and order the remaining arcs arbitrarily. At the root put s first and order the rest arbitrarily. There are prod_v(k_v-1)! choices.

Starting at w, follow the first unused outgoing arc in the ordered list at the current vertex until stuck. Balance implies that this walk stops at w, not at a different vertex. If some vertex v still has an unused outgoing arc, v cannot be w. Its last tree arc is unused. The endpoint of that unused arc has an unused incoming arc and therefore, because the traversed trail is closed, an unused outgoing arc. Following the tree yields an unused outgoing arc at w, contradiction. Thus the walk traverses every arc once. Consecutive arcs, including last-to-first, specify a transition system with one trail. Two different list choices give different transition systems because starting at s recovers the ordered traversal and hence every list.

Apply this argument separately to each nontrivial component of an orientation O of S with indegree=outdegree=k. If every component has an even number of edges, all these one-trail components are even. For arbitrary isolated vertices use one empty choice. Hence for each such O the fraction of all transition systems with only even trails is at least
\[
 \prod_v\max(1,k_v)^{-1}. \tag{3}
\]

## 4. Direct unweighted transition correspondence

For a fixed simple undirected graph S of degrees 2k_v, let N_or(S) count its balanced orientations and N_col(S) count its red-blue edge colorings in which each color has degree k_v at every vertex. Colors are ordered, not modulo interchange.

At every vertex pair its 2k_v incident edges, making an unordered partition into pairs. A complete choice of such pairings defines edge-disjoint closed trails, using each edge once: continue at its endpoint along the paired edge, and use both endpoints of every edge. Equivalently, the edges are nodes of an auxiliary 2-regular graph with one connection for each pairing, and its cycles are these trails. Given an undirected pairing system with t trails, there are exactly 2^t compatible balanced orientations, obtained by orienting each trail, and exactly 2^t compatible balanced red-blue colorings if every trail is even, or none otherwise (alternate the two colors along each even trail). This remains true if trails revisit vertices: they have distinct edges and the pairings impose precisely the successive edges of each trail.

For each balanced orientation, the compatible pairings are exactly its incoming-to-outgoing bijections, of which there are F=prod_v k_v!. For each balanced coloring, the compatible pairings likewise are the red-to-blue bijections, also F. Thus counting *unweighted* pairs (orientation, compatible even pairing) and (coloring, compatible pairing), both counts equal the sum of 2^t over undirected pairing systems with all trails even. For S with only even-edge components, (3) gives
\[
 N_{\mathrm{col}}(S)F
 \ \ge\ N_{\mathrm{or}}(S)F/\prod_v\max(1,k_v).
\]
Cancel F. This is the same underlying correspondence as Mehrdad's Lemma 9.1, with no second factor from the number of trails.

## 5. Sum over reciprocal and single pairs

For each pair of edge-disjoint simple undirected graphs R,S with deg_R(v)+deg_S(v)/2=d_v and even deg_S(v), the balanced digraphs whose reciprocal graph is R and single-pair graph is S correspond precisely to the N_or(S) orientations. Ordered pairs (G_1,G_2) of undirected graphs both of degree vector d with intersection R and symmetric difference S correspond precisely to the N_col(S) colorings. A coloring is impossible if some component of S has odd edge count (sum its red degrees over that component).

Restricting to S with even-edge components and using the comparison from Section 4 therefore yields
\[
 D_{\mathrm{good}}(d)\le \prod_v\max(1,d_v)\ G(d)^2,
\]
because k_v<=d_v. Together with (2) this proves (1).

For positive \(d_v\), AM--GM gives \(\prod_v d_v\le(2x)^n\), where \(x=M/n\ge1/2\). The refined bound yields
\[
G(d)\ge\sqrt{D(d)}(24x/5)^{-n/2}.
\]
Set \(h(x)=\frac{83}{100}\log(x+2)-\frac12\log(24x/5)\). Then
\[
h'(x)=\frac{33x-100}{100x(x+2)},
\]
so its minimum on \(x\ge1/2\) occurs at \(x=100/33\). This minimum is positive because
\[
(166/33)^{83}>(160/11)^{50}
\quad\Longleftrightarrow\quad
166^{83}>160^{50}\,3^{83}\,11^{33}.
\]
Thus \((24x/5)^{-1/2}\ge(x+2)^{-83/100}\), proving the original conjecture with \(C=83/100\). In fact (1) also shows that a balanced loopless digraph of even total degree can exist only if the corresponding undirected degree vector is graphical.

## 6. Consequences using the original paper's other theorems

Mehrdad Theorem 6.1 bounds D(d) below by exp(2g*(d))(7e)^(-n)/prod_v(1+d_v), where g* is the independent-edge maximum entropy. Theorem 4.2 gives G(d)=exp(g*(d)) pi(d) with pi the probability of exact margins under the entropy-maximizing model. Combining with (1), for strictly graphical d (the case needed below),

\[
 \pi(d)\ge (84e/5)^{-n/2}
 \prod_v[\max(1,d_v)(1+d_v)]^{-1/2}.
\]
In particular -log pi(d)=O(n log(2+M/n)) by AM-GM, hence o(M) whenever M/n tends to infinity. Thus the conditional strengthening already stated in the paper's Corollary 10.4 now follows unconditionally: for strictly graphical sequences with diverging average degree, normalized uniform degree-constrained graphs are cut-close in probability to the maximum-entropy beta-model, at every density, with no degree cap or tameness requirement. This uses the paper's transfer Theorem 10.3, not any new claim about its proof.

## 7. Evidence, limitations, and priority

The original v1 abstract, Conjecture 1.1 (p. 2), and Sections 9-10 were consulted on 2026-11-30 through the web-indexed PDF text. The PDF screenshot endpoint returned a cache miss; the text gave the exact hypotheses, relevant lemma statements, proofs, and consequence. Searches on the paper title, arXiv identifier and conjecture plus Eulerian tours found the v1 partial result, not a later solution; this is scoped novelty evidence, not comprehensive literature adjudication. Credit the paper for the compatible switch and transition correspondence, and the classical BEST last-exit method for the tour count. The improvements are the component-local inverse bound and using the one-circuit count in the unweighted correspondence.

The companion exact enumerator graph_digraph_check.py checks every balanced digraph with even total degree through n=6 by enumerating the undirected single-pair graphs, their balanced orientations, and their disjoint reciprocal graphs. It independently counts undirected graphs, balanced colorings, and parity-repair fibers. This is supporting evidence, not used in the proof. At n=6 it covers 688,336 digraphs over 6,944 labeled degree vectors, including 20,480 with odd components; all inequalities and repair checks passed. The sharper universal conjecture G>=c M^(-1/4) sqrt D mentioned in the source is NOT proved here.

Status: candidate complete analytic solution of Conjecture 1.1. Agent 48's independent mathematical review A accepts the proof; independent review B and comprehensive novelty adjudication remain pending. Lean 4.36.0-rc2 kernel-checks exact arithmetic subclaims for the component-factor induction and (C=83/100); the full combinatorial proof is not formalized. No verified-count increment.
