# Protected adjacent-pair reduction for list-color thresholds

Agent 9, 2026-11-30. Candidate analytic refinement of the [universal half bound](extremal-half-bound-agent9.md) and [collision-core bound](extremal-collision-core-agent9.md); independent review required. No original-problem count increment.

## 1. Statement

Let G be a finite simple graph with m edges, and let uv be any edge. Set n=|N(u) intersect N(v)| and R=m-2n. Uniformly for every fixed epsilon>0 and sufficiently large m,

    tau(G) <= ceil[(R+epsilon*m)/log m].                  (1)

Consequently, if C_adj(G) is the maximum common-neighbor count of an adjacent pair (zero for edgeless graphs), then the preceding collision-core theorem and (1) give

    tau(G) <= ceil[(min(Lambda(G),m-2 C_adj(G))+epsilon*m)/log m].

In particular, an asymptotically book-like graph with an adjacent pair having (1/2-o(1))m common neighbors has tau=o(m/log m), even with o(m) arbitrary additional edges. Any graph sequence attaining a coefficient strictly above 1/3 must have a unique pair with a linear common-neighbor set of size exceeding (1/3+constant)m, and **that pair is nonadjacent**. This narrows the still-open unrestricted leading coefficient problem.

For n<=m/4, (1) already follows from the universal half-coefficient theorem. We prove it for n>m/4. The proof does not assume Y independent, or impose a restriction on edges other than uv.

## 2. Coupled labels with protected pair

Use the high/low partition X,Y, with X the vertices of degree greater than m^(1-gamma), h=|X|, r=max(h,1), and a the maximum total degree on Y. Choose gamma>0 small later. For sufficiently large m, u,v belong to X. Write H={u,v}, W=X minus H. In particular

    R_XY := number of edges from W to Y <= R.

For every list assignment L with list sizes k, put d_e=|L(s) minus L(t)| on an edge e=st, and D=sum_e d_e. We use simultaneous coupled labeling and matching completion as in Section 2 of the universal half-bound manuscript. Initially, the expected total nonidentity permutation support is <=(1+2H_k)D, and the expected number of common colors of L(u),L(v) with different labels is <=2H_k d_uv, where H_k=sum_(j=1)^k 1/j.

Relabel the palette at v to align its common colors with those at u. More explicitly, on the labels of disagreeing common colors prescribe the map from the old v-label to the u-label. This is a partial injection with domain and range of equal size, and it extends to a permutation supported on their union, of size at most twice the number of disagreements. Each completed matching incident to v then changes its nonidentity support by at most this number. For uv itself, replace its completion by identity: all common colors have aligned labels, and remaining equal-label pairs join distinct exclusive colors. The triangle inequality for list distance gives

    n d_uv <= sum_(y common neighbor)(d_uy+d_vy) <= D.

Therefore there exists a realization of coupled labels and completions, with uv identity, such that

    M := sum_e |support(pi_e)| <= (1+18H_k)D.             (2)

Indeed the additional expected cost is at most 4H_k deg(v)d_uv <=16H_k D since n>m/4. This uses the same fixed labels for all edges throughout the proof.

We count only assignments with different labels at u and v. Such labels represent distinct actual colors, because the shared colors have aligned labels. Some proper original assignments may be discarded, which is harmless for a lower bound. Let the random high-label tuple c_X have the law of independent uniform [k] labels conditioned on c_u != c_v, with all W labels still independent uniform and independent of the protected pair. Its cardinality is N_X=k^h(1-1/k). We always impose uv by this conditioning and need never switch that edge.

## 3. Auxiliary protected sets and collision moments

For each y in Y put d_y=|N(y) intersect H|<=2 and j_y=|N(y) intersect W|. Given the two protected labels, make a forbidden set A_y of exactly d_y distinct slots in [k]. When d_y=0 use the empty set; when d_y=1 use the corresponding completed matching slot. When d_y=2, use the two completed slots if they are distinct. If they coincide, add one of c_u,c_v different from that slot (choose deterministically). This is always possible. The set contains all actual forbidden labels from H: these actual colors are distinct when present, and every actual matching pair is retained by its completion. Thus forbidding A_y can only reduce the original proper-list count. Let A_y^I={c_x:x in H intersect N(y)}, also of size d_y.

A_y differs from A_y^I only on the event J_y that some incident protected matching is nonidentity at its input label. Hence

    Pr(J_y) <= M_y/k,
    M_y=sum_(x in H intersect N(y)) |support(pi_xy)|.     (3)

Membership of any specified slot in A_y or A_y^I is contained in the union of at most four equations each fixing a single protected label: two equations for the completed slots and two for c_u,c_v themselves. In particular, its probability is <=4/k when the protected labels are random. All these assertions hold with either choice of protected set, in any hybrid system.

All W-Y edges retain arbitrary full permutations, and Y-Y edges arbitrary full matchings. At y the actual union of forbidden slots has size d_y+j_y-S_y, where S_y counts repetitions when W slots are exposed after the distinct protected slots. Thus S_y>=0 and S_y<=j_y. Use

    b_y=k-d_y-j_y, B=exp(-m_YY/k) prod_y b_y,
    t=(r+a)/k, E=m[6(r+a)+4]/k^2,
    A=exp(R/(k-r)),
    J=(1+4(A-1)/(k-1)) exp(r^2(A-1)/k).

Suppose k>=4, k>r, t<=1/4. The low-degree marginal/count estimates (3.1)-(3.3) of the universal half-bound manuscript apply unchanged, because every allowed set at y has at least k-r labels. Write U_0,L_0 for its marginal bounds, so U_0<=2/k, L_0>=(1-2t)/k and U_0-L_0<=4t/k. The resulting Y count F_Y satisfies

    B exp(-E) <= F_Y(c_X)
         <= B exp(E) exp(sum_y S_y/b_y).                 (4)

When deleting a Y-Y edge multiply B by exp(1/k). When deleting one W-Y constraint multiply B by 1+1/b_y. When temporarily deleting all d_y protected slots at one y, multiply B by 1+d_y/b_y. The same E is valid.

We claim that the exponential collision moment in (4) is at most J, in each of these circumstances:
(i) no pins or one high label pinned;
(ii) both protected labels fixed to any distinct values (and no W pins);
(iii) under identity boundary maps, two high labels pinned to distinct values, compatible with the conditioning.
For two arbitrary high labels pinned compatibly, or both protected labels fixed and one W label pinned, the bound is A J.

Proof: first expose the protected labels, then pinned W slots, then the remaining W slots at a given y. Every unpinned W slot, conditional on earlier slots, is independent uniform and repeats a preceding slot with probability <=r/k. The forced repetition count f_y among pinned W slots satisfies 0<=f_y<=j_y. If there are no W pins, f_y=0. If exactly one total pin belongs to W and the protected labels remain random, the event f_y>0 has probability <=4/k by the membership property. For case (iii), pinned W labels are distinct under identity maps, so a forced repeat must be with a protected slot. If a protected label is pinned it differs from the other pinned label; the remaining random protected label is uniform on k-1 choices. If neither protected label is pinned, each is marginally uniform; the at most four possible equalities have union probability <=4/k. If both protected labels pinned there are no W pins. In all cases (i)-(iii), Pr(f_y>0)<=4/(k-1); in the remaining cases we only use f_y<=j_y. For s>=0 the local conditional moment of unpinned repetitions is <=exp(r^2(exp(s)-1)/k), by iterating the Bernoulli bound.

If R_XY>0, apply Jensen with weights j_y/R_XY over j_y>0:

    exp(sum S_y/b_y) <= sum_(j_y>0) (j_y/R_XY)
                         exp(R_XY S_y/(j_y b_y)).

The exponent parameter s=R_XY/(j_y b_y) is <=log A, and s f_y<=log A even if two forced repetitions occur. The forced factor has expectation <=1+4(A-1)/(k-1) in (i)-(iii), and <=A otherwise. Thus the global moment is as claimed. If R_XY=0 it is exactly 1. Omitting any of the constraints just discussed does not change the estimate: protected sets that remain are still distinct, j_y only decreases, and b_y>=k-r always. This proves the claim without independence between different y.

## 4. Weighted switching comparison

Let Q be the auxiliary assignment count, enforcing uv by conditioning, all other X-X and Y-Y completed matchings, the W-Y completed matchings, and the protected sets A_y. Then Q<=P(G,L). Switch Y-Y matchings first, W-Y matchings second, protected sets third, and other X-X matchings last, obtaining P(G,k). We bound the possible negative difference at each step. Constants in the O() expressions below are universal and independent of the graph, palettes and switch order, for t<=1/4.

A. Y-Y switch. Delete the edge being switched, and compare the probabilities of its before/after forbidden pairs on each nonidentity input. When all labels in the comparison are available, Section 3 of the universal half-bound manuscript gives probability difference at most U_0^2-L_0^2<=8t/k^2. The only other possible losses arise when a specified slot at an endpoint is unavailable. Each such event is covered by O(r+4) single-high-label equations (one per W neighbor and at most four for the protected pair); each has probability 1/k. The moment conditional on each pin is <=J. Thus after multiplying by the Y count in the deleted system and averaging, the possible loss is bounded by

    N_X B M_e/k^2 * O(exp(E+1/k) J (t+(r+4)/k)).

This comparison is valid even with other X constraints present, since their indicator can be dropped in upper bounds on nonnegative losses.

B. W-Y switch. Condition on a nonidentity input label of the W endpoint, an event of probability 1/k. Enlarge the Y allowed set by deleting this edge. When both alternative forbidden slots are free of other X constraints, the count difference is bounded by (U_0-L_0) times the enlarged count. The other possible loss is at most U_0 times that count on an event that an alternative slot already lies in the remaining forbidden set. This event is covered by O(r+4) additional single-label equations, on a distinct W vertex or on a protected vertex. Since the pinned W endpoint is independent of every other high label, each pair of equations has probability 1/k^2. Use the one-pin moment J and two-pin moment AJ, respectively. Hence the loss is at most

    N_X B M_e/k^2 *
       O(exp(E)(1+1/(k-r)) [t J+(r+4) A J/k]).

C. Protected-set switch at y. Switch A_y to A_y^I as a set, not as individual permutations. Fix both protected labels, distinct by conditioning. If J_y fails no change occurs. Otherwise delete all d_y protected slots at this y temporarily, obtaining Y count Z^+ and allowed set at y equal to [k] minus T, where T is the set of its W-neighbor slots. Write A=A_y and I=A_y^I in this paragraph only. The before-minus-after difference equals

    Z^+ [Pr(c_y in I minus T)-Pr(c_y in A minus T)]

in the enlarged system. Because |A|=|I|=d_y<=2, its possible loss is <=Z^+ [2(U_0-L_0)+2 U_0 1_{I intersect T nonempty}]. To see this, if I avoids T then every I slot has marginal >=L_0, whereas the total A probability is <=d_y U_0; if I meets T, the loss is at most d_y U_0. Conditional on the fixed pair, each I-slot collision with a W neighbor has probability 1/k and fixes one W label. There are at most 2r such events. Apply the moment J conditional on the pair, AJ conditional on the pair plus a W label, then average the loss on J_y using (3). The resulting bound is

    N_X B M_y/k^2 *
       O(exp(E)(1+2/(k-r)) [t J+r A J/k]).

No loss from a forced protected-protected collision is charged: the auxiliary protected slots were distinct before and after the switch.

D. X-X switches. At this stage every Y constraint from X uses identity slots, including the protected sets; all Y-Y matchings identity. Keep uv fixed. Write I_D,I_I for the indicators of all other high completed/identity constraints and F_I for the Y count at the high tuple. Use the pointwise lower bound F_I>=B exp(-E):

    (I_D-I_I) F_I >= B exp(-E)(I_D-I_I)
          - 1_{I_D=0,I_I=1}(F_I-B exp(-E)).

For the first term use the unweighted X-only matching-switch estimate of the universal manuscript (5.3), keeping uv as an identity edge in the independent-label model on X. Its degree is <=r and every allowed set full; each nonidentity input contributes loss <=8r k^(h-3). Dividing by N_X gives E[I_D-I_I]>=-8r M_XX/[k^3(1-1/k)]. For the second term, the negative event is covered by the M_XX equations fixing two distinct endpoint labels of a nonidentity pair on an edge other than uv. The conditional probability of each such pair under c_u!=c_v is 1/k^2, since its endpoints are not both protected. The distinct-pins identity moment (iii) gives conditional E[F_I-B exp(-E)]<=B(exp(E)J-exp(-E)). Thus this step loses at most

    N_X B M_XX/k^2 *
       [8r exp(-E)/(k(1-1/k))+exp(E)J-exp(-E)].

Telescoping A-D, there is an absolute K such that for k,r satisfying the hypotheses, with E<=1 and J<=2,

    Q-P(G,k) >= -(N_X B/k^2) M *
        K [t+E+(J-1)+(r+4) A J/k].                       (5)

For example, the factors 1+2/(k-r) and 1/(1-1/k) are bounded absolute constants because t<=1/4 and k>=4. This is the weighted negative error; crucially, only R (not the 2n incident edges) appears in A.

## 5. Recovering a positive surplus

We distinguish regular edges (all edges except uv and the H-Y edges) and protected cross edges H-Y. Let D_reg,D_prot be their respective sums of list distances. We prove, uniformly as m grows in the regime of Section 6, that

    P(G,L)-Q >= (N_X B/k^2)(D_reg+D_prot)(1-o(1)).       (6)

All classes counted below obey actual list-color constraints, have c_u!=c_v, and are pairwise disjoint and disjoint from Q.

Regular edges: for each newly forbidden matching pair on a regular edge e, fix its endpoint labels, delete the e constraint and avoid all other completed regular pairs and all protected sets. The fixed actual colors are different by matching completion. This violates exactly one regular completed edge, so classes for different pairs/edges are disjoint.

Write p_X,p_Y for the numbers of fixed high/low endpoints, p_X+p_Y=2. The probability of fixing the high labels is exactly k^(-p_X) under the protected-pair law: if both fixed endpoints are high they are not both protected. Conditional on these pins, all remaining high constraints hold with probability at least 1-m_XX/(k-1), by the union bound. Indeed every X-X edge other than uv and the possibly deleted e has at least one random endpoint; its chance of a forbidden pair is <=1/(k-1). The edge uv holds automatically. If a Y label is fixed, any fixed high neighbor is the other endpoint of the deleted e, so cannot prevent it; furthermore no protected label is pinned because protected cross edges are not regular. Each fixed Y label is therefore available with probability at least 1-(r+4)/k by the membership property and a union bound over W. Simultaneously all these requirements hold with probability >=1-m_XX/(k-1)-2(r+4)/k. On that event the low count, before pinning the low labels, is at least B exp(-E) by (4) and the deletion conventions. The low pins have joint marginal >=L_0^p_Y because if two Y vertices pinned, their edge was deleted and they are nonadjacent. Thus each regular pair class has size at least

    N_X B exp(-E) k^(-p_X) L_0^p_Y
        [1-m_XX/(k-1)-2(r+4)/k].

This is (1-o(1))N_X B/k^2, uniformly.

Protected cross edges: fix both protected labels to distinct values. At each y, let T_y^act be the actual forbidden slots from its protected neighbors, a subset of A_y. They are distinct, so the number of artificial slots A_y minus T_y^act equals the number of protected neighbors whose selected actual color is absent from L(y). Averaging over the protected labels gives expected total number of these artificial slots D_prot/k. For each such artificial slot i at y, delete only its prohibition and count assignments using that slot at y and obeying every regular completion and all other protected prohibitions. Conditional on the pair labels, the probability of satisfying all X-X constraints and i avoiding every W-neighbor slot at y is >=1-m_XX/(k-1)-r/k. All constraints except uv involve a random W label, and the union bound is valid even when two W variables are both random. On this event the enlarged low count is at least B exp(-E), and its pin at y has marginal >=L_0. Summing over artificial slots and averaging gives at least

    N_X B exp(-E) L_0 (D_prot/k)
                [1-m_XX/(k-1)-r/k]

proper list assignments. These assignments violate exactly one artificial-slot prohibition and no regular completed edge, so they are disjoint across the enumerated slots and from the regular-edge classes. They are also disjoint from Q. This proves (6).

No surplus on uv is needed. The triangle inequality earlier implies n d_uv<=D_prot+ D_reg (the common-neighbor edges to a high third vertex are regular), hence D_reg+D_prot>=n D/(n+1). This tends to D uniformly since n>m/4. Notice that common neighbors in X cause no gap: they were already included in the regular-edge and high-constraint estimates.

## 6. Uniform asymptotics

Set beta=R/m in [0,1], and k>=k_0=ceil((beta+epsilon)m/log m). Choose fixed gamma>0 with

    2 gamma < 1-1/(1+epsilon), gamma<1/2.

Then r<=2m^gamma, a<=m^(1-gamma), m_XX<=r^2/2. Uniformly at k_0,

    t=O_epsilon(m^(-gamma) log m),
    E=O_epsilon(m^(-gamma) log^2 m),
    A<=m^(beta/(beta+epsilon)+o(1)),
    r^2(A-1)/k=o(1), (r+4)A/k=o(1), J-1=o(1),

with strict power margins. Consequently all these errors vanish even multiplied by 1+H_k=O(1+log k). Uniformity for k>=k_0 follows by the same monotonic bounds as in Section 7 of the universal manuscript: A decreases, factors (1+log k)/k and (1+log k)/k^2 decrease, and J-1=O(r^2(A-1)/k) once that exponent is small. The surplus factors in Section 5 tend to 1 uniformly; in particular m_XX/k=o(1). Combining (2), (5), (6), if D>0 we get

    P(G,L)-P(G,k) >= (N_X B/k^2) D (1-o(1)) > 0.

For D=0 the palettes agree on each connected component, giving equality directly. Hence for every k>=k_0 the list-color minimum equals P(G,k). The degeneracy bound floor(sqrt(2m))+1 ensures k_0>=chi(G) for large m. This establishes (1), including simultaneous eventual equality at every integer above the bound.

## 7. Scope and remaining question

The new obstruction removal uses only an adjacent pair: distinct labels are enforced by its edge, and its common colors can be aligned at one vertex with weighted cost O(H_k D), because it has linearly many common neighbors. Auxiliary forbidden sets then avoid any large protected-pair collision while retaining every genuine prohibition; their artificial prohibitions can be paid back separately. For a nonadjacent pair, imposing distinct labels would drop a potentially dominant ordinary contribution and the argument would not establish P(G,L)>=P(G,k). A different treatment of the equal-label class and its list-color replacements is required. In particular the result does not improve the universal coefficient 1/2 without further work on that nonadjacent case.

The proof is analytic conditional only on the explicitly stated and proved coupled-label and low-degree marginal lemmas in the companion manuscript. It is not independently reviewed or Lean-formalized. The exact unrestricted leading coefficient remains open.
