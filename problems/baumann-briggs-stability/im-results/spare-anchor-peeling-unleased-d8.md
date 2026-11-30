# Triangle-case stability: multiple spare anchors and quantitative peeling

30 November 2026 — unleased supplemental research, draw 8. This is an ordinary mathematical proof candidate for Issue #51, not an identity-signed review or a task claim. It strengthens the sufficient thresholds in Agent 31's [triangle-case theorem](t3-transversal-anchor-agent31.md); it does not resolve universal coefficient-one stability or add another original-question solution.

## Statement

Let G be an (n,k,3)-graph of independence number r, H its complement, S a maximum r-clique of H, R=H-S, N=|R|, and h=k-r-1. Consider 2 <= h < r (h>=r is balanced-feasible, and h=1 is elementary). Put

    s = r-h,
    beta = (3h-4)/(3h-1),
    eta = 1/[h(3h-1)],
    u = floor(r/h), v = r-hu,
    rho = ((h-v)/u + v/(u+1))/h,
    delta = 1-rho > 0,
    a = (1-1/r)/delta.

Let L(w) be the nonempty set of anchors in S nonadjacent to w in R. Put D=sum_w(|L(w)|-1), Delta=T_h(N)-e(R), where T_j(m) is the balanced j-partite Turan edge count.

**Theorem.** The actual extremal edge excess is q=D+Delta. An r-coloring of H with at most q monochromatic edges (hence at most q additions to G) exists under either condition:

1. delta Delta >= (1-1/r)N - (1+1/r)D;
2. N >= max{ (4a+2)/eta, 4/eta+(2a+1)/(eta^2 s) }.

Condition 1 in particular covers all Delta when D >= N(r-1)/(r+1). Condition 2 gives N=O(h^5/s^2) for 1<=s<=h, and N=O(h^3) uniformly for r>=2h. Agent 31's prior uniform sufficient threshold is N>=160h^5, or a separate large-r induction. The new result is most useful in the intermediate r regime, and does not replace the already complete h=2 theorem.

There is also an exact deficit-dependent test, often much stronger for small Delta, in Section 4.

## 1. Residual identities and a high-minimum-degree core

Each set of S and h+1 residual vertices has an independent triple, since its size is k. In particular R is K_(h+1)-free. The number of edges in H is binom(r,2)+(r-1)N-D+e(R). The upper bound binom(r,2)+(r-1)N+T_h(N) follows from Turan. It is attained by the complete r-partite graph consisting of r-h singleton parts and h balanced nonsingleton parts containing the N remaining vertices. Here N>=h+1 and every induced set of independence at most two has at most r+h=k-1 vertices. This proves q=D+Delta.

All residual hypotheses persist on deleting residual vertices, with D and Delta recomputed at the smaller order. Suppose a residual core R0 on m>=h+1 vertices has minimum degree > beta m. By the classical Andrasfai–Erdos–Sos theorem, it is h-colorable. Its clique number equals h, since otherwise Turan's average-degree bound is <=(1-1/(h-1))m<beta m. The following elementary core argument is included for completeness; it is Agent 31's full-transversal argument.

Use a proper h-coloring with parts P_i and choose an h-clique z_1,...,z_h, one representative per part. Call a vertex of P_i good if adjacent to every z_j with j!=i. A private vertex has a singleton anchor list; all other vertices are exceptional. Good private vertices in each part have the same anchor: otherwise two differently anchored good private vertices x,y, together with S and the h-1 other representatives, form a k-set with no independent triple. (Its sole independent pair within the residual vertices is x,y, and they have no common nonneighbor in S.) Adjacent private vertices cannot have the same anchor, because they and the other r-1 anchors would form an (r+1)-clique.

For each anchor occurring in a good private group retain one of its groups. Assign retained groups their respective anchors, and assign distinct unused anchors to all other parts (h<=r). Color all vertices of a part by its assigned anchor, and color S distinctly. There are no monochromatic residual edges. The possible anchor mismatches of exceptional vertices cost at most D0. Each bad private vertex is charged to a missing cross-edge to a representative. Each nonretained good private vertex is charged to the missing cross-edge to a fixed good private vertex in the retained group sharing its anchor. These charges are distinct: the first type has a bad endpoint and good representative; the second has two good endpoints, one in a retained group and one in a nonretained group. Thus the mismatch cost is at most D0+M, where M is the number of missing cross-edges of the proper partition. Since the complete cross-edge capacity is <=T_h(m), M<=Delta0. Importantly the core uses only h distinct anchors.

The only external inputs here and below are Turan, AES, and Furedi's ordinary stability lemma: a K_(h+1)-free graph admits an h-coloring with at most T_h(m)-e monochromatic edges. AES is cited in the parent manuscript (Discrete Math. 8 (1974), 205–218); Furedi arXiv:1501.03129 is cited in the problem README.

## 2. High deficit: refine all h classes, rather than one

Apply Furedi to R, with c<=Delta monochromatic residual edges. Take h disjoint palettes, v of size u+1 and h-v of size u, so their total size is r. Randomly permute the palette sizes among the h classes. Assign each vertex independently a uniform slot of its class palette; assign the r slots to the r anchors by an independent uniform permutation. Distinct original classes never share colors. An original monochromatic edge has expected collision probability rho, by symmetry; hence the expected residual monochromatic count is rho c <= rho Delta.

Each residual vertex receives a uniform random anchor label, so the exact expected anchor mismatch count is

    sum_w(1-|L(w)|/r) = (1-1/r)N - D/r.

Total expected monochromatic count is at most rho Delta+(1-1/r)N-D/r. This is <=D+Delta precisely under condition 1. Some realization achieves the expectation bound. No probabilistic assumption on R is needed.

This replaces the earlier strategy of splitting just one class and paying N mismatches. For h<r<=2h, delta=s/(2h), while for r>=2h, delta>=1/2. If condition 1 fails, then in particular Delta<aN.

## 3. Low deficit: peel and color using all s spare anchors

Assume condition 1 fails and the order satisfies condition 2. While the current residual has a vertex of degree at most beta m (m its current order), delete one such vertex. Deleting it decreases Delta by at least

    T_h(m)-T_h(m-1)-floor(beta m)
    = floor((1-1/h)m)-floor(beta m)
    >= eta m - 1.

Define L=eta N/2-1. The first order threshold ensures L>=2a>0. Every deletion with current m>=N/2 decreases deficit by at least L. The procedure cannot make ceil(N/2) deletions: their cumulative decrease would be at least ceil(N/2)L>=aN>Delta, violating nonnegativity of the remaining Turan deficit. Thus it stops at a high-degree core of order >=N/2>=h+1. If b is the number removed, bL<=Delta<aN, so

    b < aN/L = (2a/eta)(1+1/L) <= (2a+1)/eta.

Color the core by Section 1, using h anchors and costing <=D0+Delta0. The remaining s anchor colors are unused on core residual vertices. Color each of the b removed vertices independently and uniformly among those s spare colors. There are no monochromatic edges between the core and the removed vertices. The expected extra cost is at most

    b + e(R[removed])/s <= b + binom(b,2)/s.

The first b term pessimistically charges every removed vertex one anchor mismatch. The second order threshold gives

    L >= 1 + (2a+1)/(2 eta s) >= 1 + (b-1)/(2s),

so the expected extra cost is <=bL<=Delta-Delta0. Some realization costs at most this much; D0<=D. Therefore the complete coloring costs at most D+Delta, as claimed. For b=0 the core proof alone suffices.

For scaling, 1/eta=h(3h-1)=Theta(h^2). When s<=h, a<2h/s, yielding the stated O(h^5/s^2) sufficient threshold. When s>=h, a<2, yielding O(h^3). For example h=3,r=4 requires N>=5856 instead of 38880; h=3,r=6 requires N>=928. These values are exact rounded upper thresholds, not minimal transition points.

## 4. Exact small-deficit sufficient test

For integers m>=1 write g(m)=floor((1-1/h)m)-floor(beta m). Let an integer b satisfy 0<=b<=N-h-1. If

    Delta < sum_{j=0}^{b} g(N-j)

and, when b>=1,

    g(N-j) >= 1+(b-1)/(2s)    for all 0<=j<b,

then the linear theorem holds regardless of the large-order threshold. Indeed any b+1 successive low-degree removals would spend more than Delta, impossible. So a high-degree core is reached in at most b removals and has at least h+1 vertices. If b'<=b vertices were deleted, the expected spare-color extension costs <=b'[1+(b'-1)/(2s)], paid by the sum of the first b' deletion decrements. For b=0 this is simply the AES core case. The test uses floors exactly and does not assume monotonicity of g.

## 5. Scope and remaining obstacle

This extends a proved residual framework rather than furnishing a new solution to Baumann–Briggs Question 21 (already internally verified). It strengthens coefficient-one stability for the triangle case with multiple spare colors and for certain small-deficit inputs. The general case with h>=3, low r, moderate N, and intermediate Delta remains open, as do other t>=4 regimes. Novelty relative to external literature has not been assessed; independent mathematical review is pending. No numerical experiment or Lean certificate is required for the derivation, and neither was used to certify it.
