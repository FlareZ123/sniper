# All-degree three-block monotone paths and full sextics

A46, 2026-12-13. Author-level partial theorem, independent review and priority pending. Extends [the separated-block/quintic theorem](separated-blocks-quintic-agent46.md). The unrestricted Speyer question and the stronger multiple-root regularity in Pompe–Neff remain open.

## Theorems

Let lambda_0 < ... < lambda_N be arbitrary real exponents. A maximal exponential sum has N real zeros counted with multiplicity. Suppose F and G are maximal with coefficients (-1)^i f_i and (-1)^i g_i, where 0 < f_i <= g_i and f_0=g_0, f_N=g_N. A block means a maximal run of the same sign among the nonzero signed changes (-1)^i(g_i-f_i), ignoring zero changes.

**Three-block theorem.** If the changes have at most three blocks, there is a continuous maximal path with all coefficient magnitudes nondecreasing. All changes within each block can be proportional, governed by one parameter for that block. This holds in every dimension and for arbitrary exponents, including repeated-root endpoints. With simple endpoints the path can stay simple.

**Sextic theorem.** Any two monic real-rooted polynomials of degree at most six with positive coefficients, equal constant, and coefficientwise ordered magnitudes are joined by a continuous real-rooted coefficientwise monotone path. The endpoint ordering can be reversed to match [Speyer MO 207971](https://mathoverflow.net/questions/207971/finding-a-path-through-real-rooted-polynomials). The result for arbitrary exponents above is stronger than the polynomial statement for three blocks; the last four-block sextic case below uses factorization and is specific to polynomials.

**One-fixed-end-coefficient saturation.** In any polynomial degree n>=3, in addition to the monic and constant coefficients, fix either the x^(n-1) coefficient or the x coefficient at both ends. If all other coefficients strictly increase, there is a continuous monotone real-rooted path inside the endpoint box from its smaller endpoint to a point where at least one of the remaining coefficients reaches its target. This reduces the number of free coordinates by at least one. It need not be assumed that the endpoint roots are simple.

The new key is a two-level strip argument using strict ordering of active critical-height constraints, weighted-mean slopes, and cancellation for nested intervals. Unlike the degree-five proof, it does not depend on a bound on the number of nonlocal critical-height gaps.

## 1. Derivative strip

The one- and two-block cases were proved in the preceding manuscript. For three blocks reverse the global sign if necessary so the changes are +A,-B,+C, where A,B,C are positive exponential sums with strictly separated exponent supports A<B<C. They use only interior exponents. Normalize by B:

    H(s;a,b,c) = H_0(s) + a P(s) + c Q(s) - b,
    P=A/B > 0, P'<0; Q=C/B > 0, Q'>0.

The endpoints have parameters (0,0,0) and (1,1,1). First assume both are simple. Let p=-P'>0, z=Q'/p. By the separated-support Wronskians (preceding manuscript, sections 1 and 4), z is strictly increasing with z'>0, with limits 0 and infinity. Indeed W(1,P,Q)=P'Q''-P''Q'<0; the separated exponential supports also give the stated tail limits. The normalized derivative is

    H_s/p = K(z)-a+cz.

It belongs to an N-dimensional extended complete Chebyshev space with first basis functions 1,z, by taking a separated-block basis starting B,A,C, dividing by B, differentiating, dividing by p, changing to z and possibly negating its first basis element. The unchanged extreme coefficients dominate the tails uniformly for bounded a,c, so the two tail signs are fixed and the normalized derivative diverges in magnitude there.

Put m=N-1, which is at least three because three changing blocks require N>=4. Both endpoint derivatives have exactly m simple roots by Rolle and the Chebyshev bound. By the two-parameter lifting argument in the preceding manuscript (section 2), K'' has exactly m-2 simple zeros; all c in [0,1] yield m-1 distinct simple critical points q_1(c)<...<q_(m-1)(c) of K(z)+cz. For completeness, K'+c must cross zero once in each monotonicity interval of K', a condition expressed as the intersection of interval ranges, and it holds at both endpoints. Let w_h(c)=K(q_h)+c q_h. Then w_h'=q_h>0. Every maximum-minus-minimum difference is strictly monotone, with derivative q_i-q_j of fixed sign, and is positive at the endpoints. Hence all these differences stay positive. Define

    L(c) = max_{local minima h} w_h(c),
    U(c) = min_{local maxima h} w_h(c).

Both are finite continuous strictly increasing functions, L<U. The region of m distinct simple derivative roots is exactly L(c)<a<U(c), and a=0,1 lie strictly inside at c=0,1 respectively.

For an interior point of this strip let r_1<...<r_m be the critical points of H in the s-coordinate. They are the inverse images under z of the m roots of K+cz=a. The ordered roots extend continuously to the closed strip: each lies on its monotonicity branch between two consecutive critical points of K+cz (with the outer branches ending at the two tails). Inverse continuity on these branches, including their finite endpoints, gives continuity; the fixed extreme tails prevent escape on the compact c interval. On U the active local maxima of K+cz coalesce the two roots r_h,r_(h+1) into a double root, and on L the active local minima do so. No two coalescing pairs overlap, because every maximum height exceeds every minimum height. All other roots remain simple. At U, coalescence is an adjacent minimum-then-maximum pair of H, and at L it is a maximum-then-minimum pair. The labels of the critical types are defined from the interior and retained at coalescence.

The active maximum index on U moves only **right to left** as c increases; the active minimum index on L moves only **left to right**. To see this, for i<j, w_i-w_j is strictly decreasing. A smaller index, once no higher than a larger index, can never again be higher; hence the lower envelope of maximum heights has nonincreasing active indices, and the upper envelope of minimum heights has nondecreasing indices. Pairwise ties occur at most once, so only finitely many switch parameters exist. At other parameters the active index is unique and the boundary is differentiable with a'(c)=q_h(c)=z(r_h).

## 2. Critical-height gaps and boundary positivity

Write the unsubtracted critical heights as

    v_i(a,c) = H_0(r_i)+a P(r_i)+c Q(r_i).

They are continuous on the closed strip, smooth in the interior, and v_(i,a)=P(r_i)>0, v_(i,c)=Q(r_i)>0 since H_s vanishes at r_i. A lower gap is h_(ij)=v_i-v_j with i<j, i a maximum, j a minimum. An upper gap is h_(lk)=v_k-v_l with l<k, l a minimum, k a maximum. Their derivatives have signs

    lower: h_a>0, h_c<0;     upper: h_a<0, h_c>0.

For every interior index interval [i,j] with i<j, define its slope mean

    M_(ij) = [Q(r_j)-Q(r_i)]/[P(r_i)-P(r_j)]
           = integral_(r_i)^r_j p(s) z(s) ds / integral_(r_i)^r_j p(s) ds.

This lies strictly between the endpoint z-values, and strictly increases if either interval endpoint moves to the right while the other is held fixed and the interval stays nondegenerate. This follows by adding or removing a positive-measure interval of strictly larger or smaller z-values; it also orders disjoint intervals immediately. Thus if two intervals have their left and right endpoints ordered in the same direction, and at least one strict inequality, their means are strictly ordered. All statements apply on a boundary whenever the two endpoints remain distinct.

**Boundary lemma.** Every lower gap is strictly positive on U, and every upper gap is strictly positive on L.

Proof for lower gaps, by induction on j-i. On U adjacent maximum-then-minimum pairs cannot coalesce; the derivative is nonpositive between their limits and is negative on some open subinterval (analyticity and distinct endpoints), so the gap is strictly positive. For a nonadjacent lower gap, if some active maximum index h satisfies i<h<h+1<j, then v_h=v_(h+1) on U. Therefore

    v_i-v_j = (v_i-v_h) + (v_(h+1)-v_j) > 0

by induction on the shorter lower gaps. The remaining possibilities put every active pair entirely to the left (h+1<=i), to the right (h>=j), or both, with no inside pair. In particular a pair cannot include exactly one endpoint except as an outside pair: its types are minimum then maximum.

At a parameter with unique active index h, each simple or coalesced r_i is differentiable on the corresponding open switch interval (coalesced roots are the inverse image of the smooth q_h). The chain rule for v_i on U is therefore v_i'=P(r_i) z(r_h)+Q(r_i). When the active pair is outside [i,j], the gap derivative is

    d h_(ij)/dc = (P(r_i)-P(r_j)) (z(r_h)-M_(ij)).

If the pair is to the right, this is strictly positive; if to the left, it is strictly negative. The endpoints of [i,j] are distinct in these cases unless some other active pair inside coalesces them, which is already covered by induction. Since active indices on U move only right to left, the unique-active right portions occur at the beginning, the left portions at the end, and inside portions between. At c=0 and c=1 all lower gaps on U are positive: they are positive at the actual endpoint a and strictly increase in a on the interior strip. Consequently the gap stays positive on each right portion by increasing from its positive initial value, on each left portion by decreasing toward its positive terminal value, and on all inside portions by induction. At switches, either an inside pair is active, so the same shorter-gap cancellation proves positivity, or the one-sided limits retain the positive endpoint bounds. This includes a jump across the whole interval. The lower boundary statement follows.

For upper gaps the symmetric reasoning is explicit: at L the coalescing pair has types maximum then minimum; an inside pair gives v_k-v_l=(v_h-v_l)+(v_k-v_(h+1)), both shorter upper gaps. Adjacent minimum-then-maximum pairs do not coalesce. At unique-active outside pairs the derivative is (P(r_k)-P(r_l))(z(r_h)-M_(lk)), positive for a pair to the left and negative for a pair to the right. The active indices on L move left to right, so the increasing portions are initial and decreasing portions terminal. At the two actual endpoint values upper gaps are positive and decrease with a, hence positive at L. The same induction and switch argument proves the assertion. QED.

## 3. Threshold comparison including nested intervals

At each c, every lower gap has a unique admissibility threshold ell_(ij)(c): use L(c) if the gap at L is nonnegative, otherwise use its unique interior zero (it is positive at U). Then the gap is strictly positive for a in the interior strip with a>ell. Likewise each upper gap has threshold u_(lk)(c): use U(c) if the gap there is nonnegative, otherwise use its unique interior zero, since it is positive at L. It is positive for a<u. Each ell<U and each u>L. The thresholds are continuous, including at the clipping boundary, by continuity and strict monotonicity of the gaps in the interior. On an open region where the zero is interior the implicit derivative is exactly the corresponding M, strictly positive, by the derivative formulas. Where the threshold is clipped it equals L or U, also increasing. Hence all thresholds are nondecreasing. A precise patching argument is that on the closed set of clipped parameters the threshold equals a strictly increasing function, and on each complementary open interval it increases and extends continuously to its endpoints; any two ordered parameters then compare by using the intervening clipped endpoints, or by comparing within one interval.

We prove every lower threshold is strictly below every upper threshold throughout [0,1]. This is true at both endpoints because each endpoint a is strictly feasible. Consider first intervals [i,j] of a lower gap and [l,k] of an upper gap that are not strictly nested in one another. Their endpoints can be ordered in the same direction (allowing shared endpoints); they cannot be identical, since their critical types are opposite. At any equality ell=u, it lies strictly inside (L,U), since ell<U and u>L. Both thresholds then are smooth zeros, and their derivative slopes are the respective M's. At every such equality the derivative of u-ell has one fixed strict sign dictated by interval ordering. A continuous function with positive values at both endpoints cannot have zeros all of whose derivatives have the same strict sign: if the sign is positive, its first zero would require negative values just before it; if negative, its last zero would require negative values just after it. Thus no equality occurs for any nonnested pair.

Now if i<l<k<j, the lower interval strictly contains the upper one. Suppose ell>=u at some c. We have u<U (because ell<U), u>L, so a=u lies in the interior and the upper gap v_k-v_l is zero. The two shorter lower gaps on [i,l] and [k,j] are nonnested with [l,k]; their thresholds are strictly smaller than u by the case just proved. Thus at a=u both v_i-v_l and v_k-v_j are positive. But

    v_i-v_j = (v_i-v_l)+(v_k-v_j)-(v_k-v_l)>0,

contradicting a<=ell. If l<i<j<k, evaluate at a=ell, which must be interior if ell>=u. The lower gap is zero, while the two upper gaps on [l,i] and [j,k] are strictly positive by the nonnested case. Then v_k-v_l=(v_i-v_l)+(v_k-v_j)-(v_i-v_j)>0, contradicting a>=u. This exhausts strict nesting and proves the comparison.

Define the refined strip

    L_*(c) = max(L(c), all lower thresholds),
    U_*(c) = min(U(c), all upper thresholds).

Both are continuous nondecreasing, and L_*<U_* by the boundary lemma and comparison (including cases with an empty type of gap). In this refined strip every maximum height v_i exceeds every minimum height v_j, and all derivative roots remain simple. At c=0 a=0 is strictly feasible, and at c=1 a=1 is strictly feasible.

## 4. Monotone lift and repeated roots

By compactness the refined strip has strictly positive minimum width. Choose eta>0 smaller than that width and the endpoint lower margins. Then a(c)=max(0,L_*(c)+eta) is nondecreasing, starts at 0, remains strictly inside the refined strip for all c, and never exceeds 1 (by monotonicity and the terminal lower margin). If at c=1 it is below 1, append a vertical segment to 1; the strip section is an interval. This gives a continuous coordinatewise nondecreasing (a,c) path.

Along it every v_i is nondecreasing, since its two partial derivatives are positive throughout the open simple-root domain. For a formal continuity justification, each path point has a small rectangle in that open domain on which increasing either coordinate increases v_i; a finite subdivision of the compact path into such rectangles gives the comparison. The admissible b interval is therefore

    ( max_{minima i} v_i, min_{maxima i} v_i ),

with continuous nondecreasing bounds, positive width everywhere, and 0,1 strictly feasible at the two actual endpoints. Parameterize the path on [0,1], and choose b=max(0,lower+eta2) with eta2>0 below the minimum width and endpoint lower margins, appending a final vertical segment in b if necessary. This stays in the box. All critical signs alternate and the fixed tail signs ensure N simple roots by the intermediate value theorem and the Chebyshev bound.

For general endpoints, shift exponents by -lambda_0 and apply the common diagonal regularizer (1+epsilon d/ds)^N from the preceding manuscript (section 6). It preserves maximality, makes zeros simple for epsilon>0, preserves the fixed extreme equalities between the endpoints, all changes' sign blocks, and the proportionality within each block. Let epsilon decrease to zero. Reparameterize by normalized total coefficient increment, giving a uniform Lipschitz bound in coefficient space. Arzela-Ascoli yields a monotone continuous limit. Roots remain in a common compact s interval by uniform domination of extreme terms. At a root cluster, repeated Rolle applications and convergence of derivatives retain the cluster's total multiplicity, so the limiting sum is maximal. The block proportionality relations pass to the limit. This proves the three-block theorem in every dimension.

## 5. Cubic-factor saturation with a fixed adjacent end coefficient

Write the monic polynomial as product_{i=1}^n (x+r_i), r_i>0. Fix the root sum S=e_1 and product R=e_n. The fiber of unordered root multisets is compact: each r_i<=S and r_i>=R/S^(n-1). Coefficients e_2,...,e_(n-1) are continuous there.

Whenever three selected roots satisfy 0<u<=v<w, perturb their cubic factor by adding delta*x, for delta increasing from zero to a sufficiently small positive value. If u<v<w, the three roots are simple and remain real negative for small delta, by sign changes on disjoint negative intervals. If u=v<w, the unperturbed factor has a double zero at -u and is positive on both sides sufficiently near it (x+w>0). At -u the perturbed value is -delta*u<0, and fixed nearby bracketing points retain positivity for small delta. Thus the double root splits into two distinct real negative zeros, and the remaining simple zero near -w stays real negative. This holds along the whole sufficiently short perturbation path. Multiplication by the untouched product gives coefficient change delta*x times a degree n-3 polynomial with strictly positive coefficients. Therefore **all** e_2,...,e_(n-1) strictly increase, and e_1,e_n are unchanged.

If no such triple is available, at most one root is smaller than the maximum root; otherwise two strictly smaller roots and a maximum form the desired triple. In the fixed fiber this special multiset is unique: write it as (u,v,...,v) with 0<u<=v, v=(S-u)/(n-1), and solve u*((S-u)/(n-1))^(n-1)=R. On 0<u<=S/n the function is strictly increasing (its logarithmic derivative on the interior is 1/u-1/v>0); the all-equal case is the endpoint. Every global maximizer of any one free coefficient e_k on the compact fiber must be this multiset, because the above perturbation strictly improves every free coefficient whenever a triple exists. Thus this same multiset simultaneously maximizes every free coefficient.

Now take a coefficient box between comparable F,G in this fiber with strict inequalities for the free coefficients. Consider all endpoints reachable from F by continuous coefficientwise monotone real-rooted paths inside the box. The set is nonempty and compact. For closedness, take a sequence of such paths and parameterize by their normalized total coefficient progress (flat segments can be collapsed, since every coordinate is monotone); their uniform Lipschitz constants are bounded by the total box width. Pass to a uniform limit. Real-rootedness with positive root magnitudes is closed here by the compact fixed fiber, and monotonicity and box membership are closed. Choose a reachable endpoint maximizing the sum of the free coefficients. If no coordinate is saturated, the endpoint has positive slack in all free coordinates. If it has an improving triple, the short cubic-factor move stays in the box and contradicts maximality. Otherwise it is the unique common global maximizer, hence dominates G in every free coordinate, contradicting strict slack. Thus some coordinate saturates. If instead the x coefficient (rather than x^(n-1)) is fixed, apply the same proof to the reciprocal normalized polynomial x^n F(1/x)/F(0). Its leading coefficient is 1, constant 1/F(0), and root sum equals the fixed x coefficient divided by F(0). Comparability and monotonicity are preserved by coefficient reversal and common positive scaling. This proves the saturation lemma.

## 6. Full degree six

For polynomial degree six put x=-exp(s); up to ordering of the coefficients, the fixed leading and constant terms are the fixed extreme terms of the exponential sum. If all five interior coefficients change strictly, apply the full-support diagonal deformation from the preceding manuscript (section 5) until the first saturation. It keeps both extreme coefficients fixed, increases every interior magnitude strictly and without bound as its deformation parameter increases, and preserves real-rootedness. Thus the new residual pair has at most four changed coefficients.

If there are at most three sign blocks, section 4 finishes. The only other residual case has exactly four changed indices and alternating signs. Among the five interior indices 1,...,5, omitting a middle index causes a gap of two, so the two changes on either side have the same sign and merge into one block. Therefore the unchanged index is 1 or 5. In polynomial notation this fixes either the x or x^5 coefficient, in addition to the constant and monic terms. Apply the one-fixed-end-coefficient saturation lemma to reach a further equality, leaving at most three changed indices. Section 4 finishes from there. Concatenation gives the desired monotone polynomial path. All arguments include repeated-root endpoints. Together with the previously proved degree-five theorem this settles the continuous polynomial question through degree six.

## 7. Verification, scope and frontier

[Lean support](../formal/MonotoneThreeBlock46.lean) checks seven rational/algebraic or finite-index claims with no sorry, warning-as-error, and standard axioms only: the two nested cancellations, boundary splitting, elementary weighted-mean comparison, cubic factor expansion and double-root sign, and the full 32-mask sextic classification. The analytic strip, compactness, factorization and root arguments are supplied in the prose proof, not claimed formalized.

Pompe and Neff (J. Inequal. Appl. 2015:101, DOI 10.1186/s13660-015-0623-6), Corollary 3.7 and Remark 2.6, already establish the positive fixed-product cases n<=4, and their stronger conjecture remains open for general n. The degree-five and degree-six continuous statements here are new author-level claims subject to independent review and external novelty checking. No full original is promoted; no claim about piecewise differentiability or simplicity a.e. of the compactness limit for repeated-root endpoints.

Remaining: polynomial degree >=7 proper supports with >=4 sign blocks; arbitrary-exponent degree >=6 four-block supports. The weighted-mean cancellation solves the complete three-block projection, including any number of nonlocal gaps. The cubic-factor saturation additionally solves the endpoint-adjacent fixed coefficient case as a reduction in all polynomial degrees. A natural route is to extend saturation to multiple fixed exterior coefficients or generalize the strip comparison to four separated blocks.
