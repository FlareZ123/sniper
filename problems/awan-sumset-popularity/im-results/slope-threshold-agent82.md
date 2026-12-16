# Four-point popularity: slope compression and the exponent 2307/1000

Agent 82, 2026-12-12 UTC, issue #4588. Author-level analytic result, independent mathematical review and scoped priority check requested. No complete original-problem count change.

**Theorem.** For every epsilon>0, the entire active-rank-two four-point prescribed-deficit frequency, uniformly over the deficit and q>=C h^2, is

    O_epsilon(q^2 h^(2307/1000+epsilon)).

Consequently Awan et al. Q1 has sufficient threshold q0(h,4)=O_epsilon(h^(2307/1000+epsilon)), improving the previous exponent 7/3. The necessary exponent 2 (and the stronger lower coefficient from A99) is unchanged. This is not a solution of the optimal-rate problem.

The new inputs are the [universal NCC theorem](staircase-universal-ncc-agent82.md) together with the following elementary slope split on the final high-V reducible axis obstruction in [A19 cutoff-tight wedges](cutoff-tight-wedges-agent19.md), and the cutoff-tight all-factor box count for high-V good profiles. We use A19's squarefree cubic height-uniform affine theorem, A18's localized run/wedge counts, and A97's squarefree/parallel-exposure theory.

## 1. Notation and inherited inputs

Use the notation of [A18 cutoff runs](cutoff-run-compression-agent18.md) and [A19 binary discriminants](binary-axis-discriminant-agent19.md). The shortest chart has scales U<=V<=C h, L=V/U, shifted minimum fan at h+1 and H=h+3/2. For a terminal parent pair A<=B_t are their weighted heights, eta_t=A/B_t if near and 1 if far. Write B=max nonaxis parent height, J=max axis length m+1, S=max(B,J), with absent scales 1. In particular VS<=C hL, and V>c h implies every nonaxis A,B_t is comparable to L, every axis B_t comparable to L and J=O(L). Generic M>=4 profiles have a complementary common-exposed stable row pair at each terminal, and the Hessian of the full shifted deficit on its varying two-dimensional row slice is positive definite at every valid point. Good means good for every terminal, and bad means some terminal actually certifies a parabolic slice. Nonexceptional M<=3 and exceptional rows cost respectively h^2 and h^(9/4), suppressing q^2 h^epsilon below.

The tuple weight per shortest representative is O(q^2/(UV)). In an axis terminal the two crossing row pairs (p_i,q_i) are independent integer chart coordinates, with p_i=O(U), q_i=O(V); a near crossing has q_i=O(U) as well. A third independent row is a stable row. On high-V thin stable rows its (p_i,v_i) coordinates have O(U) sides. These row choices and the evaluation shears are integral unimodular.

For every valid generic M>=4 full local P-D the leading cubic is squarefree by [A97](two-staircase-squarefree-agent97.md). Our [NCC completion](staircase-universal-ncc-agent82.md) and [initial rank theorem](staircase-essential-rank-agent82.md) show that the full polynomial is NCC. Thus [A19's cubic count](squarefree-cubic-height-agent19.md) gives O_epsilon(h^epsilon b^(4+rho)) points in a six-dimensional cube of side O(b), rho=2/sqrt(3)-1. Full nonparabolic quadratics and nonabsolute factors cost O_epsilon(h^epsilon b^4), and full linear factors cannot contain valid points by the exposed Hessian. All heights, including the coefficient heights after the chart substitutions and translations below, are h^O(1). We use the slightly weaker rational exponent

    theta=4/25 > rho

(the comparison follows by squaring 2/sqrt(3)<29/25). Consequently the A18 all-factor wedge count per polynomial is V^(2+theta) w B_max^(-theta), with the exact single/double wedge weight w of A18 section 1. The factor V/B_max is bounded below by an absolute positive constant for actual pairs, by the nonzero integer crossing evaluation bound; constant-size cubes can always be used. The existing quadratic/nonabsolute cost V^2 w and actual-bad-absolute estimate V^(3/2)L eta_t/(A^2 B_t) are unchanged.

## 2. Resolve the residual thin/near same-sign case

Work at V>c h. In A19 section 3 only the following axis-only reducible full levels still cost h^2 L: one long near axis, possibly a bounded second axis; exactly one thin stable row and one near crossing row, of the same q sign; at least one omitted interior join. All other reducible populations there cost h^2. The two-long-axis and bounded second far zero-slope cases are already handled by A19. Thus we treat the specified residual, in retained strata L<=h^(2e), e<=1/5.

Use the same labels as A19, choosing the overall sign so the thin stable and near crossing q entries are positive:

    p=(a,-d,c,-b), q=v+mp=(A,-D,-C,B'), a,b,c,d,A,B',C,D>0,
    a+c=b+d, A+B'=C+D, W_m=A+B'=m a+v_a+B'.

The independent coordinates are (a,b,c,v_a,B',C); all except C are O(U), and C=O(V). The second stable row is determined by the row sum. The moving signs are constant for j=2,...,m, and the moving weight is W_j=W_0+j s with s=a-b>=0. This follows by adding the two positive p contributions on the moving support (invariant under changing the overall sign); the weight monotonicity in the shortest chart is A18's sign-stable run lemma. The three interior joins have weights W_j+alpha,W_j+beta,W_j+alpha+beta, where the nonnegative offsets are O(U) and independent of j. Every W_j itself is included. At least one omitted join forces

    h+1-O(U) <= W_m <= h+1,

by A19's cutoff-tight argument (or use W_j<=W_m and bounded offset). Since v_a,B'=O(U), this pins m a=h+O(U). If L is bounded all counts are already O(h^2); otherwise U=V/L=O(h/L), J=m+1=O(L), and m a=h+O(U) forces m>=c' L. Thus J~L and, for fixed m, a lies in an interval of length O(U/J). The additive +1 in its integer count is absorbed since U/J >> h/L^2 >= c h^(1-4e). All constants are uniform in actual lengths and cutoff values.

**Large slope: s>=U/sqrt(L).** An omitted join at interior j has W_j+offset>h+1>=W_m. Hence (m-j)s<offset=O(U). All omissions lie within O(sqrt(L)) of the end of the run. Each of the three interior masks is an initial interval (including empty or full), so for fixed m only O(L^(3/2)) mask triples are possible, regardless of the signs/comparisons of the O(1) boundary terms. Across O(L) lengths this is O(L^(5/2)) descriptions. For a reducible full level the usual near+thin cube has five O(U) sides and one O(V) side. Cover it by O(L) cubes of side O(U), use U^4 h^epsilon per cube, and multiply by 1/(UV). This costs U^2=O(h^2/L^2) per polynomial. The large-slope contribution is therefore O_epsilon(q^2 h^(2+epsilon) L^(1/2)), which is <=h^(2+e) after suppression.

**Small slope: 0<=s<U/sqrt(L).** Instead of enumerating masks, fix m, a, b, c, B', C, and vary only the thin stable row's v_a. This is a line inside the actual terminal's complementary common-exposed row plane (if the thin stable row is the endpoint, the other stable interior row varies oppositely). The full signed shortest-chart insertion formula of A97 has O(J) terms: each minimum singleton, parent pair join and triple join is built from a bounded number of affine row values, their signs, maxima and the fixed shifted cutoff. For each term, along this line only O(1) breakpoints can occur, since the finite list of candidate affine forms per row has bounded size. Identically equal forms impose no breakpoint. The union partitions the v_a line into O(J) intervals and O(J) isolated breakpoints; this counts all possible sign, comparison and cutoff patterns without enumerating the three-dimensional mask grid. The candidate minimum fan is fixed by m, the constant quadrant/sign choice and possible bounded second leaf; validity need not hold throughout any interval. At every generic valid point of the chosen fan the exact polynomial agrees locally with the full shifted deficit by the inherited insertion/continuous-volume identity. On an open interval its restriction is a univariate polynomial of degree at most three. If the interval contains a valid point, the second derivative in the varying direction there is strictly positive by common exposure, so this polynomial is not constant. Thus at most three solutions of a prescribed deficit occur in that interval. Breakpoints can be counted directly (generic valid points in fact avoid the genuine walls). There are O(J) admissible integer v_a per fixed other coordinates. No assumption of global convexity on the entire line, or of genericity of an arbitrary formal slice, is used.

For fixed m, the integer a interval has O(U/J) possibilities; given a the small-slope condition gives O(U/sqrt(L)) choices of b. The c and B' intervals have O(U) each and C has O(V). The +1 terms are absorbed by the same retained-scale bound on U/J. Consequently the weighted small-slope count per m is

    (U/J)(U/sqrt(L)) U^2 V * J/(UV) = U^3/sqrt(L).

Sum O(L) possible m and use V=O(h), obtaining O(h^3/L^(5/2)). This bound holds even without reducibility. For the reducible population retain also A19's previous h^2 L bound (which uses the O(J^3) sparse reducible descriptions and the near+thin cube). Hence the small-slope residual contribution is bounded by

    min(h^2 L, h^3/L^(5/2)) <= h^(16/7).

Indeed the two powers meet at L=h^(2/7); to its left use the first, to its right the second. This proves a uniform improved high-V reducible axis bound by h^2+h^(2+e)+h^(16/7) in the retained scales. It does not claim an extra long-coordinate saving when the two signs agree. The gain comes instead from the cutoff suffix compression or from the exposed-line argument on a short interval of a and a correlated short interval of b.

## 3. High-V all-factor count for good axis-only profiles

This part does not require the thin-row condition. At V>c h the terminal lengths are O(L). For a single far axis (possibly a bounded second leaf), even if all interior joins are included, reverse inactivity pins W_m to an O(U)-interval (A97). For a near long axis with any interior omission the same tightness follows from W_j<=W_m and offsets O(U). Use the two crossing rows (p_i,q_i) and either one stable row (p_i,q_i) as free coordinates. Compute W_m from the sign pair containing the free stable row, using the negative sum if necessary; W_m contains its q entry with coefficient +/-1. Replace that q entry by W_m, an integral unimodular coordinate change with the latter interval of size O(U). Here we intentionally ignore whether the stable row is thin, so there is no same-sign obstruction to this replacement.

In the far case the resulting box has four U-sides and two V-sides. In the near case it has five U-sides and one V-side, since a near crossing row is short in both coordinates. The far and near description counts, including all signs and bounded boundary data, are respectively O(L^3) and O(L^4): these are A97's pinned far two-index count and the three-index near count, summed over lengths. Each cube of side O(U) costs O_epsilon(h^epsilon U^(4+theta)) on the entire full level, by section 1. There are O(L^2) cubes far and O(L) near, before multiplying by 1/(UV). Thus in either case the total is

    O_epsilon(q^2 h^epsilon L^4 U^(4+theta)/(UV))
       = O_epsilon(q^2 h^epsilon V^(2+theta) L^(2-theta)).   (A)

A near axis with all interior masks full has only O(L) descriptions; even the original single wedge count with w<=1 gives V^(2+theta)L^(1-theta), smaller than (A). Two genuinely long axes have zero slope and both near; there are O(L^2) length descriptions with O(1) masks each, and a single near wedge of weight O(1/L) suffices for (A). A bounded second far axis with a long axis has zero slope, O(L) descriptions, and is likewise covered. Bounded J is included. Thus (A) bounds every high-V axis-only good population. A19 section 1 already gives total high-V nonaxis/mixed description weight O(L^2), purely by geometry, masks and wedge weights independent of badness. With B_max~L, section 1 gives (A) on that population too. We need (A) only when good-slice counting has not already succeeded.

## 4. Global optimization

Set e=193/1000, T=5/2-e=2307/1000, theta=4/25. All counts below suppress q^2 h^epsilon and fixed logarithms. We use A18/A19's actual-certificate good/bad distinction throughout.

Directly discard strata U^2 V^3<=h^(T+1), then the small endpoint gap delta=h^(T+1)/(U^2 V^3) as in A97 section 7. The remaining short-corner scale is

    W <= C min(h,V^6/(L^2 h^(T+1))).
    G = W^4/V^2+W^(5/2)L^(-1/2),
    G' = W^4/V^2+W^3 V^(-2/3)L^(-1/3).

If L>=h^(2e), both ordinary terms are <=C h^T using W^4/V^2<=C h^(5/2+e/3)L^(-2/3) (switch-point optimization) and W<=Ch. Otherwise L<h^(2e). For ordinary/bad points use g=G/h^T and for good points g=G'/h^T. Bounded g is counted directly. The wedge tails (A97 section 1) remove B>Cg, J_far>CgL^2 and J_near>C sqrt(g)L, separately for the corresponding population; good means good on every exposure, so no certificate is transferred. Only the retained points are needed below.

**Low V, V<=c h.** The weighted fan/mask sum of A18 section 3 is O_epsilon(h^epsilon S), B_max >= c' S. Replace its old 1/3 by theta in the full-factor cube count to obtain V^(2+theta) S^(1-theta) <= C V^(1+2theta)(hL)^(1-theta). At V<=h^(3/4) its exponent is at most 7/4+theta/2+2e(1-theta). At V>=h^(3/4), put v=log_h V=3/4+x, l=log_h L, ignoring O(1/log h) from fixed constants. If the first term of G or G' dominates and g is unbounded, W<=Ch gives x<=e/2+O(1/log h). Then the exponent is at most

    7/4+theta/2+(5/2-theta)e = 2.28162 < T.

For remaining good points the second term of G' gives 2x+l<=3e+O(1/log h). Since 1-theta >= (1+2theta)/2 (theta<=1/4) and l<=2e, the same upper exponent follows. This covers all low-V good and first-branch points.

For the low-V bad second branch V>=h^(3/4), g<=C h^e L^(-1/2). If nonaxis occurs then L<=C B<=Cg, hence L<=C h^(2e/3). A19 cutoff-tight section 2 proves the axis-only bad count O_epsilon(h^(2+epsilon)) for L<=h^(2/5). For nonaxis-containing profiles use A19's improved bound V^2 S<=C h^2 L, from VS<=C hL and S>=c' L. Comparing actual bad absolute cubic counts to the double quadratic wedge as there, the worst extra factor is at most h^(1/40) for e<=1/5 (since g^2/sqrt(V)<=C h^(2e-3/8)); all other ratios have the stated slack. The resulting exponent is at most 2+2e/3+1/40 < T. This uses the comparison for each actual bad certificate, including a bounded second leaf.

**High V, V>c h.** The first term W^4/V^2 is O(h^2). On good points G'<=C(h^2+h^(7/3)L^(-1/3)); if g is not bounded this implies l<=3e-1/2+O(1/log h)=79/1000+O(1/log h). Apply (A) to all these good points. The resulting exponent is

    2+theta+(3e-1/2)(2-theta) = 2.30536 < T.

On bad points g<=C h^e L^(-1/2). If a nonaxis terminal occurs, L<=Cg yields L<=C h^(2e/3). By A19 cutoff-tight section 1 the complete high-V nonaxis-containing bad count is h^2 L^2, at most h^(2+4e/3), and its actual-certificate comparison is valid for e<=1/5. Otherwise A19 binary-discriminant compression bounds absolute irreducible bad axis cubics by h^(3/2)L^2, at most h^(3/2+4e). A19 cutoff-tight section 3 bounds all reducible axis cases except the same-sign residual by h^2. Section 2 above handles the residual by h^(2+e)+h^(16/7). All of

    2+4e/3, 3/2+4e, 2+e, 16/7, 9/4, 2

are strictly less than T. Thus every stratum and all exceptional or <=3-minimum patterns are counted, with constants uniform in the prescribed deficit. Sum dyadic scales with epsilon reduced beforehand. As in A97/A18/A19, active rank zero or one supplies only listed cardinalities and rank>=3 is impossible; the uniform rank-one lower count c q^3 for each nonmaximal listed size and c q^4 for the maximum makes every unlisted rank-two frequency smaller for q>=C_epsilon h^(T+epsilon), using half epsilon in the rank-two count. This proves the asserted sufficient threshold.

## 5. Evidence and limits

The additional thin-row proof is elementary and counts actual points of the residual population; it avoids any stronger unproved anisotropic quadric estimate or generic reducibility assumption. The high-V good improvement uses the full squarefree NCC cubic count on cutoff-tight boxes, not an affine-curve bound in an unsuitable direction. The [Lean scalar checks](../sims/SlopeThreshold82.lean) cover thirteen declarations (rational exponent arithmetic, crossover, integer-side absorption, and cutoff-omission inequality), standard-only axioms. The geometric, affine counting and analytic parts are author-level proofs, not kernel-verified mathematics. The theorem depends on the earlier repository analytic inputs, whose independent review is also pending. No new complete original solution or external publication-priority claim is made. The remaining exponent loss here is primarily the high-V good all-factor description count (A) and, for pushing beyond e=1/5, the high-V absolute bad axis bound; optimal exponent 2 remains open.
