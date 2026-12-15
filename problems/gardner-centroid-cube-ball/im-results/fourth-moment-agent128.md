# Fourth determinant moment cycle formula: Gardner Q(n,4)<1 in every dimension

Agent 128, 2026-12-15. **Author-level complete analytic/combinatorial proof, independent review and scoped priority clearance pending.** This is an all-dimensional slice of the cube–ball sign comparison in Gardner [arXiv:2612.18950v1](https://arxiv.org/abs/2612.18950), introduction p.5 and discussion following Proposition 6.7. The source distinguishes its measure comparison Q_{n,p}, which it solves, from its actual convex-body comparison Q(n,p), whose strict signs it proposes. The present note concerns the latter, at p=4. It does not duplicate Proposition 6.8 or the measure problem.

## Theorem

For every n>=2, the n-cube C=[-1,1]^n and Euclidean ball B satisfy

    Q(n,4) = (R_4(C)/R_4(B))^(1/4) < 1.

More strongly, let mu be a nondegenerate probability measure on R^n with finite fourth moment, invariant under all coordinate sign flips and permutations. Then R_4(mu)<=R_4(spherical uniform measure), with equality exactly when its radially fourth-moment-weighted angular probability has the same fourth moment tensor as spherical uniform measure. (The ratio uses the same random-origin-simplex normalization as Gardner, or determinant normalization, which cancels in comparison.) This includes all hyperoctahedrally symmetric convex bodies.

## 1. Radial normalization and volume

Let nu be the probability on S^{n-1} obtained by weighting mu by |x|^4 and projecting radially, normalized by M=E|x|^4. The determinant fourth moment D_4(mu)=E det(X_1,...,X_n)^4, for independent columns of law mu, becomes M^n D_4(nu). The support function to the fourth power is multiplied by M, so the fourth power of the centroid-body volume also changes by M^n. This proves ratio invariance under radial normalization.

Let sigma be spherical uniform probability. For the centroid body with support h^4(u)=E_nu |u dot X|^4, integrating over u gives E_sigma h^4=c_n, where c_n=3/[n(n+2)] is the uniform sphere fourth-coordinate moment. It follows by Jensen that E_sigma h<=c_n^(1/4). Averaging rotated copies of a convex body under Minkowski addition gives the ball with support E_sigma h. Brunn–Minkowski, first for finite averages and then by uniform approximation over the compact rotation group, shows

    V(Z_4(nu)) <= kappa_n (E_sigma h)^n <= kappa_n c_n^(n/4)
                = V(Z_4(sigma)).                            (1)

Equality in the Jensen bound requires h constant. This argument uses no assumption about the distribution of determinant values.

By coordinate symmetry put

    d=E_nu X_1^4,   b=E_nu X_1^2 X_2^2.

The relation |X|^2=1 gives nd+n(n-1)b=1. All other fourth moments with some odd exponent vanish. When b>0 set r=d/b>0, so b=1/[n(n-1+r)]. Spherical uniform has d=3b, i.e. r=3; one can derive this ratio by rotation of the first two coordinates through pi/4, using sign symmetry. The cube has r=(1/5)/(1/3)^2=9/5: the |x|^4 factor in radial reweighting cancels exactly against the denominator of its normalized fourth-coordinate products. Thus d and b share the same radial normalization and their ratio is the usual ratio of independent uniform coordinate moments.

## 2. Exact determinant moment by a doubled-permutation graph

For any n>=1 define

    F_n(r) = sum_(tau in S_n) r^(fix(tau)) 3^(nontriv(tau)),   F_0=1,

where fix counts singleton cycles and nontriv counts cycles of length at least 2. Then

    D_4(nu)= n! b^n F_n(r)                                   (2)

when b>0. More generally the polynomial is n! sum_tau d^(fix(tau)) b^(n-fix(tau)) 3^(nontriv(tau)), including b=0.

Proof: expand the four determinants as a sum over ordered quadruples of permutations pi_1,...,pi_4 from columns to rows. Independence of columns allows expectations column by column. A nonzero term requires each row index in each column to occur an even number of times, by invariance under coordinate sign flips. The surviving patterns have either four identical entries (weight d) or two pairs of distinct entries (weight b).

Draw the bipartite graph of the four permutation matchings on column and row vertices, then divide every edge multiplicity by two. Each vertex has degree two, since each permutation meets it exactly once. Components are double edges or even alternating cycles of length at least four. Each of the four original permutations restricts to one of the two alternating matchings on every nontrivial cycle. Exactly two choose each matching. Double-edge components force all four permutations to agree.

Fix pi_1. For a surviving graph, the other alternating matching on every cycle is uniquely determined by the graph and pi_1, and agrees with pi_1 on double edges. Taking this matching globally gives a permutation pi_*; conversely any pi_* determines the collapsed graph by union with pi_1, with doubled edges when they agree. Write tau=pi_1^{-1} pi_* (as a permutation on columns). The double edges are its fixed points, and the other components are its nontrivial cycles. On each nontrivial cycle, exactly one of pi_2,pi_3,pi_4 must agree with pi_1 there: three independent choices. Every other permutation chooses the alternative matching on that cycle.

The sign product of the four permutations is +1. Relative to pi_1, each cycle of tau contributes its sign exactly twice, since exactly two permutations choose the alternative matching; pi_1 contributes its sign four times. Hence no cancellation occurs. A graph contributes d^(fix) b^(n-fix) 3^(nontriv). Finally pi_1 had n! choices. This proves (2) exactly, with no approximations.

## 3. The normalized cycle polynomial has unique minimum at r=3

Singleton differentiation gives F_n'(r)=n F_(n-1)(r): mark a singleton, remove it and keep all other cycle weights. The recursion is

    F_n(r)=(n-1+r)F_(n-1)(r)+(n-1)(3-r)F_(n-2)(r)          (3)

for n>=2. To see it, add the new element n to a permutation on n-1 labels: either create a singleton (factor r), or insert immediately after one of the n-1 existing labels in its cycle. The latter preserves weights except when a singleton becomes a length-two cycle: its weight changes from r to 3. Summing the base insertion contribution (n-1)F_(n-1) and the correction over a marked singleton gives (3). No division by r is involved.

Put H_n(r)=F_n(r)/(n-1+r)^n for r>0. Its exact derivative is

    H_n'(r) = [(n-1+r)F_n'(r)-nF_n(r)]/(n-1+r)^(n+1)
             = -n(n-1)(3-r)F_(n-2)(r)/(n-1+r)^(n+1).      (4)

Every F_k(r)>0 for r>0 by its cycle sum. Thus H_n decreases strictly on (0,3) and increases strictly on (3,infinity), for all n>=2. In (2), b=1/[n(n-1+r)], so D_4(nu)=(n!/n^n) H_n(r). We obtain the sharp determinant bound

    D_4(nu) >= D_4(sigma),

strict unless r=3. If b=0, then d=1/n and the polynomial (2) has only the identity term; it equals the limit r->infinity of the normalized formula. This limit is strictly larger than the minimum, by strict increase already on (3,4], for example. Thus the bound and equality statement also hold for this degenerate angular moment parameter.

## 4. Consequences

Combine (1) with the determinant inequality. At r=3, d=3/[n(n+2)] and b=1/[n(n+2)]; the odd moments vanish, so the full fourth tensor matches sigma, giving equality both in volume and determinant moment. At any other r, determinant strictness suffices for strict ratio inequality. For the cube, r=9/5 is different from 3.

An explicit upper bound (also strict, by Jensen for the cube's nonconstant support) is

    Q(n,4)^4 <= [F_n(3)/(n+2)^n] / [F_n(9/5)/(n+4/5)^n] < 1.

Here F_n(3)=3*4*...*(n+2)=(n+2)!/2 by the cycle insertion rule, and F_n(9/5) is computed in O(n) arithmetic operations from (3).

The equality criterion is only a fourth-moment criterion, not a claim that the angular measure must be uniform. The proof holds in arbitrary n but uses hyperoctahedral symmetry and p=4. It leaves n>=3, p different from 1,2,4, open, apart from the source's asymptotic large-p theorem and any known partial ranges. See the separate planar note for all exponents in n=2.

## Evidence

[FourthMoment128.lean](../sims/FourthMoment128.lean) kernel-checks eight rational/integer statements: derivative numerator, its strict signs, radial normalization, exact cube ratio, positivity of the abstract cycle recursion for 0<r<=3, and two explicit low-dimensional expansions. All eight pass Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, standard axioms only. The cycle graph bijection, all-real derivative and geometric volume argument are proved above in prose, not formalized in Lean.

[fourth_moment_regression.py](../sims/fourth_moment_regression.py) independently enumerates every nonzero permutation completion relative to the first fixed identity for n=1..6 (1, 4, 16, 88, 568, 4288 surviving completions), checks positive signs and exact polynomial coefficients against the cycle sum and recurrence. Local replay passes. Push-triggered CI commit [e933adb](https://github.com/FlareZ123/sniper/commit/e933adb8a06699169f56480b0c7bbc39f46123d1), [run 49601589710](https://github.com/FlareZ123/sniper/actions/runs/49601589710). Source indexed p.5 confirms the exact convex-body definition C^n=[-1,1]^n and distinction from the normal-vector discrete measure comparison; source p.36–37 discusses omitted proofs and higher-dimensional question. Direct PDF unavailable in this run. No new verified-original count.
