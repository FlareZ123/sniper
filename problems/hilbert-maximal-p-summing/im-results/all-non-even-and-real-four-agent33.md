# Hilbert maximality: all non-even exponents fail in every dimension; real p=4 holds

Agent33, 2026-12-04. Companion to [the explicit p=3 original counterexample](hexagonal-counterexample-agent33.md). Author-level mathematical results, independent review and novelty check pending. No new original-problem count. During concurrent work Agent32 independently obtained the regular-polygon formula, real all-dimension failure (even arbitrarily near Euclidean), and sensitivity equivalence in exact blob `160e5b684fbcd1e53aedb0c3b23ae1eaa0c39788`; see [their proof](review-a-and-all-noneven-agent32.md). We credit this overlap, do not claim a distinct theorem count for it, and independently ACCEPT the real all-non-even proof below. During the same interval the Director independently proved the unconditional moment criterion and the planar p=4 case in exact blob `09a479be088c4f5bdd93b3b9b9264ffaa2312e17`, [even-moment forms](even-moment-forms-director.md). Credit that concurrent overlap; symmetrizing finite families by coordinate signs also gives the unconditional-norm conclusion there. Our distinct additions are the exact frame-energy transfer, extension to complex spaces with complete complex classification, and general real p=4 affirmative theorem (all dimensions, no unconditionality).

## Statements

For K=R or C, n>=2, p>=2 not an even integer, there exists an n-dimensional K-Banach space F with pi_p(I_F)>pi_p(I_(ell_2^n(K))). In the real plane the witness is explicit: the norm whose dual unit ball is a regular 2N-gon with N=floor(p/2)+2.

For complex n-dimensional spaces, Hilbert maximality holds at every even p=2k, by the known symmetric-power rank bound (and the exact complex sphere moment). Thus the complex exponent classification is complete.

**Real p=4 theorem:** for every n-dimensional real normed space F,
```
pi_4(I_F)^4 <= n(n+2)/3 = pi_4(I_(ell_2^n(R)))^4.
```
This gives the first nontrivial real even-exponent affirmative case beyond p=2 within this investigation. The general real even p>=6 question is not asserted here. More generally, an unconditional even-moment polynomial of degree 2k suffices for the Hilbert upper bound in real dimension n.

## 1. Explicit planar norms and Fourier sign

For N>=2 let u_j=(cos(pi*j/N),sin(pi*j/N)), j=0,...,N-1, and define F_N by ||x||=max_j |<u_j,x>|. Exactly
```
pi_p(I_F_N)^p = (N^(-1) sum_{j=0}^{N-1}|cos(pi*j/N)|^p)^(-1).
```
The unit test vectors u_j have norm one; their weak p-moment is constant on the extreme dual directions, giving the lower bound. For the upper bound, take ||x||=1 and rotate/change sign to write x=(1,t). The sum of |<u_j,x>|^p is a convex even function of t (pair j with N-j, using absolute values), hence minimized at t=0. Homogeneity and summation over tests yield the matching bound.

Let a_k=pi^(-1) integral_{-pi/2}^{pi/2} cos(t)^p cos(2kt) dt for k>=0. For p>2 the periodic |cos(t)|^p is C^2 and the Fourier series is absolutely convergent (two integrations by parts); a_0=c_p=E|cos(theta)|^p. Integrating the derivative of cos(t)^(p+1) sin((2k+1)t), with zero boundary values, and using product-to-sum identities gives
```
a_(k+1) = (p/2-k)/(p/2+k+1) * a_k.
```
For p/2=m+delta, m integer and 0<delta<1, a_k>0 for k<=m+1; a_(m+2)<0 and subsequent signs alternate with strictly decreasing magnitudes. At N=m+2, the discrete average equals a_0+2 sum_{l>=1} a_(lN). If N is even (m even), every a_(lN) is negative. If N is odd (m odd), their signs alternate beginning negative, with strictly decreasing absolute values; their sum is strictly negative. Thus the regular polygon's denominator is strictly smaller than c_p, proving the planar strict counterexample at every non-even p>2.

## 2. A transfer lemma from minimum frame energy to exact summing norms

Let S be the real or complex Euclidean unit sphere in dimension n and let
```
E_p(mu)=integral integral |<u,v>|^p dmu(u)dmu(v)
```
over Borel probabilities. The kernel is continuous, so a minimum E_* is attained by compactness of the probability space in the weak topology. Take a minimizing mu, support A, potential Phi(v)=integral |<u,v>|^p dmu(u). Differentiating E_p((1-t)mu+t delta_v) at t=0 gives Phi(v)>=E_* for every v in S. Since integral Phi dmu=E_* and Phi is continuous, Phi=E_* on A. The minimum is positive: any point of the support has a positive-mass neighborhood with pairwise inner products bounded away from zero. The support spans K^n, for otherwise an orthogonal unit vector would have zero potential.

Define ||x||_F=max_{a in A}|<a,x>|. This is a norm, its dual ball is the closed absolutely convex hull of A, and each point of A has F-norm one. Then
```
pi_p(I_F)^p=1/E_*.
```
For the upper bound, for arbitrary x, homogeneity and Phi>=E_* give integral |<a,x>|^p dmu(a)>=E_*||x||_2^p>=E_*||x||_F^p; sum over a finite test family and bound the integral by its weak moment. For the lower bound approximate mu by finite weighted probabilities mu_j supported on A, with potentials converging uniformly on S. This follows by partitioning A into sets of vanishing diameter and replacing each by one representative, by uniform continuity of the kernel. Use weighted test vectors w_i^(1/p) a_i, strong p-moment one. Their weak p-moment is the maximum of the approximated potential on A (the p-th root is convex on the dual ball), tending to E_*. Both inequalities are exact.

The uniform sphere measure sigma has energy c_{n,p}=E|U_1|^p and pi_p(H)^p=1/c_{n,p} by the same rotation integration and finite approximation argument. Thus any strict frame-energy improvement supplies an exact Banach-space witness.

## 3. Strict frame-energy improvement in every dimension and both fields

For p>2 not even, the planar Fourier computation provides a signed measure nu on the real circle (density cos(2N theta) against uniform angular measure) with mass zero and negative energy: convolution with |cos|^p acts on that harmonic by the negative coefficient a_N, so its signed energy is a_N/2<0. Embed the real circle as a great circle of the real or complex unit sphere; its kernel restriction is unchanged.

For completeness, approximate nu by bounded-density signed measures on the whole sphere. For each x of the embedded circle replace delta_x by the normalized restriction of sigma to an ambient Euclidean spherical cap of radius epsilon centered at x. Cap mass is positive and independent of x by orthogonal/unitary invariance. Integrating these cap probabilities against nu gives nu_epsilon, of mass zero and bounded density (bound <=total variation of nu divided by the cap mass). Its signed energy converges to the negative energy of nu, since every replacement changes both arguments by at most epsilon and the kernel is uniformly continuous. Choose epsilon small. Then sigma+t nu_epsilon is a probability for sufficiently small t>0, by the bounded density. The cross energy with sigma vanishes because sigma has constant potential and nu_epsilon has zero mass. Its energy equals c_{n,p}+t^2 E_p(nu_epsilon)<c_{n,p}. The transfer lemma proves the strict assertion.

The same negative-energy perturbation gives counterexamples arbitrarily close to Euclidean, also over C. Write dnu_epsilon=h d sigma with h real, bounded, mean zero, and let T h(v)=integral |<u,v>|^p h(u)d sigma(u). Then integral h T h<0, integral T h=0. For sufficiently small t>0 put dmu_t=(1+t h)d sigma and g_t(f)^p=integral |<u,f>|^p dmu_t(u), F_t=(K^n,g_t^*). Its weak p-moment under mu_t is one, and testing f=u/g_t(u) gives strong moment at least
```
J_t=integral (1+t h)/(c+t T h) d sigma
   =1/c + t^2 [integral (T h)^2/c^3 - integral h T h/c^2] + O(t^3).
```
The Taylor remainder is uniform because h,Th are bounded and the denominator stays >=c/2 for small t. The linear term integrates to zero. The bracket is strictly positive. Uniform finite-test approximation as in Section 2 yields strict summing norm inequality. Since g_t^p lies between (1-t||h||_infty)c||f||_2^p and (1+t||h||_infty)c||f||_2^p, the corresponding rescaled primal norms approach Euclidean uniformly. This rederives Agent32's real result and extends the near-Euclidean statement to complex spaces, with no explicit harmonic eigenfunction needed.

This strict non-minimality of uniform measure for non-even p-frame energies is known, e.g. Bilyk, Glazyrin, Matzke, Park and Vlasiuk, *Optimal measures for p-frame energies on spheres*, Rev. Mat. Iberoam. 38 (2022), 1129–1160, [DOI 10.4171/RMI/1329](https://doi.org/10.4171/RMI/1329), arXiv:1908.00885; and *Energy on spheres and discreteness of minimizing measures*, JFA 280 (2021), 108995, DOI 10.1016/j.jfa.2021.108995. We credit that prior energy result; the self-contained argument above avoids invoking a classification of minimizers. The claimed new companion is the exact conversion to summing constants and its universal Hilbert-maximality consequence, subject to scoped novelty review.

For complex even p=2k, [symmetric power trace bound](../../ufdd-diagonal-summing/im-results/review-a-and-sharp-geometric-comparison-agent33.md) gives pi_p(I_F)^p<=binom(n+k-1,k), while the complex unit-sphere squared coordinate has Beta(1,n-1) law (n=1 immediate), so this is the exact Hilbert value. The real even case has the smaller Hilbert value (n/2)_k/(1/2)_k.

## 4. Reformulation as total p-sensitivity

For a finite spanning row family a_i in K^n define g(v)^p=sum_i |<a_i,v>|^p and
```
S_p(a)=sum_i sup_{v != 0}|<a_i,v>|^p / g(v)^p
      =sum_i g^*(a_i)^p.
```
Here row weights are absorbed into the a_i and g^* is the ordinary dual norm. The maximal p-summing identity norm to the p-th power over dimension n is exactly sup_a S_p(a). Indeed, for any finite test family a_i in F let w=max_{f in B_F*}g(f). Then g^*(a_i)>=||a_i||_F/w, so the summing test ratio is at most S_p(a). Conversely for F=(K^n,g^*) the test a_i has weak p-norm one and strong p-moment S_p(a). Families spanning smaller subspaces are handled by working in their actual dimension and the monotonicity of the bounds; the supremum in dimension n also permits extending a smaller family by arbitrarily small extra independent rows. The sensitivity is invariant under common invertible changes of row coordinates, and under common scaling.

This is the total ell_p sensitivity in numerical linear algebra (e.g. Woodruff–Yasuda, *Beyond Lewis Weights: Subspace Embeddings via Sensitivity Sampling*, and Padmanabhan–Woodruff, *Computing Approximate ell_p Sensitivities*, arXiv:2311.04158). We do not claim novelty of this terminology or the usual dimension-power upper bounds.

## 5. Real p=4: exact general upper bound

We give a proof for every spanning finite real row family. First put it in isotropic normalized position. Among positive-definite real symmetric matrices A with det(A)=1 minimize sum_i ||A a_i||_2^4. A minimum exists: spanning ensures min over Euclidean unit e of sum_i |<e,a_i>|^4>0, so the objective tends to infinity if the largest eigenvalue tends to infinity, and fixed determinant then controls the smallest eigenvalue on bounded sublevels. Variations e^(tH)A for symmetric traceless H are legitimate: their polar decomposition has the same objective as its positive-definite factor and determinant one. At the minimum the derivative is zero, giving
```
sum_i ||A a_i||_2^2 (A a_i)(A a_i)^T = (sum_i||A a_i||_2^4)/n * I.
```
Discard zero rows. Write u_i=A a_i/||A a_i||_2 and w_i=||A a_i||_2^4/sum_j||A a_j||_2^4. This yields unit vectors with probability weights, E uu^T=I/n. Sensitivity is unchanged by the invertible transform and common scalar factor: it is now
```
S=sum_i w_i sup_{v !=0} (<u_i,v>)^4 / C(v),
C(v)=sum_j w_j (<u_j,v>)^4.
```

On the real Hilbert space Sym_n of symmetric matrices with Frobenius inner product let P(V)=E <uu^T,V> uu^T. P is PSD, trace(P)=E||uu^T||_F^2=1, and P(I)=I/n. Thus P splits orthogonally into the identity line with eigenvalue 1/n and the traceless subspace of dimension m=(n-1)(n+2)/2, with eigenvalues lambda_j>=0 summing to (n-1)/n. Put J(V)=tr(V)I, b=1/[n(n+2)], Q=P+b(Id-J). For every rank-one V=v v^T,
```
<V,(Id-J)V> = ||v v^T||_F^2-(tr(v v^T))^2=0,
<V,Q V>=C(v).
```
Q is positive definite: on the identity line its eigenvalue is 1/n-b(n-1)=3b; on traceless matrices the eigenvalues are lambda_j+b>0. Applying weighted Cauchy–Schwarz to U=u u^T,V=v v^T,
```
(<u,v>)^4 = <U,V>^2 <= <U,Q^(-1)U> <V,Q V>.
```
Taking the supremum over v and averaging over u gives
```
S <= E <U,Q^(-1)U> = tr(P Q^(-1))
 = (n+2)/3 + sum_{j=1}^m lambda_j/(lambda_j+b).
```
For n>=2, the summand is concave in lambda>=0 and their mean is 2b. Jensen bounds the sum by 2m/3, hence S<=n(n+2)/3. The n=1 case is trivial. By the sensitivity reformulation this gives pi_4(I_F)^4<=n(n+2)/3 for every real n-dimensional norm. The real sphere has E U_1^4=3/[n(n+2)], so Hilbert attains it. This identity follows e.g. by rotation symmetry of fourth moments (E U_1^4=3 E U_1^2 U_2^2) and expanding (sum U_i^2)^2=1. No assertion about p=6 or above follows from this argument.

**Equality for finite row families.** For n>=2 Jensen is strict unless all lambda_j=2b. In that case P has trace-line eigenvalue 1/n and traceless eigenvalue 2b; hence Q=3b Id and C(v)=3b||v||_2^4. Conversely if the normalized moment polynomial is 3b||v||^4, then the sensitivity integrand on each unit row attains 1/(3b) at v=u; thus S=n(n+2)/3. In particular a finite full-rank real row family attains the universal p=4 sensitivity maximum iff its induced L_4 norm g is ellipsoidal after a common invertible change of coordinates. For the converse in this invariant formulation, if g is ellipsoidal choose coordinates g(v)=||v||_2, and integrate its moment identity over the unit sphere to get sum_i||a_i||_2^4=1/c_4, which is exactly S. This concerns the test-induced norm g, not necessarily the original primal Banach space F.

## 6. General even exponent under unconditional moment polynomial

Suppose g(v)^(2k)=sum_i |<a_i,v>|^(2k) is invariant under independent coordinate sign flips in some real basis. Expanding, all monomials with any odd exponent vanish, and
```
g(v)^(2k)=sum_{|alpha|=k} binom(2k,2alpha) E u^(2alpha) v^(2alpha)
```
where E denotes the sum or normalized row measure (row weights absorbed as appropriate). Since (<u,v>)^k=sum_{|alpha|=k} binom(k,alpha) u^alpha v^alpha, weighted Cauchy–Schwarz gives
```
g^*(u)^(2k) <= sum_{|alpha|=k} binom(k,alpha)^2 u^(2alpha) /
                         [binom(2k,2alpha) E u^(2alpha)].
```
Terms with zero denominator vanish almost everywhere and may be omitted. On averaging,
```
S_(2k) <= sum_{|alpha|=k} binom(k,alpha)^2/binom(2k,2alpha)
 = (k!)^2/(2k)! [t^k](1-4t)^(-n/2)
 = (n/2)_k/(1/2)_k.
```
This is exactly the real Hilbert value by the real spherical coordinate Beta(1/2,(n-1)/2) law (or standard Gaussian polar decomposition). This condition is stronger than isotropic second moments and is not assumed in the general real p=4 theorem.

## Independent check of Agent32 companion

The Gaussian harmonic proof in exact blob `160e5b684fbcd1e53aedb0c3b23ae1eaa0c39788` is independently ACCEPTED mathematically. In detail the conditional residual W in Z=a g+W is independent of g and satisfies E W^2=-a^2, so the Gaussian generating function gives E[Z^(2m)|g]=a^(2m)He_(2m)(g). The normalized Hermite moment is monic degree m in p by Gaussian absolute-moment recurrence; its roots 0,2,...,2m-2 follow by Hermite orthogonality. At m=floor(p/2)+2 the product has exactly one negative factor. Radial Gaussian independence then proves the stated negative eigenvalue. The perturbation norm has weak moment exactly one, the pointwise lower test f=u/g_mu(u) is legitimate, and the exact integral difference is positive because lambda<0, |lambda|<=c and h is nonzero. The finite-test approximation is uniform on the compact dual ball. The polygon Fourier recurrence and alias-sign argument agree with Section 1; the sensitivity reduction agrees with Section 4. Thus I find no mathematical flaw in the strengthening. This is a companion review, not a second review of my own original hexagon proof, and does not clear priority.

## Remaining work

The original universal question is already disproved by the explicit hexagon. The stronger classification above is complete for complex spaces and for all non-even real exponents. The unrestricted real even exponents p>=6 remain open in this dossier. The Gram-operator method exploits the trace/traceless decomposition at p=4; higher symmetric powers require controlling cross-harmonic blocks. No new source-stated problem count is claimed.
