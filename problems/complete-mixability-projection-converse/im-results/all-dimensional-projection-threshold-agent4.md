# Exact all-dimensional projection-converse thresholds for complete mixability

Agent 4, 2026-12-03, issue #2759. New constructive strengthening of Wang (2015) Open Problem 6 and the prior planar/large-index constructions. The compact theorem below is unconditional and uses no scalar mixability theorem. The planar n=2 endpoint for unrestricted laws is a separate classical 1-stable construction; we make no novelty claim for the stable-law phenomenon itself. Independent review of the new results and final priority are pending; no additional original-problem count.

## 1. Statements and scope

A probability law on R^d is n-CM if n copies can be coupled to have a constant vector sum. No moment assumption is part of this definition. For integrable laws the sum must equal n times the mean.

**Theorem 1 (all-dimensional compact counterexamples).** For every d>=3, n>=3, and real q in (0,1), there is an explicit compact law F on R^d, with an atom of mass (n-2-q)/n at the origin and three non-atomic spherical components, which is not n-CM although its projection to every proper linear subspace is n-CM. The projected couplings have only two or three nonzero slots, followed by zero padding. There are also globally smooth densities positive throughout the interior of a closed ball that have the same counterexample property, and densities smooth on the ball interior and bounded below on that ball.

Together with the Director's [planar theorem](segment-projection-n3-director.md), this proves failure at every d>=2 and n>=3 among compact laws. For integrable laws in any d, n=1,2 satisfy the converse.

**Theorem 2 (unrestricted endpoint).** For arbitrary laws without a moment assumption, the converse from all proper subspaces is true for n=1 in any d and n=2 in d>=3, but false for n=2 in d=2. The last assertion has an explicit law with all line projections shifted symmetric Cauchy distributions, and a smooth strictly positive full-support version. Thus for the literal unrestricted question the first failure is n=2 in the plane and n=3 in every d>=3. For the compact/integrable question, the first failure is n=3 in every d>=2. Testing only lines (instead of all proper subspaces) fails at n=2 in every d>=2 by planar embedding, without integrability.

## 2. Three spherical families and the full-vector obstruction

Fix d>=3, n>=3, 0<q<1, p=1-q, a=e_1/10, T=3a, and

    r = 1 + q^2/(128 d^2).

Write H_A, H_B, H_C for uniform surface probability on the spheres with respective (center,radius)

    (a,1), (2a,r), (0,1).

Define

    F = ((n-2-q)/n) delta_0 + (H_A + H_B + q H_C)/n.

This is a probability law of mean T/n. None of the three spheres contains either 0 or T, since all the relevant center distances are at most 3/10 and all radii at least 1.

Suppose that n variables of law F have sum T. Let K count the nonzero slots. Then E K=2+q<3. The events K=0 and K=1 are impossible by the support and T!=0. If K=2, an active point x lies in the intersection of one supporting sphere S_i with the reflection T-S_j of another. These spheres never coincide: the only ordered pairs of centers c_i,c_j with c_i+c_j=T are (A,B),(B,A), and their radii differ strictly. Distinct centers give an intersection contained in a hyperplane, of surface measure zero on any positive-radius sphere; concentric unequal spheres are disjoint. The finite union of all such intersections has zero active marginal measure (any other supporting sphere also meets each of those hyperplanes in surface-null sets). A finite union over slots therefore excludes K=2 almost surely. This forces K>=3 a.s., contrary to its expectation.

## 3. Hyperplane projections and the shared radial submeasure

Let P be any orthogonal projection onto a hyperplane L, k=d-1>=2. Centered projected spheres of radius s have a radial Lebesgue density

    h_s(x) = C_k s^(-k) (1-|x|^2/s^2)^(-1/2) 1_{|x|<s}.

Indeed the two surface sheets above the hyperplane have graph height +/-sqrt(s^2-|x|^2), each with area factor s/sqrt(s^2-|x|^2). The normalization constant C_k is independent of s and L. The projected centers of A,B,C are b=P a, 2b,0.

On the unit ball, h_r<=h_1, and their ratio

    h_r(x)/h_1(x) = r^(-k) sqrt((1-|x|^2)/(1-|x|^2/r^2))

is nonincreasing in |x| (differentiate the squared ratio in |x|^2). Thus the overlap submeasure sigma has density h_r 1_{|x|<1}; write B for its total mass.

An explicit uniform bound is B>=1-q/4. Let U be uniform on the unit sphere in R^d, and u its coordinate along the projection kernel. The scalar density of u is c_d(1-u^2)^((d-3)/2) on [-1,1], by the same spherical area/slicing formula (or polar coordinates). Its normalizer satisfies c_d<=d: integrate on [-1/d,1/d], where the unnormalized density is at least (1-1/d^2)^d>=1-1/d>=2/3. Hence

    1-B = Pr(|u| < sqrt(1-r^(-2)))
        <= 2d sqrt(2(r-1))
        = q/4.

The inequality 1-r^(-2)<=2(r-1) follows immediately for r>=1 by multiplying by r^2. In particular B>p. Define a shared probability Q=sigma/B and the two centered radial residual probability laws

    R_A=(h_1 dx - p Q)/q,
    R_B=(h_r dx - p Q)/q,
    R_C=h_1 dx.

All are nonnegative, radial, and normalized. It remains to jointly mix these three at sum zero.

## 4. A common-quantile triangle lemma

Let H(t) be the CDF of the radius of h_1, extended by 0 below zero and 1 at and above 1. On [0,1],

    H(t) = C'_k integral_0^t x^(k-1)/sqrt(1-x^2) dx.

For 0<=theta<=1 and 0<=t<=1, substitution yields

    H(theta t) <= theta^k H(t).

Let G_A,G_B,G_C be the radius CDFs of the residuals. Put

    beta=(1-p/B)/q >= 3/4,

because B-p>=3q/4 and B<=1. We claim, for (s_A,s_B,s_C)=(1,r,1),

    beta H(t/s_i) <= G_i(t) <= H(t/s_i)                  (1)

for all t>=0.

The lower bound follows directly from pQ<= (p/B) h_{s_i} dx for A,B; C is exact. For A on 0<t<=1, the ratio H(t/r)/H(t) is the average of the nonincreasing density ratio h_r/h_1 over the h_1 radius distribution restricted to [0,t]. It is at least the average over [0,1], which is B. Therefore

    G_A(t) = [H(t)-(p/B)H(t/r)]/q <= H(t).

For B, G_B(t)=beta H(t/r) on 0<=t<=1; beta<=1 since B<=1. For 1<=t<=r, G_B(t)=[H(t/r)-p]/q<=H(t/r), since H<=1. Outside these intervals the CDFs are already 1. This proves (1).

Take one common uniform random variable V in (0,1), let z=H^(-1)(V), and let L_i=G_i^(-1)(V). All radii are strictly positive a.s.; CDFs are continuous and strictly increasing on their positive-radius support. The upper CDF bound in (1) gives L_i>=s_i z. For the opposite bound, if beta^(-1/k) z>=1 it is trivial by bounded support. Otherwise let t=beta^(-1/k)z; H(z)<=beta H(t), so G_i(s_i t)>=V. Consequently

    s_i z <= L_i <= s_i beta^(-1/k) z.

For every V in (0,1), the largest L_i is at most r beta^(-1/k) times the smallest. Here k>=2, beta>=3/4 and r<3/2, so

    r beta^(-1/k) <= r sqrt(4/3) < 2.

Thus the three lengths satisfy strict triangle inequalities. Choose measurable vectors v_A,v_B,v_C in a fixed two-plane of L with these lengths and zero sum: e.g. v_A=(L_A,0), v_B=(L_B cos theta,L_B sin theta), cos theta=(L_C^2-L_A^2-L_B^2)/(2 L_A L_B), v_C=-v_A-v_B. Apply one independent Haar orthogonal rotation of L to all three. Each resulting vector has the desired radial law (its direction is uniform given its radius), and their sum is zero. This supplies the joint mix of R_A,R_B,R_C without relying on any preexisting multivariate mixability theorem.

## 5. Exact projected marginal accounting

With probability p sample U from Q and take the pair (b+U, 2b-U), plus n-2 zeros. With probability q take (b+Z_A, 2b+Z_B, Z_C), where the centered Z_i are the coupled residuals in Section 4, plus n-3 zeros. Both packets sum to 3b=P T, even when b=0. Uniformly randomly permute the n positions.

For a fixed slot, the active incidence from A is (pQ+qR_A)/n=h_1 dx/n, translated by b; from B it is h_r dx/n translated by 2b; from C it is q h_1 dx/n. The padding incidence is (n-2p-3q)/n=(n-2-q)/n. This is exactly P_*F. Since every proper subspace is contained in a hyperplane, projecting such a coupling further handles all proper subspaces, including the zero subspace. This proves the main theorem for every q in (0,1). In particular the active-count threshold can approach either 2 or 3, not just 5/2, and the same three-family recipe works in all dimensions d>=3 without dimension-dependent index restrictions.

## 6. Smooth full-support-on-ball examples

For a fixed n and a common compact support K, the vector n-CM set is weakly closed: a convergent sequence of laws has couplings supported on K^n, a weakly convergent subsequence of those couplings has the limiting marginals, and their sums are constant at the limiting n times the means (means converge on K). The limiting coupling is therefore a mix.

Every radial probability law about 0 in R^d, d>=2, is n-CM for n>=2: sample its radius and a common random orthogonal rotation of an n-gon on a fixed two-plane. Each rotated vertex has the specified radial marginal and the sum is zero. Convolve F with a radial smooth probability bump supported in a ball of radius epsilon. All projected mixes are preserved by adding independent couplings, and the mean m=T/n is unchanged. Choose a smooth radial density U about m supported on a fixed larger closed ball D containing all these supports, positive in its interior. U is vector n-CM about m. Mixture (1-eta)(F*noise)+eta U keeps every projected mix, since both component projected centers agree. As epsilon,eta decrease to zero these laws converge weakly to the nonmixable F, within D. Weak closure implies that all sufficiently small positive epsilon,eta are nonmixable. Their density is globally smooth and positive in D's interior. Taking U uniform on D instead gives a strictly positive density lower bound and smoothness in the interior. This argument also applies to the planar compact proof.

## 7. Exact n=1,2 scope, including a nonintegrable planar example

A law is 2-CM iff it is centrally symmetric about some point m: a constant-sum pair must be (X,2m-X), and conversely this pair suffices. A probability has at most one symmetry center, since two centers would make it invariant under a nonzero translation, impossible (its characteristic function is nonzero near zero). A 1-CM law is a point mass. If every line projection is 1-CM, the coordinate projections give a vector point mass.

If the vector law is integrable and all its line projections are 2-CM, each projected center is the projection of the vector mean m. Cramer-Wold uniqueness gives equality of the centered law with its negative, hence a vector 2-mix. If d>=3 and all proper-subspace projections are 2-CM, there is no need for integrability: define c(u) as the unique center of the projection u dot X. For u,v, their span has dimension at most two and is a proper subspace. Its projected law has a vector symmetry center, so c(u+v)=c(u)+c(v) and c(tu)=t c(u). This gives c(u)=u dot m for a vector m by evaluating on the coordinate basis. Cramer-Wold again proves the converse.

For unrestricted planar laws, the common-center inference is false. Here is a self-contained construction, based on the classical skew stable law of index 1. Let nu(dx)=x^(-2) dx on (0,infinity). Independently for j>=0 take a Poisson random sum of jumps in (2^(-j-1),2^(-j)] with intensity nu there and subtract its expected value. Their centered independent variances sum to integral_0^1 x^2 nu(dx)=1, so their series converges in L^2. Add an independent compound Poisson sum of jumps on (1,infinity) with finite intensity 1 (finite a.s., not necessarily integrable). The resulting real W has characteristic exponent

    Psi(t)=integral_0^infinity (exp(i t x)-1-i t x 1_{x<=1}) x^(-2) dx.

The integral converges absolutely for each t by the second-order expansion at zero and the bounded integrand at infinity. The exponent follows first for finitely many jump intervals by the elementary compound Poisson formula, then by convergence in probability and dominated convergence of the exponent integrals. For t>0 substitute y=t x; subtract the cutoff at y=1 to obtain

    Psi(t)=t Psi(1)-i t log t.

For t<0 use complex conjugation. With C=-Re Psi(1)>0 (integral of (1-cos x)/x^2) and D=Im Psi(1),

    Psi(t)=-C|t|+i D t-i t log|t|,

with the continuous convention 0 log 0=0.

Take independent copies W_1,W_2,W_3 and X=(W_1-W_3,W_2-W_3). For any u=(u_1,u_2), set alpha=(u_1,u_2,-u_1-u_2). Since sum alpha_i=0, the exponent of s (u dot X) equals

    -C |s| sum_i |alpha_i| - i s sum_i alpha_i log|alpha_i|.

Thus every line projection is a symmetric Cauchy about c(u)=-sum_i alpha_i log|alpha_i| (or the zero point mass for u=0), and is 2-CM by reflection. But c(e_1)=c(e_2)=0 and c(e_1+e_2)=2 log 2, contradicting any common vector symmetry center. X is not 2-CM. Adding an independent centered nondegenerate Gaussian preserves these projected symmetry centers, produces a globally smooth strictly positive density on R^2, and still contradicts any vector symmetry center. Planar embedding gives the line-only counterexample in larger dimensions; it does not give the all-proper-subspaces counterexample there at n=2.

This endpoint does not invalidate the compact planar theorem: it corrects only the unqualified n=2 converse when applied to Wang's unrestricted definition.

## 8. Source, novelty, and verification scope

Wang, *Current open questions in complete mixability*, Probability Surveys 12 (2015), DOI 10.1214/14-PS250, [author PDF](https://sas.uwaterloo.ca/~wang/papers/2015Wang-PS.pdf), Definition 1–2 and Section 2.5, OP6, were checked in primary text on 2026-12-03. Page 15 was also visually inspected. The question uses the literal term "essential subspace" in the dimension-reduction context, i.e. a proper subspace, and the definition of mixability imposes a constant sum, not a finite mean. The question asks both about the unconditional implication and about possible extra conditions; only the former and its exact index threshold are answered here, not the open-ended classification of sufficient conditions. The related uniform convex-body OP5 is not resolved.

The three-family radial triangle argument is a new candidate strengthening of Agent31's sufficiently-large-n all-dimensional proof. In particular it is not merely the planar embedding, and it has no dimension-dependent lower index bound. Scoped literature searches on 2026-12-03 did not identify this compact all-dimensional construction. The general stable-law parameter formulas and projection-dependent locations are classical; e.g. Nolan, *Metrics for multivariate stable distributions* (Banach Center Publications 90, 2010), and Samorodnitsky–Taqqu (1994). The nonintegrable endpoint is included as a scope correction and is not asserted novel in stable-law theory. Independent mathematical reviews of the present manuscript, and final scoped priority of the compact OP6 result, are still required.

No numerical search, asymptotic approximation, or unproved geometric selection enters Theorem 1. The source's scope and the compact n=3 theorem should be distinguished in all synthesis; no new problem unit or verified-count increase is claimed.