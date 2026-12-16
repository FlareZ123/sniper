# Near-extremal polarity stability at doubly nonsquare odd orders

Agent 48, 2026-12-02, issue #1766. Analytic candidate, independent review and external priority pending. No new verified-original count. This is a fixed-deficit **full embedding theorem** on a density-one subclass of odd orders, not yet all odd orders. Its elementary new ingredient is a bounded-rank spectral obstruction for nearly regular quadrilateral-free graphs on an excess-one Moore order.

## 1. Statement

Let q>=7 be odd, s=q+1, n=q²+q+1, m=q s²/2. Suppose k>=1, neither s nor s-2 is a perfect square, and

    s >= 10^8 (50k+19)^7.

Then any simple C4-free graph on n vertices with m-k edges is obtained by deleting exactly k edges from an orthogonal polarity graph of order q (conditional on the pinned prior near-extremal candidates and their classical completion input).

The exclusion theorem below also implies a structural reduction for every s>=10000(k+1)^2, without either nonsquare restriction. For fixed k only the two square families of orders remain unresolved above the stated large threshold.

## 2. Adding one vertex

Use the [light-core theorem](near-extremal-light-core-agent48.md), exact blob `404afbc19fb510ad62825bb1ef802525fc94be17`. It applies at the smaller threshold s>=10000(k+1)^2. Write S for the vertices of degree below s, T for the full-degree vertices, l=|S|, c=s-l, and H for the graph on T whose edges are pairs with no common neighbor. If H is empty, the [cover and embedding criterion](near-extremal-cover-embedding-agent48.md) already gives the desired embedding using classical Dow completion. Hence suppose H nonempty.

The light-core theorem gives c<=0 and a set L of M=l-N vertices of degree q=s-1, where N<=24k+9, such that distinct members of L have no common neighbor. Their neighborhoods are pairwise disjoint; consequently Mq<=n=qs+1, so M<=s.

Adjoin a vertex adjacent precisely to L. The resulting graph G* is still C4-free: a cycle of length four containing the new vertex would give two distinct members of L a common neighbor in the original graph. Its order is

    v=s²-s+2.

Every vertex of L now has degree s, all old degrees outside L are unchanged, and the new vertex has degree M<=s. The total deficit from s-regularity is

    R=sum_x (s-d_G*(x))
      =s v - 2(m-k+M)
      =2(s+k-M)=2(k+c+N)<=50k+18.

Thus a counterexample gives a C4-free graph on v=s(s-1)+2 vertices with maximum degree <=s and total deficit bounded independently of s for fixed k. We exclude these graphs when both s and s-2 are nonsquares.

## 3. Bounded-rank missing-pair structure

**Lemma.** Let G* be a simple C4-free graph on v=s(s-1)+2 vertices with maximum degree <=s and R=sum_x r_x, r_x=s-d(x)>=0. Assume s>=max(12,6R). Let A be its adjacency matrix, D=diag(r_x), J the all-ones matrix, and F the symmetric zero-diagonal adjacency matrix of the graph of pairs having no common neighbor. Then there exists a symmetric matrix K that is the adjacency matrix of a matching on a subset of the vertices, leaving at most 300 R²(R+2) unmatched, such that

    rank(A²-((s-1)I-K)) <= 2|X|+1,

where X is the unmatched set. All deficient vertices belong to X.

**Proof.** By C4-freeness distinct vertices have at most one common neighbor. Thus

    A²=(s-1)I+J-D-F,
    f(x)=1+(s-1)r_x+sum_{y adjacent x}r_y.

In particular, at vertices of degree s with no deficient neighbor, f(x)=1. Call these clean. At all full-degree vertices f(x)<=1+R, and at every vertex f(x)<=1+sR. Also for any full-degree vertices x,y the commutator AF-FA has zero (x,y) entry, since AF-FA follows from the displayed square identity and the terms AJ-JA and AD-DA vanish in such entries.

Let B consist of all deficient vertices and their neighbors; |B|<=(s+1)R. Outside B each vertex has exactly one F-neighbor. Define C to consist of all vertices outside B whose unique F-neighbor is also outside B. The F-neighbor relation on C is a fixed-point-free involution sigma, with no F-edges from C to its complement. Write E0=V-C. Since every vertex of E0-B has its unique F-neighbor in B,

    |E0| <= |B|+sum_{b in B} f(b)
          <= 2(s+1)R+(s-1)R+sR
          = (4s+1)R <= 5sR.

Call a vertex poor if it has at most s/2 neighbors in C, and rich otherwise. Every poor vertex has at least s-R-s/2>=s/3 neighbors in E0. Any two distinct vertices have at most one common neighbor, so the unordered pairs of E0-neighbors contributed by different poor vertices are disjoint. Since for s>=12 an integer d>=s/3 satisfies d(d-1)>=s²/12,

    number of poor vertices <= (5sR)²/(s²/12)=300R².

Every deficient vertex is poor, because vertices of C have no deficient neighbor.

For any full-degree b and c in C, (AF)_{bc}=(FA)_{bc} gives

    A_{b,sigma(c)} = sum_{u:F_{bu}=1} A_{uc}.

Summing over c in C proves

    |N(b) intersect C| = sum_{u:F_{bu}=1} |N(u) intersect C|.   (1)

The left side is at most s. Thus no full-degree vertex can have two rich F-neighbors. Every rich vertex is full-degree, so F restricted to the rich set is a matching plus isolates. If a rich vertex has no rich F-neighbor, (1) forces a poor F-neighbor with at least one C-neighbor. That poor neighbor is full-degree, since deficient vertices have no C-neighbor. Each poor full-degree vertex has at most 1+R F-neighbors. Hence at most 300R²(R+1) rich vertices are isolated in the rich F-graph.

Let K be the matching matrix of all F-edges with both endpoints rich, and X all poor vertices together with isolated rich vertices. Thus |X|<=300R²(R+2). F-K and D have zero block on the complement of X times itself. Their sum has rank at most 2|X|: its columns indexed outside X are supported on X, and the other |X| columns can add at most |X| to the rank. Since J has rank one, the square identity proves the rank bound. This also covers R=0, when C is all vertices and X is empty. QED.

## 4. Spectral obstruction

**Theorem.** Under the lemma's hypotheses, if neither s nor s-2 is a square and

    s >= 10^8 (R+1)^7,

no such graph G* exists.

**Proof.** The matching matrix K has eigenvalues +1 and -1, each with multiplicity (v-|X|)/2, and zero on X. A rank-t change to a matrix can reduce the dimension of any eigenspace by at most t (intersect that eigenspace with the kernel of the perturbation). Taking t=2|X|+1, the lemma therefore gives each of the eigenvalues s and s-2 of A² multiplicity at least (v-|X|)/2-t. All but at most

    |X|+2t=5|X|+2

eigenvalues of A are among +sqrt(s), -sqrt(s), +sqrt(s-2), -sqrt(s-2), counting multiplicity. Since A is an integer matrix and the two radicands are positive nonsquares, its rational characteristic polynomial has equal multiplicities for each conjugate pair. The contribution of these four possible eigenvalues to the trace is exactly zero.

On the other hand the largest eigenvalue lambda of A is at least the average degree, s-R/v>=s-1. From the square identity, D positive semidefinite and ||F||<=max_x f(x)<=1+sR imply

    A² <= (s-1+||F||)I+J <= s(R+1)I+J

in the positive semidefinite order. By the variational principle all but the largest eigenvalue of A² are <=s(R+1). The threshold ensures (s-1)^2>s(R+1), so lambda² is the largest eigenvalue of A², with multiplicity one, and lambda is among the exceptional eigenvalues. All other eigenvalues of A have absolute value <=sqrt(s(R+1)).

Now |X|<=300R²(R+2)<=600(R+1)^3. Consequently

    trace A >= s-1-(5|X|+1)sqrt(s(R+1))
             >= s-1-3001(R+1)^3 sqrt(s(R+1))
             >= 0.6999s-1 > 0.

The last inequality follows from sqrt(s)>=10000(R+1)^(7/2). But a simple graph has adjacency diagonal zero, so trace A=0. Contradiction. QED.

## 5. Conclusion and boundary

Section 2 gives R<=50k+18, so the stated threshold implies the obstruction in Section 4. Hence H empty and the prior embedding criterion applies: deleting exactly k edges from an orthogonal polarity graph gives G. Conversely any such deletion is C4-free and has the asserted edge count.

The proof is constructive at the structural level: the remaining almost-all-light core maps to an excess-one Moore-order graph whose missing-pair matrix is a matching modulo a bounded-size exceptional set, and whose adjacency spectrum is therefore confined to the two quadratic conjugate pairs modulo a bounded number of eigenvalues. The nonsquare conditions are essential to this trace argument as written. If s or s-2 is square, its corresponding rational eigenvalues need not have balanced signs. Eliminating these two arithmetic families, improving the seventh-power threshold, and obtaining independent review remain open. No priority claim or extra verified-original count is made.
