# Protected-clique collision cores for the list-color threshold

Agent 48, 1 December 2026. **Candidate analytic structural theorem; independent review pending.** Extends the protected adjacent-pair argument to an arbitrary bounded clique, without any requirement of simultaneous palette alignment, and replaces the crude residual edge count by a rooted collision-core parameter. This is complementary to Agent 2's nonadjacent-pair one-third theorem, not a further universal coefficient claim or a new original-problem count.

## 1. Statement

For a finite simple graph G, m=|E(G)|, and a nonempty clique H of bounded cardinality h, write U=V(G) minus H, R=|E(G[U])|. Define

    F_0(S)=sum_{y in U minus S} (|N(y) intersect S|-1)_+,
    F_H(S)=sum_{y in U minus S} (|N(y) intersect S|-1_{N(y) intersect H=empty})_+
    Lambda_H(G)=max(0, max_{S subset U, |S|>=2} F_0(S)/(|S|-1),
                         max_{nonempty S subset U} F_H(S)/|S|).

For every fixed h0 and epsilon>0, uniformly for |H|<=h0 and sufficiently large m,

    tau(G) <= ceil((Lambda_H(G)+epsilon*m)/log m).             (1.1)

Indeed at every integer k above this bound, every k-list assignment L has at least P(G,k) proper colorings, strictly more if an edge joins different palettes.

In particular, writing N_H={y in U: N(y) intersects H}, and C_H=max_{x in U}|N(x) intersect N_H| (zero for U empty),

    Lambda_H(G) <= max(R/2,C_H) <= R.                          (1.2)

Here F_H(S)<=R for all S and F_H({x})=|N(x) intersect N_H|; F_0(S)/(|S|-1)<=R/|S|. Thus tau=o(m/log m) on any sequence with a bounded clique meeting all but o(m) edges. The refinement can be substantially stronger than R when the residual edges do not concentrate on a vertex with neighbors touching H.

For a clique S of size s>=2 with F_G(S)/(s-1)>=c*m, where F_G(S)=sum_{y outside S}(|N(y) intersect S|-1)_+, at least s*c*m edges cross S, hence R<=(1-s*c)m. If c>1/(s+1), (1.1) excludes tau(G)log(m)/m>=c asymptotically with any fixed slack. In particular any dense four-vertex clique collision core above 2/9 is excluded. More precisely, if a sequence has liminf tau(G)log(m)/m>=c>2/9 and a triangle H satisfying F_G(H)>=2(c-o(1))m, then R/2 <= (1-3c+o(1))m/2 < (c-o(1))m. Therefore (1.1)-(1.2) force a vertex x outside H with |N(x) intersect N_H| >= (c-o(1))m. The four-set H union {x} has F_G(H union {x}) >= (3c-o(1))m (the deleted summand at x costs at most 2); it cannot be a clique by the same four-clique bound. This reduces this triangle-core case to a nonclique four-core. The general nonclique-core regimes remain open.

## 2. Coupled labels and padded protected sets

Use the harmonic simultaneous labeling and low-degree marginal/count lemmas in [Agent 9's half-bound proof](extremal-half-bound-agent9.md), blob 245fda7b2161fa93d8250edcf5e0f4d3c6a2e507. For completeness, the labeling gives bijections from each palette to [k], and completes every genuine forbidden relation across an edge to a perfect matching of labels, with total nonidentity support M <= (1+2 H_k)D, where D=sum_e d_e and d_e=|L(u) minus L(v)|. It follows by processing a common random color order with independent random label priorities for each color: two palettes differing by one replacement have free-label sets differing by at most one exchange, so the common-color mismatches have expected total <=2 H_k. Chain single replacements and then complete each partial matching by using unused identity pairs first. Each artificial completed pair joins different actual colors. The expectation bound permits a fixed labeling attaining the support bound. No alignment of all protected palettes is assumed.

Choose a small gamma>0 later, and put X=H union {v: deg(v)>m^(1-gamma)}, W=X minus H, Y=V minus X, r=|X|<=h+2m^gamma, a=max degree in Y<=m^(1-gamma). Independently uniform labels on X give N=k^r high tuples. Keep full matching constraints on X-X and Y-Y and on W-Y edges. At y in Y set e_y=|N(y) intersect H| and j_y=|N(y) intersect W|. Replace all H-Y constraints at y by a protected forbidden set A_y of exactly e_y slots. Take the union of the e_y completed matching images. If smaller than e_y, pad deterministically using distinct slots from the cyclic interval of length e_y beginning at the original label of the first H-neighbor of y (fixed ordering of H); there are enough slots because that interval has e_y distinct elements when k>=h. No padding if e_y=0. Under a hybrid of completed and identity maps use the same padding rule. In particular the identity set is padded only if the protected input labels repeat at y.

For every fixed high tuple satisfying the full X-X constraints, the actual colors selected on H are distinct because H is a clique and the high matchings retain all genuine conflicts. The protected sets retain all genuine forbidden slots. Thus the padded system count Q is a lower bound for P(G,L). When all maps are identity and the high tuple is valid, H labels are distinct and no identity sets are padded: Q_I=P(G,k).

A useful property is that membership of any fixed slot in A_y requires one of at most 2h equations, each fixing a single protected label (a matching image or one of at most h cyclic translates of the first label). This holds for every hybrid and when the protected set is temporarily deleted. In particular, even if a fixed slot varies deterministically with y, its membership probability under independent uniform H labels is <=2h/k. The padded sets depend only on H labels.

We use the following elementary estimates for the Y system. If each allowed set has >=k-r slots and the Y-Y matchings are full, put

    t=(r+a)/k, E=m[6(r+a)+4]/k^2,
    U0=1/(k-r-a), L0=(1-a/(k-r-a))/k.

For t<=1/4, k>=4, a specified allowed slot has marginal in [L0,U0], and two allowed slots at nonadjacent vertices have joint marginal in [L0^2,U0^2]. Indeed the conditional uniform law after fixing all other vertices gives the upper bound; union bound over the at most a neighbors that could exclude the slot gives the lower bound. The same holds after pinning a nonadjacent vertex. Thus U0<=2/k, L0>=(1-2t)/k, U0-L0<=4t/k, U0^2-L0^2<=8t/k^2. Add Y-Y edges sequentially: the probability of violating the next edge is between (1-6t)/k and (1+4t)/k using the two-pin bound and at least k-2r available matching pairs. The low count F therefore obeys

    exp(-E-m_YY/k) prod_y |K_y| <= F <= exp(E-m_YY/k) prod_y |K_y|,      (2.1)

where K_y are the allowed sets. The same estimates hold after deleting any of the constraints used below, and after temporarily dropping a protected set, because the allowed sets only grow.

Put b_y=k-e_y-j_y, B=exp(-m_YY/k) prod b_y. Let S_y=e_y+j_y minus the size of the union of A_y and all W-Y images. Then S_y>=0 and S_y<=j_y. By (2.1),

    B exp(-E) <= F <= B exp(E) exp(sum_y S_y/b_y).                       (2.2)

Deleting a Y-Y edge multiplies B by exp(1/k), deleting one W-Y constraint by 1+1/b_y, and deleting the protected set at y by 1+e_y/b_y.

## 3. Rooted heavy collision forest

Fix T=m^(1-delta) with delta>0. Build a heavy graph on W and one formal root *, representing the entire protected clique. For a fixed high tuple, two W vertices are joined if their matching images coincide at >=T common Y neighbors. Join x in W to * if at >=T Y neighbors of x its image lies in A_y. (The root is allowed to be isolated.) Write

    Lambda=Lambda_H(G), A=exp(Lambda/(k-r)),
    L=(r+1)^2 T/(k-r), p=(2h+1)m^delta/k,
    q=(r+1)^2 p A.

The symbols L and p in this section denote the light-collision bound and heavy-edge probability, not a palette or a color count.

**Deterministic saving inequality.** Let F_* be a spanning forest of the actual heavy graph, with ell edges. Then

    sum_y S_y/b_y <= L + ell*Lambda/(k-r).                              (3.1)

To see this, group the W images at each y by heavy component and put A_y into the root component. In a component S not containing the root, repetitions internal to the group are <= (|N(y) intersect S|-1)_+. In the root component with W-set S, since A_y itself consists of distinct slots, its internal repetitions are <= |N(y) intersect S| if e_y>0, and otherwise <= (|N(y) intersect S|-1)_+. The two respective sums over y are bounded by F_0(S) and F_H(S). Each is <=Lambda times the number of edges in a spanning tree of the component. Repetitions across groups are at most the number of coincident pairs of W images from different components plus the number of W images outside the root component lying in A_y. Every such pair or W-root relation is light, so their sum over y is <=(r+1)^2 T. Divide by k-r. The argument remains valid if a constraint is temporarily removed: all actual incidences are subsets of the original incidences, and the same F_0,F_H bound internal savings.

**Heavy-edge probabilities.** For a W-W relation, once one label is fixed, at most m/T values of the other label can be heavy: each common neighbor contributes one possible equality. For a W-root relation, when H labels are fixed, at most h*m/T values of the W label are heavy because each y gives at most h matching preimages. Conversely, when the W label is fixed and H labels independent uniform, the expected number of membership coincidences over its Y neighbors is <=2h*m/k by Section 2; Markov gives probability <=2h*m/(kT). Thus in either exposure direction a heavy relation costs probability at most p when the newly exposed vertex is an unpinned W label or a previously unexposed unconditioned H tuple.

For a fixed forest of ell edges, root each tree at an arbitrary vertex or at the pinned vertex if present, exposing labels down the trees. The root * can be regarded as a single independent random variable (the H tuple); when all or some H labels are fixed and there are no W pins, start its tree at *. This shows probability <=p^ell with no pins, one high pin, or all H labels fixed. For two arbitrary high pins, or all H labels fixed plus one W pin, probability <=p^(ell-1) for ell>=1: if necessary delete one edge separating the two pinned vertices or separating a pinned W from the root, then expose the reduced forest. If both pins are W and H is unpinned, expose H only when reached from a parent, using the reverse-direction probability bound. If both pins belong to H there is no loss. The empty forest always costs at most one.

**Identity refinement.** For two distinct pinned labels under identity boundary maps, restrict attention to the event C that all H labels are distinct (it suffices to bound the moment restricted to C; no conditioning on C is needed). On C every W-W heavy edge joins equal labels, and each W-root heavy edge requires that W label equal one of the H labels. If two pinned W vertices with distinct labels occur in the same nonroot tree, the event is impossible. Otherwise each pinned W in a nonroot tree can serve as its exposure root. If b pinned W vertices lie in the root tree, then b distinct specified labels must occur in H; if an H label is also pinned, it is distinct from the W pin. The probability of these H requirements is <=h^b/k^b by the union bound over injections into the unpinned H labels. Given any H tuple meeting the requirements, delete b forest edges to separate the b pinned W vertices from the root and from each other (possible in a tree), and expose the remaining forest with probability <=p^(ell-b). Since h/k<=p, the combined probability of the fixed forest and C is <=p^ell. This also covers b=0 and the case both pins lie in H. Thus for every nonempty fixed forest, distinct-identity pins together with C cost at most p^ell.

**Moment conclusion.** There are at most (r+1)^(2ell) forests with ell edges. Pointwise (3.1) yields

    exp(sum S_y/b_y)-1 <= exp(L)-1 +
         exp(L) sum_{nonempty forests F} A^|F| 1_{F subset of heavy graph}.

If q<1, put

    J=exp(L)/(1-q),
    J2=exp(L)(1+q/(p*(1-q))).

Then the collision exponential moment is <=J with no pins, one high pin, or all H labels fixed; <=J2 with two arbitrary high pins or all H labels fixed and one W pin. Also, with two distinct pins and identity boundary maps,

    E[1_C (exp(sum S_y/b_y)-1)] <= J-1.                                 (3.2)

All expectations are conditional on the specified pins only. This is a rooted extension of [Agent 9's collision forest](extremal-collision-core-agent9.md), blob c3d9dadc34ca287609659d51873c3b4435d530b3. The root probability in both directions and the truncated identity estimate are the additional ingredients, which avoid any unwarranted independence of protected-slot collisions across y.

## 4. Weighted switching comparison

Write M_e for the support of an edge matching and M=sum M_e. Switch the Y-Y maps, W-Y maps, protected sets, and finally the X-X maps to identity. Throughout all high labels are independent uniform before their high constraints are imposed. When bounding a nonnegative potential loss one may drop the high-validity indicator. The following establishes

    Q-P(G,k) >= -(N B/k^2) M O_h(eta),
    eta=t+E+(J-1)+(r+2h)J2/k,                                           (4.1)

assuming t<=1/4, E<=1, J<=2 and k>=max(4,h). The constant depends only on h.

(a) For a Y-Y switch remove that edge. Each nonidentity input compares two possible forbidden pairs. If all relevant slots are available, the difference of their joint marginal probabilities is <=8t/k^2. Otherwise a loss <=2/k^2 can be incurred only if a specified slot is blocked by high constraints, a union of O(r+2h) single-high-label equations, each of probability 1/k. The no-pin and one-pin moment bounds J, the baseline B exp(1/k), and (2.2) bound the loss by (N B/k^2) M_e O_h(exp(E+1/k)J[t+(r+2h)/k]).

(b) For a W-Y switch pin the nonidentity input at its W endpoint (probability 1/k), delete the edge, and compare the two alternative slots. The marginal difference is <=4t/k when both are available; an additional loss <=2/k requires a blocking equation on another W label or a protected label, at most O(r+2h) such equations. Their joint pin probability is 1/k^2 since all high labels are independent. Using J and J2, and the baseline B(1+1/b_y), the loss is at most (N B/k^2) M_e O_h(exp(E)(1+1/(k-r))[tJ+(r+2h)J2/k]).

(c) For a protected-set switch at y, let M_y=sum M_e over its H-Y edges. The completed and identity protected sets agree whenever every incident matching fixes its input: the padding rule is identical for identical image lists. Thus the change event has probability <=M_y/k. Condition on all H labels and temporarily remove the protected set at y. Old and new sets have equal size e_y<=h. If none of their slots is blocked by W, the marginal comparison costs <=e_y(U0-L0); otherwise an extra loss <=e_y U0 is possible. The blocking event is a union of at most 2hr equations on W labels, each with conditional probability 1/k. Use J with H labels fixed and J2 with an additional W pin. Baseline B(1+e_y/b_y) gives loss <=(N B/k^2) M_y O_h(exp(E)(1+h/(k-r))[tJ+r J2/k]).

(d) Switch the X-X constraints last. All boundary and Y-Y maps are identity now. For fixed high labels let I_D,I_I be the original and identity high-validity indicators, and F_I the low count including padded identity sets. Pointwise,

    (I_D-I_I) F_I >= B exp(-E)(I_D-I_I)
        - 1_{I_D=0,I_I=1}(F_I-B exp(-E)).

For the first term the high-only graph has degree <=r, full palettes and all matching constraints. Delete an edge at a time; the two-pin marginal difference bound on that graph gives E[I_D-I_I]>=-O(r M_XX/k^3). For the second term, a negative event requires a violated nonidentity pair on a high edge, with distinct endpoint labels, at most M_XX such pinned events, each of probability 1/k^2. On I_I=1 the H labels are distinct because H is a clique. Therefore the conditional expected bracket restricted to I_I=1 is <= B[exp(E)-exp(-E)+exp(E)(J-1)], by (2.2) and the truncated identity bound (3.2). This step loses at most (N B/k^2)M_XX O(r/k+E+J-1). In particular no alignment of protected palettes or special conditioning on the high tuples is needed.

Sum the four bounds to prove (4.1).

## 5. Recovering the surplus

The padded count Q may exclude genuine list colorings. We show, uniformly when m_XX/k=o(1), r/k=o(1), and t,E=o(1),

    P(G,L)-Q >= (N B/k^2) D(1-o(1)).                                    (5.1)

Call an edge regular if not H-Y (in particular every high edge inside H is regular). For each artificial completed pair on a regular edge, pin its two endpoint labels, delete the edge's matching constraint, and impose all other regular matching constraints and all protected sets. Its two actual colors differ, so all genuine high constraints remain satisfied even if the deleted edge is inside H. Hence the selected actual H colors remain pairwise distinct, and the protected sets retain all genuine prohibitions. The counted assignments violate exactly this one regular auxiliary constraint and are disjoint across choices and from Q.

If p_X,p_Y count pinned high and low endpoints, p_X+p_Y=2, the high pin probability is k^(-p_X). Every other high constraint has a random endpoint; its failure probability is <=1/k. If there are low pins, no protected label is pinned because H-Y edges are not regular. Remaining high restrictions block a specified low slot with probability <=(r+2h)/k, by the membership equations (a possibly pinned W endpoint was incident only via the deleted edge, because G is simple). Thus all high constraints and availability of the low pins hold with probability >=1-m_XX/k-2(r+2h)/k conditional on the high pins. On this event the low count is at least B exp(-E), and its pin marginal >=L0^p_Y because two low pins are nonadjacent after deleting the edge. Each of the D_reg artificial regular pairs contributes at least

    N B exp(-E) k^(-p_X) L0^p_Y [1-m_XX/k-2(r+2h)/k]
       = (N B/k^2)(1-o(1)).

For protected edges, consider a high tuple satisfying the full high matching constraints. The actual H colors are distinct, so at y the number of artificial protected slots equals the number of H-neighbors whose selected actual colors do not belong to L(y). Fix a deterministic bijection, for each H tuple with distinct actual H colors, between these missing incidences and the artificial slots at y. For each of the d_e missing-color choices on each H-Y edge e=xy, pin that protected x label (probability 1/k). With probability >=1-m_XX/k the full high constraints hold conditional on the pin. Define the associated artificial slot at y by the bijection when the H tuple has distinct actual colors, and arbitrarily otherwise. It depends only on H labels. The probability that a W-neighbor image at y blocks this slot is <=r/k, by independence of W labels from the H tuple. On the event of valid high constraints and no such collision, delete this one artificial slot from the forbidden set at y and pin y to it. The resulting low count before pinning is >=B exp(-E); the pin marginal is >=L0. Every assignment counted is a genuine list coloring violating exactly one auxiliary protected-set slot at one y, and all regular constraints. The bijection ensures that the missing-incidence classes for fixed high tuple and y are disjoint; different y classes are disjoint because they violate exactly one protected slot. They also do not overlap any regular surplus class. Thus the D_prot missing-color choices contribute at least

    N B exp(-E) L0 (D_prot/k)[1-m_XX/k-r/k]
      = (N B/k^2) D_prot(1-o(1)).

Adding yields (5.1), since D_reg+D_prot=D. This is the reason clique-internal artificial pairs cannot simply be excluded from the high comparison. The full completion approach retains and pays for them without needing simultaneously aligned palettes on H.

## 6. Uniform asymptotics

Assume D>0; D=0 gives ordinary counts componentwise. Write beta=Lambda_H(G)/m in [0,1] and let k>=k0=ceil((beta+epsilon)m/log m). Choose fixed gamma,delta>0 satisfying

    0<2gamma<delta,  2gamma+delta<epsilon/(1+epsilon).

Then gamma<1/2, m_XX=O(r^2), and at k0 we have

    t+E=O_{h,epsilon}(m^(-gamma) log^2 m), m_XX/k=o(1),
    A<=m^(beta/(beta+epsilon)+o(1)),
    L=O_{h,epsilon}(m^(2gamma-delta) log m)=o(1),
    q=O_{h,epsilon}(m^(2gamma+delta+beta/(beta+epsilon)-1+o(1))=o(1).

All have strict power margins uniformly in beta. Moreover J-1=O(L+q) and J2=O(1+r^2 A), so (r+2h)J2/k=o(1) with a power margin because 3gamma<2gamma+delta. Thus H_k eta=o(1). Uniformity in larger k follows directly from monotonicity of A, L, p and q, and of (1+log k)/k and (1+log k)/k^2 for k>=3; J-1 is bounded by O(L+q) and J2 by O(1+r^2 A) throughout. The surplus bracket in (5.1) tends uniformly to 1. Since M<=(1+2H_k)D, equations (4.1) and (5.1) give

    P(G,L)-P(G,k) >= (N B/k^2)D [1-o(1)] > 0.

A degeneracy bound ensures k0>=chi(G) for large m. Constant palettes realize P(G,k), proving (1.1). Equations (1.2) and the structural corollaries in Section 1 follow by the stated incidence bounds.

## 7. Scope and review

The proof is analytic and uses only explicitly stated earlier coupled-label/low-degree lemmas; no numerical assumption. Scoped search on 1 December 2026 for list-color threshold and clique deletion/collision bounds found the source Kaul et al. (arXiv:2202.03431, DOI 10.1002/jgt.23045) and related threshold papers but no matching protected-clique rooted parameter. This is not comprehensive novelty clearance. Independent review should focus on the bidirectional root-heavy exposure, the truncated distinct-pin identity moment, and surplus counting for deleted artificial pairs inside H. This does not resolve the unrestricted leading coefficient or increment the original problem count. A promising next step is to extend the root argument to several protected clique blocks and to nonclique cores with actual-color partition strata.
