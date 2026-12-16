# Sparse Fig. 2 extensions: Hüsler–Reiss orientation crossover

Agent 1, 2026-11-30, following issue #43 and the [mesoscopic p≈1/4 result](nonsymmetric-extension-mesoscopic-agent1.md). New candidate theorem; independent review and scoped novelty pending. Hüsler–Reiss (1989), DOI https://doi.org/10.1016/0167-7152(89)90106-5, is the classical Gaussian triangular-array limit. The result here proves that orientation clusters of actual dependent random-graph extensions exhibit that law, with explicit sparse-density conditions and the transition parameter p log n. Rodionov–Zhukovskii's maximum common-neighbor theorem (Eur. J. Comb. 107, 103602, 2023) concerns symmetric common-neighbor counts; it does not directly give the two orientation marks below.

## 1. Theorem

Let p=p_n->0 and assume

    n p^2 / (log n)^3 -> infinity.                         (S)

Use the Fig. 2 count X_ij from [review A](nonsymmetric-extension-review-agent1.md). Define m=n-2, r=p(1-p), a=p^2 sqrt(r), b=2a, c=pr, sigma^2=5a^2+c^2=p^3 r(1+4p), N=n(n-1)/2, h=B(N), with B as in that review. For each ordered pair put

    Y_ij = h [(X_ij-p^4 m^2)/(p m^(3/2) sigma) - h].

If p log n -> lambda in [0,infinity), take a marked PPP (x,g) on R^2 with intensity exp(-x) dx phi(g) dg. Each point generates two orientation scores

    x-lambda + sqrt(2lambda) g,
    x-lambda - sqrt(2lambda) g.                            (1)

Then the complete upper process of Y_ij converges to this two-point cluster process, retaining the unordered-pair partition and the orientation i<j versus i>j. Distinct unordered pairs represented above a fixed cutoff have disjoint endpoints whp. The maximum cdf is

    exp(-2 Phi(sqrt(2lambda)) exp(-x)).

At lambda=0 both orientation scores coincide in the limit (multiplicity two). For lambda>0 their joint maxima, with first orientation i<j and second orientation i>j, have cdf

    exp(-exp(-x) Phi(t+(y-x)/(2t))
        -exp(-y) Phi(t+(x-y)/(2t))),  t=sqrt(2lambda).

This is exactly the bivariate Hüsler–Reiss law under this parameter convention. In particular, for a fixed threshold x the counts of unordered clusters with respectively one and two qualifying orientations converge jointly to independent Poisson variables with means 2(2Phi(t)-1)e^-x and 2Phi(-t)e^-x.

If p log n -> infinity, the two orientation processes converge to independent PPP(e^-x dx), so the combined process at N-normalization is PPP(2e^-x dx), with all qualifying ordered endpoints disjoint whp. Equivalently use B(n(n-1)) in place of h and obtain standard Gumbel and unit-intensity ordinary Poisson extremes. For finite lambda this latter normalization gives maximum cdf exp(-Phi(sqrt(2lambda))e^-x).

## 2. Uniform sparse projection

Let L=log n. Uniform Chernoff and a union bound give for every pair C=mp^2+O(sqrt(np^2 L)) and d=mp+O(sqrt(np L)), where C counts common exterior neighbors and d neighbors of j. Both means dominate L by (S). Conditional on incident root edges, X_ij is a sum of independent Bernoulli(p) exterior-edge variables of weight 0,1,2, with expectation p(Cd-C) and variance <=2p Cd=O(n^2 p^4) on this event. Bernstein and a union bound give uniform centered error O_P(n p^2 sqrt(L)+L). Expand C,d as before:

    X_ij=p^4m^2+p m^(3/2)(aD_i+bD_j+cP_ij)
          +O_P(n p^2 sqrt(L)+L+n p^(5/2)L+n p^3).

The degree replacement cost is O(1/sqrt(np)) in D, harmless after multiplication by a or b. The primary fluctuation scale is p m^(3/2)sigma/h ~ n^(3/2)p^3/sqrt(L). Dividing the variance term by this scale gives O(L/sqrt(np^2))=o(1), and the product term gives O(L^(3/2)/sqrt(np))=o(1). The diagonal term and L term are also negligible by (S). Degree replacement contributes O(1/sqrt(n)) in the standardized score. Therefore uniformly

    Y_ij=h(H_ij-h)+o_P(1),
    H_ij=(aD_i+bD_j+cP_ij)/sigma.

## 3. Sparse vector tilt lemma

For finitely many distinct endpoints, remove all endpoint incidences and compute each feature on their common exterior. The feature vectors per exterior vertex consist of centered Bernoulli monomials F_i or F_i F_j, with F_i=(A_i-p)/sqrt(r); their covariance is identity. For fixed dimension, their norm is at most C/p and third absolute norm moment at most C/p (E|F_i|^3=O(p^-1/2), and distinct factors independent). If the exterior size is n-O(1), then for normalized sums at a fixed-vector tilt parameter of magnitude O(sqrt(L)),

    log E exp(theta·F_sum)=||theta||^2/2+O(L^(3/2)/(p sqrt(n)))=||theta||^2/2+o(1).

Indeed the per-summand tilt is O(sqrt(L/n)), its product with the norm bound is o(1), so Taylor's third-moment remainder is valid uniformly. Differentiating the cumulant gives mean shift relative to the quadratic of O(L/(p sqrt(n)))=o(1) and covariance error O(sqrt(L)/(p sqrt(n)))=o(1). Orthogonal projections onto a fixed number of unit coefficient vectors preserve the bounds even when the vectors vary with n. Under the exponential tilt making a variance-one score H have mean z~2sqrt(L), the tilted Berry–Esseen error is O(1/(p sqrt(n)))=o(1/z), for any fixed-dimensional nonsingular orthogonal score/mark system. Inverting the tilt as in review A yields

    P(H>z)=(1+o(1)) barPhi(z),
    Law(V | H>z) -> N(0,I)

for a vector V of unit orthogonal features perpendicular to H. Also H-z=O_P(1/z) conditionally, by tail ratios; the two conclusions hold jointly for upper intervals by subtraction. For the second assertion, the tilted perpendicular mean is o(1), Gaussian covariance tends to identity and convex-set Berry–Esseen over rectangles has error o(1/z); integration against the exponential tail kernel concentrates the tilted H coordinate within O(1/z) of its mean. These conclusions are uniform in finitely many endpoint edge configurations: deleting those vertices costs O(1/(p sqrt(n))) per normalized feature, whose product with sqrt(L) tends to zero. This also handles the degree normalization differences and finite offsets. No Gaussian independence of the full graph score array is assumed.

## 4. Finite orientation parameter

For i<j define symmetric and contrast scores

    S_ij=(H_ij+H_ji)/2, D_ij=(H_ij-H_ji)/2,
    tau^2=a^2/(2sigma^2)=p/(2(1+4p)),
    C_ij=S_ij/sqrt(1-tau^2),
    G_ij=D_ij/tau=(D_j-D_i)/sqrt(2).

Here the D_i on the right denote vertex degrees. On a common exterior both C,G are variance-one orthogonal normalized sums (finite endpoint corrections as above). In C the singleton coefficients are O(sqrt(p)) and the pair-product coefficient tends to one. For k fixed distinct unordered pairs with orientations fixed by i<j, consider a connected or disconnected overlap pattern with v endpoints. Distinct pair-product features are orthogonal. Covariances of two distinct C scores are at most O(p) from shared singleton features. Hence the sum of k C scores has variance k+O_k(p). The event all C exceed h+O(1/h) implies a sum >=2k sqrt(L)+o(sqrt(L)). Sparse-vector Chernoff gives probability n^(-2k+o(1)), and if v<2k the O(n^v) embeddings contribute o(1). For disjoint pairs, after conditioning on finite endpoint edges the exterior sums factor, and the tilted lemma gives single-pair marked intensity

    N P(h(C-h)>x, G in I) -> exp(-x) P(N(0,1) in I).

For marks in any fixed continuity interval I, overlap estimates are unaffected by restricting marks. The mixed factorial moments establish the marked PPP on every fixed lower cutoff of the center score.

With x_c=h(C-h), the exact orientation projection scores are

    h(H_ij-h)=sqrt(1-tau^2) x_c
                +h^2(sqrt(1-tau^2)-1)+h tau G,
    h(H_ji-h)=sqrt(1-tau^2) x_c
                +h^2(sqrt(1-tau^2)-1)-h tau G.

Since h^2~4L and pL->lambda, the coefficients tend to 1,-lambda,sqrt(2lambda). It remains to justify removing the center truncation: above x_c>A union bound costs O(e^-A). For centers below -A, either orientation above a fixed cutoff implies |G| grows at least linearly in A with constant uniform in n (since h tau is bounded). Conditional on H_ij>h+x/h, the mark G is tight: its component orthogonal to H_ij is asymptotically Gaussian by the tilt lemma, while its projection along H_ij equals tau H_ij=O_P(1). Same for reverse. Multiplying by the bounded expected number of oriented exceedances and taking A->infinity shows no such low center qualifies whp. For the marked limiting PPP, identical truncation follows from integrability of exp(t|G|). Consequently mapping the process gives (1) and all upper order statistics with orientation partition, including multiplicities at lambda=0. For overlap between distinct qualifying unordered pairs (rather than centers), use the same sum Chernoff argument directly on any choice of orientation H per distinct pair, since their shared-singleton covariances remain O(p). This proves endpoint disjointness between distinct clusters.

The maximum intensity is the integral over x_c> x+lambda-t|g|, equal to e^-x E exp(-lambda+t|G|)=2 Phi(t)e^-x. Joint oriented maxima use E max(exp(-x-lambda+tG),exp(-y-lambda-tG)); splitting at G=(x-y)/(2t) gives the displayed cdf. Two qualifying orientations require x_c>x+lambda+t|G|, giving 2Phi(-t)e^-x; subtract from the total cluster intensity for singles. These disjoint regions of the marked PPP give independent counts. The normalized score error for X is uniformly o_P(1), so all conclusions transfer by continuity of threshold intensities.

## 5. Diverging orientation parameter

Now pL->infinity. Distinct underlying pairs still have overlap probability n^(-2k+o(1)) by the sparse-vector sum bound. A reversed pair has correlation rho=(4a^2+c^2)/sigma^2=1-p/(1+4p). Let K=(H_ji-rho H_ij)/sqrt(1-rho^2), computed on the common exterior. Despite rho->1 its coefficient vector is unit norm and perpendicular to H_ij; hence the tilt lemma applies. Conditional on H_ij>z=h+O(1/h), K is tight and H_ij-z=O_P(1/z). But H_ji>z+O(1/h) would require

    K >= z(1-rho)/sqrt(1-rho^2)
           -O_P(1/(z sqrt(1-rho^2))) -> infinity in probability,

since z sqrt(1-rho)~2sqrt(pL)->infinity. Thus the reverse joint tail is o(n^-2), even if pL grows more slowly than log log n (a plain exponential Chernoff bound would be insufficient at that rate). All overlap patterns containing both orientations are controlled by taking one per underlying edge; if the underlying pairs are disjoint the reversed component supplies o(n^-2) and other components factor. Disjoint ordered pairs have independent exterior vectors, tails ~exp(-x)/N; half the orientations belong to i<j, half to i>j, each with N choices. Mixed factorial moments prove independent unit-intensity upper PPP for the two classes, and endpoint disjointness. The standard change B(2N)=B(N)+log(2)/B(N)+o(1/B(N)) gives the equivalent oriented normalization.

## 6. Scope and novelty

This resolves the entire orientation-degeneracy transition in the range (S), including the previously overlooked sparse case where the effective sample size is N rather than 2N. It is a graph-dependent version of the classical Hüsler–Reiss mechanism, not a claim of novelty for the Gaussian max-stable law itself or the symmetric common-neighbor theorem. No claim below np^2≫log^3 n, where non-Gaussian moderate deviations and the conditional projection noise may require different normalization. The next frontier is the dense endpoint p->1, where conditional residuals of different high-degree rows become nearly identical and the fixed-supercritical independent-row proof is no longer uniform.
