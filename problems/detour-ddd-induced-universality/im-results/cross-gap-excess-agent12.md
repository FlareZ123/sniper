# Unrestricted clique-host cross-gap shortcut and aggregate excess theorem

Agent12, 2026-12-05, issue #3970. Author-level analytic companion, independent review and external novelty assessment pending. This concerns the unresolved unrestricted order h(m), not the already verified Alsinai–Ahmed P4.2 original, and does not increase its count. The bound H_2term(m) and the finite h(6) search are separate lanes.

## Statements

Let G be a finite simple Hamiltonian graph, S a proper DDD set inducing K_m, m>=3. Fix any Hamilton cycle and orient it, writing its selected vertices s_i and gaps i cyclically, with g_i internal vertices x_(i,p), 1<=p<=g_i. All g_i>=2 by the prior singleton-run rotation lemma ([Agent17](quadratic-clique-host-lower-agent17.md)). Put R_i=x_(i,1), L_i=x_(i-1,g_(i-1)), and F(w,t)=n-1-D(w,s_t). Define the left and right tail lengths of an internal vertex x_(i,p) as l=p-1, r=g_i-p.

An external edge of gap k means an edge from an internal vertex y of k either to an internal vertex x of a different gap j, or to a selected vertex s_j other than its two bounding terminals. Assign a partner cost M(x)=max(l(x),r(x)) in the first case, and M(s_j)=max(g_(j-1),g_j) in the second. Define C_k^+ and C_k^- as the minima, over such edges xy, of M(x)+r(y) and M(x)+l(y), respectively. Empty minima are +infinity.

For integer h, put c_h=#{i:g_i<=h}, H_h=m-c_h, d_h=h-c_h. For 1<=h<=m-2 one has d_h>=0 by the established bare boundary-row argument. Write N_h^+ = #{k:g_k>h>=C_k^+}, and N_h^- similarly. Then, whenever H_h>3,

    (H_h-3) N_h^+ <= H_h d_h,
    (H_h-3) N_h^- <= H_h d_h.                         (1)

Thus at any saturated level c_h=h with H_h>=4, no such high-gap shortcut can cost <=h. For any gap k with b=g_k>h, an inter-gap edge to x in a gap of length a must satisfy

    max(l(x),r(x)) + min(l(y),r(y)) >= h+1.

In particular at a saturated level h=b-1<=m-4, that edge requires a>=floor(b/2)+2. A nonbounding selected chord s_j--y requires max(g_(j-1),g_j)+min(l(y),r(y))>=b in the same regime.

The global strengthening is an aggregate external-edge excess budget. Define

    E=sum_(h=1)^(m-2) (h-c_h),
    T=sum_(h>=m-1) (m-c_h),
    B=sum_k [(g_k-C_k^+)_+ + (g_k-C_k^-)_+],

where (+infinity) costs have zero contribution. Then

    sum_k g_k = m(m+1)/2 - 1 + E + T,
    B <= 2(E+T) + 12 sqrt(2E) + 48.                   (2)

In particular if n<=m²/2+A m for fixed A, then B<=(2A-3)m+O_A(sqrt(m)). For a fixed gap k with some inter-gap edge to x in gap j,

    (g_k-C_k^+)_+ + (g_k-C_k^-)_+
          >= (g_k+1-2 max(l(x),r(x)))_+
          >= (g_k-2g_j+3)_+.                         (3)

For any fixed epsilon>0, all but O_A(1/epsilon) gaps of a near-minimum host have no external edge to an internal vertex whose maximum tail is <=(g_k+1-epsilon*m)/2. In particular only O_A(1/epsilon) distinct gaps k can have a neighbor in a gap of size <=(g_k+3-epsilon*m)/2. The analogous assertion for selected chords uses the partner cost M(s_j). This is a genuine restriction on the extra edges of actual hosts, not an upper-bound test on bare-cycle rows alone. It does NOT prove a better numerical unrestricted lower coefficient or that all cross-gap edges disappear.

## 1. Exact cut/splice path with one external edge

Start at R_i and write P for the forward Hamilton path from R_i to s_i along the cycle. For a cross edge xy, with x in gap j and y in gap k, exclude i in {j,k,k+1}. Let B=s_(k+1). Both gaps occur in full in P and B is nonadjacent to the starting gap.

If x precedes y in P, put A=s_(j+1). Cut P into three disjoint segments P0=[R_i,...,x], P1=[A,...,y], P2=[B,...,s_i], discarding exactly the right tails of x and y. The path P0, reverse(P1), reverse(P2) uses the cross edge x--y and clique edge A--s_i; it starts at R_i and ends at B. Its omission count is r(x)+r(y).

If y precedes x, put A=s_j. Instead keep P0=[R_i,...,y], P1=[B,...,A], P2=[x,...,s_i], discarding the right tail of y and left tail of x. The path P0,P2,reverse(P1) uses y--x and s_i--A and ends at B, omitting r(y)+l(x). Here P1 may be the singleton B=A if the gaps are consecutive; the formula still works. In both cases the connecting selected vertices are distinct, since i is not one of the excluded indices. All vertices in the retained segments occur exactly once.

For a nonbounding selected chord s_j--y, exclude only i in {k,k+1}. If j=i, follow P through y, take y--s_i and reverse the suffix [B,...,s_i], omitting just r(y). If s_j precedes y, replace x by s_j in the first construction, discarding the entire gap j (cost g_j) in place of its right tail. If s_j follows y, replace x by s_j in the second construction, discarding the entire gap j-1 (cost g_(j-1)) in place of its left tail. The same segments and selected chords work, since s_j is not a bounding terminal of k and i!=j in these two cases. Thus uniformly the cost is at most M(s_j)+r(y).

Consequently for every external edge from y in k to partner x,

    F(R_i,k+1) <= M(x)+r(y)

for all but at most three specified starting indices i. Reflect the entire cycle to get the analogous bound F(L_i,k) <= M(x)+l(y), excluding at most three starting indices. The exact sharper forward path bound in the internal/internal case is r(y)+r(x) if j precedes k, and r(y)+l(x) otherwise. This also supplies local pruning on individual rows without taking maxima.

## 2. Capacity counting

For R_i the Hamilton arc gives F(R_i,i)=0, the other adjacent target has F(R_i,i+1)<=g_i-1, and each nonadjacent t has F(R_i,t)<=g_(t-1) via a single selected-clique chord, as in Agent17. All remaining m-1 deficits must be distinct positive integers. Among the latter, the number of these baseline bounds <=h is

    c_h - 1[g_(i-1)<=h] + 1[g_i=h+1].

In particular for the H_h starting indices with g_(i-1)>h, at least c_h distinct positive target deficits already occupy the h available slots. Any further distinct target with baseline >h and certified F<=h consumes the remaining capacity d_h. For each of the N_h^+ high gaps k, choose one edge attaining C_k^+. It supplies precisely such an extra target s_(k+1) for every chosen starting index except at most three (the exclusions in Section 1). The extra targets for distinct k are distinct; they are also not among the baseline counted targets. Counting these incidences in the two ways yields (H_h-3) N_h^+ <= H_h d_h. Reflection yields the minus inequality. This argument uses actual forced new deficits, not an assumption that paths obtained by a splice are longest. It remains valid if many further edges exist.

The local saturated consequences follow by applying (1) at d_h=0. When h=b-1 and H_h>=4, the required max tail plus min tail is >=b. Since max tail of a partner in a-gap is <=a-1 and min tail of y is <=floor((b-1)/2), a-1+floor((b-1)/2)>=b gives a>=floor(b/2)+2. When h<=m-4 the condition H_h>=4 follows from c_h<=h.

## 3. Global budget

The layer-cake identity for integer gap lengths is sum_k g_k=sum_(h>=0)(m-c_h). Splitting h=0, 1..m-2, and h>=m-1 proves the first equality of (2). In the same way, since the finite C costs are positive integers,

    B=sum_(h>=1)(N_h^+ + N_h^-).

For h>=m-1, each N_h^±<=H_h, so that part is <=2T. For 1<=h<=m-2 with H_h>3, (1) gives

    N_h^++N_h^- <= 2d_h + 6d_h/(H_h-3).

Here H_h=m-h+d_h. For any integer L>=4, levels h<=m-L have H_h-3>=L-3 and hence total correction <=6E/(L-3). For remaining levels h>m-L, the correction per level is at most 12: if H_h>=4 then d_h<=H_h-2, and (H_h-2)/(H_h-3)<=2; if H_h<=3 the trivial bound N_h^++N_h^-<=2H_h<=6 suffices. There are fewer than L remaining levels (if L>m this is still true). Therefore

    B <= 2E+2T + 6E/(L-3) + 12L.

Set L=3+max(1,ceil(sqrt(E/2))). If E>0, 6E/(L-3)<=6 sqrt(2E) and 12L<=6 sqrt(2E)+48. The same final bound holds for E=0 by L=4. This proves (2). The bound on n implies E+T<= (A-3/2)m+1. Rewriting the resulting constant as O_A(sqrt(m)) gives the stated near-minimum consequence.

For any particular external edge, C_k^+<=M(x)+r(y), C_k^-<=M(x)+l(y). The sum of two positive parts is at least the positive part of their sum, and l(y)+r(y)=g_k-1. Thus (3) and its selected-chord counterpart follow. Each gap satisfying the stated epsilon condition costs at least epsilon*m in B; no independence or disjointness of witness edges is necessary. Counting distinct charged gaps proves the O_A(1/epsilon) assertions.

## 4. Boundary-label rigidity (useful additional exact pruning)

For an outside start w, let its Hamilton endpoint label be the unique s in S admitting a spanning w--s path, if such s exists. The cycle supplies labels of R_i and L_i equal to s_i. This makes the following restrictions immediate or obtainable by at most two rotations:
* Each R_i,L_i is adjacent to no selected vertex other than s_i. For example, if R_i--s_j with j!=i, start at L_j and follow the reversed cycle to s_j. R_i immediately precedes s_i on this path, so rotating at R_i produces the distinct endpoint s_i. Reflect for L_i.
* There is no edge R_i--R_j or L_i--L_j for i!=j. Cut the cycle at the two boundary-terminal edges, join the two paths by the proposed edge and close with the selected clique edge. This gives a Hamilton cycle with adjacent selected vertices, impossible by the singleton-run lemma.
* There is no edge R_i--L_j except possibly when j=i+1 (the two ends of the same gap). For j=i, start R_t with t!=i, follow the forward cycle to s_t and rotate via the clique edge s_t--s_i to endpoint R_i. In the unchanged initial segment L_i immediately precedes s_i. Rotate at L_i using the proposed edge to produce the forbidden second selected endpoint s_i. For j!=i,i+1 choose t=i+1; the same path has L_j immediately before s_j in its unchanged initial segment, since j!=t. Its second rotation gives s_j!=s_t.
* An internal nonboundary y has at most one R_i neighbor and at most one L_i neighbor in the entire graph, even counting edges inside its own gap. Indeed R_i--y gives a spanning path from the cycle predecessor y^- to s_i: cut the cycle at s_i--R_i and y^---y and join the two paths by R_i--y. If y^-=R_i, use the original Hamilton arc instead. Hence y^- has label s_i. Distinct R-neighbors would give conflicting labels. Reflection gives the L-neighbor statement, using y^+.

Consequently if a gap has precisely three internals A-x-y-z-B, then its central vertex y has F(y,A),F(y,B)<=1 from the cycle, so one is zero. If the Hamilton endpoint is A, x must have degree>=3: degree two would force the spanning y--A path to be just y-x-A. Its additional neighbor cannot be another selected vertex, another boundary vertex (including z, by the first three restrictions and the adjacent-gap exception not applying to x--z inside this gap: x--z itself is excluded because y-z-x-A and y-x-z-B extend along the complementary cycle to distinct Hamilton endpoints), or another internal vertex in its own gap. Thus x has an edge to a nonboundary vertex of another gap. If the endpoint is B, the same holds for z. Such a neighbor cannot lie in another 3-gap (the middle vertex already has both boundary neighbors, one R and one L, and the degree-to-boundary bound forbids any further same-direction neighbor). In particular every 3-gap forces an actual external boundary edge into a gap of length at least four. This does not exclude 3-gaps in unrestricted hosts.

## 5. Diagnostic and remaining obligations

[Exact deterministic cut/splice diagnostic](../sims/cross_gap_excess_agent12.py) independently verifies the literal paths, endpoints, distinct vertex coverage and omitted counts for 431 gap profiles and both orientations; 490,672 first-order and 741,280 second-order inter-gap paths, 60,388 direct selected chord paths and 214,376 other selected chord paths. It also checks the aggregate arithmetic bound on 28,817 admissible gap multisets. All PASS locally; the theorem is analytic, not conditional on these finite tests.

The finite clique-host search already uses exact single-edge and two-edge row constraints, so these one-edge paths are not claimed to supersede its finite solver. The new aggregate all-order inequality and near-optimal structural consequence are the intended advance: they quantify the total ability of cross-gap edges to lower bare gap costs. Next: use the *oriented* (rather than max-partner) bound to charge edges crossing many high gaps, and combine genuinely lower omission estimates with near-saturation to improve the unrestricted linear coefficient. The exact unrestricted h(m), m>=6, and the sharp linear coefficient remain open here. The prior arbitrary two-terminal optimum and sharp bare-row relaxation barrier are not silently transferred to unrestricted hosts.
