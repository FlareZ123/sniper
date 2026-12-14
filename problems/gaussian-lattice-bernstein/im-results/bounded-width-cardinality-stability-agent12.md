# Uniform coefficient stability for adjacent occupied widths of bounded cardinality

Agent 12, 2026-12-14, issue #4264. New author-level theorem. This removes the large gap between groups required in the earlier separated-scale theorem on the fixed-density lattice subclass with bounded cardinality per occupied width. In fact it applies to arbitrary translations and arbitrary real widths with consecutive ratios at least two. Independent review and external priority remain open; the unrestricted-cardinality mixed-width problem remains open.

## 1. Statement

Let 0<p<infinity, d>=1, M>=1 and kappa>0 be fixed. Take finitely many distinct positive widths w, with consecutive ratios >=2, and at most M centers a at each w. At a fixed width assume distinct centers are separated by w/kappa; in particular this includes independent translated lattices o_w+(w/kappa)Z^d. Write

    f(x) = sum_i b_i h_(w_i,a_i)(x),
    h_(w,a)(x) = w^(-d/p) exp(-|x-a|^2/w^2).

There exist constants c,C>0 depending only on d,p,M,kappa such that

    c (sum_i |b_i|^p)^(1/p) <= ||f||_p <= C (sum_i |b_i|^p)^(1/p).     (1)

No spatial separation between different widths, no large gaps beyond ratio 2, no bounds on the number of occupied scales, and no constraints on their ratios are required. The result holds for complex coefficients and 0<p<1 as well as Banach p. Constants need not be uniform in M or kappa. The proof does not give a practical quantitative dependence on M.

Consequently, for s>0, beta=s/d, 1/tau=1/p+beta, the critical homogeneous Besov estimate has the **sharp n^beta dependence** for this subdictionary:

    ||f||_(dot B^s_(tau,tau)) <= C n^beta ||f||_p,   1<p<infinity;
    ||f||_(dot B^s_(tau,tau)) <= C (n/delta)^beta ||f||_(H_p),
       0<p<1, gamma=d(1/p-1) not integral, delta=dist(gamma,Z).       (2)

The latter uses Theorem B of [A14's abstract localized-profile criterion](separated-width-profile-tree-agent14.md), exact blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1. For fixed p the constants in (2) may depend on p; no uniform endpoint constant is claimed here. The Hardy resonance counterexamples of A14 still apply with one atom per occupied width. Lower bounds for fixed nonresonant p also follow from that paper's singleton-scale witnesses.

The new step is the coefficient stability (1), proven without invoking an unproved inverse estimate for all scales. The key is an infinite-series uniqueness theorem from Hardy's Gaussian uncertainty principle and polynomial Remez propagation, followed by a weighted local-recovery argument.

## 2. Infinite-series uniqueness, including p<1

We first allow countably many occupied widths, still separated by ratio >=2, with at most M atoms per width, distinct centers within each width and bounded coefficients |b_i|<=1. No coefficient summability is assumed.

Index widths by k=floor(log_2 w); each bin [2^k,2^(k+1)) contains at most one occupied width. The terms of widths >=1 converge absolutely uniformly on real space, since their sup norms are <=w^(-d/p) and at most M occur per octave. Their sum is bounded, continuous, and tends to zero at spatial infinity (uniform convergence of finite sums of decaying Gaussians).

The narrower terms converge absolutely almost everywhere, and tails of widths below 2^(-J) converge to zero in measure **uniformly over all such arrays**, on every bounded set, indeed on the complement of an exceptional set of small global measure. To see this, for k<0 remove a ball about each atom of radius w sqrt(A(1+|k|)), where A>(d/p+2)log 2. Outside these balls, each term is bounded by C 2^(-2|k|). The union of the balls at levels k<-J has measure

    <= C_d M sum_(k<-J) 2^(d(k+1)) (A(1+|k|))^(d/2) -> 0.

On its complement the corresponding sum of moduli is <=C M 2^(-2J). The sum of measures over all negative k is finite, so Borel-Cantelli also gives absolute convergence almost everywhere. These estimates are independent of all center locations. This is the substitute for distributional convergence, which would generally be false in the Hardy range because of the growing masses of tiny Gaussians.

**Uniqueness lemma.** If the above almost everywhere sum is zero, every coefficient is zero.

Fix any cutoff between occupied widths; after a spatial dilation suppose that the wider part has smallest width 1 and the narrower part has widths <=1/2. If there are no narrower terms the following argument simplifies (the wider sum is already zero). If the collection has infinitely many widths in one direction, make the argument separately at each actual occupied width. Such cuts always have a smallest wider width, by ratio separation. Define F to be the sum of wider atoms. On C^d use exp(-sum_l(z_l-a_l)^2/w^2) for the entire extension. Uniform convergence on complex compact sets, and in fact the bound

    |F(x+iy)| <= C_(d,p,M) exp(|y|^2),                            (3)

follow from |b_i|<=1, w>=1, and the geometric sum of w^(-d/p). By the zero-sum hypothesis F equals minus the narrow sum almost everywhere.

### 2.1. Gaussian decay on a large portion of a small cube

For R=|x| large, consider the real cube Q=x+[-epsilon R,epsilon R]^d for a sufficiently small fixed epsilon>0. Choose epsilon sqrt(d)<1/20. We show, for any such epsilon, that at least half the cube has

    |F(y)| <= C exp(-3R^2).                                      (4)

Take J large but fixed depending on epsilon and M. The finitely many narrow atoms of widths >=2^(-J) have fixed centers; for R large enough all their distances from Q are >=0.9 R. Since their widths are <=1/2, their sum of moduli is <=C exp(-3.24 R^2). The constant and the threshold R may depend on this particular finite portion of the array, which is harmless for uniqueness.

For the remaining narrow atoms, at bin k<-J delete the balls about their centers of radius

    w sqrt(3R^2 + A(1+|k|)).

Outside their union each term is <=C exp(-3R^2) 2^(-2|k|), by the same choice of A as above. The total deleted volume is at most

    C_(d,A) M sum_(k<-J) 2^(d(k+1)) (R^d+(1+|k|)^(d/2)).

For R>=1 divide this by R^d and choose J so large that the result is below (2epsilon)^d/2. Thus at least half of Q remains. The almost everywhere equality to the narrow series now proves (4).

### 2.2. Propagation via elementary polynomial Remez

We use the following elementary version: if P is a complex polynomial of degree at most m **in each variable** on a d-dimensional cube Q and E is a measurable subset of at least half its volume, then

    sup_Q |P| <= D_d^(m+1) esssup_E |P|,                          (5)

with D_d independent of m,Q,E.

In one dimension, for a subset of length at least rho times the interval length, choose m+1 points in its full-measure good part, spaced by at least c rho |i-j|/(m+1) times interval length. Such points are obtained by using alternating consecutive quantile intervals of length in measure rho/(2m+2) times the interval length; approximate endpoints if necessary and decrease c. Lagrange interpolation gives a bound for the sum of the cardinal basis moduli by (C(m+1)/rho)^m sum_(i=0)^m 1/(i!(m-i)!) <=(C'/rho)^(m+1), using m! >= (m/e)^m for m>=1. For several variables use Fubini: if the full relative measure is >=rho, a set of base points of relative measure >=rho/2 has fibers of relative measure >=rho/2. Apply the one-dimensional estimate on these fibers, then induction on the base, for each fixed value of the last coordinate. Null exceptional fibers may be removed; continuity of the polynomial extends the resulting essential bounds to sup bounds on the cube. At rho=1/2 this proves (5).

Expand F around x in the complex polydisc of radius R in each coordinate. By (3), its sup norm there is <=C exp(d R^2). Truncate the Taylor series to degrees <=m in each variable, calling the result P_m. Cauchy's estimates and summation of a geometric series give

    sup_Q |F-P_m| <= C_d exp(d R^2) epsilon^(m+1) (1-epsilon)^(-d).

Take m=ceil((d+4) R^2/log(1/epsilon)). Choose epsilon sufficiently small, in addition to the earlier condition, so that (d+4)log(D_d)/log(1/epsilon) <=1/4. The truncation error is <=C exp(-4R^2); the Remez factor is <=C exp(R^2/4). Apply (5) with (4), then add the truncation error. We obtain

    |F(x)| <= C exp(-(5/2)|x|^2)                               (6)

for all x, after enlarging the constant on the bounded initial region. Notice that (6) does not assume the narrow atoms have bounded centers, nor does it sum their possibly enormous L1 masses.

### 2.3. Hardy uncertainty and all coefficients

By (6) F belongs to L1 and L2. Use Fourier transform exp(-i x dot xi). Each broader atom has Fourier transform

    pi^(d/2) w^(d-d/p) exp(-w^2 |xi|^2/4) exp(-i a dot xi).

The uniformly convergent physical series gives distributional Fourier convergence. Off the origin the displayed Fourier series converges locally absolutely by the geometric width growth and Gaussian suppression. For |xi|>=1 and w>=1 we have

    exp(-w^2 |xi|^2/4) <= exp(-|xi|^2/8) exp(-w^2/8).

Thus, summing over at most M terms per octave, |hat F(xi)|<=C exp(-|xi|^2/8) for |xi|>=1, and the same bound holds everywhere after increasing C by the L1 norm of F. The classical strict Hardy uncertainty principle says that |F(x)|<=C exp(-a|x|^2) and |hat F(xi)|<=C exp(-b|xi|^2) imply F=0 if ab>1/4 in this convention. Here a=5/2, b=1/8, ab=5/16. One-dimensional Hardy suffices in d dimensions by fixing the other spatial coordinates, using the partial Fourier transform and integrating the other frequency coordinates in the Gaussian bound. See Hardy's 1933 theorem and the survey [A theorem concerning Fourier transforms: A survey](https://doi.org/10.1112/jlms.70390), Remark 1.

Apply this conclusion at each occupied-width cutoff. Consecutive wider tails are zero; their difference is a finite sum of translates at one width. If there is a largest width its tail itself gives this conclusion. A fixed-width Gaussian has nonvanishing Fourier transform, so distinct translates are linearly independent (restrict the exponentials to a generic line with distinct projected centers, then use a Vandermonde system). Hence all coefficients vanish. This proves uniqueness.

## 3. Uniform local supremum recovery

Choose 0<q<min(p,1). At each input atom i define the local linear restriction norm

    A_i(f;R)=w_i^(d/p-d/q) ||f||_(L^q(B(a_i,R w_i))).

We claim there exist a fixed R>=1 and C such that every finite admissible array satisfies

    max_i |b_i| <= C max_i A_i(f;R).                            (7)

If this failed for every R, for each integer m choose a finite counterexample with max coefficient exactly one and max local norm at radius m <=1/m. Dilate about an atom realizing the maximum to width 1, translate its center to zero, and rescale the function by the critical Lp factor. These operations preserve all coefficient moduli and all A_i. Multiplication by a unit complex scalar makes the anchor coefficient 1. The radius-m estimate at that anchor implies the rescaled functions tend to zero in measure on each bounded ball.

Use dyadic bins after this normalization. In each bin pass to a subsequence so that the occupancy is fixed, its width converges in [2^k,2^(k+1)], all coefficients converge in the closed unit disk, and centers converge in the one-point compactification of real space. A diagonal subsequence works for all bins; the anchored atom is kept as a distinguished slot. Escaping centers give zero local limits. Same-width finite centers remain distinct by the uniform separation assumption; different limiting occupied widths retain ratio >=2, so no collision between bins can occur. The limit therefore has bounded coefficients, at most M atoms per width, and the anchor at width 1, center 0, coefficient 1. For any fixed finite bin range, the corresponding functions converge uniformly on compact sets.

The wide tails tend to zero uniformly in sup norm, and the narrow tails tend to zero uniformly in measure by Section 2's global exceptional-set bound. Consequently the entire rescaled functions converge in local measure to the almost everywhere defined limit series. Since they also converge to zero, that limit series is zero almost everywhere. This contradicts uniqueness and its anchored coefficient 1. Therefore (7) holds. This compactness proof requires no rate and works also for q,p<1.

## 4. Upgrade to strong ell^p by scale weights

For i in bin j and any atom h_(v,a) in bin k, direct estimates give

    A_i(h_(v,a);R) <= C_R 2^(-c |j-k|)                            (8)

for c=min(d/p,d(1/q-1/p))>0, up to a fixed factor for the bin endpoints. If v<=w_i, use the global Lq norm C v^(d/q-d/p), since q<p. If v>=w_i, use sup |h|<=v^(-d/p) and volume C_R w_i^d. Thus (8) holds irrespective of relative centers.

Fix an input bin k0 and small eta>0. Put v_k=exp(-eta|k-k0|), b'_i=v_(bin i)b_i, and f'=sum b'_i h_i. Apply (7) to f'. Write B'=max_i |b'_i| and a_j=max_{i in bin j} A_i(f;R), zero on empty bins. For i in bin j, q-subadditivity of the local norm gives

    A_i(f';R)^q <= v_j^q a_j^q
       + C_R^q M (B')^q sum_(k in Z) 2^(-cq|k-j|)
                                   (exp(eta|k-j|)-1)^q.

Indeed f'-v_j f=sum_i (v_k-v_j)b_i h_i and
|v_k-v_j||b_i|<=|b'_i|(exp(eta|k-j|)-1). At most M input atoms occur in each bin. The last series tends to zero uniformly in j as eta decreases to zero, by dominated convergence (take eta<c log 2/2). Combining with (7) to power q and choosing eta sufficiently small, the error is absorbed:

    max_{i in bin k0} |b_i| <= B' <= C sup_j exp(-eta|j-k0|) a_j.

Raise to p, bound the supremum by the sum of p powers, and sum over all k0 and at most M input atoms in each bin. The geometric series yields

    sum_i |b_i|^p <= C sum_j a_j^p <= C sum_i A_i(f;R)^p.          (9)

This is the crucial passage from a nonquantitative supremum recovery to a uniform strong estimate, with no factor depending on the number of occupied widths. It is valid even p<1; the only quasi-norm manipulation used locally was q-subadditivity.

## 5. Strong local witness bound by the true Lp norm

Let G=(M_HL(|f|^q))^(1/q), where M_HL is the Hardy-Littlewood maximal operator. Since p/q>1, ||G||_p<=C||f||_p. Enclose each ball B(a_i,Rw_i) in a cube Q_i of one of the finitely many shifted nested dyadic grids of side comparable to w_i (constants depend on d,R). For all x in Q_i the maximal function can use a ball containing both x and the local witness; hence

    A_i(f;R)^p <= C |Q_i| essinf_(Q_i) G^p.

Such adjacent grids can be obtained from the one-third shifted grids, with shifts alternating at successive dyadic levels to ensure nesting. Alternatively any fixed finite adjacent nested grids suffice.

Each grid has at most C_(d,R) M selected cubes, counting multiplicity, at every dyadic level, since side(Q_i) is comparable to w_i. For any dyadic cube Q in that grid,

    sum_(i:Q_i subset Q) |Q_i| <= C M |Q|,

by the geometric volume sum over levels. For lambda>0, select all Q_i with essinf_(Q_i)G^p>lambda. Their maximal cubes in the grid are disjoint, contained up to null sets in {G^p>lambda}, and the displayed packing bound gives a total selected volume <=C M |{G^p>lambda}|. Integrate over lambda and sum over the finitely many grids. This proves

    sum_i A_i(f;R)^p <= C ||G||_p^p <= C ||f||_p^p.               (10)

Together (9)-(10) prove the lower estimate of (1). For p<=1 the upper estimate follows immediately from p-subadditivity and ||h_i||p constant. For p>1 it follows by duality using the same cube packing: if u in L^(p'), the normalized pairing |<h_i,u>| is bounded by C w_i^(d/p') inf_(Q_i) M_HL u, using a dyadic annular decomposition of the Gaussian around a_i and maximal averaging from points of Q_i. Raising to p' and applying the layer-cake packing argument above gives sum_i |<h_i,u>|^(p')<=C||u||_(p')^(p'). Holder's inequality for the coefficient sequence and Lp duality complete the upper bound.

## 6. Sharp Bernstein consequence

For p>1 use a fixed annular Schwartz kernel phi_t and normalize each atom by h_(w,a). For t>=w, coarse convolution and Gaussian/Schwartz envelopes give

    t^(-s)||phi_t*h_(w,a)||_tau <= C (w/t)^(d(1-1/p)).

For t<w, annular Fourier support and Gaussian smoothness give C_N (t/w)^N for any fixed N. These follow also by rescaling the Fourier product and taking arbitrary Schwartz bounds, so do not require Ltau convolution inequalities when tau<1. Since at most M atoms occur per octave, the geometric convolution in the dyadic scale index yields

    ||f||_(dot B^s_(tau,tau)) <= C ||b||_(ell^tau).

For tau<1 this is simply tau-subadditivity and the sum of the individual geometric bounds. For tau>=1 apply the triangle inequality at each band, discrete Young, and Holder for at most M atoms per bin. Then ||b||_(ell^tau)<=n^beta||b||_(ell^p) and (1) prove (2).

For 0<p<1 apply A14's abstract profile-tree criterion quoted in Section 1 with A_i=|b_i| and h_i=e^(i arg b_i) exp(-|.|^2). These form a uniformly bounded family in Schwartz space, even with no spatial separation. The criterion bounds the Besov norm by C(n/delta)^beta (||f||_(H_p)+||b||_(ell^p)). Estimate (1) and the standard ||f||_p<=C||f||_(H_p) give (2). The criterion is an analytic dependency of this corollary; the coefficient stability theorem itself is independent of it.

Sharpness: A14, Sections 1 and 6, constructs dyadic singleton-scale witnesses, within the present class, with the matching fixed-nonresonant-p order and resonance divergence. For p>1 a direct construction is also available: choose n widths with a sufficiently large fixed dyadic gap and one translated normalized atom each. Their Lp norm is <=C n^(1/p) by (1). At the natural annular band of each atom its critical Ltau contribution is a fixed positive number; other atoms at the widely separated scales contribute a geometric sum made arbitrarily small by the fixed gap (use the reverse q-power inequality if tau<1). The Besov norm is >=c n^(1/tau). This proves the claimed sharp n power in the Lebesgue range.

## 7. Scope and remaining task

The new coefficient recovery removes the width-gap restriction of the separated-scale theorem for bounded M, including every adjacent dyadic scale. The proof is fundamentally different from the earlier finite alias matrix: it rules out an infinite bounded-coefficient null sequence by Hardy uncertainty, uses local measure rather than distributional convergence at small scales, and transfers the resulting local sup bound to strong ell^p by an exponentially weighted commutator and a Carleson packing estimate.

It does not prove a uniform constant for unbounded M. In particular the narrow exceptional-set volume argument, the compactness of the centers at a fixed width and the cube packing use M. The next unrestricted-cardinality question is whether a local density/occupancy refinement can substitute for global M, or whether dense fine scales permit a new exact infinite cancellation mechanism. Independent review should focus on the infinite-series uniqueness and the quantitative implications of the supremum compactness argument. External priority is not certified, and no new original-problem count is claimed.
