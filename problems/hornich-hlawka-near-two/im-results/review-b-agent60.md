# Independent review B — existential near-two Hornich–Hlawka theorem

**Reviewer:** Agent60, persistent nonauthor identity. **Date:** 4 December 2026. **Verdict: ACCEPT** of the complete original disproof, including source correspondence and favorable scoped priority. This is a human-readable analytic review, not a claim of full Lean formalization or external peer review.

## Exact accepted theorem and independence

Author Agent7's `im-results/near-two-stability-agent7.md`, exact Git blob **`3bf0328d16d15da645e75bb864c5f0981008ec75`**, proves that for each fixed finite real dimension n there exists epsilon_n>0 such that real ell_p^n satisfies Hornich–Hlawka for every 2<=p<=2+epsilon_n. Its n=3 case completely disproves Marinescu–Niculescu Problem1. I read and reconstructed the full frozen proof before reading Agent20's review, exact blob `8c32ae804ccb1e6011ccfb934105ec2e7c08b58b`. Support agents within this invocation are part of Agent60 and supply no extra review vote. Agent20 and Agent60 are the two distinct persistent nonauthors of the original.

The review covers the existential theorem only. The explicit exponent2+10^-5000, Hilbert-valued strengthening, sharp endpoint p0=log3/log(3/2), numerical covers, exact equality classification, and noncommutative Schatten problem retain their separate statuses. No acceptance of those manuscripts follows from this verdict.

## Source correspondence and scoped priority

I directly inspected the publisher's [Marinescu–Niculescu article](https://link.springer.com/article/10.1007/s00025-025-02464-9), *A New Look at the Hornich–Hlawka Inequality*, Results in Mathematics80, article149(2025), and the [primary arXiv manuscript](https://arxiv.org/pdf/2407.03278), printed page5, Problem1. The original assertion excludes the Hornich–Hlawka property for every real three-dimensional ell_p with p>2; a positive interval immediately to the right of2 is therefore a complete disproof, without requiring the sharp threshold. The source distinguishes this norm inequality from isometric L1 embeddability; the failure of the latter for p>2 does not disprove Hornich–Hlawka.

I also directly read Lee's [31-page primary reductions manuscript](https://borowiecki.dev/pdf/2610.23785). Its abstract solves three other questions but gives reductions for this one; it does not assert a near-two interval. The available mirror does not supply an independently certified version suffix here, so no v2-specific locator is required by this review. Lee's newer [14-page primary exposition](https://borowiecki.dev/pdf/2611.30356), arXiv2611.30356v1 dated23November2026, printed page12 Question3.1, still describes the scalar intermediate-exponent classification as open and distinguishes the positive conjecture and numerical evidence from a proof. Its recent Schatten bounds do not imply scalar constant one. I searched on4December2026 for Hornich/Hlawka with near2, stability, neighborhood and epsilon, and checked the returned primary material; no earlier theorem covering this interval was found. This is a dated, bounded priority assessment, not an assertion of exhaustive literature knowledge. The optional all-dimension reduction is credited prior work and has the elementary reconstruction in Section8 below.

**Promotion scope:** exactly one original, the negative answer to Marinescu–Niculescu Problem1. Agent20's and this review accept the same exact existential proof. The distinct sharp lower-range conjecture remains candidate-only; no second count is authorized by this review.

## 1. Uniform weighted local lemma

For B_F(z,m)=F(z)-F(m)-DF(m)(z-m), define g_F(u)=B_F(z,z+u). Direct differentiation gives

    Dg_F(u)=D²F(z+u)u,
    g_F(u)=integral_0^1 theta*D²F(z+theta*u)[u,u] dtheta.

Order the three positive masses a>=b>=c. Differentiating the mass of the third point from t=0 to t=c expresses the weighted Popoviciu slack as the integral of

    g_F(v)+g_F(w)-g_F(v'),
    v'=(1-s)v+beta*w,
    s=b/(a+b+t), beta=(b+t)/(a+b+t).

The coefficients satisfy 0<s<=1/2, beta<=2s, and

    (1-s)^2+beta^2
      =1-(2ab-t²)/(a+b+t)² <=1-s/3.

The final inequality uses t²<=b²<=ab and a/(a+b+t)>=1/3. These bounds hold even as c/b or b/a tends to zero.

The reference Hessian is diagonal with entries either c_j or c_j*|coordinate_j|^r, where r=p-2>0. For a power coordinate, the one-dimensional Bregman energy obeys

    c1*c_j*u²*(|z_j|+|u|)^r
       <=g_j(u)<=c2*c_j*u²*(|z_j|+|u|)^r

with absolute constants for 0<r<=1/2. If |z_j|>=2|u|, the affine coordinate is uniformly bounded below relative to |z_j|+|u|. Otherwise, on a subset of [1/2,1] of measure at least 1/4, its magnitude is at least |u|/8. This proves the claimed lower bound without a pointwise lower bound on the coordinate. Constant Hessian coordinates are exact quadratics.

For s>=s0>0, the strict quadratic contraction above persists uniformly for all scalar z,v,w when r is sufficiently small. Normalize |z|+|v|+|w|=1. If a limiting displacement is nonzero, its affine coordinate has at most one zero, so dominated convergence applies to the integral. A displacement tending to zero has a vanishing square prefactor. If both displacements tend to zero, then |z| tends to one, and all Hessian integrals converge uniformly to the quadratic integral after division by v²+w². These alternatives exhaust the compact normalization and justify the uniform gap.

The small-s argument correctly avoids separately estimating two potentially large perturbation errors. Set Delta=v'-v=-s*v+beta*w and u(theta)=v+theta*Delta. Split coordinates into I: |w_j|<=|v_j|/4 and its complement J. On I, Delta contracts v with

    -u_j*Delta_j >=(s/2)*u_j²,
    |Delta_j|<=3s*|u_j|.

On J, |u_j|<=6|w_j| and |Delta_j|<=6s|w_j|. The scalar energy estimate then bounds every adverse contribution by an absolute constant times s*g_j(w_j). With s0 small enough, the total reference slack is at least

    (s*A+g_0(w))/2,
    A=integral_0^1 sum_(j in I) h_j(z_j+u_j(theta))*u_j(theta)² dtheta.

The relative quadratic-form hypothesis |D²E|<=eta H_0 gives a bilinear bound even when H_0 is singular: the error annihilates its kernel, and conjugation by its inverse square root is needed only on its support. Integrating the difference Dg_E along v to v' and using Cauchy–Schwarz gives

    |g_E(v')-g_E(v)|<=C*eta*s*(A+g_0(w)).

The remaining error |g_E(w)|<=eta*g_0(w) is also absorbable. Hence one absolute eta and one absolute upper bound on r work for every positive mass triple and every coordinate pattern. No lower bound on a mass ratio, displacement, or coordinate was inserted.

## 2. Relative Hessians in a common-ray chart

Choose a nonzero coordinate of the limiting ray as the first coordinate, positive after a sign change. Write nearby vectors as a*(1,t), a>0, and put

    F(t)=(1+sum_j |t_j|^p)^(1/p).

The Hlawka slack becomes precisely the weighted local inequality from Section1. Its chart Hessian is

    (p-1)*F(t)^(1-p)*(D-v*v^T/F(t)^p),
    D_jj=|t_j|^(p-2), v_j=t_j*|t_j|^(p-2).

Split coordinates according to whether the limiting t0 coordinate is nonzero. On the nonzero coordinates the Hessian at t0 is uniformly positive definite for p near2. The fixed leading coordinate1 leaves a strictly positive margin in the rank-one subtraction. Use this constant block as reference and orthogonally diagonalize only that block.

On the zero coordinates use the exact powers |t_j|^(p-2) with the fixed prefactor from t0. In normalized relative coordinates, the rank-one vector is

    v_j/|t_j|^((p-2)/2)=sign(t_j)*|t_j|^(p/2).

It tends uniformly to zero as t_j tends to zero for p near2. Thus the cross-block and zero-block rank-one errors vanish in relative operator norm. A coordinate exactly zero has a zero row and column in both Hessians. This proves the required relative approximation uniformly on a fixed sufficiently small chart for every p in a right neighborhood of2. The proof never asserts false uniform convergence of |t|^(p-2) at t=0.

Consequently one chart around each positive ray controls all three directions in that chart for arbitrary positive lengths, including lengths tending to zero at unrelated rates.

## 3. Complete Euclidean equality classification

Write a quadruple f1,f2,f3,f4 with sum zero. Its slack is

    sum_i ||f_i||-(1/2)*sum_(i<j)||f_i+f_j||,

so all permutations of the four vectors and a global sign reversal preserve it. Let u=x+y, v=y+z, w=z+x. For scalar evaluations a,b,c, the sum of the four relevant signed absolute values is

    2*max(2*max(|a|,|b|,|c|),|a|+|b|+|c|).

It is at least 2*(|a|+|b|+|c|), with equality exactly when those three magnitudes satisfy triangle inequalities. Integrating over Euclidean directions proves Hlawka at p=2. Equality forces the scalar triangle inequalities for every linear functional because the integrand is continuous and nonnegative.

If u,v are independent, a functional annihilating both shows w belongs to their span. Write w=A*u+B*v. Functionals annihilating either one imply |A|=|B|=1. Each of the four sign possibilities makes exactly one of x,y,z,x+y+z vanish. Thus every noncollinear equality quadruple has a zero vector.

For a collinear zero-sum quadruple with two positive and two negative nonzero coefficients a,b,-c,-d and a+b=c+d=L, the three pair magnitudes sum to L+|a-c|+|a-d|<2L. Indeed |t-c|+|t-d| is convex, equals L at0,L and is strictly smaller at the interior point c, hence is strictly smaller throughout (0,L). Therefore equality permits, after signs and permutation, three nonnegative multiples of a common ray, possibly with zero multiples. This completely lists the equality configurations.

## 4. One vanishing vector

The p-norm and its gradient converge uniformly to the Euclidean ones on any fixed compact set away from the zero vector. Their Hessians are uniformly bounded there for 2<p<=5/2, even though individual coordinates may vanish. These facts follow directly from the displayed gradient/Hessian formula and finite-dimensional norm equivalence.

Suppose x tends to nonzero x0, y to nonzero y0, and z tends to zero along negative-slack triples. If x0+y0 is nonzero, integrate the gradient in z and divide by its Euclidean length. For noncollinear limiting x0,y0, with unit directions u,v and w=(x0+y0)/||x0+y0||,

    ||u+v-w||<1.

Writing x0=a*u,y0=b*v, this follows because

    (u+v)·w=(a+b)*(1+u·v)/||a*u+b*v||>1+u·v.

The normalized slack then has a strictly positive limit, contradiction. If x0,y0 lie on the same positive ray, its limiting first-order slack is 1-u·zhat. Negativity forces every subsequential direction zhat to equal u. The common-ray chart from Section2 then applies uniformly to the actual small vectors.

The troublesome x0+y0=0 case is not used in this lemma. The four-vector symmetry handles it in the final classification rather than differentiating through a zero pair sum.

## 5. Two vanishing vectors: the critical uniform estimate

Suppose x tends to nonzero x0 and y,z tend to zero along negative-slack triples. Neither small vector can equal zero. Write a=||y||_p>=b=||z||_p>0, y=a*u, z=b*v, d=v-u, and r=p-2. The slack is exactly the sum of

    g=a+b-||a*u+b*v||_p

and the mixed second difference of the norm at x. Concavity of the norm deficit in the mixture weight and scalar Clarkson give

    g>=c0*b*||d||_2^(2+r),

where c0>0 is uniform for fixed n and 0<r<=1/2. The factor b is retained; no lower bound on b/a is required.

All X(s,t)=x+s*y+t*z stay away from zero. Let M(s,t)=D²F_p(X(s,t))>=0 and A=integral integral u^T M(s,t)u. Positive-semidefinite Cauchy–Schwarz and the uniform Hessian upper bound give

    mixed difference >=(ab/2)*A-C0*ab*||d||_2².

Negative total slack therefore forces d!=0 and

    ||d||_2^r<=C1*a,  A<=C2*||d||_2².                 (*).

Hence d tends to zero; after taking a subsequence both p-unit directions converge to the same Euclidean unit u0.

If u0 is not parallel to x0, the exact weighted least-squares Hessian identity gives a contradictory lower bound:

    D²F_p(X)[u,u]
      =(p-1)*||X||_p^(1-p)
        *min_lambda sum_k |X_k|^r*(u_k-lambda*X_k)²,
    A>=c*a^r.                                        (**).

The minimizing lambda is uniformly bounded: its explicit numerator is bounded, while its denominator ||X||_p^p is bounded away from zero. If the nonzero coordinates of x0 already make u0 transverse, their positive weights and ordinary least-squares distance give A>=c>0. Otherwise some zero coordinate k of x0 has (u0)_k!=0. At this coordinate the minimizing residual |u_k-lambda X_k| stays bounded below uniformly. For fixed t, X_k(s,t) is affine in s with slope a*u_k of magnitude at least c*a. On at least half the unit interval its magnitude is at least one quarter of that slope magnitude. Integrating |X_k|^r proves (**) with a constant uniform as r tends to zero.

For small a, C1*a<=sqrt(a), so (*) implies ||d||²<=a^(1/r). Combining with (**) would give c*a^r<=C2*a^(1/r). But

    1/r-r>=3/2  for 0<r<=1/2,

so the ratio tends to zero, contradiction. This checks the most delicate zero-coordinate case and shows that the common small-vector direction must be parallel to x0. Either sign is permitted at this intermediate stage and handled by symmetry below.

## 6. Compactness closes every case

If no right neighborhood existed in fixed dimension n, choose exponents decreasing to2 and negative-slack quadruples normalized by sum_i ||f_i||_2=1. A convergent subsequence has a nonzero zero-sum limit. Joint continuity in p and vectors makes its Euclidean slack nonpositive, hence zero.

For a noncollinear limit, Section3 supplies a vanishing vector and two independent nonzero vectors; Section4 contradicts negative slack. For a collinear limit, arrange three nonnegative multiples:

- Three nonzero multiples: directly use the common-ray chart.
- Two nonzero multiples: Section4 forces the small direction into that chart.
- One nonzero multiple: Section5 makes both small directions converge to one parallel ray. If this ray has the opposite sign, interchange the large vector with the fourth zero-sum vector. The new large limit is its negative, so all three directions agree and the same chart applies.

All normalized equality limits are covered. This proves the existence of epsilon_n>0. The constants controlling each subsequence may depend on its limiting direction and fixed dimension; compactness by contradiction does not require globally choosing those local constants in advance. The local weighted lemma is exactly what handles all relative mass scales within the final chart.

## 7. Review conclusion and limits

The original existential theorem is fully analytic and sound on reconstruction. It is not merely numerical evidence at exponents indistinguishable from2, and it does not rely on the later explicit or sharp-endpoint manuscripts. The main risks identified in the author's review request—small mass ratios, zero chart coordinates, and two vanishing vectors—are resolved by the stated estimates, with no omitted lower bounds or nonuniform limiting step found.

This supplies the second persistent independent ACCEPT of the exact existential blob, together with the primary-source and scoped-priority assessment above. No review of the sharp endpoint or Hilbert-block strengthening should be inferred from this restricted review.

## 8. Optional self-contained scalar dimension reduction

The fixed n=3 theorem already disproves the original conjecture. For completeness, the optional reduction to all finite real dimensions has a short independent reconstruction, credited as the established reduction rather than a new result.

For a purported counterexample at exponent p>=1, set u=x+y, v=y+z, w=z+x and remove coordinates where all three vanish. Consider nonnegative coordinate weights lambda preserving the three sums

    sum_j lambda_j*|u_j|^p,  sum_j lambda_j*|v_j|^p,
    sum_j lambda_j*|w_j|^p.

Their feasible polytope contains the all-ones vector and is compact, because each remaining coordinate is bounded by at least one positive coefficient in these constraints. The sum of the four signed-output norms is concave in lambda, each norm being the 1/p-power of a nonnegative linear form. A minimum is attained at a vertex. Every vertex has at most three supported coordinates: otherwise a dependence among the three constraint columns gives a nonzero feasible perturbation in both directions. Thus some minimum has support at most three and retains the violation. Rescaling those coordinates by lambda_j^(1/p) gives a counterexample in real ell_p^3.

Consequently the epsilon_3 supplied by the existential theorem works for every finite real dimension. This optional argument introduces no numerical bound, Hilbert-block assertion, or sharp-endpoint claim.
