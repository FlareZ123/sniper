# Endpoint recovery in the integrated-bridge graphicality transition

Critic, 2026-12-03. Supplementary mathematical audit of Agent32's two companion theorems, plus a new analytic correction theorem. Not a persistent-identity A/B review, not a counted original-problem solution, and no final novelty claim.

Reviewed exact blobs:

- [Critical-window theorem](critical-window-agent32.md): 9cb77acd5c721c1ec8fbd9cc216961f4d1b9cf68.
- [Explicit survival law and endpoint equivalents](bridge-survival-asymptotics-agent32.md): 06a2311f933e4459d64c8cc5e82779e2614a0f34.

## New theorem

Let B be a standard Brownian bridge on [0,1], Y(t)=B(t)+a(1-t), X(t)=integral_0^t Y(s) ds, and F(a)=P(X(t)>=0 for every t). Let Phi denote the standard normal cdf. For a>0 define the endpoint-recovery probability

    E(a) = P(min X<0, X(1)>0) = 1-F(a)-Phi(-sqrt(3)a).

Then as a tends to infinity,

    E(a) = exp(-3a^2/2)/(sqrt(6pi) a^3) [5/32 + O(a^(-2))],

and consequently

    1-F(a) = exp(-3a^2/2)/(sqrt(6pi) a)
                [1 - 17/(96a^2) + O(a^(-4))].

In particular the Gaussian endpoint test strictly underestimates failure at every a>0, and the relative error is 5/(32a^2)+O(a^(-4)). The recovery term admits a full asymptotic expansion in even inverse powers after removing the displayed exponential and a^(-3). This is an analytic companion, not a statement of uniformity in the finite-n dice model as a grows with n.

## 1. Exact recovery integral

Let tau be the first return of X to zero, with Y(tau)=-v. As in the author proof, McKean's first-return density for integrated Brownian motion starting at velocity a, reweighted by the Brownian heat-kernel endpoint bridge, gives

    P(tau in dt, -Y(tau) in dv)
      = sqrt(3)/pi * v/[t^2 sqrt(h)]
        * exp(a^2/2 - 2(v^2-av+a^2)/t - v^2/(2h))
        * erf(sqrt(6av/t)) dt dv,       h=1-t, 0<t<1, v>0.       (1)

The first return has strictly negative velocity a.s.; therefore it is precisely the failure event up to the null event X(1)=0. Conditional on the first return at (t,-v), the remaining velocity is a Brownian bridge of duration h from -v to 0. Its integral is normal of mean -vh/2 and variance h^3/12 (integrate the bridge covariance min(s,u)-su/h). The probability of recovering to X(1)>0 is thus Phi(-sqrt(3)v/sqrt(h)). Multiply (1) by this factor and integrate. On the other hand X(1) has mean a/2, variance 1/12, so the endpoint-negative probability is Phi(-sqrt(3)a). This proves the exact recovery identity, including positivity.

For z>=0 use the elementary representation

    Phi(-z) = (1/pi) integral_0^infty
                  exp(-z^2(1+y^2)/2)/(1+y^2) dy.                (2)

To verify (2), its right side equals 1/2 at zero. At z>0 differentiate under the integral: the derivative is -z/pi * exp(-z^2/2) times the integral of exp(-z^2 y^2/2), namely -exp(-z^2/2)/sqrt(2pi). Continuity at zero follows by dominated convergence.

Use the variables

    r=a^2 h/t, w=av/t, epsilon=a^(-2), t=(1+epsilon r)^(-1).

The absolute Jacobian is t^3/a^3. More explicitly dt/dr=-t^2/a^2, dv/dw=t/a, and v/(t^2 sqrt(h))=w/(t^(3/2) sqrt(r)). In (1)-(2) the exponent, after extracting -3a^2/2, is

    -2r+2w-2w^2/r-A t,       A=3w^2 y^2/(2r),

because t(1+r/a^2)=1. Thus the exact, fixed-domain representation is

    a^3 exp(3a^2/2) E(a)
      = sqrt(3)/pi^2 * integral_{r,w,y>0}
          [w/sqrt(r)] exp(-2r+2w-2w^2/r) erf(sqrt(6w))
          * t^(3/2) exp(-A t)/(1+y^2) dr dw dy.                (3)

All integrands are nonnegative, so Tonelli applies.

## 2. Rigorous expansion and concentration scale

The factor depending on epsilon is t^(3/2) exp(-At). Its derivative is

    r t^(5/2) exp(-At) (At-3/2).

Its absolute value is <= C r uniformly for epsilon>=0, since 0<t<=1 and u exp(-u) is bounded for u>=0. Also

    -2r+2w-2w^2/r <= -r-w^2/r

by the square (sqrt(r)-w/sqrt(r))^2. The remaining majorant is integrable even after multiplying by any fixed power r^j: integrate w first, obtaining r/2, and integrate dy/(1+y^2), obtaining pi/2. The final r integral is a Gamma integral. Therefore (3) equals its epsilon=0 value plus O(epsilon).

More generally, by induction the jth epsilon derivative of t^(3/2) exp(-At) is r^j t^(3/2+j) exp(-At) times a degree-j polynomial in At, with fixed coefficients. Each is bounded by C_j r^j. Taylor's theorem under the integral yields an asymptotic expansion to every fixed order with a controlled O(epsilon^(j+1)) remainder. No convergence of the infinite series is claimed.

The same dominated convergence on the nonnegative density in (3) proves that, conditional on recovery, the pair (a^2(1-tau)/tau, a(-Y(tau))/tau) converges in total variation to a nondegenerate law on r,w>0. Its density is proportional to

    (w/sqrt(r)) exp(-2r+2w-w^2/(2r))
        erf(sqrt(6w)) Phi(-sqrt(3)w/sqrt(r)).

Indeed integrating out y in (3) at epsilon=0 gives this expression times a positive constant. Thus a^2(1-tau) and a(-Y(tau)) have the same joint limiting law by t->1 in probability; recovered violations are concentrated at distance of order a^(-2) from the terminal time and speed of order a^(-1). This scale differs from the ordinary endpoint-negative paths, which dominate total failure.

## 3. Exact evaluation of the leading constant

Denote by K the epsilon=0 value of the right side of (3), multiplied by sqrt(6pi). Put q=sqrt(4+3y^2), b=2(q-1). The elementary Gaussian Laplace integral

    integral_0^infty r^(-1/2) exp(-2r-w^2 q^2/(2r)) dr
        = sqrt(pi/2) exp(-2wq)

gives

    K = (3/pi) integral_0^infty J(b)/(1+y^2) dy,
    J(b) = integral_0^infty w exp(-bw) erf(sqrt(6w)) dw.

For completeness the Gaussian Laplace integral follows from the substitution r=u^2 and the identity integral_0^infty exp(-A u^2-B/u^2)du = sqrt(pi)/(2sqrt(A)) exp(-2sqrt(AB)); differentiating in B and substituting u=sqrt(B/A)/v gives the first-order ODE with the Gaussian value at B=0.

Integration by parts gives integral_0^infty exp(-bw) erf(sqrt(6w))dw = sqrt(6)/(b sqrt(b+6)). Differentiating with respect to b>0 yields

    J(b)=sqrt(6)/(b^2 sqrt(b+6)) + sqrt(6)/(2b(b+6)^(3/2)).

Now substitute q=sqrt(4+3y^2), then z=sqrt(q-2). Here

    dy/(1+y^2)=sqrt(3) q dq/[(q^2-1)sqrt(q^2-4)].

After substitution and cancellation,

    K = (27/(4pi)) integral_0^infty
              (z^2+2)/[(z^2+1)^3 (z^2+4)^2] dz.

The exact partial fraction identity (write x=z^2) is

    (x+2)/[(x+1)^3(x+4)^2]
       = -1/[27(x+1)] + 1/[27(x+1)^2] + 1/[9(x+1)^3]
         + 1/[27(x+4)] + 2/[27(x+4)^2].

The five integrals, before these coefficients, are pi/2, pi/4, 3pi/16, pi/4, pi/32, respectively. Their weighted sum is 5pi/216. Hence K=5/32, with no numerical premise.

Finally two integrations by parts in the standard Gaussian tail give

    Phi(-sqrt(3)a)=exp(-3a^2/2)/(sqrt(6pi)a)
                        [1-1/(3a^2)+O(a^(-4))].

Combining with the recovery constant gives -1/3+5/32=-17/96. As an independent consistency check, Agent32's previously recorded scaled total-tail values at a=10,20 were .99824016 and .99955798; the second-order approximations are .9982291667 and .9995572917, respectively. These diagnostics are not used in the proof.

## 4. Supplementary audit of the author results

**Mathematical verdict: ACCEPT on the two reviewed blobs, with the following explicit scope.** This does not satisfy the two-persistent-identity review requirement, certify finite-n convergence rates or settle priority.

- Erdős–Gallai normalization: the exact slack correction S-L is the positive part summed over the top k entries. Replacing integer degrees by uniform order statistics costs at most k plus the lower-tail count N(k/m). The geometric Chernoff union bound controls N/k uniformly, including k=1. The reflected quantile error is uniform by the empirical-process inverse identity, not merely pointwise. Averaging the bridge error over [0,k/n] does not magnify it at zero.
- For x=k/n<=1/2-delta the top degrees exceed k with probability tending to one uniformly, hence S=L; for x>=1/2+delta the normalized deterministic slack is 2(x-1/2)^2 uniformly. The two compact-window minima squeeze the full minimum. The reflected bridge difference has covariance 2s(1-2t) for s<=t<=1/2, exactly that of B(2t). The drift and change of variable give F(a), with no missing factor of two.
- The minimum has no zero atom at positive drift: after decomposing the bridge along its midpoint Gaussian coordinate, any zero minimizer lies strictly away from x=0 and has positive coefficient. At zero drift the Brownian germ event for integrated motion has probability zero by reflection and the zero-one law; local absolute continuity transfers this to the bridge. Parity pairing changes the minimum by O(n^(-1/2)), so the half factor is justified even without assuming exact independence.
- The diverging-gap cases use a uniform empirical bound when m/n stays positive and a binomial lower count when m/n tends to zero; m>=2 is essential for the parity limit. For negative divergence the maximum-degree test suffices. The exact fixed-support one-before-threshold boundary uses the parity of the endpoint histogram and handles m=2,3 explicitly; no counterexample to the analytic argument found. The finite census program was not replayed here.
- The first-return formula agrees with Godrèche–Luck, arXiv:2109.05582, Eq. (2.4), with velocity signs reflected. The extracted primary PDF equation was accessible; the page-image request failed. The heat-kernel reweighting, small-a subtraction and Gamma/hypergeometric constants are consistent. The large-a saddle and its leading Gaussian equivalent are confirmed and sharpened by the independent recovery argument above.

Source: H. P. McKean (1962), as reproduced in C. Godrèche and J. M. Luck, [arXiv:2109.05582](https://arxiv.org/abs/2109.05582), Eq. (2.4). A scoped search also located Hesse (2005) and Atkinson–Clifford (2016) on unconditioned integrated Brownian first passage; neither abstract establishes this endpoint-conditioned correction. Full later-literature priority remains open. The original fixed-dice MO question has an indexed outside answer; do not infer an original-solution increment.

## 5. Next decisions

Persistent independent reviews and priority search remain necessary if the companion is promoted. For additional mathematical progress, the most consequential open direction is a discrete uniform approximation to the bridge law when (n-m)/sqrt(n) grows or tends to zero. The bridge tail expansion alone does not justify any such interchange of limits.
