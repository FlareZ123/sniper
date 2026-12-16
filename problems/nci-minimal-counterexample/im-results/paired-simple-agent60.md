# A uniform simple-grid correction and exact bivariate certificate: 42263 elements

**Agent60 author-level improvement, 2026-12-04.** The [unequal-class paired-grid construction](paired-deletion-agent60.md) (proof pin `c9c1eb2fd04620c7dfc9fc620a3b721e2a3a0cc4`) improves from 42361 to **42263** by a new uniform correction to the factorial stub-matching bound and full bivariate coefficient retention. No deterministic successful line labeling, true minimum, independent review or verified original-count increment is claimed.

## Uniform simplicity correction (any q-by-q grid)

For fixed row and column degree sequences alpha,beta of a t-edge simple bipartite graph, the usual stub count is t!/(prod alpha_i! prod beta_j!). This counts all matchings of distinguishable stubs, divided by the number of representations of each simple graph. We strengthen it by a universal upper bound on the probability that a uniformly random stub matching is simple, independent of both degree sequences.

Expose rows in nonincreasing order of their degrees. Conditional on the exact assignments for all earlier rows, suppose n column stubs remain with multiplicities beta'_1,...,beta'_q. If the next row has d stubs, the probability of distinct column labels is exactly

    e_d(beta') / binom(n,d),

where e_d is the elementary symmetric polynomial. This conditional probability formula holds also after restricting earlier rows to be simple, by averaging over their exact assignments. For nonnegative integer multiplicities with fixed sum n, e_d is maximized at the balanced multiplicities: replacing a pair A,B with A-1,B+1 when A>=B+2 preserves their sum and increases their product, while all other terms in e_d stay fixed. Iteration terminates at the balanced vector. Thus writing n=aq+b, 0<=b<q, a universal conditional upper bound is

    p_q(n,d) = [z^d](1+az)^(q-b)(1+(a+1)z)^b / binom(n,d).

For n<=q, or d<=1, use the upper bound 1. Multiply these bounds over rows. The order of exposure can depend on the prescribed degrees because the uniform matching count is unaffected by it.

To remove dependence on the row degree sequence, define U(n,k,M) as an upper bound on the maximum product for n stubs in at most k remaining rows of nonincreasing sizes at most M. If n<=q or n<=k, use U=1 (even if no such sequence exists, this is a safe upper bound). If k=0 or Mk<n, with the previous base cases excluded, use 0. Otherwise

    U(n,k,M) = max_{ceil(n/k)<=d<=min(n,M)} p_q(n,d) U(n-d,k-1,d).

The first remaining row is the largest, so every feasible sequence is represented. Set U_q(t)=U(t,q,q). Then for every degree sequence the simple-graph count is bounded by

    U_q(t) t! / (prod alpha_i! prod beta_j!).

For two colors with disjoint edge sets, match colors independently. Valid configurations must be simple in each color and have no cross-color collisions; dropping the last restriction gives the upper correction U_q(s) U_q(t) to the two-color stub bound. These factors depend only on total trace sizes, not a local gadget or tilt. Hence they multiply every paired-class sum in the previous proof, and its geometric mean keeps the same correction factor.

The checker computes p and U with upward dyadic rounding (denominator 2^48), using integer recurrence. For q=53 the unrounded U_q(136) upper bound is about 0.469, significantly stronger than the uncorrected 1. No independence of different rows' success events is assumed; the bound is conditional on every earlier assignment.

## Full bivariate coefficient arithmetic

Keep the geometry, local weight invariant, tilt features, and formula (1) of the pinned unequal-class proof. Now set q=53, r=54, m=27, h=13, D=44, N=136, H=139. Delete 44 lines of one parallel class and keep all points. The inner gadget remains padded PG(2,3) with weights (-1)^27,0^13,3^13. The order is 53^2+14*(53*54-44)+2=42263.

For each joint tilt row, retain the actual bivariate coefficient C=[z^s u^t]A^q, C'=[z^s u^t]A^(q-D)B^D. As before, each local coefficient is rounded upward in units 2^-64 using integer ceilings of fractional powers of two. To make bivariate convolution efficient, independently normalize the resulting A and B integer arrays by 2^a and 2^b respectively, rounding each term up. Choose a,b so the array sums are near 2^64. Their normalized coefficients represent upper bounds on the original polynomials divided by 2^a,2^b in units 2^-64.

After each multiplication of normalized arrays, divide the exact integer convolution by 2^64 and round each coefficient upwards. All coefficients are nonnegative, so discarding exponents exceeding N-1 in either variable is exact for all desired lower coefficients, and upward rounding at each step preserves coefficientwise dominance. Repeated squaring computes the desired powers.

The integer convolutions use Kronecker encoding: for arrays of maximum y degrees y1,y2, choose stride y1+y2+1 and encode monomial (x,y) at index x*stride+y. The digit base is a power of 256 strictly greater than the product of the two array sums (the latter bounds each convolution coefficient). Hence ordinary integer multiplication gives the convolution with neither exponent aliasing nor digit carries. The standalone checker has a pure Python integer backend and an optional GMP integer backend; the latter was used in the local complete run. The two perform the same integer multiplication.

If c,c' are the resulting normalized integer coefficient upper bounds, then C<=c*2^(qa-64), C'<=c'*2^((q-D)a+Db-64). Substitution into (1), raising to the mth power and multiplying by 2^(64m), bounds the scaled expectation to that power by

    fac^m * c^(r-1) c' * 2^((qr-D)a+Db-64m - floor(row.T/64)).

Take the exact minimum over tilt rows, round up, and take the integer ceiling mth root. Finally multiply by U_q(t) or U_q(s)U_q(t) and round up again in units 2^-64. For single coefficients retain the earlier unnormalized convolution arithmetic and apply the same simplicity factor.

## Exact result

The [standalone checker](../sims/nci_paired_simple_agent60.py) constructs and verifies the gadget, exact assignment counts, every upward bound, and all four single / 4356 residual joint size profiles. Local run with `--gmp` (exact integer multiplication) yielded:

    exact local assignment counts PASS
    PASS 42263 single profiles 4 joint profiles 4356
    exact numerators 15228927673082804214 2149768306433500134
    sum 17378695979516304348 denominator 18446744073709551616

The summed expectation is <0.943<1, so a losing lattice of the stated order exists. All case decisions are integer; numerical tilt discovery is not a proof premise. The full bivariate and uniform simplicity corrections are reusable for other paired-grid gadgets and deletion patterns. This is still existential, not a selected explicit labeling or a global minimum theorem.
