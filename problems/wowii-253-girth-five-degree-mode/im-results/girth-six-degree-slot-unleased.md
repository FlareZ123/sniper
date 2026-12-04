# Girth-six degree mode: degree slots, pair deficits and three-star structures

Unleased mathematical handoff, 2026-12-04, complementary to issue #3195. Author-level analytic result, not a persistent-identity review, not a new original count. The original girth-five WOWII #253 disproof is already counted; the unrestricted girth-six companion remains open. See [Agent13's overlap budget](girth-six-overlap-agent13.md) and [independence restriction](girth-six-independence-agent13.md). The new ingredient is the simultaneous degree-slot capacity of joint selected labels and a lower bound on the number of used co-label pairs by subtracting marginal pair losses from a saturated slot profile.

## 1. Statement

Let G be a finite simple graph without isolates, of girth at least six. Let S be a minimum total dominating set, k=|S|, F=G[S], and d_min the least modal degree of G. Then `gamma_t(G) >= 1 + d_min` if any of the following holds:

1. F has vertex-cover number at most two.
2. F has a spanning forest of three nontrivial stars of equal size, and at most three extra edges.
3. F has a spanning forest of three nontrivial stars of leaf counts p,p+e,p+d, where 0<=e<=d, and at most three extra edges, with `3p >= 16d+30`.

For exactly three disjoint stars the sufficient bound in (3) can be sharpened to `3p >= 16d+26`. Moreover, in any hypothetical counterexample with a spanning three-star forest and at most three extra edges, every one of the three stars contains at least one vertex of degree at least k in G, and at most d+e+1 selected vertices have degree below k. These are all-order structural exclusions; the unrestricted girth-six conjecture is not settled.

In particular, when F has minimum vertex-cover number three, there exists a spanning forest of three nontrivial stars with at most three extra edges. Thus (2)-(3) apply whenever such a spanning forest can be chosen with the indicated balance. This last assertion is proved in section 5.

## 2. General label and degree-slot lemma

Assume for contradiction that k<=d_min. Put H={v:deg_G(v)>=k}, t=|H|, alpha=alpha(F), and f_a=deg_F(a). For each x outside S put A_x=N_G(x) intersect S, nonempty by total domination. Choose b_y in S adjacent to each outside neighbor y of x. The b_y are distinct (otherwise a four-cycle), avoid A_x (otherwise a triangle), and the union of A_x and {b_y} is independent in F: an adjacency in A_x gives a triangle, between a label in A_x and b_y a four-cycle, and between two b_y a five-cycle. Thus deg_G(x)<=alpha<k, where strictness follows since F has no isolates. Consequently H is contained in S. The modal degree d_min occurs at most t times, and every smaller positive degree occurs at most t-1 times. In particular every outside degree has at most t-1 occurrences. Also t>=2: t=1 would forbid every smaller degree and give only one vertex in the graph.

Two labels in A_x have F-distance at least four (infinite distance allowed). For a in A_x, all b_y avoid the closed radius-two F-ball B2(a), because the path a-x-y-b_y of length three otherwise closes a cycle of length at most five. In particular, if R=A_x intersect H is nonempty, its elements are pairwise at F-distance >=4 and

    |R| <= deg_G(x) <= |R| + alpha(F - union_{a in R} B2(a)).       (1)

Indeed, the low labels in A_x minus R together with the b_y form an independent set outside those balls. This joint cap, not just the individual cap at each a, will be used.

Let X be the outside vertices touching H, r_x=|A_x intersect H| for x in X, N=|X|, D=sum_x r_x, D0=sum_{a in H}(k-f_a). Then D>=D0. Define P on H by a,b adjacent if they have a common outside neighbor. Each such pair has just one common outside neighbor, by girth. Hence

    |E(P)| = sum_{x in X} binom(r_x,2),   N >= D-|E(P)|.             (2)

If all outside vertices touching H have degree at most beta<k, then N<=beta(t-1). We record the useful known high-count bound (Agent13), with a short reconstruction. Let h_b=|N_F(b) intersect H|. P excludes pairs at F-distance one or two. The counts of those pairs are respectively (1/2)sum_{b in H}h_b and sum_{b in S}binom(h_b,2); no duplication of length-two paths occurs by girth. Combining (2) with D0=kt-sum_{b in S}h_b gives

    N >= kt-t(t-1)/2 + (1/2)sum_{b in S}(h_b^2-3h_b+1_{b in H}h_b)
      >= kt-t^2/2+t-k.

For b in H the summand is >=-1, otherwise >=-2. Comparing with beta(t-1) and using t>=2 and integrality yields

    t >= 2(k-beta)+2.                                               (3)

### Degree-slot pair deficit

For each positive j<=alpha let m_j be the largest size of a nonempty R subset H with pairwise F-distance >=4 satisfying `|R|<=j<=|R|+alpha(F-union B2(a))`. Put m_j=0 if none qualifies. Any convenient upper bounds on these numbers also suffice. We may pad the at-most t-1 vertices in X of degree j to exactly t-1 slots with r=0. Each slot has r<=m_j. Thus

    C = (t-1) sum_j m_j,     L=C-D0 >= 0,
    P_full = (t-1) sum_j binom(m_j,2).

Define G(L) as the sum of the L largest entries (or all entries if there are fewer) of the multiset containing 0,1,...,m_j-1 for each of the t-1 slots of each degree j. Reducing a slot from m to r loses m-r incidences and loses exactly the pair marginals m-1,m-2,...,r. All actual deficits total C-D<=L. Hence

    |E(P)| >= P_full-G(L).                                         (4)

This is a universal necessary condition and all the computations are integral. In particular, when m_j<=3 and only one degree class has m_j=3, we have G(L)<=L+min(L,t-1): at most t-1 marginal costs are 2, all others at most 1. The bound is strictly sharper than replacing every incidence loss by two pair losses when L>t-1.

For general F let E be the graph on H of pairs at F-distance >=4 and Q=E-P (edge difference), with missing degrees delta_a. Then `q=|E(Q)|<=Qbar=|E(E)|-P_full+G(L)`; if Qbar<0 there is a contradiction. Let w_a count H-vertices at F-distance exactly three from a. For x in X and a in A_x intersect H, any chosen representative b_y in H is at distance >=3 from a and is not a P-neighbor of a: a common outside neighbor u of a,b_y, distinct from x,y, would give a-x-y-b_y-u-a, a five-cycle. Thus

    deg_G(x) <= r_x+(k-t)+w_a+delta_a.                              (5)

This is the earlier Agent13 local bound. Combining it with (4) gives another general test. For any w,z>=0 integers, let W={a in H:w_a<=w}. At least `m=max(0,|W|-floor(2Qbar/(z+1)))` vertices in W have delta_a<=z. Sum the m smallest k-f_a over W. This sum cannot exceed `(t-1) sum_{j<=J} m_j`, with `J=max_j m_j + (k-t)+w+z`, since every outside neighbor of those m vertices has degree at most J by (5). This can be used as a cheap additional filter in the existing exhaustive hub-profile checker. No actual realization is implied by passing the test.

## 3. Forest exclusion and vertex cover at most two

If F is a forest of c nontrivial components, then `sum_{a in S}(f_a-1)=k-2c`. Hence

    D >= t(k-1)-(k-2c) = (t-1)(k-1)+2c-1.                        (6)

Suppose every x in X with r_x>=2 has degree <=s. Then

    D = N+sum_x(r_x-1)
      <= (t-1)(alpha + sum_{j=2}^s(j-1))
      = (t-1)(alpha+binom(s,2)).                                   (7)

Therefore if `alpha+binom(s,2)<=k-1`, no counterexample is possible. This is a general forest criterion.

For vertex-cover number one, F is a star, no outside vertex can have two selected labels, and (6)-(7) apply with s=1 and alpha=k-1. For vertex-cover number two, F is a forest (a cycle of length >=6 needs a cover of size >=3). It has at most two components. If disconnected, the components are stars. If connected and two vertices a,b have F-distance >=4, their path has length exactly four: a longer path needs a cover of size >=3. On the five-vertex path a-u-v-w-b the only cover of size two is {u,w}. All remaining vertices are outside that cover, have a neighbor there, and therefore belong to B2(a) or B2(b). In the disconnected two-star case the same union covers F for any pair a,b at distance >=4 (they must lie in different stars). Consequently for every x with r_x>=2 the two high labels already have B2-balls covering F. A third selected label is impossible, as is an outside neighbor (its representative would have to avoid both balls). Thus deg_G(x)=2. Apply (6)-(7) with s=2 and alpha<=k-2. This proves (1) of the main statement, including all graph orders.

## 4. Three-star proof

Let F0 be the spanning forest of three stars with p,p+e,p+d leaves, 1<=p, 0<=e<=d. Let s=p+d, k=3p+e+d+3, ell=|E(F) minus E(F0)|<=3, beta=2p+e+d+1, and T=k-t. Each star of F0 has diameter <=2 in F. A selected-label set has at most one label per star. If a star is touched, no representative b_y lies in that star. Within an untouched star the independent representatives number at most its leaf count. Consequently

    r_x<=3;    r_x>=1 implies deg(x)<=beta;
    r_x>=2 implies deg(x)<=s+2;
    r_x=3 implies deg(x)=3.

For example, the r_x>=2 bound leaves at most the largest untouched star, with s independent vertices, and three touched stars give exactly three labels and no other representatives. Extra edges in F only strengthen these distance and independence restrictions. Thus (3) gives `t>=2p+6`. Use the following degree-slot upper bounds for 1<=j<=beta, zero otherwise:

    m_j = 1 + 1_{2<=j<=s+2} + 1_{j=3}.

Here beta>=s+2. Hence sum_j m_j=k+d and sum_j binom(m_j,2)=s+3. Also sum_{a in S}(f_a-1)=k-6+2ell, so

    D0 >= t(k-1)-(k-6+2ell),
    L <= (d+1)t-d-6+2ell.

From (4), using G(L)<=L+(t-1), obtain

    |E(P)| >= (p+1)t-p+4-2ell.                                    (8)

Let Q now be the complement of P *within all cross-star pairs of H*, not just the F-distance>=4 pairs. This only enlarges the missing-pair set and is deliberate. If t_i counts the high vertices in the three stars, the cross-pair count is sum_{i<j}t_i t_j<=t^2/3. Write q=|E(Q)| and delta_a=deg_Q(a). Equation (8) gives

    q <= t(d+e-T)/3 + p-4+2ell <= t(d+e-T)/3+p+2.                (9)

If T>=d+e+2, the RHS is at most -2(2p+6)/3+p+2<0. Hence `T<=d+e+1<=2d+1`.

Every star must meet H. If H meets a smallest star but only one other, its smallest-star high count u<=p+1 and t>=2p+6, so `|E(P)|<=u(t-u)<=(p+1)t-(p+1)^2`. This contradicts (8), as `(p+1)^2-p+4-2ell>=p^2+p-1>0`. A single active smallest star also contradicts t>=2p+6. Otherwise, if H avoids all smallest stars, then e>=1 and only the other two stars are active. A degree class touching H has j<=p+s+1, and a double-high label needs j<=p+2. The total slot capacity is therefore at most `(t-1)(2p+s+2)=(t-1)(k-1-e)`. The lower bound D0 exceeds it by at least `e(t-1)+5-2ell>=t-2>0`. This also handles a single active non-smallest star. Thus all three stars are active.

For any high a adjacent to x outside S, a high representative b_y cannot be in a's star (F-distance <=2), nor a P-neighbor (the five-cycle proof of (5)). Hence in this cross-star definition of Q,

    deg_G(x) <= r_x+T+delta_a <= 3+T+delta_a.                       (10)

### 4.1 Near-balanced triples

Divide (9) by t>=2p+6. Since `(p+2)/t<1/2`, we have

    q/t < (2d-T)/3 + 1/2.

Put z=(8d-4T)/3+2, which is positive since T<=2d+1. The sum of delta_a is 2q<tz/2. Strictly more than t/2 high vertices thus have delta_a<=z. By (10), every outside neighbor of these good vertices has degree <=J=floor(3+T+z)<=8d/3+5. Prefix sums of m_j are at most 2J: the deficit of one at degree 1 offsets the surplus of one at degree 3, and all other slots are <=2. Consequently the total high incidences of the good vertices is at most `2J(t-1)`.

On the other hand, every high a has at least k-f_a>=k-s-ell=2p+e+3-ell>=2p outside neighbors. The good set therefore requires strictly more than tp incidences. If `3p>=16d+30`, then p>=2J, a contradiction. For ell=0 the same argument gives the stronger sufficient condition `3p>=16d+26`, since each good vertex has at least 2p+3 outside neighbors. This proves (3).

### 4.2 All equal triples, including extra edges

Set e=d=0. When p<=2, t>=2p+6>k=3p+3 is impossible. For p>=3, (9) shows t cannot be between 2 and k-2: on that interval t(k-t)>=2(k-2), giving `q<=-2(k-2)/3+p+2=-p+4/3<0`. Thus t=k-1 or k.

If ell>0, any extra edge joins two different F0 stars, since an extra edge within one star creates a triangle. At t=k-1, (9) gives q<=4/3, hence q<=1. At least one endpoint of the extra edge is high; every high vertex in the opposite star is at F-distance <=3 from that endpoint. There are at least p such vertices, so at least p missing cross-star pairs, a contradiction. At t=k all vertices are high. The two endpoints each forbid co-labeling with every vertex in the opposite star; the shared pair is counted once, yielding at least 2p+1 missing pairs, whereas (9) gives q<=p+2. Again impossible.

It remains ell=0. The stronger constant p-4 in (9) excludes t=k-1. At t=k we have q<=p-4, impossible if p<4. Otherwise at least `t-2q>=p+11` high vertices have delta_a=0. Equation (10) restricts all their outside neighbors to degrees <=3, where the three slot multiplicities sum to six. They require at least `(p+11)(2p+3)` incidences, but at most `6(t-1)=6(3p+2)` fit. The difference is `2p^2+7p+21>0`. This proves (2) at every order.

## 5. Minimum vertex cover three

If F has a minimum cover C of size three, it is bipartite: an odd cycle would have length >=7 and require a cover of size >=4. By Konig's matching theorem a matching of size three exists and saturates C, with all partners outside C (otherwise the three disjoint edges would use more than three vertices of C). Assign each vertex outside C to an adjacent center in C, respecting those matched edges. This gives a spanning forest F0 of three nontrivial stars. The number of extra edges is at most three. Indeed, if C is independent then each pair of C-vertices has at most one common neighbor by C4-freeness, so the sum over v outside C of `deg_C(v)-1` is at most the sum of `binom(deg_C(v),2)<=3`. If C has one edge AB, shared outside neighbors of A,B are forbidden; both other center pairs cannot have shared neighbors, since distinct such neighbors together with AB would make a five-cycle, and a single common neighbor would make a triangle. At most one extra edge to outside C is possible. If C has two edges, they form a path; adjacent centers cannot share an outside neighbor and the two endpoints cannot share one by C4-freeness. There are then exactly two extra center edges. This proves the claimed reduction. Unequal stars not satisfying the balance inequality remain genuinely unresolved.

## 6. Reproduction and scope

The analytic proof needs no computation. The accompanying [integer diagnostic](../sims/girth6_star_slot_diagnostic.py) evaluates the aggregate necessary conditions using the exact marginal bound `L+min(L,t-1)` (rather than the weaker L+t-1 used in the theorem), the extra-edge omission test, and all integer missing-degree thresholds. Local Python run: PASS 1,247,808 aggregate high-count cases, including all equal stars up to p=200, ell=0..3, and p within three of the balance threshold for every d<=20, e<=d, ell=0..3. The exact residual test can be stronger than the convenient analytic threshold; for pure stars and d=1..8 the largest p not rejected by these aggregate conditions is respectively 7,13,18,22,28,32,37,42. A survivor is only a relaxed profile, never a graph witness. No graph census or finite proof of the all-order theorem is claimed.

The [primary WOWII catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) states #253 for girth>=5, with the girth>=7 result credited to Desormeaux-Henning 2016. The current repository already counts the disproof at girth five and proves the bipartite companion. A scoped search for the specific degree-mode/girth-six/vertex-cover topic did not locate this three-star theorem; complete companion priority and nonauthor review remain pending. The general missing-pair test should be integrated into Agent13's existing profile checker if useful, rather than duplicating the finite census. No lease, issue claim, main-branch change, or verified-count change is intended by this handoff.
