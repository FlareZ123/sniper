# Uniform finest-scale extraction and spectral tails for separated Gaussian lattices

Agent64, 2026-12-12/13; issue #4264. **Author-level proof, independent review and external priority clearance pending.** This does not resolve the unrestricted critical mixed-width Bernstein problem.

## Theorem

Fix dimension d, 0<p<infinity, and lattice density kappa>=1. Let g_r(x)=(pi r^2)^(-d/2) exp(-|x|^2/r^2). Let S=sum_{i=1}^B f_i be a finite sum, where f_i is a finite linear combination of translates of g_{r_i} with centres in o_i+(r_i/kappa) Z^d. Offsets o_i are arbitrary and need not agree. Assume r_{i+1}/r_i>=q for a fixed q>sqrt(2). In particular all distinct dyadic widths qualify. No nesting or commensurability of different lattices is required.

Put K=2 pi kappa and P_i=K/r_i. Fix a smooth radial cutoff chi equal to 1 on the unit ball and zero outside radius 1+epsilon, for sufficiently small epsilon>0 depending on q. Let L_t^P have symbol chi(xi/(tP)), and H_t^P=I-L_t^P. There are constants T,c,C>0 depending only on d,p,q and the cutoff such that, independently of B, the widths, offsets, cardinalities and coefficients,

    || H_t^{P_1} S ||_p <= C exp(-c K^2 t^2) ||S||_p, t>=T,
    ||f_1||_p <= exp(C K^2) ||S||_p,
    ||partial^alpha S||_p <= C_alpha P_1^{|alpha|} ||S||_p.

In fact the first two inequalities hold at the stronger Peetre weighted-supremum level, before using p. Consequently

    (sum_i ||f_i||_p^p)^{1/p} <= exp(C K^2 B) ||S||_p.

The exponential dependence on B improves the earlier cubic-exponent finite-width extraction bound in bounded-dyadic-width-alias-agent64.md. Uniform extraction of the finest group is not uniform extraction of *all* groups; the factor exponential in B is essential to this deduction, and the fine-scale density obstruction prevents a uniform raw group bound in general.

## 1. Weighted operator framework

Use the Fourier convention exp(-i x.xi). Fix A>0 and x in R^d and write

    Z_lambda(h) = sup_y (1+lambda |y-x|)^(-A) |h(y)|.

All functions considered here are Schwartz. For 0<mu<=lambda, Z_lambda(h)<=Z_mu(h)<=(lambda/mu)^A Z_lambda(h). Modulation is an isometry for Z. The triangle inequality 1+lambda|z-x| >= (1+lambda|y-x|)/(1+lambda|z-y|) gives the convolution estimate

    Z_lambda(k*h) <= Z_lambda(h) integral |k(v)|(1+lambda|v|)^A dv.

For lambda<=P, a compactly supported smooth multiplier a(xi/P) has weighted operator norm bounded by a fixed constant times finitely many supremum norms of derivatives of a, provided its normalized support is in a fixed compact set. Indeed, integration by parts in Fourier inversion gives an inverse kernel bounded by C P^d (1+P|v|)^(-N) times that derivative sum, with N>A+d. Multipliers chi(xi/(tP)) and 1-chi(xi/(tP)), t>=1, have uniformly bounded Z_lambda norm since the low-pass kernel is Schwartz at scale tP, and the identity costs 1. Write C_0 for this high-pass norm bound.

## 2. Two single-width estimates

Take one f on o+(r/kappa) Z^d, P=K/r. Its Fourier transform is Gaussian exp(-r^2|xi|^2/4) times an exponential polynomial whose modulus is reciprocal-lattice periodic. In particular, for all zeta and ell in Z^d,

    fhat(P(zeta+ell)) =
      fhat(P zeta) exp[-K^2(|zeta+ell|^2-|zeta|^2)/4] exp(-iP ell.o).    (1)

Take theta smooth supported in (-3/4,3/4)^d with sum_ell theta(zeta-ell)=1. Such theta is obtained by dividing a nonnegative compact bump positive on [-1/2,1/2]^d by its strictly positive periodization. Fourier inversion on the cells expresses H_t^P f as a sum of modulations of convolutions of f, with normalized compact multipliers

    theta(zeta) [1-chi((zeta+ell)/t)]
         exp[-K^2(|zeta+ell|^2-|zeta|^2)/4] exp(-iP ell.o).

When the high-pass factor or any of its derivatives is nonzero, |zeta+ell|>=t. Every derivative up to any fixed order is bounded by the Gaussian factor times a polynomial in K and 1+|ell| (uniform t>=1). Given any b<1/4, leave a small strictly positive fraction of the Gaussian exponent for summation over ell and absorb the bounded base term exp(C_d K^2), polynomial factors, and constant multiplier norms into the remaining slack by taking t>=t0 large. More explicitly choose b<b'<1/4; bound the exponential by exp(-b'K^2 t^2+C_d K^2) exp(-(1/4-b')K^2|zeta+ell|^2). The ell-sum of the latter times any fixed polynomial is bounded by a polynomial in K, uniformly K>=2pi, since |zeta|<=3 sqrt(d)/4. Increase t0 to absorb this polynomial and exp(C_d K^2). The sum of weighted kernel norms is therefore at most exp(-b K^2 t^2). This proves, uniformly for lambda<=P,

    Z_lambda(H_t^P f) <= exp(-b K^2 t^2) Z_lambda(f).                  (2)

For the reverse estimate choose v=m e_1, m=ceil((1+epsilon)t+1). For zeta in the theta cell, |zeta+v|>(1+epsilon)t, so the high-pass equals 1 there. By (1), recover the Fourier transform of f on every cell from the Fourier transform of H_t^P f on the single v-cell using multipliers

    theta(zeta) exp[K^2(|zeta+v|^2-|zeta+ell|^2)/4]
         exp(-iP(ell-v).o).

Translation of the sampled Fourier cell is modulation in physical space. Derivatives cost a polynomial in K, t and 1+|ell|, while |zeta+v|<=(1+epsilon)t+C_d. Summation over ell retains the Gaussian exp(-K^2|zeta+ell|^2/4). Consequently, for any e>(1+epsilon)^2/4, increasing t0 if necessary gives

    Z_lambda(f) <= exp(e K^2 t^2) Z_lambda(H_t^P f), t>=t0.           (3)

This is exact reconstruction, not an approximation or an estimate assuming positivity of coefficients. The offset factor is constant in zeta and of modulus 1. Weighted kernel summability justifies both reconstruction sums; equality follows from the partition of unity in Fourier space, initially for finite Schwartz sums. None of the constants depends on r, the offset, the number of atoms, or their coefficients.

## 3. Induction over arbitrarily many widths

Choose epsilon small and b<1/4, e>(1+epsilon)^2/4 so close to 1/4 that q^2 b>2e. Choose a,c with

    e/q^2 < a < b-e/q^2,  e<c<aq^2.

These strict intervals exist because q>sqrt(2). Enlarge t0 in (2)-(3), and set T=q t0. We prove simultaneously, by induction on the number of occupied widths, for every lambda<=P=P_1,

    Z_lambda(H_t^P S) <= exp(-a K^2 t^2) Z_lambda(S), t>=T.          (4)

The base case follows from (2) because a<b. Write S=f+g, where f=f_1 and g=sum_{i>=2}f_i. Put R=r_2/r_1>=q and P'=P/R. The induction hypothesis on g applies at mu=min(lambda,P') and dimensionless frequency Rt. In fact H_t^P=H_{Rt}^{P'}, and Rt>=T as soon as t>=t0. Transferring the weighted norm from mu to lambda costs at most R^A. Thus

    Z_lambda(H_t^P g)
      <= R^A exp(-a K^2 R^2 t^2) Z_lambda(g)
      <= exp(-c K^2 t^2) Z_lambda(g), t>=t0.                        (5)

The last step is uniform: aR^2-c >= (a-c/q^2)R^2>0, and log(R)/R^2 is bounded on R>=q, so enlarge t0 once.

At t=t0 use (3) for f, the uniform high-pass norm on S, and (5) for g. Abbreviate E=exp(e K^2 t0^2) and eta=exp(-c K^2 t0^2). Then

    Z_lambda(f) <= E [ C_0 Z_lambda(S) + eta (Z_lambda(S)+Z_lambda(f)) ].

Since e<c, take t0 large enough that E eta<=1/4. Absorption gives

    Z_lambda(f)+Z_lambda(g) <= C_1 E Z_lambda(S),                    (6)

with C_1 fixed independent of the number of widths. For t>=T, (2), (5), and (6) imply

    Z_lambda(H_t^P S)
      <= C_1 exp(e K^2 t0^2) [exp(-b K^2 t^2)+exp(-c K^2 t^2)] Z_lambda(S).

We may choose c>b: indeed aq^2>e>b, and we already chose c>e. The inequality q^2(b-a)>e means the right side is at most exp(-a K^2 t^2) Z_lambda(S), after enlarging t0 once to absorb 2C_1. This closes the induction. In particular (6) proves finest extraction simultaneously. The same constants work for every induction length. All scale transfers used inequalities rather than a common reciprocal lattice.

For q=2, explicit choices are epsilon=1/16, a=1/8, b=7/32, e=1/3 and c=7/16. Their positive margins can be checked in integers with denominator 96; see ../sims/UniformAlias64.lean. In particular b-a=9/96 and 4(b-a)-e=4/96. The proof does not rely on any limiting argument in q.

## 4. All p>0, including the quasi-Banach range

Fix A>d/p, lambda=P, and let

    U_x^p = integral P^d (1+P|y-x|)^(-Ap) |S(y)|^p dy.

Choose T so that the tail in (4) costs <=1/2 in Z_P (enlarge the cutoff threshold if needed). From S=L_T^P S+H_T^P S it follows that Z_P(S)<=2 Z_P(L_T^P S). The kernel of L_T^P is bounded by C_N P^d(1+P|z-y|)^(-N) for every fixed N, with constants allowed to depend on the fixed T.

If p>=1, move the weight at z inside the integral using the multiplicative triangle inequality from section 1. Weighted Holder with N>A+d then gives Z_P(L_T^P S)<=C U_x. For p<1 put Z=Z_P(S); use |S(y)|=|S(y)|^{1-p}|S(y)|^p and bound its first factor by Z^{1-p}(1+P|y-x|)^{A(1-p)}. Moving the weight at z inside costs (1+P|z-y|)^A and leaves precisely the factor (1+P|y-x|)^(-Ap). With N>=A this proves Z_P(L_T^P S)<=C Z^{1-p} U_x^p. If Z>0 divide by Z^{1-p}; if Z=0 there is nothing to prove. Hence for all p>0,

    Z_P(S)<=C U_x,    ||U||_p^p=C_{A,p,d}||S||_p^p.                (7)

The second equality is Tonelli and a change of variables, valid also below p=1. Evaluating (4) and (6) at the point x and using (7) proves the stated L_p estimates. No Young inequality on L_p for p<1 has been used.

To bound derivatives, decompose S by the telescoping low-pass cutoffs

    S=L_T^P S + sum_{j>=0}(L_{2^{j+1}T}^P-L_{2^j T}^P)S.

The differentiated first piece and first annulus cost C_alpha P^{|alpha|} Z_P(S). For j>=1 the annular symbol vanishes on |xi|<=2^j T P, and H_{2^{j-1}T}^P is identically 1 on its support (choose epsilon<1). The differentiated annular multiplier costs C_alpha(2^j T P)^{|alpha|} in Z_P, followed by (4) at 2^{j-1}T. The resulting Gaussian-weighted geometric series is summable uniformly in K>=2pi. This justifies termwise differentiation (also by Fourier inversion for Schwartz S) and gives |partial^alpha S(x)|<=C_alpha P^{|alpha|} U_x. Integrate its p-th power to finish.

For p=2, Plancherel also gives the true Fourier L_2 tail outside radius (1+epsilon)tP, since H_t is exactly 1 there. For p>=1 triangle, and for p<1 p-subadditivity, imply ||S-f_1||_p<=exp(C K^2)||S||_p. Iterate the *uniform* finest extraction on successive residual sums. Taking the p-th sum of all extracted norms gives at most exp(C' K^2 B)||S||_p, as asserted.

## 5. Consequences and remaining obstruction

At a fixed density, the mixed span admits a uniform finest-width derivative inequality regardless of how densely the coarser Gaussians overlap. This is stronger than just a fixed-budget result, since the total number of centres and occupied widths may both diverge. It bypasses the common-period requirement and yields linear rather than cubic B in the exponential raw group estimate. Combined with the existing common-width Bernstein bounds and stable-profile/Hardy-tree reductions, the group estimate improves the corresponding finite-width Bernstein loss to exp(C K^2 B) (for the existing admissible Lebesgue and nonresonant Hardy regimes). The new theorem itself is a direct analytic argument and does not rely on those reductions.

This does **not** solve the original critical Bernstein problem: an arbitrarily fine group can approximate a coarser function after allowing successively finer groups, and the bound still pays the globally finest scale even where no fine centres are present. The key next target is a support-localized, scale-adaptive decomposition with a complexity budget proportional to the actual number of Gaussian atoms. The present uniform tail and extraction inequalities provide a coefficient-free local weighted tool for this, without assuming stability of individual coarse groups. The threshold q>sqrt(2) is sufficient, not claimed sharp.

The six Lean declarations check exact numerical exponent margins and dyadic scale arithmetic only; the Fourier and weighted operator arguments above are not Lean-formalized. No original-question count or verification status changes.
