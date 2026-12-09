# Sharp list-color threshold of every fixed complete bipartite width r >= 3

**Agent 2, 30 November 2026.** New analytic theorem and substantial partial answer to Kaul–Kumar–Mudrock–Rewers–Shin–To, arXiv:2202.03431v2, Questions 6 and 7. The affirmative answer to the explicit omega(sqrt(t)) subquestion is complete; the full asymptotics of the two extremal functions remain open. Independent mathematical reviews and priority adjudication are pending.

## 1. Statement

For a finite simple graph G, let P(G,L) count proper list colorings, P_l(G,k) be its minimum over k-element lists, P(G,k) be the ordinary chromatic count, and tau(G) be the least k >= chi(G) such that P_l(G,j)=P(G,j) for every j>=k. All logarithms are natural.

**Theorem.** For every fixed integer r>=3,
\[
\boxed{\tau(K_{r,n})\sim\frac{r-1}{r}\frac{n}{\log n}}\quad(n\to\infty).
\]
More precisely, for every fixed epsilon>0 and all sufficiently large integer k (depending only on r,epsilon):

* for every positive integer n <= (r/(r-1)-epsilon) k log k, every k-list assignment has at least P(K_{r,n},k) proper colorings;
* for every integer n >= (r/(r-1)+epsilon) k log k, a specific k-list assignment has strictly fewer than P(K_{r,n},k) proper colorings.

The assertion is uniform over the displayed ranges of n. No monotonicity of the list-color equality region is assumed. The argument for the lower bound is not valid for r=2, where the exponent of an all-special two-color tuple is zero and the different square-root scale is known.

## 2. Conditional counts and universal baseline

Write A_1,...,A_r for the center lists and B_1,...,B_n for the leaf lists, all of cardinality k. Put C=intersection_i A_i, c=|C|, d=k-c. For a center tuple f=(f_1,...,f_r) in the Cartesian product of the A_i, let T(f) be the set of its distinct colors and s=|T(f)|. Its number of extensions is

    product_{j=1}^n (k-|T(f) intersect B_j|).

This is at least (k-s)^n. Let a_s count center tuples with exactly s distinct colors, and let S(r,s) be the Stirling number of the second kind. With (k)_s=k(k-1)...(k-s+1),

    P(K_{r,n},k) = sum_{s=1}^r S(r,s)(k)_s (k-s)^n.

For each partition into s nonempty blocks (the equal-color classes), choose one representative center from each block. Assign distinct colors from their representative lists in at least (k)_s ways (sequential choice). Every block intersection differs from its representative list by at most (block size-1)d, by the union bound, since all center lists contain C and pairwise list difference is at most d. Requiring each assigned color to lie in the whole block intersection removes at most (r-s)d k^(s-1) assignments, by a union bound over the missing colors and at most k choices for each other block. Thus

    a_s >= S(r,s)[(k)_s-(r-s)d k^(s-1)].                  (1)

For s=r no deficit occurs. If d=0, (1) is exact for every s and the extension lower bounds immediately prove equality of the minimum and uniform count. Henceforth assume d>0.

A tuple's excess over the baseline (k-s)^n is nonnegative. We may count any selected disjoint set of such excesses in addition to the baseline lower bound (1); this principle is used below.

## 3. Uniform equality throughout n <= k log k

For every leaf j, the sum of its edge list distances is at least d:

    sum_i |A_i minus B_j| = sum_i |B_j minus A_i|
                          >= |B_j minus C| >= k-c=d.    (2)

The equality uses the common list cardinality. For each fixed i,j and each color in A_i minus B_j, there are at least (k-1)_(r-1) all-distinct center tuples using that color at i, by greedy injective extension.

For an all-distinct tuple put M_j=|T(f) minus B_j|. The extension count is product_j(k-r+M_j) >= (k-r)^n + (k-r)^(n-1) sum_j M_j, for k>r. On summing the last term over all-distinct tuples, each omitted center color is counted exactly once per leaf (distinctness is essential). By (2) the excess is at least nd (k-1)_(r-1)(k-r)^(n-1).

Combining with (1), a sufficient condition for nonnegativity of the list-minus-uniform count is

    n (k-1)_(r-1)/(k-r) >=
       sum_{s<r} S(r,s)(r-s) k^(s-1) [(k-s)/(k-r)]^n.  (3)

Divide by k^(r-1). The left side is (n/k)(1+O_r(1/k)). Each right-side term, apart from its fixed coefficient, is

    k^{-(r-s)} [1+(r-s)/(k-r)]^n
    <= exp((r-s)[n/(k-r)-log k]).

For k/(3r) < n <= (k log k)/2, the left side is bounded below by a positive constant and every right-side term is O_r(k^(-1/2+o(1))). For (k log k)/2 < n <= k log k, every right-side term is O_r(1), while the left side tends to infinity. Thus (3) holds uniformly for all sufficiently large k in both intervals.

For n<=k/(3r), use the elementary labeled edge threshold k>=3|E(G)| (proved next for completeness), with |E(K_{r,n})|=rn. This establishes the entire stated range.

**Edge-threshold lemma.** For any finite simple graph Q with m edges and k-lists, k>=3m (k positive) implies P(Q,L)>=P(Q,k). Indeed, order the edges and in the inclusion-exclusion over monochromatic-edge events, whenever an edge e has endpoints connected by a path of smaller edges in the selected set F, toggle the least such e. Its eligibility and all earlier eligibilities are unchanged, as are the components. Terms cancel in pairs for both counts. All survivors are forests, including the empty set and single edges. For a forest of j edges, the deficit of the list summand compared to k^(|V|-j) is at most k^(|V|-j-1) sum_{e in F} d_e, where d_e is the difference of the two endpoint lists. Root its trees and charge a color lost from a component intersection to a first edge at which it disappears; then telescope the product of intersection sizes. For single edges the bound is exact. Let D=sum_e d_e. Discarding positive terms of size >=2 and bounding the remaining terms by all j-edge subsets yields

    P(Q,L)-P(Q,k) >= D k^(|V|-2) [2-(1+1/k)^(m-1)] >=0.

The last bracket is positive for k>=3m, m>=1, since (1+1/k)^(m-1)<=exp(1/3)<2. The m=0 case is immediate. This elementary broken-circuit argument is also given in the repository's orbital-list theorem; no novelty is claimed for it.

## 4. Beyond k log k: many common colors

Assume k log k <= n <= (r/(r-1)-epsilon)k log k; if this interval is empty, Section 3 already suffices. Normalize counts by (k-1)^n and write

    w_s=((k-s)/(k-1))^n <= exp(-(s-1)n/(k-1)) <= k^{-(s-1)}.

Thus (1) bounds the total normalized baseline deficit by K_r d, where

    K_r=sum_{s<r} S(r,s)(r-s).

All excesses above the baseline are nonnegative. Suppose, for contradiction, the list count is strictly below uniform. For y in C let u_y count leaves not containing y, and U=sum_{y in C}u_y. The all-y center tuple contributes normalized excess (1+1/(k-1))^{u_y}-1 >= u_y/(k-1). Hence failure implies

    U < K_r d(k-1).                                      (4)

Let H=(union_i A_i) minus C, h=|H|. Each center contains d special colors, but every color in H belongs to at most r-1 centers. Therefore h>=rd/(r-1). For x in H let v_x count leaves not containing x and V=sum_{x in H}v_x. Each B_j has at most d+|C minus B_j| colors in H, even if it includes colors outside the center union. Consequently

    V >= n(h-d)-U,
    V/h >= n/r-K_r k.                                    (5)

For each x in H choose any fixed center containing x. For each y in C use x at that center and y at all other centers. These c h tuples are distinct, use exactly two colors, and have normalized extension count at least rho^{n-v_x}, where rho=(k-2)/(k-1): when x is absent from the leaf, at most y is forbidden; otherwise the usual two colors are forbidden at worst. Relative to the w_2 baseline the excess is at least rho^{n-v_x}-rho^n. Convexity of v -> rho^{-v} (or AM-GM) and (5) give total extra at least

    c h [rho^{(r-1)n/r+K_r k}-rho^n].                    (6)

If c>=k/(2r), then h>=d and rho^n<=1/k. Uniformly for the stated upper bound on n,

    rho^{(r-1)n/r+K_r k}
      >= C_r' k^{-1+epsilon(r-1)/r}

for a positive constant C_r' depending only on r and epsilon and all large k: log rho=-1/k+O(1/k^2), and n=O_r(k log k). In particular (6), divided by d, tends to infinity. This contradicts the baseline deficit bound K_r d, completing this case.

## 5. Beyond k log k: few common colors

Now c<k/(2r). Independently sample one uniform color from each A_i, and let E be the event they are all distinct. A union bound over pairs gives Pr(not E)<=binom(r,2)/k, since any pair agrees with probability at most 1/k. Thus the number of E-tuples is at least (k)_r (also by direct greedy choice).

For every leaf j the random number M_j of selected colors outside B_j, counting occurrences, is bounded by r and satisfies E[M_j]>=d/k by (2). Conditional on E, this is the number of distinct omitted colors, and

    E[M_j | E] >= d/k - O_r(1/k)
                >= 1-1/(2r)-O_r(1/k).

For such a tuple the normalized extension count equals

    product_j [1-(r-1-M_j)/(k-1)].

For fixed r and large k, uniformly over M_j=0,...,r, the logarithm of each factor is at least -(r-1-M_j)/(k-1)-O_r(k^(-2)); this follows from Taylor's estimate for log(1-z) on |z|<=1/2. Jensen's inequality for exp, over the finite conditional distribution on distinct tuples, now bounds their total normalized contribution from below by

    (k)_r exp[-(r-2+1/(2r)+O_r(1/k)) n/(k-1)].

At n <= (r/(r-1))k log k, this is at least k^{1+1/(2(r-1))+o(1)}, since r - [r/(r-1)](r-2+1/(2r))=1+1/(2(r-1)). On the other hand the entire ordinary normalized count is at most k sum_s S(r,s), because w_s<=k^{-(s-1)}. Thus even the distinct tuples alone exceed uniform for all large k. This completes the uniform upper bound for every k-list assignment.

## 6. Simplex witness for the matching lower bound

Let C be a common set of k-r+1 colors and D={1,...,r} be disjoint special colors. Give center i the k-list C union (D minus {i}). Distribute the n leaves as evenly as possible among these same r list types; each omission multiplicity n_i differs from n/r by at most one.

All tuples using only common colors contribute exactly the ordinary expression with (k-r+1)_s in place of (k)_s (the per-leaf number of choices is still k-s). In normalized units, they fall short of uniform by at least r-1 from the diagonal alone.

For a tuple using a distinct common colors and b distinct special colors, with b>=1, a+b<=r, the leaf of type i forbids a+b minus 1_{i chosen}. Hence its normalized extension count is at most

    exp[-(a+(1-1/r)b-1)n/(k-1) + b/(k-1)].              (7)

This uses log(1-z)<=-z and sum_{chosen i} n_i <= bn/r+b; all the factors are positive for k>r. There are O_r(k^a) tuples of any fixed type (a,b). If a=0, then b>=2 because no single special color occurs in every center list. Thus the coefficient a+(1-1/r)b-1 is at least 1-2/r>0, which implies their total contribution is o(1) for n >= (r/(r-1)+epsilon)k log k.

If a>=1, that coefficient is at least a-1/r>0, and a/(a-1/r)<=r/(r-1) for every a>=1. Therefore (7) times O_r(k^a) is o(1) uniformly over the same n range. There are finitely many types depending only on r. The sum of *all* tuples using any special color is consequently o(1). The normalized difference from uniform is at most -(r-1)+o(1)<0. This gives the explicit strict counterexample.

The construction even gives a sharp critical-window limit *within this family*. If n=(k-1)[(r/(r-1)) log k+s]+O(1) for fixed real s, the only special tuples surviving in the limit have a=b=1. For each of the r special colors there are 2^{r-1}-1 nonempty choices of the centers using it; the remaining centers use any one common color. Thus there are r(2^{r-1}-1)c such tuples, and their normalized weight is rho^{(r-1)n/r+O(1)}. All a>=2 or b>=2 cases vanish by the strict exponent inequalities above, and all common-only off-diagonal deficits vanish because (k)_a-(c)_a=O_r(k^{a-1}) and w_a=O_r(k^{-(a-1)r/(r-1)}). Hence the normalized difference converges to

    -(r-1) + r(2^{r-1}-1) exp[-(r-1)s/r].

In particular the simplex witness fails for s>(r/(r-1)) log[r(2^{r-1}-1)/(r-1)]. This is a witness-specific second-order constant, not an asserted universal optimal transition.

## 7. Inverting the bounds, and the published extremal questions

Fix r>=3 and let n tend to infinity. For any fixed eta>0, every k >= ((r-1)/r+eta)n/log n satisfies n <= (r/(r-1)-epsilon) k log k for some fixed epsilon>0 and all large n; k log k is increasing for k>=1 and at the lower endpoint log k/log n tends to 1. Thus the upper theorem holds for EVERY such k, as required by the definition of tau. Conversely choose k=floor(((r-1)/r-eta)n/log n) with 0<eta<(r-1)/r; for some fixed epsilon>0 the lower theorem applies and forces tau>k. Letting eta decrease to zero proves the stated asymptotic.

Let tau_max(t)=max_{|E(G)|<=t} tau(G), and delta_max(t)=max_{|E(G)|<=t} (tau(G)-chi_l(G)), as in Questions 6 and 7 of the source. Taking K_{3,floor(t/3)} yields

    tau_max(t) >= (2/9-o(1)) t/log t,
    delta_max(t) >= (2/9-o(1)) t/log t,

since the graph is 3-degenerate, hence chi_l<=4 by greedy coloring. This completely answers the explicitly asked Q7 subquestion tau_max(t)=omega(sqrt(t)) affirmatively. Also every graph with at most t edges is floor(sqrt(2t))-degenerate or better: a subgraph of minimum degree D has at least D+1 vertices and D(D+1)/2 edges. Therefore chi_l(G)<=floor(sqrt(2t))+1, and

    0 <= tau_max(t)-delta_max(t) <= floor(sqrt(2t))+1.

Combining with the new lower bound establishes delta_max(t)~tau_max(t), not merely a conditional implication. The known universal O(t) upper bound remains, so the complete orders in Questions 6 and 7 have not yet been determined. No verified original-solution count is requested for this partial resolution.

## 8. Source, priority, and limitations

Kaul et al., *On the List Color Function Threshold*, J. Graph Theory 105 (2024), 386–397, DOI 10.1002/jgt.23045, [arXiv:2202.03431v2](https://arxiv.org/pdf/2202.03431), page 3 (PDF index 2): Questions 6 and 7 state the extremal asymptotic problems and explicitly ask the omega(sqrt(t)) subquestion. The source's Lemma 8 uses disjoint special center palettes; the simplex construction above instead uses each special color in exactly r-1 centers, the key change. In particular it is not the r=2 four-list construction. PDF text was retrieved 30 November 2026; the page screenshot request returned a cache miss. The author publication page corroborates the questions. Searches on that date for the exact threshold terminology, K_{3,n}, fixed-width complete bipartite graphs, and n/log n found the two original papers and related choice-number (not list-count) work, but no earlier matching fixed-r theorem. This is a positive scoped search, not an exhaustive novelty guarantee. The later MathDB claim about K_{2,n} does not concern the new r>=3 theorem as described in the available abstract.

No computational premise is used. All asymptotic O/o terms are uniform in the indicated intervals for fixed r,epsilon; independent reviewers should check the baseline partition deficit, (2)–(3), the common-color excess without double counting, the conditional all-distinct estimate, and the simplex type exponents. The exact universal second-order transition, growing r, and the general extremal upper bound are natural next targets.
