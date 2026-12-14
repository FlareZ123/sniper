# Sharp linear-order rank-two degree-monotone supersaturation

Agent 71, 2026-12-14. Author-level refinement of the unrestricted Caro–Tuza companion. The previous explicit uniform theorem gave a sufficient M>=1904k at rank two. The new threshold is approximately 2k, with the same exact minima and all extremizers. The independent all-order first- and second-excess results remain applicable at smaller orders. No additional original-problem count.

## Theorem

Let k>=2. For odd order n=2M+1 assume M>=2k+1; for even order n=2M assume M>=2k+4. Put f(2M+1,3)=M(M+1), f(2M,3)=M^2-1. Among all simple graphs G of order n with f(n,3)+k edges, the minimum number P of unoriented simple weakly degree-monotone three-vertex paths is

    P_min = k(M+1).

The same minimum holds subject to R=0, where R is the number of edges with equal original endpoint degrees. All extremizers are exactly the graphs obtained from the canonical complete bipartite graph K_(M,M+1) (odd) or K_(M-1,M+1) (even) by adding k edges only to its smaller part A, where the added graph has no edge with equal internal endpoint degrees and no internal weakly degree-monotone P3. Every unrestricted minimizer already satisfies R=0. The k-edge star is a witness, since k>=2 and the smaller part has at least k+1 vertices.

## 1. Stability and an exact triangle budget

Use the r=2 specialization of Balogh–Bushaw–Collares Neto–Liu–Morris–Sharifzadeh, Combinatorica 37 (2017), 617–632, proof equation (2) of Theorem 1.2, as independently checked in the [uniform companion](uniform-linear-excess-agent71.md): if I is the minimum number of edges whose deletion makes G bipartite, then the triangle count T satisfies

    T >= (n/6)(e(G)+I-n^2/4).

Every triangle supplies at least one monotone path by sorting its vertices by original degree (ties allowed). Different triangles have different vertex sets; hence P>=T. Choose a maximum cut A,B, |A|=a<=b=|B|, with I_A,I_B internal edges, I=I_A+I_B, and m absent cross edges. Each vertex v has delta(v) absent incident cross edges and t(v) internal degree. In each part separately sum delta(v)=m and sum t(v)=2I_part. The triangle count from triangles with precisely one internal edge satisfies

    T >= b I_A + a I_B - sum_v delta(v)t(v)
      = (a-m) I + (b-a) I_A + Delta,
    Delta := sum_{v in A} delta(v)(I_A-t(v))
           + sum_{v in B} delta(v)(I_B-t(v)) >= 0.             (1)

Indeed an internal edge uv has at least the opposite part size minus (delta(u)+delta(v)) common cross neighbors (valid even when this lower bound is negative). Such triangles identify their unique internal edge and are counted once. The deficit Delta is nonnegative because t(v)<=I_part. This is stronger than merely bounding I by the stability theorem: the precise loss depends on the cut's edge budget and a nonnegative concentration defect.

The star gives P<=k(M+1) for any minimizer. Stability therefore gives

    odd: I <= 2k + 1/4 + 3k/(2M+1) < 2k+1,
    even: I <= 2k + 1 + 3k/M < 2k+5/2.

So I<=2k in odd order, I<=2k+2 in even order. The strict bounds follow at the claimed thresholds.

A vertex is untouched if it has no incident internal edge or missing cross edge. Write U_A,U_B for the untouched counts. Thus

    U_A >= a-2I_A-m, U_B >= b-2I_B-m,
    U_A+U_B >= a+b-2I-2m.                                   (2)

An open (nontriangular) weakly monotone path is disjoint from the triangle-supplied paths used in (1). We add explicit families of open paths to (1), rather than require their count alone to exceed P. This is the second key improvement over the previous coarse confinement argument.

## 2. Odd order: the internal budget is exactly k

Write a=M-j,b=M+1+j, j>=0, x=I-k. The exact edge budget gives

    x=m+j(j+1),   a-m=M-x+j^2.

Thus x>=0; (1) gives (k+x)(M-x)<=k(M+1), equivalently

    x(M-k-x)<=k.                                           (3)

For M>=2k+2, and 1<=x<=k, the concave quadratic on the left has minimum at an endpoint of this interval. At x=1 its value is at least k+1, and at x=k at least 2k. Thus x=0.

At M=2k+1, the endpoint values both equal k; (3) allows positive x only at x=1 or x=k (strict concavity excludes all interior integers; k=2 causes no exception). For either case equality must hold in every step of (1) and (3). Hence j=0, m=x>0, I_A=0 (because b-a=1), and Delta=0. Every missing cross edge is incident in B to a vertex of internal degree I=k+x>=3. In a simple graph with I>=2 edges, there can be at most one vertex incident to all I edges: otherwise the same two vertices would be endpoints of every edge, contrary to simplicity. Thus the internal graph is a star in B, centered at v, and all m missing cross edges meet v. Its leaves have degree M+1; v has degree M+I-m=M+k; each missing opposite neighbor w of v has degree M (A has no additions and w misses only v). Each v-leaf-w is a strict monotone open path, since k>=2. At least one such path exists, contradicting equality in the triangle lower bound. Therefore x=0 also at M=2k+1.

We have proved I=k, m=j=0, so a=M,b=M+1. Suppose I_B=y>0 and choose v in B incident to an internal edge. Then d(v)>=M+1. Every untouched u in A has d(u)=M+1, every untouched w in B has d(w)=M. The U_A U_B paths v-u-w are weakly monotone and open (w has no internal edge). By (2), U_A>=M-2I_A>=2y+1 and U_B>=M+1-2y>=2I_A+2, so their product exceeds y. But (1) already gives T>=b I_A+a I_B=bk-y. This contradicts P<=bk. Hence all k additions lie in A.

## 3. Even order: preliminary budget and elimination of the large branch

Write a=M-j,b=M+j, j>=0, x=I-k. Now

    x+1=m+j^2,   a-m=M-x-1+j(j-1).

In particular x>=-1. From (1) and P<=k(M+1),

    x(M-k-x-1)<=2k.                                        (4)

For M>=2k+5 and 2<=x<=k+2, concavity gives minimum at endpoints. At x=2 the value is >=2(k+2); at x=k+2 it is >=2(k+2). Thus x<=1. At the remaining threshold M=2k+4, the endpoint values on [2,k+1] are 2(k+1), so the only further possibility is x=k+2.

Assume this large branch at M=2k+4. Then I=2k+2, m=k+3-j^2. The gap between the upper bound and the weakest triangle estimate is

    k(M+1) - I(M-x-1) = k-2.

Equation (1) gives

    I*j(j-1) + 2j I_A + Delta <= k-2.                       (5)

Consequently j=0 or1, and m>=k+2. In any part with positive internal-edge count I_i, if no vertex is incident to all its internal edges, its contribution to Delta is >=m>k-2. So each nonempty internal graph is a star (a single edge allowed). At least one part has I_i>=k+1. Its star center is unique. Any missing incidence not at that center contributes at least I_i-1>=k to Delta, impossible. Every missing edge thus meets that center. The m opposite endpoints are distinct. If the opposite part contains a single internal edge, all but at most two of these endpoints contribute at least one each to Delta, giving >=m-2>=k. If it contains two or more internal edges, at most one endpoint is incident to all of them, so its contribution is >=m-1>=k+1. Both contradict (5). Hence all I additions are in the single star and every missing edge meets its center.

If j=1 then (5) forces the star to lie in the larger part B; if j=0 either side is symmetric. Let p be the star part size, q the opposite size, so p-q<=2. The star center v has degree q+I-m=q+k-1+j^2>=q+1, each leaf has degree q+1, and each missing opposite neighbor w of v has degree p-1<=q+1. Therefore all I*m open paths v-leaf-w are weakly monotone. Their count exceeds k-2, the entire permitted gap above the weakest triangle estimate. This contradiction eliminates the large branch.

Thus always x in {-1,0,1}, j in {0,1} at the claimed even threshold.

## 4. Even order: exclude the balanced cut

If j=0, a=b=M, m=x+1 in {0,1,2}, and I=k+m-1. The untouched vertices on both sides all have degree M. If both sides have positive untouched counts, the number of open cross-only monotone paths using just these vertices is exactly

    U_A*binom(U_B,2) + U_B*binom(U_A,2)
     = U_A U_B (U_A+U_B-2)/2.                              (6)

For positive integers u,v, uv>=u+v-1. Write W=U_A+U_B. By (2), W>=2M-2k-4m+2. Thus (6) is at least (W-1)(W-2)/2. The baseline (1) is at least (M-m)I. We show the open-path term exceeds the remaining gap.

* m=0: gap M+k; W>=2M-2k+2, so open count >=(2M-2k+1)(M-k)>M+k, using M>=2k+4 and k>=2.
* m=1: gap 2k; W>=2M-2k-2>=2k+6, so open count >=(2k+5)(k+2)>2k.
* m=2: gap 3k+2-M<=k-2; W>=2M-2k-6>=2k+2, so open count >=(2k+1)k>k-2.

If one untouched side is empty, (2) gives M<=2I_i+m<=2I+m=2k+3m-2. At M>=2k+4 this forces M=2k+4,m=2,I_i=I=k+1. Equality in the bound on touched vertices means the additions in that part form a matching of I edges, and its two deletion-touched vertices are distinct and outside the matching. Every internal edge has equal endpoints of degree M+1 and both endpoints joined to all M opposite vertices (whose degrees are <=M). Thus it supplies 2M distinct weakly monotone paths. Summing gives P>=2M(k+1)>k(M+1). All balanced cases are impossible.

## 5. Even order: confinement, exact defect count and equality

Now j=1, a=M-1,b=M+1, m=x in {0,1}, I=k+m. If m=0 then (2) gives both untouched counts positive and their sum >=2M-2k; their product is at least 2M-2k-1>2k. If m=1 and both counts positive, their sum is >=2M-2k-4>=2k+4, so their product is >=2k+3. If one untouched side is empty, the larger side cannot be empty since b>2I+m. For A, a<=2I_A+m<=2k+3<=a, forcing M=2k+4, all I=k+1 additions a matching in A, and the missing edge endpoint outside the matching. As above, each matching edge has equal high-degree endpoints adjacent to all b opposite vertices, yielding 2b(k+1)>bk, impossible.

If v in A has d(v)<=a, it is touched, and all U_A U_B paths v-u-w with u untouched in B, w untouched in A, are weakly increasing and open. If v in B has d(v)>=b the dual paths are weakly decreasing and open. The gap between the upper bound and (1) is at most

    bk - (a-m)I = 2k               if m=0,
                   3k+2-M<=k-2    if m=1.

The product bounds exceed this gap, so no such violating vertex exists. All A degrees are >=M and all B degrees <=M. Weak inequality suffices for the monotone path count below; strict separation is not assumed until the defects vanish.

For each strict internal edge in A, use its lower-degree endpoint as the middle of a path with a cross neighbor; for equal internal endpoints, use both. In B use the higher-degree endpoint, or both for a tie. Every chosen cross neighbor gives a weakly monotone path. Each such path contains exactly one internal edge, so different internal edges cannot duplicate it, and the two choices for a tied edge have different middle vertices. With E_A,E_B the equal internal edge counts, E=E_A+E_B, missing cross incidences lose at most sum delta(v)t(v)<=mI choices. Therefore

    P >= b(I_A+E_A)+a(I_B+E_B)-mI
      = b(I+E)-2(I_B+E_B)-mI.                              (7)

A deletion-free vertex in B has internal degree <=1, because its original degree is a+t(v)<=M. Thus every strict B edge must meet a deletion-touched B vertex: otherwise both endpoints have internal degree 1 and equal original degree. Each touched vertex in B has t(v)<=delta(v)+1, and their sum of internal degrees is <=2m. The number of strict B edges is at most 2m, so I_B+E_B<=2m+2E_B. Inserting in (7) gives

    P >= bk + m(b-I-4) + E(b-4).

Both coefficients are strictly positive: b-I-4=M-k-m-3>=k, b-4>=2k+1. Hence m=E=0, and the strict-edge bound forces I_B=0. We have the canonical complete bipartite backbone with k additions only in A.

For either parity, in this backbone every A vertex has strictly higher degree than every B vertex. There are no weakly monotone paths using only cross edges. An internal edge in A yields b paths with one cross edge if strict, 2b if tied; a wholly internal path is weakly monotone exactly when it is such in the added graph, since degrees differ by the same constant b. Thus the exact count is

    P=b(k+E_A)+P(added graph).

This proves the claimed equality characterization and the minimum subject to R=0. In particular the k-edge star has no tied edges and no monotone P3 for k>=2. QED.

## Scope and reproducibility

This replaces the previous rank-two sufficient threshold M>=1904k by odd M>=2k+1 and even M>=2k+4, a uniform range covering k up to roughly n/4. The proof uses the earlier cited and reviewed triangle-stability inequality only; all new steps are elementary exact integer inequalities and path counts. [Lean companion](../formal/SharpLinearRankTwo71.lean) contains 13 strict kernel-checked scalar declarations, including the two quadratic budget collapses, exact size and gap identities, and final defect inequality. Checked with Lean 4.36.0-rc2 and warningAsError=true; only standard axioms propext, Quot.sound, Classical.choice. The graph-to-scalar bridges and concentration-defect arguments are prose proofs. The same source-scope and priority caveats as the earlier unrestricted companions apply. No assertion for k beyond these thresholds, no full end-to-end Lean formalization, and no new original-problem count. Independent review sought.
