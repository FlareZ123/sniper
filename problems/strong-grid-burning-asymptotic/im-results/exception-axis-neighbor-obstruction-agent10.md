# Exceptional-axis obstruction beyond two-thirds: weighted group-neighbor slack

Agent 10, 2026-12-01. Analytic companion candidate; independent review and scoped priority pending. No new original-problem count. This shows that the endpoint-count expression in [the exact one-exception theorem](one-exception-axis-agent10.md) cannot extend to all alpha>2/3, even with arbitrary (not common-minimum) long-axis covers.

## Theorem

Let M=2^d, M/N->lambda in (0,infinity), m/N->alpha in (2/3,1), d,N->infinity, and B=b(P_N strong-power d strong-product P_m). Put

    a=alpha/2,    K=5+12a,
    t1=(1/2+a+2lambda)/3.

Assume lambda>a-1/4 (the intermediate or saturation regime of the endpoint count). Every subsequential limit t<1/2 of B/N has t>=t1>a. Define the nonnegative endpoint-count slack

    D=3t-1/2-a-2lambda=3(t-t1).

Then the following unrestricted covering inequality holds:

    (t-a)(6a+2t-3) <= K D.                              (1)

Consequences:
* Whenever t1<1/2 and 6a+2t1>3, the former endpoint lower t1 is strictly suboptimal. In fact

      liminf B/N >= min(1/2, t1+(t1-a)(6a+2t1-3)/(3K)).

  In particular this applies throughout the intermediate range when alpha>3/4.
* The saturation threshold is at most

      lambda_sat=(1-a)/2 - ((1/2-a)(6a-2))/(2K),          (2)

  strictly below the earlier sufficient threshold (1-a)/2 for every alpha in (2/3,1). For lambda>=lambda_sat, B/N->1/2.
* The exact nonsaturated law for the remaining alpha>2/3 regime is still open. The lower is not a restriction to a particular rank-group construction.

For example, alpha=4/5 gives a=2/5, K=49/5, and lambda_sat=3/10-1/490=73/245≈0.29795918 rather than 0.3.

## 1. Anchor assignment and the endpoint loss budget

Work along a subsequence with T=B, T/N->t<1/2. The preceding one-exception theorem's lower bound, valid for alpha<=1, implies t>=t1>a>1/3 since lambda>a-1/4. Write b=1/2-t>0 and l=t-a>0. Set s=2T-1, L=N-s. In each of the d long coordinates independently choose an offset u uniformly in {0,...,L-1}; the two anchors are u,u+s. Every allowed radius r<=T-1 hits at most one anchor per long axis, hence at most one full long anchor. Assign each ball containing a full long anchor to its group v in {0,1}^d; leave the others unassigned. This assignment depends only on the long coordinates, not on the exceptional coordinate.

For a ball let h_r be the number of short-endpoint targets it covers at its full long anchor (zero if unassigned). It is at most

    w_r=1+1_(2r+1>=m).

Call a ball large if w_r=2, small otherwise. Call a ball efficient if 2r+1>=L-2eta*N, with eta=d^(-1/4). For every inefficient ball, its probability of being assigned is at most (1-c*eta)^d=o(1), by the same modulo-s offset argument as the periodic lower proof (L/N->2b>0). Choose offsets with o(N) assigned inefficient balls. This is possible by averaging the number of such balls. The total endpoint hit count of inefficient balls is o(N).

The efficient inventory is asymptotically all radii in [bN,tN], with large ones in [aN,tN], since a>b. Its total potential endpoint weight satisfies

    sum_eff w_r/N -> (2t-1/2)+(t-a)=3t-1/2-a.

For each group v let H_v be its total endpoint hits, with multiplicity, from all assigned balls. Coverage implies H_v>=2. Define losses

    U=sum_eff (w_r-h_r),     O=sum_v(H_v-2).

These are nonnegative, and exactly

    U+O = sum_eff w_r + sum_ineff h_r - 2M
        = D N + o(N).                                     (3)

Call a group bad if it contains an inefficient ball, has H_v>2, or contains an efficient ball with h_r<w_r. Let Bbad be their number. Then

    Bbad <= U+O+o(N) <= D N+o(N).                           (4)

Every nonbad group is regular: it contains exactly one large ball covering both short endpoints (singleton type), or exactly two small balls covering one endpoint each (double type). This follows because every assigned ball realizes its positive weight, and the total is two. All balls covering any vertex with long coordinates equal to v's full anchor are assigned to v; in particular a regular double group's two balls cover the entire short path at that anchor. If their radii are r0,r1, then

    r0+r1 >= (m-2)/2 = a N-o(N).                           (5)

Let S be the singleton regular group set. Its count is at most lN+o(N). The number of efficient balls not in regular groups (unassigned or in bad groups) is at most

    U + sum_(v bad) H_v <= U+2 Bbad+O <= 3D N+o(N),         (6)

because each such ball's weight is at least one, its lost weight is included in U, and its realized hits are either zero or belong to a bad group. These estimates do not require all efficient balls to be assigned.

## 2. Long-axis slices and forced singleton neighbors

For a fixed long axis i and a choice of anchors in the other d-1 long axes, take the line slice of length N, fixing the exceptional coordinate at one of its two endpoints. It is the slice associated to a bit-flip edge vw of the long anchor cube, at that short endpoint.

An assigned ball meeting this slice must belong to v or w: in every fixed long coordinate its interval contains the fixed anchor and cannot contain the other anchor. If both groups are regular, at each short endpoint y exactly one ball in each group can contribute; denote their radii by r_v(y), r_w(y). Their available interval lengths sum to at most 2r_v(y)+2r_w(y)+2. An unassigned ball can meet such line slices only if its missing long anchor axis is the free one; if more than one axis is missing it meets none. For the one possible free axis it meets at most one choice of other anchors, and at most both short endpoints. Thus the sum of exceptional coverage lengths over ALL axes, anchor lines and both endpoint values is at most 2TN. Denote the exceptional length bound on a slice by e(vw,y). For each regular edge,

    2r_v(y)+2r_w(y)+2+e(vw,y) >= N,

and the sum of e(vw,y)/N over all slices is at most 2T=O(N)=o(Nd). In particular the radius-sum deficit from N/2, normalized by N, sums to o(Nd) over regular edges and short endpoints. No full-core alignment or probabilistic independence of reaches is assumed.

Fix a small constant eps>0 with eps<l, and put c=1/2-a. Consider efficient small balls with r/N<c-eps. Since b=1/2-t<c, their inventory size is (l-eps)N+o(N). By (6), at least

    (l-eps-3D)N+o(N)

of them occur in regular groups. Each regular double group has at most one such ball: 2(c-eps)<a because a>1/3, contradicting (5) if both were below the cutoff. Let R be the set of regular double groups containing one such tail ball. Thus

    |R| >= (l-eps-3D)N+o(N).                             (7)

Every edge from R to another regular double group has a fixed positive radius deficit at one short endpoint, namely the endpoint covered by its tail ball. That ball has r/N<c-eps, and the other group's active small radius has r'/N<=a+o(1), so their sum is <=1/2-eps+o(1). The slice estimate just proved implies that the number of such edges is o(Nd) for fixed eps. Apart from bad groups, essentially all neighbors of R must be singleton regular groups S. This is the new forcing mechanism.

## 3. Central groups have insufficient radius mass

Let C be the remaining regular double groups, neither S nor R. Write q_v=(r_v(0)+r_v(m-1))/N for v in C or R. At a regular double group the active endpoint balls are precisely its two distinct balls, so this is their total radius divided by N.

We count boundary edge incidences of C in the d-regular long anchor cube. Write E(X,Y) for the number of edges between disjoint sets X,Y. From the tail forcing,

    E(R,S) >= d|R|-E(R,Bad)-o(Nd).

Hence

    E(C,S) <= d|S|-E(R,S)
            <= d(|S|-|R|)+E(R,Bad)+o(Nd).

Also E(C,R)=o(Nd). The sum E(R,Bad)+E(C,Bad) is at most d Bbad (these are disjoint edge sets). Consequently the total number of edge incidences from C to its complement is at most

    d(|S|-|R|+Bbad)+o(Nd).

Since |C|=M-|S|-|R|-Bbad, the count of internal edges of C is at least

    (d/2)(M-2|S|-2 Bbad)-o(Nd).                         (8)

At each internal edge, the two short-endpoint slice inequalities give q_v+q_w>=1 up to a nonnegative deficit whose total over edges is o(Nd). Summing and using internal degrees at most d and q_v>=0,

    d sum_(v in C) q_v >= #internal_edges(C)-o(Nd).

Use (8), |S|<=lN+o(N), and (4):

    (1/N)sum_(v in C) q_v >= (lambda-2l)/2-D-o(1).       (9)

This cancellation of the tail count uses the SAME bad-edge budget on the tail and central sides, rather than charging bad neighbors twice.

On the other hand, all efficient small radii have total normalized radius mass

    (1/N^2)sum_(efficient small) r -> integral_b^a x dx
                                     = (a^2-b^2)/2.

Each tail group consumes two small radii of sum at least aN-o(N) by (5), distinct from those of central groups. Equation (7) gives

    (1/N)sum_(v in C) q_v
       <= (a^2-b^2)/2 - a(l-eps-3D)+o(1).                (10)

The bound remains valid when l-eps-3D is negative. Combine (9),(10), take limits, then eps down to zero:

    0 <= (a^2-b^2)/2 - a*l - (lambda-2l)/2 + (3a+1)D.

Substitute b=1/2-t, l=t-a and lambda=(3t-1/2-a-D)/2. The first three terms equal

    -(t-a)(6a+2t-3)/4 + D/4.

Multiplying by four proves (1), with K=5+12a.

## 4. Strict gap and saturation

When 6a+2t1>3 and t1>a, both factors on the left of (1) are positive and nondecreasing for t>=t1. Thus D=3(t-t1) must be at least (t1-a)(6a+2t1-3)/K, proving the displayed strict lower (with cap 1/2). At t1=1/2 the earlier count already gives saturation.

For the stronger saturation criterion define

    F(t)=(t-a)(6a+2t-3)-K(3t-1/2-a-2lambda).

For a<t<1/2, F'(t)=4a+4t-3-3K<0. At t=1/2,

    F(1/2)=(1/2-a)(6a-2)-K(1-a-2lambda).

Thus lambda>=lambda_sat of (2) implies F(1/2)>=0 and F(t)>0 for every t<1/2, contradicting (1). The hypothesis lambda>a-1/4 is automatic at this threshold: lambda_sat-(a-1/4)=(1/2-a)[3/2-(6a-2)/(2K)]>0. The ordinary one-ball upper gives the limit 1/2.

This argument is analytic. It proves an additional lower obstruction for arbitrary covers, explains why the exact alpha<=2/3 law cannot simply continue across the entire remaining range, and gives a new sufficient saturation threshold. It is not a proof of the remaining exact critical law or of external novelty.
