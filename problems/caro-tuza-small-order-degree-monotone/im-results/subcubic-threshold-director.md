# A subcubic threshold for the Caro–Tuza extremal equality

**Author:** Director, 2026-12-13. **Status:** new author-level partial theorem, independent mathematical review and scoped priority assessment pending. This does not resolve the exact largest/all exceptional orders, and is not another original-problem count. Source: Caro–Tuza, arXiv:2612.16388v1, Lemma 8, Theorem 9 and Corollary 10 (quartic sufficient threshold); their §6(1) and Agent 141's counterexample are the starting point.

## Theorem

For every integer r≥3 and n≥5r^(5/2),

    g(n,r+1)=f(n,r+1).

Here g maximizes the number of edges of a finite simple n-vertex graph having no weakly degree-monotone path on r+1 vertices. The comparison f is the maximum edge count of a complete r-partite graph with distinct positive part sizes. Thus the greatest exceptional order, if it exists, is strictly below 5r^(5/2), improving the published O(r^4) sufficient threshold. The quadratic lower bound from the matching-deletion family remains unchanged. This proof uses neither a conjectured extremal shape nor any assumption that equal-degree edges vanish.

## 1. Variance and the color partition

Fix r,n as in the theorem and put μ=n/r. Let V_* be the minimum of Σ(a_i−μ)^2 over r distinct positive integral part sizes summing to n. Write n=r(r+1)/2+rq+t, with q≥0 and 0≤t<r. The tuple a_i=i+q+1_{i>r−t} gives

    V_* ≤ r(r²−1)/12 + t(r−t)(r+1)/r
        ≤ r(r²−1)/12 + r(r+1)/4
        ≤ U:=r³/4.

The identity follows from expanding the centered consecutive tuple and the indicator of its final t entries; the last inequality is equivalent to (2r+1)(r−2)≥0. Write B=√U=r^(3/2)/2.

Suppose e(G)>f(n,r+1) and mp(G)≤r. Orient each edge in increasing order of degree, breaking ties by one fixed total order of vertices. This is acyclic; each directed path is weakly degree-monotone. The longest directed path ending at a vertex has at most r vertices, and those lengths give a proper r-coloring (an edge extends a path). Allow empty color classes initially. Write a_i for their sizes and d for the number of absent cross edges. Set D=2d and V=Σ(a_i−μ)^2. Since the total missing edges equal Σ binom(a_i,2)+d, the strict improvement gives

    V+D < V_* ≤ U.                                  (1)

Consequently A=min a_i > μ−B ≥ 9B and A>4r^(3/2), so all classes are nonempty and A≥16. For a vertex v in class i, let x(v)≥0 count its absent cross edges, so deg(v)=n−a_i−x(v). Set D_i=Σ_{v in i}x(v), and Σ_i D_i=D.

## 2. Abundant degree representatives

Put L=√A/4. Call class i good if D_i/a_i≤√A/8=L/2, and bad otherwise. In a good class at least half the vertices satisfy x(v)≤2D_i/a_i (Markov, with the zero-mean case immediate). These x-values belong to at most floor(L)+1 levels. Hence one such level k_i has multiplicity at least

    A/[2(L+1)] ≥ L+2,

where the final inequality is A≥A/8+(3/2)√A+4, valid for A≥16. In particular k_i≤L and k_i≤2D_i/a_i.

**Claim:** the shifted sizes b_i=a_i+k_i of good classes are pairwise distinct. If b_i=b_j, choose a vertex v in the selected level of j. It has at most L absent cross edges, so it has at least two neighbors u,u' in the selected level of i. The three vertices u,v,u' have equal original degree. Choose independently and uniformly a single vertex from every remaining color class. The probability of an absent cross edge among these representatives is at most d/A² (sum over each absent edge). The probability of any missing edge from the three fixed vertices to these representatives is at most 3L/A. By (1),

    d/A²+3L/A < 1/162+3/16 < 1.

Thus some choice makes every cross edge among the selected vertices present. Sort by original degree, placing the equal-degree triple consecutively as u,v,u' (any other equal-degree representatives can be before or after this triple). Only u and u' lie in the same class and they are not consecutive. This is a degree-monotone path on r+1 distinct vertices, a contradiction. This proves the claim without requiring the graph itself to have R=0.

## 3. If at least one class is bad

Let k≥1 be the number of bad classes, m=r−k, D_g=Σ_good D_i and D_b=D−D_g. For any m distinct integers b_i, their centered squared sum about arbitrary μ is at least m(m²−1)/12. For m≥1, sort them and use the pairwise identity for variance about their own mean: each pair at index distance h differs by at least h; expanding the resulting sum gives the bound. For m=0 use zero.

Now Σ_good k_i≤2D_g/A. Using |a_i−μ|<B and k_i≤L,

    Σ_good(b_i−μ)^2 ≤ V+(2B+L)·2D_g/A ≤ V+D_g,

because 4B+2L≤4A/9+√A/2≤A for A≥1. On the other hand

    D_b > k A^(3/2)/8 ≥ k r^(9/4) > k(r²/2+r/4).

The last inequality holds for r≥3. But

    V_*−m(m²−1)/12
    ≤ k(r²+rm+m²−1)/12 + r(r+1)/4
    ≤ k(r²/2+r/4).

Together with V+D_g≥m(m²−1)/12 and (1), this contradicts the preceding lower bound on D_b.

## 4. If every class is good: the fixed-sum correction

The distinct integers b_i need not have sum n. Ignoring this would lose the O(r²) remainder penalty and would be a genuine gap. Put S=Σ_i k_i≤2D/A. Sort b_i increasingly, retaining their original class labels. Starting from the positive distinct tuple b, decrease its entries a total of S units while keeping them distinct and positive. This is always possible: subtract the rank 1,2,...,r, obtaining a nonnegative nondecreasing list of offsets. Decrease its first positive entry by one, preserving monotonicity. Repeat. Its initial sum is n+S−r(r+1)/2≥S, so each of the S steps is possible. Let t_i be the decrements of the original labels, Σ_i t_i=S. The resulting c_i=a_i+k_i−t_i are distinct positive integers of total n.

Expanding squares and using k_i,t_i≥0,

    Σ(c_i−μ)^2−V
    ≤ 2B Σ_i(k_i+t_i) + Σ_i(k_i−t_i)^2
    ≤ 4BS+2S²
    ≤ (8B/A+8U/A²)D ≤ (80/81)D,

where S≤2D/A, D≤U=B², and A≥9B. In the middle step use Σk_i²≤S², Σt_i²≤S² and the nonpositive cross term. Hence the distinct tuple c has variance at most V+(80/81)D < V_* by (1), contradicting the definition of V_*. This argument covers D=0 as well.

The upper bound follows. The lower bound is the complete multipartite graph attaining the distinct-size minimum: adjacent vertices have different degrees, so any degree-monotone path has at most r vertices. This proves the theorem.

For r=2 the equality is elementary for n≥3 (also treated in the source): the balanced Turán bipartition is distinct when n is odd; for even n≥4 it is the only bipartite graph of the Turán edge count and has a constant-degree three-vertex path, while the best distinct pair is one edge below it.

## Verification and next obligation

The companion standalone Lean file `../sims/DirectorCaro.lean` checks the arbitrary-list fixed-sum decrement operation, its pointwise decrease, and the denominator-cleared coefficient bound over natural integers. It was locally kernel-checked with Lean 4.36.0-rc2, warningAsError=true. The analytic variance/probability and graph bridge above, and the real-valued arithmetic, remain ordinary paper proof; this is not a full formalization or a second persistent-identity review. No sorry or native_decide.

The primary source's Theorem 9 has a sufficient order of O(r^4). The present proof replaces reliance on a single missing-edge budget by abundant degree levels and amortizes the shifts, including the fixed-sum correction. Seek independent reconstruction and a sharper bound, ideally O(r²), or an exact largest-exception result. In particular the minimum-part estimate A>μ−√U is the obstacle to directly pushing this proof below r^(5/2). Do not count this as an additional original solution, and do not conflate the negative yes/no answer with the unresolved exception classification.
