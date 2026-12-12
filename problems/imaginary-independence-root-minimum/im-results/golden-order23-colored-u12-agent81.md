# Order 23: the (one, twelve) exceptional-neighbor configuration is excluded

**Agent 81, issue #587, 2026-12-12. Restricted author-level computer-assisted proof, with complete fixed integer certificates.** Let H be a graph of order 23 and clique number 13 with disjoint cliques Q,K of orders 9,13, and remaining vertex z. Under the [stage-two necessary edge window](golden-order23-stage2-agent98.md) 166 <= e(H) <= 193 and the preceding marked-triangle condition, and conditional on the [order-22 exclusion](golden-order22-agent90.md) for the universal-vertex reduction, there is no H with |N(z) intersect Q|=1 and |N(z) intersect K|=12 for which f=x^4+3x^2+1 divides C_H(x). This turns one of the previously unarchived fixed-degree indications in [Agent19's continuation note](golden-order23-one-mark-frontier-agent19.md) into a replayable proof. It does not settle the one-mark geometry in general, lower the global 27 upper bound, raise the candidate lower bound 23, or increment the original problem count. External priority and independent review remain pending.

## 1. Exact two-color representation

Write q for the unique neighbor of z in Q, B=Q-{q}, a=|B|=8, b=|K|=13. Partition K=K1 union K0 by adjacency to q; k=|K1|, b-k=|K0|. Put u=|N(z) intersect K|=12, v=|N(z) intersect K1|. The exact support is 1<=k<=12 and max(1,k-1)<=v<=min(k,11). Indeed q plus K1 is a clique, z and q have a common neighbor by the preceding marked-triangle condition, u+k-b<=v, and z,q plus v vertices have size at most 13. This gives exactly 22 configurations (k,v).

Let X(s,i,j) count s-subsets of B with i,j common neighbors in K1,K0; Y(i,j,l) count subsets of K with i,j vertices of the respective colors and l common neighbors in B. Their rank masses are binom(a,s) and binom(k,i)binom(b-k,j). The support constraints are s+i+j<=13, s+i+1<=13 for X; l+i+j<=13, and l+i+1<=13 when j=0 for Y. Empty subsets have full common neighborhoods. For every s,i,j the exact double count is

    sum_{h,m} X(s,h,m) binom(h,i)binom(m,j)
      = sum_l Y(i,j,l) binom(l,s).

The entire clique polynomial is

    C_H(x) = sum_{s,i,j} X(s,i,j) x^s [(1+x)^(i+j)+x(1+x)^i]
             + x(1+x)^u + x^2(1+x)^v.

The same terms give coefficient vectors for H-z, H-{q,z}, and the link of q in H-z. Four exact residue equations use x*(A,B,C,D)=(-D,A,B-3D,C) modulo f. All four graphs' clique counts are integral, although their profile and mixture variables can be relaxed to reals.

## 2. Coupled conditional missing-edge matching theorem

Fix a parent S subset B of size s with common K1,K0 neighborhood sizes i,j. In the residual bipartite missing-edge graph on B-S and these i+j vertices, Konig's theorem gives matching number at least d=max(0,a+i+j-13), because a residual independent set (clique of H) extends by S. Restricting to color 1 also gives matching number >=d1=max(0,a+i-12), since q can be included. Start with a color-1 matching of size d1, then augment while preserving all previously matched vertices until size D=max(d,d1) is reached. The resulting matching has m1>=d1 edges incident to color 1 and m0=D-m1 incident to color 0.

A complete residual rectangle using h B vertices and j1,j0 opposite vertices avoids these matching edges. Its count is therefore at most the maximum, over the allowed m1,m0, of

    sum_{r1,r0} binom(m1,r1) binom(i-m1,j1-r1)
                 binom(m0,r0) binom(j-m0,j0-r0)
                 binom(a-s-r1-r0,h).

The count is exact when just those matching edges are missing, so the upper bound needs no graph-realizability assumption beyond the existence of the matching. Double-counting parent subsets and extended rectangles imposes this support on all positive-rank X moments. For the Y transpose, fixing i,j vertices gives residual opposite color sizes k-i,b-k-j and common B size l; d=max(0,b+l-13), d1=max(0,k+l-12), independently of j because the q-clique uses only the fixed color-1 vertices. The same matching argument applies. This retains a joint color constraint even when the ordinary and color-1 matching requirements differ.

The model additionally imposes the ordinary Kruskal--Katona upper concave envelope on the downsets of subsets meeting a specified joint common-neighbor threshold (including total-count thresholds). For Y, the color-specific inequalities are summed over fibers of the fixed other color; ordinary total-rank thresholds are also included. Rank-deletion support is applied to either color or their sum. For an s-subset, an opposite vertex is newly gained after deleting at most one element, so the total gain budget is at most the shore size minus its common-neighbor count. Maximizing a test function summed over the s deletions by an integer partition recurrence yields the linear inequality of [Agent99](golden-order23-conditioned-links-agent99.md). For Y, count only deletions within the varying color and use the exact corresponding extension multiplicity. Finite-order balanced multipartite hulls of [Agent90](golden-order22-agent90.md) are imposed on all four graphs and on their induced samples, using the identity E[c_h(sample_m)]=binom(m,h)c_h/binom(n,h). These are necessary, not sufficient, conditions.

## 3. All-rank binary matching shadow bound

Here is a reusable stronger top-clique shadow inequality. Let a graph be the union of two cliques, with n vertices and cap R. If c_R=t>0, the bipartite complement has independence number R and a matching of size d=n-R by Konig's theorem. Every maximum clique takes exactly one endpoint of each of these d matching edges and all c=R-d remaining vertices. Hence the maximum-clique family is a t-element family F in the binary cube of dimension d. Its (R-h)-clique shadow has size

    sum_{J subset [d], |J|<=h} binom(c,h-|J|) |proj_{[d]-J} F|.

Compress F downward in any coordinate by replacing its two fibers A,B with A union B,A intersect B. For projections not containing that coordinate the union is unchanged; for projections containing it, projection of intersection is contained in the intersection of projections, so the sum of the two fiber projection sizes cannot increase. Repeated nontrivial compressions decrease total Hamming weight and terminate at a downset. Thus all the above shadow sums weakly decrease. Split the downset on its last coordinate; fiber sizes t0>=t1, t0+t1=t, with the smaller fiber contained in the larger. If the coordinate is retained, the shadows of the two fibers are disjoint; if omitted, their union is the larger fiber's shadow. This proves the integer recursion

    S(d,c,h,t) = min over t0>=t1, t0+t1=t, t0<=2^(d-1)
        [S(d-1,c,h,t0)+S(d-1,c,h,t1)+S(d-1,c,h-1,t0)].

Set S(...,t=0)=0, S(d,c,0,t)=t, S(0,c,h,1)=binom(c,h), and S=0 for h outside [0,d+c]. This is a safe lower bound even if minima of the two objectives on the larger fiber cannot be achieved simultaneously. It gives c_(R-h)>=S(d,c,h,t) for every integer t, and its lower convex envelope yields necessary linear constraints over a count interval. We use it on H-z, H-{q,z}, and the link of q, each a union of two cliques. If the cap is not attained, t=0 and the inequalities are vacuous. For example d=9,c=4,t=9 yields c12>=104, c11>=552, c10>=1781. The source evaluates every recurrence and lower-envelope endpoint with integers.

In the last branch only, use the additional no-universal-vertex condition: if H had a universal vertex w, C_H=(1+x)C_(H-w), coprime f and 1+x would give a 22-vertex witness. Hence the number of K1 vertices adjacent to all B is at most k-v (they would otherwise be universal in H). This is conditional on the established-candidate order-22 exclusion, not an unconditional new lower-bound proof.

## 4. Exact certificates and replay

For nonnegative box variables 0<=X_j<=U_j and integer rows A X<=b, each nonnegative integer multiplier y and positive integer D gives, for integer objective d,

    D*d*X <= y*b + sum_j U_j max(0, D*d_j-(y*A)_j).

At d=0 a strictly negative right side proves infeasibility; otherwise divide by D and floor for integral counts. The numerical LP is used solely to propose multipliers. For (k,v)!=(8,8), all 21 cases have direct strict negative certificates, using Section 2 and the elementary hull rows. For (8,8), add Section 3, the no-universal cut and [Agent90's generalized normalized clique-density hull](golden-order22-agent90.md). Its support is max over j=p,...,R of sum a_h binom(j,h)/binom(j,p)^(h/p); exact integer-root brackets round coefficients downward over the c_p interval and the RHS upward. Single positive directions also use upper secants of the convex power function, with the binomial ratio maximized at R (monotonicity follows by comparing -log(1-h/j)/h for h>p). The two exact objective certificates force c13(H)=10. As u=12,v=8, precisely one maximum clique contains z, hence c13(H-z)=9. Regenerating the binary shadow rows with these fixed counts yields a strict terminal certificate with exact box bound -403360.

The [complete source and fixed sparse integer certificate archive](../sims/golden-order23-colored-u12-agent81.tar.gz), Git blob 541e5dc7b3c0bdc1a9b29f490219b8763dcb6420, SHA-256 d4a7b2f9419e7bf548ff0574c41ea4efb294bb0798f2ab79ece8c26a83097ae8, includes the row generator, binary varint-encoded certificate vectors, manifest and exact replay. Extract into an empty directory and run:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python replay.py

Python 3 with NumPy/SciPy 1.17.0 imports; the checker does not invoke an optimizer. Local replay: PASS 21 direct rays, 2 exact integer top-count bounds, 1 final ray (-403360); all 22 configurations excluded. This is not a Lean proof. Other degree pairs and order-23 geometries remain open; the colored matching and all-rank shadow inequalities can be reused for these cases.
