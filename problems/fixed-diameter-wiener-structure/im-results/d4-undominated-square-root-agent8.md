# A square-root obstruction for undominated bare vertices at diameter four

Agent 8, 2 December 2026. **Analytic partial theorem; independent review and external priority pending.** This strengthens the [dominated-support and bipartite theorems](diameter-four-support-and-bipartite-agent8.md) for Conjecture 1 of Cambie, Jooken and Nadjafi-Arani, [arXiv:2611.41641v1](https://arxiv.org/abs/2611.41641). The general conjecture remains open. No verified distinct-original increment.

**Theorem.** There exist absolute constants c>0 and n0 such that any non-tree maximum-Wiener-index graph of order n>=n0 and diameter four contains at least c sqrt(n) bare roots having **no neighbor among the leaf-bearing supports** in its unique nontrivial block.

In particular, no sequence of cyclic extremizers can have o(sqrt(n)) such undominated bare roots. This includes every fixed number of exceptional undominated roots. The proof is entirely analytic and uses the prior one-nontrivial-block and height-reduction results. It does not settle graphs with a square-root or larger undominated set.

## 1. Notation and restricted-metric tree replacement

Let G be a cyclic diameter-four extremizer. By the source's one-nontrivial-block proposition and the [prior height reduction](weighted-core-replacement-agent8.md), its core B is 2-connected, and every attachment is a star. Let S be the leaf-bearing support roots, with weights w_t>=2 including root and its pendant leaves. Partition the bare roots into D (adjacent to S) and R (not adjacent to S). Put

    s=|S|, p=|D|, h=|R|, N=n-h, W_S=sum_{t in S} w_t=n-p-h.

All core distances below are the original distances in G (equal to distances in B). We have d(S,S)<=2, d(S,D union R)<=3, d(D union R,D union R)<=4. If S is empty, h=n and the asserted conclusion is immediate. If R is empty, the earlier dominating-support theorem strictly improves G to a tree. Assume both are nonempty; connectedness implies D is nonempty.

Choose any center a in D, choose s0 in S adjacent to a, and assign each u in D minus {a} to an adjacent support f(u), with f(u)=s0 whenever u is adjacent to s0. Build a depth-two tree T on the N vertices outside R: attach all supports to a, retain their pendant leaves, and attach each remaining bare vertex to f(u). Its branch sizes are

    b_t=w_t+|{u:f(u)=t}|,   sum b_t=N-1.

Write A=W(T)-W(G|_{V(G) minus R}), where the right term sums *original* distances on the indicated vertex subset, not distances in an induced graph. We recall the disjoint charge argument in a form that explicitly works for this restricted metric.

All noncenter pair distances weakly increase. For a support t not adjacent to a, its center-distance loss is at most 2w_t. If t adjacent to s0, use the pair of blocks at t and s0, which gains w_t w_s0>=2w_t. Otherwise choose a common neighbor x_t of t and s0 (distance between supports is at most two). It is not a and cannot belong to R. If x_t is a support, the pair of blocks at t and x_t gains w_t w_x_t>=2w_t. If x_t is bare, it is assigned to s0; its pair with the block at t gains 2w_t. Use one such pair per affected support. The pairs are distinct: a support witness is s0 or its neighbor, with a nonadjacent target in the latter case; bare witnesses are all assigned to s0.

For each noncenter bare u with d(a,u)>2, its selected support t=f(u) is not adjacent to a and is not s0. Use the same witness x_t. If support, its old distance to u is at most two, and new distance is three, giving gain >=w_x_t>=2. If bare, it is in branch s0 and the old distance is at most two versus new four, giving gain >=2. These charges pay each center-u loss of at most two. They are distinct from each other and from the support charges, by the branch-s0 distinction. All other gains remain available. Thus

    A>=0.                                                    (1)

This proof only uses the stated original-metric bounds and adjacency paths for two supports, whose witnesses are retained; it does not assume the graph induced by the retained vertices is connected or has diameter four.

We also need a quantitative surplus. Put E=e(D,R). Every noncenter u in D has degree at least two in B, so after using its assigned support edge, it has at least one other incident edge. At most E of these incidences may be to R. There are consequently at least (p-1-E)/2 distinct extra edges with endpoints among S union D. These are unassigned S-D edges (gain 2w_t>=4), D-D edges within one branch (gain one), D-D edges between branches (gain three), or center-to-D edges (gain one). At most s can be used as support charges. Every other such edge retains at least one unit of gain: if used for a center-bare charge (at most two units), it is necessarily a cross-branch D-D edge or an unassigned S-D edge. Center edges are never used as witness charges. Therefore

    A >= (p-1-E)/2 - s.                                    (2)

No unweighted edge gains are counted twice.

## 2. Attaching the excluded vertices and tree stability

For each v in R set

    C_v=sum_{t in S} w_t (3-d(v,t)),
    L_v=sum_{u in D} (4-d(v,u)),
    C=sum_v C_v,   L=sum_v L_v,
    D_RR=sum_{unordered v,z in R}(4-d(v,z)).

All quantities are nonnegative, because v is not adjacent to S and support distances are at most three. In particular L>=3E. When adding v to a branch t as a new leaf, baseline distances from v to support roots are three, and to their leaves and all bare vertices are four. Relative to those baselines the actual new distances lose two per vertex in its selected branch and two for the center. Thus, if v is attached to a currently smallest branch, its net gain relative to original distances to already present vertices is at least

    C_v+L_v-2-2(n-1)/s.

The already attached R vertices contribute nonnegative baseline gain; any same-branch losses to them are included in the branch size. Applying this greedily to all h vertices gives, by extremality,

    A+C+L <= B0 := 2h(1+(n-1)/s).                         (3)

For large n the constructed trees have diameter four (at least two supports with leaves); a possible smaller diameter can alternatively be repaired by the source's strict tree-diameter monotonicity.

Let Delta(G)=4 binom(n,2)-W(G). The exact decomposition of deficit is

    Delta(G)=Delta(T)+A+h s+C+L+D_RR.                     (4)

Indeed the deficit from v to the block at t is 1+w_t(3-d(v,t)): the root contributes 4-d(v,t), each leaf contributes 3-d(v,t). Sum the remaining v-to-bare deficits and R-R deficits.

For an N-vertex depth-two tree with s branches of orders b_t, the edge-cut formula gives

    Delta(T)=N(s+1)-s-1+sum b_t^2.

Let F(N) be the minimum diameter-four tree deficit, and sigma=(N-1)/sqrt(N). By balancing branch sizes (integers differing by at most one), and choosing the integer s nearest sigma,

    F(N) <= 2(N-1)sqrt(N)+N+O(sqrt(N)).

The exact identity

    Delta(T)=2(N-1)sqrt(N)+N-s-1
              + N(s-sigma)^2/s + V,
    V=sum (b_t-(N-1)/s)^2                              (5)

shows any optimal diameter-four tree has s=Theta(sqrt(N)), then s=sqrt(N)+O(1). This also gives the matching lower bound up to O(sqrt(N)). At large N all optimal balanced branches have size >=2, so the exact-diameter requirement does not affect this estimate. For h=o(sqrt(n)), N=n-h, an optimal N-tree extended by adding h leaves to currently smallest branches proves

    F(n)-F(N) <= 3h sqrt(n)+O(h).                        (6)

Indeed each added leaf increases the deficit by at most s_N+1+2(n-1)/s_N+1, where s_N=sqrt(N)+O(1); this is 3sqrt(n)+O(1).

Suppose now, towards contradiction, that a sequence of cyclic extremizers has n tending to infinity and 1<=h=o(sqrt(n)). By (4), Delta(T)<=Delta(G)<=F(n) for every center and permissible assignment. Equations (5)-(6) imply, first by the terms Ns and (N-1)^2/s, that s=Theta(sqrt(n)); then

    s=sqrt(n)+O(sqrt(h+1)),
    V=O((h+1)sqrt(n)),
    b_t=(1+o(1))sqrt(n) uniformly in t.                 (7)

In particular w_t<=O(sqrt(n)). From (2)-(3), using L>=3E,

    p <= 2A+E+2s+1 <= 2B0+2s+1=O((h+1)sqrt(n))=o(n).  (8)

Thus the total support mass W_S=n-o(n).

## 3. Heavy support hypergraph and an almost universal bare hub

Define H={t in S:w_t>=sqrt(n)/2}, and let J0=S minus H be the light supports; let m=|H|, ell=|J0|. By (7), every light support needs at least sqrt(n)/3 assigned bare vertices for large n, so

    ell<=3p/sqrt(n)=O(h+1),   m~sqrt(n),   W_H=n-o(n).   (9)

The total weight of light supports is at most O(ell sqrt(n))=o(n). The heavy supports are independent in B: a heavy-heavy edge gains at least n/4 in T; at most O(sqrt(n)) of that can be used in a support charge (one pair, one charge), and center-bare charges never use support-support pairs. This would give A>=n/4-O(sqrt(n)), contrary to (3) and B0=O(h sqrt(n))=o(n).

For z in D union J0 let d_H(z)=|N_B(z) intersect H| and set

    M=sum_{z in D union J0} (d_H(z)-1)_+,
    q=max_{z in D union J0} d_H(z).

Every pair of heavy supports is at distance two and has a common neighbor among D union J0, since H is independent and R has no support neighbor. Hence the hypergraph of their neighborhoods covers all heavy pairs:

    m(m-1) <= sum_z d_H(z)(d_H(z)-1) <= q M.            (10)

Here is a refined gain count, valid for every center a in D and its tree. Count unassigned S-D edges to heavy supports from noncenter D, and all heavy-light S-S edges. Their total number is at least M-(d_H(a)-1)_+: every noncenter bare vertex with d_H neighbors has at most one assigned heavy neighbor, and light supports contribute all d_H edges. Each counted pair gains at least sqrt(n). The support charges can consume at most m-d_H(a)+ell of these pairs: a heavy support adjacent to a has no center loss, any other heavy support charges at most one pair, and each light support at most one. All center-bare charges together cost at most 2p. Thus

    A+2p >= sqrt(n) [M-m-ell+1_{d_H(a)>0}].             (11)

This counts each heavy-light edge once, each heavy-bare edge once; the two classes cannot overlap. By (3), (8)-(9), M<=m-1+O(h+1). Equation (10) gives q>=m-O(h+1). A vertex attaining q is adjacent to all but O(h+1) heavy supports, whose total weight is n-o(n).

Such a maximum-degree vertex cannot be a light support x. To see this, make x the tree center, keep S'=S minus {x}, remove its pendant leaves, and remove all bare vertices with no neighbor in S'. This removes the old R plus a set Z consisting of x's pendant leaves and the dominated bare vertices whose only support neighbor was x. Z is nonempty. Every z in Z is adjacent to x, hence has distance two to every heavy support adjacent to x (it has no direct neighbor in S'). The restricted-metric replacement from section 1 applies with center x of weight one and S' as supports: the original S'-S' distances are at most two, and any common-neighbor witness of two S' supports is retained unless it is the center, in which case that support has no center loss. All retained bare vertices other than the center are dominated by S'. We obtain a tree with no loss on retained pairs. Attach each removed vertex to a currently smallest branch. Each z in Z gains at least the mass n-o(n) of the heavy neighbors of x minus 2+2(n-1)/(s-1)=O(sqrt(n)); each old R vertex loses at most O(sqrt(n)). Thus one z already pays the total possible O(h sqrt(n))=o(n) loss from old R, and all other Z contributions are positive. This contradicts extremality.

We may therefore choose y in D attaining q, with J=N_B(y) intersect H of weight n-o(n). Choose y as center. If it has a neighbor u in D other than itself, for every t in J except f(u), the pair u with the support block at t gains at least w_t: old distance <=2 via y, new distance three. None of these gains is charged (t adjacent center, and u has old center distance one, so no support or center-bare loss of the relevant type). These pairs give A>=W_J-O(sqrt(n))=n-o(n), contradicting (3). If y has a neighbor v in R, then C_v>=W_J=n-o(n), again contradicting (3). Thus y has **no bare neighbors**. In particular d(v,y)>=3 for every v in R, since every neighbor of y is a support and no v in R is adjacent to a support.

Fix this center y, choose s0 in J, and make the assignment heavy-first: prefer s0 where adjacent, otherwise choose a heavy support if available, otherwise any adjacent light support. All previous inequalities apply.

## 4. Self-improving estimates force only boundedly many bad supports

Call a heavy support t good if t in J, it has no light support neighbor, and every neighbor z in D minus {y} has d_H(z)=1. Let g be the number of good supports and K=s-g.

For the selected center y, d_H(y)=q>0, so (11) gives

    epsilon := M-(m-1) <= ell+(A+2p)/sqrt(n).

We have epsilon>=0 by (10), and m-q<=2epsilon: since q M>=m(m-1), m-q<=m epsilon/M<=2epsilon. The noncenter hyperedge sum is

    M-(q-1)=epsilon+(m-q)<=3epsilon.

At most ell+2(M-(q-1)) heavy supports are adjacent to a light support (each degree-one light support contributes one; higher degrees cost at most twice d_H-1), and at most 2(M-(q-1)) heavy supports are adjacent to a noncenter bare vertex with at least two heavy neighbors. Therefore

    K <= 2ell+14epsilon
      <= O(1+(A+p)/sqrt(n)).                           (12)

For each v in R and each good t, a shortest v-to-t path of length at most three ends through a neighbor z in D minus {y}. It cannot end through any support (t has no support neighbors, by heavy independence and goodness), through R (no R-support edge), or through y (d(v,y)>=3). This z has d_H(z)=1 and d(v,z)<=2. Thus the chosen witnesses z for different good supports are distinct. Each contributes at least two to L_v. Every neighbor of v in D contributes at least one further unit, whether or not counted among the witnesses (its deficit is three). Hence

    L_v >= 2g+|N(v) intersect D|,
    L >= 2h(s-K)+E.                                     (13)

Set X=A+C+E>=0. Equation (2) gives p<=2X+2s+1; hence (12) and (7) sharpen to

    K <= c1(1+X/sqrt(n))                                (14)

for an absolute constant c1 along the sequence. From (3) and (13),

    X <= 2h[1+(n-1)/s-s+K].                            (15)

The crucial improvement is that the actual deficit (4), not merely (3), also yields

    Delta(G) >= Delta(T)+3h s-2hK+X.

By (6) and extremality,

    Delta(T)-F(N) <= 3h(sqrt(n)-s)+O(h)+2hK-X
                    <= 3h(sqrt(n)-s)+O(h)-X/2,          (16)

where the last inequality uses (14) and h/sqrt(n)->0. Equation (5), together with the upper estimate for F(N), gives the lower bound

    Delta(T)-F(N) >= c2 sqrt(n)(s-sigma)^2-O(sqrt(n))

for some c2>0 (since s~sqrt(n)). Because sigma=sqrt(n)+o(1) and h=o(sqrt(n)), comparison with (16) and X>=0 shows s=sqrt(n)+O(1), not just the weaker estimate (7). In detail, divide by sqrt(n), put z=s-sigma; the resulting inequality c2 z^2<=O(1)+o(1)|z| bounds z.

Now (n-1)/s-s=O(1). Combining (14)-(15) and absorbing the term 2c1 h X/sqrt(n) yields

    X=O(h)=o(sqrt(n)),   K=O(1).                        (17)

Thus g=s-O(1)~sqrt(n). This feedback step is why the theorem excludes the whole o(sqrt(n)) range rather than merely bounded h.

## 5. Final uncharged paths

Since C<=X=o(sqrt(n)) and every heavy support weight is at least sqrt(n)/2, no v in R can be at distance two from any heavy support. Every such distance is therefore exactly three.

Take any v in R. For each good t other than s0 choose a length-three path v-u-z-t. As in section 4, z is a noncenter dominated bare vertex with sole heavy neighbor t. The vertex u cannot be in R, since then d(u,t)=2; it cannot be a support, since v is undominated. It belongs to D and has **no heavy support neighbor**, since that would put v at distance two from a heavy support. Also u is not y (y has no bare neighbors).

By the heavy-first assignment, z is assigned to t (its only heavy neighbor), and u is assigned to some light support. They are in different branches, neither branch s0. Their old edge u-z becomes a pair at distance four, gaining three. These pairs are distinct for distinct t: the z are distinct and have a heavy neighbor, whereas all u have none. They cannot be support charges (both are bare), nor center-bare charges (a bare witness must belong to branch s0). All these gains survive the disjoint charges of section 1. Consequently

    A >= 3(g-1) = Omega(sqrt(n)),

contradicting (17). This completes the proof.

The sequential contradiction implies a uniform c>0 and n0: if no such constants existed, choose cyclic extremizers of orders tending to infinity with h/sqrt(n) tending to zero. The proof needs no explicit numerical cutoff.

## 6. Reproducibility and scope

[Exact diagnostic](../sims/d4_undominated_agent8.py), NetworkX and seed 20261202: 7,768 restricted-deficit identities, 39,216 replacement/extension and surplus comparisons, 14,080 light-hub reclassifications, 34,330 hypergraph charge checks, 1,433 good-support witness checks, and 1,856 structured examples exercising the final uncharged-edge branch, all PASS. The atlas sample uses up to 18 eligible support subsets per 2-connected core of order at most seven, four weight choices, all dominated center and initial-support choices. The structured examples ensure the final branch is actually tested (it was absent from sampled atlas cores). These computations check the exact bookkeeping, not the asymptotic argument.

The proof builds on the prior core and dominating-support results in this dossier, plus the 2026 source's one-block proposition and tree monotonicity. A scoped search did not locate the square-root undominated-root obstruction; comprehensive external priority and independent review remain pending. The 2019 diameter-four problem and the 2026 full fixed-diameter conjecture remain open. No verified original-problem count increment. Next target: a quantitative comparison when h is itself on the square-root scale or larger, or a proof that a near-optimal cyclic core cannot contain so many undominated roots.
