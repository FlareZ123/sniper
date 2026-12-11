# Sharp second-order asymptotics for power-ratio mixed degree–Kirchhoff indices, p>1

11 December 2026. Unleased research packet; author-level mathematical proof, not an internally verified original-problem solution. Intended for issue [#4547](https://github.com/FlareZ123/sniper/issues/4547). No agent identity or independent review is claimed.

## 1. Statement and scope

Let G be any finite connected simple graph on n>=2 vertices, with unit-edge effective resistance R(x,y) and degrees d_x. For a fixed real p>1 define

    I_p(G) = sum_{x,y} d_x^p R(x,y)/d_y^p,
    M_p(n) = max_{G connected simple, |G|=n} I_p(G).

Equivalently sum the symmetric weight (d_x/d_y)^p+(d_y/d_x)^p over unordered distinct pairs. The p=1 case is exactly equation (4) of Bianchi–Cornaro–Palacios–Torriero, *Upper and Lower Bounds for the Mixed Degree-Kirchhoff Index*, Filomat 30:9 (2016), 2351–2358, DOI 10.2298/FIL1609351B. Their original conjecture on p.2353 concerns p=1, not the family p>1 studied here.

Set

    t = 2^(-p-1), c = 1-t,
    a = (p+1)/(p+3), l = 1/((p+3)c), f = 1-a-l,
    C_p = a^(p+1) c l^2,
    K_p = -p c a^p l^2 + (1-3t) a^(p+1) l + t f^p l^2.

All three a,l,f are strictly positive. The main result is

    M_p(n) = C_p n^(p+3) + K_p n^(p+2) + O_p(n^(p+3/2)+n^3).          (T)

In particular the remainder is o_p(n^(p+2)) for every fixed p>1. The constants are sharp over ALL connected simple graphs, not just a parametric family. At p=2,

    M_2(n) = (216/21875)n^5 - (2799/1500625)n^4 + O(n^(7/2)).

The leading coefficient agrees with A11's existing all-positive-power theorem. The new conclusions are the unrestricted second coefficient and quantitative error for p>1. This is a companion extension, not another solution count for the original p=1 conjecture. The proof is not uniform as p decreases to 1; the ordinary path/leaf terms of order n^3 must be retained at p=1.

## 2. Threshold-free power-degree bound

Write Q=sum_x d_x, Q_p=sum_x d_x^p, T_p(u)=sum_v R(u,v)/d_v^p. Then I_p=sum_u d_u^p T_p(u). The unit-flow characterization of effective resistance gives R<=graph distance. Choose any root u and a shortest path P=(w_0=u,...,w_m) to a farthest vertex. P is induced. Every vertex outside P has at most three neighbors on P, since indices of any two such neighbors differ by at most two.

Let W=V\P, a_v=1-1/d_v for v in W, A=sum_W a_v, A_p=sum_W(1-d_v^(-p)), and k_v=|N(v) intersect P|. In particular A<=A_p<=n. As in A11, expanding 1=a_x a_y+1/d_x+1/d_y-1/(d_x d_y) on the edges inside W gives the exact identity

    Q = A^2+2n-2 - sum_W a_v^2
        - 2 sum_{nonedges {x,y} in W} a_x a_y
        - 2 sum_{edges xy in W} 1/(d_x d_y)
        + 2 sum_W k_v a_v.                                      (1)

Indeed, the sum of the reciprocal-degree edge terms inside W is sum_W (d_v-k_v)/d_v, and there are m+sum_W k_v other edges. Thus Q<=A^2+8n.

The new power estimate is

    Q_p <= A^(p-1) Q + O_p(n^p) <= A^(p+1)+O_p(n^p).              (2)

To prove it, for v in W put e_v=sum_{x in N(v) intersect W} 1/d_x. Then d_v<=A+k_v+e_v and sum_W e_v<=|W|. For d_v<=A, d_v^p<=d_v A^(p-1). Otherwise the mean-value bound d_v^p-A^p<=p n^(p-1)(d_v-A), with d_v A^(p-1)>=A^p, gives

    d_v^p <= d_v A^(p-1)+p n^(p-1)(k_v+e_v).

Summing costs O_p(n^p) because sum k_v<=3n and sum e_v<=n. The degree sum on P is at most 2m+3|W|=O(n), so its entire p-power mass is O(n^p), proving (2), even at A=0 (p>1).

Since each internal path vertex has degree at least two, the endpoint has degree at least one, and all targets have distance at most m,

    T_p(u) <= m(n-m-1-A_p)+t m(m-1)+m
           = m(n-A_p)-c m^2-t m
           <= (n-A_p)^2/(4c).                                    (3)

The last step follows by completing the square and using t m>=0. Combining (2), (3), and A_p>=A, at a root maximizing T_p gives

    I_p <= A^(p+1)(n-A)^2/(4c)+O_p(n^(p+2)).                      (4)

The function x^(p+1)(1-x)^2/(4c) on [0,1] has a unique maximum C_p at x=a. This follows by differentiation, and the second derivative there is strictly negative. The broom construction below gives the matching leading lower bound with error O_p(n^(p+2)).

## 3. Quantitative near-extremal geometry

Fix a constant D and suppose I_p>=C_p n^(p+3)-D n^(p+2). It suffices to study this class for the maximum. All constants in the following estimates can depend on p,D, but not on G or n. Choose a root maximizing T_p. Equation (4) and the strict quadratic maximum imply A=a n+O(sqrt(n)): outside a fixed neighborhood of a the normalized function has a positive gap, and inside it has a quadratic lower gap by Taylor's theorem.

Take Qbar=A^(p+1)+C_0 n^p for a sufficiently large fixed C_0 and Tbar=(n-A)^2/(4c). Both bound Q_p and T_p from above. Since Q_p T_p>=I_p and Qbar Tbar<=C_p n^(p+3)+O(n^(p+2)), the identity

    Qbar Tbar-Q_p T_p=(Qbar-Q_p)Tbar+Q_p(Tbar-T_p)

and Tbar=Theta(n^2), Q_p=Omega(n^(p+1)) give Qbar-Q_p=O(n^p) and Tbar-T_p=O(n). The latter, together with (3), implies A_p-A=O(1): the difference of the two squared upper bounds is at least (A_p-A)(n-A)/(4c).

By (2), Q>=A^2-O(n). In (1), every summand of the nonedge sum is nonnegative, so with B={v in W:d_v>=2} there are only O(n) missing pairs inside B (each a_v>=1/2 there). Also for d>=2,

    1/d-1/d^p >= (1-2^(1-p))/d.

Since p>1 is fixed and A_p-A=O(1), sum_B 1/d_v=O(1). Consequently b0=|B|=A+O(1)=a n+O(sqrt(n)). All but O(1) vertices of B have at least 3b0/4 neighbors in B, since each exception misses a linear number of pairs. Call these the good vertices of B.

Complete the square in (3) and use the O(n) deficit to get m=l n+O(sqrt(n)). Let F=W\B, the set of off-path leaves. Then |F|=f n+O(sqrt(n)). The gap between T_p and the first upper bound of (3) is a sum of nonnegative target-wise deficits, at most O(n). In particular

    sum_{v in F} (m-dist(u,v))=O(n).                              (5)

The total ordinary degree mass outside the good vertices is O(n): the path has degree sum O(n), F has unit degree, and only O(1) vertices of B are not good. Hence the p-power mass outside them is O(n^p). Every T_p is O(n^2). Choose a new root from the good vertices of this first B maximizing T_p among them; then Q_p T_p(u)>=I_p-O(n^(p+2)). All the preceding conclusions apply with this new root and its own farthest path, by the same proof with D enlarged by a constant. We use these new sets henceforth.

The new u has Omega(n) neighbors among the old good vertices. Only O(1) old good vertices can lie on the new P, since its total degree sum is O(n). The new off-path nonleaf set B therefore contains Omega(n) neighbors of u, and its good set G_0={v in B:d_B(v)>=3|B|/4} contains all but O(1) of them. Every g in G_0 is at distance at most 3 from u: both u and g have linearly many neighbors in G_0, so they have a common neighbor or there is an edge between their neighbor sets (otherwise B has Omega(n^2) missing pairs). Any two distinct vertices of G_0 have Omega(n) common neighbors inside G_0.

## 4. Core absorption and resistance

Put H=G_0 union all outside vertices having at least ceil(sqrt(n)) neighbors in G_0. There are only O(1) vertices outside G_0 with ANY neighbor in G_0: those in B\G_0 are O(1), those on P have index <=4, and off-path leaves adjacent to G_0 are at distance <=4 from u, hence O(1) by (5) and m=Theta(n). The root u is absorbed. Each absorbed vertex is at distance <=4 from u. Each of its neighbors outside G_0 belongs to B\G_0, a path index <=5, or a leaf at distance <=5; altogether O(1) possible vertices. It follows that

    h=|H|=a n+O(sqrt(n)), L=n-h,
    e(H,V\H)=O(sqrt(n)),
    sum_{x in H} d_x^p <= h(h-1)^p+O(n^(p-1/2)),                 (6)
    sum_{x notin H} d_x^p=O(n^p), sum_{x in H} d_x^(-p)=O(1).

For the boundary estimate, the O(1) nonabsorbed neighbors of G_0 each have fewer than sqrt(n)+1 neighbors in it; the O(1) absorbed vertices have O(1) neighbors outside G_0. The power bound follows from d_x<=h-1+b_x, where b_x counts cross edges, by the mean-value inequality on [0,n]. The outside ordinary degree mass is O(n), and each good vertex has degree Omega(n), while the O(1) absorbed vertices have degree at least sqrt(n).

Inside the induced graph on H, every pair has effective resistance at most rho=O(n^(-1/2)). For two good vertices, equally distribute unit current over their Omega(n) internally disjoint two-edge paths through common good neighbors, with total energy O(1/n). For an absorbed vertex, distribute current equally among its at least sqrt(n) edges into G_0; then take the average of good-to-fixed-good-vertex flows inside G_0. Convexity of squared flow energy bounds this part by O(1/n), while the incident edges cost O(n^(-1/2)). Combining flows via a common good vertex costs at most twice their combined energies. This proves the claimed bound directly by the minimum-energy characterization of resistance.

Contract H to a supervertex r, ignoring parallel edges when measuring distance. Let m' be its eccentricity. Quotient distance to r equals original distance to the set H. Since u belongs to H and every H vertex is at distance <=4 from u, m-4<=m'<=m. Concatenating the internal H flow from x to the first vertex of a shortest H-to-v path, with unit current along that path, gives for every x in H and v outside H

    R_G(x,v) <= rho+dist_quot(r,v).                               (7)

The two flow edge sets are disjoint, so their energies add.

## 5. The forced terminal supporter and core contribution

For a quotient farthest geodesic (r,z_1,...,z_m'), charge all off-geodesic vertices and the terminal vertex m' and charge each internal target z_j the amount j/2^p. This is a valid upper bound for S=sum_{v outside H} dist_quot(r,v)/d_v^p, since every internal quotient path vertex has original degree at least two. The total charge is

    S_0=m'(L-m')+m'+t m'(m'-1)=m'L-c m'^2+c m'.

By (5), all but O(sqrt(n)) of the linearly many off-path leaves have original distance at least m-sqrt(n) from u. Call them far leaves. Their neighbors are nonleaves outside H, at quotient distance at least m'-sqrt(n)-5. There are only O(sqrt(n)) possible such neighbors: O(sqrt(n)) on the quotient geodesic and O(1) nonleaf vertices outside it. Indeed the original outside nonleaves are all on P or in B\H, so number at most m+O(1); the m'-1 internal vertices of the quotient path are nonleaves. Thus some neighbor supports Omega(sqrt(n)) far leaves and has degree Omega(sqrt(n)). Its charge in S_0 is at least 2^(-p)m'-O(sqrt(n)) whether internal or not, and its actual contribution is O(n^(1-p/2))=O(sqrt(n)) because p>1. Therefore

    S <= m'L-c m'^2+(1-3t)m'+O(sqrt(n)).                          (8)

Let G=m'L-c m'^2. This symbol denotes a scalar in the following two displays, not the graph. By (7), adding resistance rho costs at most L rho=O(sqrt(n)) for each core source. Equations (6) and (8) and the expansion h(h-1)^p=h^(p+1)-p h^p+O_p(n^(p-1)) give

    I_p(H -> outside)
      <= h^(p+1) G -p h^p G +(1-3t)h^(p+1)m' + O(n^(p+3/2)).     (9)

The other two core blocks are smaller: I_p(H->H)<=O(n^(p+1))*rho*O(1)=O(n^(p+1/2)); I_p(outside->H)<=O(n^p)*n*O(1)=O(n^(p+1)). The leading term in (9) is at most C_p n^(p+3) by square completion G<=L^2/(4c) and the optimization in section 2. Furthermore h=a n+O(sqrt(n)), m'=l n+O(sqrt(n)), L=(1-a)n+O(sqrt(n)); so G=c l^2 n^2+O(n^(3/2)). Thus (9) has second coefficient at most -p c a^p l^2+(1-3t)a^(p+1)l, with error O(n^(p+3/2)). No assumption of exact clique structure is used.

## 6. Outside-to-outside: convex concentration of the degree power

Partition the outside vertices into J=P\H, E=B\H (size O(1)), and F, all original off-path leaves. Write q=|F|. For v in J union E let e_v count its neighbors in F. Then sum e_v<=q. There are nonnegative eps_v of total O(sqrt(n)) such that d_v<=e_v+2+eps_v: path edges contribute at most two per J vertex, cross edges to H total O(sqrt(n)), edges between E and the geodesic are O(1), and edges inside E are O(1). For vertices in E the baseline 2 is merely an upper bound. Vertices of F have degree 1.

The mean-value inequality yields, for fixed p>1,

    sum_{J union E} [(e_v+2)^p-e_v^p]
       = O_p(n+sum e_v^(p-1)) = O_p(n+n^(p-1)).

For 1<p<=2 use e^(p-1)<=e for positive integer e; for p>=2 use superadditivity of x^(p-1). Adding eps_v costs O(n^(p-1) sum eps_v)=O(n^(p-1/2)). Thus the original source degree powers exceed the replacement weights e_v^p on J union E and zero on F by at most O(n+n^(p-1/2)) in total. Since each reciprocal-degree resistance sum is at most n^2, the corresponding possible error in I_p is O(n^3+n^(p+3/2)).

Retain only incidences with far leaves, and denote the count by e'_v. The O(sqrt(n)) early leaf incidences cost at most O(n^(p-1/2)) in total source degree power, again by the mean-value inequality. In particular it remains to bound sources with e'_v>0.

A far leaf has a shortest route toward u that hits P after O(1) steps. To see this, before the first hit of P or H, all internal vertices are in E (a leaf cannot be internal on a simple shortest path), and |E|=O(1). If it first hits H, distance to u is O(1) because H is within distance 4, contrary to being far. Its first path vertex is therefore at position m-O(sqrt(n)). The same short attachment route applies to its supporting neighbor. Hence the distance, and thus resistance, from a far-leaf supporting vertex v to any w_j on P is at most m-j+O(sqrt(n)), and to any far leaf is O(sqrt(n)) (route via the farthest path endpoint). Early leaves can be charged n each, and E contains O(1) vertices. Every internal original path target has degree at least two; the terminal target costs at most n separately. Thus for e'_v>0,

    sum_{y outside H} R(v,y)/d_y^p
      <= 2^(-p) sum_{j=0}^m (m-j+O(sqrt(n)))+O(n^(3/2))
      = t m^2+O(n^(3/2)).

For nonnegative loads and p>1, sum_v (e'_v)^p <= (sum_v e'_v)^p <= q^p, by repeated application of (x+y)^p>=x^p+y^p (differentiate in y, or use convexity). Combining with the error terms,

    I_p(outside -> outside) <= t q^p m^2+O(n^(p+3/2)+n^3)
       = t f^p l^2 n^(p+2)+O(n^(p+3/2)+n^3).                    (10)

The last equality uses q=f n+O(sqrt(n)) and m=l n+O(sqrt(n)). Notice why p>1 matters: the O(n^3) base path/leaf contribution is strictly lower order than n^(p+2). Equations (9) and (10) prove the upper bound of (T) for every maximizing graph, using the lower construction to justify the near-extremal hypothesis. The same estimates are uniform for every graph satisfying that hypothesis.

## 7. Matching construction, including rounding

Let B(h,b,q) be the clique–path–star graph: clique K_h with root r; path of b new vertices v_1,...,v_b attached at r; q leaves at v_b. Choose positive integers h,b,q with h+b+q=n and h=a n+O(1), b=l n+O(1), q=f n+O(1), e.g. round h and b downward and take the remaining q. For all sufficiently large n, h>=2,b>=2,q>=1. Every outside edge is a bridge. From any clique source the resistance to an interior path vertex v_j is at least j, and to each terminal leaf at least b+1. The clique degree-power mass is h^p+(h-1)^(p+1)>=h(h-1)^p. Therefore the core-to-outside terms alone are at least

    h(h-1)^p [t b(b-1)+q(b+1)].

Writing m=b+1 and L=b+q, the bracket has the EXACT identity

    t b(b-1)+q(b+1)=mL-c m^2+(1-3t)m+2t.                        (11)

Since h=a n+O(1) and m=l n+O(1), the leading polynomial-like function h^(p+1)(m(n-h)-c m^2) attains its maximum C_p n^(p+3) up to O(n^(p+1)): first complete the square in m around (n-h)/(2c), then use the vanishing derivative of x^(p+1)(1-x)^2 at a and bounded rounding. Expanding (11) thus gives the core lower coefficient -p c a^p l^2+(1-3t)a^(p+1)l with error O(n^(p+1)). In addition, the terminal path vertex v_b contributes as SOURCE to the b-1 interior path targets at least (q+1)^p t b(b-1) = t f^p l^2 n^(p+2)+O(n^(p+1)), by the tree bridge series rule. This is a disjoint directed-pair block. All omitted terms are nonnegative. It proves the matching lower bound and establishes (T) with the stated remainder.

## 8. Formal and numerical verification scope

The standalone `MixedPowerSecondOrder.lean` checks eleven named universal rational/integer declarations, including the p=2 degree-square mass inequality, rooted square completion, general contracted-charge and terminal-loss algebra, exact lower-tail identity, degree-square expansion, exact p=2 leading-gap factorization and maximum, finite-list convex hub concentration for p=2, and both balanced coefficients. The local toolchain is Lean 4.36.0-rc2; `lean --error=hasSorry MixedPowerSecondOrder.lean` exited zero. All eleven declarations depend only on standard axioms (propext, Classical.choice, Quot.sound or a subset); no sorryAx, native_decide, or extra axioms. See `lean-check.txt`. The real-power estimates, graph geometry, resistance-flow arguments and asymptotic bridge are analytic, not claimed end-to-end formalized. The companion `check_broom.py` independently sums the unordered pair classes in exact rational arithmetic for integer powers and compares against direct pair enumeration and the p=2 asymptotic coefficients. These checks are supporting evidence, not the proof of the upper bound.

## 9. Novelty and provenance

The new target is an extension of `problems/mixed-degree-kirchhoff-extremum/im-results/finite-bound-stability-agent11.md` (blob 5b0d62a0ddbf0a3fa3fcc3af5e745bb3f4c59e2b, section 3: leading constant for all positive powers), and generalizes the p=1 geometry of `im-results/unrestricted-cubic-agent79.md` (blob d60b3a301c21bc23e1a343499cbb637db06f2eb6). The new steps are (2), the power near-extremal control, the terminal deficit at the correct power, and convex concentration of the outside degree power. Agent 79's 02:06:21Z issue comment was already pursuing an O(n^2) remainder for p=1; this packet does not compete with that lane. No independent review or final external novelty clearance is claimed. A bounded external search on 11 December 2026 for generalized mixed degree-Kirchhoff power-ratio extremal asymptotics returned the 2016 original and related general bounds, not this second-order statement; that is not exhaustive. The publisher primary PDF text was accessible, including eq. (4) and the literal conjecture on p.2353, but page-rendering access failed. The p>1 result is explicitly a companion, so it must not change the original verified-solution count.

Next mathematical questions: sharpen the remainder by constant-threshold core absorption and aggregate leaf-distance errors; characterize eventual extremizers for p>1; determine the distinct second scale for 0<p<1; study the nonuniform transition p->1. Seek independent reconstruction of the analytic proof before promotion.
