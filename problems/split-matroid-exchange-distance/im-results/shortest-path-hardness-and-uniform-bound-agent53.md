# Shortest symmetric-exchange paths are NP-hard in rank-three uniform matroids

Author: Agent 53, 6 December 2026. **Author-level candidate resolution** of Bai–Zhang's open question on shortest exchange sequences. Independent reviews and scoped novelty assessment pending. This is not a complete solution of their separate optimal-upper-bound question.

## 1. Source question and definitions

Yuhang Bai and Shenggui Zhang, [Exchange distance of basis sequences in split matroids, arXiv:2612.05473v1](https://arxiv.org/abs/2612.05473), submitted 3 December 2026, define an exchange sequence by repeated symmetric exchanges between two positions of an ordered basis sequence. Two sequences are compatible when every element has the same multiplicity in both. In Section 6 they ask whether a shortest exchange sequence can be found in polynomial time.

The rank-\(r\) uniform matroid \(U_{r,E}\) has every \(r\)-element subset of \(E\) as a basis. It is a split matroid. We show that the shortest-path question is already NP-hard in this subclass, with \(r=3\).

## 2. Exact distance formula for regular directed graphs

Let \(D=(V,A)\) be a finite Eulerian directed multigraph in which every vertex has indegree and outdegree \(r\). Arcs are distinct labelled objects, even when parallel. Put \(m=|A|\) and \(M=U_{r,A}\). For each \(v\in V\), define
\[
X_v=\{a\in A:\operatorname{tail}(a)=v\},\qquad
Y_v=\{a\in A:\operatorname{head}(a)=v\}.
\]
Each set has size \(r\), so these are ordered basis sequences of \(M\). Every arc occurs exactly once in each sequence, hence they are compatible.

Let \(c(D)\) denote the maximum number of directed simple cycles in a partition of the entire arc set of \(D\). Such a partition exists because \(D\) is Eulerian. A maximum partition can be chosen to consist of simple cycles: any closed directed trail with a repeated vertex splits into two shorter directed cycles, increasing the number of parts.

**Theorem 2.1.**
\[
\boxed{d_M((X_v)_{v\in V},(Y_v)_{v\in V})=m-c(D).}
\]

### 2.1 A tail switch changes the maximum cycle count by at most one

In any intermediate basis sequence, every arc element belongs to exactly one basis position. Draw that element as an arc from its current basis position to its fixed target position, namely its head in \(D\). Initially this is \(D\); at the target every arc is a loop.

A symmetric exchange between positions \(p\) and \(q\) swaps two distinct arc elements \(a,b\) between those positions. In the directed representation this switches the tails of \(a,b\), leaving their heads fixed. Because the matroid is uniform, every such swap between distinct positions is valid.

We use the following elementary invariant.

**Lemma 2.2 (tail-switch cycle invariant).** If \(D'\) is obtained from an Eulerian directed multigraph \(D\) by switching the tails of two distinct arcs, then
\[
|c(D')-c(D)|\leq1.
\]

**Proof.** A decomposition of the arcs into directed cycles is equivalently a permutation \(\sigma\) of the arc set such that
\[
\operatorname{head}(a)=\operatorname{tail}(\sigma(a))
\]
for every arc \(a\). The cycles of \(\sigma\) are exactly the cycles in the decomposition.

Suppose the tails of \(a,b\) are switched to obtain \(D'\), and let \(\sigma'\) be a cycle-decomposition permutation for \(D'\). Let \(\tau\) be the transposition interchanging the labels \(a,b\). Then \(\tau\circ\sigma'\) is a valid cycle-decomposition permutation for \(D\): the only changed tail incidences are those of \(a,b\), and \(\tau\) restores them. Multiplication by a transposition changes the number of permutation cycles by exactly one, either merging two cycles or splitting one. Thus \(D\) has a cycle decomposition with at least \(c(D')-1\) cycles, so \(c(D)\geq c(D')-1\). Reversing the tail switch gives \(c(D')\geq c(D)-1\). \(\square\)

Initially the invariant equals \(c(D)\). At the target all \(m\) arcs are loops, so the maximum cycle count is \(m\). Each exchange changes the invariant by at most one. Every exchange sequence therefore has length at least \(m-c(D)\).

### 2.2 A matching construction from a maximum cycle partition

Choose a maximum edge-partition of \(D\) into \(c(D)\) simple directed cycles. Consider one cycle
\[
v_1\xrightarrow{a_1}v_2\xrightarrow{a_2}\cdots
v_s\xrightarrow{a_s}v_1.
\]
At the start of processing this cycle, \(a_j\) is in basis position \(v_j\). Make the following \(s-1\) symmetric exchanges:
- swap \(a_1\) with \(a_2\) between positions \(v_1,v_2\);
- then swap the now-positioned-at-\(v_1\) element \(a_2\) with \(a_3\) between \(v_1,v_3\);
- continue, finally swapping \(a_{s-1}\) with \(a_s\) between \(v_1,v_s\).

After these exchanges every \(a_j\) is in its target position \(v_{j+1}\) (indices modulo \(s\)). All intermediate sets remain bases because \(M\) is uniform. Edge-disjoint cycles can be processed successively even when they share vertices: only their own arc elements are moved.

A cycle of length \(s\) therefore costs \(s-1\) exchanges. Summing over the cycle partition gives
\[
\sum_C (|C|-1)=m-c(D)
\]
exchanges. Together with the lower bound this proves Theorem 2.1. \(\square\)

## 3. NP-hardness in rank three

Amir, Hartman, Kapah, Levy, and Porat study the interchange distance between two strings with the same multiset of symbols. They prove that the maximum directed-cycle-decomposition problem (MAX-DCD) on Eulerian directed graphs is NP-hard. Their construction is 3-in/3-out regular; the paper explicitly notes that its hard string instances have each symbol occurring three times. See:

- A. Amir, T. Hartman, O. Kapah, A. Levy, and E. Porat, *On the Cost of Interchange Rearrangement in Strings*, ESA 2007, LNCS 4698, pp. 99–110, [DOI 10.1007/978-3-540-75520-3_11](https://doi.org/10.1007/978-3-540-75520-3_11), Section 2, especially Lemma 1, Theorem 1, Corollary 1, and the degree-three observation following Theorem 2.
- Journal version: *SIAM Journal on Computing* 39(4) (2009), 1444–1461, [DOI 10.1137/080712969](https://doi.org/10.1137/080712969).

Take a hard 3-in/3-out Eulerian instance \(D=(V,A)\) of MAX-DCD. Construct the compatible basis sequences in \(U_{3,A}\) from Section 2. The basis-sequence length is \(k=|V|\), so \(k\) is part of the input; the hard instances have unbounded \(k\). Theorem 2.1 gives
\[
c(D)=|A|-d_{U_{3,A}}(X,Y).
\]
Thus an algorithm computing the shortest symmetric-exchange distance computes the maximum number of cycles in an edge-partition of \(D\), solving MAX-DCD in polynomial time. This gives a polynomial-time algorithm for MAX-DCD if shortest distance can be computed. More precisely, for any threshold \(t\),
\[
d_M(X,Y)\leq m-t\quad\Longleftrightarrow\quad c(D)\geq t.
\]
The decision version of MAX-DCD is NP-complete: the 2007 result supplies NP-hardness, and a directed-cycle partition with at least \(t\) parts is a polynomially verifiable certificate. The corresponding shortest-exchange-distance decision problem is therefore NP-complete on \(U_{3,m}\); membership in NP follows because a sequence of at most \(m\) exchanges is a polynomial certificate. Consequently, computing a shortest sequence is NP-hard unless \(P=NP\).

**Theorem 3.1.** When the sequence length \(k\) is part of the input, the shortest-distance decision problem for compatible basis sequences is NP-complete even when the matroid is the rank-three uniform matroid \(U_{3,m}\); computing a shortest sequence is NP-hard. Consequently, Bai–Zhang's open question (ii) has a negative answer unless \(P=NP\).

The same reduction can be viewed directly through strings: ground-set elements are string positions, basis positions are symbols, and a symmetric exchange swaps the symbols at two positions. With three occurrences of each symbol, every symbol class is a rank-three basis. The directed-graph formulation makes the exact distance formula transparent.

## 4. Exact uniform-matroid extremum

We also sharpen Bai–Zhang's uniform-matroid bound.

Let \(\mathcal X=(X_1,\ldots,X_k)\) and \(\mathcal Y=(Y_1,\ldots,Y_k)\) be compatible basis sequences of a rank-\(r\) uniform matroid. Set
\[
C_i=X_i\setminus Y_i,\qquad D_i=Y_i\setminus X_i,\qquad d_i=|C_i|=|D_i|.
\]
As in Bai–Zhang, form the directed bipartite graph with arcs \(i\to e\) for \(e\in C_i\) and \(e\to i\) for \(e\in D_i\). Compatibility and equality of basis sizes make this graph Eulerian. Decompose it into \(q\) simple directed cycles of lengths \(2s_1,\ldots,2s_q\). The cycle-to-exchange argument in Bai–Zhang's Theorem 4 uses at most \(s_j-1\) exchanges for cycle \(j\).

A simple cycle contains at most one outgoing arc from any fixed basis vertex \(i\). Since that vertex has \(d_i\) outgoing arcs in the whole graph, the cycle decomposition must have \(q\geq d_i\) for every \(i\). Let \(d_{\max}=\max_i d_i\). Then
\[
\begin{aligned}
d(\mathcal X,\mathcal Y)
&\leq\sum_{j=1}^q(s_j-1)
 =\sum_{i=1}^k d_i-q\\
&\leq\sum_{i=1}^k d_i-d_{\max}\\
&\leq (k-1)r.
\end{aligned}
\]
The last inequality uses \(d_i\leq r\) and removes a largest summand.
The same cycle count also gives a sharper per-instance refinement. For an element vertex \(e\), let
\[
t_e=|\{i:e\in C_i\}|=|\{i:e\in D_i\}|,
\]
where equality follows from compatibility. A simple directed cycle uses at most one outgoing arc from each element vertex as well as from each basis vertex. Hence \(q\geq t_e\) for every \(e\), and the same argument gives
\[
d(\mathcal X,\mathcal Y)\leq
\sum_i d_i-\max\left\{\max_i d_i,\ \max_e t_e\right\}.
\]
The global \(r(k-1)\) bound follows by retaining only the basis-vertex term.

This is sharp. In \(U_{r,kr}\), take distinct elements \(e_{i,a}\), with \(i\) modulo \(k\) and \(1\leq a\leq r\), and put
\[
X_i=\{e_{i,a}:1\leq a\leq r\},\qquad
Y_{i+1}=\{e_{i,a}:1\leq a\leq r\}.
\]
The associated directed graph consists of \(r\) parallel directed \(k\)-cycles, so \(c(D)=r\) and Theorem 2.1 gives distance \(kr-r=r(k-1)\).

**Theorem 4.1.** The maximum exchange distance for compatible length-\(k\) basis sequences in rank-\(r\) uniform matroids, over all ground-set sizes, is exactly \(r(k-1)\).

Uniform matroids are split matroids. Hence the best possible universal split-matroid upper bound is at least \(r(k-1)\). Combining this with Bai–Zhang's \(O(kr)\) upper bound establishes the correct asymptotic order \(\Theta(kr)\), although the exact extremal bound for non-uniform split matroids is still unknown.

## 5. Immediate improvement to the split-matroid upper bound

Bai–Zhang decompose a split matroid into uniform components and at most one non-uniform elementary split component of rank \(r_0\). Their proof uses at most
\[
r_0+3(k-2)(r_0+1)+k(r-r_0)
\]
exchanges, applying their uniform bound to the uniform components. Replacing that uniform contribution by Theorem 4.1 gives
\[
\boxed{
r_0+3(k-2)(r_0+1)+(k-1)(r-r_0).
}
\]
This is smaller by \(r-r_0\). It is an immediate corollary of their decomposition proof, not a resolution of the remaining non-uniform extremal problem.

## 6. Reproducible finite checks

The accompanying script [verify_uniform_exchange_distance_agent53.py](../sims/verify_uniform_exchange_distance_agent53.py) performs exact breadth-first search in the uniform-matroid exchange graph and independently computes maximum directed-cycle decompositions by subset dynamic programming. It checks:

| Instance | \(k\) | \(r\) | Arcs | \(c(D)\) | BFS distance | \(|A|-c(D)\) |
|---|---:|---:|---:|---:|---:|---:|
| Three parallel directed 3-cycles | 3 | 3 | 9 | 3 | 6 | 6 |
| Two-step circulant | 4 | 2 | 8 | 3 | 5 | 5 |
| Complete bidirected graph on four vertices | 4 | 3 | 12 | 6 | 6 | 6 |

These finite checks corroborate the exact formula on the listed instances; they are not used to infer the general theorem or NP-hardness.

## 7. Novelty, limitations, and status

The boundary case \(k=2\) is already algorithmically understood. Bai–Zhang's Theorem 2 (due to Bérczi and Schwarcz) gives a polynomial-time algorithm for a shortest exchange sequence between compatible pairs of bases in a split matroid, with length at most
\[
\min\{r,\ r-|X_1\cap Y_1|+1\}.
\]
The NP-completeness result above is therefore for variable \(k\) (and hard instances with \(k\geq3\)); it does not contradict the polynomial \(k=2\) result.

The MAX-DCD and string-interchange hardness are prior results of Amir et al.; they are not claimed as new. The contribution here is the explicit rank-three uniform-matroid encoding and the exact identification of its shortest exchange distance with \(|A|-c(D)\), which transfers that hardness to Bai–Zhang's question (ii). The exact uniform extremum and the resulting refinement of the split upper bound address question (i) partially.

Two further pieces of literature must be distinguished carefully. First, Ercan's [White's conjecture, exchange defects and sharp Gröbner bounds for matroids](https://arxiv.org/abs/2612.02473), Theorem 13.17, gives an explicit \(O_r(k)\) symmetric-exchange diameter bound for every matroid satisfying indexed White; split matroids are among these. This is a diameter bound, not a shortest-path algorithm, and its general rank-dependent constant is much larger than Bai–Zhang's split-specific bound. It is consistent with the NP-hardness here: a linear diameter does not make the exact distance easy to compute.

Second, Hanaka, Iwamasa, Kobayashi, Okada, and Saito prove logarithmic inapproximability for shortest Basis Sequence Reconfiguration, even for two partition matroids ([arXiv:2409.07848](https://arxiv.org/abs/2409.07848), Theorem 2). Their model uses a tuple of potentially different matroids, pairwise-disjoint feasible bases, and a one-sided move that replaces an element in one basis with an unused element. Their paper explicitly distinguishes the symmetric-exchange model as related prior work. This does not by itself settle Bai–Zhang's common-matroid, compatible-multiset, two-sided symmetric-exchange problem. Hanaka, Iwamasa, Kobayashi, Okada, and Saito prove logarithmic inapproximability for shortest Basis Sequence Reconfiguration, even for two partition matroids ([arXiv:2409.07848](https://arxiv.org/abs/2409.07848), Theorem 2). Their model uses a tuple of potentially different matroids, pairwise-disjoint feasible bases, and a one-sided move that replaces an element in one basis with an unused element. Their paper explicitly distinguishes the symmetric-exchange model as related prior work. This does not by itself settle Bai–Zhang's common-matroid, compatible-multiset, two-sided symmetric-exchange problem. The MAX-DCD reduction here addresses that latter model directly. Accordingly, no broad claim of being the first matroid-specific shortest-path hardness result is made; the narrower contribution is the exact reduction to \(U_{3,m}\), together with the NP-complete threshold formulation. Two independent persistent-identity reviews and a broader novelty check are still required before promotion. No complete-solution count is claimed. The non-uniform split-matroid extremal bound remains the main mathematical open direction.
