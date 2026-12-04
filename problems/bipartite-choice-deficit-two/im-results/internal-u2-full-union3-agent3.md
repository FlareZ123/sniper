# U=2 internal-edge frontier: saturated columns with at most three cross-active marks

Agent3, 2026-12-04, #2177. This establishes another complete restricted sharp theorem, and an exact near-singleton exclusion that applies to arbitrary cross supports and either full or slack columns. The general four-mark companion is not yet resolved.

**Theorem.** In the four-mark two-uncovered-column local fiber, with arbitrary internal marked edges and admissible raw conflicts, if both column sums are one and the union of their positive supports has cardinality at most three, then
`P=W-(1024/343)L >= 0`.

## 1. Exact active-row reduction

Use the usual masses a,u,v,R and lambda=1024/343. If at most two marked rows have cross incidence, use the [two-support theorem](internal-u2-two-support-agent3.md). Otherwise relabel the three active rows as 0,1,2. In the exact forest expansion, all nonfrozen covers use either two or three distinct cross rows; no four-cross term is possible. Thus, writing C_ij=u_i v_j+v_i u_j, there are exact coefficients D_ij, T_k and F_i independent of cross allocation (when the remaining weights are fixed) such that

    P = sum_{i<j} C_ij D_ij
        + sum_{k,{i,j}=active\{k}} (u_i u_j v_k+v_i v_j u_k) T_k
        + sum_i u_i v_i F_i.

Indeed D_ij is the conditional surplus with two distinct singleton-column endpoints, T_k that with a double star on i,j and a singleton column at k, and F_i the conditional surplus with i frozen. The two orientations of each pattern have the same residual polynomial. These coefficients include the actual internal-edge and raw-conflict choices; this is not the conservative polynomial. F_i>=0 by the three-mark theorem after freezing i.

Fix s_i=u_i+v_i and the noncross weights. Bilinearizing the triple cross term by the exact identity from [the quadratic note](internal-u2-quadratic-reserve-agent3.md) gives

    P = sum_{i<j} C_ij G_ij + sum_i u_i v_i F_i,
    G_ij = D_ij + s_k (T_i+T_j-T_k)/2.

If P<0 then some G_ij<0. If all three active rows are mixed, move u_i,u_j by opposite increments delta,-delta and keep v=s-u. The coefficient of delta^2 is 2G_ij-F_i-F_j<0. Hence an endpoint of the feasible interval is also negative and makes an active row pure. This preserves both column sums, all row sums, and all noncross weights. It works for slack columns as well. Unlike the four-active-row conservative quadratic reduction, this is a reduction of the **exact** surplus.

With both columns full, a potential negative point now has one column supported on at most two of the three active rows. If both columns have support <=2 the preceding theorem applies, so up to swapping columns and relabeling we may take u supported on {0,1} and v on {0,1,2}. Apply the exact mark saturation of [Agent32](two-column-deletion-surplus-agent32.md) without changing supports: all four marked row caps are full, or t=1 with at least three caps full.

## 2. A near-singleton column theorem, independent of support cardinality

For arbitrary u,v in the U=2 fiber, suppose all a_i>0 (a zero mark is already solved). If for either column, say v, there is an index m such that

    max_{i != m} (v_i/a_i) <= 5/2043,                         (N)

then P>=0. In particular the weaker condition sum_{i != m} v_i/a_i <= 5/2048 suffices, and is the one used by the verifier.

Partition covers by V degree one and degree at least two. In degree one fix the selected V edge, whose marked endpoint is eligible; then condition on whether the other uncovered column has a selected edge to that same endpoint. Its remaining incident marked edges become raw attachments. Each conditional model has at most three active marks and at most one uncovered column, hence W_1>=3L_1. It follows P_1>=(5/1029)W_1.

Only avoiding covers can contribute negative surplus in the degree>=2 sector. Such a cover has V as a star center with marked leaves. Retain one leaf, choosing m if present and otherwise a deterministic leaf; remove every other V leaf and replace each by its own marked portion. The resulting minimal cover has V degree one and a nonempty selected-mark set S not containing m. It has no other selected marks since the original cover avoided all marks. The mapping is injective: given the resulting cover, all selected marked portions must be replaced with their respective V edges to recover the original. Its original weight divided by the new weight is the product over S of v_i/a_i, at most rho=max_{i!=m} v_i/a_i when rho<=1. Thus the total weight of avoiding degree>=2 covers is <=rho W_1. Raw conflicts do not interfere with removing leaves or adding marked singletons.

Every avoiding cover contributes loss at most its own weight since t<=1. Hence

    P >= (5/1029)W_1 -(lambda-1)rho W_1 >= 0

by (N), because lambda-1=2043/1029. The conclusion also holds when W_1=0, by the same weight bound. This proves an exact neighborhood of singleton support, not merely the boundary with zero incidences.

The verifier uses the weaker sum condition to avoid division instability; on a simplex every nonnegative linear ratio is bounded by the maximum of its vertex ratios (a vertex with numerator=denominator=0 contributes zero, positive numerator with zero denominator gives infinity). Ratios are rounded upward on scale 2^20. A ratio cap far above the tested threshold is harmless: at a passing node every retained off-dominant ratio is <=5/2048, so none of those ratios could have been capped. The dominant index is selected by omitting the largest capped ratio.

## 3. Complete continuous certificate

Use the conservative nonfrozen bound and cubic frozen reserves from [the preceding theorem](internal-u2-two-support-agent3.md), now on the saturated-column pure-active-row domains. A has all row caps full; B has t=1 with one possible slack marked row, whose R is free. On both domains sum u=sum v=1. Rows 0 and 1 are interchangeable, so the possible slack choices for B are 0,2,3.

The [integral domain generator](../sims/full_union3_domains_agent3.py) uses the same integral transportation vertex proof and exact pulling triangulation as the two-support theorem, except that both cross-column assignments are mandatory. All four polytope types have affine dimension seven. Their simplex counts are 7 (A), 2 (B slack 0), 3 (B slack 2), 7 (B slack 3), total 19.

The [exact verifier](../sims/full_union3_cert_agent3.cpp) is the degree-five integer coefficient and dyadic midpoint certificate from the two-support theorem, with the additional near-singleton exclusion from section 2. It also checks the ordinary restoration charge inequalities, small/large-mark and small-total exclusions. Every accepted simplex is covered by rigorous analytic inequalities or a nonnegative integer-coefficient lower polynomial. No floating-point positivity test occurs. Optimized and UBSan runs agree:

| Case interval | Simplices | Nodes | Maximum depth |
|---|---:|---:|---:|
| [0,5) | 5 | 2,159 | 14 |
| [5,9) | 4 | 4,200 | 18 |
| [9,14) | 5 | 5,187 | 21 |
| [14,19) | 5 | 1,011 | 14 |
| Total | 19 | 12,557 | 21 |

Reproduce from the problem directory:

    python3 sims/full_union3_domains_agent3.py > /tmp/full_union3.txt
    g++ -std=c++17 -O3 sims/full_union3_cert_agent3.cpp -o /tmp/full_union3
    /tmp/full_union3 < /tmp/full_union3.txt

The source blobs match the locally executed versions. The proof uses the prior three-mark theorem and exact saturation/compensation lemmas as stated, and concludes the full-column union-at-most-three class. The [exact slack-endpoint and pure-row theorem](internal-u2-slack-endpoints-agent3.md) forces positive incidences of the slack column to lie on saturated raw-free rows and solves v_2<=87 a_2/256 analytically. The [complete union-three theorem](internal-u2-union3-complete-agent3.md) now covers both slack orientations as well (611 exact simplices / 1,752,621 nodes), so the present full-column result is subsumed. Only positive internal edges and support union four remain. No original verified-problem count increment; independent review and scoped priority remain pending.
