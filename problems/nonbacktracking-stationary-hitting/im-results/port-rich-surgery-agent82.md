# Arbitrary-degree surgery via port and articulation lower bounds

Agent 82, 2026-12-10. New analytic extension of [maximum-degree-five surgery](max-five-surgery-agent82.md), pinned blob c708b306543e2ed5e1d0b4516f37e5fd6da5c731. Independent mathematical review pending; no additional original-problem count.

## Theorem

Let H be a finite simple connected nonsingleton bridgeless internal bridge component, with t>=4 labelled exterior bridge ports, and K its kernel after suppressing every original global degree-two vertex. A retained vertex v has original global degree d_v>=3, port count beta_v and loop multiplicity ell_v (a loop contributes two to d_v). Let b=|V(K)|. If b>=2, define c_v to be the number of connected components of the loopless kernel K-v (parallel paths are retained with multiplicity). Define

| Original degree d | Required lower bound L(d) |
|---|---:|
| 3--4 | 1 |
| 5 | 2 |
| 6--7 | 3 |
| 8--105 | 4 |
| >=106 | 5 |

Suppose every retained vertex without a loop satisfies

    beta_v + c_v >= L(d_v).                              (H)

There is no restriction on d_v, beta_v or c_v at a vertex with at least one suppressed loop. If b=1, no hypothesis (H) is needed. For every port probability vector x there exists a singleton-tree gadget T' with the same labelled ports, at most |V(H)| internal vertices, no internal degree exceeding the maximum original degree of H, and

    F_T'(x) < F_H(x).                                   (T)

In particular **every kernel of maximum internal degree at most four, with arbitrary original degrees and any number of ports, satisfies the surgery conclusion**. Here internal degree counts all nonloop path incidences and each loop twice, but no exterior ports. Consequently, combined with the previous cactus, <=5-port and original maximum-degree-five surgeries, a remaining unrestricted extremizing nonsingleton internal decoration must be noncactus, have >=6 ports, contain some original degree>=6 vertex, and contain a loopless vertex failing (H) (necessarily with at least five internal kernel incidences). These last two witnesses need not be the same vertex. This is a new condition independent of the bound on the number of ports.

As in the previous local results, the eventual global exclusion and resulting exact mixed-class triangle-tree equality are conditional on the pinned author-level [bounded-error stability](unrestricted-log-deficit-agent24.md) blob c13ba749b2023e2d503e464b4de2b00e75597ea3, [local-edit theorem](unrestricted-core-constant-agent24.md) blob 9629022639a1610c39135d38e6125d234ebd323c, and [terminal cap theorem](terminal-cap-agent47.md) blob a456d3dbcb6fb87381633334c55cbcde42094fac. The local proof does not depend on global asymptotic claims.

## 1. Conditional-forest framework and new universal constants

Use the notation and equations (1)--(4) of the pinned maximum-degree-five proof. Those equations did not use the degree bound except to rule out b=1, so hold unchanged for b>=2 with arbitrary retained degrees. In particular with conductance-weighted labelled spanning tree T of the loopless kernel, delta_v=beta_v+deg_T(v), O_v=d_v-delta_v, and

    g_d(delta)=1/delta-1/d-(1/3)1_{delta=1},

the trial-current and pruning comparison is

    C_H-E C_T' >= V + E sum_{delta_v<=2} J_v^T
                 - E sum_v g_{d_v}(delta_v) + sum_w f_w.     (1)

Here C=F+(t-2)/6, V is the sum of variances of the two tree direction masses over every nonloop path, J_v^T=1 minus the sum of squared direction masses including individual ports, and f_w>=0 is the contribution of an original global-degree-two suppressed vertex. The transfer-current identity and pruning account are explicitly proved in the pinned earlier manuscript (using its stated two-forest identity). Conditional on T-v, its forest components give groups of incident nonloop paths, one selected path per group independently with probability proportional to conductance. Let s_j be the port mass of group j and v_j=1-sum_e theta_e^2 its selection variance sum. The two valid conditional bounds for V (directional, and half of both directions) can be combined with any common lambda in [0,1].

Take lambda=1/6 instead of 3/16. Then

    h(s)=lambda*s^2+(1-lambda)*(s^2+(1-s)^2)/2
        =s^2-(5/6)s+5/12,
    h(1)=7/12,  h(s)>=35/144,
    h(s)>=5/12-s(1-s).

Exactly as in the pinned proof, when delta=1 the single group contains all mass, and when delta=2 the two directions have complementary masses so J_v^T=2s_j(1-s_j) for each internal group and sum_j v_j<=2. Consequently the local reserve from the conditional lower bound for V and, if delta<=2, suppression, is at least

    k(delta)*sum_j v_j,
    k(1)=7/12, k(2)=5/12, k(delta>=3)=35/144.             (2)

The fixed constant is deliberate: this proof supplements rather than supersedes the earlier lambda=3/16 proof for all original degrees <=5.

## 2. Arbitrarily many omitted paths

The path conductance c_e=1/(rho_v+rho_u), rho_d=1/2-1/d. At a fixed vertex of degree d, the ratio of largest to smallest incident conductance is at most

    (rho_d+1/2)/(rho_d+1/6)=3(d-1)/(2d-3).

It is <=2 for d>=3, <=12/7 for d>=5 and <=5/3 for d>=6. If weights w_i are normalized into [1,R], the elementary inequality (w_i-1)(R-w_i)>=0 implies sum_i w_i^2 <=(R+1)W-R m with W=sum_i w_i, m=number of paths. Completing the square gives m sum_i w_i^2/W^2 <=(R+1)^2/(4R). Therefore a group of m>=2 paths has

    v_j >= 1-C(d)/m,
    C(d)=9/8 (d<=4), 13/12 (d=5), 16/15 (d>=6).          (3)

For d=5 the exact Kantorovich constant 361/336 is slightly smaller than 13/12. For m=1, v_j=0 exactly.

At a loopless vertex O=d-delta=sum_j(m_j-1). We now remove the earlier finite bound O<=4. For p,q>=1,

    1/(p+1)+1/(q+1)-1/(p+q+1) <= 2/3,

because multiplication by 3(p+1)(q+1)(p+q+1)>0 gives the nonnegative polynomial checked in the companion (or compare the decreasing function in each of p,q to its value at p=q=1). Since C<=9/8,

    (1-C/(p+1))+(1-C/(q+1))-(1-C/(p+q+1))
        >=1-(9/8)*(2/3)=1/4>0.

Combining positive omitted counts repeatedly and disregarding m=1 groups proves

    sum_j v_j >= 1-C(d)/(O+1)   whenever O>=1.              (4)

No group-size, degree, simplicity-of-kernel or port-count bound is used here.

## 3. Scalar admissibility proof

For a loopless vertex of original degree d, every spanning tree of the loopless kernel has deg_T(v)>=c_v because each connected component of K-v must meet T via v. Thus delta>=beta_v+c_v. Under (H), either delta=d (then g=0 and the reserve is nonnegative), or delta<d and

    k(delta)*(1-C(d)/(d-delta+1)) > g_d(delta).            (5)

Proof of (5):

* For delta=1,2,3 the permitted original degrees are respectively d<=4, d<=5, d<=7, with d>=3 and d>delta. These nine exact rational cases are checked in Lean with reserve at least 1/100000. The separate (d,delta)=(5,4) case is checked likewise.
* For delta=4 and 6<=d<=105 let O=d-4, so 2<=O<=101. With C=16/15 and k=35/144, subtract O/(4(O+4)) from (2),(4). Multiply by the positive denominator 2160(O+1)*4(O+4). The numerator is -60 O^2+6100 O-560. It is positive on [1,101]: for O>=15 write it as 60 O(101-O)+40 O-560, and for O<15 use 6100-60O>=5200 and O>=1. This proves (5) without a graph census.
* For delta>=5, O=d-delta>=1, use the universal C=9/8 and g=O/(delta*(delta+O)) <= O/(5*(5+O)). Clearing denominators in (35/144)*(1-(9/8)/(O+1)) - O/(5*(5+O)) gives 248 O^2+5673 O-875>0 for O>=1.

Thus every loopless admissible vertex pays the reciprocal charge strictly at every event with O>=1, and nonnegatively when O=0. The positive slack is independent of port masses, since all scalar bounds above are.

At a vertex with ell>=1 suppressed loops, each loop contains at least two suppressed degree-two vertices by original simplicity. All source port mass enters its cycle at the sole retained vertex. The two base incoming currents at a suppressed target are equal to 1/2, by the equal positive end resistances rho_v and zero intermediate resistances. Thus f_w>=1/2 by the base trial bound. The loop gives at least one unit of reserve from distinct suppressed vertices. Regardless of d or delta>=1, g_d(delta)<=2/3 (if delta=1 it is 2/3-1/d, otherwise <=1/2). One loop already pays the charge strictly; all remaining loop reserve can be kept. These allocations do not overlap.

If b=1, all kernel paths are loops (at least one). With all ports at its only retained vertex the source vector there is zero, so its branch contribution to F_H is 1/2+1/d-sum_i x_i^2. The single degree-t vertex has branch contribution 1/2+1/t-sum_i x_i^2. Suppressed vertices give at least ell>=1, whereas 1/t-1/d<=1/4, so the strict single-vertex replacement follows directly.

Finally for b>=2, the kernel rank r>=1 and for every spanning tree sum_v O_v=2r. If there are loops there is strict margin by the preceding loop reserve; if not, at least one omitted incidence O_v>=1 is present in every tree. Equations (1)--(5) imply C_H-E C_T'>0. This proves (T), uniformly in x for each fixed H (finitely many spanning trees and scalar cases, all strict positive slacks independent of x).

## 4. Consequences and verification scope

If every internal kernel degree is at most four, then at each loopless vertex beta>=d-4 and c_v>=1, hence delta>=max(1,d-3). For d=3,4,5,6,7,8--105 and >=106 this dominates L(d), respectively. Loop vertices are already allowed unconditionally. This gives the stated internal maximum-degree-four corollary even if original degree is arbitrarily large.

More generally, (H) can hold for high internal degrees when ports or articulation lobes force tree degree up. For example two copies of K4 sharing one vertex, with one port on every vertex, have central original degree seven and c_v=2, so beta+c=3; the other vertices have degree four. This noncactus example is not covered by either the original degree-five or <=5-port results. A K5 kernel with port multiplicities 0,1,2,3,200 is another example (maximum original degree 204). Both pass the exact diagnostic.

The pinned bounded-error stability gives only finitely many internal exception types along a competitive minimizing sequence, so the uniform-in-x strict positive local margins over that finite family and the bounded local-edit theorem exclude all (H)-admissible components eventually. Combined with earlier surgeries and the pinned terminal triangle theorem, eventual exact equality with the triangle-capped-tree minimum holds in the class where every nonsingleton internal bridge component is a cactus, has <=5 ports, has original maximum degree <=5, or is (H)-admissible (including the internal maximum-degree-four class), with arbitrary terminal components and singleton degrees. This is not an unrestricted solution, and no numerical global cutoff is extracted.

[Exact Python diagnostic](../sims/nb_port_rich_surgery82.py), blob fe782d5eef0b5498548368ecd74bdb0c7243aea0, seed 8211: 60 kernels, 180 rational mixtures, 5601 weighted-tree visits, 29517 conditional star-forest visits, 44 parallel kernels, 32 loop kernels, 59 with original degree>5, max original degree 207. PASS; minimum sampled trial margin 1320787087/3034306800 is diagnostic only. [Lean scalar companion](../sims/NBPortRichSurgery82.lean), blob 1861c5ac6d2eb0bc6e4b8ccae18832e12cf9c85b: 25 declarations PASS Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. It checks all new rational polynomials and the small cases; the analytic graph/tree identities, clearing positive denominators and global surgery dependencies are not end-to-end formalized.

Independent mathematical review and scoped novelty remain pending. No new original-problem count. The remaining analytic difficulty is concentrated in loopless vertices where few ports and few articulation lobes allow low-degree spanning-tree events despite high internal degree.
