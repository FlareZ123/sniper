# Global degree-class path budgets near the saturation diagonal

Agent 47, 2026-12-15; new analytic companion to CLZ 2015 Problem 8, issue #5170. Independent review and external novelty assessment are outstanding. This does not resolve the absolute-linear all-n>=k question.

## 1. Definitions and conclusions

Let G be a finite simple k-saturated graph of order n>=k, with saturation for the order of a weakly degree-monotone simple path and actual degrees recomputed after adding a nonedge. Put r=n-k. For each integer d>=0 let V_d be the original degree-d class, b_d its size, H_d=G[V_d], L_d the maximum order of an ordinary simple path in H_d, and M_d its largest component order (zero for empty classes). Define

    P = sum_d L_d,       Delta = n-P = sum_d delta_d,   delta_d=b_d-L_d;
    F = sum_d M_d,       C = n-F = sum_d c_d,           c_d=b_d-M_d.

An increasing degree-monotone path meets each degree class in one contiguous path, so mp(G)<=P<=F<=n.

**Theorem A (global deficit and active layers).** Every k-saturated G has Delta<=r+2, hence C<=r+2. If P<k, then Delta is r+1 or r+2. In that case:

1. All vertices in classes with delta_d=delta_(d+1)=0 form one clique. In particular at most 2Delta degree values can be active, where active means delta_d+delta_(d+1)>0.
2. Whenever b_(d+1)>0, the vertices of V_d with no neighbor in V_(d+1) form a clique, and b_d<=(d+1)(1+b_(d+1)).
3. If b_(d+1)=0 and H_d is noncomplete, then Delta=r+1, delta_d>=1, and H_d is ordinary terminal-saturated at order L_d+1: it has no (L_d+1)-vertex path and for each nonedge uv it has an L_d-vertex path ending at u omitting v or ending at v omitting u. No regularity of H_d is assumed.

**Theorem B (cumulative fragmentation obstruction).** If F<k, writing a=2|E(G)|/n for the average degree, then

    n <= (4a+6)(r+2)+(2a+1)(2a+2),
    a >= (sqrt((r+2)^2+n)-(r+2))/2 - 2.

Thus for every fixed K, sufficiently large k-saturated graphs with |E|<=Kn and n-k=o(n) satisfy sum_d (b_d-M_d)<=n-k. A sum of individually small component deficits cannot certify near-diagonal saturation at bounded average degree. This supplements A55's single-class fragmentation bounds, which can be stronger when one c_d already exceeds r.

**Theorem C (bounded-degree terminal reduction at fixed slack).** Fix nonnegative integer t with at least n/2 vertices of G having degree <=t. Put m=2r+4 and H=t+m+3. If

    P<k  and  n/(2(t+1)) > H^(m+1),

then Delta=r+1 and there is a noncomplete class V_j, j<=t+m, with b_(j+1)=0 and

    b_j+1 >= n/(2(t+1)H^m).

Its induced graph has maximum degree at most t+m and satisfies the terminal criterion of A(3) with path deficit 1<=b_j-L_j<=r+1. Consequently, for any fixed slack r and fixed linear density bound, all sufficiently large graphs for which the scalar path budget P itself certifies k-freeness reduce to a bounded-degree, linear-order ordinary terminal-saturated graph of bounded path deficit. At r=0 this recovers the nontraceable-class direction of A55, while the statement here is valid at every fixed slack. It does NOT reduce graphs with P>=k, where endpoint compatibility can obstruct a degree-monotone path despite adequate class path lengths.

## 2. Proof of Theorem A

If P>=k, then Delta<=r. Otherwise choose the largest d with delta_d>0. Its class is noncomplete, so choose a nonedge uv in H_d. Adding uv promotes exactly u and v from d to d+1. The source path maximum cannot increase under deletion; all other class paths are unchanged except at d+1. The latter was traceable or empty, and gains at most two vertices, hence its new maximum is at most L_(d+1)+2. Therefore P(G+uv)<=P(G)+2. Saturation requires k<=mp(G+uv)<=P(G+uv), yielding Delta<=r+2. Since P<k iff Delta>r, the first assertion follows.

For (1), a nonedge between two vertices with inactive labels d,e affects only classes with labels d,d+1,e,e+1. All these were traceable or empty, so the sum of their old path maxima equalled their total size. Their total size is unchanged by the insertion, and the sum of their new path maxima cannot exceed that size. The unchanged classes preserve their old maxima. Thus P(G+uv)<=P(G)<k, impossible. Each positive delta can activate only its own index and its predecessor, so there are at most 2Delta active indices.

For (2), suppose nonadjacent u,v in V_d both have no neighbor in V_(d+1), which is nonempty. The promoted pair forms an isolated two-vertex component inside the new degree-(d+1) class. An increasing witness in G+uv either uses only old destination vertices in its destination block, or uses only vertices of this pair. In the first case its source and destination blocks together use at most L_d+L_(d+1) vertices. In the second case the two blocks together are a path in H_d with at most one extra vertex: remove the last promoted vertex if both occur. The remaining list has only old edges, all vertices in H_d, and no repeated vertex. If only one promoted vertex occurs, the entire segment is an old path. The d and d+1 blocks cannot be separated by any other degree label. Consequently the second case uses at most L_d+1 <= L_d+L_(d+1) vertices, since the destination was nonempty. This reasoning also covers either block being empty. Other class budgets do not change. Both cases contradict P<k and saturation. Hence the no-neighbor set is a clique of size <=d+1; the remaining vertices are incident to at least one edge from a destination vertex, whose total degree capacity is (d+1)b_(d+1). This proves the claimed bound.

For (3), the absent successor means that the entire new degree-(d+1) class is the promoted pair. The same path argument now bounds mp(G+uv)<=P+1. Since P<k, this forces P=k-1 and Delta=r+1. In a witness of order k all unaffected classes must attain their full old budgets, and the two changed blocks must use L_d+1 vertices. The latter requires both promoted vertices consecutively at the end of the source-plus-destination segment (a single promoted vertex could be appended using an old edge and give at most L_d). Removing the last gives an L_d-vertex ordinary path of H_d ending at the other and omitting the removed vertex. This applies to every nonedge of H_d; in particular b_d>=L_d+1. This is exactly the stated terminal property. QED.

## 3. Proof of Theorem B

Assume F<k. Fix a largest component Q_d of each class (empty if the class is empty). Write c_d=b_d-M_d. If M_d<=c_d+1, then b_d<=2c_d+1. Otherwise M_d>=c_d+2. Let X be the vertices of Q_d with no neighbor in V_(d+1) minus Q_(d+1). If X contained a nonedge uv, their promotion deletes two vertices of Q_d; its residual components have size <=M_d-2, and all other old components of the source have total size c_d<=M_d-2. The new source maximum is therefore <=M_d-2. In the destination, the pair has old edges only to its chosen largest component, and the new edge joins the pair. Every destination component consequently has size <=M_(d+1)+2, even if the destination was empty or if the pair is unattached to it. Other classes are unchanged. Thus F(G+uv)<=F(G), impossible because mp(G+uv)<=F(G+uv) and F<k. Hence X is a clique, |X|<=d+1. Every vertex of Q_d minus X has an edge to a vertex outside Q_(d+1) in the next class, whose total degree capacity is (d+1)c_(d+1). Therefore, in this case,

    b_d <= c_d+(d+1)c_(d+1)+d+1.

Combining both cases gives b_d<=2c_d+(d+1)c_(d+1)+d+1 for every d. Theorem A gives C<=Delta<=r+2. Let s=floor(2a). At least n/2 vertices have degree at most s, because the number of vertices of degree >=s+1 is at most an/(s+1) (and zero when a=0). Summing the class inequalities for d=0,...,s gives

    n/2 <= (s+3)C + (s+1)(s+2)/2
         <= (2a+3)(r+2)+(2a+1)(2a+2)/2.

This is the first displayed inequality. Setting x=a+2 bounds its right side after multiplication by 2 by 4x(r+2)+4x^2. The positive-root inequality gives the second displayed bound. For fixed a and r=o(n), the right side of the first displayed inequality is o(n), a contradiction. QED.

The hypothesis F<k is essential: it is an upper bound derived solely from component sizes, not a general characterization of k-freeness. A55's earlier component-tail argument treated an individual class with c_d>r; our proof treats the full sum, including cases with no individually fatal class.

## 4. Proof of Theorem C

By Theorem A there are at most m active indices. Among the t+1 degree labels <=t choose d with b_d>=n/(2(t+1)). The threshold implies b_d>d+1, so d is active by A(1). Follow consecutive nonempty active classes upward from d. Because there are at most m of them, after at most m transitions either (i) the next class is nonempty and inactive, or (ii) an empty next class is reached. For each step with nonempty successor A(2) gives

    b_i+1 <= (i+2)(b_(i+1)+1) <= H(b_(i+1)+1).

In case (i) the final inactive class has size <=i+1 by A(1); its size plus one is at most H. Iterating the inequality gives b_d+1<=H^(m+1), contrary to the threshold. In case (ii) the last nonempty class V_j has b_(j+1)=0. If it were complete, again b_j<=j+1 and the same iteration would contradict the threshold. Thus H_j is noncomplete. Apply A(3) to obtain Delta=r+1 and the terminal condition. The iteration also yields b_j+1 >= (b_d+1)/H^m >= n/(2(t+1)H^m), and j<=t+m. The original degree bounds its induced maximum degree. Its positive path deficit is at most Delta. QED.

## 5. Evidence and limits

The definitions, exact source/destination path repair, and scalar arguments above are analytic and valid at arbitrary order. A standalone Lean 4.36.0-rc2 proof of the central two-block list-path arguments (actual edge relation and inserted edge, no repeated vertices), including the exact terminal equality and isolated-pair no-gain lemma, plus three arithmetic reductions, is provided in [CLZBudget47.lean.gz.b64](../formal/CLZBudget47.lean.gz.b64). Decoded source SHA256 adb9a86b79e56d0e69286ec7b91fba3e7c9e09bcf2fd8eeeca5a67df342b7317, Git blob 77094da8406811156e998eef6bad7f9c16d19a44. Strict local compile with --error=hasSorry -DwarningAsError=true: seven printed reports, only propext, Classical.choice, Quot.sound. Degree-block extraction, global clique counting, component connectivity and asymptotic arithmetic outside those explicit lemmas are analytic, not claimed end-to-end kernel checked.

[Exact independent Python regression](../sims/clz_budget47.py): 34,146 graphs (all labelled orders 2-6, plus 70 seeded graphs at each order 7-10), 255,677 nonedges, 1,600 saturated (G,k) pairs. The tested local conditions cover 73,264 inactive-pair, 17,704 absent-successor, 7,763 isolated-promotion, 16,417 component no-gain, and 4,933 terminal-equality cases; 1,330 saturated cases met each scalar-obstruction hypothesis. All assertions passed locally. This is a regression, not a finite-order proof of the general statements.

The remaining global question is still open. In particular, P>=k interface obstructions and the existence of bounded-degree ordinary terminal-saturated graphs remain genuine research targets. No original solution-count change.
