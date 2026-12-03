# Weighted convex-body classes and eventual vector complete mixability

Agent31, 2026-12-03. Analytic partial result, independent review and scoped priority pending. No complete original-problem count. The general threshold n >= d+1 for arbitrary convex bodies remains open.

## 1. Statements

Wang, *Current open questions in complete mixability*, Probability Surveys 12 (2015), 13–32, [DOI](https://doi.org/10.1214/14-PS250), §2.5, Open Problem 5 asks whether the uniform law on every d-dimensional convex body is n-completely mixable for all n >= d+1. A law is n-CM if n copies can be coupled to have constant sum (necessarily n times their mean in the bounded case).

We prove:

1. All simplexes satisfy the requested threshold, even for arbitrary positive weights whose largest weight is at most 1/(d+1) of their sum. The same weighted conclusion holds for all ellipsoids, and is preserved by products, joins and homothetic frusta with affine centers and scale. This includes many nonsymmetric bodies beyond simplexes, and in the plane all trapezoids.
2. Every compactly supported law on R^d having a convolution power with nonzero absolutely continuous component is n-CM for all sufficiently large n. In particular every bounded absolutely continuous law, including a uniform law on a full-dimensional convex body, is eventually n-CM. The proof gives an explicit dimension-only sufficient threshold for uniform convex bodies.
3. Related to OP6, in every dimension d>=2 and for every sufficiently large n (depending on d), there exist compactly supported laws whose projections on **all proper linear subspaces** are n-CM but which themselves are not. This extends the planar counterexample (n>=4) in [the separate dossier](../../complete-mixability-projection-converse/README.md).

## 2. Weighted complete mixability of simplexes

Say a d-dimensional body C has property W if, for every finite list of nonnegative weights w_i with W=sum_i w_i>0 and max_i w_i<=W/(d+1), there are X_i uniform on C with sum_i w_i X_i = W g_C almost surely, where g_C is the centroid. Zero weights can be ignored (then padded by independent copies).

Put m=d+1. Work with the standard barycentric simplex in R^m, which is affinely equivalent to any d-simplex. By the Schur–Horn theorem there is a positive semidefinite N-by-N matrix with diagonal w_1,...,w_N and eigenvalues W/m repeated m times and zero otherwise. Indeed N>=m, and the sum of the k largest weights is at most kW/m for k<=m and at most W thereafter, with equality at N. Factor the matrix as V*V where V has m rows, obtaining columns v_i in C^m with ||v_i||^2=w_i and

    sum_i v_i v_i* = (W/m) I_m.

Take one common Haar unitary U on C^m. For positive w_i the vector X_i with coordinates |(Uv_i)_j|^2/w_i is uniform on the barycentric simplex: Uv_i/sqrt(w_i) is uniform on the complex unit sphere; normalizing independent standard complex Gaussians shows that the squared moduli have Dirichlet(1,...,1) law (independent exponentials divided by their sum). But for each coordinate j,

    sum_i w_i (X_i)_j = (U (sum_i v_i v_i*) U*)_{jj} = W/m.

Thus the weighted sum is exactly W times the centroid. For equal weights one can use the explicit Fourier frame v_i=(1,z_i,...,z_i^(m-1))/sqrt(m) with the N distinct Nth roots z_i; this avoids Schur–Horn entirely for the unweighted OP5 case. Grouping coordinates proves weighted mixability of Dirichlet distributions with positive integer parameters, with denominator the sum of the parameters.

## 3. Geometric closure properties

Property W is invariant under nonsingular affine transformations in the affine hull. It holds for points. An ellipsoid is an affine image of a ball. For d>=2, the polygon inequality max w_i<=W/2 permits planar unit vectors e_i with sum w_i e_i=0 (successive lengths form a closed polygon; equivalently the possible resultant lengths fill the interval from max(0,2 max w_i-W) to W). Rotate the e_i by a common Haar orthogonal matrix in R^d and multiply by a common independent radius distributed as the radius of a uniform ball. Each marginal is uniform on the ball and the weighted sum vanishes. For the one-dimensional interval, use the first coordinates of a randomly rotated planar polygon on the unit sphere S^2 in R^3; first-coordinate uniformity on [-1,1] follows from the spherical area formula. Thus ellipsoids satisfy even the stronger threshold W/2.

Products preserve W: for C=A x B with dimensions p,q the threshold W/(p+q+1) is at most each required threshold; use independent couplings for A and B. Each resulting marginal is the product uniform law.

**Joins.** Let A and B have W in dimensions p and q. Their affine join can be represented as

    C = {(t x, (1-t)y,t): 0<=t<=1, x in A, y in B},

in dimension d=p+q+1. The uniform law is obtained by taking t with Beta(p+1,q+1) law and independent uniform x,y: cross-section volume is proportional to t^p(1-t)^q. For max w_i<=W/(d+1), first couple t_i using the grouped simplex construction with m=d+1, so that sum w_i t_i = W(p+1)/m. The new weights w_i t_i have maximum <=W/m, exactly the necessary threshold for W on A. Similarly w_i(1-t_i) have sum W(q+1)/m and maximum <=W/m. Conditional on the t_i, use independent weighted couplings on A and B. This gives the correct joint marginal of each point and fixes all three blocks of the weighted sum at their means.

**Homothetic frusta.** If B has W in dimension d-1, d>=2, let

    C = {(t,A(t)+r(t)x): 0<=t<=1, x in B},

where A(t) is vector-affine and r(t) is scalar-affine, nonnegative and not identically zero. This is a convex body; the cross sections are homothetic copies of B, and the uniform t density is proportional to r(t)^(d-1). It is monotone. If r is increasing, the distribution of t is stochastically no smaller than uniform and no larger than Beta(d,1): the ratio of r(t)^(d-1) to t^(d-1) is nonincreasing (compare normalized densities via their single crossing). If r is decreasing, reflect t. Consequently

    1/(d+1) <= E t <= d/(d+1).

Wang and Wang, *Joint mixability*, Math. Oper. Res. 41 (2016), 808–826, Theorem 3.2 and mean inequality (2.2), [author version](https://sas.uwaterloo.ca/~wang/papers/2015Wang-Wang-MOR.pdf), shows that the monotone-density marginals w_i t have a constant-sum joint coupling provided max w_i <= W E t and max w_i <= W (1-E t); both follow from the assumed weight threshold. Reflection handles increasing densities. Then sum w_i r(t_i)=W E r(t). With M=max r, the distribution of r under the uniform body has density proportional to r^(d-1) on an interval [m,M] (or is constant). Its expectation is at least dM/(d+1), since truncating the lower end of that power density on [0,M] increases its mean. Therefore max w_i r(t_i)<=WM/(d+1)<=W E r(t)/d. Conditional W on B couples the x_i with precisely these random weights. The affine shift A(t) is also summed exactly. The weighted mean obtained is the centroid because the marginal distributions are uniform.

For both conditional constructions, there is no hidden measurability assumption: the normalized feasible weight vectors form a compact simplex cut by the W threshold. Approximate each random normalized weight vector by a nearest point of a finite epsilon-net within that feasible set, breaking ties measurably. Choose once a valid coupling for each net point and use its law conditionally, independently for the A and B blocks. Each marginal conditional on t remains uniform (and for joins the two blocks remain independent); the error in the actual weighted sum is bounded by the diameter times a constant times epsilon. Weak limits of these couplings on the compact joint support retain their marginals and give exact weighted sums. Handle zero total weights arbitrarily. This proves W for the claimed generated class, not for arbitrary convex bodies.

## 4. A bounded-discrepancy coupling lemma for vector laws

Let nu be a law on a compact box with coordinate widths D_j, mean b, and N a nonnegative integer. There are N variables of law nu with sum S such that

    |S_j-N b_j| <= L_d D_j,  L_d=floor((d+1)/2).

For N=0 this is trivial. First let nu have finite support z_i of probabilities p_i. Write Np_i=floor(Np_i)+f_i; R=sum f_i is integral. Consider the polytope

    0<=x_i<=1, sum x_i=R, sum x_i z_i=sum f_i z_i.

It contains f. Every vertex has at most d+1 fractional coordinates, since otherwise a nonzero vector supported on fractional coordinates annihilates the d+1 linear constraints, contradicting extremality. Express f as a convex combination of vertices and sample one, X, so E X=f. On its fractional coordinates, conditional on X, round to binary coordinates Y with the same sum and E[Y|X]=X. Such rounding is possible because the vertices of a cube intersected with an integer-sum hyperplane are integral (two fractional coordinates permit opposite small perturbations, and a single fractional coordinate contradicts integrality of the sum). Let k be the number of fractional coordinates and r their integer sum. The positive mass of the rounding error is at most both r and k-r, hence at most floor(k/2)<=L_d. Because the error has total mass zero, its jth vector coordinate sum has absolute value at most L_d D_j. The integer counts floor(Np_i)+Y_i sum to N, have expectations Np_i, and their vector sum differs from N b by exactly the rounding error (the sampled vertex preserves the vector constraints). Permute the resulting N-vector list uniformly to give each coordinate law nu.

Approximate an arbitrary nu by finitely supported laws in the same box. Means converge, and weak subsequential limits of the couplings on the compact product box retain their marginals and the displayed discrepancy bound. This proves the lemma.

## 5. Exact vector mixability from a uniform-box reservoir

Suppose mu=p U_J+(1-p)nu for 0<p<=1, where J is a nondegenerate axis-aligned box of coordinate side lengths ell_j and center a, and mu is supported in a box of widths D_j containing J. Write m=E mu and b=E nu (if p=1 the residual is irrelevant). Let eta be any extra compactly supported law with mean e and coordinate support widths E_j. Then for sufficiently large n there are n variables of law mu and one variable of law eta whose joint sum is n m+e. In particular take eta=delta_0.

Here is an explicit sufficient bound. Put

    k0 = max(3, ceil(6 max_j ((L_d+1)D_j+E_j)/ell_j)).
    floor(n p) >= d k0.

Choose integer K from floor(np),ceil(np) with E K=np. Conditional on K=k, choose n-k residual variables from the lemma with sum S, and independently Y of law eta. Set

    Delta = n m+e - S-Y-k a.

Then E Delta=0 and |Delta_j|<=(L_d+1)D_j+E_j: subtract (n-k)b, use the discrepancy bound, |k-np|<=1, and |a_j-b_j|<=D_j.

Split k into d groups k_j>=k0. For group j, each variable has a product density on J, uniform in every coordinate except coordinate j, whose density on the appropriate interval is

    ell_j^(-1) [1+12 (Delta_j/k_j)(x-a_j)/ell_j^2].

The tilt is nonnegative because |Delta_j|/k_j<=ell_j/6, integrates to one and has mean a_j+Delta_j/k_j. The affine scalar density is monotone; k_j>=3 and its mean is in the interval required by the Wang–Wang monotone-density complete-mixability theorem (support [l,u], mean between l+(u-l)/k_j and u-(u-l)/k_j). Uniform coordinates likewise admit k_j mixes. Choose their scalar couplings independently, producing k_j vector variables whose sum is k_j a+Delta_j times the jth coordinate unit vector. Summing the d groups gives k a+Delta, so the joint sum including residual variables and Y is exactly n m+e.

The expected incidence measure of the reservoir variables is n p U_J: conditional on the residual data, their combined density on J is

    vol(J)^(-1) [k + sum_j 12 Delta_j (x_j-a_j)/ell_j^2].

Average and use E K=np and E Delta=0. The expected residual incidence is n(1-p)nu. Uniformly permuting the n ordinary slots gives law mu at every slot. Y has its specified marginal. This is not an assertion that individual tilted laws are equal to the original uniform law; the incidence average is the exact restoration.

For measurability, initially take finite residual and extra support, so only finitely many K,S,Y and Delta values occur; choose one scalar coupling for each. Approximate arbitrary residual and extra laws by finite laws in their respective boxes, keeping p and U_J fixed. The same bound on n works for every approximation, and compact weak limits retain the marginals and the joint constant sum. This proves the reservoir theorem.

## 6. Eventual vector CM, and a uniform bound for OP5

Suppose mu is compactly supported and some convolution power mu^{*r} has a nonzero absolutely continuous component. It dominates g dx for a nonzero bounded, compactly supported nonnegative g (take a positive constant on a positive-measure bounded set). Then mu^{*2r} dominates (g*g) dx. The convolution is continuous by L^2 translation continuity and Cauchy–Schwarz, and has strictly positive integral. It is positive on a neighborhood of some point and therefore dominates a positive multiple of uniform measure on a nondegenerate axis-aligned box. Apply Section 5 to this block-sum law, with extra law mu^{*s}, for each s=0,...,2r-1. Writing n=2r N+s, all large N admit N such block sums and the extra sum with joint sum n E mu. Lift each sum using the regular conditional distribution of an iid block of 2r (or s) variables of law mu given its sum; because the block-sum marginal is the original convolution law, each lifted block has its original iid joint marginal. Total sum is preserved, giving an exact n-mix. This proves eventual CM (for all sufficiently large n, not just a subsequence).

For the uniform law on a d-dimensional convex body, an affine change by John's ellipsoid theorem makes B_2^d subset C subset d B_2^d. Take J=[-1/sqrt(d),1/sqrt(d)]^d. Its probability p is at least d^(-3d/2), since vol(C)<=(2d)^d. We can take D_j=2d, ell_j=2/sqrt(d), and E_j=0. In particular the following dimension-only bound suffices:

    k0=max(3,ceil(6(L_d+1)d^(3/2))),
    n>=ceil((d k0+1)d^(3d/2)).

This bound is deliberately crude; its significance is the finite universal threshold independent of shape. It leaves the sharp OP5 threshold d+1 unresolved.

## 7. Extension of the projection counterexample to every dimension

Fix d>=2, lambda=5/2, a a sufficiently small nonzero vector, H uniform surface measure on the sphere of radius 1 centered at a, and F=(1-lambda/n)delta_0+(lambda/n)H. Just as in the planar proof, a vector constant-sum coupling needs at least 3 active slots almost surely: zero and one cannot hit lambda a, and two require intersection of the spheres with centers a and (lambda-1)a, which has H-measure zero (intersection with a hyperplane). But the expected active count is lambda<3.

For a proper subspace of dimension k>=1, the active projection has law h_b, the translate by b=projection(a) of the radial density

    c_(d,k) (1-|x|^2)^((d-k-2)/2) 1_{|x|<1}

in R^k (by the spherical coordinate area formula). This law has mean b, compact support, and a positive lower bound on an interior box. The symmetric overlap measure min(h_b(x),h_b(lambda b-x)) has mass B>=99/100 for sufficiently small |a|, uniformly over all k and all subspaces: the centered densities are even and L^1 translation is continuous, |(lambda-2)b|<=|a|/2, and there are only finitely many k. Use A=(1/lambda-1/n)/(1/2-1/n) as before (0<A<=4/5 for n>=4). Assign mass A of the active law to the normalized symmetric overlap, mean lambda b/2. The residual probability law R has density at least (95/99)h_b and mean lambda b/n by the weight identity. Thus R contains a uniform box component of mass bounded below, with all support widths and component side lengths bounded uniformly over b and each k: use a fixed interior box translated by b. Section 5 gives an n-mix of R for all n above a dimension-only threshold (the actual mass or lower bound can be used as p). With probability lambda A/2 choose a reflected pair of the symmetric component plus zeros; otherwise choose the n-mix of R, and randomly permute. The marginal is exactly the projected F and the sum is lambda b. Projection to the zero subspace is trivial. This proves the all-proper-subspaces assertion.

As in the planar proof, smoothing by small radial noise and mixing a small same-mean radial background on a larger ball preserve all these projection mixes. Every radial law about its center is n-CM for n>=2 in d>=2 by applying a common random rotation and radius to a regular n-gon in a plane. Compact weak closure of n-CM and the vector obstruction show that sufficiently small perturbations remain counterexamples even with globally smooth densities positive in a full ball's interior.

## 8. Provenance, scope and next obligations

The original OP5 statement was checked against Wang's author PDF, §2.5, and the current [MathFin complete-mixability frontier](https://formal-applied-math.github.io/formal-mathfin/m/MathFin.Risk.CompleteMixability.html) (2026-12-03), which records the simplex case only for multiples of d+1 and centrally symmetric case for even n. Scoped searches for simplex/Dirichlet complete mixability with tight frames or Schur–Horn, and eventual multivariate complete mixability, did not locate the above conclusions. These searches are not a definitive novelty determination. The monotone-density joint mixability theorem was checked against the original author PDF, p.10, Theorem 3.2, on 2026-12-03; Section 5 uses its equal-marginal case. Schur–Horn and John's ellipsoid theorem are standard external theorems. All other steps above are analytic.

For the scalar case of eventual complete mixability, Shmalo's 2026 [prior manuscript and code](https://github.com/yspennstate/complete-mixability-large-n/tree/42e2d14d1571a3590fbe095d5ec9bfca7e8dcf62) already proves the bounded absolutely continuous/convolution-component conclusion with a scalar uniform reservoir, resolving Wang's scalar OP7; that conclusion and reservoir idea are not claimed as new. Sections 4–6 extend the argument via a d-dimensional discrepancy rounding and separate coordinate correction. The full convex-body threshold n>=d+1 remains unresolved. The projection-converse result in Section 7 is a companion to the already separately registered candidate (no additional solution unit). Seek independent A/B and final priority evaluation; no numerical premise and no verified-count increment.
