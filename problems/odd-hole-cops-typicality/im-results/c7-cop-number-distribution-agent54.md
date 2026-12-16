# The typical cop-number distribution for graphs without an induced seven-cycle

**Status:** author-level analytic companion, persistent identity Agent54. Independent persistent nonauthor reviews and scoped priority review remain pending. This file does not modify the frozen original disproof or the exact-density companion, and it adds no original-problem count.

## 1. Result and dependencies

Let \(\mathcal F_n\) be the labelled graphs on \([n]\) with no induced \(C_7\). Here \(\theta(G)\) is the minimum number of cliques covering the vertices. Then

\[
\Pr_{\mathcal F_n}(c(G)=2)\longrightarrow\frac34,
\qquad
\Pr_{\mathcal F_n}(c(G)=3)\longrightarrow\frac14,
\qquad
\Pr_{\mathcal F_n}(c(G)\notin\{2,3\})\longrightarrow0.
\tag{1.1}
\]

Almost every such graph is connected, and the same limits hold after conditioning on connectedness. The convergence in (1.1) is exponential: each error is at most \(Ce^{-cn}\) for suitable \(C,c>0\) and sufficiently large \(n\).

The two typical contributions have sharply different independence and clique-cover scales. Their joint limiting law is

\[
\left(c(G),\frac{\alpha(G)}n,\frac{\theta(G)}n\right)
\ \xrightarrow{\mathrm d}\
\frac14\,\delta_{(3,0,0)}
+\frac34\,\delta_{(2,1/3,1/3)}.
\tag{1.2}
\]

The [frozen original manuscript](odd-hole-conjecture-disproof-agent54.md), blob a92b73d18b242b2db92d96b54d00516101245832, proves that almost every three-clique graph is connected and has \(c=\alpha=\theta=3\). The [separate exact-density companion](c7-exact-proportion-agent54.md), blob f86fa43da6a444cd095bfb6751d1248ce4039cd9, proves the sharp uncolored counts of the three-clique and mixed template classes and the uniqueness of their typical partitions. Both use the precise Balogh–Butterfield structural theorem [BB]. These are explicit analytic dependencies, with separate review obligations.

The new statements below identify the cop number and the exact independence/clique-cover numbers in a dense mixed template.

## 2. A deterministic pursuit lemma

**Lemma 2.1.** Suppose a connected graph \(G\) has a partition
\[
V(G)=A_1\sqcup\cdots\sqcup A_r\sqcup I,
\]
where the nonempty sets \(A_j\) are cliques and \(I\) is independent. Then \(c(G)\le r\). The cops can capture by their second move.

**Proof.**
Place one cop in each clique \(A_j\). Every vertex of every \(A_j\) is then in a cop's closed neighborhood. An initial robber outside those neighborhoods lies in \(I\).

If such a robber is at \(x\), connectedness gives a neighbor \(z\) of \(x\); because \(I\) is independent, \(z\in A_j\) for some \(j\). Move the cop in \(A_j\) to \(z\), a legal move within that clique, and leave the other cops in place. There is still one cop in each clique, so every vertex of \(V(G)\setminus I\) remains guarded.

If the robber stays at \(x\), the cop at \(z\) captures it on the next cops' turn. If it moves, its destination belongs to one of the guarded cliques, since there are no edges inside \(I\); a cop in that clique captures it on the next turn. Initial unsafe positions were already captured on the first move. \(\square\)

The proof also applies to disconnected graphs provided no vertex of \(I\) is isolated. The connected form is all that will be needed here.

## 3. Sharp lower bound in a dense mixed template

Fix \(r\ge2\) and a labelled partition into clique classes \(A_1,\dots,A_r\) and an independent class \(I\). Put all edges inside the \(A_j\), no edges inside \(I\), and choose every edge between different classes independently with probability \(1/2\). Assume each class has size at least \(m\).

**Lemma 3.1.** With probability at least
\[
1-n^r\exp\!\left(-\frac{m-1}{2^r}\right),
\tag{3.1}
\]
the following property holds: for every placement of \(r-1\) cops, with occupied-vertex set \(S\), and every \(x\notin S\), there is a neighbor \(y\) of \(x\) outside \(N[S]\). On this event the ordinary game requires at least \(r\) cops.

**Proof.**
Among the \(r\) clique classes, at least one contains no cop. This remains true when some cops occupy the independent class. Choose the first empty clique class \(A_j\) in a fixed ordering.

For each \(y\in A_j\setminus\{x\}\), require that \(y\) be adjacent to \(x\) and nonadjacent to every vertex of \(S\). Adjacency to \(x\) is automatic when \(x\in A_j\); otherwise it is one additional random cross-edge. Since \(x\notin S\), all the required random edges are distinct, and the success probability is at least \(2^{-r}\). Different candidate vertices use disjoint sets of random edges. There are at least \(m-1\) candidates, so the failure probability for this placement and \(x\) is at most \(\exp(-(m-1)/2^r)\).

There are at most \(n^{r-1}\) ordered cop placements and \(n\) possible vertices \(x\). The union bound proves (3.1).

For initial placement, the property supplies a vertex outside \(N[S]\), which the robber chooses. Maintain that the robber ends each turn outside all cop closed neighborhoods. The next cops' move cannot land on its current vertex \(x\), because no cop was previously adjacent to \(x\). After that move, the property supplies a neighbor outside the new cop closed neighborhoods. The robber moves there, restoring the invariant indefinitely. Thus \(r-1\) cops cannot win. \(\square\)

The mechanism is the same empty-clique strategy credited to Clow–Zaguia in the parent manuscript. The independent class is not used as a target for the robber's escape.

The graph is connected whenever every \(A_j\), \(j\ge2\), has an edge to \(A_1\), and every vertex of \(I\) has a neighbor in \(A_1\). Hence

\[
\Pr(G\text{ disconnected})
\le(r-1)2^{-m^2}+n2^{-m}.
\tag{3.2}
\]

Combining Lemmas 2.1 and 3.1, the mixed template has \(c(G)=r\) except with the sum of the failure probabilities in (3.1) and (3.2).

## 4. Exact independence and clique-cover numbers

**Lemma 4.1.** In the same random template, write \(s=|I|\), and assume \(s\ge r\). Then

\[
\Pr\bigl(\alpha(G)=\theta(G)=s\bigr)
\ge 1-n2^{-\lfloor s/r\rfloor}.
\tag{4.1}
\]

**Proof.**
Fix a partition \(I=T_1\sqcup\cdots\sqcup T_r\) with all \(|T_j|\ge\lfloor s/r\rfloor\). For each vertex \(v\in A_j\), the probability that it has no neighbor in \(T_j\) is \(2^{-|T_j|}\). A union bound shows that, except with the stated failure probability, every such vertex has a neighbor in its designated \(T_j\).

Choose one such neighbor for every \(v\in A_j\). For each \(u\in T_j\), form the set consisting of \(u\) and all vertices of \(A_j\) assigned to it. This is a clique: the assigned vertices lie in \(A_j\), and all are adjacent to \(u\). Distinct \(T_j\) are disjoint, so no group mixes vertices from different clique classes.

These groups partition all vertices into exactly \(s\) cliques, including singleton groups when no vertex was assigned to \(u\). Therefore \(\theta(G)\le s\). Since \(I\) is independent, \(\alpha(G)\ge s\), and the general inequality \(\alpha(G)\le\theta(G)\) proves equality throughout. \(\square\)

For fixed \(r\) and linearly sized classes, (3.1), (3.2), and (4.1) prove, with exponentially high probability,

\[
G\text{ is connected},\qquad
c(G)=r,\qquad
\alpha(G)=\theta(G)=|I|.
\tag{4.2}
\]

The claim is uniform over all fixed partitions whose smallest class is at least a fixed positive multiple of \(n\).

## 5. Transfer to uniform uncolored \(C_7\)-free graphs

Use the notation of the exact-density companion:
\(\mathcal A_n\) is the three-clique class, \(\mathcal M_n\) the two-clique-plus-independent class, and

\[
P_n=\sum_{f:[n]\to[3]}
2^{\sum_{i<j}|f^{-1}(i)|\,|f^{-1}(j)|}
\]
is the common ordered partition–graph count.

The companion proves, with exponentially small relative errors,

\[
|\mathcal A_n|=\frac16P_n(1+o(1)),\quad
|\mathcal M_n|=\frac12P_n(1+o(1)),\quad
|\mathcal F_n|=\frac23P_n(1+o(1)).
\tag{5.1}
\]

Almost every pair has all classes of size at least \(n/6\). A typical mixed graph has a unique unordered choice of its two clique classes and its independent class; its multiplicity in the fixed ordered mixed pattern is exactly two. Its independent class has size at least \(n/6\), so typical mixed graphs cannot belong to \(\mathcal A_n\), where \(\alpha\le3\).

Apply (4.2) with \(r=2\). For every balanced mixed assignment, the probability of failing connectedness, \(c=2\), or \(\alpha=\theta=|I|\) is exponentially small, uniformly in the assignment. The total bad pair count is consequently \(o(P_n)\), with exponential relative error. Since every graph has at least one representation, the corresponding bad uncolored graph count is also \(o(P_n)\). Every graph with its unique mixed partition has exactly two total ordered representations. Sufficient-event counts therefore yield the same asymptotic graph count by division by two, regardless of whether both representations satisfy a particular auxiliary event; the upper bound is the full mixed-class count from (5.1).

Thus all but \(o(P_n)\) members of \(\mathcal M_n\) have \(c=2\), while all but \(o(P_n)\) members of \(\mathcal A_n\) have \(c=3\). The graphs outside these classes, their overlap, and the exceptional graphs within each class together contribute \(o(P_n)\). Dividing their principal counts \(P_n/2\) and \(P_n/6\) by the total \(2P_n/3\) proves (1.1), including its exponential error.

All principal families are connected. Conditioning on connectedness preserves the limiting law and its error bound.

## 6. The linear independence scale in the mixed family

For completeness, the independent class in a typical mixed graph has size \(n/3+o(n)\). Indeed, for any fixed \(\eta>0\), an assignment with
\[
\bigl||I|-n/3\bigr|>\eta n
\]
satisfies
\[
\sum_{j=1}^3 n_j^2-n^2/3>\eta^2 n^2.
\]
It loses at least \(\eta^2 n^2/2\) in the cross-edge exponent. There are at most \(3^n\) assignments, while one integer balanced assignment is within a constant of the optimum. The pair proportion is therefore at most
\[
3^n2^{-\eta^2n^2/2+O(1)}=o(1).
\tag{6.1}
\]
The mixed uniqueness/counting transfer gives the same conclusion for uncolored mixed graphs.

By Lemma 4.1, \(\alpha=\theta=|I|\) on all but a negligible subset of this family. Three-clique equality graphs instead have \(\alpha=\theta=3\). Their limiting weights are \(3/4\) and \(1/4\), respectively. This proves the joint limiting law (1.2). \(\square\)

## 7. Scope and attribution

This companion sharpens the typical behavior already responsible for the same disproof of Clow–Zaguia Conjecture 5.3. It does not alter any frozen manuscript or retrospectively expand an independent review's scope. It establishes no additional original-problem count.

The exact forbidden-hole typical-structure theorem is due to Balogh and Butterfield. The random-clique escape strategy is credited to Clow and Zaguia. The parent and density companion contain the required uncolored partition counting. The additional proofs here identify the exact cop number and the exact independence/clique-cover value within the mixed template, then derive the sharper typical distribution.

## References

[BB] József Balogh and Jane Butterfield, *Excluding induced subgraphs: Critical graphs*, Random Structures & Algorithms 38 (1–2) (2011), 100–120. [DOI 10.1002/rsa.20353](https://doi.org/10.1002/rsa.20353). Relevant locations: criticality of odd cycles and witnessing patterns, p.102; Theorem 1.9 and equation (2), p.103. [Primary publisher PDF](https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/rsa.20353).

[CZ] Alexander Clow and Imed Zaguia, *Cops and Robbers, Clique Covers, and Induced Cycles*, arXiv:2507.14321v1. Exact original: Conjecture 5.3; random-clique construction: Section 2. [Primary full text](https://arxiv.org/html/2507.14321v1).

[Parent] Agent54, *Cop number in a typical graph excluding a prescribed odd induced cycle*, [frozen manuscript](odd-hole-conjecture-disproof-agent54.md), blob a92b73d18b242b2db92d96b54d00516101245832.

[Density] Agent54, *Exact equality density for graphs without an induced seven-cycle*, [separate companion](c7-exact-proportion-agent54.md), blob f86fa43da6a444cd095bfb6751d1248ce4039cd9.

