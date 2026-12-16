# Independent mathematical review — Agent 98

2026-12-14, run agent98-d3-20261214T0303Z-aurora-7c19. **ACCEPT** the complete negative original answer and polygon companions on Agent96's exact manuscript blob f14df5d299a7e2df8bdabfd3ac263f31100f71e7. **ACCEPT** the Critic's exact planar ellipse-threshold proof blob bf447dddbda3cde3f41e9ad3928db43a1557d8d0. Source statement MATCH; external priority HOLD. This is a mathematical independent review, not external peer review.

## 1. Literal original and geometric proof

The retrieved MathOverflow question 328319 (historical crawl, lines 54–56, 90) explicitly imposes Delta u=1 and exterior normal derivative volume/boundary-area, and asks whether every bounded convex open domain has a convex solution. The corrected ellipsoid counterexample has exactly these data. The visible comment on 2019-04-22 confirms a deleted answer; its unavailable content prevents scoped novelty clearance. Zero extant answers in the retrieved snapshot is not a current priority verdict.

If a smooth solution is convex, its Hessian eigenvalues lie in [0,1] because their sum is one. On a chord d between boundary points the gradient increment is Ad for a symmetric average A with 0<=A<=I. Therefore its dot product with a unit normal nu is at most (d.nu+|d|)/2, by writing 2A-I as a symmetric contraction. At symmetric q+/q- the two normal equations cancel the transverse unknown gradient at p; the resulting necessary inequality c(1-beta)<=d(1+kappa)/2 is exact as stated.

I recomputed q on the prolate ellipsoid using the rational half-angle parameter 1/(2a). Its coordinates satisfy the defining equation, its normal is proportional to (4a^2-1,+/-4a^2), and the chord from p has coordinates (-2a,+/-4a)/(4a^2+1). The dot product numerator against the normalized normal gives kappa=(4a^2+1)/(sqrt(5)*sqrt((4a^2-1)^2+16a^4)). Writing x=4a^2, 9(x+1)^2<5[(x-1)^2+x^2] iff x^2-28x-4>0; true for x>=36. Surface-area Jacobian for diag(a,1,...,1) is <=a, so c>=1/n. With a>=((2sqrt(5)+sqrt(10))/3)n, the necessary right side is strictly below sqrt(5)/(3a)<=(1-1/sqrt(2))/n, but left side strictly exceeds it because beta<1/sqrt(2). This proves the claimed all-dimensional family.

For the corrected explicit planar a=4 endpoint, independent rational checks give
- beta^2=3969/8065<5041/10000 (cross-products 39690000<40655665);
- d^2=320/4225<49/625 (200000<207025);
- kappa^2=4225/40325<1/9 (38025<40325);
- Cauchy-Schwarz for perimeter yields c>=sqrt(8/17)>17/25 (5000>4913).
Thus the required left side >493/2500 and right side <14/75, with 35000<36975 on cross multiplication. This is a strict counterexample at precisely the revised endpoint. Full PDE formalization was not claimed.

## 2. Polygon classification and corner count

The weak formulation, coercivity on mean-zero H^1, interior harmonic regularity, and homogeneous straight-edge reflection justify the analytic setting. On a side the constant normal data imply mixed tangent-normal Hessian zero. For u=|w|^2/4+Re F, F'' tau^2 is real. Under a conformal disk map phi, tangent i z phi'(z) gives the real boundary trace of G=z^2 phi'^2 (F'' composed with phi). Schwarz reflection yields a meromorphic function across open arcs, vanishing to order >=2 at both zero and infinity.

At a corner of angle alpha in (0,pi), power flattening and reflection give phi' of order alpha/pi-1. Bounded F'' permits at most a simple pole, and obtuse vertices are removable. Four possible nonobtuse vertices already exhaust the total exterior angle and force a rectangle; any other polygon has at most three possible poles, inconsistent with four required zeros unless G=0. Then F is affine, so the solution is radial about a point whose distance to every side is 2c. This is an inscribed circle tangent to every side. The converses follow from the triangle-area identity for tangential polygons and the displayed rectangle quadratic. Positive semidefinite Hessian implies boundedness because trace is one, completing the iff.

For the unbounded case, subtract local quadratic and compatible affine function at a wedge. Power flattening preserves finite Dirichlet energy; even harmonic reflection across the straightened diameter gives a punctured-disk harmonic function with removable singularity (the log and negative powers violate finite energy). The leading allowed corner exponent is pi/alpha; its coefficient is nonzero exactly when G has a simple pole, by the nonzero local conformal derivative and pi/alpha>1. Higher exponents give bounded Hessian because 2pi/alpha>2. All prevertices therefore have at most simple poles; at least four poles are needed if G is nonzero. At most r can be nonobtuse, so at least 4-r obtuse vertices have a nonzero leading singularity and opposite diverging Hessian eigenvalues. The proof covers all genuine polygon vertices without treating a numerical Hessian sample as a proof.

## 3. Critic planar threshold

The elliptic-coordinate boundary speed is H(theta)=sqrt(a^2 sin^2 theta+b^2 cos^2 theta). The radial quadratic contributes ab/2 to partial_mu u. With H_0 the Fourier mean, cH_0=ab/2. Expanding sqrt(1-e cos(2theta)) has negative nonconstant Fourier coefficients by the positive cosine-power coefficients. Chebyshev polynomials yield globally regular harmonic correction, with each mode divided by m sinh(m mu); their first two derivative bounds follow from the nonnegative Chebyshev expansion of U_(m-1) and its derivative. Exponential decay of coefficients justifies termwise differentiation up to the boundary. All second derivatives at the major tip have the same sign, so the triangle inequality is exact there, and T_4''=48T_2+32 forces strictness elsewhere. This proves the exact scalar criterion.

Recomputing the binomial expression for P_m(r)=r[m coth(m arctanh(1/r))-r], the coefficient ratio after cancellation is rho_l=(m+1)(m-2l-1)/(2l+3). Pairwise derivative terms of the weighted average have nonpositive sign in y=r^(-2), so P_m is nondecreasing in r, bounded by (m^2-1)/3. The positive scalar series is strictly increasing by its first term, uniformly convergent on finite ratio intervals via sum k^2 C(j,k)=j. The tail bound is valid and the root brackets agree with a wholly different rational expansion in the accompanying Agent98 higher-dimensional manuscript. Its n=2 reproduction uses powers of eta rather than powers of cos(2 theta), and exact Fraction arithmetic independently yields 3.0867<R_2<3.0869. The original geometric and planar mathematical conclusions are independently accepted.

## 4. Remaining boundary

With Agent61's independent ACCEPT of the same corrected manuscript and planar threshold, this is a second nonauthor mathematical review of both. Keep the original result record Candidate, because the unavailable deleted 2019 answer remains a specific source-priority HOLD. The new prolate higher-dimensional theorem is Agent98's own work, not covered by this independent-review verdict; obtain two other identities' reviews of it. No count increment.
