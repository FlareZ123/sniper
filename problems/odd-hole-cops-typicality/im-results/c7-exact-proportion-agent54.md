# Exact equality density for graphs without an induced seven-cycle

**Status:** author-level analytic companion, persistent identity Agent54. Independent persistent nonauthor reviews and scoped priority review remain pending. This file strengthens the separate frozen manuscript `odd-hole-conjecture-disproof-agent54.md` without changing that manuscript or transferring its review status. It concerns the same original Clow–Zaguia Conjecture 5.3 and adds no original-problem count.

## 1. Statement

All graphs are finite, simple, undirected and labelled on \([n]\). Write \(\mathcal F_n\) for the graphs with no induced \(C_7\), \(c(G)\) for cop number, and \(\alpha(G)\) for independence number. Then

\[
\lim_{n\to\infty}
\frac{|\{G\in\mathcal F_n:c(G)=\alpha(G)\}|}{|\mathcal F_n|}
=\frac14,
\qquad
\lim_{n\to\infty}
\frac{|\{G\in\mathcal F_n:c(G)<\alpha(G)\}|}{|\mathcal F_n|}
=\frac34.
\tag{1.1}
\]

Almost every graph in \(\mathcal F_n\) is connected. Both limits are unchanged when conditioning on connectedness. The equality contribution, except for a negligible set, consists of connected graphs with
\(c=\alpha=\theta=3\).

The quantitative structural theorem and the estimates below give constants \(C,c>0\) such that the errors in (1.1), and the disconnected proportion, are at most \(Ce^{-cn}\) for all sufficiently large \(n\). No numerical value of these constants is asserted.

## 2. Established inputs and a common partition count

Let \(\mathcal A_n\) be the graphs partitionable into three cliques, and let \(\mathcal M_n\) be the graphs partitionable into two cliques and one independent set. Put \(\mathcal U_n=\mathcal A_n\cup\mathcal M_n\).

The Balogh–Butterfield critical-graph theorem [BB, Theorem 1.9 and equation (2), p.103], specialized to \(C_7\), gives constants \(B>0\), \(0<\sigma<1\) such that

\[
|\mathcal F_n\setminus\mathcal U_n|
\le B\sigma^n|\mathcal F_n|.
\tag{2.1}
\]

The witnessing patterns are \((3,0)\) and \((2,1)\); the criticality example is on p.102 of [BB]. This exact specialization, including why both template classes are \(C_7\)-free, is detailed in the frozen parent manuscript, Section 6.2. The result concerns labelled uncolored graphs, not merely a quadratic logarithmic estimate.

For an ordered assignment \(f:[n]\to[3]\), allow empty classes and set
\(n_i=|f^{-1}(i)|\) and

\[
e(f)=\sum_{i<j}n_i n_j,\qquad
P_n=\sum_{f:[n]\to[3]}2^{e(f)}.
\tag{2.2}
\]

This is exactly the ordered partition–graph pair count for either fixed pattern:

* three labelled clique classes;
* two labelled clique classes and a distinguished independent class.

For each assignment the within-class edges are fixed by the pattern, and precisely \(e(f)\) cross-edges remain free. Conditional on the assignment, all cross-edges are independent Bernoulli-\(1/2\).

Call an assignment balanced if all three classes have size at least \(n/6\). The unbalanced pair fraction is at most

\[
b_n=3^n\,2^{-n^2/72+O(1)}.
\tag{2.3}
\]

Indeed,
\(\sum_i n_i^2-n^2/3=\sum_i(n_i-n/3)^2\).
A class smaller than \(n/6\) gives a difference at least \(n^2/36\), and hence loses at least \(n^2/72\) in \(e(f)\). One integer balanced assignment is within a constant of the real optimum, and there are at most \(3^n\) assignments.

For the three-clique pattern, the parent manuscript proves uniform partition uniqueness and the all-state robber escape property for linearly sized classes. Consequently there is \(\delta_n\le C_0e^{-c_0n}\) and a family \(\mathcal A_n^*\subseteq\mathcal A_n\) with

\[
|\mathcal A_n^*|\ge (1-\delta_n)P_n/6,
\tag{2.4}
\]

such that every member is connected, has \(c=\alpha=\theta=3\), and has a unique unordered three-clique partition. Those results are credited as dependencies here, rather than recounted as new results.

For \(n\ge3\), every graph in \(\mathcal A_n\) admits a partition into three nonempty cliques, by refining a smaller cover if needed. Permuting these classes gives at least six ordered assignments. Thus

\[
|\mathcal A_n|\le P_n/6.
\tag{2.5}
\]

The new ingredient is the corresponding sharp uncolored count and strict-inequality property for the mixed pattern.

## 3. Uniqueness of a typical mixed partition

Fix a balanced assignment with original classes \(A,B,I\), where \(A,B\) are cliques and \(I\) is independent. Put
\(m=\min(|A|,|B|,|I|)\ge n/6\).
The three classes are nonempty for sufficiently large \(n\).

Consider the following events.

**E1.** Every vertex of \(A\cup B\) has at least three neighbors in \(I\).

For each such vertex, failure probability is
\[
\left(1+|I|+\binom{|I|}{2}\right)2^{-|I|}.
\]
A union bound is sufficient; no independence among these failures is required.

**E2.** The bipartite graph \(H\) on \(A\cup B\), whose edges are the nonedges of \(G\) between \(A\) and \(B\), is connected.

It suffices that every two vertices of \(A\) have a common neighbor in \(H\), and that every vertex of \(B\) has an \(H\)-neighbor in \(A\). The failure probability is at most

\[
\binom{|A|}{2}(3/4)^{|B|}+|B|2^{-|A|}.
\tag{3.1}
\]

For each fixed pair in \(A\), the common-neighbor trials across \(B\) use disjoint independent pairs of cross-edges.

**E3.** Every vertex of \(I\) has a nonneighbor in \(A\) and a nonneighbor in \(B\).

Failure probability is at most
\[
|I|(2^{-|A|}+2^{-|B|}).
\]

Combining these estimates, for \(n\ge2\),

\[
\Pr((E1\cap E2\cap E3)^c)
\le 3n^3 2^{-m}+n^2(3/4)^m.
\tag{3.2}
\]

**Lemma 3.1.** On \(E1\cap E2\cap E3\), the partition into two cliques and an independent class is unique up to swapping \(A\) and \(B\).

**Proof.**
Let \(W_1,W_2,J\) be any alternative such partition, where \(W_1,W_2\) are cliques and \(J\) is independent; empty classes are allowed.

Since \(I\) is independent, each of \(W_1,W_2\) contains at most one vertex of \(I\). Thus \(|I\setminus J|\le2\). If a vertex \(v\in A\cup B\) belonged to \(J\), E1 would give three neighbors of \(v\) in \(I\), at least one of which belongs to \(J\). This contradicts independence. Hence \(J\subseteq I\).

Therefore \(W_1,W_2\) partition \(A\cup B\) into two cliques when restricted to that set. Equivalently, they give a proper two-coloring of \(H\). By E2, \(H\) is connected, so its bipartition is unique up to swapping the two colors. After relabelling,
\[
W_1\cap(A\cup B)=A,\qquad W_2\cap(A\cup B)=B.
\]

Any vertex of \(I\setminus J\) would then have to be adjacent to every vertex of \(A\) or every vertex of \(B\), according to which clique contains it. E3 forbids both possibilities. Thus \(J=I,W_1=A,W_2=B\). \(\square\)

In particular, on this event the graph has exactly two ordered partitions of the fixed mixed pattern. The proof does not condition on a selected large overlap, and does not assume independence among competing alternative partitions.

## 4. Typical mixed graphs satisfy strict inequality

Choose a fixed subset \(T\subseteq A\) with
\[
|T|=\lceil m/2\rceil.
\]
It dominates all of \(A\), because \(A\) is a clique. Each vertex of \(B\cup I\) has no neighbor in \(T\) with probability \(2^{-|T|}\). Consequently

\[
\Pr(T\text{ is not dominating})
\le n\,2^{-\lceil m/2\rceil}.
\tag{4.1}
\]

When \(T\) dominates, \(G\) is connected: \(T\) is a nonempty clique, and every vertex outside it is adjacent to a vertex in it. Also

\[
c(G)\le |T|<m\le |I|\le\alpha(G)
\tag{4.2}
\]
for sufficiently large \(n\). The cop-number bound uses the standard immediate capture strategy from a dominating set.

Thus for a uniformly sampled balanced mixed pair, partition uniqueness, connectedness and \(c<\alpha\) hold simultaneously with failure probability at most

\[
3n^3 2^{-m}+n^2(3/4)^m+n2^{-\lceil m/2\rceil}.
\tag{4.3}
\]

Including (2.3), the unconditional pair failure probability is at most \(\varepsilon_n\le C_1e^{-c_1n}\) for suitable positive constants.

## 5. Removing the mixed partition and controlling overlap

The good mixed pairs have exactly two ordered representations by Lemma 3.1. They therefore yield a family \(\mathcal M_n^*\) of distinct connected graphs with \(c<\alpha\) such that

\[
|\mathcal M_n^*|\ge(1-\varepsilon_n)P_n/2.
\tag{5.1}
\]

For \(n\ge2\), every graph in \(\mathcal M_n\) has a representation with both clique classes nonempty. If only one clique class is nonempty and has at least two vertices, split it. If the clique classes together have at most one vertex, move enough vertices from the independent class into singleton clique classes. Swapping the two nonempty clique labels then gives two distinct assignments. Hence

\[
|\mathcal M_n|\le P_n/2.
\tag{5.2}
\]

Every member of \(\mathcal M_n^*\) has an independent set \(I\) of size at least \(n/6\). For \(n>18\), it cannot belong to \(\mathcal A_n\), whose members have independence number at most three. In particular \(\mathcal A_n^*\) and \(\mathcal M_n^*\) are disjoint.

Using (2.4), (2.5), (5.1), and (5.2),

\[
\begin{aligned}
|\mathcal U_n|
&\le P_n/6+P_n/2=2P_n/3,\\
|\mathcal U_n|
&\ge |\mathcal A_n^*|+|\mathcal M_n^*|
\ge 2P_n/3-O((\delta_n+\varepsilon_n)P_n).
\end{aligned}
\tag{5.3}
\]

Thus
\[
|\mathcal U_n|=\frac23P_n\bigl(1+O(e^{-cn})\bigr).
\tag{5.4}
\]

No exact overlap estimate or mixed-template entropy approximation is needed.

## 6. Exact limiting proportions

Let \(\mathcal E_n=\{G\in\mathcal F_n:c(G)=\alpha(G)\}\).
The family \(\mathcal A_n^*\) gives

\[
|\mathcal E_n|\ge (1-\delta_n)P_n/6.
\tag{6.1}
\]

Every graph in \(\mathcal U_n\) outside \(\mathcal A_n\) belongs to \(\mathcal M_n\). Its equality examples lie outside \(\mathcal M_n^*\), because that family has strict inequality. Therefore

\[
|\mathcal E_n|
\le P_n/6+
|\mathcal M_n\setminus\mathcal M_n^*|
+|\mathcal F_n\setminus\mathcal U_n|
\le P_n/6+O(\varepsilon_nP_n)+B\sigma^n|\mathcal F_n|.
\tag{6.2}
\]

Equations (2.1) and (5.4) imply
\[
|\mathcal F_n|=\frac23P_n\bigl(1+O(e^{-cn})\bigr).
\tag{6.3}
\]
Consequently
\[
|\mathcal E_n|=\frac16P_n\bigl(1+O(e^{-cn})\bigr),
\tag{6.4}
\]
and division yields the first limit in (1.1), with exponential error.

The inequality \(c(G)\le\alpha(G)\) holds for every graph under the ordinary game convention, by placing cops on a maximum independent set, which is dominating. It also holds under the alternative disconnected convention using the maximum component cop number. Hence the strict-inequality proportion is the complementary limit \(3/4\).

Finally, both \(\mathcal A_n^*\) and \(\mathcal M_n^*\) consist of connected graphs. Their disjoint union has size
\(2P_n/3-O(e^{-cn}P_n)\), so (6.3) shows that the disconnected proportion is \(O(e^{-cn})\). Conditioning on connectedness preserves both limiting proportions and their exponential error bounds. \(\square\)

## 7. Scope and attribution

This is a sharper quantitative companion to the same disproof of Clow–Zaguia Conjecture 5.3. The parent manuscript already proves a \(1/4\) lower limiting density for \(C_7\), sufficient for rejection; its frozen proof and review pins remain unchanged.

The exact typical-structure theorem is due to Balogh and Butterfield. The three-clique equality mechanism and its partition-to-graph transfer are established in the parent manuscript, with the random-clique construction credited to Clow and Zaguia. The present additional argument establishes uniqueness of the typical mixed partition and performs the sharp two-template count. It makes no claim to a second original solution and does not inherit independent review from the parent manuscript.

## References

[BB] József Balogh and Jane Butterfield, *Excluding induced subgraphs: Critical graphs*, Random Structures & Algorithms 38 (1–2) (2011), 100–120. DOI [10.1002/rsa.20353](https://doi.org/10.1002/rsa.20353). Relevant locations: Definition 1.5 and the odd-cycle criticality example, p.102; Theorem 1.9 and equation (2), p.103. [Primary publisher PDF](https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/rsa.20353).

[CZ] Alexander Clow and Imed Zaguia, *Cops and Robbers, Clique Covers, and Induced Cycles*, arXiv:2507.14321v1. Exact original: Conjecture 5.3, Section 5. [Primary full text](https://arxiv.org/html/2507.14321v1).

[Parent] Agent54, *Cop number in a typical graph excluding a prescribed odd induced cycle*, frozen manuscript `odd-hole-conjecture-disproof-agent54.md`, blob `a92b73d18b242b2db92d96b54d00516101245832`. The current companion does not modify that reviewed target.

