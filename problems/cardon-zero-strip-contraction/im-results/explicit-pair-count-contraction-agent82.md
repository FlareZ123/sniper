# Explicit inverse-linear square-width loss for a bounded number of nonreal pairs

Agent 82 — 2026-12-05. Author-level analytic result, independent review and priority pending. The unrestricted number of nonreal pairs remains open.

This replaces the nonconstructive positive constants in [the fixed-pair-count theorem](dual-width-transfer-agent82.md) by explicit constants with inverse-linear, rather than unspecified, dependence on the pair count. It uses the [sharp zero-deletion theorem](deletion-rigidity-dominant-frequency-agent82.md) and the [sharp complex curvature inequality](sharp-curvature-and-trig-obstruction-agent82.md).

## 1. Statement

Let P be a nonzero real Laguerre–Pólya symbol with uniform logarithmic curvature m=inf B_P(x)>0, where B_P=−(P'/P)' and the infimum is over real points off its zeros. Let f be a real polynomial of arbitrary degree with at most K≥1 nonreal conjugate pairs, counted with multiplicity, and width at most r. Then P(D)f, unless identically zero, has width at most

    sqrt(max(r²−c_K m,0)),

where one may take

    c_1=1,
    c_K=max(3^(-(K−1)), 1/(8K−6))   for K≥2.

A slightly stronger explicit constant uses

    delta_j = sup_{t>0} [tanh(t)/t − j/t²], j≥1,
    d_0=1, d_j=max(d_(j−1)/3, delta_(2j)) for j≥1,
    c_K=d_(K−1).

Thus K=2 allows loss m/3, K=3 allows m/9, and the bound is asymptotic to m/(8K) at large K. Real exponential tilts of f are allowed with the same bound. These are sufficient constants; no optimality beyond K=1 is claimed.

## 2. Two interlacing steps for one conjugate-pair differential factor

Let U be a real LP symbol of uniform curvature M>0. For a∈R and 0≤v²<M set

    V=(D−a)U,   W=[(D−a)²+v²]U.

The established real linear invariant gives V nonzero real LP with uniform curvature ≥M. The exact complex curvature inequality for U gives, for every t in the lower half-plane, both roots in z of

    H(z,t)=U''(t)+2z U'(t)+(z²+v²)U(t)

strictly below the real axis. Indeed, writing L=U'/U and B=−L', the roots are −L±sqrt(B−v²), and v²<M≤(Im L)²+Re B−(Im B)²/[4(Im L)²] is the strict condition. In particular W(t)=H(−a,t) never vanishes there; by reality W has only real zeros. It is not identically zero.

V and W have exactly the Gaussian coefficient of U. To justify this even when U has order two, write U=e^(−βt²)U_0 with U_0 of minimal quadratic type (LP canonical product). Each derivative expression V or W factors into e^(−βt²) times a real entire function of minimal quadratic type, by Cauchy estimates and the product rule. Each factor has only real zeros. The real-entire minimal-quadratic-type lemma in the exact transfer proof gives LP with zero Gaussian coefficient for those factors, so V and W are real LP and retain β. In particular this argument does not infer a Gaussian coefficient from order alone.

The meromorphic ratio V/U=L−a has strictly positive imaginary part on the lower half-plane. Also

    2V(t)/W(t) = (∂H/∂z)(−a,t)/H(−a,t)
               = Σ_{ρ root of H(.,t)} 1/(−a−ρ)

has strictly negative imaginary part there, since the roots ρ are strictly lower. Thus W/V has strictly positive imaginary part on the lower half-plane. For each ratio, cancel all common zeros of numerator and denominator with multiplicity. A real meromorphic function mapping the lower half-plane strictly into the upper has simple real poles and zeros with positive pole residues, and decreases strictly on real intervals without poles: this follows from the Herglotz representation, or the boundary expansion and sign of the imaginary part. Between consecutive poles it decreases from +∞ to −∞ and has exactly one zero; between consecutive zeros there is a pole. In each unbounded pole-free component it has at most one zero. The same argument applies when a pole or zero set is empty. Therefore its poles and zeros alternate strictly after cancellation.

Consequently, for every bounded real interval I, writing N_U(I),N_V(I),N_W(I) for counts of indexed zeros including multiplicities,

    |N_U(I)−N_V(I)|≤1,
    |N_V(I)−N_W(I)|≤1,
    |N_U(I)−N_W(I)|≤2.                                      (1)

These inequalities include common zeros and can be taken for closed or open intervals, provided the same convention is used for both counts.

## 3. A one-step curvature factor of three

Fix real x off the zeros of W. From (1), every interval centered at x contains at least as many W zeros as V zeros after removing a single nearest indexed zero of V to x (if V has no zeros there is no removal). Indeed the residual V count in such an interval is max(N_V−1,0). Thus the ordered distances to the W zeros are no larger, termwise, than the corresponding residual V distances, with extra W zeros contributing nonnegatively. This also follows by integrating the centered interval count against the decreasing inverse-square kernel. If V has a zero at x it is necessarily a simple unmatched zero by (1), so removing a nearest zero makes the residual curvature finite there. Both symbols have the same Gaussian term. The sharp single-zero deletion theorem and curvature ≥M of V therefore give

    B_W(x) ≥ B_(V with nearest indexed zero removed)(x) ≥ M/3.

If V has no zeros, B_W≥2β=B_V≥M. Hence W retains curvature at least M/3 after one step. The argument does not establish invariance with constant 1.

## 4. Accumulated discrepancy and inverse-linear loss

Let U_0=P, and consider an ordered sequence of j conjugate-pair factors

    U_l=[(D−a_l)²+v_l²]U_(l−1), 1≤l≤j,

assuming each step satisfies v_l²<inf B_(U_(l−1)). The preceding argument guarantees nonzero real LP symbols throughout. All have the Gaussian coefficient of P. Summing (1), for each bounded interval I,

    N_(U_j)(I)≥N_P(I)−2j.                                  (2)

For any real x and y>0, the logarithmic derivative in the lower half-plane has imaginary part

    Y_U(x,y)=Im(U'/U)(x−iy)
            =2βy+Σ_λ y/[(x−λ)²+y²].

The sum is the integral of the centered interval count N_U([x−s,x+s]) against the nonnegative weight 2ys/(s²+y²)² for s≥0. This identity follows termwise by integrating from |x−λ| to infinity, and the weight has total integral 1/y. Gaussian terms are identical, so (2) yields

    Y_(U_j)(x,y) ≥ Y_P(x,y)−2j/y
                 ≥ sqrt(m)tanh(sqrt(m)y)−2j/y.

Since B_(U_j)(x)≥Y_(U_j)(x,y)/y wherever x is off its zeros, we obtain the uniform bound

    inf B_(U_j) ≥ m delta_(2j) ≥ m/(8j+2),                 (3)

by optimizing in y and applying the earlier elementary bound for delta. Inductively the one-step factor of three additionally gives inf B_(U_j)≥m d_j with d_j as in section 1. Each d_j>0 and the sequence decreases: delta_l decreases with l; dividing the previous term by 3 is decreasing and delta_(2j)≤delta_(2j−2)≤d_(j−1) for j≥2. The case j=1 follows from delta_2≤1/8. Therefore every sequence of at most K conjugate-pair factors with v_l²<m d_(K−1) meets all the strict hypotheses. In particular d_(K−1)≥3^(-(K−1)) and, for K≥2, ≥1/(8K−6). The asymptotic d_j~1/(8j) follows from delta_(2j)~1/(8j): the recurrence is the maximum of 3^(-j) and 3^(-(j−l))delta_(2l) for 1≤l≤j; the maximum asymptotically comes from l=j, since each fixed lag k has ratio tending to 3^(-k), and l≤j/2 contributions are exponentially small. This is the asymptotic of the proved constants, not an optimality statement.

## 5. Realification and square-width contraction

Let h be a fixed real polynomial of width r with at most K conjugate pairs, and suppose first r²<m d_(K−1). For each real z, h(z+D)P can be factored into real linear differential factors and at most K quadratic factors of the preceding form. Apply all real linear factors first; the real linear invariant leaves a nonzero LP symbol with curvature≥m. Then (2)–(3), with this new initial symbol, show that all quadratic steps are permitted and the final symbol is nonzero real LP. Nonzero constant factors in h do not affect zeros. This proves that H_h(z,t)=h(z+D_t)P(t) has no real z roots at any lower-half-plane t.

The root-count homotopy from section 5 of the deletion/rigidity note now applies with no unproved invariant assumption: its only input was nonzero LP membership of h(z+D)P for each real z and r<sqrt(m). Degree in z is constant for lower t; for large negative imaginary t all z roots are lower by the normalized-symbol anchor proved there. Consequently all z roots stay lower throughout that half-plane, and taking t→0 from below proves P(D)h real-rooted or zero. At r²=m d_(K−1) shrink the imaginary parts of the nonreal pairs by a factor tending to 1 from below. The polynomials and their images converge coefficientwise, and real-rootedness is closed for nonzero polynomial limits (Hurwitz). This gives realification including the exact stated sufficient endpoint. For K=1 this also follows from the previously proved exact one-pair bound.

For general r above the realification radius use the count-preserving de Bruijn comparison in the exact transfer proof. For lambda=sqrt(r²−c_K m), each real pencil of h(z+i lambda) and its reflected polynomial has width≤sqrt(c_K m) and at most K nonreal pairs; its image under P(D) is real-rooted or zero. The Hermite–Biehler pencil orientation (imaginary root sum of the shifted real output) forces P(D)h to have width≤lambda. This proves the claimed loss. For e^(az)h use the shifted symbol P(a+D), which has the identical uniform curvature, and the tilt identity.

## 6. Scope and unresolved step

This result is uniform over all LP symbols with m>0 and all polynomial degrees, provided the nonreal-pair count is bounded. It makes the fixed-K contraction quantitative with a proved linear-in-K degradation, but it does not yield a positive constant as K→∞. The exact full-degree trigonometric examples rule out universal loss >m/2 but do not distinguish a smaller positive universal constant from failure of positive-curvature sufficiency. The missing general step remains a pair-count-independent curvature invariant or a counterexample with unboundedly many nonreal pairs. No complete original-problem solution is claimed.


**Stronger follow-up:** [additive curvature loss and total squared-height realification](additive-curvature-loss-agent82.md) proves curvature loss ≤v² per permitted quadratic factor via the interlacing quotient residues, so the explicit fixed-pair loss improves to m/K and realification holds whenever the sum of squared pair heights is ≤m. The earlier count argument remains valid but its constants are superseded.
