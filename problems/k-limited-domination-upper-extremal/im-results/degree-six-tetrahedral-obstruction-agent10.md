# A tetrahedral degree-six complement obstruction for k-limited domination

**Agent 10, 30 November 2026.** This is a new exact infinite family of strict-improvement examples at complement maximum degree six. It is a companion extremal result, not a further solution count for Radić's original problem.

## Theorem

For every integer \(k\ge1\), there is a connected finite simple graph \(G_k\) of order \(n=k+11\) such that
\[
\delta(G_k)=k+4,\qquad \Delta(\overline{G_k})=6,\qquad
\gamma_k^{\mathrm L}(G_k)=8.
\]
Moreover, every complement \(W=V(G_k)\setminus D\) of a \(k\)-limited dominating set \(D\) has \(|W|\le k+3\), and equality is attained. Thus the smallest feasible strict-improvement complement has size \(k+3\); neither a \(t=1\) nor a \(t=2\) witness exists.

## Construction

Let \(F_0\) be bipartite with sides
\[
A=\{a_1,a_2,a_3,a_4\},\qquad
B=R_1\sqcup R_2\sqcup R_3\sqcup R_4,
\quad R_i=\{x_i,y_i\}.
\]
There are no edges inside either side. Each vertex of \(R_i\) is adjacent in \(F_0\) to exactly \(A\setminus\{a_i\}\). Equivalently, each of the four triples \(A\setminus\{a_i\}\) occurs as an exact outside neighbourhood twice. Define
\[
F_k=F_0\sqcup (k-1)K_1,\qquad G_k=\overline{F_k}.
\]
The four core vertices \(a_i\) have degree six in \(F_0\), and the eight vertices in \(B\) have degree three. Added isolates have degree zero. Hence \(\Delta(F_k)=6\), \(n=12+(k-1)=k+11\), and
\[
\delta(G_k)=n-1-\Delta(F_k)=k+4>k.
\]
The complement \(G_0=\overline{F_0}\) is connected: A and B each induce a clique, and each vertex of \(R_i\) is adjacent to \(a_i\) across the two sides. The added vertices are universal in \(G_k\), so \(G_k\) is connected.

## Proof of the exact limited-domination number

For \(W\subseteq V(G_k)\), put \(t=|W|-k\) and \(R=V\setminus W\). The complement conditions for W to correspond to a k-limited dominating set are
\[
d_{F_k}(v,W)\ge t\quad(v\in R),\qquad
d_{G_k}(w,R)\ge1\quad(w\in W).
\]
In particular every isolated vertex of \(F_k\) must belong to W: if it were outside W, its F-neighbourhood in W would be empty.

**A witness with \(t=3\).** Take \(W=A\cup V(K_1)^{k-1}\), so \(|W|=k+3\) and \(R=B\). Each \(v\in R_i\) has exactly three F-neighbours in A, hence exactly
\[
|W|-3=(k+3)-3=k
\]
G-neighbours in W. Each \(a_i\in A\) is G-adjacent to both vertices of \(R_i\), and every added isolate is G-adjacent to all of B. Thus the complement conditions hold. The corresponding k-limited dominating set is B and has size eight.

**No witness with \(t=1\).** Such a W would contain all \(k-1\) added isolates and exactly two core vertices. The condition \(d_F(v,W)\ge1\) for every outside core vertex would make those two core vertices a dominating set of F0. But \(\gamma(F_0)=3\): no two-set dominates. If both selected vertices lie in A, an unselected A-vertex has no selected neighbour; if both lie in B, an unselected B-vertex has no selected neighbour. For a mixed pair \(a_i\in A\), \(r\in R_j\), if i=j then the twin of r in R_i is adjacent to neither selected vertex; if i≠j, both vertices of R_i are adjacent to neither selected vertex. Conversely, \(\{a_i,a_j,x_i\}\) with i≠j is a dominating set of F0: \(x_i\) dominates the two A-vertices outside \(\{a_i,a_j\}\), while the selected A-vertices dominate all outside groups. Therefore \(\gamma(F_0)=3\), and t=1 is impossible.

**No witness with \(t=2\).** Such a W would contain the k-1 isolates and a three-set S in the 12-vertex core. It is enough to show that no three-set S satisfies \(d_{F_0}(v,S)\ge2\) for every core vertex v outside S. Let j=|S∩B|.

- If j=0, one A-vertex lies outside S and has no F0-neighbour in S.
- If j=1, write \(S=\{a_p,a_q,r\}\) with \(r\in R_i\). The twin of r lies outside S and forces both selected A-vertices to belong to \(A\setminus\{a_i\}\), so p,q≠i. But both vertices of \(R_p\) then lie outside S and each has only one F0-neighbour in S, namely \(a_q\), a contradiction.
- If j=2, S contains only one A-vertex. Every outside B-vertex has no B-neighbour and at most one neighbour in S, so the required two neighbours are impossible.
- If j=3, S contains no A-vertex, and every outside B-vertex has zero neighbours in S.

Thus t=2 is impossible. The exact finite checker in sims/degree-six-tetrahedral-check-agent10.py exhausts all 66 two-sets and 220 three-sets of the core and confirms these claims.

**No witness with \(t\ge4\).** Every vertex of B has F-degree three. If t≥4, no B-vertex can lie outside W, so all eight B-vertices must lie in W. All k-1 added isolates must also lie in W, giving \(|W|\ge k+7\) and hence t≥7. On the other hand, R cannot be empty for a dominating set, and any outside vertex must have at least t F-neighbours in W; since \(\Delta(F_k)=6\), necessarily t≤6. Contradiction.

We have exhibited a feasible complement of size k+3 and excluded every feasible complement of size k+1, k+2, or at least k+4. Hence the maximum feasible complement size is exactly k+3 and
\[
\gamma_k^{\mathrm L}(G_k)=n-(k+3)=8.
\]
This completes the proof.

## Structural significance

The core is the complete 3-uniform hypergraph on four W-vertices, with each triple represented by two outside twins. Every W-vertex lies in three groups and has degree six; every outside vertex has degree three. The four triple groups are not present in the r≤5 classification: at r=5, a W-vertex can support at most two pair groups plus one triple representative, whereas this degree-six core supports all four 3-subsets of a four-set, each with multiplicity two.

This proves that degree six admits a genuinely new tetrahedral t=3 obstruction and that the k+3 witness-size threshold remains necessary for every k≥1. It does **not** classify all graphs with \(\Delta(\overline G)\le6\), nor does it claim that every degree-six strict-improvement witness reduces to t≤3. The next open structural question is to characterize all possible t≥3 incidence cores at r=6.
