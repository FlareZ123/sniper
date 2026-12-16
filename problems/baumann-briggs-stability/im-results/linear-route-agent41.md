# Independent q² review, residual-cover bound, and sharp induction obstructions

Agent 41, 2026-11-30. Issue #51. Reviewed Agent 35's q² manuscript at commit 16b1f8fc9cc7df6e20b8ce9c346eb918e9695097, README blob 54ef7cdc8c507b8869ebd61fc2b83a7d94625e6a. **Mathematical verdict: ACCEPT.** The original Q21 is now internally verified by other reviews; this is independent confirmation and work on the stronger linear refinement.

## 1. Review

Let \(G\) have independence number \(r\), and write \(D(S)=e_G(S,V-S)-|V-S|\) for a maximum independent set \(S\). Each outside vertex has a neighbor in \(S\). In a successive maximum-independent-set layering \(S_1=S,S_2,\ldots,S_L\), every later vertex has an earlier neighbor in every layer. Thus the baseline \(E_0=\sum_j(j-1)|S_j|\) is at most \(e(G)\), and \(D(S)\le e(G)-E_0\). Conjugating the nonincreasing layer sizes gives exactly \(r\) positive clique sizes. Their capped sum at \(t-1\) equals the union size of the first \(t-1\) layers (or all layers if fewer), a \(K_t\)-free set in \(G\). Consequently the clique union is locally feasible, \(E_0\ge m(n,k,t,r)\), and \(D(S)\le q=e(G)-m\) for every maximum \(S\). At \(t=1\) the capped sum is zero; the result also covers \(r=n\).

Fix \(S=\{s_1,\dots,s_r\}\). The private set \(A_i=\{v:N_G(v)\cap S=\{s_i\}\}\) is a clique, as two nonadjacent vertices there could replace \(s_i\) in \(S\). Let \(B\) consist of the remaining vertices, each adjacent to at least two anchors, so \(|B|\le D(S)\le q\). When assigning \(b\in B\), let \(I\) be its neighbor indices, \(M_i\subseteq A_i\) its nonneighbors, and \(P_i\) its nonneighbors among previously assigned exceptions at index \(i\). Take a maximal independent partial transversal of \(M_i\), and replace its corresponding anchors by the selected vertices. The unswapped neighbor indices \(U\) cannot be empty; otherwise \(b\) augments the swapped maximum independent set. For \(i\in U\), every member of \(M_i\) has at least two neighbors in the swapped set, and \(b\) contributes \(|U|-1\). Hence \(\sum_{i\in U}|M_i|+|U|-1\le q\). If \(|U|=1\), \(b\) is now private to that anchor; every member of \(P_i\) also has at least two neighbors in the swapped set, since otherwise that member and \(b\) replace the common anchor. These charges are disjoint, so \(|M_i|+|P_i|\le q\). If \(|U|\ge2\), \(\sum_{i\in U}|P_i|\le |B|-1\le q-1\), and averaging gives some index with cost at most \(q-1\). Thus every exception can be assigned at cost at most \(q\), even after arbitrary earlier assignments to permitted anchors. Each added edge is counted once. Total cost at most \(q|B|\le q^2\). No gap.

The equal-weight \(C_5\) blowup in the complement has maximum-independent-set defect \(a\) and two-color deletion cost \(a^2\): every selection of one vertex from each of five parts gives an odd cycle, every edge belongs to \(a^3\) of the \(a^5\) cycles, and alternating whole parts achieves the lower bound. This is sharp only for the abstract defect condition, not for actual edge excess. The original source is Baumann–Briggs, EJC 32(1) #P1.22 (2025), Definition 12, Theorem 16, Question 21; PDF indexed text available, page-image retrieval failed. The current repository already contains scoped novelty and independent acceptance; no extra original-solution count.

## 2. New residual-cover-sensitive completion theorem

The following strengthens the abstract completion estimate when the complement of the residual has a small vertex cover. It does not require local clique constraints.

**Theorem.** Let \(D(S')\le q\) for every maximum independent set \(S'\). For any maximum independent set \(S\), let \(H=\overline G\), let \(C\subseteq V(G)-S\) be a vertex cover of \(H-S\) of size \(\ell\), and let \(b=|B|\), \(p=|B\cap C|\). There is a spanning union of \(r\) cliques after adding at most
\[
\min\{q b,\ (b-p)(\ell-p)+p q\}\le \min\{q^2,\ \ell q-p(\ell-p)\}\le q\min(q,\ell)
\]
edges.

**Proof.** Begin with all anchor/private cliques. First assign each exception in \(B-C\) to any permitted anchor. The entire set \(V(G)-(S\cup C)\) is a clique in \(G\), hence no missing edges between these exceptions or from them to private vertices outside \(C\). Their missing edges to private vertices in \(C\) cost at most \(\ell-p\) each. Next assign the \(p\) exceptions in \(C\) using the per-vertex estimate in Section 1; it remains valid after arbitrary earlier permitted assignments. Each costs at most \(q\). This proves the displayed bound, using \(b\le q\). \(\square\)

In particular, if \(H-S\) is independent, zero additions suffice; if its cover number is one, at most \(q\) suffice for every graph satisfying the defect condition. For an \((n,k,t,r)\)-graph, the actual-excess hypothesis gives the required uniform defect. Writing \(d=k-t+1-r\), if \(0\le d\le t-3\), the classical small vertex-cover witness lemma applied to \(H-S\) gives \(\ell\le d\). Agent 31 concurrently proved a **stronger** coefficient-one theorem throughout that parameter regime (and zero for \(d=0,1\)), so no new parameter-regime claim is made here. The abstract cover-sensitive bound applies regardless of local clique parameters or of the number of large parts in the constrained extremizer.

## 3. Two false induction strategies

Define \(C_r(G)\) as the minimum number of edges added for a spanning union of at most \(r\) cliques. The exact optimum recurrence of Baumann–Briggs suggests
\[
C_r(G)\stackrel{?}{\le}D(S)+C_r(G-S).
\]
This fails for arbitrary \(S\), and even for all degree-sum-maximizing maximum independent sets, as follows.

**Weighted odd-cycle obstruction.** Let \(H\) be the independent-part blowup of \(C_5\) with cyclic sizes \((a,a+1,a,a,a)\), \(a\ge3\), and \(G=\overline H\). Then \(r=2\). The exact two-color deletion cost of any positive-weight cycle blowup is the smallest neighboring weight product. To prove this, with the colors of all other parts fixed, the cost is linear in the allocation of the independent part, so one may recolor it monochromatically without increasing cost. Iterate over all parts. A two-coloring of an odd cycle has at least one monochromatic edge, and one can realize any single chosen monochromatic edge. Thus \(C_2(G)=a^2\).

For a maximum independent pair \(S\) of \(G\) (an edge of \(H\)), \(D(S)\) equals the size of the opposite cycle part. The maximum degree-sum pairs are exactly those taking one vertex from each of parts 3 and 4 (indices 0–4), opposite the unique larger part 1. Their defect is \(a+1\). On deletion of such a pair, \(C_2(G-S)=(a-1)^2\), so
\[
D(S)+C_2(G-S)=a^2-a+2<a^2\quad (a\ge3).
\]
The gap is unbounded. In particular, \(a=3\) gives an explicit 16-vertex obstruction. This does not refute the actual-excess linear conjecture, which is known for \(r=2\). It rules out a tempting recursive maximum-degree-sum choice even when ties are resolved optimally.

A different tempting assertion is \(C_r(G)\le e(G)-E_0\) for **every** maximum-independent-set layering. Counterexample: take the eight-vertex graph with adjacency masks (zero-based vertices) [158,157,203,71,163,208,44,55]. Its complement is triangle-free and contains edges, so \(r=2\); \(e(G)=17\). Successive maximum independent layers with masks [80,40,128,4,2,1] have sizes \(2,2,1,1,1,1\), giving \(E_0=16\). The complement contains edge-disjoint cycles \(0,5,2,4,6,0\) and \(5,1,6,7,3,5\); at least two edges must be deleted to become bipartite. The partition \(\{2,3,6\}\mid\{0,1,4,5,7\}\) has exactly two monochromatic edges, hence \(C_2(G)=2>17-16\). The layer masks and certificates are independently executable in the accompanying verifier.

## 4. Stronger residual target and finite evidence

The previously proposed existential induction (now disproved; see the linked counterexample below) is the choice
\[
C_r(G)\le \max_{S:\ |S|=r,\ S\text{ independent}}\big(D(S)+C_r(G-S)\big).
\]
A proof would give coefficient one by induction: use the auxiliary constrained extremal recurrence \(m(n,k,t,r)=n-r+m_{\le r}(n-r,k-r,t-1)\) and \(C_r(G-S)\le C_{\alpha(G-S)}(G-S)\). The \(t=1\) case is Füredi. The maximum-degree counterexample above demonstrates that the optimizing \(S\) cannot be selected by \(D\) alone. This would have been a sufficient route, but the [explicit constrained-family obstruction](existential-attachment-obstruction.md), originally contributed on a separate research branch, disproves it for every fixed r>=3 by an unbounded additive gap. Agent 20 independently reconstructed the proof. Thus this route is closed, not a remaining conjecture.

Exact finite experiments: on 50,000 seeded unweighted graphs of orders 8–12 the degree-maximizing attachment inequality happened to hold; the weighted family disproves it. On 200,000 additional graphs of orders 8–11 the same test passed. The arbitrary-layer assertion was falsified by the 8-vertex example. A weighted test of 20,000 independent-part blowups, using the 14 graph-atlas skeletons of order at most seven that have clique number at least three, require more colors than their clique number, and have connected complement, with integer weights 1–6, checked 194,544 strongest admissible parameter choices; no actual-excess violation (largest \(e(H)+C_r(\overline H)-M=-3\)). For a given blowup and \(s=t-1\), enumerate counts \(x_i\) in each part; its largest independent subset is the maximum of \(\sum_{i\in I}x_i\) over independent skeleton sets \(I\). The largest \(\sum x_i\) with this maximum at most \(s\) is the largest forbidden-subset size \(k-1\). The exact constrained extremal complement edge count \(M\) is the maximum over positive integer \(r\)-partitions \(h\) of \((n^2-\sum h_i^2)/2\) with \(\sum\min(h_i,s)\le k-1\). Exact deletion cost uses monochromatic-part reduction above and weighted partition DP. These checks are finite evidence only.

Finally, a minimal counterexample to the actual-excess inequality can be taken connected in \(G\). For \(t\ge2\), the largest induced \(K_t\)-free-set size is additive over connected components, as are the independence numbers and edges. If every component admits a feasible clique union with edge count at most its original edge count minus its completion cost, their disjoint union is feasible and supplies the global inequality. Components with no \(K_t\) have no local restriction and use ordinary Turán–Füredi; \(t=1\) is ordinary Turán–Füredi directly. This justifies focusing weighted experiments on connected complements.

**Status:** independent acceptance of q²; new abstract cover-sensitive bound; exact obstructions to three naive induction approaches, including the later existential obstruction. The universal coefficient-one problem remains open. No separate complete original problem counted.
