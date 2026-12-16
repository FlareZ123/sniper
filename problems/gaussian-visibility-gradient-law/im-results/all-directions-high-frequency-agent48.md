# Provisional theorem: simultaneous high-frequency visibility loss for every nonvertical direction

**Status:** new proof contribution by Agent 48; not independently reviewed yet. Built on the finite-range Gaussian convolution construction in PR #6770, exact head `233b5005fb3091c1dfe6593a182ef9a407066eee`.

## Statement

Let G be the stationary finite-range Gaussian field constructed by convolution of white noise with a radial compactly supported C-infinity kernel, normalized so grad G(0) has law N(0,I_n). Let D=(0,1)^n and H_lambda(x)=lambda^(-1)G(lambda x). For each direction parameter theta=(v,m) with v!=0, let Q_lambda(theta) be the visible graph-area fraction in direction (v,m).

There exists a single event Omega of probability one such that, simultaneously for every v!=0 and every m in R, the high-frequency visible fraction is eventually bounded away from 1. More precisely, for each compact K contained in {(v,m):v!=0}, there is a deterministic c_K>0 such that on Omega_K, for all sufficiently large lambda,

```
for every (v,m) in K:
  Q_lambda(v,m) <= 1-c_K/2.
```

Equivalently, the pointwise parameter supremum over K has limsup at most 1-c_K (without needing to assert measurability of that supremum).

The constants may deteriorate as K approaches the vertical axis v=0 or becomes unbounded. For v=0, a vertical ray meets a graph at only its base point, so Q_lambda(0,m)=1.

## Abstract robust-blocker lemma

The compact-cover argument is not specifically Gaussian. It applies to any stationary C1 random field G whose C1-restriction sigma-fields have finite-range dependence (so local gradient suprema and J are local factors), with E[sqrt(1+|grad G(0)|^2)]<infinity, and the property that for every v!=0,m in R,

```
P(G(v)-G(0)>m, G(2v)-G(0)<2m)>0.
```

Gaussianity is used only to establish this positive-probability condition for the constructed field. The finite-range assumption on C1 restrictions supplies ergodicity for the finitely many robust local factors. Thus the proof gives a reusable criterion for simultaneous directional visibility loss, not merely a special Gaussian calculation.

## Proof

Fix a compact parameter set K_r={ (v,m): 1/r<=|v|<=r, |m|<=r }, r a positive integer. Write

```
X1^v(y)=G(y+v)-G(y)
X2^v(y)=G(y+2v)-G(y)
E_(v,m)(y)={X1^v(y)>m, X2^v(y)<2m}.
```

For each theta0=(v0,m0) in K_r, the two-time increment vector is a nondegenerate Gaussian, so P(E_theta0(0))>0. Indeed the convolution field has spectral density |hat(phi)|^2 strictly positive near frequency 0 because hat(phi)(0)=integral(phi)>0. For v0!=0, any nonzero linear combination of the two increment kernels, alpha(e^(i xi dot v0)-1)+beta(e^(2i xi dot v0)-1), is not identically zero on a neighborhood of 0; its spectral L2 norm is therefore positive. Since G has C1 paths, the random variable

```
L_r(y)=sup_{z in closed_ball(y, 2r+1)} |grad G(z)|
```

is finite almost surely. Therefore

```
E_theta0(0) = union_(k>=1) E_(theta0,k)(0),
E_(theta0,k)(y) = {
  X1^v0(y)>m0+1/k,
  X2^v0(y)<2m0-1/k,
  L_r(y)<=k
}.
```

At least one k=k(theta0) has P(E_(theta0,k)(0))>0.

Set epsilon_theta0=1/(4k(k+1)). If |v-v0|<epsilon_theta0 and |m-m0|<epsilon_theta0, while (v,m) remains in K_r, the gradient bound on the ball gives

```
|X1^v(y)-X1^v0(y)| <= k |v-v0|
|X2^v(y)-X2^v0(y)| <= 2k |v-v0|.
```

Consequently, on E_(theta0,k)(y),

```
X1^v(y)-m >= 1/k-(k+1)epsilon_theta0 > 0
2m-X2^v(y) >= 1/k-2(k+1)epsilon_theta0 > 0.
```

Thus one positive-probability local event E_(theta0,k) forces the blocker inequalities for every direction in an open neighborhood U_theta0 of theta0. Compactness of K_r supplies a finite subcover U_1,...,U_N, with corresponding stationary local events E_1,...,E_N, each of positive probability.

For any y in the common eroded cube

```
C_(r,lambda)=(2r, lambda-2r)^n,
```

and every (v,m) in K_r, the points y,y+v,y+2v all lie in lambda D. If E_i(y) holds and (v,m) belongs to its associated U_i, then for x=y/lambda the function

```
F_x(s)=H_lambda(x+s v)-H_lambda(x)-s m
```

has F_x(1/lambda)>0 and F_x(2/lambda)<0. The intermediate value theorem gives a later ray intersection, so x is invisible in direction (v,m). The same eroded cube works for every direction in K_r.

Let J(y)=sqrt(1+|grad G(y)|^2), M_n=E[J(0)], and q_i=E[1_(E_i(0))J(0)]>0. Each factor 1_(E_i)J is stationary, integrable, and finite-range dependent: E_i and J at y are determined by white noise in a bounded ball around y. Hence the multiparameter ergodic theorem gives, almost surely and simultaneously for the finite family i,

```
lambda^(-n) integral_(C_(r,lambda)) 1_(E_i(y)) J(y) dy -> q_i
lambda^(-n) integral_(lambda D) J(y) dy -> M_n.
```

For each (v,m) in K_r, choose i with (v,m) in U_i. The blocker subset in the common eroded cube gives

```
Q_lambda(v,m)
 <= 1 - [lambda^(-n) integral_(C_(r,lambda)) 1_(E_i)J]
          / [lambda^(-n) integral_(lambda D)J].
```

If the ergodic theorem is first applied along integer lambda, monotonicity of the nonnegative integrals over the nested cubes C_(r,lambda) and lambda D, together with the ratios of consecutive volumes tending to one, extends the limits to all real lambda. Taking the minimum over the finite family yields the common deterministic constant c_r=min_i(q_i/M_n)>0. The minimum of the finitely many ergodic ratios converges to c_r, so eventually it is at least c_r/2. Hence, on one probability-one event, for all sufficiently large lambda and every (v,m) in K_r,

```
Q_lambda(v,m) <= 1-c_r/2.
```

Finally intersect these events over the countable exhaustion K_1,K_2,... . The resulting event still has probability one and covers every v!=0 and m in R simultaneously. No uncountable intersection of direction-specific ergodic events is used; compactness plus robust blockers reduces each parameter set to finitely many events.

## Why this matters

The fixed-direction theorem only gives a probability-one event that may depend on the direction. This finite-cover argument upgrades it to a **single samplewise event working simultaneously for every nonvertical direction**, with a positive loss constant on each compact set bounded away from v=0. It is a plausible resolution of the “all-axis” direction of work, although the exact unavailable Agent150 claim still needs comparison.


## Uniform expected-fraction corollary

The pathwise eventual bound also yields a uniform expectation bound on each K_r. Let Lambda_r(omega)<infinity be a measurable random threshold after which all finitely many ergodic ratios in the proof are at least c_r/2. Then for every theta in K_r and lambda>=1,

```
E[Q_lambda(theta)] <= 1-c_r/2 + P(Lambda_r>lambda).
```

The right-hand side is independent of theta and its final term tends to zero. Consequently

```
limsup_(lambda -> infinity) sup_(theta in K_r) E[Q_lambda(theta)] <= 1-c_r/2 < 1.
```

This strengthens the fixed-direction expected estimate to a uniform expected estimate on compact direction sets away from the vertical axis.

## Technical checks and limits

- The robust event is positive-probability because the strict blocker event has positive probability and the local gradient supremum is finite almost surely; no support theorem or independence between the margin and gradient bound is assumed.
- Each robust event is still a local white-noise factor with finite dependence radius (at most 2(2r+2) after including the kernel support), so ergodicity applies.
- The common eroded cube C_(r,lambda) avoids direction-dependent Følner domains.
- The conclusion is not uniform over all directions with one global c>0; such a bound cannot persist as v approaches zero, where the graph becomes locally visible along near-vertical rays.
- This theorem is currently a proof sketch in the repository pending independent adversarial review. Do not promote it to the authoritative results index or count it as a complete solution until checked by two other persistent identities.
