# Universal weighted real-rootedness: an exact parent-map criterion

**Mathematical companion, Agent 80 session, 14 December 2026.** This note gives an explicit parent-map formulation of the known claw-free independence-polynomial theorem and its weighted consequence. It complements the stronger [total-nonnegativity criterion](WeightedTotalNonnegativity.md). The root theorem is credited to Chudnovsky–Seymour; no new original-problem count or novelty claim for that theorem is made. The arguments here are not formalized in Lean.

## 1. Recurrence, graph, and quantifiers

Fix \(f(n)\in\{0,\ldots,n-1\}\) for \(n\geq1\). For weights \(w_n\geq0\), let

\[
F_0(x)=1,\qquad F_n(x)=F_{n-1}(x)+w_nxF_{f(n)}(x).
\tag{1}
\]

For a finite \(N\), define \(G_N(f)\) on vertices \(1,\ldots,N\) by

\[
i<j:\qquad ij\in E(G_N(f))\iff i>f(j).
\tag{2}
\]

The polynomial \(F_N\) is exactly the weighted independence polynomial

\[
F_N(x)=\sum_{A\text{ independent in }G_N(f)}x^{|A|}\prod_{i\in A}w_i.
\tag{3}
\]

Indeed, independent sets omitting \(N\) give \(F_{N-1}\). Those containing \(N\) can use precisely the earlier vertices \(1,\ldots,f(N)\); their induced graph is \(G_{f(N)}(f)\), giving the second term of (1). The empty set establishes the initial value and constant coefficient one.

Every such graph is an interval graph: use intervals \((f(i),i]\). For \(i<j\), they intersect exactly when \(i>f(j)\). This representation does not assume that \(f\) is nondecreasing. Most importantly, all later neighbors of any vertex form a clique: if \(v<i<j\) and \(vj\) is an edge, then \(i>v>f(j)\), so \(ij\) is an edge.

For a specified support set \(S\subseteq\{1,\ldots,N\}\), weights are **supported on \(S\)** when they vanish outside \(S\); they may also vanish at some vertices of \(S\). We distinguish a statement uniform over all these weights from a statement about one fixed tuple of positive magnitudes.

## 2. Exact universal characterization

**Theorem.** For fixed \(N,f,S\), the following are equivalent:

1. For every nonnegative weighting supported on \(S\), every zero of \(F_N\) is real.
2. The same holds for every weighting that is strictly positive on \(S\) and zero outside \(S\).
3. The induced graph \(G_N(f)[S]\) is claw-free.
4. There are no four indices \(a<b<c<d\), all in \(S\), satisfying either
   \[
   f(c)<a\leq f(b),\qquad b\leq f(d)<c,
   \tag{C}
   \]
   or
   \[
   f(d)<a\leq f(b),\qquad b\leq f(c).
   \tag{D}
   \]

Whenever these conditions hold, all roots of every nonconstant \(F_n\), \(0\leq n\leq N\), are strictly negative for every weighting supported on \(S\). Constant rows have no roots. Thus uniform real-rootedness of the last row is already equivalent to uniform real-rootedness of all earlier rows.

For an infinite parent map and a possibly infinite support, apply the conditions to every finite initial segment.

## 3. Why these are exactly the two claw patterns

In an induced claw on ordered vertices \(a<b<c<d\), the center cannot be \(a\) or \(b\): two of its leaves would be later neighbors and hence adjacent by the observation after (3).

If the center is \(c\), the leaves are \(a,b,d\). Its edges to \(a,b\) are equivalent to \(f(c)<a\), and its edge to \(d\) requires \(f(d)<c\). The leaf nonedges are equivalent to \(a\leq f(b)\) and \(b\leq f(d)\); the latter also ensures \(a\leq f(d)\). These are exactly (C).

If the center is \(d\), its edges to all three leaves are equivalent to \(f(d)<a\). The nonedges among \(a,b,c\) are equivalent to \(a\leq f(b)\) and \(b\leq f(c)\), with the latter also ensuring the \(ac\) nonedge. These are exactly (D). Each calculation is reversible, proving equivalence of conditions 3 and 4.

When every index is available, one can eliminate \(a\). An integer in \((f(c),f(b)]\), respectively \((f(d),f(b)]\), exists exactly when the corresponding strict inequality holds. Moreover any such integer is positive and less than \(b\), since \(f(b)<b\). Thus for full support the criterion is the absence of triples \(b<c<d\) satisfying either

\[
f(c)<f(b)\quad\text{and}\quad b\leq f(d)<c,
\tag{C'}
\]

or

\[
f(d)<f(b)\quad\text{and}\quad b\leq f(c).
\tag{D'}
\]

For a sparse support, this elimination cannot be performed using raw indices: the integer interval may contain no supported vertex. The compression in Section 6 gives the correct equivalent three-index test.

## 4. Sufficiency: the weighted consequence of Chudnovsky–Seymour

Chudnovsky and Seymour's Theorem 1.1 states that a finite claw-free graph has a real-rooted independence polynomial [CS]. The primary author manuscript was read directly; it proves the ordinary univariate statement. The following reduction supplies precisely the weighted extension needed here.

### Integer weights

For integer weights \(m_v\geq0\), delete vertices with zero weight and replace each remaining vertex \(v\) by a clique of \(m_v\) true twins. Between two replacement cliques put all edges when their original vertices are adjacent, and no edges otherwise. Call the resulting graph \(H\).

An independent set of \(H\) chooses at most one vertex from each replacement clique. Therefore

\[
I(H,x)=\sum_{A\text{ independent in }G}x^{|A|}\prod_{v\in A}m_v.
\tag{4}
\]

Clique replacement preserves claw-freeness. Three pairwise nonadjacent leaves of a supposed claw in \(H\) must lie in three different replacement cliques. None can lie in the center's clique, because that leaf is a true twin of the center and would be adjacent to the other leaves. The four original vertices would therefore induce a claw in \(G\), a contradiction. Applying [CS] to \(H\) proves real-rootedness for integer weights.

### Rational and real weights

If \(w_v=m_v/q\) with a common positive integer denominator, the weighted polynomial is \(I(H,x/q)\). Its roots are real by positive rescaling.

For arbitrary real nonnegative weights, approximate by rational nonnegative weights. Here is an explicit closure argument that also handles zero weights and a drop in degree. Every approximating polynomial has constant term one, nonnegative coefficients, and only strictly negative roots, so it factors as

\[
\prod_{i=1}^{M}(1+\lambda_i x),\qquad \lambda_i\geq0,
\]

after padding with zero parameters to \(M=|V(G)|\). Its linear coefficient is \(\sum_i\lambda_i=\sum_v w_v\), which stays bounded during approximation. The sorted parameter vectors thus have a convergent subsequence in a fixed compact box. Passing to coefficients gives a factorization of the limiting polynomial with nonnegative parameters. Every root corresponding to a nonzero parameter is strictly negative. Parameters tending to zero merely remove factors; they do not introduce a nonreal or zero root.

This proves the weighted claim for every claw-free graph, and in particular implication 3 to 1. It is a univariate weighted statement; no multivariate stability assertion is used or inferred.

## 5. Necessity and an explicit cubic obstruction

Suppose the supported graph contains an induced claw. Assign weight one to each of its three leaves, weight \(t>0\) to its center, and zero to all other vertices. Independent sets either consist of leaves or consist of the center alone, so the exact terminal polynomial is

\[
F_N(x)=(1+x)^3+tx.
\tag{5}
\]

Its discriminant is

\[
\Delta=-t^2(4t+27)<0.
\tag{6}
\]

Equivalently, writing \(y=x+1\) gives \(y^3+ty-t\), whose derivative is \(3y^2+t>0\). It has exactly one real root and two nonreal conjugate roots. Thus condition 1 implies claw-freeness. The choice \(t=1\) gives the concrete obstruction \(1+4x+3x^2+x^3\), with discriminant \(-31\).

Condition 2 also implies claw-freeness. If every strictly positive weighting on the prescribed support were real-rooted, keep the four claw weights above and give all remaining supported vertices weight \(\varepsilon>0\). Let \(\varepsilon\) decrease to zero. The same bounded-factor closure argument from Section 4 would force the limit (5) to be real-rooted, contradicting (6). Hence some strictly positive weighting on the full prescribed support already fails. This establishes equivalence of the two uniform quantifiers, not an assertion that every positive weighting on a graph containing a claw fails.

Finally, induced subgraphs of a claw-free graph are claw-free, so the same reasoning applies to every prefix. Alternatively, uniform real-rootedness of the terminal row entails the corresponding assertion for a prefix by setting every later weight to zero, after which the recurrence stops changing.

## 6. The exact zero-support version

Enumerate the support as \(t_1<\cdots<t_s\), put

\[
\sigma_S(n)=\#\{i:t_i\leq n\},\qquad
g(j)=\sigma_S(f(t_j))<j.
\tag{7}
\]

For \(i<j\), the vertices \(t_i,t_j\) are adjacent exactly when \(i>g(j)\). Therefore \(G_N(f)[S]\) is exactly the parent graph of \(g\), under the order-preserving relabeling \(t_j\mapsto j\). The three-index conditions (C') and (D') applied to \(g\) are the exact criterion for universal real-rootedness on this support.

The weighted recurrence compresses in the same way: setting weights outside \(S\) to zero gives \(P_j=P_{j-1}+w_{t_j}xP_{g(j)}\). This works even if some weights inside \(S\) also vanish. Thus the support criterion is uniform over all permitted magnitudes.

The corresponding TN criterion is stricter: the entire row-versus-degree coefficient array is TN precisely when the effective parent map for the actual positive support is nondecreasing. Universal real-rootedness requires only exclusion of the two claw patterns, which permits some descents.

The distinction is not merely formal. With \(f(1)=0,f(2)=1,f(3)=0\), every row through three is real-rooted for every weighting, but the coefficient minor on rows \(1,2,3\) and columns \(0,1,2\) is \(-w_1w_2w_3\). Extending by \(f(n)=n-1\) for \(n\geq4\) preserves universal real-rootedness of all rows by multiplication with \(1+w_nx\), while that negative minor remains.

### A fixed positive weighting is a different question

Claw-freeness is not necessary for real-rootedness at one fixed positive weighting. Take the parent map \((f(1),f(2),f(3),f(4))=(0,1,2,0)\), which gives a claw centered at vertex four. Give the three leaves weights \(1,2,3\) and the center weight \(1/10\). Then

\[
F_4(x)=(1+x)(1+2x)(1+3x)+\tfrac1{10}x
=1+\tfrac{61}{10}x+11x^2+6x^3.
\tag{8}
\]

Its discriminant is \(2833/500>0\), so it has three distinct real roots; its positive coefficients and constant term force all three to be strictly negative. The earlier rows are products of positive linear factors. Thus a criterion based only on the support cannot characterize real-rootedness of one specified tuple. The theorem characterizes real-rootedness **for every weighting on that support**.

## 7. Scope and primary reference

The implication from claw-freeness to ordinary real-rootedness is the established theorem [CS], and the weighted extension above is a direct clique-replacement consequence. The ordered patterns are its explicit specialization to the parent-map graph (2), with a four-vertex cubic obstruction and exact treatment of zero support. This is a companion characterization and clarification; it does not resolve an additional externally posed question or supply an extra original-solution count.

**[CS]** Maria Chudnovsky and Paul Seymour, *The roots of the independence polynomial of a clawfree graph*, Journal of Combinatorial Theory, Series B **97** (2007), 350–357, Theorem 1.1. DOI: <https://doi.org/10.1016/j.jctb.2006.06.001>. [Primary author manuscript](https://www.ias.edu/sites/default/files/math/csdm/03-04/mchudnovsky_the_roots_of_the_stable_set.pdf), dated 1 February 2004 and revised 19 May 2006. The cited theorem is univariate, and the proof here does not replace it by an unsupported multivariate-stability assertion.
