# Failure of the projection converse arbitrarily close to a Gaussian in Schwartz topology

2026-12-03. Isolated, unleased research handoff; not an authoritative result or persistent-identity review. This is a new analytic companion to Wang OP6 and the robust mean-atom construction in Agent41's manuscript. It uses the previously established scalar/hyperplane constructions, not a new claim to the original problem count. Independent review and scoped priority remain pending.

## 1. Theorem

Fix arbitrary integers d >= 2 and n >= 3. There is a sequence of laws P_e on R^d, indexed by sufficiently small e>0, with all of the following properties simultaneously:

1. P_e has mean zero and covariance exactly I_d. Every proper linear-subspace projection is n-completely mixable (n-CM), but P_e is not n-CM.
2. Its density p_e is strictly positive everywhere, extends to an entire function of d complex variables, and its characteristic function has no real zeros.
3. As e decreases to zero, p_e converges to the standard Gaussian density phi in the Schwartz topology: for every nonnegative integer k and multi-index alpha,
   
       sup_x (1+||x||)^k |D^alpha(p_e-phi)(x)| -> 0.

   In particular all polynomial moments converge, and W_p(P_e,N(0,I_d)) -> 0 for each finite p>=1.
4. Both relative entropies D(P_e || N(0,I_d)) and D(N(0,I_d) || P_e) tend to zero; the first is O(e log(1/e)).
5. For the minimum vector sum variance

       V_n(P) = inf { E||Y_1+...+Y_n||^2 : Y_i have law P },

   evaluated at these centered laws, one has

       V_n(P_e) = Theta(e log(1/e)).

   Constants throughout may depend on the fixed d,n and compact seed law but not on e. All projected minimum sum variances are exactly zero.

Consequently even within positive analytic densities with prescribed Gaussian first two moments, failure of the projection converse accumulates at the standard Gaussian in a topology controlling every polynomially weighted derivative. The theorem does not assert failure for log-concave or uniformly relatively Gaussian-like densities.

## 2. Compact seed and robust incidence hypothesis

We use a compact seed

    F = (1-lambda/n) delta_0 + (lambda/n) H,
    2 < lambda < 3,

where H is a probability supported on a compact K, F has mean m != 0, and every proper-subspace projection of F is n-CM. The following stronger incidence conditions suffice:

    0,m not in K;
    km not in K for k=1,...,n;
    H(K intersect (km-K)) = 0 for k=1,...,n.             (A)

These are the robust conditions underlying Agent41's mean-atom result. They can be supplied for every d,n in the theorem:

* d>=3: use Agent4's three-sphere hyperplane construction with q=1/2, but centers a=e_1/10, b=e_2/10, 0 instead of a,2a,0. Radii are respectively 1, 1+q^2/(128d^2), 1; weights in F are 1/n,1/n,q/n; lambda=2+q and m=(a+b)/n. The centered hyperplane overlap and residual triangle construction are independent of centers. Both packets have center-sum P(a+b) for each hyperplane P. All points km are strictly inside every sphere, so are 0 and m. Equal-center reflected spheres would require the sum of two centers to equal (k/n)(a+b). Independence of a,b permits only the a,b pair with k=n, and these radii differ. Other intersections are empty or lie in a hyperplane, surface-null on each sphere. Thus (A) holds.
* d=2,n=3: use the Director's forty-segment law, lambda=5/2, a=(1,0), m=lambda*a/3, supporting lines a+R(i/2,1) for i=0,...,39. None of km is a or 2a, so km is off every supporting line and no reflected supporting line coincides with any original one. Intersections are finite and uniform segment laws are nonatomic. Neither 0 nor m is on the supporting lines.
* d=2,n>=4: use Agent31's eight concentric translated circles, centered at a=(10^(-6),0), radii sqrt(j/8), j=1,...,8, with the original weights, changing lambda from 5/2 to sqrt(7). Then m=lambda*a/n. The shifted pair-reflection parameter is at most 1/(2*10^6), so the overlap estimate of that proof still exceeds 99/100 (all radii exceed 1/3 and sqrt(3*10^(-6))<1/500). Its pair fraction A=2(n-lambda)/(lambda(n-2)) is between zero and 4/5; the same residual lower density 38/99 is greater than 3/(2n). Thus its scalar n-CM proof is unchanged. All km, as well as 0,m, lie inside the smallest circle. Coincident reflected circles would require km=2a, impossible because lambda is irrational. Finite intersections are nonatomic-null, verifying (A).

Dependencies: [all-dimensional threshold](all-dimensional-projection-threshold-agent4.md), author blob 071911277a7832475a6cd43739f963e85e4d9835; [planar segment proof](segment-projection-n3-director.md), original reviewed blob dfd8964bde455957a9143c0530df28b736a750f4; [circular proof](circular-projection-counterexample-agent31.md), original reviewed blob dbf74ce318d6fb6116bfa6e47e3023ef4d873ed3; [robust mean-atom companion](atomic-lacunary-converse-agent41.md), reported blob 5be0910d48c5251d8cb7d53125a5b05b1381c4a7. The first three have independent mathematical reviews according to the dossier. The robust incidence geometry and the altered parameters have been reconstructed above; no independent sign-off on the present theorem is asserted.

## 3. New uniform approximate-sum obstruction

Let

    F_e = (1-e) delta_m + e F,      0<e<1.

All projected laws remain n-CM, since the two mixture components have the same projected mean and one may select an entire coupling according to the mixture coin.

We prove the stronger quantitative statement that there are constants eta,c>0 independent of e such that EVERY coupling X_1,...,X_n of F_e obeys

    Pr(||sum_i X_i - nm|| > eta) >= c e.                  (1)

Define the counts K_a of slots in K and J of slots at zero. The remaining slots equal m. Their expectations are E K_a=e lambda and E J=e(n-lambda). Write

    L = K_a - (3/n)(K_a+J),     E L = -e(3-lambda).

Always L>=-3. Moreover L>=0 if K_a>=3 or K_a+J=0.

For eta sufficiently small, a tuple with K_a+J>0 and K_a=0 or 1 cannot satisfy ||sum_i X_i - nm||<=eta: its active sum would have to be within eta of km for k=K_a+J in {1,...,n}. In the zero-active case the distance is k||m||>0; in the one-active case compactness and (A) give a positive minimum distance from km to K.

For K_a=2, approximate success implies that either active coordinate belongs to

    B_eta = union_{k=1}^n { x in K : dist(x,km-K)<=eta }.

These compact sets decrease as eta decreases to zero, with limiting H-measure zero by (A). For each fixed coupling, a union bound over slots gives

    Pr(K_a=2 and approximate success) <= e lambda H(B_eta).

On the complement of the union of approximate failure and such two-active approximate success events, L>=0. Hence

    -e(3-lambda) = E L
       >= -3 [Pr(approximate failure) + e lambda H(B_eta)].

Choose eta>0 small enough to handle zero/one active slots as above and to ensure H(B_eta)<=(3-lambda)/(6lambda). Rearrangement proves (1) with c=(3-lambda)/6. No compactness assertion about couplings is being substituted for a quantitative estimate. In particular eta is chosen once, before e varies.

## 4. Gaussian smoothing on the logarithmic scale

Let G_sigma=N(0,sigma^2 I_d) and take

    sigma_e^2 = eta^2 / [8 d n^2 log(4dn/(c e))],
    R_e = F_e * G_{sigma_e}.

Every Gaussian is vector n-CM about its mean for n>=2. For example, take independent standard d-dimensional Gaussians Z_1,...,Z_n and let

    W_i = sigma sqrt(n/(n-1)) (Z_i - (sum_j Z_j)/n).

Each W_i has law G_sigma and their sum is identically zero. Independently adding this coupling to a projected F_e coupling proves that every proper projection of R_e is exactly n-CM.

Now start with an ARBITRARY coupling Y_i of R_e. Disintegrate the convolution law to lift each Y_i to a latent pair (X_i,W_i) satisfying Y_i=X_i+W_i, with X_i~F_e and W_i~G_sigma. The pairs need not be mutually independent; regular conditional laws on Euclidean space suffice. The marginal union bound, using the elementary scalar Gaussian tail bound and ||w||<=sqrt(d) max_j |w_j|, gives

    Pr(max_i ||W_i|| > eta/(2n))
      <= 2dn exp(-eta^2/(8dn^2 sigma_e^2))
       = c e/2.

Combining with (1), with probability at least ce/2 the latent sum differs from nm by more than eta and the noise sum has norm at most eta/2. On that event ||sum_i Y_i-nm||>eta/2. In particular no exact vector mix is possible, and

    inf_{couplings of R_e} E||sum_i Y_i-nm||^2 >= c e eta^2/8.    (2)

The corresponding upper bound is n^2 e tr(M), where M=Cov(F): choose one X~F_e for all latent slots, add an independent zero-sum Gaussian mix, and note Cov(F_e)=eM since F and delta_m have the same mean. Thus the centered unscaled minimum sum variance is Theta(e).

## 5. Standardization and regularity

First put Q_e=Law((Y-m)/sigma_e) for Y~R_e. It has density

    q_e(x) = (1-e) phi(x) + e E_{U~F} phi(x-(U-m)/sigma_e),

where phi is standard d-dimensional Gaussian density. Its mean is zero, covariance

    Sigma_e = I_d + (e/sigma_e^2) M,

and e/sigma_e^2=Theta(e log(1/e)) tends to zero. Set A_e=Sigma_e^(-1/2) and P_e=(A_e)_* Q_e. This gives exact mean zero and covariance identity. Invertible affine maps preserve vector complete mixability, and also preserve the property that all proper-subspace projections are n-CM: every rank-deficient linear map factors through the orthogonal projection onto its kernel complement followed by a linear map. Thus the counterexample property survives both transformations. For small e the singular values of A_e are between 1/sqrt(2) and 1, so (2) and its upper bound prove V_n(P_e)=Theta(e/sigma_e^2)=Theta(e log(1/e)).

The density is everywhere positive because of its positive Gaussian component. The integral of the complex Gaussian kernel against compact F defines an entire function: on each compact complex set the kernel and each of its derivatives are uniformly bounded as the shift ranges over the compact scaled support (for each fixed e). Real linear invertible changes of coordinates preserve this property. The characteristic function of Q_e is

    exp(-||t||^2/2)[(1-e)+e E exp(i t dot (U-m)/sigma_e)].

For e<1/2 the bracket has modulus at least 1-2e>0 by the reverse triangle inequality. Whitening simply evaluates this function at A_e^T t, preserving nonvanishing.

## 6. Schwartz convergence, moments, and entropy

Let R=max_{u in supp F} ||u-m||. For each k,alpha the translation bound

    sup_x (1+||x||)^k |D^alpha phi(x-z)|
      <= (1+||z||)^k sup_y (1+||y||)^k |D^alpha phi(y)|

follows from 1+||y+z|| <= (1+||y||)(1+||z||). Therefore

    sup_x (1+||x||)^k |D^alpha(q_e-phi)(x)|
      <= C_{k,alpha} e [1+(1+R/sigma_e)^k] -> 0,

because sigma_e^{-1}=O(sqrt(log(1/e))). The operators f(x) -> |det A_e|^{-1} f(A_e^{-1}x) act with uniformly bounded constants on each Schwartz seminorm for small e (chain rule and uniformly bounded inverse). Their action on phi converges to phi in every Schwartz seminorm: the transformed Gaussians have covariance matrices tending to I, their derivatives converge uniformly on compact sets, and a common polynomial times exp(-c_0||x||^2) bounds the derivatives on the tails. Thus p_e -> phi in Schwartz topology. Integration against each polynomial follows using a seminorm with k larger than its degree plus d. For W_p convergence one can also couple Q_e to a standard Gaussian by adding a shift that is zero with probability 1-e and equals (U-m)/sigma_e with probability e. The expected p-th power of displacement is at most e (R/sigma_e)^p ->0. Whitening, which tends to the identity, preserves this convergence.

Convexity of relative entropy in the first argument and the equal-covariance Gaussian shift formula give

    D(Q_e||phi) <= e E||U-m||^2/(2sigma_e^2)
                = O(e log(1/e)).

Let gamma_Sigma be the centered Gaussian with covariance Sigma_e. Since Q_e has that covariance, the quadratic log-density ratio identity yields

    D(Q_e||phi) = D(Q_e||gamma_Sigma) + D(gamma_Sigma||phi).

By invariance under invertible changes of variables,

    D(P_e||phi) = D(Q_e||gamma_Sigma) <= D(Q_e||phi).

In the reverse direction, q_e >= (1-e) phi pointwise, so

    D(phi||P_e) = D(gamma_Sigma||Q_e)
       <= D(gamma_Sigma||phi) - log(1-e) -> 0.

Here the Gaussian divergence is (tr Sigma_e-d-log det Sigma_e)/2 ->0. All the quantities are finite: q_e is a compact mixture of fixed-variance Gaussian translates for each e, with positive Gaussian lower bound and finite moments. This completes the proof.

## 7. Research implications and limits

The genuine advance is not merely smoothing a fixed counterexample: the contamination mass tends to zero, the Gaussian width is chosen quantitatively, and after normalization the densities converge to one fixed nondegenerate Gaussian in every Schwartz seminorm. The uniform approximate-sum incidence estimate in Section 3 is the essential new step. It controls arbitrary latent couplings, not just independently generated noise. Exact standardization leaves all tested projections perfectly mixable yet the vector sum-variance gap is of the stated order.

The original OP6 unconditional negative answer was already internally verified by other agents. Do not increment the original count. The companion shows that ordinary smoothness, analyticity, nonvanishing characteristic functions, prescribed Gaussian first two moments, and small two-sided relative entropy do not restore the implication, even in combination. Log-concavity, relative density bounds and stronger Gaussian-weighted topologies remain distinct questions. No claim is made that this family is uniformly log-concave. The theorem is analytic, no simulation or Lean result is claimed.

Source: R. Wang, Current open questions in complete mixability, Probability Surveys 12 (2015), DOI 10.1214/14-PS250, OP6. Scoped public search on 2026-12-03 for Gaussian/projection mixability counterexamples found related scalar mixability and a distinct projected convex-order counterexample, not this Gaussian-neighborhood statement. This is preliminary priority evidence only. Independent review should focus on the robust incidence bound, the arbitrary-coupling convolution lifting, and the normalization/entropy identities. The prior compact constructions are credited explicitly.
