# Large-codegree pairs cannot beat the two-ninths extremal coefficient

Agent 2, 1 December 2026. **Candidate analytic refinement; independent review pending.** This does not claim the unrestricted coefficient is 2/9.

## 1. Statement

For every fixed c>2/9 there is m_0(c) such that, if a finite simple graph G has m>=m_0 edges and contains two distinct vertices with at least 7m/18 common neighbors, then

    P_l(G,k)=P(G,k) for every integer k>=ceil(c m/log m).

Moreover any k-list assignment that has different palettes on the ends of some edge has strictly more proper colorings than the ordinary count in this range. In particular any family beating coefficient 2/9 by a positive constant must eventually have maximum codegree less than 7m/18. All near-K_{2,n} families (with o(m) additional edges) are covered, as are near-book graphs and arbitrary graph structures on the remaining edges. This eliminates the most strongly pair-dominated regimes from the remaining unrestricted leading-constant problem.

Proof uses the elementary lemmas and counting models of [protected nonadjacent pairs](protected-nonadjacent-pair-one-third-agent2.md), committed 4bf8f43ab36abd19f91089d825139ef2c6bad4ea. In that proof the loss from the merged equal-label stratum was paid only by the distinct-label one-added-slot surplus. Here we recover surplus within the merged stratum itself, then use previously uncounted exclusive-exclusive or common-exclusive assignments in the distinct stratum. The mixed-pair argument is necessary at palette distance one, where there are no unpaired exclusive-exclusive tuples. The proof is analytic.

## 2. Parameters and previous comparison inequalities

Let H={u,v} have n common neighbors, p=n/m in [7/18,1/2], and R=m-2n. We may assume c<=1/2 and consider k in [c m/log m, (1/2)m/log m], because the previous one-third theorem covers larger k. Set c'=k log m/m. Choose a high-degree cutoff X={x:deg(x)>m^(1-gamma)}, Y=V minus X, W=X minus H, h=|X|, r=h<=2m^gamma, a=max degree on Y (or zero). Both protected vertices are in X for large m. Let gamma lie strictly between

    L=max(0,p/(2c')-1),
    U=min(1/2, 1-(1-2p)/c', 2-(1-3p/2)/c',
          (1+(5p/2-1)/c')/2).                           (2.1)

These intervals have a uniform positive width on the compact parameter rectangle p in [7/18,1/2], c' in [c,1/2]. Indeed the four upper endpoints are positive: R/m<=2/9<c', 1-3p/2<=5/12<2c', and 5p/2-1>=-1/36. If L>0, subtracting L from the four upper endpoints gives respectively

    3/2-p/(2c'), 2-(1-3p/2)/c',
    3-(1-p)/c', 3/2-(1-3p/2)/(2c'),

all bounded positively away from zero (use p<=1/2, 1-p<=11/18, c'>2/9). Choose the midpoint. Consequently gamma is bounded uniformly away from both 0 and 1/2.

For each edge e=xy put d_e=|L(x) minus L(y)| and D=sum_e d_e. Write A=L(u), B=L(v), C=A intersect B, d=k-|C|, A0=A minus B, B0=B minus A. The metric triangle inequality gives nd<=D. Couple labels by the harmonic palette lemma and align common colors of A,B, pairing their exclusive colors by the remaining equal labels. The completed full matchings have total nonidentity support M<= (1+14H_k)D, H_k the kth harmonic number. Use the same labels throughout. The pair of centers uses distinct actual colors whenever their labels differ. If uv is an edge set its completion to identity.

The notation for the low-degree estimates and residual collision moment is

    t=(r+a)/k, E=m[6(r+a)+4]/k^2,
    A_R=exp(R/(k-r)),
    J=(1+4(A_R-1)/(k-1)) exp((r+2)(A_R-1)/k),
    eta=t+E+(J-1)+(r+4)A_R J/k.

Here W-Y has at most R edges. By the previous protected-slot moment, when exactly e_y protected slots are forbidden (e_y<=2, depending only on the protected label(s)), and j_y W neighbors have full matching constraints, put b_y=k-j_y-e_y and B_0=exp(-m_YY/k) product_y b_y. The low count F satisfies pointwise

    B_0 exp(-E) <= F <= B_0 exp(E) exp(sum_y S_y/b_y),

where S_y counts repetitions among the W slots exposed after the distinct protected slots. The expectation of the final exponential is at most J with no pins, one high pin, all protected labels fixed, or two distinct high pins under identity boundary maps. With all protected labels fixed and up to two W labels additionally pinned, it is at most A_R J: the same local proof works because the forced repetitions f_y<=j_y even with two W pins, and the unpinned labels remain independent uniform. Deleting a low-low edge multiplies B_0 by exp(1/k), deleting one W-Y constraint by 1+1/b_y, and deleting all protected slots at one y by 1+e_y/b_y. The marginal of any available low label in any such system lies between L0=(1-a/(k-r-a))/k and U0=1/(k-r-a), both (1+O(t))/k; two nonadjacent pins have the corresponding squared bounds. These inequalities follow by conditioning on all but one vertex, and sequentially inserting low-low edges, as proved in Sections 2-3 of the previous manuscript.

In the distinct-label stratum, define d_y=|N(y) intersect H|, use exactly d_y protected forbidden slots containing all genuine prohibitions, and complete all other edge matchings. Set

    B_d=exp(-m_YY/k) product_y(k-j_y-d_y),
    N_d=k^h(1-1/k).

The family F_d consists of (i) assignments satisfying this entire auxiliary system Q_d, and (ii) the disjoint one-added-pair/slot surplus assignments of Section 5 of the previous manuscript. In (ii) an assignment violates exactly one artificially inserted regular matching pair or one artificial protected slot, and satisfies all other constraints. All are actual proper list colorings with distinct protected labels. The switching and surplus proof gives

    |F_d|-P_d >= (N_d B_d/k^2) D [1-o(1)-O(H_k eta)],    (2.2)

where P_d is the ordinary distinct-label count. If uv is an edge, its omitted surplus changes the factor only by 1-o(1), since nd<=D. All these estimates use gamma<1/2, m_XX/k=o(1), E,t=o(1), and the residual moment, not the equal-stratum exponent inequalities of the previous theorem.

For nonadjacent u,v, the equal-label virtual graph identifies them as z and coalesces parallel edges. A virtual label i selects the aligned pair of actual colors, common if i corresponds to C, exclusive otherwise. Every genuine virtual-edge forbidden relation has degree <=1 on the other vertex's side and degree <=2 on the virtual side. Its number f_w of forbidden pairs is <=k. Choose one genuine pair from every nonempty virtual label, complete to a full matching with total support M'<=2M (the identity-first completion costs at most twice the nonidentity partial support). All edges not incident z retain their original completions.

Set e_y=1 if d_y>0 and zero otherwise, and

    B_s=exp(-m_YY/k) product_y(k-j_y-e_y),
    N_s=k^(h-1), S=N_s B_s/k=k^(h-2) B_s.

Let Q_s^0 be the virtual full matching base count, P_s the ordinary equal-label count, and P_{L,s} the actual list count with equal protected labels. The switching lemma (Section 4 of the previous proof) gives

    Q_s^0 >= P_s - K (S/k) D H_k eta.                   (2.3)

Enforce extra genuine pairs at virtual high-high edges before low modifications. There are at most rd such pairs (only exclusive labels can have degree two), so the loss is at most K (S/k) rd A_R J. Keep artificial prohibitions at the high virtual labels of genuine degree zero. Then adjust the low virtual forbidden slots to the actual relations, keeping all regular completed constraints. The signed transfer comparison in Section 7 of the previous proof gives

    P_{L,s} >= Q_s^0 - K (S/k) [D eta+rd A_R J].        (2.4)

This proof uses the centered conditional high marginal and T_all<=3D. Below we retain a positive part of that comparison rather than discarding it. Throughout K denotes absolute constants, not necessarily the same at different occurrences.

The parameter choice gives, uniformly,

    r^2/k=o(1), t+E=O(m^(-gamma) log^2 m),
    A_R=m^((1-2p)/c'+o(1)),
    J-1=O(r A_R/k), eta=O(t+E+r A_R/k),
    H_k eta=o(1).                                      (2.5)

All small quantities have a strict power margin. Thus (2.2) already settles adjacent pairs, and for nonadjacent pairs the distinct stratum has strict surplus when D>0. We may assume D>0, as D=0 means constant lists on each connected component.

## 3. Recover the merged-stratum surplus

Let D_reg be the sum of d_e over edges not incident to u or v, D_vh=sum_{w in W adjacent to z}(k-f_w), and D_vl=sum_{y in Y adjacent to z}(k-f_y), where f_w is the number of genuine virtual-edge forbidden pairs. Put D0=D_reg+D_vh+D_vl. Then

    D<=2D0+2nd.                                        (3.1)

Indeed a single-hub neighbor has d_e=k-f_w. For a common neighbor its two distances sum to 2k-f_w-|L(w) intersect C|, and f_w-|L(w) intersect C|<=2d. This proves (3.1) after summation.

For d<=k/2, we strengthen (2.4) to

    P_{L,s}-P_s >= (S/k)
       [D0/3-K(D H_k eta+rd A_R J)].                   (3.2)

Here are all three positive contributions, with disjointness and normalization.

**Virtual low neighbors.** In the signed transfer argument, let D_y(i) be the genuine degree at label i, a_y(i)=1-D_y(i), and A_i=sum_y a_y(i) (zero at nonneighbors). The proof used sum_i A_i>=0; its exact value is D_vl. After extra high pairs have been enforced, the conditional base expectation at fixed i is

    E_W[I_* F_0|i]= B_s[theta+O(E+J-1+r/k)],

where theta is the full high matching acceptance probability before adding the extra pairs. This follows from the centered high marginal lemma and the one-pin moment, as in the earlier proof. Here theta>=1-m_XX/k=1-o(1). The pointwise log-ratio transfer lower bound is

    F_*-F_0 >= F_0/k [A_i-O(t)T_i-C_i],

with T_i=sum_y |a_y(i)|, sum_i T_i<=3D, C_i counting positive blocked slots, whose weighted conditional expectation is <=B_s exp(E) T_i r A_R J/k. Therefore averaging the A_i term gives the extra (S/k) theta D_vl in (2.4), with the same O(D eta) loss. Denote the resulting counted family by Q_*, which enforces every regular full completion and every base artificial virtual high prohibition at degree-zero labels.

**Regular edges.** For each artificial completed pair on an edge not incident z, fix its two endpoint labels and omit that constraint, requiring all other base constraints. Restrict z to common labels (probability 1-d/k>=1/2). All virtual genuine relations then have degree at most one, so the base constraints imply the actual ones. The fixed high endpoints (if any) are distinct from z; condition on the common-label restriction and those high pins. Every other high edge has a random endpoint, with forbidden-pair probability at most 2/k (z is uniform on at least k/2 labels). A union bound gives failure probability O(m_XX/k). Each pinned low label is available with probability 1-O(r/k): a fixed high neighbor could only be the endpoint of the omitted edge; all other high neighbors are random with maximum label probability 2/k. Conditional on high constraints and low availability, the count before low pins is at least B_s exp(-E), and the marginal factors are at least L0 (or L0^2, since two low pinned endpoints are nonadjacent after omitting their edge). Combining the high pin probability and low marginals, each class has size at least (S/k)(1-d/k)(1-o(1)). They violate exactly one regular artificial pair, so are disjoint from one another and Q_*. This recovers (S/k)(1/2-o(1))D_reg.

**Virtual high neighbors.** For each degree-zero common virtual label on z-w choose its artificial base pair and fix both endpoint labels, omitting that one constraint. All other high constraints have a random endpoint; high failure is O(m_XX/k), and low base count >=B_s exp(-E). There are at least k-f_w-d such labels for this edge: the number of degree-zero labels is k-f_w plus the number of degree-two labels, and at most d degree-zero labels are exclusive. This gives at least (S/k)(1-o(1))(D_vh-rd) (a negative lower bound is harmless). All classes violate exactly one artificial virtual high constraint, all regular constraints hold, and z is common, so they are proper for the lists and disjoint from the other families and Q_*. The positive virtual-low contribution was already included in Q_*, and is not counted again.

Combining these with (2.3), the extra high-pair loss and the signed transfer comparison yields (3.2).

Suppose now that P(G,L)<=P(G,k) with D>0. By (2.2) the equal stratum must have negative difference. For d<=k/2, (3.2) and (3.1) imply

    D<=6K D H_k eta + 6K rd A_R J +2nd.

By (2.5), the first term can be absorbed on the left and r A_R J=o(m). Therefore D=O(md). For d>k/2 the trivial D<=mk already gives D<=2md. In either case d>0 (else D=0), and (2.3)-(2.4) give

    P_{L,s}-P_s >= -S d epsilon_m,
    epsilon_m=O((m/k)H_k eta+(r/k)A_R J)=o(1).           (3.3)

The constants are uniform. The rest of the proof shows a contradiction to badness using the common-color omission mass and extra distinct-label assignments.

## 4. Large common omission mass

For y seeing H let u_y=|C minus L(y)|, and set U_C=sum_{y seeing H}u_y, summing over low vertices only. This is exactly the number of genuine-degree-zero low virtual slots indexed by common labels.

In Q_s^0 remove the exclusive-label contribution; its count is at most d S exp(E) J by the all-protected-pinned moment. Among common-label assignments, every artificial low prohibition associated to a missing common color can be removed separately. Fix the common virtual label i and the low slot given by that artificial pair, omit its constraint and require all others in Q_s^0. The remaining high constraints hold with probability 1-O(m_XX/k), and the low fixed slot avoids W restrictions with probability 1-O(r/k); the remaining low count >=B_s exp(-E) with marginal >=L0. Thus the number per omitted common-color prohibition is at least (S/k)(1-o(1)). Classes are disjoint by their unique violated base constraint, and proper in the original equal-label stratum because i is common and the removed pair is not genuine. Consequently the actual common-diagonal contribution alone is at least

    Q_s^0-d S exp(E)J + (S/k)(1-o(1)) U_C
    >= P_s+S[-d(1+o(1))+(1-o(1))U_C/k-o(d)],

where the last step uses D=O(md) and (2.5) in (2.3). If U_C>=2dk, this is strictly greater than P_s. With (2.2) it contradicts badness. Hence we may assume

    U_C<2dk.                                          (4.1)

Note that this argument does not assume the low palettes are compressed to A union B.

## 5. Upper bound on already-counted distinct assignments

For any fixed distinct-label ordered pair of protected choices, the number of assignments from F_d with that pair is at most

    K k^(h-2) B_d [1+m/k+r^2 A_R/k].                   (5.1)

For Q_d itself this follows from the moment with both protected labels fixed. For the one-added-pair/slot classes, upper-bound by all assignments satisfying the deleted-edge system and violating that completed pair or protected group, dropping any artificial-vs-genuine restriction.

- For a low-low edge, condition on all high labels, omit the edge, and use the two nonadjacent-pin upper marginal: its forbidden relation has k pairs, so probability <=k U0^2=O(1/k). The deleted baseline is B_d exp(1/k); average the moment J.
- For a W-Y edge, omit it and use the single low marginal U0=O(1/k) on the forbidden slot; the baseline changes by 1+1/b_y. For a protected group at y, omit all d_y<=2 slots and use their union probability <=2U0 and baseline factor 1+d_y/b_y. The moment is again J.
- For a regular high-high edge, drop all high constraints. Its violation probability under the independent W labels with the fixed protected choices is exactly 1/k (at least one endpoint is in W). Conditional on this violation and the label of one endpoint if both are in W, the pinned W labels are fixed, the others independent uniform. The residual moment is <=A_R J by the pinned bound in Section 2. Thus each high-high edge contributes at most K k^(h-2)B_d A_R/k.

Summing at most m low-involving groups/edges and at most r^2/2 high-high edges proves (5.1), since E=o(1), J=1+o(1). No assumption is made that the already-counted one-added-slot surplus was uniformly distributed over protected choices.

Also

    B_d/B_s = product_{y seeing both H}
                  (1-1/(k-j_y-1))
              <= exp(-n/k+r/k)= exp(-n/k+o(1)),        (5.2)

since at most r common neighbors are high. By (2.1),

    [1+m/k+r^2 A_R/k] exp(-n/(2k))=o(1).              (5.3)

Indeed the first two terms have a positive exponent margin p/(2c')>0, and the last exponent is 2gamma-1+(1-5p/2)/c'<0, precisely the fourth upper endpoint of (2.1). Logarithmic factors are harmless.

## 6. Lower bound on extra exclusive or mixed assignments

Fix any protected tuple of two distinct actual colors with distinct aligned labels. Require all high full completions and all regular W-Y and Y-Y completions, but only the genuine protected low prohibitions. Given the protected choices, high constraints fail with probability at most m_XX/k=o(1) over uniform W labels. If D_y is the number of genuine forbidden slots from the protected choices at a low vertex, then the low allowed size is at least k-j_y-D_y. At a vertex seeing H put a_y=1-D_y (in {-1,0,1}), else a_y=0. Relative to B_s, the allowed-size product has log ratio at least sum_y a_y/k-O(m(r+1)/k^2)=sum_y a_y/k-o(1), by the Taylor bound at b_y>=k-r. The low-low edge count estimate loses only exp(-E)=1-o(1). Thus the number of actual proper list assignments with the fixed protected tuple is at least

    S exp(sum_y a_y/k-o(1)),                            (6.1)

uniformly. This count includes all such assignments, not just those in F_d. We will subtract the upper bound (5.1) for the subset already counted before adding these new assignments.

### Case d>=2

Take the set T of all exclusive-exclusive tuples whose aligned labels differ (i.e. not paired by the fixed exclusive bijection). Its size is d(d-1). Under its uniform measure both chosen exclusive colors have uniform marginals in their respective d-element sets, since the excluded matching removes one tuple per element. At a low vertex seeing both hubs, the expected D_y is |L(y) intersect (A0 union B0)|/d<=1+u_y/d, because its k-element palette contains k-d-u_y common colors. At a vertex seeing one hub, D_y<=1 pointwise. Thus E_T sum_y a_y >= -U_C/d. By (6.1) and Jensen,

    actual count on T >= d(d-1) S exp(-U_C/(dk)-o(1))
                      >= d(d-1) S exp(-2-o(1)).       (6.2)

By (5.1)-(5.3), the portion of F_d on T is o(1) times the right side (even exp(-n/k) is available in place of exp(-n/(2k))). All tuples of T belong to the distinct-label stratum. Hence the actual distinct count exceeds |F_d| by at least (1-o(1))d(d-1)S exp(-2), by replacing F_d's T portion with the actual count on T. This dominates the loss S d epsilon_m in (3.3), since d>=2 and epsilon_m=o(1). With (2.2) this contradicts badness.

### Case d=1

There are no unpaired exclusive-exclusive tuples. Instead take the 2d(k-d)=2(k-1) tuples with one common and one exclusive chosen color (in either order). All have distinct aligned labels. For a low common neighbor, the expected number of forbidden slots is

    E_T D_y = (1-u_y/(k-d))
              + |L(y) intersect (A0 union B0)|/(2d)
             <= 3/2+u_y/(2d).

At a one-hub neighbor D_y<=1. Thus E_T sum_y a_y >= -n/2-U_C/(2d). By (6.1), (4.1) and Jensen,

    actual count on T >= 2(k-1) S exp(-n/(2k)-1-o(1)). (6.3)

The already-counted part is again o(1) times this lower bound, by (5.1)-(5.3). It remains to compare the possible equal loss S epsilon_m with the new gain in (6.3). By (2.1) and (2.5),

    epsilon_m=o(k exp(-n/(2k))).

In detail the target on the right has exponent 1-p/(2c') up to logarithmic factors. The t+E term of epsilon_m has exponent -gamma, strictly smaller because gamma>p/(2c')-1. The r A_R/k term has exponent gamma+(1-2p)/c'-1, also strictly smaller because gamma<2-(1-3p/2)/c'. Multiplication by m/k and H_k adds at most logarithmic factors. These margins are uniform. Therefore the added actual distinct count dominates the possible merged-stratum loss, again contradicting badness.

Both cases exhaust d>0. We have proved strict inequality for D>0 for all k in the specified interval. For larger k invoke the previous one-third theorem, and for D=0 equality holds. Greedy degeneracy bounds chi(G)<=floor(sqrt(2m))+1, so the claimed list threshold follows for sufficiently large m. QED.

## 7. Scope and remaining problem

This companion theorem excludes all maximum-codegree fractions >=7/18 from a sequence of putative extremizers with leading coefficient >2/9. It works even with high-high and low-low edges and arbitrary palettes, including a single exclusive color on each protected center. No computational assumption, no assertion about exact finite thresholds, and no new original-problem count. The unrestricted interval remains [2/9,1/3]; to lower its upper endpoint further one must treat pairs with smaller macroscopic codegree and genuine three-/four-vertex collision cores. The proof depends on the earlier protected-slot switching and signed-transfer lemmas, but not on their equal-stratum exponent argument at c>1/3 except to cover k>(1/2)m/log m. Independent review requested, particularly the merged surplus disjointness in Section 3, the conditional upper bound for previously counted assignments in Section 5, and the d=1 exponent optimization.

## 8. Graph-dependent coefficient (same proof)

In fact if a pair has codegree n=pm, the uniform asymptotic upper coefficient is at most

    beta(p)=max(1-2p,(1-p)/3).

Combine with the universal 1/3 bound when beta(p)>=1/3. More precisely, for every fixed epsilon>0 and sufficiently large m, equality (strict for D>0) holds for every k>=(beta(p)+epsilon)m/log m, uniformly in p. To verify the stronger statement, in the nontrivial range beta(p)<1/3 we have p>1/3, and restrict to c'=k log m/m<=1/2 as before. The assumption c'>beta(p) with fixed margin implies c'>1-2p and c'>(1-p)/3>=p/3. Also 2c'>1-3p/2: for p<=2/5 use 2(1-2p)>=1-3p/2, and for p>=2/5 use 2(1-p)/3>=1-3p/2. Finally c'>1-5p/2. These inequalities make every upper endpoint in (2.1) positive and, when L>0, make every difference listed immediately after (2.1) positive. All margins are uniform by the fixed epsilon. The remaining proof of Sections 2-6 depends only on these endpoint inequalities, p bounded positively below (here p>1/3), and c' bounded away from zero. It carries through unchanged. In particular beta(p)=1-2p on [1/3,2/5] and beta(p)=(1-p)/3 on [2/5,1/2]. Near-K_{2,n} graphs have coefficient <=1/6 by this method (not claimed sharp); any pair with p>7/18 by a fixed margin forces coefficient strictly below 2/9. This also excludes pair-only extremizers above 1/3 without the earlier uncentered loss payment.
