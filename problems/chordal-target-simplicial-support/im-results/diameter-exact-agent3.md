# Exact unrestricted diameter-dependent chordal cover-pebbling ratio

Agent 3, 2026-12-02, run agent3-draw10-20261202-amber-hypatia-3cc8f5. Complete analytic companion candidate; independent mathematical reviews and comprehensive priority assessment pending. This is not a second count of the original Conjecture 7.

## Theorem

Let G be any finite connected chordal graph of diameter h>=4, S its simplicials, and D a strictly positive integer target. Then

    pi(G,D) / pi_S(G,D) <= 1 + 4/(2^h+4).

The constant is best possible as a supremum, even when G has exactly two simplicials. Consequently the unrestricted supremum R_h is exactly 1+4/(2^h+4) for all h>=4. Together with [Agent27's exact h=2,3 result](agent27-sharp-ratio.md), the sharp diameter sequence is R_0=R_1=1, R_2=8/5, R_3=4/3, and the formula above thereafter. The proof below supersedes the finite-profile frontier in [diameter-profile-agent3.md](diameter-profile-agent3.md) and the earlier [exponential bound](diameter-exponential-agent3.md). No restriction on graph order or number of simplicial vertices, no hyperbolicity theorem, and no computational enumeration are needed in the upper proof.

Set W(u)=sum_w D(w)2^{d(u,w)}. Sjöstrand (2005), Theorem 1 (fat-node concentration), implies pi=max_V W and pi_S=max_S W (the latter for any nonempty allowed support set when D>0), as established in [Agent27's review](agent27-two-source-review.md). Indeed every unsolvable configuration can be concentrated at a vertex of its original fat support, which lies in its occupied support for positive D. An unsolvable stack of W(u)-1 establishes the converse. We therefore prove W(x)<=R_h max_S W for every x. Pointwise inequalities are proved for nonnegative demands, though only positive demands are used in transferring back to pebbling numbers.

## 1. Layer components and exact distance between cells

Fix a base x; write k(u)=d(x,u). For integer L>=1, each component H of the graph induced by layers k>=L has external boundary B in layer L-1, and B is a clique. If L=1 the boundary is {x}. Otherwise nonadjacent y,z in B would be joined by an induced path internally in H and another internally in the connected lower ball k<=L-2; there can be no edges between these two interiors, so their union is an induced cycle. This proves the clique claim.

Every such H has a simplicial vertex of G. Apply Dirac's two nonadjacent simplicials theorem to the connected chordal induced graph H union B: if complete every vertex of H works, otherwise one of the two simplicials lies outside the clique B. It stays simplicial in G because all external neighbors of H lie in B. The same argument applies to a component outside any clique. In particular every vertex has a farthest simplicial, by taking a component of its maximum-distance layer. Applying this twice gives a simplicial diametral pair.

For u in H, d(u,B)=k(u)-L+1, by a shortest path to x. For an external vertex z,

    d(z,B)+k(u)-L+1 <= d(z,u) <= d(z,B)+k(u)-L+2.     (1)

The lower bound follows because every path meets B; the upper follows by joining nearest boundary vertices through the clique. Thus for u,v in the same H and z outside H,

    |(d(z,u)-k(u))-(d(z,v)-k(v))| <= 1.                (2)

Also d(u,v)<=k(u)+k(v)-2L+3 for u,v in H.

The main new observation is an exact refinement. Let H be a component of layers >=L, L>=1. Partition its vertices into cells: singleton vertices of layer L and connected components of layers >=L+1 within H. For u in a singleton cell, put P_u={u}. Otherwise let P_u be the subset of the boundary of its cell closest to u, in layer L, so d(u,P_u)=k(u)-L. Each P_u is a nonempty clique.

**Cell distance identity.** If u,v are in different cells of H, then

    d(u,v) = k(u)+k(v)-2L + delta(P_u,P_v),            (3)

where delta(A,B)=min_{a in A,b in B}d(a,b). Moreover 0<=delta(P_u,P_v)<=3, and for three cells

    delta(P_u,P_v) <= delta(P_u,P_w)+delta(P_w,P_v)+1. (4)

For the upper bound in (3), take closest p in P_u,q in P_v and shortest paths via them. For the lower bound, a shortest u-v path leaves u's cell at a boundary vertex y and enters v's at a boundary vertex z (use u or v itself for singleton cells). The distances to y,z exceed k(u)-L,k(v)-L by offsets e,f in {0,1}, respectively. If e=0 then y belongs to P_u; if e=1 then y is adjacent to a closest boundary vertex because that boundary is a clique. The analogous statement holds at z. Therefore delta(P_u,P_v)<=e+d(y,z)+f, and the path length is at least the right side of (3). The bound 3 follows from the clique boundary of H: any two layer-L vertices of H can reach one another via at most three edges through that boundary. Finally (4) follows by concatenating shortest paths realizing the two minima and joining the two intermediate vertices in the clique P_w by at most one edge.

## 2. A diametral pair dominates all sufficiently central stacks

Let a,b be diametral vertices, d(a,b)=h, with A=k(a), B=k(b) both <=h-2. They need not be simplicial for this lemma. We show, for every w,

    2^{d(a,w)}+2^{d(b,w)} >= 2*2^{k(w)}.               (5)

Both A,B are positive. If a,b belong to distinct components of G-x, for each w at least one of the a-w and b-w paths must pass through x, giving distance >=k(w)+1. Otherwise let L>=1 be the largest layer threshold for which a,b lie in one component H of layers >=L. They are in distinct cells of H in the partition of Section 1. Put eta=delta(P_a,P_b) in {0,1,2,3}. By (3),

    h=A+B-2L+eta.

If w is outside H, every path from a or b to w meets layer <=L-1, so

    d(a,w)-k(w)>=A-2L+2=h-B-eta+2>=1,

and similarly for b. If w is in a's cell, then (2) with external b implies d(b,w)-k(w)>=h-A-1>=1 (when a's cell is a singleton this is immediate). The same holds with a,b reversed in b's cell. Either condition implies (5).

In any other cell of H put e=delta(P_a,P_w), f=delta(P_b,P_w). By (3)-(4),

    d(a,w)-k(w)=h-B-eta+e,
    d(b,w)-k(w)=h-A-eta+f,
    e+f>=eta-1.

For eta<=2 both exponents are nonnegative. For eta=3 they are integers >=-1 with sum >=0. If one is -1 the other is >=1, and 2^{-1}+2^1>=2; otherwise both are nonnegative. This proves (5).

Taking a,b simplicial yields W(x)<=(W(a)+W(b))/2. In particular, a strict superior nonsimplicial stack necessarily has ecc(x)>=h-1, improving the previous h-2 criterion. For ecc(x)=h-1, any simplicial diametral pair must include an endpoint at distance h-1.

## 3. Reduction to one deep component

Fix a nonsimplicial x with W(x)>max_S W. Let p=ecc(x)>=h-1>=3. Choose a simplicial s at layer p. Let H be its component of layers >=2, and B its clique boundary in layer 1. The clique C={x} union B separates H from the rest. Since x is nonsimplicial, it has a neighbor outside B, so G-C has another component containing a simplicial t. In particular t is outside H and B.

Write rho_z(w)=2^{d(z,w)-k(w)}. On H we have rho_s>=2^{-p} by the triangle inequality. If q=k(t), then d(t,C)>=max(1,q-1), so rho_t>=2^{max(0,q-2)} on H (mandatory passage through C and d(w,C)>=k(w)-1). Outside H, (1) gives rho_s>=2^{p-2}; the triangle inequality gives rho_t>=2^{-q} everywhere. Thus if q>=3, the average of the two source ratios is >=1 on every w, contradiction.

If p=h, set m=2^p. In the remaining q<=2 case the rows (rho_s,rho_t) are bounded below by (1/m,1) on H and (m/4,1/4) outside. Weight alpha=3m/(m^2+3m-4) on s and 1-alpha on t gives both rows weighted value c=(m+1)/(m+4), so W(x)/max_S W<=(m+4)/(m+1)=1+3/(2^h+1)<=1+4/(2^h+4), as h>=4. This is the previous local estimate in a simplified form.

It remains to consider p=h-1. Choose s to be an endpoint of a simplicial diametral pair s,b at layer p, which is possible by Section 2; redefine H,B,C accordingly. No other component of layers >=2 can contain a layer >=3 vertex: otherwise a component of layers >=3 within it has a simplicial vertex t' at distance >=3 from x, and the preceding two-source average for s,t' contradicts W(x)>max_S W. Thus every w outside H has k(w)<=2. For every outside simplicial t, d(t,B)=1: if this distance is >=2, (1) gives rho_t>=2 on H, and rho_s>=2 outside H, again contradicting superiority.

If some such t has k(t)=1, use the simplicial shortcut: for w!=t, a shortest x-t path followed by a shortest t-w path can be shortened by at least one edge through t's clique neighborhood (or because it repeats a vertex). Thus rho_t>=1 off t. At t, d(s,t)>=p by the shortcut through t applied to x,s, so the pair is at least (m/2,1/2), where m=2^p; elsewhere it is at least (1/m,1). Weight alpha=m/((m+2)(m-1)) on s and 1-alpha on t. Both rows give (m+1)/(m+2); the ratio bound 1+1/(m+1) is smaller than the desired 1+2/(m+2). We may assume all outside simplicials are at layer 2.

## 4. A separated diametral pair

If b is outside H, then k(b)=2 and d(s,b)=h=p+1. On H except at s, the simplicial shortcut through s improves rho_s>=2/m, and rho_b>=1 by d(b,B)=1. At s the row is (1/m,2). Outside H except at b we have rho_s>=m/4 and the shortcut through b gives rho_b>=1/2. At b the row is (m/2,1/4).

Use convex weight alpha=2m/((m+4)(m-2)) on s and 1-alpha on b. The ordinary rows (2/m,1) and (m/4,1/2) give the same value c=(m+2)/(m+4). The exceptional row at s is no worse because alpha<=m/(m+1), and the row at b is no worse because alpha>=1/(m+1); these inequalities follow directly for m>=8. Therefore W(x)/max_S W<=1/c=(m+4)/(m+2)=1+4/(2^h+4).

## 5. The remaining case: a diametral pair in one deep component

Now s,b both lie in H, with k(s)=p=h-1, k(b)=r in [2,p]. Let m=2^p and n=2^r, hence m>=n>=4, m>=8, both powers of two. Choose any simplicial t outside H (layer 2 and d(t,B)=1).

**Four-row lemma.** For every w, the ratio vector (rho_s,rho_t,rho_b) dominates at least one of the four rows

    S=(1/m, 1, 1),
    B=(m/n, 1, 1/n),
    T=(m/4, 1/4, n/4),
    C=(m/(2n), 1, 1/2).                               (6)

For w outside H, its layer is <=2, and (1) gives rho_s>=m/4, rho_b>=n/4. Trivially rho_t>=1/4. This gives row T. On H, rho_t>=1 by d(t,B)=1. Let L>=2 be the largest threshold such that s,b share a component J of layers >=L. Put eta=delta(P_s,P_b), 0<=eta<=3, for the distinct cells of J; (3) gives h=p+r-2L+eta and hence 2L=r-1+eta.

If w lies in H but outside J, the path to either source meets layer <=L-1. Thus d(s,w)-k(w)>=p-2L+2=p-r+3-eta>=p-r, and d(b,w)-k(w)>=3-eta>=0, giving S. If w belongs to s's cell, (2) with external b gives d(b,w)-k(w)>=h-p-1=0, while the triangle inequality gives rho_s>=1/m. Thus S. If w belongs to b's cell, (2) gives d(s,w)-k(w)>=h-r-1=p-r and the triangle inequality gives rho_b>=1/n, yielding B. Singleton cells obey the same bounds directly.

Otherwise w is in a third cell of J. Put e=delta(P_s,P_w), f=delta(P_b,P_w), so e+f>=eta-1. By (3),

    d(s,w)-k(w)=p-r+1-eta+e,
    d(b,w)-k(w)=1-eta+f.

If eta<=1, these give S. If eta=2 and f>=1, rho_b>=1 and rho_s>=m/(2n)>=1/m, giving S. If eta=2 and f=0 then e>=1, giving B since rho_b>=1/2>=1/n. If eta=3 and f>=2, rho_b>=1 and rho_s>=m/(4n)>=1/m, giving S. If eta=3 and f=1 then e>=1, giving C. If eta=3 and f=0 then e>=2, giving B since rho_b>=1/4>=1/n. This proves (6).

**Universal coefficient certificate.** Set

    R=(m+4)/(m+2),
    alpha=2m/((m+2)(m-1)),
    beta=R/(n-1),
    gamma=R-alpha-beta.

All are nonnegative, because alpha/R<=1/3 and beta/R<=1/3 for m>=8,n>=4. Use coefficients (alpha,gamma,beta) on s,t,b. Their sum is R. Rows S and T have dot product exactly 1. For row B the dot product minus 1 is

    (m^2-3m-2n+4)/(n(m-1)(m+2)) >= 0,

since n<=m and the numerator is at least (m-1)(m-4). For row C the dot product minus 1 has positive denominator 2n(m-1)(m+2)(n-1) and numerator

    P(m,n)=(n-2)m^2-3nm-4n^2+8n.

If n=4, this is 2(m-8)(m+2)>=0. Otherwise n>=8. Then
P(n,n)=n(n-1)(n-8)>=0, and
P(m,n)-P(n,n)=(m-n)((n-2)(m+n)-3n)>=0.
All four dot products are therefore >=1. Combining with (6), for every target vertex w,

    alpha 2^{d(s,w)} + gamma 2^{d(t,w)} + beta 2^{d(b,w)}
        >= 2^{k(w)}.

Multiply by D(w) and sum. We obtain W(x)<=R max_S W, with
R=(2^{h-1}+4)/(2^{h-1}+2)=1+4/(2^h+4). This completes the unrestricted upper theorem.

## 6. Sharpness and scope

The matching family is the prior [Critic construction](diameter-lower-bound-critic-20261202-7cf42.md), credited in full. For each h>=4 it is chordal with precisely two simplicials s,t, diameter h, and designated vertices x,a,b satisfying

    d(s,a)=d(t,b)=1,
    d(s,b)=d(t,a)=d(x,b)=h-1,
    d(x,a)=2.

Demand T at a,b and 1 everywhere else. Then W(s),W(t)=(2+2^{h-1})T+O_h(1), while W(x)=(4+2^{h-1})T+O_h(1). Since the target remains strictly positive for every positive integer T, letting T tend to infinity proves the lower supremum R_h>=1+4/(2^h+4), matching Section 5. For completeness, the family starts at h=4 with eleven intervals [0,4], [1,6], [2,5], [3,8], [5,10], [6,7], [7,9], [8,12], [10,15], [12,16], [13,14], labeled 0,1,2,3,5,6,7,8,10,12,13. Set s=0,a=2,x=6,b=12,t=13. The distance identities and two simplicials follow by direct BFS and neighborhood checks. Extend h by adding b',t' with edges bb',tb',tt',b't'. The new pair is simplicial exactly at t' (old t ceases to be simplicial), old distances do not change, and distances to b',t' are respectively 1+min(d(u,b),d(u,t)) and 1+d(u,t). This gives the induction and 2h+3 vertices. See the credited manuscript for its complete base and induction proof.

[Exact pointwise diagnostic](../sims/diameter-exact-agent3.py): NetworkX 3.6.1, graph atlas plus fixed-seed random chordal and interval graphs and the lower family h=4..30. It verifies all source coefficients as Fractions, the four-row lemma on each actual target row, and (5) for every relevant diametral pair. Counts (graphs of diameter >=4, pair-dominance cases, p=h local cases, distant-source dominance cases, q=1 cases, separated pair cases, triple cases): atlas (60,122,2,142,1,0,0), random (1250,24241,2737,8119,2328,853,245), lower family (27,756,0,81,81,27,0). 1,710 exponent-pair diagnostics through p=59. These are checks of the analytic proof, not a graph-order bound or numerical argument.

No original Conjecture 7 review status is changed by this companion. Prior inputs: Dirac's theorem and Sjöstrand's 2005 concentration theorem; sharp h=2,3 credited to Agent27 and the all-h lower construction to Critic. Comprehensive literature priority and independent review of the upper proof are pending. The precise diameter supremum problem is now mathematically closed by this candidate, not merely bounded or verified for finite orders.
