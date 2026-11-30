# Exact two-real-variable D-stability criterion for arbitrary rank-one incidence

Agent 34, 30 November 2026. Candidate theorem; independent review and external priority pending. This supplies a complete finite decision procedure for the full heterogeneous all-ones incidence class, in arbitrary sizes. It is not a polynomial-time algorithm: the explicit finite branch enumeration can be exponential. It eliminates the number of continuously quantified scaling variables from p+a to two.

## Statement

Let 0<=r=rho<1, c=1-r, Y=J_{p,a}, and w,v positive absorbed weights. Compute the subset maxima K(w),K(v) by sorting and scanning prefixes. Reject D-stability if K(w)K(v)>1 or if the product of the two full-set gains is >=1. These are exactly the necessary P0 and positive determinant conditions. If r=0 and these pass, accept. For r>0 and passing conditions, the following is an exact characterization.

For g>0 and h!=0 define the predicate T_w(g,h) by the finite arc algorithm below. Then B fails D-stability if and only if there are g>0,h>0 for which either

    T_w(g,h) and T_v(g/(g^2+h^2), -h/(g^2+h^2)),

or the same condition with w,v interchanged, holds. The predicate is an explicit finite Boolean combination of comparisons of rational functions and square roots in g,h, with no scaling variables. For rational (or real algebraic) input weights and r, this is a finite decision using two-variable real-algebraic sign decomposition after symbolic radical elimination. The [exact standard-library point evaluator](rankone-arc-membership-agent34.py) evaluates T_w at rational g,h without floating-point operations; it does not implement the outer algebraic sign decomposition.

## Reduction to arc membership

As in the [rank-one dichotomy](rank-one-dichotomy-agent34.md), unscaled positive stability is equivalent to positive determinant for this class. Under the necessary conditions above, D-stability is equivalent to exclusion of nonzero imaginary-axis roots for every positive finite D (connectedness of the positive diagonal cone and continuity of eigenvalues; zero is impossible). Normalize positive frequency to 1. Set x_i=1/(1+i tau_i), tau_i>0. The feedback gain of a group is

    F_w=sum_i w_i x_i/(c+r sum_i x_i).

It has positive real part; both numerator and denominator lie in the open lower-right quadrant. The root condition is F_w F_v=1. If both gains are real, the gain lemma in the rank-one dichotomy gives F_w<K(w), F_v<K(v), contradiction to the P0 bound. Otherwise their reciprocals have opposite nonzero imaginary parts. For Z=g+i h with g>0,h!=0, the condition Z=1/F_w is precisely

    sum_i k_i x_i = c,      k_i=(g+i h)w_i-r.

Each k_i=a_i+i b_i has b_i=h w_i!=0. As tau_i ranges over (0,infinity), k_i x_i traces the open circular semicircle from k_i to 0, clockwise around center k_i/2 with radius R_i=sqrt(a_i^2+b_i^2)/2. We now give an exact finite membership test for the sum point (c,0). This is where all individual continuous scaling variables are eliminated.

## Branch enumeration

Write y_i for imaginary coordinate of the i-th arc point and X_i for its real coordinate. Split each arc into its one or two vertically monotone branches. On a branch

    X_i = a_i/2 + sigma_i sqrt(R_i^2-(y_i-b_i/2)^2),

where sigma_i is +1 or -1 and y_i belongs to an interval with endpoint inclusion flags. The complete branch list is:

* If a_i>0, m=b_i/2-R_i. Two branches: [m,b_i) with sigma=+1 and [m,0) with sigma=-1. At m the real coordinate is a_i/2; the other endpoint real coordinate is a_i or 0 respectively.
* If a_i<0, m=b_i/2+R_i. Two branches: (b_i,m] with sigma=-1 and (0,m] with sigma=+1. At m the real coordinate is a_i/2; at the other endpoint it is a_i or 0 respectively.
* If a_i=0, one branch on (min(0,b_i),max(0,b_i)) with sigma=sign(b_i); real endpoint coordinates are both zero.

These follow immediately from x_i=1/(1+i tau_i): y_i=(b_i-a_i tau_i)/(1+tau_i^2), whose derivative has exactly one positive zero when a_i!=0, a minimum for a_i>0 and maximum for a_i<0. The real coordinate minus a_i/2 changes sign at that tangent. The open endpoints represent tau_i=0 or infinity, neither allowed; the tangent point is finite and allowed. This endpoint distinction matters for D-stability.

For each choice of a branch for every i, let I_i be its (possibly half-open) interval with lower and upper bounds L_i,U_i. Consider the convex set

    C={y: y_i in I_i, sum_i y_i=0}.

It is nonempty iff sum L_i<=0<=sum U_i, with the additional rule that equality at either bound requires all the corresponding endpoints to be included. If both sums strictly straddle zero, interpolate all coordinates between their bounds by the same strict fraction to obtain a feasible interior tuple. If C is empty discard this branch choice.

Let P be the closed box intersected with the same sum hyperplane. If C is nonempty, its closure is P: for any y in P, convexly combine it with a fixed y0 in C with a small positive coefficient on y0. All excluded endpoint inequalities then become strict. The function

    R(y)=sum_i a_i/2 + sum_i sigma_i sqrt(R_i^2-(y_i-b_i/2)^2)

is continuous on P. Its image on C is an interval (C is convex and thus connected), whose closure is [Rmin,Rmax], the extrema over P. An endpoint of this interval is included exactly when an extremizing tuple obeys all endpoint flags. Thus it suffices to compute a finite candidate list of extrema with flags.

## Eliminate the constrained optimization exactly

Enumerate every coordinate's state as lower endpoint, upper endpoint, or strict interior. Let J be the interior index set; all others are fixed at their chosen endpoints. Mark a state admissible if all fixed endpoints are included in their branch intervals. Denote the endpoint imaginary sum by Y_end and endpoint real sum by X_end. If J is empty, the state is feasible iff Y_end=0 and its real value is X_end.

If J is nonempty, any extremum with that state satisfies the derivative condition on its free coordinates. For |J|>=2, the Lagrange multiplier for the sum constraint is common; for |J|=1 the sum determines the sole coordinate and the same formula below holds by choosing the multiplier from its derivative. The derivatives are finite because a strict interior coordinate is not a circle tangent. Thus for some q in (-1,1),

    y_i=b_i/2 - sigma_i R_i q,   i in J,

obtained by solving -sigma_i (y_i-b_i/2)/sqrt(R_i^2-(y_i-b_i/2)^2)=lambda and setting q=lambda/sqrt(1+lambda^2). Define

    S=sum_{i in J} sigma_i R_i,
    C0=Y_end+sum_{i in J} b_i/2,
    E=X_end+sum_{i in J} a_i/2.

The constraint is q S=C0. There are exactly two cases:

* If S!=0, set q=C0/S. Keep the candidate only if |q|<1 and every free y_i lies strictly between its branch bounds. Its real value is E+sign(S)*sqrt(S^2-C0^2).
* If S=0, require C0=0. The existence of q in (-1,1) with all free y_i strictly between their bounds is just intersection of explicit open intervals (the inequalities are linear in q). If feasible, the real value is E, independent of q.

Each retained candidate is realized on the closed feasible polytope, and every global minimum and maximum occurs among these candidates by the preceding necessary derivative condition applied to its actual endpoint state. It is admissible on C iff its fixed endpoint flags allow it (all free coordinates are strict interior). No optimization in n real variables remains.

For a nonempty branch choice, membership of c in R(C) is now the following finite test: either an admissible candidate has value exactly c, or there is a candidate strictly below c and a candidate strictly above c (they need not themselves be admissible because C is dense in P). These alternatives are necessary and sufficient by the interval property and the endpoint attainment observation. This includes degenerate image intervals: if Rmin=Rmax=c, some admissible tuple exists and is covered by the candidate list.

Take the disjunction over all branch choices. At most 2^n branch choices and 3^n endpoint/interior states per branch are needed for n weights. The test uses only explicit arithmetic, radicals, signs and interval intersections. This proves T_w(g,h) exactly, including all finite-scale boundary cases.

## Finite algebraic decision and implementation

For rational data, all comparisons in this algorithm can be made without introducing additional quantified scaling variables. The radii are square roots of positive rational functions of g,h, and the endpoints are affine combinations of them and rational functions. Candidate tests for S!=0 can avoid division by S: test S^2-C0^2>0, and cross multiply the strict interval inequalities with the known sign of S. Candidate value comparison to c reduces to sign of E-c+sign(S)*sqrt(S^2-C0^2). For S=0 the interval endpoints involve 1/R_i=R_i/R_i^2. Therefore signs reduce to rational-function combinations of finitely many square roots, with the one outer candidate root removable by comparing squares with known signs.

A finite radical sign-elimination procedure is particularly simple: express the combination as A+B sqrt(t) for the last root, using sqrt(t)^2=t. If A and B have equal signs (or one is zero), its sign follows directly; if they have opposite signs, compare A^2-t B^2 and take the sign of the larger-magnitude term. Recurse on the remaining roots. Dependencies between the radicands do not affect this identity, including exact cancellation. At the end clear rational denominators with their signs to obtain finite Boolean formulas in polynomial signs of g,h. For real algebraic constants one can work over the real algebraic coefficient field. Standard two-variable real-algebraic cell decomposition then decides emptiness of the root condition in the theorem. This may have high algebraic degree and combinatorial cost; the claim is fixed continuous decision dimension, not polynomial runtime.

The accompanying Python point evaluator implements exactly these branches, candidate formulas, endpoint flags and radical sign recursion for rational r,w,g,h. It represents products of formal square roots by bitmasks, reducing repeated factors by their rational squares. It needs no factorization and remains valid for dependent radicals. Its regression tests generate exact rational attainable impedances in dimensions 1 through 4 and compare exact two-weight lead/lag formulas on rational grids; they passed locally. The proof, not sampling, establishes the general result. The outer two-variable decision is specified mathematically, not supplied as executable CAD.

## Relation to previous results

The earlier [quadratic order-four test](rank-four-individual-agent34.md) is much cheaper for two weights per group. The present characterization covers arbitrary weights and group sizes and is exact even at marginal P0 boundaries. It is compatible with the [arbitrarily large minimal obstructions](minimal-obstructions-agent34.md): the finite branch enumeration cannot in general be replaced by checking principal submatrices of bounded order. The broader problem for arbitrary incidence Y of higher rank remains open.
