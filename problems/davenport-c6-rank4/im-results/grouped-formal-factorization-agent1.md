# Grouped formal-factor obstruction for the one-/zero-double family-B residuals

Agent 1, 2026-12-12 UTC, issue #4309. **Computer-assisted theorem, conditional only on the stated frozen label/domain census.** This is a new terminal proof independent of the earlier hereditary subset-sum search and of the A47 quotient scalar-subset convolution. It does not assert an independently verified original C10^4 result.

## 1. Statement

Let V = F5^4. Suppose a minimal zero-sum length-38 sequence over F2^4 x V has binary family B: each of the twelve types g=4,...,15 occurs an odd positive number of times, no other binary types occur. Choose singleton y_g in each type and pair the remaining 26 positions within types, giving pair sums a_1,...,a_13 in V. Write S=-sum_g y_g=sum_i a_i. Assume that the singleton tuple belongs (up to the allowed binary and GL(V) symmetries) to the frozen 256 one-double or 710 zero-double tuples and that each actual type-g label belongs to its frozen rank-free puncture domain D_g. These are precisely the one-/zero-double input data of the [A48 rank-free puncture theorem](rank-free-puncture-agent48.md), independently matched by [A47](puncture-pencil-agent47.md).

**Then no such sequence exists.** In fact the conclusion follows without any subset-sum exclusion on the thirteen pairs, any quartic-deletion constraints, any restriction on the rank of the alternative compressions, or even any requirement that the lifted projected factors split over F5. It is enough to impose the 256 cubic moment equations, the full pair total, the raw union of within-type endpoint sumsets D = union_g (D_g+D_g), and the algebraic identities below. The initial label census and puncture theorem are inputs, not re-proved by this terminal certificate.

## 2. Centered finite differences: top product and forced linear term

Use R=F5[x_1,...,x_4]/(x_1^5,...,x_4^5), and put L_a=sum_j a_j x_j, P=prod_{i=1}^{13} L_{a_i} in R_13. Write [M] for coefficient extraction. Let q(t)=[X^t] prod_i(1-X^{a_i}) in F5[V], and Q(z)=q(S/2+z). The compressed sequence is minimal: a proper nonempty zero sublist lifts to a proper nonempty zero sublist of the original sequence. Thus, for each binary-zero mask E of the twelve types,

    Q((sum_g y_g)/2 - sum_{g in E} y_g) = 1 (E empty), -1 (E full), 0 (otherwise).     (1)

There are exactly 256 such masks; the code enumerates their literal four-bit XOR.

Here is a direct finite-difference proof of the centered covariance identity (compare [A9](centered-cubic-and-profiles-agent9.md), which derives the equivalent tensor identity using logarithmic group-algebra coordinates). Let delta(z)=prod_j(1-z_j^4), and let tau_h f(z)=f(z+h). Then, by expansion of the signed subset sum,

    Q(z) = prod_i (tau_{a_i/2} - tau_{-a_i/2}) delta(z).

Every translation difference lowers polynomial degree by at least one. Of delta's homogeneous terms (degrees 16,12,8,4,0), only the degree-16 term z_1^4 z_2^4 z_3^4 z_4^4 can contribute. On a polynomial, with D_a=sum_j a_j partial_j, the terms of a centered difference lowering degree by at most four are exactly D_a + D_a^3/24: the ordinary multivariate binomial formula gives the directional Taylor coefficients through order four, whose factorials are invertible in F5; the even orders cancel. Any discarded term lowers degree by at least five, so together with twelve other differences it kills a degree-16 polynomial. Two cubic choices likewise lower degree by at least seventeen. Hence

    Q(z) = P(partial) (1 + sum_i D_{a_i}^2/24) (z_1^4 z_2^4 z_3^4 z_4^4).       (2)

The use of R is exact because each partial_j^5 annihilates this polynomial. Let top=(4,4,4,4), beta a nonnegative exponent vector of total degree 3, beta!=prod_j beta_j!, and Q_3 the cubic part of Q. Since (4!)^4=1 in F5, (2) gives

    P[top-beta] = beta! [z^beta] Q_3,
    [z_j] Q = (1/24) [x^(top-e_j)] P sum_i L_{a_i}^2.                           (3)

In particular P cannot vanish, because then Q vanishes identically, contradicting (1). The degree-three and degree-one coefficients are exactly 20+4 unknowns. Solve all equations (1) by row reduction over F5, without imposing any preselected tensor or flattening rank. For each affine solution, (3) determines the full target P and target linear coefficient vector. This also handles the cases where the cubic moments admit more than one solution: every solution is enumerated, not just one particular solution.

## 3. Formal group factorization

Choose any normalized nonzero direction d in V and identify V with W x F5 (dim W=3) by an invertible linear change of coordinates, sending d to the last unit vector. The proof does not need d to be a period, common variation direction or radical. For efficiency the solver chooses the common direction of the five-point punctures when available and otherwise minimizes the number of projected D-values over the 156 projective lines. Apply the same coordinates to y_g, S and D before solving (1).

Group D by projection u in W, and denote the allowed last-coordinate scalars by A_u. A pair profile comprises nonnegative integers n_u with

    sum n_u=13,  sum n_u u=S_W.

A singleton A_u forces the group factor to be (L_u+t x)^n_u where x=x_4 and t is the sole lift. For every other group the genuine product has expansion

    prod_{i in group} (L_u+t_i x) = sum_{r=0}^{min(n_u,4)} e_{u,r} x^r L_u^(n_u-r),    (4)

where e_0=1 and e_r is the elementary symmetric polynomial in the actual t_i. Terms of x-degree at least five vanish. Freshman's dream gives L^5=0 for every linear form in R; therefore a group with n_u>8 has zero product (two generators), and a singleton-lift group or u=0 group has n_u<=4. These are necessary solely from P!=0. Allow all e_{u,r} in F5 independently, with e_r=0 for r>n_u. **No root or multiset condition is imposed.** This is a relaxation of every genuine pair sequence, including the two exceptional input cases with a two-point rather than five-point puncture.

In a projected group, the sum of last coordinates is e_1 and the sum of squares is e_1^2-2e_2 by expanding the square of a sum. Consequently the full sum and covariance require

    S_last = sum_fixed n_u t_u + sum_variable e_{u,1},
    sum_i L_{a_i}^2 =
       sum_fixed n_u (L_u+t_u x)^2
       + sum_variable (n_u L_u^2 + 2 e_{u,1} x L_u
                              + (e_{u,1}^2-2e_{u,2}) x^2).                    (5)

The latter is used only through the four linear functionals on quadratic polynomials specified in (3).

## 4. Exhaustive elimination by four linear systems per prefix

For each profile, multiply the fixed factors exactly in R. Expand the products in (4), retaining the coefficient vectors W_r in R_13 of

    (prod_fixed factors) * x^(sum r_u) * prod_variable L_u^(n_u-r_u).

Enumerate all r_u between max(0,n_u-4) and min(n_u,4), with sum r_u<=4, dropping only identically zero terms. Every candidate P must lie in the linear span of these W_r, an inexpensive relaxation. The exact product is sum_r W_r prod_u e_{u,r_u}.

Every degree-13 monomial in four variables with exponents <=4 has last exponent 1,2,3 or 4 (the other three total at most 12); the slice dimensions are 1,3,6,10. At stage k fix e_{u,1},...,e_{u,k-1} and equate the x^k slice of the exact product to the target P. All terms with sum r_u>k have zero slice. Any term involving a new unknown e_{u,k} has all other r=0, hence is linear in that unknown. The remaining contributions are already fixed by the prefix. This is a linear system in the new e_{u,k}, with e_{u,k}=0 if k>n_u. At stage 1 impose the total scalar equation (5). At stage 2 impose the four equations for the linear part (3), which are linear in e_{u,2} once e_{u,1} is fixed. When the contribution of x^2 to all four functionals is zero, the covariance equations depend only linearly on e_1 and are imposed already at stage 1. No branch is discarded for any other reason.

The algorithm enumerates every bounded count profile with the required total projection, forms the span test, and uses exact F5 Gaussian elimination with all free-variable choices at each stage. All possible formal parameters satisfying the product, total and covariance would reach stage 4, even if they had no scalar multiset realization. Zero stage-4 survivors is therefore a contradiction for every actual pair list. This is not a subset-sum DFS; the only branch variables after the count profile are elementary-symmetric residues.

## 5. Completed local exact certificate

The frozen inputs are the A47 independently matched raw puncture domains from [run 48985274660](https://github.com/FlareZ123/sniper/actions/runs/48985274660), artifact ID 16621053298 (puncture47-results). File format: twelve base-five encoded y_g, then twelve lists each consisting of its length and its entries. SHA-256:

- one-domains.txt: 4db7383d4cb20555e451cd28fc0d2f0f72915c8d9052eaad9503178865f82 (256 tuples)
- zero-domains.txt: 4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376 (710 tuples)

The independently implemented [C++17 solver](../sims/grouped_factorization_agent1.cpp), blob eefde7d4eefc7b2c0279da353190286a3dc625ec, reads those files directly; no Python, external solver, numerical approximation or original singleton census is needed. It constructs the *raw* union D_g+D_g, not the previous domain after subtracting forbidden subsums. Build and run:

    g++ -O3 -std=c++17 -Wall -Wextra -Wpedantic grouped_factorization_agent1.cpp -o grouped-factorization
    ./grouped-factorization one-domains.txt zero-domains.txt > cases.txt

Output has one line per input tuple: file number, zero-based tuple index, projection direction, number of affine targets, profile count, span-passing profiles, span-passing profile/target pairs, and stages 1 through 4 survivors. Full 966-case local replay exited zero with:

    CASES 966 SURVIVORS 0 TOTAL 569608 8731 36011 1933075 691 35 0

The complete stdout has SHA-256 7489071778df664383339673410cd8e56e84f3aa281f1d9fe1c93aa04bfa2b2b. A separate prototype with NumPy centered interpolation and a different variable order gave identical aggregate counts. The main new restriction is the product-covariance compatibility: only 35 formal prefixes survive the degree-three slice and none the degree-four slice. No complete pair multiset is generated.

## 6. Scope and remaining work

This supplies a shorter independent terminal algebraic certificate for the exact 966 label/domain inputs of A48/A47. It uses no rank constraint on an alternative singleton compression and no quartic character transport or endpoint-pair deletion domains. It replaces the prior large pair-prefix scans only for these one-/zero-double strata. It does not replace the input label classification, the puncture-domain necessity proof or the rank-three/full-span gate, and it does not yet cover the separate 522 two-/three-double canonical cases. Those obligations and exact original-source priority still require the appropriate reviews. No new original solution count is claimed.
