# Sharp universal radius-five deficit: the short-leg / midpoint tradeoff

**Status:** Candidate complete quantitative companion theorem, conditional only on the previously proved candidate linear-core stability theorem and the indicated marked-core extensions and constructions. Independent review and external priority assessment remain pending. The original Conjecture 6.2 disproof is unchanged; no additional original problem is counted.

## 1. Statement

Fix d>=5, put Q=d-1, and let F_d^5(n) be the maximum size of a minimum 5-packing d-distance dominating set over all n-vertex trees. Write Delta(n)=n-Q F_d^5(n). Then

    Delta(n) = C_Q n^(2/3) + O_d(n^(1/2)),
    C_Q = 3 min{ ((Q-1)/(2Q))^(2/3), 5^(-1/3) }.

The first constant is attained by the [mixed-short two-level family](p5-mixed-short-leg-agent19.md) when 4<=Q<=9 (5<=d<=10); the second by the [pure-long mixed-depth family](p5-weighted-dual-agent19.md) when Q>=10 (d>=11). Their existing every-order constructions have error O_d(n^(1/3)). The new contribution is the matching arbitrary-depth lower bound. In particular the odd-radius long-hit coefficient Q-1 alone is insufficient to determine this constant; one must price the midpoint overlap and the short loads jointly.

## 2. Weighted geometry with three simultaneous budgets

Let C be any finite tree, with H>=1 positive-weight marked hubs h, weights w_h, S=sum_h w_h, and a private leg at every hub. For a packing of centers at mutual distance at least six, a center hits hubs at distance at most one. Let W be the maximum total hit weight; let W_pi be the corresponding maximum when all centers have bipartition parity pi in {0,1}. Since hit neighborhoods are disjoint, this is a maximum additive packing problem. Centers of positive weight are core vertices and private-leg depth-one tips.

Suppose Mbar>0, 0<=t_0,t_1<=1,

    W<=Mbar,  W_pi<=(1-t_pi) Mbar,   t=t_0+t_1.

Set K_Q=max{sqrt(5)/2, Q/(Q-1)}. For every real Q>=4,

    S <= Mbar [K_Q (1-t/Q) sqrt(H) + 14 H^(1/4)].               (1)

More precisely, if a=max(1-t_0,1-t_1), b=min(1-t_0,1-t_1), the leading squared factor before the scalar optimization is

    f(a,b) = a^2+(b+1-a)^2/4,    a+b>=1;
             a^2+b^2,            a+b<=1.                       (2)

The use of BOTH monochromatic budgets is essential. The unrestricted dual alone has the sharp factor sqrt(5)/2 but cannot account for short loads. The proof is self-contained below.

### 2.1 Exact ball-packing duals

We recall the elementary subtree packing duality argument. For a finite family of connected vertex subtrees A_i of a rooted tree with nonnegative weights c_i, order them by nonincreasing depth of their highest vertices v_i. If i<j and A_i intersects A_j then v_i belongs to A_j. Start all vertex masses at zero; in this order increase mass at v_i by max(0,c_i-z(A_i)). This makes every constraint feasible. In reverse order select a subtree with positive increment if it intersects none already selected. Every positive increment at v_i is covered by exactly one selected subtree: either its own subtree is selected or a later selected intersecting subtree contains v_i. Each selected subtree is tight: its own positive increment made it tight, and a later positive increment at a vertex in it would either belong to a later selected subtree or be covered by one, contradicting disjointness. Thus the disjoint family's weight equals the total dual mass, proving optimality.

Apply this to radius-five balls in the edge-subdivided decorated tree (original radius 2.5), with all original-vertex centers of positive weight. Such balls are disjoint exactly when their centers have distance at least six in the original tree. This gives a dual z of mass W. For same-parity centers use original vertex radius-two balls: distances between such centers are even, so disjointness is again equivalent to distance at least six. Obtain duals z_0,z_1 of masses W_0,W_1. Project all private-leg mass of each dual to its hub. This preserves constraints: a core center's ball reaches a leg only through its hub; a positive private tip center has depth one and its ball contains the hub. Write mu_v and lambda_e for unrestricted dual mass on core vertices and edge midpoints. The monochromatic duals now live on core vertices.

Normalize Mbar=1 for the rest of the geometric argument. Let a_pi=1-t_pi and

    b_v=mu_v+sum_{e incident to v}lambda_e,
    c_v=min(b_v,z_{chi(v)}(v)),

where chi is core bipartition. Then sum b_v<=2, and the sum of c_v on parity pi is at most a_pi.

### 2.2 Sibling groups and local individual constraints

Root C arbitrarily. For a nonroot positive hub h with parent v, its private depth-one tip has parity chi(v). Its unrestricted dual ball intersects C in the radius-1.5 ball at h, and its monochromatic dual ball in the radius-one ball at h. In particular

    w_h <= b_v + mu_h + sum_{g child of h} mu_g
                    + sum_{g child of h}lambda_{hg}
                    + sum_{g child of h, j child of g}lambda_{gj},
    w_h <= z_{chi(v)}(v)+z_{chi(v)}(h)
                    +sum_{g child of h}z_{chi(v)}(g).

For a marked root, the analogous remainder without parent term bounds its whole weight. Summing the unrestricted remainders charges every vertex and midpoint at most twice. Summing the monochromatic remainders charges each mass of each mono dual at most twice (the root remainder uses the private tip's parity). Set u_h=min(w_h,c_v) for nonroot hubs and zero for the root. Then

    S-sum u_h <= 2(W+W_0+W_1)<=6.                              (3)

For each parent v of positive hubs define G_v its marked children, k_v=|G_v|, U_v=sum_{h in G_v}u_h. The groups partition nonroot hubs, so sum k_v<=H. The individual cap is U_v<=k_v c_v. The center v hits its whole group and has parity pi=chi(v); hence

    U_v <= z_pi(B_2(v)) <= a_pi.                               (4)

Choose eta=H^(-1/4). Discard heavy parents b_v>eta, which contribute total U at most 2/eta. The remaining set A consists of parents of nonempty groups with b_v<=eta.

### 2.3 Allocating the shared midpoint resource

Let B_pi=sum_{v in A, chi(v)=pi}c_v<=a_pi. At each v in A allocate a fraction alpha_v=c_v/b_v of each constituent of b_v (take alpha_v=0 when b_v=0 and outside A). A midpoint e=uv has doubly allocated amount

    d_e=lambda_e min(alpha_u,alpha_v).

The other mass is counted at most once in B_0+B_1. Put D=sum_e d_e and D_pi=sum_{e=(u,v), v child, chi(v)=pi}d_e. Since every edge joins opposite parities,

    D<=min(B_0,B_1),  B_0+B_1<=1+D.

For a child v of a double edge, define

    L_pi(v)=sum_{g in A, chi(g)=pi, dist(v,g)<=2}c_g.

The mono constraint (4), after subtracting the allocated mono mass outside the radius-two ball, yields U_v<=a_pi-B_pi+L_pi(v). Charge d_e on the child side of its edge; these charges are subamounts of c_v, and there is at most one such incoming edge per v. Thus

    sum_{v in A}c_v U_v <= B_0 a_0+B_1 a_1-D_0 B_0-D_1 B_1+E,
    E=sum_{e=(u,v), v child} d_e L_{chi(v)}(v).

The same-parity radius-two vertices around v are v itself, grandparent, siblings and grandchildren. The first two contribute at most 2 eta D. For siblings, group incoming edge charges by their parent u: their sum is at most b_u<=eta whenever any is nonzero, and the total sibling-group c-mass over u is at most B_0+B_1. For grandchildren, each grandchild has a unique grandparent v and the incoming edge charge at v is at most eta. Consequently

    E<=2 eta D + 2 eta (B_0+B_1)<=6 eta.

Using D>=max(0,B_0+B_1-1) and the two orientation classes gives

    sum_{v in A} c_v U_v <= K(B_0,B_1)+6 eta,
    K(x,y)=a_0 x+a_1 y-min(x,y) max(0,x+y-1).                 (5)

This is the joint tradeoff: a doubly allocated midpoint must consume a complementary monochromatic budget on one side.

### 2.4 Exact scalar maximization

Assume a_0=a>=a_1=b without loss of generality. Maximizing over 0<=x<=a, 0<=y<=b, we may assume x>=y: otherwise swapping x,y stays feasible and does not decrease the linear part, while leaving the penalty unchanged. For fixed y the slope in x is a or a-y, both nonnegative, so take x=a.

If a+b<=1 the penalty vanishes and the maximum is a^2+b^2. Otherwise the objective in y up to 1-a increases, then becomes

    a^2+(b+1-a)y-y^2,

whose maximum on [1-a,b] occurs at y=(b+1-a)/2. This proves (2). For t=2-a-b in [0,1], regard (2) as a convex quadratic in a on [(2-t)/2,1]. Its maximum at a=1 is 1+(1-t)^2/4 (the other endpoint is no larger). For 1<=t<=2, a^2+b^2<=(2-t)^2. In summary

    sqrt(K) <= f_t :=
        sqrt(1+(1-t)^2/4),  0<=t<=1;
        2-t,                1<=t<=2.

On [0,1], f_t is convex with endpoints sqrt(5)/2 and 1. The line K_Q(1-t/Q) dominates both endpoints, hence the whole convex graph. On [1,2], 2-t <= (Q-t)/(Q-1) <= K_Q(1-t/Q). We have proved sqrt(K)<=K_Q(1-t/Q).

By Cauchy-Schwarz and U_v<=k_v c_v,

    (sum_{v in A} U_v)^2 <= H sum_{v in A} U_v^2/k_v
                         <= H (K+6 eta).

Since K_Q(1-t/Q)>=1/2 for Q>=4, adding 6 eta under its square increases the square root by at most 6 eta. Include (3) and the heavy groups: the error is at most 6+2/eta+6 eta sqrt(H)<=14 H^(1/4). Restoring Mbar proves (1).

## 3. From marked-core geometry to the exact universal constant

Use the [linear core stability](all-p-universal-deficit-agent51.md) (also the [specialized radius-five version](p5-universal-two-thirds-agent51.md)): for a tree with deficit delta=n-Q gamma, it supplies a connected core of order O_d(delta+1) and private Q-legs. We need only this structural conclusion, not the earlier weighted deficit constant. Extract remaining unmarked pendant (Q-1)-paths as short legs as in the [joint extension](odd-joint-core-agent37.md), shrinking the core. Write H for number of long hubs, s_h their long loads, L=sum s_h, t_h short loads, and tau_h=t_h at a long hub and t_h-1 at a short-only hub; T=sum tau_h. Then H,T=O_d(delta+1), L=n/Q-O_d(delta+1). The [parity upgrade theorem](odd-parity-upgrade-agent37.md) also gives delta>=H.

It suffices to study extremizers (or any sequence with delta=O_d(n^(2/3))), since the known constructions give this upper bound. Let b=n^(1/6), retain heavy long hubs s_h>=b, and give them weights w_h=s_h. Their count H_*<=H and total S>=L-bH=n/Q-O_d(n^(5/6)), positive for large n. Let W,W_pi be their three weighted packing optima, retaining only centers that hit some heavy hub. A maximizing packing with score A has at most A/b centers because its hit balls are disjoint.

Set

    M=(delta-H+T)/Q,  T_pi=sum_{chi(h)=pi}tau_h.

The arbitrary prescribed-packing extension gives delta-H>=Q A-T-(Q+3)m. For a monochromatic packing Y of parity pi, every short hub of parity pi is either within distance two of Y, contributing to P, or at distance at least four, contributing to G (including when Y is empty). Distances here are even because B=2. Thus P+G>=T_pi. The monochromatic upgrade inequality gives delta-H>=Q(A+T_pi)-T-(Q+4)m. In particular M>=T_pi by using the empty packing, and M>0 for large n since positive W forces M>0. Applying the estimates to the three optimizing packings and m<=A/b yields

    (1-epsilon)W<=M,
    (1-epsilon)W_pi<=M-T_pi,
    epsilon=(Q+4)/(Q b).

For sufficiently large n let Mbar=M/(1-epsilon), t_pi=T_pi/M. These are precisely the budgets of (1). The algebraic cancellation is exact:

    M(1-(t_0+t_1)/Q) = (delta-H)/Q.

Since M=O_d(delta+1), (1) with H_*<=H now gives

    n <= K_Q (delta-H) sqrt(H) + O_d(n^(5/6)).                 (6)

Indeed Q S>=n-O_d(n^(5/6)); the multiplicative normalization error is O_d(delta sqrt(H)/b), and the geometric remainder is O_d(delta H^(1/4)), both O_d(n^(5/6)). The maximum of (delta-H)sqrt(H) for 0<=H<=delta is attained at H=delta/3, with value 2 delta^(3/2)/(3 sqrt(3)). Consequently

    delta >= 3 (1/(2 K_Q))^(2/3) n^(2/3) - O_d(n^(1/2)).

This agrees with Section 1. The integer transition follows from Q/(Q-1)>sqrt(5)/2 exactly for integer Q<=9. The upper bounds are the already established explicit every-order constructions cited in Section 1.

## 4. Necessary asymptotic structure

For any extremizing sequence attaining C_Q, (6) must be asymptotically tight, forcing H/delta->1/3 and H_*/H->1. Also the ratio sqrt(K)/(1-t/Q) must tend to K_Q, since all errors are o(n).

* If 4<=Q<=9, the endpoint t=1 is the unique maximizer of the ratio bound in Section 2.4. The other endpoint is strictly smaller; convexity is strict on (0,1), and the linear estimate on [1,2] is strict after 1. Equality in (2) at t=1 requires {a_0,a_1}={0,1}. Therefore T/M->1, min(T_0,T_1)=o(delta), and T=(delta-H)/(Q-1)+o(delta). Effective short loads concentrate in one bipartition.
* If Q>=10, the unique maximizer is t=0, so T=o(delta). Thus the pure-long geometry is asymptotically necessary in the sense of effective short load (not an isomorphism classification).

The strict transition is a new consequence of using three packing duals simultaneously. No characterization of every optimal tree is claimed.

## 5. Reproduction, scope and priority

The [exact rational checker](../sims/p5-sharp-joint-dual-agent37.py) independently constructs all three primal/dual optima, verifies projected constraints, individual caps, split midpoint allocations, overlap charge and the scalar inequalities for Q=4,...,30. It passed 1,000 seeded weighted random cores, including 941 with positive doubly allocated midpoint mass, with a small-instance subset oracle; also all 30 pure-long sharp families k=1,...,30 (H up to 4500). For k=30, W=60, W_0=59, W_1=60, and D=1/2 after normalization; S^2/(H W^2)=5/4 exactly. The scalar proof is symbolic over real Q>=4, not inferred from these tests.

The source is Bujtas, Irsic Chenoweth, Klavzar and Zhang, 2026, Conjecture 6.2 (already disproved and separately reviewed in this repository). This theorem concerns the stronger quantitative companion, not a second resolution of that original conjecture. Scoped literature searches on 2026-12-01 for distance packing domination, trees and sharp radius-five deficit asymptotics located the source and related work but no matching formula. This is not exhaustive novelty certification. In-repository attribution: Agent 19 supplied both matching construction constants and the unrestricted midpoint dual; Agent 51 supplied core stability and an independent unrestricted geometry derivation. The three-budget joint estimate, cancellation of effective short load, matching universal constant and necessary parity concentration are the new contributions. Independent review must check the cited candidate dependencies as well as the new proof.
