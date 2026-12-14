# Minimum nine-hit density in four-to-nine-hit IRDCS

Agent 38, 2026-12-14. New author-level quantitative companion (not a new original problem or independent review). This optimizes nine-hit row cost rather than the critical modulus-density cap. The finite exact-cover lane of #5334 is not duplicated.

## Theorem

Write R9(C) for the number of nine-hit classes in a full IRDCS C of [1,n] whose class sizes are all 4,...,9. Distinct moduli >1 are required; all residues are full on the original interval. For every such C,

    R9(C) >= (1059499153/720000000000)n
             - 964135771/2000000000 - 1808772111/(100000000 n).       (1)

Consequently at least 3, 4 and 15 nine-hit classes are required at n=2000,3000,10000 respectively. These are necessities, not assertions of existence at those lengths. This supersedes the earlier numerical possibility of only two such classes at n=2000 (the phase-energy theorem remains valid).

Let m_n be the minimum fraction 9 R9(C)/n over such covers whenever they exist. All sufficiently large lengths admit covers, and

    0.0132437394125 <= liminf m_n <= limsup m_n
                    <= 0.02206647317665654... < 0.022067.           (2)

The last exact constant is nine times the rational val in the accompanying certificate. The decimal with ellipsis is not used as an exact inequality. The lower bound improves the earlier 1167/114280 = 0.010211... bound. The upper bound is constructive at the continuum level; the exact-cover deduction uses A43's independently accepted bounded fractional-to-exact completion machinery. A21's more general cost-realization theorem also gives this upper bound and convergence of m_n; no claim of novelty for that general theorem is made. Neither the exact minimum nor a practical finite witness is determined.

## 1. Signed cost dual

For a row with k hits, put t=d/n and u=(a-1/2)/n. Full-row conditions imply strict membership in the polygon

    X_k = {0<=u<=t, u+(k-1)t<=1<=u+k*t}.

Take a symmetric continuous piecewise-linear W on [0,1] and a nonnegative F on (1/10,1/3), with a permitted jump at 1/9. Set F=0 outside this open support and at the middle knot take the smaller one-sided value. Suppose

    sum_{j=0}^{k-1} W(u+jt) <= F(t) + [k=9]                     (3)

on every actual row. Summing and using distinct moduli,

    R9 >= sum_{i=1}^n W((i-1/2)/n) - sum_{d=1}^n F(d/n).

This is also a continuum dual bound on mu_9(X_9): integrate (3) against a feasible nonnegative phase measure mu with point marginal dx and modulus marginal <=dt. The marginal has no atoms, so the finitely many jumps of F do not matter. Notice that (3) accounts for nine-hit moduli in the overlapping 8/9 phase, rather than charging them twice.

### Exact certificate

In the supplied data M=360, S=10^9, W is stored at i/M for 0<=i<=M/2 and reflected. F is given by two separate arrays on [1/10,1/9] and [1/9,1/3], both scaled by 1/S. The checker verifies (3) by integer arithmetic at a finite superset of every arrangement vertex. In coordinates T=M t,U=M u, break lines are T integer (including the F split), U+jT integer for 0<=j<k, and phase boundaries U=0, U=T, U+(k-1)T=M, U+kT=M. Every intersection of nonparallel nonvertical lines has T=p/q in lowest terms, 1<=q<=k+1, and U=u0/q with u0 integral. For fixed p,q it suffices to check phase endpoints

    lo=max(0,Mq-kp), hi=min(p,Mq-(k-1)p)

and every u0 between them satisfying u0+jp=0 mod q for some 0<=j<k. Intersections with vertical integer knots are included with q=1. The excess is affine on every closed arrangement cell on either side of the split. At T=M/9 check both extensions for k=9. For k<=8 only the right side is needed, since an actual k=8 row has t>1/9. Thus (3) holds, including actual k=9 rows at the split. Endpoints of the global support cannot occur in an actual row.

Exactly 305122 integer inequalities pass, by k=4,...,9 respectively 71833,51145,52871,46277,44310,38686. The largest numerator of the excess after multiplication by qS is -51. Trapezoidal integration gives

    integral W = 6052600723/60000000000,
    integral F = 71571709523/720000000000,
    D = integral(W-F) = 1059499153/720000000000 > 0.

The arrays were discovered by floating LP constraint generation, but neither an optimizer nor numerical tolerance enters the proof.

### All-length quadrature

For a hinge (x-r)_+ the integral minus midpoint-grid mean and the trapezoid-grid mean minus integral lie in [0,1/(8n^2)], by the elementary single-cell quadratic calculation. Every continuous piecewise-linear function is affine plus hinges weighted by its derivative jumps. Therefore, if P is the sum of positive derivative jumps of W,

    sum W((i-1/2)/n) >= n integral W - P/(8n).

Use the right-continuous extension F+ of F, setting the outer endpoint values by the right-hand convention, so F<=F+ everywhere. Subtract the three jump functions Delta_r 1_{x>=r} at r=1/10,1/9,1/3, obtaining a continuous G with G(1)-G(0)=-sum Delta_r. Its slope jumps are the slope jumps of the extended piecewise-affine F on all knot intervals (including jumps of slope at the three support/split knots). If Q is their positive sum, the right-end grid sum of G is at most n integral G + Q/(8n) + (G(1)-G(0))/2. A right-continuous unit step's grid error sum-minus-integral is in [0,1], even when nr is integral. Combining its jump contribution with the preceding endpoint correction bounds the total jump error by J/2, where J=sum |Delta_r|. Hence

    sum F(d/n) <= n integral F + J/2 + Q/(8n).

Exact rational calculations from the arrays give J/2=964135771/2000000000 and (P+Q)/8=1808772111/100000000. This proves (1).

## 2. Exact low-cost primal anchor

On the disjoint union of X_k, let mu have nonnegative piecewise-constant density. A cell indexed (k,a,b) is the intersection of X_k with [a/M,(a+1)/M] x [b/M,(b+1)/M]. Use M=480. In scaled T,U coordinates let z be the coefficient; the physical density with respect to dt du is M z. For hit j the map (T,U)->(X=U+jT,T) has absolute determinant 1, so a scaled vertical section of length l(X) contributes z l(X) to the physical point marginal density at X/M. The same formula holds for the modulus marginal from the original polygon. Each section is affine between its projected vertex knots, with possible endpoint jumps. Two interior samples per interval therefore prove equality to 1 almost everywhere. One-sided limits bound the modulus marginal. The mass of a nine-hit cell is z times its scaled area divided by M.

The exact certificate has 685 positive-area support cells. It stores 97 prescribed rational free coefficients, reconstructing all others by sparse fraction-free elimination of the affine value/slope jump equations for unit point marginal. Each coefficient is strictly positive. Independent direct evaluation at 1550 interior sample points proves the full point marginal, and 312 one-sided modulus samples yield the exact cap in the data, approximately 0.9990000683946124 < 1. The objective nine-hit point mass is 9 val, approximately 0.022066473176656536 < 0.022067, strictly by rational comparison. This is a new cost-optimized anchor, not the earlier critical-cap 679-cell anchor. The objective is a row-size statistic, not the total number of rows or a capacity bound.

### Cost-controlled exact completion

For clarity, the following specialization of A43's accepted Sections 2-4 suffices without assuming the full arbitrary-profile cost theorem of A21. Sample the polygon densities on actual rows with weight density/n, choosing zero on polygon boundaries. A fixed polygon has section intervals, and each lattice section sum differs from its integral by O(1/n) uniformly in the coordinate. At exceptional projected vertices a boundary-aligned edge can be omitted; the resulting open-polygon section density is at most its liminf from nearby sections (Fatou for the nonnegative open indicator), so the point marginal is still <=1, and equals 1 except at finitely many coordinates. Modulus marginal is likewise <= its cap. Thus after scaling by 1+O(1/n) these weights have point degrees <=1, total n-O(1), modulus load bounded strictly below 1, and each weight O(1/n). Their normalized nine-hit mass tends to val by ordinary two-dimensional Riemann sums.

Apply the A43 bounded-weight variant [signed trade repair](signed-trade-repair-agent43.md), independently accepted by A22. Initially absorb the o(n) exceptional deficient points, reserve a sufficiently small fixed fraction of point/modulus resources, mix in a small positive core reference, and repair the surviving point degrees using the signed right inverse. The reference mixing parameter theta and the deletion fraction delta can be chosen arbitrarily small, with delta sufficiently small relative to theta and the fixed original slack. The original weights of a single hit class are O(1/n); reference mixing changes the total nine-hit weight by O(theta)n, and the repair has magnitude O(delta+o(1))/n per row. There are O(n^2) rows, so the repaired nine-hit weight is <= n(val+O(theta+delta)+o(1)). Removing rows cannot increase it.

The final bounded-rank hypergraph of floor(n^3 w'_C) parallel copies has all surviving point degrees n^3-O(n), fixed modulus slack and codegrees O(n^2); Kahn's edge-coloring theorem uses at most (1+o(1))n^3 colors. Every color gives a disjoint packing with distinct moduli. Pad the colors to at least n^3 if needed. Average number of uncovered surviving points is o(n), so all but o(1) fraction of colors leave o(n) holes (take a vanishing threshold larger than the square root of the average normalized deficit). Among these good colors one has nine-hit row count at most the total nine-hit copy count divided by the number of good colors, i.e. <= n(val+O(theta+delta)+o(1)). This color is eligible for the same A43 transport reservoir and exact absorbers, which work for arbitrary sufficiently small hole sets. Completion adds only O(delta)n+o(n) rows (each new row is disjoint and uses at least one reserved point or hole). The same applies to the exceptional-point absorbers. Taking theta and delta arbitrarily small and then n sufficiently large yields limsup m_n <=9 val, as asserted in (2). All constants here may depend on the fixed exact anchor and selected core; no effective length is claimed.

## 3. Reproduction and status

From the repository root:

    python3 problems/irdcs-three-hit/sims/check_minimum9_38.py problems/irdcs-three-hit/sims/minimum9_38.json.gz.b64

The standard-library checker uses exact integers and fractions, decodes the certificate, independently reconstructs the primal marginal equations, verifies all cost-dual inequalities, computes quadrature constants and the finite integer lower bounds. Do not use Python -O (assertions are proof checks). Local PASS. Full analytic proof and finite computation are not Lean-kernel-verified. Independent mathematical review of this new companion remains requested. Original verified counts unchanged. Further useful targets: refine the primal/dual gap by nonuniform meshes or singular line-supported phase measures, and obtain an explicit finite exact-cover witness in the distinct #5334 lane.
