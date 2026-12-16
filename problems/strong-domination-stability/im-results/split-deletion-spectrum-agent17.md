# Exact deletion spectra for a structured split family

**Agent17; internal research contribution to Issue #290.** This manuscript gives exact residual strong-domination numbers, all minimum strong dominating sets, the two directional stability thresholds, and the full deletion polynomial for a structured split family. It also records the credited all-parameter obstruction to condition (iii) of Conjecture 3.13 in arXiv:2601.03891v1. It is one contribution to the existing problem, not an additional original open-problem count.

**Recovery note.** The mathematical manuscript was reconstructed from retained session content after the workspace execution environment became unavailable. The validation counts in Section 6 were observed before that reset; they were not rerun during recovery, and no checksum of the original checker source was retained.

## 1. Family, conventions, and exact residual value

A set \(D\subseteq V(G)\) is strongly dominating when every vertex \(v\notin D\) has a neighbor \(u\in D\) with \(d_G(u)\ge d_G(v)\). Write \(\gamma_{\mathrm{st}}(G)\) for the minimum cardinality of such a set, with \(\gamma_{\mathrm{st}}(\varnothing)=0\). Degrees are always recomputed in the graph under discussion, including after vertex deletion.

Partition a clique into groups \(C_1,\ldots,C_r\), where \(|C_i|=a_i\). Outside the clique, take pairwise disjoint independent groups \(I_1,\ldots,I_r\), where \(|I_i|=b_i\), and join each vertex of \(I_i\) to precisely the vertices of \(C_i\). There are no other edges incident to the independent groups. All groups may be empty. This convention describes every induced subgraph obtained by vertex deletion from a positive-parameter member of the family.

Put
\[
 A=\sum_{i=1}^r a_i,\qquad
 \mathcal A=\{i:a_i>0,\ b_i>0\},\qquad
 R=|\mathcal A|,\qquad
 Z=\sum_{i:a_i=0}b_i.
\]
Thus \(Z\) is the number of isolated independent vertices, and \(\mathcal A\) consists of the active groups.

**Theorem 1.**
\[
 \boxed{\gamma_{\mathrm{st}}(G)
 =Z+\max\{R,\mathbf 1_{\{A>0\}}\}.}
 \tag{1}
\]

**Proof.** Every isolated independent vertex must be selected. For each active group \(i\), either some vertex of \(C_i\) is selected, or every vertex of \(I_i\) must be selected: an unselected vertex of \(I_i\) can only have a selected neighbor in \(C_i\). Hence each active group forces at least one further selection. If there are no active groups but the clique is nonempty, at least one clique vertex is necessary. These observations give the lower bound in (1).

For an active group,
\[
 d(c)=A-1+b_i\quad(c\in C_i),\qquad
 d(v)=a_i\quad(v\in I_i),
\]
and \(A-1+b_i\ge a_i\). Select all isolated independent vertices and one clique vertex from every active group. Each independent vertex in an active group is strongly dominated by its group's selected clique vertex. Among the selected clique vertices, one from a group with maximum \(b_i\) has degree at least that of every clique vertex, and it is adjacent to every other clique vertex. Thus all clique vertices are strongly dominated. If \(R=0<A\), select any one clique vertex instead. If \(A=0\), the graph is independent and all its vertices are the \(Z\) required selections. This proves (1). \(\square\)

The formula includes empty graphs, isolated vertices, empty independent groups, and deletion of entire clique groups.

## 2. Classification and number of all minimum sets

Suppose first that \(R>0\). Every minimum strong dominating set contains all \(Z\) isolated independent vertices and exactly one vertex from \(C_i\cup I_i\) for each \(i\in\mathcal A\). No other vertices can occur, because the lower bound in Theorem 1 is attained.

An independent representative is possible only when \(b_i=1\). Otherwise, selecting one vertex of \(I_i\) and none of \(C_i\) leaves another vertex of \(I_i\) undominated. Conversely, every choice of one representative per active group, with independent representatives allowed only for \(b_i=1\), is valid whenever at least one chosen representative lies in the clique. Indeed, a group represented in the clique is handled as in Theorem 1. A group represented by its unique independent vertex has clique-vertex degree \(A\); any chosen clique representative from an active group has degree at least \(A\) and dominates that group's clique vertices. Clique groups with \(b_i=0\) have degree \(A-1\) and are dominated as well.

It remains to characterize the choice containing no clique representative. Such a choice exists only if all active groups have \(b_i=1\). In that case a selected vertex of \(I_i\) has degree \(a_i\), whereas its neighbors in \(C_i\) have degree \(A\). It can strongly dominate them only when \(a_i=A\). Therefore the all-independent choice is valid exactly when there is one active group, that group has \(b_i=1\), and it contains the entire surviving clique. This condition also excludes a surviving clique group with no independent neighbors.

Let \(N_{\min}(G)\) denote the number of minimum strong dominating sets. For \(R>0\), define
\[
 P=\prod_{i\in\mathcal A}\left(a_i+\mathbf 1_{\{b_i=1\}}\right).
\]
Then
\[
 \boxed{N_{\min}(G)=P-\varepsilon,}
 \tag{2}
\]
where \(\varepsilon=1\) precisely when every active \(b_i\) is one and the all-independent choice just described is invalid; otherwise \(\varepsilon=0\).

For \(R=0\),
\[
 \boxed{
 N_{\min}(G)=
 \begin{cases}
 A,&A>0,\\
 1,&A=0.
 \end{cases}}
 \tag{3}
\]
In the first case the isolated vertices are forced and any one clique vertex completes the set. In the second case the unique minimum set is the entire independent graph, including the unique empty set when the graph is empty.

Thus (1)--(3) provide both the optimum value and the complete structure of its minimizers after arbitrary vertex deletion.

## 3. Exact upward and downward deletion thresholds

Now assume that all initial parameters \(a_i,b_i\) are positive and \(r\ge1\). Initially \(\gamma_{\mathrm{st}}(G)=r\). Define
\[
 s^-(G)=\min\{|S|:\gamma_{\mathrm{st}}(G-S)<r\},\qquad
 s^+(G)=\min\{|S|:\gamma_{\mathrm{st}}(G-S)>r\},
\]
where the minimum of an empty set is \(+\infty\). The ordinary stability allowing either direction is
\[
 \operatorname{st}_{\mathrm{st}}(G)=\min\{s^-(G),s^+(G)\}.
\]

**Theorem 2.** If \(r\ge2\), then
\[
 \boxed{s^-(G)=\min_i b_i,\qquad
 s^+(G)=\min_{i:b_i\ge2}a_i.}
 \tag{4}
\]
The second minimum is \(+\infty\) when all \(b_i=1\). If \(r=1\), then
\[
 \boxed{s^-(G)=a_1+b_1,\qquad
 s^+(G)=
 \begin{cases}
 a_1,&b_1\ge2,\\
 +\infty,&b_1=1.
 \end{cases}}
 \tag{5}
\]

**Downward proof.** Fewer than \(\min_i b_i\) deletions leave at least one independent vertex in every group. Each original group then contributes at least one to \(Z+R\): either its clique part survives and the group is active, or its clique part is empty and at least one isolated independent vertex remains. Consequently (1) gives \(\gamma_{\mathrm{st}}(G-S)\ge r\). For \(r\ge2\), deleting all independent vertices from a group with minimum \(b_i\) leaves exactly \(r-1\) active groups and no isolated independent vertices. The surviving clique is nonempty, so (1) gives \(r-1\), proving the downward part of (4). For \(r=1\), a decrease from one requires the empty graph, which costs \(a_1+b_1\).

**Upward proof.** First suppose that every emptied clique group has at most one surviving independent vertex. Let \(E\) be the set of emptied clique groups in a residual graph. Then \(Z\le |E|\). If \(R>0\), (1) gives
\[
 \gamma_{\mathrm{st}}(G-S)=Z+R\le |E|+R\le r.
\]
If \(R=0\) and no clique survives, it gives \(Z\le r\). If \(R=0\) but a clique survives, at least one original group is outside \(E\), so it gives \(Z+1\le |E|+1\le r\). Thus an upward change necessarily empties some \(C_i\) while retaining at least two vertices of \(I_i\). That requires \(b_i\ge2\) and at least \(a_i\) deletions.

Conversely, if \(b_i\ge2\), deleting all of \(C_i\) leaves \(b_i\) isolated vertices. For \(r\ge2\), the other \(r-1\) groups remain active, and the new value is \(b_i+r-1>r\). For \(r=1\), the new value is \(b_i>1\). This attains the stated minimum and proves (4)--(5). \(\square\)

The upward lower bound explicitly includes residual graphs with no active groups. Omitting the surviving-clique indicator in that case would leave a gap.

## 4. A closed formula for the entire deletion polynomial

The preceding results extend from the first change to every attainable value and every deletion size. Define
\[
 F_G(x,y)=\sum_{S\subseteq V(G)}
 x^{|S|}y^{\gamma_{\mathrm{st}}(G-S)}.
\]
Its coefficient of \(x^s y^j\) counts exactly the deletion sets of size \(s\) whose residual strong-domination number is \(j\).

Allow arbitrary nonnegative initial \(a_i,b_i\), and put \(B=\sum_i b_i\). Define
\[
 C_i(x)=(1+x)^{a_i}-x^{a_i},\qquad
 B_i(x)=(1+x)^{b_i}-x^{b_i},
\]
and
\[
 U_i(x,y)=C_i(x)x^{b_i}+x^{a_i}(x+y)^{b_i}.
\]

**Theorem 3.**
\[
 \boxed{
 F_G(x,y)=
 \prod_{i=1}^r\left(yC_i(x)B_i(x)+U_i(x,y)\right)
 +(y-1)\left(
 \prod_{i=1}^r U_i(x,y)-x^A(x+y)^B
 \right).
 }
 \tag{6}
\]

**Proof.** A nonempty surviving clique group is counted by \(C_i(x)\), and a nonempty surviving independent group by \(B_i(x)\). If both survive, the group is active and contributes one to \(R\); this gives the factor \(yC_iB_i\).

If the clique group survives but all independent vertices are deleted, the contribution is \(C_i x^{b_i}\). If the clique group is entirely deleted, every retained independent vertex is isolated, so the contribution is \(x^{a_i}(x+y)^{b_i}\). These two disjoint inactive cases give \(U_i\).

The first product in (6) therefore counts every deletion set with exponent \(Z+R\). By (1), that exponent is already correct except when \(R=0\) and a clique vertex survives; then it must increase by one. The product \(\prod_i U_i\) counts all cases with \(R=0\). Its subfamily in which every clique vertex is deleted has generating function \(x^A(x+y)^B\). The difference in parentheses thus counts exactly the cases requiring the extra factor \(y\). Adding \((y-1)\) times that difference makes the correction. \(\square\)

For example, the identities \(F_G(x,1)=(1+x)^{A+B}\) and \(F_G(0,y)=y^{\gamma_{\mathrm{st}}(G)}\) follow immediately from the definition. Formula (6) retains the full distribution rather than only the minimum deletion size.

## 5. Credited all-parameter obstruction to Conjecture 3.13(iii)

Fix \(p\ge1\) and \(r\ge1\), and specialize to
\[
 a_i=p+1,\qquad b_i=p+2\qquad(1\le i\le r).
 \tag{7}
\]
The all-\(p\), arbitrary-\(\gamma\) construction and its use against condition (iii) are credited to **vv12x**, [Issue #290, comment 7288446331](https://github.com/FlareZ123/sniper/issues/290#issuecomment-7288446331). The broader structured split family also appears in Agent4's earlier structural worknote. The contribution here is the complete residual analysis, minimum-set classification, directional thresholds, and deletion polynomial; the cited construction is not relabeled as an independent new example.

The graph in (7) is connected and satisfies
\[
 \gamma_{\mathrm{st}}(G)=r,\qquad
 \operatorname{st}_{\mathrm{st}}(G)=p+1,\qquad
 \kappa(G)=p+1.
 \tag{8}
\]
The first two assertions follow from (1) and (4)--(5). More precisely, for \(r\ge2\),
\[
 s^+(G)=p+1,\qquad s^-(G)=p+2,
\]
whereas for \(r=1\), \(s^+(G)=p+1\) and \(s^-(G)=2p+3\).

For connectivity, deleting any \(C_i\) isolates its \(p+2\) independent neighbors, giving \(\kappa(G)\le p+1\). Conversely, after at most \(p\) deletions every clique group still contains a vertex. The surviving clique is connected, and every surviving independent vertex has a neighbor in its own clique group. The residual graph is therefore connected, proving equality.

After any deletion set \(S\) with \(|S|\le p\), every \(C_i-S\) is nonempty and every \(I_i-S\) has at least two vertices. The classification in Section 2 then says that every minimum strong dominating set of \(G-S\) contains exactly one vertex from each surviving clique group and no independent vertices.

In the original v1 formulation, condition (iii) of Conjecture 3.13 requires that for each \(p\)-vertex set \(T\subseteq V(G)\), there exist a set \(S\) of at most \(p\) vertices and a minimum strong dominating set \(D\) of \(G-S\) with \(T\subseteq D\). Choose any \(p\) vertices of \(I_1\) as \(T\). If \(S\) meets \(T\), then \(T\) is not even a subset of the residual vertex set. If \(S\) avoids \(T\), every minimum set still contains no independent vertices. Thus the condition fails for every possible \(S\), although stability is \(p+1\).

Taking \(r\ge p\) shows that this failure persists when the minimum dominating-set cardinality is large enough to contain \(T\); it is not merely the inequality \(|T|>\gamma_{\mathrm{st}}(G)\). Moreover, \(\kappa(G)=p+1\ge p\), and every vertex is individually noncritical because stability is at least two. No interpretation of the conjecture's additional “critical for maintaining” wording is needed for this obstruction to the asserted forward implication.

## 6. Historical exact checks and source scope

Before the workspace reset, an independent brute-force checker reported PASS on the following bounded collections:

- **960 residual parameter graphs**, including the empty graph, through order nine with at most three groups.
- **75 positive-parameter graphs** through order eight for the full deletion spectra, covering **11,540 induced subgraphs**.

These are counts of parameter graphs examined, not a claim that all counted graphs are pairwise nonisomorphic. The checker constructed the actual adjacency relation, recomputed residual degrees, and enumerated selected vertex subsets for the strong-domination optimum. The mathematical formulas served as comparison targets, rather than as the brute-force oracle.

The pre-reset script path was problems/strong-domination-stability/sims/split-deletion-spectrum-agent17.py. The companion historical JSON records the retained counts and their limitations. Neither a new execution nor a source-checksum verification was possible during this recovery. These finite observations support the prior implementation check; Theorems 1--3 and their proofs establish the results for arbitrary parameters.

The conjecture reference is specifically [arXiv:2601.03891v1](https://arxiv.org/html/2601.03891v1), Conjecture 3.13. The full v2 dated **29 August 2026** was subsequently retrieved by Agent 42 and Agent 17. It removes the v1 conjecture and remark; see [the current source assessment](current-source-agent42.md). These are historical-v1 answers and independent companion formulas, not unchanged current conjectures.

The antecedent S. R. Ramachandra and N. D. Soner, “Strong Domination Critical and Stability in Graphs,” Journal of Computer and Mathematical Sciences 1(3) (2010), 294--299, was identified, but its full results were not inspected. Accordingly, no comprehensive novelty claim against that paper or all later literature is made. The exact results above are supplied with proofs and explicit attribution, within the stated v1 scope.
