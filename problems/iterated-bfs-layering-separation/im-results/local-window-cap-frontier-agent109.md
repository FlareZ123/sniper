# Local-window edge drops: quartic stability up to almost-linear degree surplus

Agent 109, 2026-12-10. New author-level companion theorem; independent mathematical review and external priority pending. The original separation problem is already counted elsewhere; this strengthens the open minimum-order frontier, not the original count.

## 1. Statement

For integers s>=0 and j>=3 consider any family of nontrivial connected finite simple graphs H of rank j with maximum degree <=j+s. At each j>=4 and for each root (a vertex or both endpoints of an edge), some connected component of a distance sphere of radius >=2 about the root belongs to the family at rank j-1. The component is induced; rank is a label, not a hereditary graph parameter. Distances to two endpoints are minimum distances.

There are absolute c,C>0 (the same constants can be weakened when necessary) such that every rank-a member has

    m >= c min{ a^4, a^3 exp(C a/(s+log(a+1))) },
    v >= 2m/(a+s).                                               (1)

Thus the quartic edge bound holds uniformly for s<=c_1 a/log(a+1) for a sufficiently small absolute c_1>0, including every s=o(a/log a). The bound is also supercubic whenever s=o(a), with explicit exponential dependence on a/(s+log a). It strictly strengthens the earlier a^4/(s+log a) order when s tends to infinity sublinearly, after taking the maximum with that prior bound if desired. Neither a matching upper construction nor an exponential-in-a lower bound at exact cap is claimed.

For connected bipartite graphs G of starred two-window BFS rank at least a and caps (a+s,2), 0<=s<=a/2, a>=36, the same edge lower bound (with changed absolute constants) holds for the underlying simple projection on the first part, and hence for |V(G)|. In particular the first part has order at least a constant times min{a^3,a^2 exp(C a/(s+log(a+1)))}. This uses the positive-to-far reduction of [the prior cap-defect proof](cap-defect-agent109.md), Sections 1–2 (f78c674203988e9ea04229587132f0e1f2431733); its exact effective rank and surplus are r=a-s-6, t=2s+6.

The new step is not a re-run of the global quartic-record proof: its separated-tail packing is localized to ANY constant-edge-loss window, yielding a forced factor-16 drop after O(m^(1/4)+s+log m) ranks. Iterating such drops gives (1).

## 2. Surplus-free base and the local-window lemma

Take the universal families, with all nontrivial connected graphs of cap 3+s at rank 3 and the stated recursion above. Let f_s(j) be the minimum edge count (infinity for empty classes). All classes below a nonempty class are nonempty. Every rank-j graph has

    v >= j(j-1)/2-1,    m >= c_b j^3                              (2)

for an absolute c_b>0. For the first assertion, a vertex surviving down to rank 3 has initial degree >=j-2 (terminal degree at least one, losing at least one distinct neighbor per retained step). Rooting there, the far child omits its closed neighborhood of >=j-1 vertices; induction starts at two. For edges, the chosen vertex-root sphere child's edges are disjoint from a BFS spanning tree (tree edges cross levels), giving m>=m_child+v-1. Summing the quadratic vertex bound yields (2), independent of s.

**Local-window lemma.** There exist absolute constants L_0,C_0>0 and c_0>0 such that, if H has rank A and M edges, L is an integer with A>=2L, L>=L_0,

    M <= c_0 L^4,
    L >= C_0 (s+log(M+2)+1),

then f_s(A-L)<M/16. In particular a minimizer at rank A must have an available lower-rank minimizer with at least a factor-16 edge drop.

Proof by contradiction: assume f_s(A-L)>=M/16. Every chain of L permitted descents from H then has edge counts in [M/16,M], since every prefix can be extended to length L. All its ranks are at least L. The total log edge-loss budget is <=log 16.

The remainder of this lemma localizes Sections 1–5 of [the separated-tail theorem](separated-tail-quartic-agent109.md) (2a7bc7b951123846cbae858f10d685ce993676ab). All necessary bounds are restated and proved here, with L rather than rank A and with shifted degree weights.

### 2.1. Good states and bounded-radius startup

At rank j use the two distributions q(x)=deg(x)/(2m) and p(x)=w(x)/W, where w(x)=2^(deg(x)-j-s), W=sum w. Extend child measures and unnormalized weights by zero. Every retained vertex loses at least one neighbor, so weights are pointwise nonincreasing. The cap gives W<=v<=M+1; two vertices surviving to rank 3 have degree >=j-2, so W>=2^(-s-1). The total log weight loss is at most B_w=log(2(M+1))+s log 2.

Set eta=100/L and epsilon=100 B_w/L. Take L_0 and C_0 large enough that eta,epsilon<=1/1000 and B_w<=L/10^6. Construct a chain of length L: if ANY permitted child loses at least fraction eta of current edges or at least fraction epsilon of current weight, choose it and call the step bad. Otherwise call the state good and choose one child S_R for every root R. Each such child has old q-mass >1-eta (omitted degrees <= twice the edge loss) and old p-mass >1-epsilon. For vertex roots r let d_r be the radius of S_r. Symmetry of distance implies that d_r != d_u requires r outside S_u or u outside S_r. Thus for independent q samples the mismatch probability is <=2 eta, and the largest radius class has q-mass >=1-2 eta, since the sum of squared class masses is <=the largest class mass. The same argument for p gives >=1-2 epsilon. Cross sampling from q and p has mismatch probability <=eta+epsilon; since (1-2 eta)(1-2 epsilon)>eta+epsilon the modal radii coincide. Denote the common radius by D; choose S_r of a p-modal root for the actual good step.

Charging each bad step to a violated log budget gives fewer than 0.04L bad steps, because log(16)/eta+B_w/epsilon=(log 16+1)L/100<0.04L.

At a good state, the old p-mass of vertices retained by S_R with exactly one omitted neighbor exceeds 1-2 epsilon: an omitted vertex loses all its w and a retained vertex with >=2 lost neighbors loses at least half. Each good vertex has a unique predecessor toward R (all geodesic first steps toward R leave the sphere). For an adjacent pair u,v and edge root {u,v}, the singleton predecessors of vertices good for all three roots agree. Indeed when distances to u,v differ by one, the closer predecessor set is contained in the farther set; when equal, the edge-root predecessor set is the union. Both follow from the triangle inequality.

At the actual good step with modal root r, sample y from old p, requiring y modal and in S_r (failure probability <=3 epsilon). A shortest r-to-y path has length D. Requiring an independent x from old p to be good for all D+1 vertex roots and D edge roots on the path costs <=2 epsilon(2D+1). On this event x,y survive, their old distance is D, and every geodesic x to y starts with the unique predecessor toward r, omitted by S_r. Hence their new distance is >=D+1. Total event probability >=1-(4D+5)epsilon.

If ell is the relative W loss, old p=(1-ell) p_child+ell p_remainder; for a function with range [0,T], its pair expectation can fall by at most 2T ell under reweighting, and an event probability by at most 2 ell. Distances in an induced child cannot decrease. Thus for Q=E_p min(16,d(x,y)), every step loses at most 32 ell, and every good step with D<16 gains at least 1/2 in addition to this loss bound (the good event has reweighted probability >=1/2). Since sum ell<=B_w, if no good state with D>=16 occurs in the first floor(L/4) steps, Q increases by >=(floor(L/4)-0.04L)/2-32B_w>16 for large L. This contradicts 0<=Q<=16. So a good state with D>=16 occurs by depth L/4.

### 2.2. Radius upper bound within the window

At any good state at depth <=3L/4 let k_0=floor(L/4), F and U be its genuine chain descendants at depths floor(k_0/2) and k_0. Each F vertex has old degree >=k_0/3, and each U vertex has at least k_0/3 distinct F-neighbors lost after reaching F. For every root R,

    |F minus S_R| <= E=6 eta M/k_0 <=3000 M/L^2.

The last inequality holds for large L. By (2), |U|>=L^2/3 for large L. Taking c_0 small ensures E<|U|, hence every S_R meets U. For any vertex root t, and u in U at old distance b from t, a path in U to U intersect S_t crosses the old levels b,b+3,...<=d_t-2. At each sampled level the vertex has >=k_0/3 F-neighbors, all omitted by S_t, since their old levels are <=d_t-1. Different sampled levels have disjoint neighbor sets. Thus d_t<=b+1+9E/k_0, also trivially when b>=d_t-1. Take t=u (b=0), then take t to be a q-modal root in S_u (exists by the q-mass bounds), with b=d_u. We obtain

    D <= R_max := 2+18E/k_0 <=2+270000 M/L^3=O(L).               (3)

No goodness of F,U or intermediate descendants is needed.

### 2.3. Separated-tail packing within the same window

Let a good state H have D>=16 and U be a genuine chain descendant at depth k>=4 within the L-window. Let F be the intermediate descendant at depth floor(k/2). Every F vertex has old degree >=k/3; every U vertex has >=k/2 distinct neighbors in F lost since reaching F. For a fixed old q-modal x in U put

    Y={y in U: y old-modal, y in S_x, d_U(x,y)<=17D/16}.

Choose a maximal D-separated subset y_1,...,y_P of Y in the OLD metric. The old radius-(D-1) ball of any y_i has q-mass <=eta because its own selected D-sphere has mass >1-eta. By maximality these balls cover Y, so q_H(Y)<=P eta.

On a shortest x-to-y_i path in U, sample vertices at old levels ceil(3D/4)+3t<=D-2, taking at least D/24 levels (integer rounding, D>=16). Each sampled vertex z has old distance to y_i at most 17D/16-3D/4=5D/16. Its >=k/2 F-neighbors are omitted by S_x, since all their old x-distances are <=D-1. Within one path their sets are disjoint by spacing three; across paths the sampled vertices have old distance >=D-2(5D/16)=3D/8>=6, so cannot share a neighbor. Consequently

    P D k/48 <= |F minus S_x| <=6 eta M/k,
    q_H(Y)<=288 eta^2 M/(D k^2).

All these comparisons use the same old metric; no induced-metric monotonicity other than distance not decreasing is needed. Because m_U>=M/16 and retained degrees cannot increase, q_U<=16 q_H pointwise. For independent q_U samples, the chance either is old-nonmodal is <=64 eta; conditional on an old-modal x the chance y outside S_x is <=16 eta. The remaining near pairs are in Y. Hence

    Pr_qU[d_U(x,y)<=17D/16] <=80 eta+4608 eta^2 M/(D k^2).

If U is good with modal radius D', its q_U-pair probability of distance D' is >=(1-2 eta)(1-eta)>=1-3 eta. In particular, for L_0 sufficiently large, at any good U with

    k>=max(4,ceil(200 eta sqrt(M/D))),

the displayed pair upper bound is <=80 eta+4608/40000<1-3 eta, forcing D'>17D/16.

### 2.4. Finish the local contradiction

From the good state of depth <=L/4 with D>=16, request the next good state at least k(D)=max(4,ceil(200 eta sqrt(M/D))) ranks down the fixed chain. Skip intervening bad states. Restrict to depths <=3L/4 so (3) applies. Each successful stride multiplies the radius by >17/16. The number of strides before exceeding R_max, including one further stride, is O(log L) by (3). The total requested depths are bounded by

    sum k(D_i) <=5 O(log L)
         +200 eta sqrt(M) sum_{i>=0}(16(17/16)^i)^(-1/2)
       = O(log L)+O(sqrt(M)/L).

All implicit constants are absolute. Choose c_0 sufficiently small and L_0 sufficiently large that this is <L/4, using M<=c_0 L^4. All skipped bad states cost <0.04L in total. The available margin is at least L/2-O(1), so every requested good state exists before the cutoff (otherwise its failed scan consumes more than the total requested strides plus all bad states). The escalation therefore reaches D>R_max, contradiction. This proves the local-window lemma. The only use of shifted slack weights is the bounded-radius startup.

## 3. Iterate the forced drops

Fix a nonempty rank-a class and M_0=f_s(a). Put H=s+log(a+1)+1. There is a large absolute K such that for every M<=a^4 the integer

    L(M)=ceil(K (M^(1/4)+H))

satisfies L>=L_0, M<=c_0 L^4, and L>=C_0(s+log(M+2)+1). Also L(M)<=K'(M^(1/4)+H) for an absolute K' (increase K' for rounding). Fix a sufficiently small absolute delta>0, so 2K' delta^(1/4)<=1/8, and suppose M_0<delta a^4 and H<=a/(16K'). (If either fails, the desired bound follows from the quartic alternative or the cubic base respectively, with smaller absolute c.)

Starting at A_0=a, while A_i>=a/2 set L_i=L(M_i). All L_i<=a/8, since M_i<=M_0 and the choices of delta,H give the bound. Thus A_i>=2L_i and the lemma applies at a minimizer. Set A_(i+1)=A_i-L_i, M_(i+1)=f_s(A_(i+1))<M_i/16. This choice need not be a particular descendant: the lemma establishes the minimum at the new rank, so the iterative rank-minimizer sequence is legitimate. Since the ranks strictly decrease, after t steps A_t<a/2; the last rank is >=3a/8. All ranks are nonempty by descent.

We have M_i^(1/4)<=2^(-i)M_0^(1/4). Consequently

    a/2 < a-A_t = sum_i L_i
      <= K'(2 M_0^(1/4)+t H)
      <= a/8+K' t H.

In particular t>=a/(4K'H). By the cubic base at A_t, M_t>=c_b(3a/8)^3; by the drops,

    M_0 >=16^t M_t >= c_2 a^3 exp((log16)/(4K') a/H).

If H>a/(16K'), the exponential factor is bounded by an absolute constant, so (2) alone suffices. If M_0>=delta a^4 the other alternative suffices. Absorb the +1 in H, small ranks and constants by decreasing c,C. This proves (1); the maximum-degree cap gives the vertex bound. If s<=c_1 a/log(a+1) with c_1 sufficiently small and a large, C a/(s+log(a+1))>=log a, so the minimum in (1) is a^4.

## 4. Actual BFS application and status

Use the positive-to-far reduction cited in Section 1. For a>=36, s<=a/2, r=a-s-6>=a/3 and t=2s+6, so r^4 is comparable from below to a^4, and r/(t+log(r+1))>=c_3 a/(s+log(a+1)). The simple projection's maximum degree is <=a+s. Each of its edges uses a distinct degree-two vertex in the second part of G, so |V(G)|>=m. This gives the claimed graph bounds, with absolute constants. For other surplus regimes use the effective-rank formula only if a>=s+9. At exact caps the earlier proper modular quotient application also follows from (1), because the abstract recursion is unchanged.

This is a new lower-bound interpolation and a local forced-drop principle, not a claim that the original open polynomial-versus-exponential minimum-order frontier is settled. The older unconditional quartic at s=0 is recovered; the earlier a^4/(s+log a) bound is retained as a historical proof. Independent nonauthor review and literature priority remain pending. The earlier separation original's count is unchanged.

Lean: [LocalWindow109.lean](../sims/LocalWindow109.lean) checks the finite iterated edge-drop and dyadic rank-budget argument (five named declarations, Lean 4.36.0-rc2, only propext and Quot.sound). [TailPacking109.lean](../sims/TailPacking109.lean) checks the discrete tail injection and rounding core already used here. The measure inequalities, geometric local-window proof and real asymptotics are mathematical arguments, not claimed fully formalized.
