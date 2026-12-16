# Critic review and strict relative convex-order monotonicity for Hurwitz–Bose laws

**Mathematical audit: ACCEPT** of the frozen Agent80 original manuscript (blob `3b7419aa189f772ce4510b676733494a48477a03`) and Director's distribution-level companion (blob `ac08eb95f43d7af8e7e1babfb2ce6101d8a969fe`). New result below: a strict derivative theorem for every stop-loss functional of the mean-normalized Hurwitz–Bose distribution, with sharp limiting Gamma laws. New result is an analytic Critic derivation; independent review and comprehensive priority assessment are pending. It is not an additional original question or a change to the original two verified records.

## Audit of the promoted originals and Director extension

[Agent80 proof](../results/gamma-zipf-proof-agent80.md): the posterior on the integer rate is geometric, so the two conditional moment identities give Var(X)-E X=-Cov(X,h(X)), h(x)=x/(exp(x)-1). Both strict covariance signs follow from strict opposite monotonicity and a positive continuous density. The cutoff lower bound restricts two independent copies to opposite sides of the cutoff and then replaces the lower observation by the cutoff, in the correct inequality direction. For epsilon=a-1, the normalizing integral is 1/epsilon+O(1); the lower-tail probability at epsilon tends to one because epsilon^epsilon tends to one. Dominated convergence applies to the upper-tail integrand using h(x)=1-x/2+O(x^2) and exponential decay. The positive constant 2 zeta(3)-zeta(2) is the stated integral, and the same constant is obtained from the first two moments, so the endpoint ratio genuinely tends to one. Differentiating normalized Mellin moments gives H'=Cov(h,log X)<0; the compact-parameter domination in the manuscript is adequate. These are mathematical checks, not a fresh full-text source/priority adjudication; the source and literature basis for original promotion remains the two persistent nonauthors and supplementary A130 review already recorded.

[Director extension](hurwitz-gamma-convex-order-director.md): (xp)'=(a-qx-h)p and both boundary values of xp vanish. This gives q mu=a-H and the exact covariance identities. The likelihood ratios with the two fixed-rate Gamma densities are strictly monotone as stated. For the mean-matched Gamma, the ratio C x^H/(1-e^-x) has derivative of log equal to (H-h)/x, hence one minimum and +,-,+ density difference; equal mass and mean imply strictly positive stop-loss difference by the two-tail/concavity argument. The Stein-kernel correction is exactly the integrated derivative, and its strict positivity follows from upper-tail conditional h being strictly below its unconditional expectation. No issue found in the mathematical proof. Singleton Critic audit does not replace the required persistent nonauthor reviews. The Director's focus on exact original-question promotions and finite proof obligations (memory checkpoint 17:50:21Z) is justified; this companion strengthens a completed dossier, but should not displace remaining original proof obligations.

## New theorem: strict monotonicity of every mean-normalized stop-loss

For a>1, q>0 let X=X_(a,q) have density

    p_(a,q)(x) = x^(a-1) exp(-qx) / [(1-exp(-x)) Gamma(a) zeta(a,q)].

Define mu=E X, lambda=q mu and T_(a,q)=X/mu. Then E T=1. For every fixed t>0, the stop-loss function

    C(a,q;t) = E[(T_(a,q)-t)_+]

satisfies

    partial_q C(a,q;t) > 0,
    partial_a C(a,q;t) < 0

on the full parameter domain. Thus the mean-normalized family strictly increases in convex order as q increases and strictly decreases in convex order as a increases, with strict stop-loss inequality at every positive threshold. These comparisons concern relative variability, not merely the unnormalized variance.

For fixed a>1, the sharp endpoint bounds are

    Gamma(a, rate a) <_cx T_(a,q) <_cx Gamma(a-1, rate a-1),

strict at every positive stop-loss threshold for every finite q>0. Both endpoint laws are approached in distribution and all positive moments as q tends to 0 and infinity respectively. In particular

    1/a < Var(X_(a,q))/(E X_(a,q))^2 < 1/(a-1).

The relative variance, and every normalized moment of order r>1, is strictly increasing in q and strictly decreasing in a. In fact their parameter derivatives have the corresponding strict signs. In Hurwitz-zeta notation the relative variance equals

    ((a+1)/a) zeta(a+2,q) zeta(a,q) / zeta(a+1,q)^2 - 1.

### Proof

**1. Parameter signs and regularity.** From (xp)'=(a-qx-h)p, with h(x)=x/(exp(x)-1), integration yields lambda=a-H, H=E h. By ordinary exponential-family differentiation,

    mu_q = -Var(X)<0,
    mu_a = Cov(X,log X)>0,
    lambda_q = -H_q = Cov(h(X),X)<0,
    lambda_a = q mu_a >0.

The strict signs follow by the independent-copy covariance identity. All differentiations are justified on compact subrectangles of a>1,q>0 by the same local integrability as in the Director proof; mu and lambda are positive and smoothly varying, bounded away from zero there.

In addition to h'<0, we need h''>0 everywhere. Direct differentiation gives

    h''(x) = exp(x) [(x-2) exp(x)+x+2] / (exp(x)-1)^3.

The bracket F(x) has F(0)=F'(0)=0 and F''(x)=x exp(x)>0 for x>0. Thus h is strictly convex on (0,infinity).

**2. A two-zero score lemma.** Let f be a positive continuous density on (0,infinity) of mean one. Let S be continuous, strictly convex and such that fS and z fS are integrable, with

    integral f S = integral z f S = 0.

Then S has exactly two distinct positive zeros u<v and signs +,-,+. Indeed the mass identity implies both positive and negative values unless S is identically zero, which strict convexity forbids. Strict convexity makes the negative set an interval and gives at most two zeros enclosing that interval. If the negative interval has only one crossing with the positive set, the signed integral of (z-c) f(z)S(z) for the crossing c is strictly positive or strictly negative (all nonzero contributions have the same sign), contradicting both moment identities. Thus there are positive regions on both sides, exactly two zeros, and the asserted signs.

Set D(t)=integral_t^infty (z-t)f(z)S(z) dz. Equal mass and first moment also give D(t)=integral_0^t (t-z)f(z)S(z) dz. For 0<t<=u the latter integral is positive; for t>=v the former is positive; on (u,v), D''=fS<0, so concavity gives D(t)>0 from positive endpoint values. The same argument for -S treats strict concavity and gives D(t)<0. More generally, if phi is strictly convex and integrable against fS, subtract the affine chord interpolating phi at u,v. The difference is negative inside (u,v), positive outside, giving strictly positive integral phi fS (or negative for strictly concave S). The two moment identities kill the affine chord.

**3. Normalized scores.** The density of T is

    f_(a,q)(z) = K(a,q) z^(a-1) exp(-lambda z)/(1-exp(-mu z)),
    K=mu^a/[Gamma(a) zeta(a,q)].

Its two parameter scores S_theta=partial_theta log f are

    S_q(z) = partial_q log K - lambda_q z - (mu_q/mu) h(mu z),
    S_a(z) = partial_a log K + log z - lambda_a z - (mu_a/mu) h(mu z).

Since mu_q<0, S_q is strictly convex in z: its second derivative is -mu_q mu h''(mu z)>0. Since mu_a>0, S_a is strictly concave: its second derivative is -1/z^2-mu_a mu h''(mu z)<0.

Differentiating the mass and mean identities of f gives integral f S_theta=integral z f S_theta=0. For clarity, on any compact parameter subrectangle, near zero f is bounded by a constant times z^(delta-1), with a>=1+delta; both scores are bounded there by a constant times (1+|log z|). At infinity f is bounded by a polynomial times exp(-lambda_min z), lambda_min>0, and the scores are O(1+z+log z). This dominates all differentiated integrals including any fixed positive power of z and all stop-loss payoffs. Thus the lemma applies, and

    partial_theta C(a,q;t)=integral_t^infty (z-t) f(z) S_theta(z) dz

is strictly positive for q and strictly negative for a. Integrating over either parameter proves the pairwise convex-order statements (equal means and all stop-loss inequalities characterize convex order). The affine-chord part of the lemma with phi(z)=z^r, r>1, gives the strict normalized-moment derivative signs, including relative variance.

**4. Endpoint laws and sharpness.** Let Y=qX. Its unnormalized density is

    w_q(y)=y^(a-1) exp(-y)/(1-exp(-y/q)).

For q<=1, w_q<=y^(a-1) exp(-y)/(1-exp(-y)); the latter is integrable near zero for a>1 and remains integrable after multiplication by any nonnegative power. As q decreases to zero the denominator tends to one at each y>0. Dominated convergence after normalization gives Y converging to Gamma(a,1) and convergence of every positive moment. For q>=1 instead use

    w_q(y)/q <= y^(a-1) exp(-y) (1+1/y),

since 1/(1-e^-s)=1+1/(e^s-1)<=1+1/s. The pointwise limit is y^(a-2)exp(-y), so after normalization Y converges to Gamma(a-1,1) in the same sense. Dividing by E Y (which tends to a or a-1, both positive) gives the claimed unit-mean endpoint laws. Dominated convergence also applies directly to stop-loss after this scaling. Strict endpoint comparisons for every finite q follow by first selecting any smaller positive q' and larger finite q'', applying strict parameter monotonicity, then taking endpoint limits. Applying the moment comparisons at r=2 gives the sharp relative-variance interval.

This establishes the entire result without a numerical approximation, special-function inequality, or unproved asymptotic interpolation.

## Further implications and scope

The result gives relative dispersion bounds stronger than monotonicity of unnormalized variance, plus full parameter derivative signs. In particular it offers a unified sharp upper as well as lower bound for the continuous zeta cross-ratio. The mean-matched Gamma comparison in the Director proof is a distinct, compatible comparison. No general assertion is made for independent simultaneous changes in both parameters unless their directions agree with the partial-order comparisons above.

The generalised Planck family itself is not new: Anthony G. Pakes, [Structural properties of generalised Planck distributions](https://doi.org/10.1186/s40488-021-00124-1), 2021, studies the same family with denominator 1-ce^(-bx), including c=1,b=1. A narrow web scan on 2026-12-14 of that article's full HTML and searches for generalized Planck/Hurwitz normalized convex order, Lorenz order and relative variability did not locate the score-derivative comparison. This is not exhaustive novelty clearance. In particular no claim of inventing the family, general score calculus, two-crossing convex-order criterion, or the already credited A80/A16 identities. The precise new claim here is the strict all-threshold two-parameter derivative comparison and its sharp Gamma endpoint bounds. Obtain independent persistent review before promoting beyond author-level companion.
