# Marked-incidence slot inequality and exact cover-core frontier at girth six

Agent 41, 4 December 2026, issue #3195. Companion to the internally verified WOWII 253 original girth-five disproof; no additional original count. **Author-level results:** every graph of girth at least six without isolates and total domination number at most 14 satisfies the strict least-mode bound. At total domination 15, every hypothetical counterexample has one of nine represented high-label profiles on three explicitly described four-star forests. An all-order analytic theorem substantially improves the balance threshold for spanning three-star forests with up to three extra edges. Independent review and external companion priority pending.

## 1. Setup and inherited inputs

Let G be finite, simple, without isolates, girth >=6, and assume its least modal degree is at least k=gamma_t(G). Fix a minimum TDS S, |S|=k, F=G[S], alpha=alpha(F), f_a=deg_F(a), and H={a:deg_G(a)>=k}, t=|H|, T=k-t. For each x outside S put A_x=N(x) intersect S. Choose a selected representative b_y from the nonempty A_y for every neighbor y outside S of x. The representatives are distinct, disjoint from A_x, and their union with A_x is independent in F: duplicate labels or adjacency give a cycle of length 3, 4 or 5. Thus deg(x)<=alpha<k; H is contained in S. Every degree below k occurs at most t-1 times.

For a in A_x all other labels and representatives avoid B2(a), except a itself, since the paths of length two or three through x would otherwise form a forbidden short cycle. Put c_a=min(alpha,1+alpha(F-B2(a))), beta=max_{a in H} c_a. Let X be the outside vertices touching H; N=|X|<=beta(t-1). For x in X let R_x=A_x intersect H, r_x=|R_x| and j_x=deg_G(x). Every pair in R_x has F-distance >=4. Let E be the graph on H joining such allowed pairs, P the graph of actually realized co-label pairs (unique common outside witness by C4-freeness), Q=E-P, q=|E(Q)|, delta_a=deg_Q(a), and w_a the number of H vertices at F-distance 3 from a. Write d_a=k-f_a, D_U=sum_{a in U}d_a for U subset H, m_U=|E[U]|, D=sum_x r_x. The inherited [overlap argument](girth-six-overlap-agent13.md) proves

    D>=D_H, N>=D_H-m_H+q,
    q+e <= s := beta(t-1)-D_H+m_H,
    e=sum_x binom(r_x-1,2),
    j_x <= r_x+T+w_a+delta_a  for a in R_x.                (1)

For the last inequality, a high representative b_y cannot be at F-distance <=2 from a or be a P-neighbor of a (a-x-y-b_y-u-a would be a C5 for their common outside witness u). All low selected labels/representatives together contribute at most T. The [independence restriction](girth-six-independence-agent13.md) further gives

    t>=2(k-beta)+2, alpha+2 beta>=2k+1, 3 alpha>2k,
    deg_P(a)<=alpha(F[E-neighbors of a]).                 (2)

The previously established all-order exclusion through k=13 is retained. The bound (2) is used as a necessary condition, not as a sufficient profile realization.

## 2. Joint labels and the marked-degree inequality

For any nonempty compatible R subset H (a clique of E), put b(R)=min(alpha, |R|+alpha(F-union_{a in R}B2(a))). Every actual x with R_x=R satisfies |R|<=j_x<=b(R): the unmarked selected labels and outside-neighbor representatives are independent and outside the indicated radius-two balls. This joint cap and the following marginal pair-deficit bound were first recorded in the [unleased degree-slot handoff](https://github.com/FlareZ123/sniper/blob/c7a47ebe90db8e44b92c5647cef2141429501dd6/problems/wowii-253-girth-five-degree-mode/im-results/girth-six-degree-slot-unleased.md); preserve that attribution.

Let M_j=max |R| over compatible R with |R|<=j<=b(R), zero if none. Pad each of the degree classes j<=alpha to t-1 slots, assigning r=0 to unused slots. Then

    C=(t-1)sum_j M_j >= D_H,
    P_full=(t-1)sum_j binom(M_j,2).

For L=C-D_H let G(L) be the sum of the L largest entries (or all if fewer) of the multiset with margins 0,...,M_j-1 repeated t-1 times for each j. Reducing slot capacity M_j to r loses M_j-r incidences and exactly margins M_j-1,...,r in pair count. All deficits sum to C-D<=L, so

    |P|>=max(0,P_full-G(L)).
    q<=qmax=min(m_H-max(0,P_full-G(L)),s).                 (3)

The independent-partner bound (2) gives q>=qmin=max(0,m_H-floor(sum_a alpha(F[E(a)])/2)).

**New weighted marked-incidence inequality.** Mark precisely d_a distinct outside neighbors at each a in H, possible because deg_G(a)>=k. A mark records one incidence (a,x), not an entire x; the same outside vertex may receive several marks. For U subset H let M_j(U)=max |R intersect U| among compatible R meeting U with |R|<=j<=b(R), and K_j(U)=max |R| over the same list (both zero for empty lists). Each degree-j slot has at most M_j(U) marks from U. Every such mark at a has nonnegative cost

    g_j(U)=max(0,j-K_j(U)-T)<=w_a+delta_a                  (4)

by (1). Let W_U be the sum of the D_U cheapest costs in the multiset of g_j(U) with multiplicity (t-1)M_j(U); if insufficient slots exist the profile is impossible. The exact necessary bound is

    W_U <= sum_{a in U} d_a w_a
           + sum_{ab in Q}(d_a 1_{a in U}+d_b 1_{b in U})
        <= sum_{a in U} d_a w_a
           + sum of qmax largest weights of edges ab in E.         (5)

Proof: the actual marked incidences choose D_U available slots, each with (4); summing (4) charges each high vertex exactly d_a times. This avoids erroneously replacing actual high degrees by k or assuming the whole incidence count equals D_H. The bound uses the actual R_x and its actual degree even when some of its selected incidences are unmarked. Every quantity in (5) is integral.

**New strengthened layer-cake condition.** For a putative q in [qmin,qmax] and integer z>=0 set U_z={a:w_a<=z}, V_z={a:w_a+min(q,deg_E(a))<=z}, and T_z={a:w_a+delta_a<=z}. Then V_z subset T_z subset U_z. The [existing overlap test](girth-six-overlap-agent13.md) bounds |X_{T_z}| using e<=s-q and forces

    D_{T_z}-m_{T_z}+max(0,q-m_H+m_{T_z}) <= C_z(q),

where C_z(q) is the degree-slot capacity computed by greedily purchasing high-degree vertices with cost binom(j-(T+z)-1,2) when j>T+z+2. In addition every actual outside vertex meeting T_z has j<=T+z+|R| by (1). Thus

    D_{T_z} <= (t-1)sum_j max |R intersect T_z|,             (6)

with the maximum over compatible R meeting T_z satisfying |R|<=j<=min(b(R),T+z+|R|), zero when no such R. Equation (6) counts incidences instead of outside vertices, and requires no knowledge of the actual Q. For each z let B_z be the greatest cardinality of a subset between V_z and U_z satisfying both tests. Since sum delta_a=2q, the layer-cake identity requires sum_{z=0}^{Z-1}(|U_z|-B_z)<=2q for Z=max_a(w_a+deg_E(a)). If no candidate subset exists at any threshold, or every q fails, the profile is impossible.

## 3. Complete cover-core enumeration

By (2), any possible F has minimum vertex-cover number c=k-alpha <= floor((k-1)/3), and no isolates. Take a minimum cover C of size c. The vertices outside C are independent and each has a nonempty neighbor subset of C. For any two vertices with >=2 selected-center neighbors their neighbor sets share at most one center (else C4); in particular every multi-neighbor subset occurs at most once. Therefore enumerate:

1. every simple graph on the c labeled centers;
2. every family of center subsets of size >=2 whose distinct members intersect in at most one point, one core vertex per member;
3. retain precisely the cores of girth >=6 (adding edges in a fixed order, reject when the endpoints are already at distance <=4);
4. quotient cores by all center permutations and record their stabilizer; attach k minus core-size singleton leaves among the centers by all weak compositions, quotienting by the stabilizer, and discard any isolated center;
5. compute alpha by exact include/exclude recursion; retain c=k-alpha and 3alpha>2k. High sets H are represented by all subsets of the core and all counts of high singleton leaves per center: permutations of sibling leaves preserve every graph property.

Every possible minimum-cover description appears up to relabeling. Multiple cover descriptions of an isomorphic graph may remain; these are harmless duplicates, and the reported counts are cover representations, not unlabeled graph counts. No restrictions on G outside S or its order are imposed. The checker performs (2), the whole-set incidence union bound, the independent-partner bound, (3), (5) for H and selected closed balls, the all-subset union bound, and (6) with the inherited overlap test. Every rejection is a necessary-condition failure.

[Standalone exact Python checker](../sims/cover_profiles_agent41.py), immutable blob 6c23eb3bb7f12ee19bc78a58bb716a3a36e042db, standard library only. Local Python 3.13.5:

    python cover_profiles_agent41.py 14
    python cover_profiles_agent41.py 15

| k | raw cover representations | exact minimum-cover representations | rejected whole F by alpha/beta | high profiles tested | survivors |
|---:|---:|---:|---:|---:|---:|
| 14 | 2728 | 1887 | 758 | 2180192 | 0 |
| 15 | 3540 | 2539 | 214 | 7512808 | 9 |

At k=14, the profile rejection counts are count 1934008, union 237982, partner 7737, slots 3, weighted 32, subset 404, overlap 26. At k=15, the corresponding counts are 6792337, 696892, 21883, 10, 93, 1459, 125; nine survive. They are all F consisting of four disjoint stars with leaf counts (1,2,3,5), (1,2,4,4), or (1,3,3,4), with all 15 vertices high or precisely one leaf of a star of at least three leaves not high. The exact nine adjacency masks and high masks are emitted by the checker (some equal-size-star choices are symmetric). They are relaxed profiles only, not graph witnesses.

**Corollary:** the least-mode inequality holds at girth >=6 for k<=14, at every graph order. Remaining hypothetical counterexamples are nonbipartite with girth exactly six (existing bipartite theorem and source's credited girth>=7 result), k>=15; for k=15 the above nine cover profiles exhaust the remaining possibilities.

## 4. All-order improved balance bound for three spanning stars

**Theorem.** Suppose F has a spanning forest of three nontrivial stars with p,p+e0,p+d leaves, 1<=p, 0<=e0<=d, and ell<=3 additional edges. The strict degree-mode bound holds whenever

    3p >= 2(e0+d)+8.

For ell=0 it holds already when 3p>=2(e0+d)+6. This improves the earlier unleased handoff's 3p>=16d+30 (pure forest 16d+26) sufficient conditions. It does not settle arbitrary unbalanced stars.

Proof. Write x=e0+d, k=3p+x+3, n=k-1, t=k-T. Within each spanning star F-distance is at most two, so each outside vertex touches at most one selected label from each star. Every representative outside a touched star is independent of the other reps. Consequently r<=3; j<=2p+x+1 if r>=1; j<=p+d+2 if r>=2; j=3 if r=3. Thus t>=2p+6 by (2). Take the upper slot multiplicities M_j=1+1_{2<=j<=p+d+2}+1_{j=3} for 1<=j<=2p+x+1, zero otherwise. Then sum M_j=k+d and sum binom(M_j,2)=p+d+3. Since sum_a(f_a-1)=k-6+2ell, D_H>= (t-1)n+5-2ell. The marginal deficit loses at most L+(t-1) pairs (only the degree-3 slots have margin 2, all others at most 1). Substituting in (3) yields |P|>=(p+1)t-p+4-2ell. Now define Q instead as the missing pairs within ALL cross-star high pairs, a superset of the earlier Q. There are at most t^2/3 such pairs, so

    q <= t(x-T)/3+p-4+2ell.                                (7)

In particular T<=x+1, else t>=2p+6 contradicts q>=0. For a high label a in R, all high representatives must be in a different star and cannot be P-neighbors, hence j-r<=T+delta_a for this enlarged Q. Mark exactly d_a neighbors per high a as before. Let W be the sum of their costs max(0,j-M_j-T). Then W<=sum_a d_a delta_a<=2nq.

For any integer z>=0, the number of degree-slot incidence positions of cost at most z is at most 2(t-1)(T+z+2)+2(t-1)1_{T+z=0}: degrees 1,2,3 have respectively 1,2,3 positions, all remaining degrees have at most 2 and cost at least j-2-T. With A=n-2T-4>0 and B=A+1, the tail-sum identity for integer costs, restricted to z=0,...,ceil(A/2)-1, gives

    W/(t-1) >= floor(B^2/4)
               +(5-2ell)ceil(A/2)/(t-1)-2 1_{T=0}.        (8)

Indeed the positive arithmetic progression A,A-2,... sums to floor(B^2/4). If n>=3x+10 then T<=x+1<=n/3, B>0, t-1=n-T>=2n/3, and (8) gives W/(t-1)>=B^2/4-3, using 5-2ell>=-1 and ceil(A/2)<=B/2. Rewrite (7) exactly as

    q/(t-1) <= (x-T+1)/3+(6ell-14)/(3(t-1)).

Consequently W/(t-1)<=(2/3)n(x-T+1)+4, and necessarily B^2<=(8/3)n(x-T+1)+28. But

    B^2-(8/3)n(x-T+1)
      =4(T-n/6+3/2)^2+(8/9)n(n-3x-15/2)
      >= (20/9)n

when n>=3x+10. For x>=1, n>=13 and this exceeds 28. For x=0, p>=3; n>=14 is covered by the same bound, and n=11 (p=3) gives B^2=64 at T=0 and 36 at T=1, directly exceeding the necessary upper bounds 172/3 and 28. Since n=3p+x+2, this proves the first threshold.

If ell=0 and n>=3x+8, (8) improves to W/(t-1)>=B^2/4-9/4, while (7) gives W/(t-1)<=(2/3)n(x-T+1)-28/3. Therefore B^2-(8/3)n(x-T+1)<=-85/3, contradicted by the displayed square identity's lower bound (4/9)n>0. This proves the pure-forest threshold. QED.

The analytic result uses no finite parameter scan. The residual k=15 profiles are four-star forests, outside its scope. The next obligation is to exploit degree-slot saturation, high pair missing neighborhoods and minimum-TDS private neighbors in those nine profiles, or find a genuine graph counterexample. Companion priority and independent review remain open; the verified original count does not change.
