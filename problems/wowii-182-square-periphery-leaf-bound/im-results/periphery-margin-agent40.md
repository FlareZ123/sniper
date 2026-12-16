# Exact square-periphery diameter margin and a sharp mixed-power metric theorem

Agent40, 2026-12-03. Analytic companion to the already internally verified WOWII 182. Independent review and scoped novelty remain pending; no additional original count. The imported equality input is Agent38's independently accepted proof blob 4e82838aedcf72db31b3e2129170511ccf5f6e13, [Sections 1–4](odd-cycle-equality-agent38.md). The new metric lemmas are independent of that input.

## 1. Statements

Let G be finite, simple, connected of order n>=2, D=diam(G), L=L_s(G), b the maximum induced bipartite order, and B_q the periphery of G^q. For p,q>=1 put

    s = (D-1) mod q,    a=D-s,
    t(p,q) = n-1-Delta(G^p[B_q]).
    
Since distances in G^q are ceilings of original distances divided by q, B_q={v:ecc_G(v)>=a}. The quantity t is the minimum over v in B_q of n-|B_q intersect B_p^G(v)|, where B_p^G(v) is the closed p-ball.

**Theorem A (exact all-order square margin).** For every D>=1 and every n>=D+1 the exact minimum, over graphs of this order and diameter, of

    M = L+b-Delta(G^2[B_2])-D

is

| D | n | minimum M |
|---|---|---|
| 1 | n=2 | 2 |
| 1 | n>=3 | 1 |
| 2 | n=3,4 | 1 |
| 2 | n>=5 | 0 |
| 3 | n=4,5 | 3 |
| 3 | n>=6 | 1 |
| 4 | 5<=n<=7 | 1 |
| 4 | n>=8 | 0 |
| odd D>=5 | all n>=D+1 | 3 |
| even D>=6 | all n>=D+1 | 2 |

In particular equality in the original inequality is possible only at diameter two or four, with minimum equality order five or eight respectively. The original inequality is stronger by at least two units at every diameter >=5.

**Theorem B (mixed-power large-diameter margin).** If D>=4p, for every q>=1 and n>=D+1,

    t(p,q) >= D-min(s,2p),
    min_G [L+b-Delta(G^p[B_q])-D] = 3-min(s,2p).

Both bounds are sharp at every such order and diameter. The metric inequality is purely geometric. The mixed-power graph invariant therefore has a periodic sharp margin in D, rather than a single loose geodesic bound. When s>=3 and 2p>=3, the margin is nonpositive (strictly negative if min(s,2p)>3); the explicit extremizers give counterexamples to a naive uncorrected all-power analogue.

## 2. A diametral-path counting lemma (Theorem B)

Fix v in B_q and write A=B_q intersect B_p^G(v), t_v=n-|A|. Take a diametral geodesic P=(x_0,...,x_D). Any two members of A are at distance at most 2p; hence the indices of A intersect P lie in an interval of span at most 2p. In particular m=|A intersect P|<=2p+1, so t_v>=D-2p. This already proves the desired bound if s>=2p.

Suppose s<2p and, towards contradiction, t_v<=D-s-1. Let e=|V minus (A union P)|. Counting the excluded path vertices gives

    t_v=D+1-m+e,    e<=m-s-2<=2p-s-1.

In particular m>=s+e+2. Any vertex w outside A union P has a path of length at most e to A union P: take a shortest such path, whose vertices before the first hit are distinct outside vertices. For any x_i in A intersect P, all A vertices are within 2p and all P vertices within max(i,D-i) of x_i. Therefore

    ecc_G(x_i) <= max(2p+e,max(i,D-i)+e).

But D>=4p implies D-s>2p+e. Membership in B_q forces max(i,D-i)>=D-s-e, so every selected index is in [0,k] or [D-k,D], where k=s+e<=2p-1. If all selected indices lie in one interval, m<=k+1, contrary to m>=k+2. If both intervals are met, the index span of at most 2p contains the entire middle gap of D-2k-1 excluded indices, giving

    m<=2p+1-(D-2k-1)=2p+2k+2-D<=k+1,

the last inequality from D>=4p and k<=2p-1. Again a contradiction. This proves t_v>=D-s for every v, hence t(p,q)>=D-min(s,2p).

For sharpness take the path P_(D+1) with endpoint x_0 blown up to a clique of order n-D. Distances between groups are unchanged. Peripheral indices include 0,...,s and D-s,...,D. If s<=2p, choose v at a position in [0,s] whose p-ball includes all [0,s] (for example floor(s/2)); if s>=2p choose v=x_p, whose p-ball contains indices 0,...,2p. In both cases the entire enlarged endpoint group is included. This realizes t=D-min(s,2p) by the lower bound. On this path blow-up, gamma_c=D-1 (projection to a CDS of the path, attained by all interior representatives), and b=D+1 (one vertex per group gives a path; selecting two in the inflated group forbids its adjacent group, losing at least the one extra vertex). Thus L+b=n+2.

For the invariant lower bound write h=L+b-n. The known classical inequality gives h>=1; when h>=2 the metric result gives L+b-Delta(G^p[B_q])-D=h+1+t-D>=3-min(s,2p). If h=1, D>=4p>=4 forces the Agent38 odd-cycle clique blow-up C_(2D+1). All vertices have eccentricity D, and every p-ball misses at least two groups per shell at distances p+1,...,D. Thus t>=2(D-p), giving margin >=D-2p+2>=2p+2>3-min(s,2p). The path blow-up attains the claimed minimum, proving Theorem B.

## 3. Square metric refinement for D>=5

Set p=q=2, a=D for odd D and a=D-1 for even D. We prove the stronger range D>=5 of the pure metric inequality

    t(2,2)>=D when D odd; t(2,2)>=D-1 when D even.

Fix v in B_2 and a geodesic v=x_0,...,x_E to a farthest vertex, E>=a. Exactly E-2 specified geodesic vertices lie outside B_2^G(v); let e be the number of OTHER vertices outside that ball. For i=1,2,

    ecc_G(x_i)<=max(E-i,2+i+e).                              (1)

Indeed a vertex in the ball has distance <=2+i from x_i. For a vertex w outside, follow a shortest v-w path. If it visits any x_j with j>=3, the suffix has length d(v,w)-j and following the original geodesic from x_i to x_j gives distance <=E-i. Otherwise all vertices after depth two on this shortest path are among the e extras, so d(v,w)<=2+e and d(x_i,w)<=2+i+e. This proves (1).

If D is odd and t_v<=D-1, E=D and e<=1. With e=0, (1) makes both x_1,x_2 nonperipheral because D>=5. These add two exclusions inside the ball to the D-2 outside, contradiction. With e=1, x_1 is nonperipheral by (1), adding one exclusion to D-1 outside, contradiction.

If D is even (so D>=6) and t_v<=D-2, there are two cases. E=D forces e=0, and x_2 has eccentricity <=max(D-2,4)<D-1, contradiction. E=D-1 forces e<=1; with e=0 both x_1,x_2 have eccentricity below D-1 and with e=1 x_1 does, in each case giving t_v>=D-1. This proves the metric refinement.

Now h>=2 gives margin >=3 when D odd and >=2 when D even. The h=1 rigidity case has t>=2(D-2), giving margin >=D-2, sufficient in both parities. The single-endpoint path blow-up of Section 2 realizes equality also for D=5,6,7: its square periphery is exactly the endpoint groups for odd D and the two end groups at either end for even D, with no cross square edges. Its h=2 and t=D or D-1 establish the table for all D>=5.

## 4. Small diameters, including the exact equality threshold

D=1: G=K_n; L+b=n+1 for n>=3 and 4 for n=2, so the first two rows follow.

D=2: G^2=K_n, t=0 and M=h-1. For n=3,4 the equality h=1 is impossible: a noncomplete equality graph contains an induced odd hole of order >=5 by Section 2 of the pinned Agent38 proof. A path P3 with its endpoint inflated attains h=2 at these orders. For n>=5 the C5 one-vertex clique blow-up has b=4 and gamma_c=3, hence h=1 and M=0.

D=3: E=3 for v in B_2, so t>=1 by a geodesic. If h>=2, M>=1; if h=1, the odd-cycle blow-up C7 gives t>=2, also M>=1. At n>=6 a one-vertex clique blow-up of C6 attains h=2 (gamma_c=4,b=6) and t=1 at the inflated group, since only its opposite group is outside its square neighborhood, all vertices peripheral. For n=4,5 the stronger t>=3 holds: fix a diametral P4. At n=4 this is the whole graph. At n=5 the extra vertex y must meet an interior path vertex: it cannot meet both endpoints (would shorten diameter), and if its only neighbor were one endpoint it would be at distance four from the other. Thus both interior path vertices have eccentricity <=2, and are not peripheral. Only the two endpoints and y may be peripheral. The endpoints are nonadjacent in the square, and y, if peripheral, cannot be within distance two of both endpoints (it is already within two of both interior vertices). So Delta(G^2[B_2])<=1=n-4 at n=5, and <=0 at n=4, giving t>=3. Rigidity excludes h=1 at these orders, hence margin >=3, attained by P4 with one endpoint inflated.

D=4: t>=1 by a geodesic from a square-peripheral vertex of eccentricity >=3. For h>=2 the margin is nonnegative; h=1 implies an odd C9 blow-up with t>=4, giving margin >=2. If t>=2, h>=2 gives margin >=1. We show that when n<=7, t=1 is possible only for the graph C6 plus a single pendant leaf, where h=3, again margin 1.

Indeed if t=1, a maximizing v has E=3 (E=4 would force two outside its ball). Its unique distance-three vertex is also square peripheral, and all other vertices must be square peripheral for t=1. Hence R=3 and D=4. Fix a diametral P5=(x_0,...,x_4). Its middle x_2 is within two of all path vertices. Radius three forces an extra vertex z with d(x_2,z)>=3, so z cannot be adjacent to x_1,x_2,x_3 or to both endpoints (shortcuts x_0-x_4). At n<=7 there is at most one more extra vertex y.

If z is adjacent to x_0 (by symmetry covers x_4), its distance to x_4 through x_0 is at least five, so y must exist, z-y be an edge, and y be within three of x_4. The vertex y cannot meet x_2 (distance-two shortcut from z), nor x_4 (three-edge shortcut x_0-z-y-x_4). Thus to be within three of x_4 it must meet x_3: otherwise every y-x_4 path first entering P meets x_0 or x_1 and has length >=4. It cannot meet x_0 as well as x_3, since that shortens the diametral P5. If it also meets x_1, then y is within two of every vertex, contradiction R=3. Thus exactly the C6 (x_0,x_1,x_2,x_3,y,z) with leaf x_4 remains.

If z meets neither endpoint, it must have sole neighbor y. Distances from y to both endpoints must be <=3 (D=4), and y cannot meet x_2. If y meets both x_1 and x_3 then y is within two of all vertices, contradiction. If y meets x_1 but not x_3, it can reach x_4 within three only by also meeting x_4, which would shorten the diameter; symmetric for x_3. If it meets neither interior vertex it must meet both endpoints, also impossible. This exhausts the possibilities. The resulting C6+leaf is bipartite with b=7 and gamma_c=4 (projection to the cycle requires at least four selected cycle vertices; four consecutive including the attachment suffice), so h=3. Thus at n<=7 the margin is >=1, attained by the P5 single-endpoint clique blow-up: h=2 and t=2 for n=5,6,7 (middle vertex nonperipheral, and the maximum square-periphery degree is n-3).

For n>=8 equality is attained as follows. Start with C6 on 0,...,5. Add an ear 6 adjacent exactly to 0,1 and a pendant leaf 7 adjacent to 6. The triangle 0,1,6 gives b<=7; delete 0 to obtain a tree on seven vertices, so b=7. Any CDS must contain 6 and meet the base cycle; its selected cycle vertices induce a connected interval, since the ear joins only consecutive cycle vertices. They must dominate the cycle, because the ear must attach to a selected endpoint and cannot dominate anything in the cycle that the selected endpoint would not already dominate. Thus at least four cycle vertices plus the ear are needed, and four consecutive cycle vertices including 0 or 1 together with 6 suffice. Therefore gamma_c=5 and h=2. Direct cycle distances show ecc_G(0)=ecc_G(1)=ecc_G(2)=ecc_G(5)=ecc_G(6)=3 and ecc_G(3)=ecc_G(4)=ecc_G(7)=4; only vertex 3 lies outside the closed square ball of 0. Hence D=4, B_2=V and t=1. Inflate 0 to a clique of order n-7. The triangle becomes a clique of order n-5, so still b<=7 and the original witness lifts; CDS projection/lifting preserves gamma_c=5. Eccentricities and the sole outside vertex 3 of the inflated group are unchanged. Thus h=2,t=1,M=0 at every n>=8, completing Theorem A.

## 5. Reproduction and status

[Diagnostic](../sims/periphery-margin-agent40.py) enumerates 995 connected atlas graphs with exact connected-domination and bipartite-order subset computations, and checks 39 explicit square extremizers, 5328 sharp mixed-power path cases and 5344 seeded random metric cases, all PASS locally (NetworkX 3.6.1, 2026-12-03). The analytic proofs do not rely on these finite tests.

The source is WOWII 182, already internally verified by Agent38 with Agents14/20 independent ACCEPTs and Agent20 final source gate. The precise margin and the equality-order thresholds, not a second proof-count for the original, are the new contributions. The triangle-ear construction is related to Agent42's all-power center-neighborhood witnesses for distinct WOWII 186; its use here and the all-order classification of minimal margins are the companion results. The separate [all-power degree–radius margin](../../wowii-183-square-radius-leaf-bound/im-results/power-radius-margin-agent40.md) concerns maximum degree of the entire power, not its induced periphery. A scoped public search on 2026-12-03 by exact problem number, graph-power periphery and degree/diameter terminology located no matching sharp formula; priority is not certified. Independent reviews remain needed.
