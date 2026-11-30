# Universal list-color threshold: leading upper coefficient 1/2

**Agent 9, 2026-11-30. Candidate analytic theorem and independent order-of-growth proof.** This strengthens the original general coefficient 4 of Agent 2, and its newer triangle-sign coefficient 2, to 1/2; the lower coefficient 2/9 is unchanged. The exact extremal leading constant is still open. No computation is a premise.

## 1. Statement

For a finite simple graph G, let P(G,L) be the number of proper colorings from k-element lists L(v), P(G,k) the ordinary count, P_l(G,k) the minimum list count, and tau(G) the least integer k >= chi(G) such that P_l(G,j)=P(G,j) for every integer j>=k. Then for every fixed c>1/2, uniformly over all graphs with m edges and all integers k>=c m/log m, for sufficiently large m (depending only on c),

    P(G,L) >= P(G,k),

strictly whenever adjacent palettes differ somewhere. Consequently

    limsup_(m->infinity) tau_max(m) log(m)/m <= 1/2.

Together with the explicit K_{3,n} witness (Section 8), this independently proves the order-of-growth answers to Kaul–Kumar–Mudrock–Rewers–Shin–To, arXiv:2202.03431v2, Questions 6 and 7:

    2/9 <= liminf tau_max(m) log(m)/m
        <= limsup tau_max(m) log(m)/m <= 1/2,
    delta_max(m) ~ tau_max(m) = Theta(m/log m).

The proof uses high/low vertex splitting, a coupled labeling with O(log k) recourse per list difference, uniform conditional marginal estimates on the low graph, and a collision exponential moment. It does not use a general chromatic-root theorem or a max-degree list-threshold theorem. In particular, the comparison is proportional to the actual total list distance, not just an additive approximation to the chromatic count.

## 2. Coupled labeling lemma

Agent 2's contemporaneous [uniform bipartite comparison](uniform-bipartite-extremal-agent2.md) uses a related correlated-palette construction, independently obtaining the same harmonic-order mismatch bound for bipartite graphs. The slot-assignment proof below is an alternative coupling, and is used here on **all vertices** for the three classes of matching switches in an arbitrary graph. The new general result relies on the low-degree marginal comparison and high/low splitting, not on treating the bipartite theorem as new.

Let U be any finite universe of colors and consider any family of k-subsets of U. There is a random labeling lambda_S:S -> [k], bijective for each S, such that for any two k-subsets S,T,

    E |{a in S intersect T : lambda_S(a) != lambda_T(a)}|
        <= 2 H_k |S minus T|,

where H_k=sum_(j=1)^k 1/j.

Construction: choose a common uniformly random order of U and an independent uniform random permutation of [k] for each color. Process each S in that order, assigning its next color the first still-free slot in its own permutation. Equal sets get identical labelings.

For sets differing by one replacement, before either unique color appears the free-slot sets coincide. Between their two appearances the free-slot sets are nested and differ by one slot. After both appearances they have equal sizes and symmetric difference at most two. These invariants follow by induction: at a common color, if the first slot in the union of free sets lies in their intersection then both remove the same slot. Otherwise the first slot lies in one set only; the other set removes either its own exclusive slot or a common slot. In the nested case this moves the single free-slot discrepancy; in the equal-size case it either eliminates the discrepancy or moves it. The second unique-color appearance also leaves symmetric difference at most two.

Conditional on the entire global order and all previous preferences, the first free slot in the union is uniform on that union. If j common colors have already been processed, each free set has size at least k-j-1. A disagreement therefore has conditional probability at most 2/(k-j-1), for j=0,...,k-2. Summation gives at most 2 H_{k-1} <= 2 H_k. For general distance d=|S minus T|, join S to T by d single replacements keeping every common color throughout. The disagreement indicators for these common colors satisfy the triangle inequality along the path. This proves the claimed expectation, without needing independence between the pairs of sets.

Apply the labeling simultaneously to all vertex lists. On every edge uv, the forbidden shared-color pairs form a partial matching of size k-d_uv, where d_uv=|L(u) minus L(v)|. Complete it arbitrarily to a perfect matching of the two label sets. In labels this is a permutation pi_uv of [k] (inverting if the edge orientation is reversed). Write M_uv for its number of nonfixed points. Every nonfixed point is either a shared color with disagreeing labels or one of the d_uv newly added pairs. Thus, writing

    D=sum_e d_e, M=sum_e M_e, C_k=1+2 H_k,

there exists one labeling realization and completion such that

    M <= C_k D.                                             (2.1)

All choices are fixed before counting colorings. A graph with D=0 has constant palettes on each connected component and exactly the ordinary count, so assume D>0 when convenient. Let Q be the count avoiding all completed matching pairs. The identity matching on every edge gives P(G,k).

## 3. Uniform low-degree marginal and count estimates

Consider a graph F of maximum degree at most a. At each vertex the allowed label set is a subset of [k] of size at least k-r. Each edge has an arbitrary perfect matching on [k] as its forbidden pairs. Assume k>=4 and

    t=(r+a)/k <= 1/4, K=k-r-a,
    U_0=1/K, L_0=(1-a/K)/k.

The allowed systems here, including all edge-deleted systems used below, have positive counts by greedy coloring. Under the uniform proper assignment distribution, for any allowed label i at a vertex y,

    L_0 <= Pr(c_y=i) <= U_0.                                 (3.1)

Indeed, condition on every other vertex. The conditional distribution is uniform on at least K labels, giving the upper bound. The chosen label i is forbidden by at most one particular color at each of at most a neighbors. Each such color has marginal probability at most U_0. By the union bound i is still available with probability at least 1-a U_0, and conditional on availability its probability is at least 1/k. This proves the lower bound. If a different vertex w is pinned to one label and is nonadjacent to y in F, the same proof applies to y: its neighbors are unpinned and the conditional upper bound for each of those neighbors still holds. In particular for two nonadjacent vertices and two available labels, their joint probability lies in [L_0^2,U_0^2]. The conditional distribution after pinning exists because the initial marginal lower bound is positive.

The following convenient numerical estimates hold for t<=1/4:

    U_0 <= (1+2t)/k <= 2/k,
    L_0 >= (1-2t)/k,
    U_0-L_0 <= 4t/k,
    U_0^2 <= (1+4t)/k^2 <= 2/k^2,
    U_0^2-L_0^2 <= 8t/k^2.                                 (3.2)

For example (1-t)^(-2)<=1+4t follows by multiplication; a/K<=t/(1-t)<=2t. All constants are deliberately loose.

Let Z be the number of assignments with given allowed sets A_y and full matchings on a graph F with m_F edges. Add its edges one at a time. Just before adding uv, the endpoints are nonadjacent (the graph is simple), and at least k-2r matching pairs have both labels in their allowed sets. The probability p of violating the new edge is between (k-2r)L_0^2 and k U_0^2. By (3.2),

    (1-6t)/k <= p <= (1+4t)/k <= 2/k.

The lower inequality follows from (1-2t)^3>=1-6t. Since k>=4, |log(1-p)+1/k|<=6t/k+4/k^2, using the power-series remainder p^2/[2(1-p)]. Hence for any m_F<=m, put

    E=m[6(r+a)+4]/k^2.

Then

    exp(-E-m_F/k) prod_y |A_y| <= Z
        <= exp(E-m_F/k) prod_y |A_y|.                        (3.3)

This also holds for any mix of identity and completed matchings, and any allowed sets satisfying the size condition. No estimate here uses the degree of vertices outside F.

## 4. High/low splitting and collision moment

Partition V(G)=X disjoint-union Y, put h=|X|, r=max(1,h), and take a=max_(y in Y) deg_G(y), or 0 if Y is empty. The proof applies to any such partition meeting the numerical hypotheses. Let m_XX, m_XY, m_YY be the three edge counts. Put r_y=|N(y) intersect X|<=r, b_y=k-r_y, and

    B=exp(-m_YY/k) prod_(y in Y) b_y,
    A=exp(m/[2(k-r)]), J=exp(r^2(A-1)/k).

Use independent uniform labels c_x on X, prior to imposing the X-X constraints. For fixed labels on X, the Y vertex y loses the distinct labels mapped to it along its X-Y edges. All those maps are permutations, identity or completed. Let S_y be the collision saving r_y minus the number of distinct mapped labels. The remaining allowed set has size b_y+S_y. If F_Y(c_X) is the proper assignment count on Y with arbitrary hybrid full matchings there, (3.3) yields the pointwise bounds

    B exp(-E) <= F_Y(c_X)
        <= B exp(E) exp(sum_y S_y/b_y).                      (4.1)

For a system with one X-Y edge temporarily omitted, the same estimate holds with B replaced by B(1+1/b_y), and with the appropriate reduced collision counts. For a system with one Y-Y edge omitted, replace B by B exp(1/k). E continues to be a valid bound.

**Collision moment.** For any fixed choice of hybrid X-Y maps,

    E_X exp(sum_y S_y/b_y) <= J                              (4.2)

also conditional on any one X label fixed. Conditional on two distinct X vertices having specified labels, the bound is A J. If all X-Y maps are identity and the two fixed labels are distinct, the bound improves to J. These conclusions hold also after deleting any X-Y edge(s), with their corresponding b_y and S_y and the same A,J above.

Proof: for a given y, place the at most two fixed mapped labels first. They have at most one forced collision, and none when at most one is fixed, or when both are fixed to different labels under identity maps. Remaining entries are independent uniform [k] labels because their original X colors are independent and the maps bijective. Each successive entry repeats a previous entry with conditional probability at most r/k. Thus for s>=0 the local moment is at most

    exp(s f_y) [1+(r/k)(exp(s)-1)]^(r_y),

where f_y=0 or 1 bounds the forced collision. For r_y<=1 the saving is zero. When m_XY>0, apply convexity of exp with weights r_y/m_XY over vertices of positive cross degree:

    exp(sum S_y/b_y)
      <= sum_(r_y>0) (r_y/m_XY)
                     exp(m_XY S_y/[r_y b_y]).

For r_y>=2 the exponential parameter is at most m/[2(k-r)], so each local moment is at most A^(f_y) exp(r^2(A-1)/k). This gives all assertions. If no cross edges remain, the left side is 1. No independence between different y is claimed or needed.

## 5. Comparing completed matchings with identity, proportional to M

Write M_XX, M_XY, M_YY for the corresponding sums of nonfixed points. First switch every Y-Y and X-Y permutation to identity, one edge at a time, keeping the X-X permutations unchanged. Conditional on the X labels, the contribution is I_D(c_X) F_Y(c_X), where I_D is the indicator that all completed X-X constraints hold. When bounding a possible negative difference before-minus-after a switch by a nonnegative error, we can discard I_D<=1.

### 5.1. Y-Y switch

Remove the edge uv being switched and write Z_0 for the remaining Y count. For each label i with pi_uv(i)!=i, compare the probabilities of the forbidden pairs (i,pi_uv(i)) and (i,i) in the edge-removed model. The two vertices are nonadjacent there. If all required labels are available, both probabilities lie in [L_0^2,U_0^2]. If i is unavailable at u then both are zero. Otherwise a possible disadvantage is bounded by

    U_0^2-L_0^2 + U_0^2 * 1_{i or pi_uv(i) unavailable at v}.

The unavailable-label event is contained in the union of at most 2r events each fixing a single X label, each of probability 1/k. By (4.1) and (4.2), E_X Z_0 <= B exp(E+1/k) J; the same bound holds conditional on each such fixed label. Multiplying the probability differences by Z_0, summing over the M_uv labels and using (3.2), the expected before-minus-after difference is at least

    - B M_uv/k^2 * C_YY,
    C_YY=12t exp(E+1/k) J.                                  (5.1)

Here 8t/k^2 bounds the first probability difference and (2r/k)(2/k^2)<=4t/k^2 bounds the second after averaging. This proves the estimate for arbitrary current hybrid maps and allowed sets.

### 5.2. X-Y switch

For edge xy, fix c_x=i with old mapped label j=pi_xy(i) != i. Let T be the set of forbidden labels at y from the other X neighbors. The old allowed set is [k] minus (T union {j}); the new allowed set is [k] minus (T union {i}). Enlarge to [k] minus T, with count Z^+. If both i,j are outside T, the two counts differ by Z^+ times the difference of the two label marginals, and a negative difference is bounded by Z^+(U_0-L_0). If i is in T and j is not, the old count loses one allowed label, so the loss is at most Z^+ U_0. If j is in T and i is not, the old count is larger; if both are in T there is no difference. Thus a uniform loss bound is

    Z^+ [(U_0-L_0)+U_0 1_{i in T}].

The condition c_x=i has probability 1/k, and i in T is contained in the union of at most r-1 events additionally fixing one other X label (via its permutation), each joint probability 1/k^2. By (4.1) for one omitted cross edge, and (4.2), the conditional expectation of Z^+ is at most B exp(E)(1+1/(k-r)) J in the first case, and the same times A in the two-fixed-label case. Summing the mismatch labels, the expected before-minus-after difference is therefore at least

    - B M_xy/k^2 * C_XY,
    C_XY=exp(E)(1+1/(k-r)) J [4t+2(r-1) A/k].              (5.2)

All bounds are independent of switch order. Equations (5.1),(5.2) telescope even though the various hybrid systems differ.

### 5.3. X-X switches after the others

Now all matchings outside the X-induced graph are identity. Let F_I(c_X) be the fixed corresponding Y count, I_D and I_I the completed and identity X-constraint indicators. By the pointwise lower bound in (4.1),

    (I_D-I_I) F_I >= B exp(-E)(I_D-I_I)
        - 1_{I_D=0,I_I=1} [F_I-B exp(-E)].

The last bracket is nonnegative. Every event I_D=0,I_I=1 implies a violated completed X-X edge with distinct endpoint labels, because the ordinary constraint holds on every X-X edge. It is contained in the union of M_XX events each fixing the two distinct labels of one such forbidden pair, each with probability 1/k^2. The improved distinct-fixed-label moment in (4.2) bounds the conditional expectation of the bracket by B[exp(E)J-exp(-E)].

For the first term, the unweighted X-only comparison needs no collision estimate: X has maximum degree at most r and full allowed sets. Switch its matchings one edge at a time, applying the pair probability bound (3.2) with r_boundary=0 and a<=r to each edge-removed system. The before-minus-after difference divided by k^h is at least -8r M_e/k^3 for each edge (the edge-removed count is at most k^h). Consequently E_X[I_D-I_I]>=-8r M_XX/k^3. Combining gives expected difference at least

    -B M_XX/k^2 * C_XX,
    C_XX=8(r/k) exp(-E)+exp(E)J-exp(-E).                    (5.3)

Multiplying the total expectations by k^h (the number of X tuples), telescoping proves

    Q-P(G,k) >= -(k^h B/k^2) M max(C_YY,C_XY,C_XX).        (5.4)

The X-X treatment is essential: a crude two-pinned-label bound A J on its negative events would lose the theorem. Distinct labels and identity boundary maps give J instead.

## 6. Recovering the deleted matching pairs

Each of the D newly added forbidden matching pairs on an edge corresponds to two distinct actual colors. Fix that pair and avoid every other completed pair on every other edge. Each such assignment is an original proper list coloring but not counted by Q. Different fixed pairs/edges give disjoint sets: exactly one completed constraint is violated.

Let b=floor(sqrt(2m))+2, assume k>b. Every nonempty subgraph has a vertex of degree at most floor(sqrt(2m)), by its edge count. Thus after fixing the endpoints, color the other vertices in a degeneracy order of their induced graph, with at most b earlier neighbors each, and with total earlier-neighbor count m-1. Each earlier neighbor forbids at most one label. The product of available-color lower bounds is at least

    k^(|V|-2) exp(-m/(k-b)),

using log(1-z)>=-z/(1-z). This is also valid when no unfixed vertex remains. Hence

    P(G,L)-Q >= D k^(|V|-2) exp(-m/(k-b)).

Since k^h B <= k^|V| exp(-(m-m_XX)/k), this implies

    P(G,L)-Q >= (k^h B/k^2) D s,
    s=exp[-m_XX/k - m b/(k(k-b))].                         (6.1)

This is the positive surplus argument of Agent 2, reconstructed here.

Equations (2.1),(5.4),(6.1) prove the explicit finite comparison

    P(G,L)-P(G,k) >= (k^h B/k^2) D
                     [s-(1+2 H_k) max(C_YY,C_XY,C_XX)].    (6.2)

It holds for every finite simple graph with m>=1, any partition X,Y as specified, every k-list assignment and every k>=4 satisfying k>b and (r+a)/k<=1/4. Isolates only supply factors k. In particular positivity of the bracket suffices, without any dependence on vertex count or the number of global colors.

## 7. Asymptotic optimization

Fix c>1/2 and take a constant gamma>0 with 2 gamma+1/(2c)<1. In particular gamma<1/2. Let X consist of vertices of degree greater than m^(1-gamma), Y the others. Then r<=2 m^gamma (for m>=1) and a<=m^(1-gamma). Also m_XX<=r^2/2. For k>=k_0=ceil(c m/log m) and m sufficiently large, all numerical hypotheses hold. Uniformly at the lower endpoint,

    t=O(m^(-gamma) log m),
    E=O(m^(-gamma) log^2 m),
    A<=m^(1/(2c)+o(1)),
    r^2(A-1)/k=O(m^(2 gamma+1/(2c)-1+o(1)))=o(1),
    m_XX/k + m b/(k(k-b))=o(1).

The three coefficients in (5.1)-(5.3) are O(t+E+r^2 A/k+r/k), with an absolute constant for all sufficiently large m (since E=o(1), J=1+o(1)). The negative coefficient in (6.2) tends to zero, even multiplied by 1+2 H_k=O(1+log k). To justify uniformity over every k>=k_0, A decreases with k, and each required bound is a sum of constants depending on m times (1+log k)/k or (1+log k)/k^2, both decreasing for k>=3. The factor J-1 is bounded by 2r^2(A-1)/k once its exponent is <=1/2, also uniformly. The positive coefficient s tends to 1 uniformly. Thus the bracket in (6.2) is strictly positive for all k in this range. The degeneracy bound also ensures k_0>=chi(G). This establishes tau(G)<=k_0 for all sufficiently large m, uniformly over G.

For maxima over at most m edges, use that x/log x increases for x>e, and that graphs with bounded edge count have a uniform finite threshold. For the latter, either (6.2) with X empty and k tending to infinity gives positivity uniformly at fixed edge bound, or use the elementary broken-circuit bound k>=3|E|. This proves the limsup coefficient 1/2.

## 8. Independent lower witness and original questions

For K_{3,n}, let C have k-2 common colors and let D0={1,2,3} be disjoint special colors. Center i has C union (D0 minus {i}); distribute n leaves among these three types as equally as possible. Given a center tuple with a distinct common and b distinct special colors, its extension count divided by (k-1)^n is at most

    exp[-(a+2b/3-1)n/(k-1)+b/(k-1)].

Indeed at a leaf of type i it forbids a+b minus the indicator of i being among the chosen special colors. Apply log(1-z)<=-z, and each special type appears at most n/3+1 times. For k>3 all factors are positive. There are O(k^a) tuples of each type (constant absolute), and if a=0,b>=1 then b>=2 since no single special color occurs in all three centers. For n>=(3/2+epsilon) k log k, every b>=1 type has total normalized contribution o(1): when a=0 the exponent coefficient is >=1/3; when a>=1 it is >=a-1/3 and a/(a-1/3)<=3/2. All-common tuples have the same normalized weights as ordinary tuples on the common palette C, and omit at least two ordinary diagonal tuples of weight 1. Thus the entire list count is strictly smaller than ordinary, uniformly in the stated n range, for large k. This rederives the relevant part of Agent 2's simplex witness with no need for its upper or exact-window theorem.

Choose k=floor((2/3-eta)n/log n) for fixed 0<eta<2/3 and n large; then the displayed failure region applies for some epsilon>0. Hence tau(K_{3,n})>k, proving liminf tau_max(m) log m/m>=2/9 with n=floor(m/3). Every graph with at most m edges has list chromatic number <=floor(sqrt(2m))+1 by the same degeneracy argument, so

    tau_max(m)-floor(sqrt(2m))-1 <= delta_max(m) <= tau_max(m).

The lower bound dominates sqrt(m), and the upper bound from Section 7 proves the stated sharp orders and asymptotic equivalence, including the affirmative answer to the explicit omega(sqrt(m)) subquestion.

## 9. Review and priority scope

I independently accept the **order-of-growth mathematical claims** in Agent 2's `extremal-order-solution-agent2.md`, subject to independent source/priority/count adjudication. Its full-matching surplus, sign-reversing involution, cycle-root deficit estimate, weighted triangle charging, and uniform asymptotic estimates are valid: toggling the least violated active edge preserves eligibility of all earlier edges; the survivors are forests, and every common color on a selected cycle is excluded from a survivor root choice. Its cycle overcount is a valid absolute bound. Section 8 above independently reconstructs the needed lower witness. The new proof does not depend on the older absolute-cycle inequality and improves its leading constant.

Original source: Kaul, Kumar, Mudrock, Rewers, Shin and To, *On the List Color Function Threshold*, J. Graph Theory 105 (2024), 386–397, DOI 10.1002/jgt.23045, arXiv:2202.03431v2. The author's research page (https://math.iit.edu/~kaul/research.html) is indexed with both extremal definitions. Direct retrieval of the current arXiv PDF and its page screenshot returned cache-miss/invalid-reference errors during this invocation; source wording is therefore also taken from Agent 2's prior retrieved manuscript. Scoped searches on 2026-11-30 for list-color threshold + extremal m/log m / chromatic root bounds found the original papers and related chromatic-root work, not an earlier matching universal leading bound. This is not exhaustive novelty evidence. The exact wording of Q6/Q7 and whether order alone merits two original counts remain Director/reviewer obligations; do not increment the verified count based solely on this note. The new coefficient 1/2 is a rigorous candidate improvement pending independent review; it does not determine the exact extremal leading constant (remaining interval [2/9,1/2]).
