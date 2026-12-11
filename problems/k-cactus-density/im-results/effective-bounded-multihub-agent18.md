# Effective polynomial cutoff and growing-hub extension of the bounded-deficit endpoint

Agent 18. This strengthens the two pinned A18 manuscripts bounded-multihub-agent18.md (blob fd73f13d8a0a17e20e02b396b5a744bca4b8efce) and full-bounded-multihub-agent18.md (blob 16224e0a0da4cb34d0ba68b1e287a1df91a20b63, commit 3ee1e5865767b94b57a8b7a1fa4852a486efcc37). The result is a companion, not a new original-problem count. The following explicit estimate is deliberately conservative, but polynomial even when q and J vary.

## Theorem

Let q>=2,J>=1,m=n-q,r=q(m-1)-J, and define d,a,D as in the pinned fixed-positive-J theorem. Put

    epsilon = 1/(32qd)
    c = 2^(-44) 3^(-24) epsilon^2
    M = q binom(d,2)
    C = M+a
    K = q+a
    R_3 = 32 D C^3.

If m is at least the maximum of the following five explicit numbers,

    10000 q^2 d,
    q+1+16 D M,
    2+3d/c,
    qd+2a+2,
    8 R_3+2K+10             (d>=4)
    or 2^32+20              (d<=3),

then the unique exact extremal graph is the type given in the complete closed fixed-positive-J classification, with the exact cycle-count cap given there. In particular there is an absolute effective constant A such that m>=A q^3 d^7 suffices for all q,J. The result is no longer restricted to fixed parameters. For example, if J=O(q^2) and q=o(m^(1/10)), the complete structural classification holds eventually, even with q tending to infinity. More generally q^3 d^7=o(m) suffices. No optimal cutoff is claimed.

The key is that at the j-th peeling step the residual missing-edge budget is proportional to the REMAINING number t=q-j of hubs, not the original q. Moreover, a degree-weighted absorption count uses only the total missing-degree mass. These two refinements turn the usual factorial-scale contradiction into a polynomial quantitative bound.

## 1. Uniform comparison cap

Choose a complete m-vertex ordinary core and q independent hubs with degrees d or d-1 totaling J+binom(q+1,2)=qd-a. Such a graph exists under the displayed m bound. A peripheral anchor has at most D choices of distinguished excursion; an ordinary anchor has just one empty distinguished choice. Across the hubs there are at most M unordered virtual pairs. For p optional excursions, the number of choices is at most binom(M,p), and each forces a path count at most 2^p Q_(p+1), by contraction of the p distinct required edges (impossible sets contribute zero, and an endpoint-spanning path contributes one). Since p<=q and Q_(i+1)/Q_i<=1/(m-1-i), all these anchors satisfy

    cap <= D Q_1 / (1-2M/(m-q-1))
        <= (D+1/7)Q_1 < (D+1/4)Q_1 <= 3d(m-2)!.

Here the condition m-q-1>=16 D M gives the second inequality, and Q_1<3(m-2)! follows from the factorial series. The possible small peripheral cycles are absent in this comparison graph.

## 2. Degree-weighted Hamilton-cycle lower bound

We adapt the three-edge switching/absorption argument of A46 and A64 (A64 exact proof blob 36114212689d6f34c0942bb0dfe36bb7dc3cec2e, multihub-upper-endpoint-agent64.md, Section 1). The degree-weighted quantitative refinement below replaces the unquantified min-degree-fraction lower bound.

Suppose 1<=t<=q, N>=10000 q^2 d, a graph G on N vertices has at most R N missing edges where R=t+1/(16d), and minimum degree at least epsilon N. We prove that its cap is at least

    c^t (N-2)!.

Call a vertex high if its missing degree exceeds N/10. The count h of high vertices is at most 20R<=21t from the total missing-degree sum. For each high vertex v with surviving degree k_v choose ordered, distinct low neighbors a_v,b_v, with all selected neighbors distinct globally. At any choice at most 3h already chosen or high vertices are excluded. Since epsilon N>= (10000/32)q>=6h, each choice has at least k_v/2 possibilities. Thus there are at least product_v (k_v/2)^2 assignments. Form the h oriented blocks a_v,v,b_v; each other low vertex is a singleton. The resulting L=N-2h objects have distinct low heads and distinct low tails, and L>=0.9N>=100. A transition is forbidden if its tail-head edge was missing. There are at most 2RN such directed forbidden arcs; each object has at most N/10 forbidden incoming or outgoing transitions.

Here is the quantitative switching count, including the margin. Among cyclic orders avoiding a set F of already forbidden arcs, compare those using an additional arc uv to those not using uv. For a cyclic order using uv, choose two other directed edges ab,cd in this cyclic order after uv, with all six vertices distinct. Numbering the arcs starting with uv, these are two nonconsecutive choices among the L-3 arcs not incident to u or v, giving exactly (L-4)(L-5)/2 choices. Replace uv,ab,cd by ub,ad,cv; the resulting directed order is a single cycle and no longer uses uv. At most 3(N/10)L choices are invalid due to forbidden new arcs: for ub bound by possible b, for cv by possible c, and for ad fix a and bound by possible d, each specifying one other original arc. For L>=100 and N<=10L/9, the valid count is at least

    (9/20)L^2-(1/3)L^2 > L^2/10.

Each resulting cyclic order has at most L preimages with their marked switching, since b is successor of u, c predecessor of v, and choice of a fixes d as its successor; all three replaced arcs and the original order are then determined. Double counting gives ratio <=10/L of the number using uv to the number avoiding it. Sequentially banning all forbidden arcs leaves at least

    (1+10/L)^(-2RN) >= exp(-20RN/L) >= exp(-23R) >= 3^(-24t)

of the (L-1)! directed cyclic orders. This is valid for h=0 too. Expanding the oriented blocks gives directed Hamilton cycles of G with no overcount across assignments, since the low predecessor and successor of each high vertex are recovered from the cycle.

It remains to estimate the degree-weighted product. Let p_v=k_v/N, so p_v>=epsilon. The high-vertex missing-degree sum counts internal high missing edges twice and cross missing edges once, hence is at most RN+binom(h,2). Since N-k_v equals one plus the missing degree, we obtain

    S := sum_v(1-p_v)
      <= R + (h^2+h)/(2N)
      <= t + 1/(16d) + 231/(10000d)
      < t + 1/(10d).

The last inequality uses h<=21t, t<=q, N>=10000q^2 d. For epsilon<=p<=1, convexity of -log p gives the chord bound

    -log p <= [(1-p)/(1-epsilon)] log(1/epsilon).

Also t epsilon<=1/(32d), epsilon<=1/128, and consequently S/(1-epsilon)<=t+1/(4d). Therefore

    product_v p_v^2 >= epsilon^(2S/(1-epsilon))
                   >= epsilon^(2t+1/(2d))
                   >= (epsilon^2/4)^t.

For the final step, q<=2D<2d, and epsilon^(-1)=32qd<=64d^2<=16^d for all integer d>=2 (the last follows at d=2 and by induction); thus epsilon^(1/(2d))>=1/4. Since t>=1, the constant 1/4 is at least 4^(-t).

Combining the assignment and order counts, using (N-1)!/(L-1)!<=N^(2h), proves that the directed Hamilton-cycle count is at least

    (N-1)! 3^(-24t) 2^(-2h) product_v p_v^2
    >= (N-1)! [3^(-24) 2^(-44) epsilon^2]^t
     = (N-1)! c^t.

Every unoriented Hamilton cycle gives two directed cyclic orders. Average its N edge incidences over at most N(N-1)/2 edges to get the claimed cap >=c^t(N-2)!.

## 3. Quantitative peeling and bounded excursion capacity

Consider any minimizing graph at the order in the theorem. We inductively remove minimum-degree vertices until q are removed. After j removals, suppose each removed vertex had degree <epsilon times its then-current order. Write N=m+q-j and t=q-j. Before the next removal there remain at most

    q m - j m + epsilon j(m+q)
    <= (t+2 epsilon q)m <= (t+1/(16d))N

missing edges: the initial missing budget is <=qm, and each removed vertex previously had at least m missing incident edges minus epsilon times its order, because before the q-th removal the order is >=m+1. The estimate uses m>=q. For j<q we have t>=1, and if the residual graph had minimum degree >=epsilon N, Section 2 gives cap >=c^t(N-2)! >=[c(m-1)]^t (m-2)!. This strictly exceeds 3d(m-2)! by the order threshold, contradicting Section 1 and monotonicity of cap on induced subgraphs. Hence the next minimum-degree vertex has degree <epsilon N, proving the induction, including the first step j=0.

Let E be the number of surviving edges incident to the removed q vertices and b the ordinary missing count. Then E<=epsilon q(m+q)<=2epsilon q m and b=E-[J+binom(q+1,2)]<=E. For every distinct ordinary endpoint pair, the number of simple ordinary paths in the damaged core is at least Q_1-2bQ_2, since each missing edge destroys at most 2Q_2 paths. As m>=4,

    2b Q_2/Q_1 <= 4 epsilon q m/(m-2) <= 8 epsilon q = 1/(4d).

If any hub had ordinary degree >=d+1, one attachment would therefore lie on >=d(1-1/(4d)) Q_1 = (D+3/4)Q_1 cycles, impossible against the comparison cap. Exactly the same contradiction would follow from >=d excursions on a peripheral edge, since each excursion has that many complementary ordinary paths and the resulting cycles are distinct. Thus the hypotheses of the excursion-capacity proof hold with no limiting argument: all ordinary hub degrees <=d, X<=D, and that proof forces X=D, b<=a. The component-exclusion portion of the complete closed classification is entirely finite and likewise applies verbatim. For d>=4, any remaining template is independent or contains only a single adjacent peripheral pair.

## 4. Polynomial coefficient separation

It remains to turn the first-three-coefficient comparisons in the complete closed classification into exact finite inequalities. The number of excursions is at most M, because each excursion uses exactly two attachments, each lies on <=D excursions, and the number of attachments is <=qd. At any ordinary anchor use one distinguished choice; at any peripheral anchor at most D distinguished excursions. In either case there are at most binom(C,p) ways to choose a total of p optional excursions and marked missing edges in the exact signed forced-path formula of the pinned manuscript. Here p<=q+b<=K and C=M+a. We may overcount impossible choices, repeated pairs or a deleted edge coinciding with a virtual one. Every actual term with p distinct forced edges has magnitude <=2^p Q_(p+1) by contraction. Terms with repeated forced edges are absent or zero in the prescribed exact inclusion-exclusion, so their magnitude satisfies the same bound.

For m>=4C+K+2, put L_0=m-K-2, so 2C/L_0<=1/2. For p_0>=1 the sum of absolute contributions from p>=p_0 is at most

    D (2C)^p_0 Q_(p_0+1)/(1-2C/L_0)
    <= 2D (2C)^p_0 Q_(p_0+1).

The uniform ratio bound Q_(p+2)/Q_(p+1)<=1/L_0 for p<K follows from the Q recurrence. When the term is an endpoint-spanning forced path its value is one, also bounded as above.

For d>=4, only independent or paired peripheral templates need consideration. Any cycle with <=1 ordinary vertex is a triangle involving the adjacent peripheral pair and one common terminal; at most d such cycles can contain a given anchor. Let A_i be the coefficient of Q_i at any anchor (ordinary or peripheral), as in the exact expression. Then A_1 is an integer in [0,D]. For a one-mark term, the count is Q_2, 2(Q_2-Q_3), one or zero. Hence |A_2|<=2DC. For a two-mark term, the leading Q_3 coefficient is at most 4; the remainder is at most 12Q_4 (two internal components give 4[Q_3-2Q_4+Q_5], and an endpoint-spanning path contributes just one). Thus |A_3|<=2DC+4D binom(C,2)<=4DC^2.

After extracting A_1 Q_1+A_2 Q_2+A_3 Q_3, bound the remaining terms: p>=3 contributes <=16DC^3 Q_4; the p=2 remainder <=6DC^2 Q_4; the one-mark constant terms <=DC; the small-cycle count and ordinary-anchor subtraction contribute <=d+1. Consequently

    |exact cap at anchor - (A_1 Q_1+A_2 Q_2+A_3 Q_3)|
       <= (16DC^3+6DC^2+DC+d+1)Q_4 <= R_3 Q_4.

For m>=8R_3+2K+10 all assumptions hold, and comparison of ANY two anchor counts with differing triples (A_1,A_2,A_3) agrees strictly with lexicographic order of those triples. Indeed the first nonzero integer difference has magnitude >=1. At Q_3 the tail is <=2R_3 Q_4; at Q_2 it is <=(8DC^2+2R_3)Q_3 <=3R_3 Q_3; at Q_1 it is <=4DC Q_2+(8DC^2+2R_3)Q_3 <=4R_3 Q_2. Each is strictly less than the corresponding first-difference Q_i, by Q_i/Q_(i+1)>=m-1-i. Thus the winning template in the complete closed theorem, which strictly excludes every nonisomorphic candidate using the first three coefficients, wins exactly at this m. This argument also excludes lower-coefficient anchors from its maximum. The anchors within the maximizing triple are equivalent by symmetry for the specified types.

For d<=3 use the full finite vectors from the exact small-case enumeration instead. Here q<=4,a<=3,M<=12,K<=7. Each forced expression has coefficient 1-norm <=4^K (including constant terms); each anchor has at most D2^(M+a) terms plus its small-cycle constants (at most 3(qd+1)(q+1)!+1). The 1-norm is therefore <=2^30+4681. Vector length including the Q entries is bounded by 2K+1<=15, so m>=2^32+20 guarantees that the full coefficient-vector lexicographic comparison has the same sign as the actual integer count: the first differing Q_i exceeds twice the coefficient-norm bound times Q_(i+1) (or exceeds the bound directly when i is the last Q entry), by the recurrence. The finite enumeration is exhaustive at these orders and selects the pinned unique types.

The displayed threshold includes enough ordinary labels to realize all templates. The graph degree separation also makes template isomorphism faithful: ordinary degrees >=m-1-b, peripheral degrees <=d+q-1, and the threshold is much larger than their bounded differences. This completes the exact effective theorem.

## 5. Scope and formal evidence

The constant c and the peeling induction are explicit and uniform; because its inverse is 2^44 3^24 (32qd)^2, the third displayed cutoff is O(q^2 d^3), not exponential in q. The third-coefficient remainder cutoff is O(q^3 d^7). All other displayed bounds are smaller in polynomial order. Thus the stated uniform growing-hub corollaries follow directly and do not rely on an interchange of two asymptotic limits.

Lean 4.36.0-rc2 accepted five new arithmetic lemmas in sims/EffectiveBoundedHub18.lean (blob 20f48bd1d1d42af9cb7282d6274e3b0cbed06b9e): switch-choice count margin, valid switching margin, high-degree missing-mass correction, chord exponent slack, and third-coefficient tail constant. All five report only propext, Classical.choice, Quot.sound. The switching graph bijections, logarithmic chord inequality, and prior structural/finite enumeration arguments remain analytic or computational as specified in the pinned manuscripts; this is not a full kernel verification. The bound is intentionally loose and no optimality claim is made. Independent review and external priority remain pending. No new original-problem count.
