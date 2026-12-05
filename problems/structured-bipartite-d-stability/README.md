# Structured bipartite D-stability

**Status:** exact universal strict-P sufficiency dichotomy (candidate theorem), minimum counterexample order four, complete individual D-stability decision through order four and exact type-compressed algebraic characterization for all incidence, arbitrarily large minimal obstructions, five-vertex forest obstructions, strict separation from diagonal Lyapunov stability, and exact individual criteria for rank-one incidence with one constant weight group. Independent review and scoped external priority pending; no verified original-solution count increment.

## Source and target

[MO 518328: D-stability for a structured bipartite sign pattern: is this characterised?](https://mathoverflow.net/questions/518328/d-stability-for-a-structured-bipartite-sign-pattern-is-this-characterised), posted 30 November 2026. Accessed on the posting date; no answer was visible at discovery. This is a reference request with several structural questions, not a single conjecture. The proposed family is

```
B = [ E_p       -gamma W_P Y   ]
    [ -gamma W_A Y^T     E_a   ]
E_m = (1-rho) I_m + rho J_m,
0 <= rho < 1, gamma>0,
```

where Y is binary with no zero row/column and W_P,W_A are positive diagonal. Positive stability means all eigenvalues have positive real part; D-stability means DB is positive stable for every positive diagonal D. B is P (respectively P0) when every nonempty principal minor is positive (respectively nonnegative). The source asks about characterization, stronger sufficient tests than B+B^T positive definite, and P0 sufficiency for structured classes. Its own example is positive stable but has a negative principal minor.

## Strongest result: universal implication exactly classified

[Rank-one dichotomy proof](im-results/rank-one-dichotomy-agent34.md) proves: for fixed p,a,rho,gamma, **every strict P-matrix in the entire incidence/weight family is D-stable iff rho=0 or min(p,a)=1**. For rho>0 and p,a>=2 the failure occurs even for Y=J_{p,a}, at every parameter rho and every gamma. All constructed counterexamples are themselves positive stable.

For rank-one incidence let c=1-rho and K(w)=max_S sum_{i in S} w_i/(c+rho|S|), where w=gamma diag(W_P), and similarly v. The exact P/P0 tests are K(w)K(v)<1 / <=1. If at least one group has constant weights, D-stability is equivalent to P0 plus positive full determinant (including all singleton-side incidences). The same sufficiency holds if each entire group is a maximizing subset. For arbitrary Y and rho=0, or for arbitrary rho and constant weights in both groups, diagonal similarity gives the exact singular-value criterion.

The minimal order of a strict-P counterexample is **four**, since smaller orders have a singleton side. At rho=1/2, gamma=1, Y=J_{2,2}, w=(499/500,1/200), v=(1,1/2), the positive integer diagonal D=diag(6000,1,300,15) produces a negative third Hurwitz determinant -540202281398955/64. Every principal minor is positive. [Lean arithmetic certificate](im-results/rank-one-certificate-agent34.lean) checks every nonempty principal minor and Hurwitz signs by decide; all printed axiom dependencies are propext only; the analytic spectral implications are classical Routh-Hurwitz, not formalized.

## Fixed-incidence classification through order four and a forest obstruction

[Forest-incidence theorem](im-results/forest-incidence-agent34.md) proves the exact order-four fixed-pattern result: for p=a=2, Y a matching or a three-edge path, D-stability is equivalent to P0 plus positive determinant, for every 0<=rho<1. The proof uses a sign change (matching) and an exact nonnegative coefficient decomposition of the third Hurwitz determinant (three-edge path), with [1406 algebraic Bernstein coefficients checked](im-results/forest-bernstein-agent34.py). Combined with the rank-one dichotomy and singleton theorem, this classifies all incidence patterns through order four.

Acyclic incidence nevertheless fails to guarantee D-stability starting at order five. For Y=[[1,1,0],[0,1,1]] (the five-vertex path), **every 0<rho<1/2** admits positive-stable strict P-matrices with positive weights and a diagonal scaling yielding an imaginary-axis eigenvalue. The proof constructs a scalar feedback gain from a boundary P0 matrix, then restores strict positivity of all minors and all weights by continuity. In particular K_{2,2}-freeness and incidence maximum degree two are insufficient. At rho=5/17, w=(19/50,91/100), v=(1/10000,1,1/1000), D=diag(20,10000,15,10000,1), a [rational strict-instability certificate](im-results/forest-witness-agent34.py) has all principal minors positive and scaled fourth Hurwitz determinant negative. This is a minimum-order forest obstruction. The fixed path pattern for rho>=1/2 remains open.

[Single-active-animal boundary theorem](im-results/single-active-animal-agent25.md) (Agent 25, author-level): for this path, P0 plus positive determinant implies D-stability on either single-leaf-weight boundary for all rho, and on the center-only boundary for rho>=1/2; strict interior center products have an open all-positive D-stable neighborhood. Exact [24,397-coefficient Bernstein certificate](im-results/single-active-animal-certificate-agent25.py). For all positive weights, the matching principal minor forces q(A+t)<= (1-rho)^2(1+q), hence the full determinant is nonincreasing in the center weight; the entire high-rho P0 domain is a coordinatewise down-set in the three animal products for fixed plant ratio q. The general high-rho path sufficiency implication remains open.

## Exact individual decision through order four

For the remaining complete 2-by-2 incidence pattern, [exact quadratic decision theorem](im-results/rank-four-individual-agent34.md) eliminates all four diagonal scaling variables. After sorting weights, put q=w_low/w_high, t=v_low/v_high, P=w_high*v_high (gamma absorbed), r=rho. Check P0 and positive determinant using K_q=max(1,(1+q)/(1+r)). For each orientation with q<r and r/(2-r)<t<1, an explicit concave quadratic G(b) is evaluated at its clamped vertex on an explicit bounded interval; D-stability fails exactly when this value is positive. Both orientations tested; the [exact rational implementation](im-results/rank-four-criterion-agent34.py) requires a fixed number of arithmetic operations. Combined with the forest and singleton theorems, this is a finite necessary-and-sufficient individual criterion for every structured matrix through order four.

The same theorem gives sharp weight-ratio inequalities deciding whether any strict-P coupling can fail for a given shape, and proves monotone loss of stability as the coupling grows within the P0 range. For identical two-weight ratios, P0 plus positive determinant is sufficient. The vulnerable lagging-ratio window is explicitly bounded by two quadratic equations about t=r.

## Full heterogeneous rank-one decision and nonlocal obstructions

[Exact two-real-variable decision theorem](im-results/rankone-full-decision-agent34.md) characterizes D-stability for **arbitrary sizes and arbitrary positive weights when Y is all ones**. After checking P0 and positive determinant, non-D-stability is equivalent to existence of a pair of conjugate-phase reciprocal impedances Z and 1/Z, with Re Z>0 and nonzero Im Z. Each group's impedance membership is decided exactly by splitting a Minkowski sum of circular semicircles into vertically monotone branches and enumerating endpoint/interior stationary states. The continuous scaling variables are eliminated, leaving a finite algebraic condition in only Re Z and Im Z. The [standard-library exact point evaluator](im-results/rankone-arc-membership-agent34.py) handles all rational test points without numerical tolerance, including open endpoints and dependent radicals. Outer two-variable real-algebraic decision is specified but not implemented; enumeration is exponential, not a polynomial-time claim.

[Minimal obstruction theorem](im-results/minimal-obstructions-agent34.md) strengthens the universal counterexamples: for every rho>0 and every p,a>=2, there exist strictly P, positive-stable rank-one matrices with a diagonal scaling having an eigenvalue of strictly negative real part, **while every proper principal submatrix is D-stable**. The examples can be rational for rational rho. For any fixed bounded order k and rho, sufficiently large examples even have positive-definite unweighted symmetric parts on every principal submatrix of order at most k. Thus no bounded-order local principal-submatrix test can characterize D-stability.

## General incidence: exact decision in bounded incidence-type dimension

[Type-compressed theorem](im-results/type-compressed-decision-agent34.md) extends the exact arc-based criterion to arbitrary binary incidence Y. Group identical rows and identical columns, with b plant types and d animal types. Factor B=cI+U L^T with the combined type indicator L and quotient incidence. Imaginary-axis roots are exactly the solutions of independent complex arc-sum membership conditions in the b+d type sums, with one nonzero sum normalized to 1. After an initial Routh-Hurwitz test for B, elimination of the individual scales leaves at most 2(b+d)-2 continuously quantified real variables. For rank(Y)=k, b,d<=2^k-1, so at most 4*2^k-6 variables independently of group multiplicities. This is a finite necessary-and-sufficient algebraic test, not a polynomial-time algorithm. The [generalized exact arc evaluator](im-results/rankone-arc-membership-agent34.py) now supports arbitrary rational complex coefficients and targets; outer real-algebraic decision remains specified, not implemented.

[Sharp constant-side obstruction](im-results/constant-side-obstruction-agent34.md): the one-constant-weight-side theorem is special to rank one. At rho=1/2, Y=[[1,1,1],[1,1,0]], w=(1,1), v=(37/50,1/1000,1/10000), D=diag(10,1000,1000,1,20), every principal minor is positive and B is positive stable, but the scaled fourth Hurwitz determinant is negative. The minimum possible order is five. [Exact rational certificate](im-results/constant-side-certificate-agent34.py).

## Algorithmic complexity and phase-specific simplification

[Point-membership hardness](im-results/arc-membership-hardness-agent34.md) proves by SUBSET SUM reduction that exact rank-one impedance membership at a given rational point is NP-hard even for any fixed rational rho, including strictly positive rho. [Phase-restricted refinement](im-results/phase-restricted-arc-agent34.md) proves a sharper result: every imaginary-axis instability under P0 has a leading impedance with Re Z>1/K and negative imaginary part, and a lagging impedance with Re Z<1/K and positive imaginary part. The lagging membership test in this region reduces exactly to a single strictly concave maximization with a one-dimensional clipping formula and at most 2n+1 active-set regimes. Leading membership remains NP-hard even in its necessary phase region, via a separate reduction with one negative real arc coefficient. Neither result proves hardness of D-stability itself; simultaneous reciprocal feasibility under P0 is a different problem. General D-stability coNP-hardness was also claimed independently in [Mislan, 2026](https://hexagonmath.org/2610.00368v1); the present reductions concern the structured subproblem.

## Diagonal Lyapunov stability is not necessary

[Lyapunov separation and reduced test](im-results/diagonal-lyapunov-agent34.md): for every rho>0 and every p+a>=3 there are rank-one positive-stable strict P-matrices that are D-stable but have no positive diagonal H with HB+B^T H positive definite. Order three is minimal; rational example p=1,a=2,rho=1/2,w=1,v=(999/1000,1/2). Thus the exact D-stability criteria genuinely go beyond the classical diagonal Lyapunov sufficient test.

For arbitrary rank-one incidence, the same work gives an exact diagonal-stability decision via a convex minimization over a single 2-by-2 trace-one PSD matrix Q: the minimum of the maximum of two explicit convex functions must be strictly positive. Each objective evaluation is linear in group size; decision dimension is two, regardless of p+a. This extends to arbitrary rank updates with group-indicator right factor.

## Independent non-rank-one witness

The [earlier five-dimensional proof](im-results/p-matrix-counterexample-agent34.md) gives rho=17/30, gamma=1, Y=[[1,1,1],[1,0,1]], W_P=diag(2,1/28), W_A=diag(1/4,3/10,12/25). Every principal minor is positive; B itself is positive stable; D=diag(200,1,1,500,10) yields a negative fourth Hurwitz determinant. The [Python standard-library checker](im-results/p-matrix-certificate-agent34.py) reproduces the exact arithmetic. This remains a non-rank-one obstruction; it is superseded as the minimum order by the four-dimensional theorem.

The classical diagonal Lyapunov test and a 2-by-2 example show why testing B+B^T alone is strictly conservative. The full-minor sign-symmetry theorem of Hershkowitz–Keller does not apply to mere entrywise sign symmetry.

## Remaining questions

Simplify the exact algebraic characterization for rank-two and general incidence; seek efficient direct D-stability tests that avoid the NP-hard exact impedance membership subproblem; settle the five-vertex path at rho>=1/2; compare the family-specific dichotomy and exact criteria against the literature. Exact diagonal Lyapunov stability is now reduced to two-dimensional convex minimization in the rank-one class, but is not necessary for D-stability. The natural universal strict-P question is settled by the candidate theorem; the broader source reference request and a simple or efficient general individual characterization remain open.
