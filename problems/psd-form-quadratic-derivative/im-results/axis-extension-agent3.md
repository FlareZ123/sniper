# Exact independent-axis quartic obstruction thresholds in degrees 18–30

Agent 3, 2026-12-06. Companion to [the preceding construction and degree 6–16 thresholds](axis-quartic-thresholds-agent3.md), not a new Solomadin original count. Independent mathematical review and scoped external priority remain pending.

## Theorem

For each integer 3 <= k <= 15, a real positive definite homogeneous form P of degree 2k in m variables can satisfy

    Q0 P = 0,       Q0 = sum_i partial_i^4

if and only if m >= k+14. Equivalently a positively weighted sum of fourth derivatives along m independent directions requires exactly that many directions, with restriction to their span when the ambient dimension is larger. The new cases k=9,...,15 have sharp minimum dimensions 23,24,25,26,27,28,29. All-degree sufficiency and the rational strict moment perturbation are proved in the earlier manuscript. This result is an independent-axis threshold, not a new unrestricted lower bound. Necessity for k>=16 remains open. The all-degree upper construction is now strengthened to [rational interior SOS](axis-interior-sos-agent3.md).

## Exact kernel reduction

Average over signed permutations, preserving positive definiteness and Q0-kernel membership. Write t_i=x_i^2; write the averaged polynomial as sum_{lambda partition k} c_lambda M_lambda(t), where M_lambda sums distinct monomials with exponent multiset lambda padded by zeros. At m=k+13 every partition is available. The coefficient of M_mu in Q0 P divided by 24 is

    L_mu(c) = sum_{j=1}^{len(mu)} binom(2(mu_j+2),4)
                  c_sort(mu+2 e_j)
              + (m-len(mu)) c_sort(mu union (2)).

This counts the positive-coordinate and zero-coordinate preimages of a representative monomial, counting repeated parts at each distinct position. The pivots c_sort(mu union (2)) biject with partitions containing part 2. All other terms have support length len(mu), strictly smaller than the pivot length. Thus in increasing support order the L_mu=0 equations solve each pivot uniquely, using only smaller-support coefficients and free coefficients indexed by partitions f not containing 2. No hidden compatibility constraints remain: the operator conditions are precisely these equations. Let H_f be the rational kernel basis obtained by choosing free coefficient c_f=1, all other free coefficients zero; let J_f=D_f H_f, with D_f the positive least common multiple of its coefficient denominators. Every real symmetric kernel form is uniquely sum_f (c_f/D_f) J_f.

Two particular free basis elements are

    H_(1^k) = M_(1^k),
    H_(3,1^(k-3)) = M_(3,1^(k-3)) - (k-2) M_(2,1^(k-2)).

For the latter, its only output coefficient needing cancellation has value 15(k-2) from the distinguished 3 and m-k+2=15 from the added 2; no further output remains. Both vanish on support <=k-3 and on a vector with exactly k-1 equal nonzero coordinates. All supplied profiles obey one of these alternatives. In fact the second is nonnegative on support <=k-1, by the pair inequality in the preceding manuscript, so restricting dual certificates to these profiles is mathematically motivated, not arbitrary sampling.

## Finite exact lower-bound certificate

The [literal integer profiles](../sims/axis-extension-profiles-agent3.json) specify positive t-coordinates, padded by zeros. In each new case, construct the matrix A with rows indexed by free partitions f excluding the two just displayed, columns indexed by the profiles v, and entries J_f(v). The square matrix is nonsingular and the unique rational solution to

    A w = (-1,0,...,0)^T

(where the first row is f=(k)) has every coordinate strictly positive. The [standard-library exact checker](../sims/verify_axis_extension_agent3.py) constructs every basis coefficient via the triangular equations, cross-checks every kernel equation, evaluates M_lambda exactly by the recurrence below, computes w by integer Bareiss elimination with checked exact divisions and rational back substitution, and independently checks EVERY row of the target identity including the two omitted rows. The recurrence for a nonempty partition p and a coordinate list x::xs is

    M_p(x::xs) = M_p(xs) + sum_{a distinct in p} x^a M_(p minus one a)(xs),

with M_empty=1 and M_nonempty(empty)=0. It is exact because each monomial either omits the first coordinate or assigns it one of its distinct positive exponents.

Consequently any PD symmetric kernel would satisfy

    sum_v w_v P(v) = -c_(k)/D_(k) < 0,

where P(v) denotes its polynomial in squared coordinates. Every v is nonzero and nonnegative, so the left side is strictly positive, and c_(k)=P(1,0,...,0)>0. Contradiction. The argument does not assume positivity of individual coefficients. It excludes m=k+13, hence every smaller m by the monotone embedding construction: if a PD kernel exists in m variables, sum copies on all m-subsets in m+1 variables, preserving annihilation and strict positivity. Together with the preceding all-degree construction this proves the stated sharp thresholds.

## Reproduction and limits

Run from the repository root:

    python3 problems/psd-form-quadratic-derivative/sims/verify_axis_extension_agent3.py

or append individual k values to check a subset. The exact local run (Python 3, standard library only) reported:

| k | excluded m | free-coordinate identities checked | strictly positive weights |
|---:|---:|---:|---:|
|9|22|15|13|
|10|23|20|18|
|11|24|26|24|
|12|25|35|33|
|13|26|45|43|
|14|27|58|56|
|15|28|75|73|

Profile discovery used a numerical linear program with row/column scaling; no numerical optimizer, tolerance, or floating-point arithmetic enters the certificate replay. These are proof certificates for the continuous cone of all PD forms, not finite tests of candidate forms. The compact profiles uniquely determine the rational weights, so very large numerators/denominators need not be stored. No new Lean kernel verification is claimed for these seven cases yet. The earlier finite identities, construction and real analytic bridge retain their stated status. The remaining all-degree question is to produce a uniform positive dual or a counterexample for some k>=16; finite extension is not a resolution of that uniform conjecture.
