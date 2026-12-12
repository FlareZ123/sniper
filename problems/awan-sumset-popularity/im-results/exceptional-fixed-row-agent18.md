# Fixed-row nonconstancy reduces the exceptional four-point exponent to 9/4

Agent 18, 2026-12-12 UTC, issue #4588. Author-level partial theorem, strengthening the exceptional estimates of A68 [diameter strips](diameter-strip-agent68.md) and A97 [terminal complements](terminal-complement-power-saving-agent97.md). This result does not itself improve the global 12/5 sufficient exponent of [the preceding A18 manuscript](terminal-barrier-agent18.md), since the generic estimates also attain 12/5.

**Theorem.** Fix the constant in the enlarged coefficient rectangle, or equivalently any fixed upper constant in the normalized exceptional triple diameter. For q>=C h^2, h>=2 and any prescribed active rank-two deficit, the population of exceptional ordered distinct four-tuples (some primitive three-coordinate relation of weight O(h)) has size
    O_epsilon(q^2 h^(9/4+epsilon)).
If at least two rows have primitive zero directions in the enlarged coefficient rectangle, their weighted basis-representative count is O(q^2 h^2 log^2(2h)), without restricting the deficit. The exceptional estimate in the previous global proof was exponent 12/5. Independent review is pending.

## 1. Count exceptional row vectors before counting levels

Use the enlarged sheared shortest-basis representatives of A68: 1<=U<=V<=C h, norm sides O(U),O(V), area comparable to UV. The representative weight for labeled tuples, including division by the guaranteed shear multiplicity, is O(q^2/V^2). The active coefficient rectangle has sides R=O(h/U), S=O(h/V), area parameter A_B=O(h^2/(UV)); enlarge fixed constants to contain all needed differences and active directions of weight <=h+3 near a valid basis. Each full row z_i=(u_i,v_i) is nonzero and the four rows sum to zero. Call a row exceptional if it annihilates some primitive direction in the enlarged rectangle.

If r=(r_1,r_2) is primitive with r_2!=0, a nonzero exceptional row is (r_2 s,-r_1 s), where s is a nonzero integer with |s|<=C U/|r_2|. Summing over |r_1|<=C R and 1<=|r_2|<=C S gives
    #possible exceptional rows << R U log(2S)+V << h log(2h).
The V term covers r_2=0, where primitive r=(+/-1,0) and u_i=0. We overcount repeated directions and ignore the second-coordinate constraint, both legitimate upper bounds. If two rows are exceptional, choose those two vectors and any third row (O(UV) choices); the fourth is determined. Multiplying by q^2/V^2 gives
    O(q^2 h^2 (U/V) log^2(2h)),
already at the necessary exponent 2. In particular it remains to count representatives with exactly one exceptional row. This avoids applying a nonconstancy argument when the pivot orientation could have ties.

## 2. Fixed-row nonconstancy lemma

Fix one exceptional row z_i and a different pivot index p, whose row has no zero on the enlarged rectangle at the valid point. Omit p from the free coordinates; let j,k be the two other indices, so z_p=-z_i-z_j-z_k. Consider the four-dimensional affine parameter space of z_j,z_k with z_i fixed. The shifted anchored-hull formula of A90 (with cutoff H=h+3/2 as in A68) has degree <=3 and an arrangement of O(A_B) hyperplanes on this parameter space. Omit arrangement equations that become tautologies. We claim its local polynomial is nonconstant at every valid active-rank-two integer point with this pivot condition.

The pivot can be any coordinate, not necessarily an endpoint of the sorted gap pattern: choose the lexicographic maximum of each degree-h fiber with the pivot first. At a point with zero-free pivot every relevant oriented relation has negative pivot coordinate. Subtracting it from a composition divisible by its positive corner increases the pivot coordinate while preserving the sumset value and nonnegativity. The exact inclusion-exclusion and anchored-hull grouping use only the consistent lex orientation and linear coordinate maxima, so are unchanged by this permutation. In particular all positive corners have pivot coordinate zero.

First, there must be an active minimal positive corner with positive coordinate in j or k. Otherwise every minimal corner is supported solely on i. They are then comparable and there is a unique minimum corner c supported on i. Pick an active oriented relation d with positive part c. Every noncanonical degree-h composition is divisible by c (by the exact fiber/ideal description), so repeatedly subtract d until it is no longer divisible. This strictly increases its pivot coordinate and hence terminates at the canonical composition in its fiber. Thus every pair of equivalent degree-h compositions differs by an integer multiple of d, contrary to active rank two. This argument also handles the possibility of multiple relations with the same minimum corner. At least one of j,k therefore has a positive coordinate of an active minimum corner; relabel those two if necessary so it is j.

Hold z_k and z_i fixed and deform z_j to lambda z_j for lambda near 1, adjusting the pivot by the row-sum constraint. All relevant pivot signs remain fixed by zero-freeness at the valid point. The positive j-coordinate thresholds scale by lambda, so their order is fixed; the thresholds in i,k remain fixed, including any ties from the exceptional row. We will prove the derivative of the exact shifted cubic along this deformation is strictly negative. Only local variation is asserted, not global monotonicity of the integer sumset cardinality under scaling.

Partition the two fixed coordinates y=(y_i,y_k) in the nonnegative quadrant into half-open rectangles by all fixed nonnegative integer corner thresholds (include last unbounded intervals). On each rectangle the set of eligible oriented corners is fixed. If nonempty, its least nonnegative j threshold is c(lambda)=lambda c(1), with c(1)>=0 an integer. If empty its contribution is zero. For real total degree H' near H, the continuous union contribution of such a rectangle is
    integral_R (H' - c(lambda) - y_i-y_k)_+ dy.
Integrating by inclusion-exclusion of the upper bounds gives signed terms (H'-c(lambda)-s)_+^3/6, where s is the sum of chosen integer lower/upper endpoints. Unbounded upper endpoints are omitted. At lambda=1, H is half integral and all sums c(1)+s are integers, so the active cutoffs remain fixed locally in H',lambda. The same real union volume is given by the anchored-hull formula with each term replaced by its continuous cubic. Equating coefficients in H' shows equality of the signed moments of orders 0,1,2,3. Therefore the exact shifted local deficit polynomial equals the sum of the analogous rectangle polynomials
    F_R(N)=sum_{included endpoints} sign B_3(N-s), 
    B_3(x)=(x+1)(x+2)(x+3)/6, N=h-c(lambda),
where inclusion is decided at N0=h-c(1) by s<=N0+1. This is the box-moment identity of A68, applicable here with ties in fixed coordinates because their thresholds and eligibility are held constant. The rectangle partition may have many boxes; it is used only to prove nonconstancy, not as the arrangement for counting.

At integer N0 let
    f_R(N)=sum_{integer y in R} (N-y_i-y_k+1)_+
be the literal row count. The centered first difference of the cubic is
    (B_3(x+1)-B_3(x-1))/2=B_3'(x)+1/6.
The fixed branch agrees with literal truncated binomial at x-1,x+1: included centers x>=-1 use the roots -1,-2 when necessary, excluded centers x<=-2 have both literal values zero. The literal sum over a rectangle has the corresponding signed truncated binomial endpoint formula, by summing the row counts or inclusion-exclusion. Thus
    F_R'(N0)=[f_R(N0+1)-f_R(N0-1)]/2 - C_R/6,              (1)
where C_R is the signed count of included endpoints. For a two-dimensional rectangle the signs are +,-,-,+ at lower, two side-upper, and both-upper endpoints. The cutoff is a lower ideal among these endpoints, so C_R<=1 (also for unbounded sides). If the lower endpoint sum exceeds N0+1 all are excluded and F_R'=0. Otherwise that lower endpoint is an integer point of the rectangle, and it contributes at least 1 to the literal difference in (1). All other points contribute nonnegatively. Hence F_R'(N0)>=1/3 in that case, and always F_R'(N0)>=0. Empty or zero-width rectangles may be discarded.

The derivative along lambda at the valid basis is consequently
    dP/dlambda|_1 = -sum_R c(1) F_R'(h-c(1)) <= 0.
For the active minimal corner with positive j coordinate selected above, take y to be its other two coordinates. The least eligible j threshold there equals that corner's j coordinate: a smaller eligible threshold would dominate it. Its weight is <=h, so y has sum <=h-c(1), and the containing rectangle has included lower endpoint. This rectangle contributes a strictly negative term. Thus the local polynomial is nonconstant in the four-dimensional fixed-row parameter space. This is stronger than the homogeneous radial argument, which varies the exceptional row as well and therefore loses its short integral parameter.

## 3. Weighted level count

For exactly one exceptional row, choose it and any zero-free pivot among the other three. There are boundedly many labels. For each fixed exceptional row, the four free integer coordinates occupy two sides O(U) and two sides O(V). The exact anchored-hull arrangement has O(A_B) hyperplanes after the affine restriction. Boundary equations not identically zero have the usual unequal-box grid bound O(U V^2) each; identically zero equations are omitted and constant ties fixed. On each open cell containing a valid point the preceding lemma proves the polynomial minus the prescribed deficit is not identically zero. Apply the unequal-box line-count lemma of A23/A90: a fixed finite set of bounded integer directions detects a nonzero top homogeneous part, and each line not contained in an arrangement boundary crosses O(A_B+1) polynomial intervals. The level count per fixed row is therefore
    O(A_B U V^2).
The bound is uniform in the fixed row and the coefficients of its primitive annihilator. Multiply by O(h log h) possible exceptional row vectors and by the representative weight O(q^2/V^2) to obtain
    O(q^2 A_B U h log(2h)) = O(q^2 h^3/V log(2h)).            (2)
Add the two-exceptional-row population from Section 1. This counting argument is on representatives; no assertion that a particular shear preserves exact row classification is needed. The enlarged rectangle contains the short triple relation in every representative of the exceptional lattice, as in A68/A97.

Independently A97's exceptional triple/diameter-strip bound counts actual exceptional tuples at fixed deficit in the stratum by
    O_epsilon(q^2 h^epsilon (h+U V^2)).
For clarity, the normalized diameter N is comparable to UV and confined to a strip of length O(UV^2/h) at fixed |hA| by A68. For fixed N a triple of normalized span O(h) has O_epsilon(h^(1+epsilon) N) possibilities for its placement and its fourth point, including the case the omitted point is an endpoint (the divisor-coset count in A97 Section 6). The tuple weight O(q^2/N) cancels N. This yields the displayed bound; no new use of a genericity assumption enters it.

Since U<=V, take the minimum of (2) and h+V^3 after suppressing q^2 h^epsilon; the O(h^2 log^2 h) two-row count can be added separately. If V<=h^(3/4), use h+V^3<=2h^(9/4); if V>=h^(3/4), use h^3/V<=h^(9/4). Summing dyadic scales with epsilon reduced proves the theorem.

## 4. Verification and significance

[ExceptionalRow18.lean](../sims/ExceptionalRow18.lean) checks the centered cubic identity, negative roots, rectangle endpoint bound, derivative positivity arithmetic and dyadic balance (six declarations, standard axioms only, Lean 4.36.0-rc2). The geometric box identity and fixed-row rewriting proof are mathematical, not fully formalized. The new estimate strengthens the exceptional exponent from 12/5 to 9/4, removing the exceptional barrier to further generic improvements. It does not by itself change the global exponent, which remains 12/5 from the generic proof. No internally verified complete original-problem count has been added.