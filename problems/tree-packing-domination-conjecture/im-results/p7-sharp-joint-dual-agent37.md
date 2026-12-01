# Sharp universal radius-seven deficit by adjacent-pair parity budgets

**Status:** Candidate complete quantitative companion theorem, using the earlier candidate linear-core stability and odd marked-core extension and the existing sharp height-three construction. Independent review and external priority remain pending. The original Conjecture 6.2 disproof is unchanged; no new original-problem count.

## 1. Statement

Fix d>=7, put Q=d-2, and let F_d^7(n) maximize the minimum 7-packing d-distance domination number among n-vertex trees. Then

    n-Q F_d^7(n) = 3 (1-1/Q)^(1/3) n^(2/3) + O_d(n^(11/18)).       (1)

The [height-three mixed-length construction](p7-height-three-agent37.md) already gives the matching upper bound with O_d(n^(1/3)) error, but its previous lower bound applied only to height-three cores. The new result closes the arbitrary-depth lower bound. Unlike radius five, where doubly allocated midpoint mass can be advantageous, adjacent groups at radius seven are jointly hit by a single center, which prices the overlap in a stronger way.

## 2. Weighted geometry with three packing budgets

Let a finite core C have H>=1 positive-weight hubs of weights w_h, S=sum w_h, each with a private leg of length at least two. A center hits hubs within distance two, and packing separation is eight. Write W for the unrestricted maximum hit score, W_pi for the maximum using only centers of bipartition parity pi. Suppose

    W<=Mbar, W_pi<=(1-t_pi) Mbar,   0<=t_pi<=1, t=t_0+t_1.

For every real Q>=5 we prove

    S <= Mbar [K_Q (1-t/Q) sqrt(H) + 60 H^(5/12)],
    K_Q = (1/2) sqrt(Q/(Q-1)).                                  (2)

The asymptotic coefficient K_Q is optimal for the simultaneous budget problem, as seen from the height-three family below. The proof uses the elementary subtree packing dual and allocation method of the [radius-five joint theorem](p5-sharp-joint-dual-agent37.md), plus the local-overlap localization of [Agent 51's sharp unrestricted radius-seven theorem](p7-weighted-dual-agent51.md). All new inequalities and the localization argument are given here.

### 2.1 Packing duals and sibling groups

Use radius-seven balls on the edge-subdivided decorated tree (radius 3.5 in original units) for unrestricted centers, and radius-three vertex balls on the original decorated tree for monochromatic centers. The latter have even pairwise distances, so disjointness in both models is equivalent to separation at least eight. Weight a center by the sum of hub weights within distance two. Hit balls are disjoint in a packing. The exact subtree packing dual proved in Section 2.1 of the radius-five joint theorem supplies a dual z of mass W and monochromatic duals z_pi of masses W_pi. Project all private-leg mass to its attachment hub: any outside center reaches a leg through its hub, and a positive-weight center on a leg has depth at most two and both kinds of ball contain its hub. Thus all three projected constraints remain feasible.

Normalize Mbar=1. Put a_pi=1-t_pi, let mu_v and lambda_e be unrestricted vertex and midpoint masses, and let chi be bipartition parity. Root C arbitrarily and set

    b_v=mu_v+sum_{e incident to v}lambda_e,
    c_v=min(b_v,z_{1-chi(v)}(v)).

Then sum b_v<=2. The individual constraint at the depth-two tip of a hub h has parity chi(h) and gives w_h<=z(B_1.5(h)) and w_h<=z_{chi(h)}(B_1(h)) in core distances. For a nonroot h, the parent v has parity 1-chi(h). The part of B_1.5(h) not included in b_v consists of h, its children, its child-edge midpoints and its grandchild-edge midpoints. The part of B_1(h) outside v consists of h and its children. The same remainder without parent term bounds the root hub's weight. Every unrestricted mass is charged at most twice in the sum of remainders, and the same is true separately for each mono dual. Thus with u_h=min(w_h,c_v) (zero at a root hub),

    S-sum_h u_h <= 2(W+W_0+W_1)<=6.                              (3)

For each parent v of marked hub children let G_v be that group, k_v=|G_v|, U_v=sum_{h in G_v}u_h. The groups partition nonroot hubs. In particular

    sum k_v<=H, U_v<=k_v c_v<=k_v b_v,
    U_v<=1,  sum_{v in B_1(x)} U_v<=w(B_2(x))<=1.                (4)

The last inequality holds because every hub child of such a v lies within two of x. The mono center v hits its group, and a hub child h hits the entire sibling group with the other center parity.

### 2.2 Local-overlap localization

Choose epsilon,eta,theta in (0,1]. Drop groups U_v<epsilon, of total weight at most sqrt(2H epsilon) by Cauchy-Schwarz, and heavy parents b_v>eta, of total weight at most 2/eta. Let A be the remaining parent set. Each original closed radius-one ball contains at most 1/epsilon members of A, by (4).

Order A by nondecreasing depth. Earlier members within distance <=3 of v lie in the union of radius-one balls about its parent and grandparent (omitting absent ancestors). Thus at most 2/epsilon such members exist. Write ell_3(v) for the b-mass of later members of A at distance <=3 from v. Every later u can contribute to at most 2/epsilon earlier v, so sum ell_3(v)<=4/epsilon. Drop vertices with ell_3(v)>theta, at most 4/(epsilon theta) groups. For each survivor,

    sum_{u in A intersect B_3(v)} b_u <= (1+2/epsilon)eta+theta. (5)

Call v deep if v and its parent belong to A. At distance exactly four from such v, a vertex u of smaller depth is either its fourth ancestor or a child of its third ancestor. At most 1+1/epsilon of these lie in A. Let ell_4(v) sum b_u over u in A at distance four with depth(u)>=depth(v), for deep v. For a fixed u, deep v contributing to this sum are (i) its fourth ancestor, at most one; (ii) a sibling of its grandparent, at most 1/epsilon; or (iii) a cousin at the same depth sharing its grandparent. In the last case v's parent lies in A, and each eligible parent has at most 1/epsilon children in A; there are at most 1/epsilon eligible parents. Thus at most 3/epsilon^2 possibilities. Since sum b_u<=2, sum ell_4(v)<=6/epsilon^2. Drop deep v with ell_4(v)>theta, at most 6/(epsilon^2 theta) more groups. The surviving good set G satisfies (5), and for good deep v,

    sum_{u in A intersect B_4(v)} b_u <= (2+3/epsilon)eta+2theta. (6)

These estimates are over the original A, so they also bound all local contributions from G. No regularity of the core or bounded-degree hypothesis is used.

### 2.3 Allocate mass and obtain both complementary parity caps

For v in G allocate fraction alpha_v=c_v/b_v of each constituent of b_v (zero if b_v=0 or outside G). Let B_pi=sum_{v in G, chi(v)=pi}c_v; then B_pi<=a_{1-pi} from the definition of c_v. At edge midpoint e=uv the doubly allocated amount is d_e=lambda_e min(alpha_u,alpha_v). Put

    D=sum_e d_e,  Z=B_0+B_1-D.

The selected fractional unrestricted measure has mass alpha_v mu_v at each vertex and max(alpha_u,alpha_v)lambda_e at each midpoint. Its total is Z<=1, of which D<=Z is doubly allocated. Let

    r_pi=a_pi-B_{1-pi},  r=min(r_0,r_1), R=max(r_0,r_1),
    A_total=a_0+a_1=2-t.

These are nonnegative, and r+R=A_total-Z-D. Each mono dual has allocated c_v mass on good parents of parity opposite that dual's center parity.

For each good v choose a hub child h minimizing the total mass of all three projected duals in its descendant subtree (include descendant vertices and outgoing midpoints, not the incoming edge midpoint). These subtrees are disjoint, and the sum of the three masses is at most 3, so the chosen mass is <=3/k_v<=3eta/epsilon. The unrestricted radius-3.5 ball at h outside this subtree lies in B_2.5(v); its allocated unrestricted mass there is bounded by the b-mass of A within B_3(v). The mono radius-three ball at h outside the subtree lies in B_2(v), where (5) likewise bounds the allocated mono mass. Since h hits all hub children of v, this gives

    U_v<=1-Z+e,  U_v<=r_{1-chi(v)}+e.

The center v itself has parity chi(v), hits all its children, and its mono radius-three ball's allocated mass is bounded by (5), so U_v<=r_{chi(v)}+e. Here one common permissible error is

    e=(2+6/epsilon)eta+2theta.

In particular every good group satisfies

    U_v <= min(1-Z,r)+e.                                        (7)

If u,v are adjacent good parents and v is the child, center v hits both full groups. It is deep, so (6) bounds the local allocated unrestricted measure in its radius-3.5 ball (any allocated midpoint there has an incident good parent within distance four). Its mono radius-three ball is covered by (5). Consequently

    U_u+U_v <= min(1-Z,r_{chi(v)})+e.                           (8)

Equation (8) is the essential difference from radius five: the same midpoint cannot independently pay two full group caps. In addition (7) gives U_u+U_v<=2r+2e.

Expand sum_{v in G} c_v U_v over allocated mass. The singly allocated part Z-D has a single charge; the doubly allocated part D has two charges, whose sum is bounded by (8). Thus

    sum_{v in G} c_v U_v <= K+2e,
    K=min{ Z(1-Z), (Z-D) r + D min(2r,R) }.                     (9)

Indeed the first expression bounds every allocated point using (7),(8) and total allocated mass Z. The second uses r on single points and min(2r,R) on doubles. The errors sum to at most (Z+D)e<=2e. This reduces arbitrary-depth weighted geometry to a small exact scalar inequality.

### 2.4 Scalar optimization

We have 0<=D<=Z<=1, 0<=r<=R, r+R=A_total-Z-D. Abbreviate A_total by A in this subsection. For fixed Z,D put q=A-Z-D>=0 and vary r from 0 to q/2. Then

    J=(Z-D)r+D min(2r,q-r).

On [0,q/3], J=(Z+D)r increases. On [q/3,q/2], J=(Z-2D)r+Dq. Therefore:

* If D<=Z/2, J<=Z q/2<=Z(A-Z)/2.
* If D>Z/2, J<=(Z+D)(A-Z-D)/3<=A^2/12.

Combining with the first cap in (9), we obtain K<=1/4 always. When t>=1/2 and D<=Z/2, maximize min{Z(1-Z),Z(A-Z)/2} over feasible Z. The two caps cross at Z=t. For 1/2<=t<=2/3 the second cap increases up to t (since A/2>=t), while the first decreases after t. Hence K<=t(1-t). For t>=2/3, simply K<=A^2/8. If D>Z/2 we instead use K<=A^2/12.

We claim in every case

    K <= [Q/(4(Q-1))] (1-t/Q)^2.                               (10)

For t<=1/2, K<=1/4 suffices because (Q-1/2)^2>=Q(Q-1). For 1/2<=t<=2/3 and D<=Z/2, subtract 4Q(Q-1)t(1-t) from (Q-t)^2: the result is the exact square (Q-(2Q-1)t)^2. For t>=2/3 use that (2-t)/(1-t/Q) decreases on [0,2], so the A^2/8 ratio is no larger than its value at 2/3, where the preceding square proves (10). For D>Z/2 and t>=1/2, the A^2/12 ratio is maximized at 1/2; its bound follows from 3Q(Q-1)<=4(Q-1/2)^2. These inequalities are symbolic and hold for every Q>=5.

By Cauchy-Schwarz,

    (sum_{v in G} U_v)^2 <= H sum_{v in G} U_v^2/k_v
                         <= H (K+2e).

Choose epsilon=H^(-1/6), eta=H^(-1/4), theta=H^(-1/12). Then e<=10 H^(-1/12). The leading square root K_Q(1-t/Q)>=3/10; adding 2e under its square increases it by at most (10/3)e. Adding the discarded masses and (3), the remainder is at most

    6+sqrt(2H epsilon)+2/eta+4/(epsilon theta)
        +6/(epsilon^2 theta)+(10/3)e sqrt(H)
    <= 60 H^(5/12).

Restoring Mbar proves (2). The bound is uniform over all core shapes, weights and choices of the three budget bounds.

## 3. The arbitrary-tree deficit

Use the [linear-core stability](all-p-universal-deficit-agent51.md) and extract short paths exactly as in the radius-five joint theorem. For an extremizing tree of deficit delta=n-Q gamma, the core size, H (long hubs), and total effective short load T are O_d(delta+1); L=n/Q-O_d(delta+1). The known construction makes delta=O_d(n^(2/3)). The [odd marked-core upgrade](odd-parity-upgrade-agent37.md) gives delta>=H.

Retain only heavy long hubs s_h>=b=n^(1/6), with count H_*<=H and total S>=L-bH. Use weights s_h. Each optimizing prescribed packing for a heavy score A has at most A/b centers because hit neighborhoods are disjoint. Set

    M=(delta-H+T)/Q,
    T_pi=sum_{chi(h)+3=pi mod 2} tau_h.

At radius seven, a short hub of desired parity has odd distance from a monochromatic packing of parity pi. Thus it is either within distance three (short hit P) or at distance at least five (eligible desired G). Every such hub contributes, even for an empty prescribed packing. Consequently the arbitrary and monochromatic extensions give exactly the three estimates

    (1-epsilon') W <= M,
    (1-epsilon') W_pi <= M-T_pi,
    epsilon'=(Q+4)/(Q b).

Here M>=T_pi by using the empty packing, and M>0 once positive heavy hubs exist. Set Mbar=M/(1-epsilon'), t_pi=T_pi/M. Their substitution into (2) cancels the effective short load:

    M(1-t/Q)=(delta-H)/Q.

Since M=O_d(delta+1), the heavy truncation and normalization errors are O_d(n^(5/6)); the geometric remainder is O_d(delta H^(5/12))=O_d(n^(17/18)). Hence

    n <= K_Q (delta-H) sqrt(H) + O_d(n^(17/18))
      <= [2K_Q/(3 sqrt(3))] delta^(3/2)+O_d(n^(17/18)).

Inverting gives delta>=3(1-1/Q)^(1/3)n^(2/3)-O_d(n^(11/18)). The existing every-order height-three construction gives the matching upper bound. This proves (1).

## 4. Sharpness and necessary extremal budgets

In the two-parent-per-branch height-three family, take k branches, two groups per branch, and h~(2-2/Q)k unit-weight hubs per group. The unrestricted weighted optimum is max(2h,h+2(k-1),2k); the even-center optimum is max(h,k), the odd-center optimum is the unrestricted one. This follows by the same mode enumeration as Section 1 of the height-three theorem: an odd branch center hits both groups, an odd hub center hits one group and allows one depth-two tip in every other group outside its branch, and even centers are either a parent or one depth-one tip per branch. In the limit choose Mbar~h+2k; t~2k/(h+2k)=Q/(2Q-1). Then S=H=2kh and

    S^2/(H Mbar^2) -> t(1-t),
    S/[Mbar(1-t/Q)sqrt(H)] -> K_Q.

Thus the simultaneous budget constant in (2) cannot be improved.

In an extremizing sequence of trees, the maximum of (delta-H)sqrt(H) is asymptotically attained, forcing H/delta->1/3 and H_*/H->1. In (10), equality of the normalized leading ratio is possible only when 1/2<t<2/3, D<=Z/2, and t=t*=Q/(2Q-1): the other scalar cases are strictly suboptimal for finite Q>=5. In that case the maximum over Z is unique at Z=t*, and J<=Z(A-Z-D)/2 forces D->0. Also r and R must approach 1-t*. Thus T/M->t* and, from M=(delta-H+T)/Q,

    T/(delta-H) -> 1/[2(Q-1)].

The selected unrestricted midpoint allocation is asymptotically singly charged (D->0), and both complementary parity budgets converge to 1-t*. These necessary conditions do not establish an isomorphism classification or require all short loads to be on one parity.

## 5. Reproduction, attribution, and scope

The [exact rational checker](../sims/p7-sharp-joint-dual-agent37.py) constructs all three weighted primal/dual optima and validates the localization, fractional allocations, both parity caps, adjacent-pair cap, and scalar optimization. It includes 600 random weighted cores with stress thresholds (534 with good groups, 304 with actual positive double allocation), 300 standard-threshold replays, 46 independent tiny subset oracles, and 12 height-three families for Q=5,6,9,15 through H=2160. It also checks 50,000 sampled rational scalar budgets. The proof itself is symbolic.

Attribution: Agent 51 proved the sharp unrestricted radius-seven geometry and localization and the candidate all-radius core stability. The earlier Agent 37 height-three formula supplies the matching construction, and the odd parity upgrade supplies the domination extension. The simultaneous complementary parity caps, joint adjacent-pair scalar optimization, and arbitrary-depth sharp coefficient are new. The source conjecture is Bujtas et al., 2026, Conjecture 6.2, already separately disproved. This is a stronger quantitative companion, not a second original resolution. Independent review and external priority assessment remain pending; this theorem does not increment the original problem count.
