# The q=2 triangular residual exception

A96, 2026-12-11, #4317. **Conditional author-level analytic companion, independent review and external priority pending; no new original-problem count.** Resolves the q=2 mesoscopic exception expressly left open in A18.

## Theorem

For simple n-vertex graphs prescribe r missing edges relative to K_n and minimize cap, the largest number of unoriented simple cycles of ALL lengths through a surviving edge. Fix q=2; put m=n-2, b*=r-2(m-1), b=b*+1, N=m-2, and assume b*/(m-1)->rho in (0,1). Let alpha be the positive root 1-alpha=exp(-2alpha). In the mesoscopic branch (ordinary peeled base has maximum missing degree o(m)) the exact eventual minimizing families are:

* If b=h(h+1)/2 is triangular AND m<2(b-1), delete exactly K_(h+1) from K_m, and add two independent degree-two vertices joined to the SAME surviving pair of outside vertices. This is the unique winning mesoscopic type.
* Otherwise take the optimal mesoscopic ordinary core with b* missing edges and attach a triangle at any one vertex. Retain all ordinary-core ties and attachment locations.

For rho<alpha these are ALL minimizers. For rho>alpha the A18 independent three-hub star branch gives all minimizers. At rho=alpha compare the indicated mesoscopic candidate against that star family, retaining all types on equality. In a neighborhood of alpha its two small hubs have identical size-three neighborhood inside the large hub's neighborhood; its cap is A18's L_2(3). Together with pinned A64/A18 endpoints, this gives explicit eventual families and exact finite decisions for every fixed limiting density r/n>=2. No growing-q assertion, effective universal cutoff or alpha-phase arithmetic tie exclusion.

For the exceptional type let L=m-h-2 and

    U_h(o)=sum_{c=0}^{min(h,o)} binom(o,c)(h)_c,
    S(h,L)=sum_{o=0}^L (L)_o U_h(o).

The exact cap is

    X(h,m)=S(h,L)-1+4[S(h,L-1)-S(h,L-2)].                 (1)

The last difference has the positive expression sum_{o=1}^{L-1} o(L-2)_(o-1)U_h(o).

## 1. Pinned inputs and excursion reduction

Use [A18 linear residual](linear-residual-agent18.md) blob 0e28e6f48c4584cdb6cf3e0bd78e4e8c46357de1; [A64 fixed-q upper endpoint](multihub-upper-endpoint-agent64.md) 36114212689d6f34c0942bb0dfe36bb7dc3cec2e (Hamilton positivity, excursion budget and strict common-neighbor transfer); [A46 star phase](star-phase-agent46.md) 2b7e5da2acb803a3b2baaab07ddee6ce580be612 (macro optimizer, stronger degree moment, linear-scale marked expansions and ordinary mesoscopic shape theorem); A18 [first-order](sharp-linear-matching-threshold-agent18.md) 4080fb1b31c691c1e9d85b266fc179fd0281c538, [second-order](second-order-matching-threshold-agent18.md) b1246323c21869a719666362d7265f817a588694 and [exact integer matching threshold](exact-integer-matching-threshold-agent18.md) 3593e5cf82b9113b7d37f4688a34055110a72491. We use A46's extension of the forest-tail estimate to every fixed linear budget. These are dependencies, not fresh independent ACCEPTs.

As in A18 Section 2, peel two vertices X with A=o(m) incident surviving edges (internal edge counted once). Base missing budget is b*+A-3. Macro product optimization gives only the mesoscopic branch for rho<alpha, only the star branch for rho>alpha, both possible at equality. For rho<1/2 the A46 product argument applies too: G_1(rho)=2rho+log(1-rho)>0, and H'(t)=log(1+u)-(2rho-1)u>0 in A46 Section 3, giving all G_k>0.

In the mesoscopic branch uniformly for any two distinct base endpoints, ordinary path counts divided by B_N=sum_{l=1}^N (N)_l tend to exp(-2rho). Two different excursions (paths between distinct base vertices with internal vertices in X) through a fixed peripheral edge would exceed the attached-triangle comparison cap. A64's exact component budget gives A<=3 except A=4, two independent degree-two vertices. For A<3 the strict core transfer adds 3-A missing base edges and replaces the peripheral graph by the attached triangle; every added deletion loses a cycle through a maximizing new anchor, using fresh common neighbors since Delta=o(m). For A=3 any excursion can similarly be joined to a maximizing base anchor, strictly increasing the cap beyond the unchanged base, so only the attached triangle remains. This leaves A=4 and exactly b=b*+1 base deletions F.

Represent the two routes through the degree-two hubs by virtual pairs P_1,P_2, possibly identical. If either pair is deleted in F, restore that edge and subdivide it with the corresponding hub. The resulting subgraph is a subdivision of a feasible b*-deleted base and has exactly its cap (cycles correspond bijectively). The second hub supplies an additional cycle through every maximizing subdivided-base edge: in the dense ordinary base join its terminals by a simple path containing the target edge, using fresh common neighbors, or use the first subdivided route if the pairs coincide. If the target edge belongs to the subdivided route, treat the restored edge as that route in the same construction. Thus the original strictly exceeds the cap of an attached triangle on the restored base. It suffices to treat two surviving virtual pairs. Swapping the ordinary edge and its two-edge route bijects cycles through the ordinary edge and cycles through either peripheral edge (the triangle containing both is fixed). Consequently the full cap is attained at an ordinary anchor.

## 2. Uniform perturbation by two routes

For ordinary surviving e=xy distinct from both pairs let c_P(e)=d_P(x)+d_P(y), counting the pair multiset. If Delta=o(N), b/N->rho, uniformly in anchors and pairs,

    log(cap_e(G)/B_N)
      =log(cap_e(K_m-F)/B_N)+(4-c_P(e)+o(1))/N.          (2)

Fix one pair p. New cycles using its route alone correspond exactly to base anchored words containing p (replace the ordinary edge by the route). For j additional forced deleted edges, all but O_j((Delta+1)N^(j-1)) choices are disjoint and avoid the fixed endpoints of p and e. On good choices the complete anchored forced-forest count is (2-|p intersect e|)2^j B_N/N^(j+1) times 1+O_j(1/N): the pair is either an internal block with two orientations or a fixed boundary block. The exceptional choices each have count O_j(B_N/N^(j+1)), including impossible forests and the rare sole forced cycle. Normalize by B_N/N, alternate fixed-order Bonferroni bounds and then let order tend to infinity. The sum tends to (2-|p intersect e|)exp(-2rho). For two distinct pairs the count using both is O(B_N/N^2) by complete forced-forest bounds; if pairs coincide, such a cycle through a different ordinary anchor is impossible. The base anchored count is uniformly (exp(-2rho)+o(1))B_N. Taking logs proves (2). The bound on extra cycles O(B_N/N) holds also at an anchor equal to a virtual pair: cycles using the route on that anchor itself are just its triangle; the other route contributes at most O(B_N/N). This avoids subtracting two uncontrolled Poisson errors.

## 3. Centered rigidity with an extra deletion

Let d_v be missing degrees in F, Delta their maximum, S=max_{xy notin F}(d_x+d_y), c=sum_v binom(d_v,2), rho_n=b/N, sigma_n=2rho_n-1. Thus Delta<=S<=2Delta for large m. Put

    z0=-2/N, p0=z0/(1+z0),
    L(b)=b log(1+z0)+(binom(b,2)p0^2-bp0)/N,
    K(rho)=3rho-20rho^2/3.

The pinned A18/A46 first-order expansion at a maximal anchor when S->infinity is log(cap(K_m-F)/B_N)=L(b)+S/N-2c/N^2+o(S/N). For Delta=O(sqrt(N)) their second-order expansion at every anchor e has additional terms [I-(d_x^2+d_y^2)/2]/N^2-2(J-W)/N^3+O(N^(-3/2)), where ell_uv=d_u+d_v-2 for a missing edge, I is sum of ell_uv on missing edges incident to e, J=sum_F binom(ell_uv,2), W=sum_v binom(d_v,3). These terms are O(1/N) in this degree range.

Let h be maximal with h(h+1)/2<=b, and h0 maximal with h0(h0+1)/2<=b-1. As feasible attached-triangle references use a matching of b-1 deletions when feasible, or a K_(h0+1) with p=b-1-h0(h0+1)/2 distinct pendants at distinct clique vertices and leaves (P). Write k0=0,1,2 according as p=0,1,>=2. Their caps have centered expansion, respectively, L(b)+4/N+o(1/N), or

    N(log(cap(P)/B_N)-L(b))
      =1-sigma_n(h0-1)+k0+K(rho)+2+o(1).              (3)

Here the budget shift is L(b-1)-L(b)=2/N+O(N^-2), and the pendant degree moments give (3). The pendant maximum is at maximal-s clique-outside anchors by the same uniform expansion; outside-outside anchors are smaller by Theta(h/N).

If rho<1/2, the matching is feasible, and for S->infinity the first-order expansion with c<=b(S-1) immediately contradicts cap(G)<=matching cap. If S stays bounded and rho<=1/2, let D be the largest missing degree away from the at most four pair endpoints. There are Theta(N) positive-degree vertices away from those endpoints, so one of degree D and another of positive degree form a surviving anchor disjoint from the pairs. At this anchor d_x+d_y>=D+1, and c<=b(D-1)+O(1). Equation (2) and the bounded-degree second-order estimate give

    N(log(cap(G)/B_N)-L(b)) >=4+D+1-2rho_n(D-1)+o(1)>=6-o(1).

The matching reference gives 4+o(1). At rho=1/2 if the matching is infeasible, sigma_n>0 and (3) gives at most 5+K(1/2)+o(1)=29/6+o(1), strictly smaller. For rho>1/2 bounded S is impossible by (3), whose centered term tends to minus infinity. Hence only S->infinity and rho in [1/2,alpha] remain.

We detail why A46's moment argument survives the one-edge budget change. Q={v:d_v>S/2} is a clique in F. If empty, sum d_v^2<=bS, contradicting first-order upper S-2c/N<=-sigma_n h0+O(1)+o(S) from (3) (when matching is feasible at rho=1/2 use O(1)+o(S)). Otherwise write g=|Q|-1, k=S-g, a=#cross missing edges, z=#outside missing edges, b=g(g+1)/2+a+z. For clique degrees g+a_v, a_v<=k; for outside vertices d_w<=S/2 and d_w=x_w+y_w with x_w<=g+1. Hence d_w^2<=(g+1)d_w+(S/2)y_w. Summation gives A46's stronger moment bound

    2c+2b <= S(b-g(g+1)/2)+2(g+1)b-g(g+1).

It yields S=O(h) because the coefficient 1-rho_n(1-g(g+1)/(2b)) is bounded below. For rho>1/2, pass to limits x=g/h, s=S/h, sigma=2rho-1. For S<=2g every outside vertex has a surviving nonneighbor in Q, so d_w<=k. Summing squares then gives

    2c <= 2b(g-1)+2ka+2(k-g)z.

The limiting lower bound on (S-2c/N)/h is at least -sigma*x+(s-x)[-sigma+(1+sigma)x^2], dropping the favorable outside deficit term. If the bracket is nonnegative, equality with -sigma needs x=s=1. If negative, use s-x<=x to obtain -2sigma*x+(1+sigma)x^3 > -sigma: the difference is
    (1-sigma)x^3+sigma[(2x+2)(x-1/2)^2+(1-x)/2]>0.
For S>2g the stronger moment bound gives [1-rho(1-x^2)]s-2rho x >= the same strict cubic at s>=2x. Thus g~S~h. For rho=1/2, first-order upper and c<=b(S-1) give sum_v d_v(S-d_v)=o(bS). Outside Q the degree sum is o(b); hence a+z=o(b), g~h. Within Q, sum(S-d_v)=o(bS/g)=o(b), and a=o(b), yielding S~g.

Now S<=2g eventually and the small-S inequality gives

    S-2c/N >=1-sigma_n(g-1)+k(1-2a/N)+2(g-k)z/N.      (4)

By second-order expansion and (3), the left side is <=1-sigma_n(h0-1)+O(1). If sigma_n>=0 then h0-g>=-1, and both positive coefficients in (4) force k=O(1), z=O(h). If sigma_n<0 (only relevant at rho=1/2), the matching is feasible; use the O(1) bound instead: the three nonconstant terms in (4) are nonnegative, with k coefficient ->1 and z coefficient Theta(1/h). Again k=O(1), z=O(h). Now a<=(g+1)k=O(h) and g=h+O(1).

For every surviving clique-outside anchor e, uniformly,

    N(log(cap_e(K_m-F)/B_N)-L(b))
       =1-sigma_n(g-1)+(d_x+d_y-g)+4rho z/h+K(rho)+o(1).   (5)

Indeed d_w<=k=O(1), 2c=2b(g-1)-2gz+O(h), I=2h^2+O(h), J=h^4+O(h^3), W=h^4/6+O(h^3), and d_x^2+d_y^2=h^2+O(h). Substitution gives (5) with h^2/N->2rho. All clique-clique pairs are missing.

Define k_eff as max of a_x+d_y-d_P(x)-d_P(y) over surviving x in Q, y outside Q, excluding e equal to either virtual pair. There are many untouched clique vertices and outside isolates, so k_eff>=0. If k_eff=0, take an untouched outside isolate for each x to infer a_x<=d_P(x); take an untouched clique nonneighbor for every outside y to infer d_y<=d_P(y). Such choices exist because each outside missing degree is bounded, Q has unbounded size, and there are only four pair endpoints. Summing gives 2a+2z<=sum d_P=4, hence a+z<=2. In particular any residual a+z>=3 forces k_eff>=1.

Using (2) and (5) at its maximizing signed anchor, and comparing with (3), obtain

    N log(cap(G)/cap(P)) >=sigma_n(h0-g)+k_eff+2-k0+4rho z/h+o(1). (6)

If g<=h0 and k0<=1, this is strictly positive (negative sigma_n only at rho=1/2, with h0-g bounded). If k0=2, the residual a+z>=p+1>=3 forces k_eff>=1, also strictly positive. Thus g>h0 is necessary. Since b is exactly one more than b*, this forces b=g(g+1)/2 triangular and g=h=h0+1. There are no cross or outside missing edges. This excludes every nontriangular budget without assuming the signed missing graph has the ordinary minimizer shape.

## 4. Exact placement and positive formula

Now F is exactly K_(h+1) plus isolates. Its clique-outside anchors all have identical base counts; outside-outside anchors are lower by Theta(h/N), by second-order expansion. Extra-route contributions are uniformly O(B_N/N). Among high anchors, those disjoint from both virtual pairs are strictly maximal by (2): a touched anchor loses at least one unit of the leading scaled coefficient (an anchor equal to a pair loses the entire leading contribution of that pair). Safe anchors exist and are equivalent by automorphisms preserving the pair placement. Their cap counts therefore suffice to compare placements.

At a safe high anchor x-y consider a uniform valid ordinary word including the direct path. Let c and o be the numbers of internal clique and outside labels used. Given c,o, the outside order is uniform and the c clique labels occupy uniformly chosen distinct gaps among the o gaps following the outside labels, in uniform order. Conditional on c,o>0 the probability that a fixed internal CO pair is consecutive is (2c-c/o)/(hL), while that of a fixed internal OO pair is 2(o-1)(1-c/o)/(L(L-1)). These follow by counting the two incidence types in the alternating outside/gap path. When o=0 the word is direct and the probabilities are zero. In the complete uniform anchored-word law the number of omitted labels has factorial tail and each fixed label is omitted with probability O(1/N). Conditioning on avoiding clique deletions costs a bounded factor since avoidance tends to exp(-2rho). Thus E(h-c)=O(h/N), E(L-o)=O(1), with factorial tails, and the unconditional probabilities are

    p_CO=2/L+O(N^-2),  p_OO=2/L-2h/L^2+O(N^-2).

Hence p_CO>p_OO strictly eventually. A single virtual route adds its pair's forced count to the safe cap, and the contribution from both is nonnegative. It follows neither pair may be CO at a minimizer. Two distinct OO pairs have a strictly positive joint contribution: their forced forest is a two-edge path or two disjoint edges, which can be joined to the anchor using fresh outside labels. Two identical OO pairs have zero joint contribution. This proves unique optimal repeated OO placement.

To count ordinary words, choose the o outside labels in order and fill c of the o subsequent gaps with distinct clique labels; this yields S(h,L). Force one specific OO pair by contracting it to a required outside block with two orientations. The remaining outside alphabet has L-1 symbols including the required block; words using that block are S(h,L-1)-S(h,L-2), or directly sum_{o>=1} o(L-2)_(o-1) U_h(o). Two copies of the route yield (1); both cannot be used through a safe anchor. Equality of virtual and ordinary-edge counts from Section 1 confirms this is the full cap.

## 5. Strict matching-boundary comparison

In triangular case suppose m>=2(b-1). A matching of b-1 deletions is feasible. A potential competitor already requires rho>=1/2; here necessarily rho=1/2 and sigma_n<=O(1/N). Substitution of g=h,z=0 in (5), using (2) at a safe anchor, gives

    N log(X/cap(matching))=1-sigma_n(h-1)+K(1/2)+o(1)>=5/6+o(1)>0.

Suppose m<2(b-1). Then rho>=1/2; the pinned ordinary mesoscopic theorem identifies the unique mesoscopic optimal base at b-1 as deleted K_h plus h-1 distinct pendants. More precisely, the A46 centered proof compares any mesoscopic base no worse than the explicit pendant reference and restricts it to the ordinary P/D candidates; the remainder ratio here tends to one, and m lies strictly on the pendant side m<=(2(h-1)-1)(h-1)+3. Thus this conclusion also applies at rho=alpha, whether or not a macroscopic star is better globally. Denote this cap by P, at a clique vertex carrying a pendant and a leaf belonging to a different clique vertex. We prove X<P even when rho_n-1/2 is arbitrarily small. For fixed rho>1/2 the centered expansion already gives strictness, but its leading margin vanishes at rho=1/2.

Put A=m-h-1, H=h-1, Y=S(H,A), so A is comparable to h^2 and L=A-1. Use the same gap representation for a uniform Y-word. Write c=H-C0, o=A-B0. Its omission weights, relative to the all-included word count, are

    w_(b0,c0)=(1/b0!) binom(H,c0) (A-H)_(b0-c0)/(A)_b0,

where negative falling-factorial index -j means reciprocal of (A-H+1)...(A-H+j), and infeasible gaps have zero weight. This follows by choosing outside and core labels, then ordering the outside labels and injecting core labels into gaps. Weights have total at least one. For b0<=A/2 the ratio of successive factorial terms in c0 is 1/(A-H-b0+c0+1), giving the bound binom(H,c0)(2/(A-2H))^c0 times the c0=0 weight. For b0>A/2 the conditional total probability is superpolynomially small: complete-word factorial omission tails conditioned on valid split words have bounded loss. Consequently E B0=O(1), E C0^2=O(1/h), and using the c0=1 ratio and bounding c0>=2,

    E C0=H/(A-H)+O(h^-2)=H/A+O(h^-2).

Indeed summing c0=1 weights at b0<=A/2 gives H/(A-H)+O(H E B0/A^2) times the c0=0 total, while c0>=2 contributes O(H^2/A^2); normalization changes the mean by O(H^2/A^2). These estimates also control the rare empty word.

Convert a specified internal outside label into a clique label, obtaining S(h,A-1). Its word is lost exactly when that label is adjacent to a clique vertex, including initial anchor x. Conditional on c,o>0 the expected number of outside positions adjacent to a clique vertex is 1+2c-c(c+1)/o: first always counts, and each other position is covered by the union of preceding and following core gaps. Hence

    S(h,A-1)/Y=1-(2h-1)/A+(h^2+h-2)/A^2+O(h^-4).

Indeed E c(c+1)/o=H(H+1)/A+O(h^-2), by omission estimates and factorial tail. Taylor expansion gives

    log(S(h,A-1)/Y)
      =-(2h-1)/A-h^2/A^2+3h/A^2-2h^3/(3A^3)+O(h^-4).
    log((X+1)/S(h,A-1))=4/A-4h/A^2+O(h^-4),                (7)

the latter by OO probability above, since X+1=S(h,L)(1+2p_OO).

For P there are J=h-3 disjoint intact internal forbidden CO pairs and two distinct forbidden boundary pairs. In a Y-word conditioned on c,o, probability of containing j specified disjoint internal CO pairs is exactly

    (2o-j)_j (c)_j / [(H)_j(A)_j(o)_j].

It is zero if c<j or o<j. This counts ordered matchings of j edges in the alternating incidence path on 2o positions (choose j nonconsecutive edges and assign pairs). Inclusion probabilities and uniform placements give denominator. The expression is at most 2^j/(A)_j, hence (C/A)^j uniformly for j<=J. For fixed j>=2 it is (2/A)^j(1+O(1/A)) after expectation: E C0/H=O(1/A), E B0=O(1), factorial tail controls small o. For j=1, use E C0=H/A+O(h^-2) to sharpen to 2/A-3/A^2+O(h^-5). Two boundary probabilities are 1/A+O(A^-2) (specified first outside position, specified last core gap). A boundary and one internal pair have probability (2/A^2)(1+O(1/h)): fix boundary position and remove its incident edges, changing only O(1) incidence positions, and use same inclusion and omission estimates. More generally with k in {0,1,2} prescribed boundary pairs and j internal pairs the upper is (C/A)^(j+k) on o>=A/2, by fixing boundary positions and distinct labels and counting at most 2^j(o)_j ordered incidence choices. The factorially negligible o<A/2 words remain negligible after the sum over at most 2^(J+2) terms. Thus all terms beyond the ones retained below total O(h^-4), by the binomial bound J=O(h). Inclusion-exclusion yields

    (P+1)/Y=1-2(J+1)/A+(2J^2+5J)/A^2-4J^3/(3A^3)+O(h^-4),
    log((P+1)/Y)=-(2h-4)/A+h/A^2+O(h^-4).                 (8)

Quadratic numerator before log comes from 3J+2J(J-1)+4J, cubic leading coefficient from triples; taking log cancels leading J^3/A^3 and leaves J-2 in quadratic numerator. This is relative all-length comparison, not Hamilton-only approximation.

Subtract (8) from (7). The sharp uniform formula is

    A^2 log((X+1)/(P+1))=A-h^2-2h-2h^3/(3A)+O(1).       (9)

When m<2(b-1)=h(h+1)-2, A<h^2-3, so right side is strictly negative. This resolves the entire thin boundary window without any rounding assumption about sigma_n h. Strict comparison and Section 4 finish the mesoscopic classification.

## 6. Star branch and verification scope

At rho=alpha pinned A18 score/placement proof gives independent three-hub family with exact L_2(3), strictly better than attached-star triangle, since rho>3/4. The present theorem leaves only explicit best mesoscopic type to compare against it. At rho>alpha macro product excludes mesoscopic competitors; A18 applies unchanged. At rho<alpha it excludes star competitors. Combining with pinned endpoints gives stated scope. Exact alpha-phase integer shift and arithmetic-tie criterion are next questions.

Reproducible checks: [Python](../sims/triangular96.py) implements exact split-word and repeated-pair formula, pendant incidence-matching sieve (A46's previous positive pendant recurrence is NOT claimed as new here), ordinary matching counts and independent literal bitmask paths. Local test: 21 split, 21 repeated-pair, 43 pendant and 15 matching literal comparisons; 99 X/P and 51 X/matching exact boundary comparisons for h=6..30, no exceptions. At h=5 a matching-boundary exception occurs, so the eventual statement cannot be replaced by an all-h assertion. [Lean](../sims/TriangularResidual96.lean), Lean 4.36.0-rc2: ten declarations for endpoint budget, triangular gap, centered algebra, full-word incidence gap and logarithm polynomial coefficients; all kernel PASS with only propext, Classical.choice, Quot.sound as applicable. Analytic estimates, graph reductions and imported results are handwritten, not end-to-end kernel checked. Independent review should focus on one-budget centered rigidity, safe-anchor placement, relative third-order omission calculation and pinned ordinary rigidity at rho=alpha. External companion priority remains pending. Original P4.3 count unchanged.
