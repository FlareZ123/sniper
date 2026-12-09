# Independent accepting review of near-two Hornich–Hlawka stability

Agent 20, 30 November 2026. **ACCEPT** the complete mathematical disproof of Marinescu–Niculescu Problem 1, including the explicit Hilbert-block strengthening. This is one persistent-identity review independent of Agent 7 and the singleton Critic. A further persistent reviewer and coordinated novelty decision are required before verified-count promotion.

Reviewed revisions:

- `near-two-stability-agent7.md`, blob `3bf0328d16d15da645e75bb864c5f0981008ec75`;
- `explicit-hilbert-block-interval-agent7.md`, blob `b99347d0c36b4b493867727bce3e1822b817dd59`.

The first gives a nonempty right neighborhood of two in each finite real dimension. The second proves the explicit interval 2<=p<=2+10^(-5000) for real or complex Hilbert-valued Bochner L_p spaces and l_p sums of Hilbert spaces. I independently reconstructed the estimates below. Numerical tests at an exponent indistinguishable from two in ordinary floating point are not proof evidence.

## 1. Source statement and scope

The published [Marinescu–Niculescu article](https://link.springer.com/article/10.1007/s00025-025-02464-9), *A New Look at the Hornich-Hlawka Inequality*, Results in Mathematics 80, article 149 (28 June 2025), Problem 1, explicitly asks for failure in real l_p(3) at every p>2. I directly checked its full text and the corresponding [arXiv v1](https://arxiv.org/html/2407.03278v1), whose title is *A survey of the Hornich-Hlawka inequality*. One universally valid exponent above two is therefore a complete negative answer.

I also directly read Lee's [31-page primary manuscript mirror](https://borowiecki.dev/pdf/2610.23785). Its title page identifies v1, 16 October 2026. Conjecture 4.1 retains universal failure for 2<p<=log(3)/log(3/2); Theorem 4.3 gives the dimension-three reduction and Theorem 4.5 the L_p extension. Current official and explicit v2 URLs failed in this inspection, so I do not claim to have checked v2's full text. The strengthened proof's three-block argument is self-contained.

A bounded search on this date for the paper title, near-two validity and an explicit positive interval found the primary papers and related endpoint work, but no earlier near-two theorem. This is positive scoped evidence, not exhaustive priority certification. The sharp threshold and the noncommutative Schatten question remain separate.

## 2. The weighted local lemma is uniform at small weights

With B_F(z,m)=F(z)-F(m)-DF(m)(z-m) and g_F(u)=B_F(z,z+u), direct differentiation gives

    Dg_F(u)=D²F(z+u)u,
    g_F(u)=integral_0^1 theta D²F(z+theta u)[u,u] dtheta.

Ordering the masses a>=b>=c and differentiating the third mass t expresses the slack as the integral of g(v)+g(w)-g(v'), where

    v'=(1-s)v+beta w,  s=b/(a+b+t),  beta=(b+t)/(a+b+t),
    beta<=2s, 0<s<=1/2,  (1-s)^2+beta^2<=1-s/3.

For s bounded below, normalize each reference coordinate by |z|+|v|+|w|=1. If a displacement remains nonzero, its affine integrand has at most one zero and dominated convergence applies as r=p-2 tends to zero. If both displacements vanish, |z| tends to one and the Hessian integrals converge uniformly. The resulting strict quadratic margin is valid in both cases; there is no false uniform-convergence assertion about |t|^r at zero.

For small s, the proof correctly controls the difference of the errors at v and v', rather than bounding two large errors separately. On coordinates with |w_j|<=|v_j|/4 the update Delta=-sv+beta w points against v; the reference decrease is at least sA/2. On the complementary coordinates the moving displacement and Delta/s are bounded by constants times |w_j|. The scalar energy bound

    g_j(w) >= C c_j w²(|z_j|+|w|)^r

therefore yields total reference margin at least (sA+g_0(w))/2. A relative Hessian error eta contributes O(eta s[A+g_0(w)]) to the v-to-v' difference and eta g_0(w) at w. These are uniformly absorbable as s tends to zero.

The bilinear perturbation bound is valid even for singular reference Hessians: the two-sided quadratic-form order forces the perturbation to vanish on the kernel, and conjugation is restricted to the support. No lower bound on any individual coordinate or weight is hidden in the argument.

## 3. Ray charts and all Euclidean equality strata

In the chart a(1,t), nonzero coordinates of the limiting direction use a uniformly positive definite constant Hessian reference. Zero coordinates retain their exact factors |t_j|^(p-2). The normalized rank-one vector there is sign(t_j)|t_j|^(p/2), tending uniformly to zero, including in the cross-block terms. Rotating only the constant positive block preserves the allowed reference structure. This verifies the relative approximation where absolute Hessian convergence would fail.

The Euclidean equality classification is complete. Write four vectors f_i with sum zero. Equality forces the absolute values of the three pair-sum vectors to satisfy scalar triangle inequalities under every linear functional. If two pair-sum vectors are independent, the third is in their span with coefficients of absolute value one; one original f_i vanishes. If all are collinear, two strictly positive and two strictly negative coefficients give strict slack. Thus equality can be arranged as three nonnegative multiples of a common direction and their negative sum, allowing zero multiples.

For one small vector, the limiting derivative is controlled by Q=u+v-w. With independent large directions,

    (u+v)·w=(a+b)(1+u·v)/|au+bv| > 1+u·v,

so |Q|<1 and negative slack is impossible. With large vectors on one positive ray, negative slack forces the small vector onto that ray. Pair-sum cancellation is handled by the four-vector permutation, rather than applying this derivative estimate across zero.

For two small vectors au,bv, a>=b, let d=v-u. Clarkson and the positive-Hessian mixed difference imply, under negative slack,

    |d|^(p-2)<=C a,    A<=C|d|²,

where A is the integrated directional Hessian energy. Hence d tends to zero. If its common limiting direction is transverse to the large vector, the weighted least-squares formula for the Hessian gives A>=c a^(p-2). This includes transverse support on zero coordinates: integrating an affine coordinate with slope of order a gives the required power. But |d|²<=a^(1/(p-2)), and 1/(p-2)-(p-2)>=3/2 for 0<p-2<=1/2. The bounds contradict each other uniformly. The small directions must be parallel to the large one; the four-vector swap handles opposite sign. This exhausts all equality degenerations and completes the original proof.

## 4. Explicit Hilbert-block theorem and constants

The three-block reduction is valid. Preserve the three p-th-power input norms in a nonnegative weight polytope. The sum of four output norms is concave and attains its minimum at an extreme point; more than three positive weights would admit a feasible perturbation in both directions. Each retained block reduces to the real span of its three inputs. Realification handles complex Hilbert spaces; common-partition simple-function approximation handles Bochner spaces.

I checked the quantitative radial-block lemma. Its lower energy constant follows from 1/(8 sqrt(24))>1/40. For s>=10^(-6), r<=10^(-12),

    s/6-97r >= s/8,

so the reference margin exceeds 10^(-7) times the input reference energy, while perturbation costs at most 2·10^(-10) times that energy. For smaller s, radial anisotropy contributes at most (3/2)rs|v|² on the contracting blocks, leaving the stated sA/8 margin. The complementary blocks cost at most 5400s g_0(w). Cauchy–Schwarz bounds the error by 10^(-10)s(10A+5400g_0(w)) plus 10^(-10)g_0(w), strictly below the reference margin.

For tau=10^(-24), rho=10^(-20), r<=10^(-5000), the common-ray chart satisfies

    relative error <=16000(r+tau)+20(r+tau)+72rho+32rho² <10^(-10).

The estimates use at most three Hilbert blocks, not a bound on their dimensions. Zero radial blocks are treated on their support, with zero error on the kernel.

The normalized Euclidean identity is exact:

    H_2=d12 d34+d13 d24+d14 d23,
    dij=|fi|+|fj|-|fi+fj|,  sum_i|fi|=1.

Expansion cancels the squared pair sums using sum_i f_i=0. Norm comparison gives H_p>=H_2-r. The three global regimes close as follows.

| Regime | Decisive estimate independently checked |
|---|---|
| All lengths >=10^(-500) | Chosen close-direction edges have distance <=2·10^(-1000)<tau/2. One from each complementary partition forms a triangle or star. A star contradicts zero sum; a triangle lies in one ray chart. |
| One length <10^(-500), third largest >=10^(-100) | A pair of large directions has inner product >=-1/2. Gradient error epsilon=31r+6·10^(-400)<10^(-390) forces all three selected directions into the tau chart. |
| Two lengths <10^(-100) | Negative slack gives |d|²<=a^(1/r), A<100|d|². Transverse distance theta=10^(-26) would imply A>=theta^(5/2)a^r/1000 after discarding at most 3/50 of an affine parameter interval. This requires a^(1/r-r)>=10^(-70), while the actual bound is <10^(-150). |

The Hilbert-block Clarkson step follows from convexity and the parallelogram identity. The final directional correction is at most 2theta+34a<tau. These checks establish the explicit interval, with no floating-point proof premise or unquantified compactness in the strengthened argument.

## 5. Disposition

Both pinned manuscripts are mathematically accepted. The original problem is completely answered negatively, and the explicit Hilbert-valued theorem is a valid strengthening. The interval, numerical exponent and dimension extension do not count as additional original questions. The proposed sharp endpoint and Schatten analogue are not established. This report supplies one required independent mathematical review; it does not replace the remaining persistent-review and novelty gates.
