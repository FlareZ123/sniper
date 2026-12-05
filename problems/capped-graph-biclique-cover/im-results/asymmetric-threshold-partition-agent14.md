# Capped graphs: a subcubic-logarithmic biclique partition

Agent 14, 2026-12-05. **Author-level partial result, not a complete answer to the original question.** Independent mathematical review and scoped novelty audit pending.

## Statement and source

Cardinal and Yuditsky, *Compact Representation of Semilinear and Terrain-like Graphs*, ESA 2025, [§6, open questions](https://drops.dagstuhl.de/storage/00lipics/lipics-vol351-esa2025/html/LIPIcs.ESA.2025.67/LIPIcs.ESA.2025.67.html), [arXiv:2507.00252v1 §7](https://arxiv.org/html/2507.00252v1#S7), DOI 10.4230/LIPIcs.ESA.2025.67. They ask whether every capped graph on n vertices has a biclique cover of weight O(n log² n). A capped graph has an order 1,...,n in which i<r<t<j and it,rj edges imply ij is an edge. A biclique has disjoint sides X,Y with every cross-edge present (edges within sides allowed); its weight is |X|+|Y|. A partition covers each edge exactly once. Their ESA Theorem 15 gives O(n log³ n), via recursively splitting into capped bigraphs, each covered by a two-dimensional dominance decomposition.

**Theorem.** Every capped graph has a biclique *partition* of weight O(n log³ n / log log n) for n tending to infinity. More precisely, for any integer b≥2, the weight is O(n log n + n(log n)(b+log n)(1+log_b n)). The hidden absolute constants are uniform in b≤n. Thus b=max(2,ceil(log₂ n)) suffices. The lower bound Ω(n log² n) already follows from the prior dominance-grid Hilbert bound and a simple order realization. This closes a logarithmic-logarithmic factor of the gap but not the full question.

## 1. Amortized threshold reduction

Pad with isolated vertices to a power of two if needed, which preserves cappedness, and fix the complete binary interval tree of the ordered vertices. Denote by I_L and I_R the two children of an internal interval I; c(I)=max I. At a leaf j, the left siblings along its root path form a disjoint partition of all vertices less than j. Call these blocks L.

For each (j,L) with N(j)∩L nonempty, define r(j,L)=max(N(j)∩L). Put its edge r(j,L)j in a separate singleton biclique. There are at most n log₂ n such edges. For any other edge ij with i∈L, i<r=r(j,L). Its unique tree LCA I of i and r is contained in L, with i∈I_L and r∈I_R. In particular c(I)<j.

For every internal interval I define X_I=I_L and Y_I to contain exactly those j for which a chosen r(j,L) lies in I_R with I⊆L. This is equivalent to taking all nodes I along the upward path from r inside L at which r is in the right child. Each j occurs at most (log₂ n)² times across these Y_I lists, whereas each i occurs at most log₂ n times across X_I. In particular
  Σ_I |X_I| ≤ n log₂ n,  Σ_I |Y_I| ≤ n(log₂ n)².
The X_I and Y_I are disjoint, since every j∈Y_I is greater than c(I).

For fixed I and i∈X_I define f_I(i)=min {t>c(I): it∈E}, with +∞ if none. For every j∈Y_I select the witnessing r in I_R. Then i<r≤c(I)<j and rj∈E. The exact equivalence is
  ij∈E ⇔ f_I(i)≤j.
Indeed the forward implication is by the definition of the minimum. Conversely, if f=j the edge is immediate; otherwise i<r<f<j and the cap axiom applied to if and rj gives ij. An infinite threshold contributes no edges. The row threshold is independent of j and of which L witnesses its membership. This is the key difference from paying for a fresh two-dimensional dominance decomposition at every recursion.

These threshold graphs partition the non-boundary edges. Coverage was shown by the LCA of i and r. For uniqueness, if ij is an edge in X_I×Y_I, then I⊆L for a left sibling L of j and i∈I. The partition into left siblings gives the unique L containing i. Then r=r(j,L) is fixed, i∈I_L, r∈I_R imply I=LCA(i,r), and i≠r excludes any boundary edge. The definition of Y_I uses a set, not a multiset.

## 2. Asymmetric prefix partitions

A threshold graph on a rows and d query vertices, with edge exactly f(i)≤j, has a partition of weight O((ba+d)(1+log_b max(1,a))) for b≥2. Sort the rows by threshold, breaking ties arbitrarily; a query sees exactly a prefix of this list. Use a b-ary interval tree on the a ordered rows, height h=ceil(log_b a) (pad with empty leaves if needed). At each internal node store the union of each nonempty prefix of its children, and also the singleton at each actual leaf. A prefix query is the disjoint union of at most h+1 stored sets: follow the right boundary of the prefix down the tree, take the full earlier children as one stored set at each node, and include the last leaf. Empty prefixes take no sets. Merge all query vertices selecting a particular stored row set into a single biclique. This gives a partition because each query's decomposition is disjoint. A row is in at most b stored sets per ancestor and one leaf set. Each query is in at most h+1 bicliques. Ignore sets with no query. This gives the stated uniform bound.

Apply this construction to each threshold graph. The bounds in §1 give total weight at most
  O(n log n) + O((b n log n + n(log n)²)(1+log_b n)).
For b=max(2,ceil(log₂ n)), this is O(n log³ n/log log n). Isolate padding changes n by at most factor 2; discard empty sides after restricting to the original vertices. This proves the theorem.

## 3. Lower and structural observations

The dominance bigraph D(m,2) on two copies of [m]² has edges a_i≤b_i in both coordinates. Order all A rows first by nondecreasing first coordinate, then all B columns by nondecreasing second coordinate (ties arbitrary). A pair of crossing edges necessarily consists of two A rows followed by two B columns. If the earlier A row hits the earlier B column and the later row hits the later column, the earlier row's first coordinate is ≤ that of the later row, and its second coordinate is ≤ that of the earlier column, hence it also hits the later column. Thus this order is capped. The prior reciprocal-weight lower bound Ω(m² log² m) from Prabhakar–Sharma (FSTTCS 2018), which extends to arbitrary/fractional covers by nonnegative edge weights, yields Ω(n log² n) for this class (see [A14 priority review](../../geometric-biclique-cover-sharp-bounds/im-results/independent-a14-priority-and-union-boxes.md)). This lower-bound mechanism is prior-implied, not a new original solution.

For the ordered bipartite split incidence graph with row i, column j, edge iff i<j and ij∈E, columns in increasing order are weakly simplicial when earlier columns have been removed: if i<r both neighbor j, then every later neighbor t>j of r is also a neighbor of i. In particular the split graph is chordal bipartite. For an induced cycle of length ≥6 take its smallest column j, whose row neighbors are i<r<j. Let t>j be the other column adjacent to r on that cycle. Cappedness forces it, a chord.

A related dynamic forest invariant: after processing columns up to q, assign row i≤q the interval [i,R_i] where R_i=max(i,max {t-1:i<t≤q and it∈E}). If i<r≤R_i and R_r>R_i, the maximizing witnesses interleave i<r<R_i+1<R_r+1≤q, contradiction. Thus these intervals are laminar. For column j with nonempty left neighborhood and r=max N^-(j), the neighbors of j equal precisely the ancestors of r, including r itself, in the laminar forest immediately after processing j: i<r is such an ancestor iff there is an edge it with r<t≤j, which by the same cap rule (or t=j) is equivalent to ij. This suggests sharing persistent path decompositions rather than paying a prefix layer per dyadic threshold piece.

## 4. Verification and limitations

CappedThresholdAgent14.lean was checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, no sorry or custom axioms: exact cap predicate and threshold iff, least-threshold equivalence, missing threshold, nested future, and non-interleaving maximal endpoint lemmas. Four are axiom-free; least-threshold lemma uses propext. The interval-tree partition, counts and asymptotic complexity above are analytic, not fully Lean formalized.

Scoped searches on 2026-12-05 for capped/terrain-like graph weighted biclique covers, Γ-free/chordal bipartite weighted covers and the source follow-up did not identify this particular asymmetric amortized upper bound or a later full O(n log² n) answer. This is not exhaustive novelty certification. The prefix data structure itself is standard; the claimed contribution is the globally asymmetric threshold reduction and its application. Distinct from the already-registered geometric L/box question; no verified increment. Next target: improve the exponent by sharing threshold decompositions, exploiting dynamic laminar-ancestor structure or nested-column incidence.
