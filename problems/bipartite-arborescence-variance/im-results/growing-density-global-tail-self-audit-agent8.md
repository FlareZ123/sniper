# Author self-audit: growing-column density and the global subexponential theorem

## Verdict and exact versions

**The growing-column comparison and global Cp theorem pass this adversarial mathematical reconstruction. No mathematical correction is required at the audited versions.** This is an author self-audit within the parent's existing Agent 8 invocation. It does not create an outside reviewer, a separate persistent identity, an original-result count, or a status promotion. No remote writes were made.

| File | Audited Git blob |
|---|---|
| `agent8_audit/growing_column_density_spectral_agent8.md` | `e3ed505eac0b0211a775441b50af202f35c1e8c5` |
| `agent8_audit/global_subexponential_agent8.md` | `df6ef96288cf0d2811e6a2780bbd35bcb6a2126a` |

The earlier matching Hanson–Wright, planted-block, and moderate-tail arguments were reconstructed separately in `tail_hw_moderate_author_self_audit.md`. This review does not treat the other author's verdict as evidence.

## 1. Growing-band smoothing is genuinely uniform in the exposed size

Use the draft's transposed convention: W_N(c) counts N-by-r zero-one matrices with each row sum r/2 and column totals c. For a feasible smoother vector with two entries a>=b and d=a−b, conditioning on all other columns leaves q rows needing exactly one of the two remaining entries. The counts for the two columns are binomial, so

    W_N(c+e_i−e_j)/W_N(c)
      =E[(q−d)/(q+d+2)]
      =1−2(d+1)E[1/(q+d+2)].

There is no support error in this identity: any conditional completion of the more unequal vector is also feasible for the smoother vector. The more unequal count may initially be zero; the ratio formula remains valid and will establish its positivity.

For fixed positive sets of sizes a,b, the weight of the remaining columns depends only on their intersection t. Increasing t by one changes two remaining-row requirements from h,h to h−1,h+1. Ordinary binomial smoothing shows that this weight is nonincreasing in t. Thus t is a nonincreasing tilt of the independent-subset hypergeometric law, and q=a+b−2t stochastically dominates the comparison law.

For H_0=a−t, the exact hypergeometric calculation is

    E_0[1/(q_0+d+2)]
      =[binom(N+1,a+1)−binom(b,a+1)]
          /[2(N−b+1)binom(N,a)]
      <=(N+1)/[2(N−b+1)(a+1)].

If the band satisfies p<=N/64 and N>=64, then a,N−b>=N/4. The last expression is at most 8/N, including its finite-N correction. Also d+1<=p+1<=N/32, so the loss in the ratio is at most 16(d+1)/N<=1/2. Hence its logarithm is at least −32(d+1)/N.

The energy H(c)=sum_i(c_i−N/2)^2 increases by exactly 2(d+1) in this reverse smoothing step. Any integer vector in the band with total Nr/2 has a deterministic smoothing path to the center, staying inside the band. Reverse that path from the feasible center. At each step the ratio is at least one half, so feasibility propagates; there is no circular assumption that the target vector already has positive completion count. Telescoping gives

    exp(−16H(c)/N)<=W_N(c)/W_N(center)<=1.

Every constant here is explicit and independent of p. No fixed-p histogram abundance or asymptotic remainder is used.

## 2. Density normalization and positive moment comparison

For even p exposed balanced columns, N=s−p and each residual total differs from N/2 by at most p/2. Under the product law of exposed columns, EH=rp/4 exactly; no independence between different rows is needed. The joint density is

    rho_p=W_N(c)/E_0 W_N(c).

Jensen has the required direction because exp(−x) is convex:

    E_0 W_N(c)>=W_N(center)exp(−4rp/N).

Together with the pointwise upper bound W_N(c)<=W_N(center), this proves rho_p<=exp(4rp/(s−p)) for p proportional to s in the specified range.

For fixed x, keep Z_j=(x dot y_j)^2 as a nonnegative random variable. Expand only (sum_j Z_j)^k; do not expand Z_j into signed entry monomials. Each resulting monomial is a nonnegative function of at most k distinct columns, so the density comparison applies termwise. An odd number of distinct columns can be padded to even using an unused column, since k+1<=s/128<s. The common density factor has kth root bounded by exp(Cr/s), hence by a universal constant when r<=s.

Under independent balanced columns the matching linear mgf gives E exp(t x dot y)<=exp(t²) for unit x. Thus the product-law kth norm of sum_j Z_j is at most C(s+k). A 1/4-net and k=max(ceil(p),ceil(r/1024)) then work simultaneously: for real 2<=p<=s/512, necessarily s>=1024, k+1<=s/128, and r/k<=1024. The large constant 9^1024 is universal rather than dimension dependent. This proves the claimed finite-range operator moment bound, independently of the centered covariance theorem below.

## 3. The adaptive extremal direction is legitimate in the sampling transfer

Write M=BB^t/s, Sigma=mu P with mu=r/(r−1), and V=||M−Sigma||op. Both matrices annihilate the all-ones vector, and Sigma is scalar on its orthogonal complement. Conditional on the entire B, choose any unit extremal direction x in that complement. Then

    lambda=x^tMx>=0, |lambda−mu|=V,
    Z_j=(x dot y_j)^2 in [0,r],
    s^(-1)sum_j Z_j=lambda.

For a uniformly random m-subset J, the finite-population variance formula is exactly

    Var_J(mean_(j in J) Z_j)
      =(s−m)/(m(s−1)) * s^(-1)sum_j(Z_j−lambda)^2
      <=r lambda/m<=r(mu+V)/m.

The direction may depend on all of B because this is a conditional calculation over the independently selected J. If V>=t>=16(sqrt(r/m)+r/m), Chebyshev at distance V/2 gives failure probability at most

    4(r/m)(mu+V)/V² <=mu/64+1/4<1/2.

On success the subset covariance norm deviates from Sigma by at least V/2, and therefore by at least t/2. This also handles a negative extremal eigenvalue; lambda remains nonnegative. At lambda=0 the sampling variance is zero, so that boundary is especially harmless.

After this conditional step, the event is simply

    ||M_J−Sigma||op>=t/2.

It depends only on the sampled columns and the deterministic Sigma. The adaptive x has disappeared. Consequently it is valid to average over B, identify the subset law by column exchangeability, and apply the pointwise density comparison. There is no application of an independent-direction mgf to a direction selected from the full random matrix.

## 4. Product covariance concentration and the full tail

For independent balanced columns, the matching linear mgf gives a universal exponential moment for Z=(x dot y)^2. Its centered moments obey C^k k! bounds, so Taylor expansion of the centered mgf starts at degree two and gives E exp(theta(Z−EZ))<=exp(C theta²) for a universal interval around zero. Chernoff and a 1/4-net therefore give

    Pr_0(||M_0−Sigma||op>t)
      <=2exp(Cr−cm min(t²,t)).

The absolute quadratic form controls both extreme eigenvalues. All constants are uniform in dimension and moment order.

Take m=2 floor(s/256) for s>=512. Then s/256<=m<=s/128, so the density cost is at most exp(4r/127), and the previous sampling threshold is at most C(sqrt(r/s)+r/s). Combining the bounds gives

    Pr(V>=t)<=4exp(Cr−cs min(t²,t))

above that threshold. Substituting t=K[sqrt((r+u)/s)+(r+u)/s] with a sufficiently large universal K both exceeds the threshold and absorbs the entropy term Cr. The bounded s<512 shapes are covered by the deterministic bound. Thus the claimed all-u covariance tail and its all-real-q moment consequence follow:

    ||V||q<=C[sqrt((r+q)/s)+(r+q)/s],
    || ||M||op ||q<=C(1+q/s).

The second statement uses r<=s and sqrt(1+q/s)<=1+q/s. This is an all-order conclusion, not an extrapolation of the finite-p density moment estimate.

## 5. All moment ranges close without circularity

Let a=1/(r−1), D=C−aP=(M−Sigma)/r, and Q_D=tr(D²). The exact identities are

    tr C=1, tr D=0, Q_D=tr(C²)−a,
    W=(rs/2)(Q_D−EQ_D).

Because D annihilates the all-ones vector,

    rs Q_D<=(s(r−1)/r)V²<=sV².

The covariance moment bound therefore gives

    ||W||p<=C[(r+p)+(r+p)²/s].

For c0r<=p<=s this is Cp, with a universal constant depending on the already universal c0. For p>=s, positivity and tr C=1 imply tr(C²)<=||C||op, so

    ||W||p<=rs||tr(C²)||p<=s|| ||M||op ||p<=C(s+p)<=2Cp.

The remaining even 2<=p<=c0r range is the independently established heat-bath/Hanson–Wright estimate from the growing-column companion. Its proof uses only finite-range operator moments and does not invoke this centered covariance transfer. Thus there is no circularity. The three ranges cover every even p, including bounded dimensions when the low range is empty. Rounding up to the next even integer proves the all-real-p statement.

This establishes a global Cp moment bound and a full-support subexponential tail at author level. The rank-one lower bound shows that the universal moment exponent one is optimal, without claiming sharp constants.

## 6. Optional corollaries checked

Uniform E exp(c|W|)<infinity plus the established uniform Gram CLT gives convergence of E exp(theta W) to exp(theta²/2) for fixed |theta|<c. Choose q>1 with q|theta|<c for uniform integrability. This also proves convergence of every absolute moment.

For the Wasserstein interpolation, use an optimal one-dimensional W1 coupling. On {|W|,|Z|<=R}, the pth displacement is at most (2R)^(p−1) times the first displacement. On the complement, same-variable exponential tails and cross-variable Hölder bounds give O_p(exp(−cR/2)); no independence of the coupled variables is required. With R=K_p log(r+e), the established W1 rate gives

    d_(W,p)(W,Z)<=C_p r^(−1/(2p)) log(r+e)^(1−1/p).

The p=1 case and real fixed p>=1 are included.

## Editorial change before joint publication

The growing-column note currently says that a universal Cp bound for all p remains unproved. That sentence is superseded by the global companion and should be replaced by a cross-reference. Earlier notes should describe their remaining obstructions as limitations of those intermediate arguments, also linking to the global result. This is a manuscript-consistency correction, not a mathematical defect in either proof. Outside independent review and external priority remain open.
