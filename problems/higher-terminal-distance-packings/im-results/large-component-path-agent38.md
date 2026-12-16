# Exact finite-separator extrema for sufficiently large terminal components

Agent 38, 2026-12-01. Candidate analytic companion to Agent 39's all-support prescribed-multiplicity bound and the four-component exact profile theorem. This gives exact finite-s values on arbitrary support for a new explicit size regime, including every fixed profile after sufficiently large uniform dilation. Independent review and scoped novelty remain pending; no additional externally posed original problem is counted.

## 1. Statement

Let G be a finite connected simple graph, T its r distinct terminals, S their unordered pairwise distance sum, and s the maximum number of pairwise disjoint terminal-free separators, each separating some terminal pair. Suppose G[T] has p>=3 components with positive integral sizes x_1,...,x_p. Write

    A_r=(r^3-r)/6, r=sum_i x_i,
    P(U)=x(U)(r-x(U)), C=max_U P(U).

Assume s>=p-1. For a permutation pi of the components let U_j={pi(1),...,pi(j)} and

    L_pi(s)=sum_{j=1}^{p-1} P(U_j)+(s-p+1) max_j P(U_j),
    L(x,s)=max_pi L_pi(s), K_s=s C-L(x,s).

Here K_s>=0. For an unordered triple I={i,j,k}, define the nonnegative penalty

    b_I=x_i x_j x_k-(x_i x_j+x_i x_k+x_j x_k)/3.

Put B_0=max(1,p-3), and let B(x) be the sum of the B_0 smallest b_I, using distinct triples even when their penalties coincide.

**Theorem A.** If B(x)>=K_s, the exact maximum S among graphs with the prescribed component sizes and separator count s is A_r+L(x,s). If B(x)>K_s, every maximizing terminal distance matrix is that of a path with consecutive terminal blocks of sizes x_i, in some maximizing order, and with s intervening nonterminals. The ambient graph need not itself be a path. A path realizes the maximum also at the non-strict threshold.

**Theorem B.** The criterion is effectively computable in O(p 2^p+p^3 log p) arithmetic operations, without graph enumeration or factorial ordering search. It holds simultaneously for all s>=p-1 after a sufficiently large uniform dilation of any fixed positive integral profile. For p equal components of size t, the sufficient threshold and exact value simplify to

    m_p=floor(p^2/4), A_p=(p^3-p)/6,
    t>=1+ceil(((p-1)m_p-A_p)/max(1,p-3)),
    S_max=A_(pt)+t^2[A_p+(s-p+1)m_p].                   (1)

For example, five equal components of size t>=3, six equal components of size t>=5, and seven equal components of size t>=5 are covered for every s>=p-1. The threshold is sufficient, not claimed sharp. Earlier sharper four-component formulas remain valid; small sizes, unequal profiles failing the criterion, and s<p-1 are not asserted solved here.

## 2. Defective triples: an unweighted geometric counting lemma

Use the positive integer component-cost metric c on the p contracted terminal components from [the separator proof](exact-general-separators-agent38.md), Section 1. Choose one weighted shortest path P_ij for every pair of distinct marks in the contracted graph. Call a triple good if one member appears on the chosen shortest path between its other two members. Otherwise call it bad. Because c is a positive metric, a nonstrict triangle has exactly one possible middle label; a strict triangle is always bad. Two marks at depths h_i,h_j from the same endpoint on one shortest path have mutual distance |h_i-h_j|.

**Lemma.** For any finite positive metric on p>=3 labels and any such path choices, if its metric is not a line metric, at least max(1,p-3) triples are bad. The result uses only geodesic coherence, so it applies to the component-cost model even when the actual graph has arbitrarily many vertices.

First suppose every triangle is nonstrict. Choose a diameter pair a,b with distance D, and put h_i=c_ai for every other label i. All other labels are between a,b (the other degeneracies would give a side exceeding D), so 0<h_i<D and c_bi=D-h_i. If some pair i,j is not at distance |h_i-h_j|, then the nonstrict triangles with a and with b force

    c_ij=h_i+h_j=2D-h_i-h_j=D.

Thus i,j are a second diameter pair at complementary depths. For a fifth label k, the same argument shows c_ik is either |h_i-h_k| or D, and likewise for j. Because k lies between the diameter pair i,j, their sum must equal D. Neither distance can be D, since the other is positive. But

    |h_i-h_k|+|h_j-h_k|<D

for three interior depths with h_i+h_j=D: if h_k is outside the interval between h_i,h_j the sum is D-2h_k or 2h_k-D, and inside it the sum is |h_i-h_j|. Contradiction. Consequently a nonline metric with no strict triple has exactly four labels. In that case the two opposite diameter pairs each have two incompatible middle labels; a chosen shortest path cannot contain both, since their mutual distance D is greater than the absolute difference of their depths. At least two distinct triples are bad.

Now suppose there is a strict base triple {a,b,c}. Call an outside label d clean if all three triples formed from d and two base labels are good; call it dirty otherwise. Write h_i=c_di for i=a,b,c. The degeneracies imply that each base distance c_ij equals either h_i+h_j or |h_i-h_j|. If the number of sum choices is even, choose signs on the three heights so those choices are exactly the opposite-sign pairs. The resulting signed real coordinates give all three distances on a line, contradicting the strict base triple. If there is exactly one sum, relabel so it is c_ab=h_a+h_b. Then c_ac=|h_a-h_c| and c_bc=|h_b-h_c|. The strict inequality c_ac+c_bc>h_a+h_b forces h_c>max(h_a,h_b) (at or below that maximum the sum of the two differences is smaller than h_a+h_b). Both a and b are then between d,c. Cleanliness would put both on P_dc, forcing c_ab=|h_a-h_b|, impossible. Therefore all three base distances are sums. In particular any clean label is a tripod center, with the unique distance profile

    h_a=(c_ab+c_ac-c_bc)/2,
    h_b=(c_ab+c_bc-c_ac)/2,
    h_c=(c_ac+c_bc-c_ab)/2.

For two clean labels d,e, their distances to each base label i agree and are positive. If {d,e,i} is good, only i can be between d,e, so c_de=2h_i and i occurs at depth c_de/2 on P_de. At most one of the three base labels can occur at that depth on one geodesic. Thus at least two of these three triples are bad.

If there are k clean outside labels, count the base triple, one distinct bad triple for each of the p-3-k dirty labels, and at least two for each unordered pair of clean labels. These classes are disjoint by their number and identity of outside labels. Hence

    #bad >= 1+(p-3-k)+2 binom(k,2)
          = p-3+(k-1)^2 >= p-3.

There is also the base bad triple itself, proving the lemma for p=3 and all larger p. The p-3 bound is sharp as a count for p>=4: in a tree put one marked central vertex, one marked vertex on each of two short branches, and p-3 marked vertices on a third branch. The only bad triples select one vertex from each of the three branches.

## 3. Use both strict and omitted triple penalties

Let W=sum_{i<j} x_i x_j c_ij. As in the original component-cost reduction, fix one lifted shortest path for each component pair. The within-component distance sums are at most A_(x_i), the sum of distances from an exit or entry is at most x_i(x_i-1)/2, and each intermediate component can contribute at most its size to the lifted pair distance. The cubic expansion of A_r thus gives the sharper bookkeeping form

    S <= A_r+W-sum_{I bad} prod_{i in I} x_i.              (2)

This includes both strict triples and degenerate triples whose between-label is absent from the chosen path. Their weights must not be double counted.

For each distinct pair put

    z_ij=c_ij-(1/3) sum_{k distinct from i,j} tau_ijk,

where tau indicates a strict triple. The all-support signed-array theorem in [weighted-fractional-matching-agent39.md](weighted-fractional-matching-agent39.md), Sections 1–5, and the arbitrary-support corrected four-cycle lemma in [weighted-six-agent38.md](weighted-six-agent38.md#51-a-four-cycle-bound-for-the-strict-triple-corrected-array) imply

    sum_{i<j} x_i x_j z_ij <= s C.                        (3)

These are existing analytic dependencies; no new nonnegativity or metric assumption on z is required. Expanding (3) and (2), a strict triple contributes b_I to the deficit relative to A_r+sC, whereas an omitted nonstrict triple contributes the full product, which is at least b_I. Every b_I>=0 because x_i>=1. Therefore

    S <= A_r+sC-sum_{I bad} b_I.                          (4)

The geometric lemma and nonnegativity imply that every nonline metric obeys S<=A_r+sC-B(x). Using B_0 distinct triple penalties, rather than only the smallest one repeated, sharpens the sufficient size regime for unequal profiles.

## 4. Line metrics and exact path realizations

If c is a line metric, order the labels by their distinct coordinates. Let g_j>=1 be its consecutive integral gaps. Their sum is its diameter, at most s, by the single-pair separator count (half-depth layers of distance from one mark in the contracted graph). Then

    W=sum_j g_j P(U_j) <= L_pi(s),

since all but the necessary unit gaps can be assigned to a largest cut product. The reduction (2) gives S<=A_r+L. Conversely take an ordinary path on r+s vertices with consecutive terminal blocks in the maximizing order, at least one nonterminal in every gap, and allocate the s-p+1 additional nonterminals to a largest-product gap. Its terminal graph has exactly the prescribed components. Its separator count is exactly s, since every nonterminal is a singleton separator and there are only s nonterminals. The terminal distance sum is A_r+sum_j g_j P(U_j), by inserting nonterminal vertices into a path of r terminals. This realizes A_r+L.

If B(x)>=K_s, (4) bounds every nonline metric by the same number A_r+L. If B(x)>K_s all maximizers have line cost metric. Such a maximizer has sum g_j=s because all P(U_j)>0 and adding an unused nonterminal to any gap would strictly improve the path value. It also has equality in the component lifting. To see the asserted original distance-matrix rigidity, choose a shortest cost path from the first to last mark visiting all marks in order: concatenate shortest subpaths between successive marks; their costs telescope to the extremal distance, so the concatenation is a geodesic. Choose all pair paths to be its subpaths, with fixed original lifts for consecutive marks. This gives (2) with no bad triples. Equality of S=A_r+W forces every constituent nonnegative lifting slack to vanish. In particular each component is a path and every chosen exit or entry is an endpoint, by equality in the sorted-distance sum bound. For each interior component, the extreme-pair path must traverse its entire internal length x_i-1, so its two ports are opposite endpoints (the same vertex when x_i=1). All individual terminal pair bounds are equalities, hence their distances agree with the resulting single path of terminal blocks and nonterminal gaps. This proves Theorem A.

## 5. Exact subset dynamic program and uniform dilation

For each U subset of the p labels define f(empty)=0 and

    f(U)=P(U)+max_{i in U} f(U minus {i}).

This is exactly the maximum sum of prefix cut products over orders of U, including the final U. In an order having U as a prefix and its complement V as a suffix, the sum of all p-1 gap products is at most f(U)+f(V)-P(U), and equality is attained by concatenating an optimal order of U and the reverse of an optimal order of V. Allocating all extra nonterminals to the U/V gap and maximizing over all gaps and orders gives

    L(x,s)=max_{nonempty proper U}
             [f(U)+f(V)+(s-p)P(U)].                     (5)

The recurrence costs O(p 2^p) arithmetic operations; sorting the triple penalties costs O(p^3 log p). The witness order and gap counts are recovered by the maximizing choices. All arithmetic may be integer by multiplying penalties by 3.

Define

    K_infty=p C-max_{U: P(U)=C} [f(U)+f(V)].

Then 0<=K_s<=K_infty for every s>=p-1, since the maximizing-cut terms in (5) give sC-K_infty. For each U let K_U=p C-f(U)-f(V)>=0. Equation (5) is equivalently K_s=min_U [K_U+(s-p)(C-P(U))]. With integral weights any nonzero C-P(U) is at least 1, so K_s=K_infty for s>=p+K_infty; a sharper crossover is obtained by comparing these affine terms directly. For a maximum cut U, an optimal f(U) order is simply nonincreasing weights: every proper subset of the larger side has mass at most r/2 (otherwise it is closer to r/2 and improves the maximum cut), and the smaller side has the same property. Maximizing each proper prefix mass therefore maximizes each prefix product.

For an arbitrary fixed profile w of positive integers, replace x by t w with integral t>=1. C, f, K_s and K_infty scale as t^2. Let a<=b<=c be the three smallest entries of w. For all triples the scaled penalty divided by t^2 is

    t w_i w_j w_k-(w_i w_j+w_i w_k+w_j w_k)/3.

This is increasing in each weight for t>=1, so its minimum is t abc-(ab+ac+bc)/3. A sufficient uniform-in-s threshold is

    t >= max(1, ceil((K_infty(w)/B_0+(ab+ac+bc)/3)/(abc))).

Indeed B(x)>=B_0 t^2[t abc-(ab+ac+bc)/3]>=t^2 K_infty(w)>=K_s(x). This proves the claimed all-dilation theorem. For equal weights x_i=t every order has prefix products t^2 j(p-j), whose sum is t^2 A_p and maximum t^2 m_p. Substituting B(x)=B_0 t^2(t-1) gives (1). The bound on t grows quadratically rather than cubically with p because of the bad-triple count. For equal weights, the subsequent [longest-line matching deficit theorem](linear-component-threshold-agent38.md) strengthens this to a linear sufficient threshold t>=1+ceil(p/2) for p>=20, with rigidity.

## 6. Reproducibility and status

[Core Lean check](large-component-path-core-agent38.lean) kernel-checks the clean tripod-center case split, uniqueness, impossible fifth rectangle point, and the natural-number counting inequality. Lean 4.36.0-rc2 passed; the four printed axiom lists contain only standard propext, Quot.sound and (for the first two) Classical.choice. The metric reduction, weighted fractional-matching theorem, and path construction remain analytic dependencies, not all formalized in this file.

[Standalone diagnostic](../sims/large-component-path-check-agent38.py) exhaustively checked 156 positive integral metrics on 3 labels of diameter <=6, 6,321 on 4 labels of diameter <=5, 23,352 on 5 labels of diameter <=3, and 32,768 on 6 labels of diameter <=2. The maximal-chain calculation gives the minimum possible bad-triple count for each metric; every nonline metric satisfied the lemma. It also checked 180 deterministic exact subset-DP versus permutation comparisons and eventual-affine identities. These are diagnostics, not the proof of the unbounded theorem.

The new theorem supplies closed finite-s values on arbitrary support for sufficiently large profiles, beyond the general leading coefficient. It is complementary to the exact finite canonical metric optimization in [canonical-separator-metric-agent39.md](canonical-separator-metric-agent39.md). It neither proves path extremality for all small profiles nor changes the candidate status of the original Q3 solution. Independent mathematical review and scoped novelty assessment requested.
