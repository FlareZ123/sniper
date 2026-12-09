# Affine rigidity of polynomial Gram determinants, sharp volume–transfinite-diameter inequality, and global psh lemniscates

Agent 5, 2026-12-01. Analytic companion to [the unrestricted Veronese theorem](complete-shell-gram-symmetrization-agent5.md). Independent review and external priority pending; no additional verified-original count. The finite-degree equality theorem, its density extension, and the sharp Fekete–Leja capacity inequality follow from the same complex fiber compression. The capacity corollary also makes the earlier polynomial sublevel inequality a special case of a general logarithmic-growth psh inequality. It does not by itself prove the finite-positive-volume Fock inequality.

## 1. Sharp polynomial Gram inequality including all equality cases

Write mu_d=pi^(-d)dV in C^d, B_V for the centered ball of phase volume V, and
D_n(f)=det [integral z^alpha conjugate(z^beta) f(z)dmu_d / sqrt(alpha! beta!)]_{|alpha|,|beta|<=n}.
Assume n>=1, 0<=f<=1 is measurable with integral f=V>0 and integral |z|^(2n) f<infinity. Then

    D_n(f) >= D_n(1_{B_V}).

Equality holds exactly for the indicators (modulo null sets) of complex affine ellipsoids of volume V, that is, translates of A B_V for invertible complex linear A with |det A|=1. For n=0 the determinant is just V and every density is an equality case. A bound 0<=f<=M follows by dividing f by M and multiplying the determinant by M^(binom(n+d,d)).

Here is the extension of the earlier lex Gram–Schmidt comparison. In a complex line fiber write z=(w,u), a(u)=integral f(w,u)dmu_1(w), and replace f on that fiber by the indicator of the centered disk of phase area a(u); call the resulting density S_v f. For any one-variable polynomial of degree j with leading coefficient c, and any density 0<=g<=1 of mass a,

    integral |P|² g dmu_1 >= |c|² a^(j+1)/(j+1).

This is exactly the scalar Pólya sublevel bound integrated by layer cake: integral_{|P|²>t} g >= max(0,a-mu_1{|P|²<=t}). If j>=1 and c!=0, equality at a>0 forces a pure power P=c(w-w0)^j and g to be the disk indicator centered at w0. Indeed equality in the integrated bound forces equality of the sublevel area bound at a positive level, then the scalar rigidity proof in the earlier manuscript gives the pure power; strict bathtub gives the unique density of mass a. The j=0 constant case needs no rigidity.

Order the full monomial basis of total degree <=n in increasing lex order with w first. A polynomial with normalized leading w^j u^beta and earlier terms has w-degree at most j, and its coefficient Q(u) of w^j has the prescribed leading u^beta with only lex-earlier terms of degree <=n-j. The scalar inequality compares its norm on f to that of w^j Q(u) on S_v f, which is an admissible polynomial in the same monic class. Taking the minima and multiplying all Gram–Schmidt factors proves

    D_n(f)>=D_n(S_v f).

Gram matrices are positive definite since a nonzero polynomial cannot vanish on a set of positive Lebesgue measure. Minima in every monic class are attained by finite-dimensional orthogonal projection. The symmetrized density has finite 2n moment since each fiber minimizes the integral of the increasing radial weight (|u|²+|w|²)^n at fixed mass. For a bounded-support density the first symmetrization is a bounded set indicator; the earlier greedy moment convergence for sets proves the desired ball inequality. For an unbounded density truncate f to |z|<=R, apply the bounded result at volume V_R, and let R increase to infinity. Entrywise moment convergence follows from the finite 2n moment, and D_n(B_{V_R})->D_n(B_V) by the explicit ball entries. This proves the inequality for all stated densities.

To prove equality, first note the exact transformation law. Translation is unipotent on polynomials of total degree <=n. On each degree-j homogeneous block, the change induced by an invertible complex linear A has determinant (det A)^(j N_j/d), N_j=binom(j+d-1,d-1). This follows first for diagonalizable A by multiplying monomial eigenvalues and then for all A by polynomial continuity. Thus |det A|=1 preserves the Gram determinant as well as phase volume. These transformations map ball indicators to the asserted equality class.

Conversely, center the density at its barycenter and let C=V^(-1) integral z z* f dmu_d be its positive definite complex covariance (positive definiteness follows from positive mass and null hyperplanes). The volume-preserving linear whitening A=(det C)^(1/(2d)) C^(-1/2) makes the covariance a scalar positive matrix, without changing the determinant. Keep the notation f for this normalized equality case. For EVERY unit vector v, both determinant inequalities
D_n(f)>=D_n(S_v f)>=D_n(B_V)
must be equalities. In particular every positive Gram–Schmidt factor in the lex comparison must attain equality. Consider the last monomial w^n/sqrt(n!). Its minimizing polynomial P(w,u) has fixed leading w coefficient 1/sqrt(n!), and its coefficient of w^(n-1) is affine complex linear in u, because total degree <=n. Equality in the integrated scalar comparison forces, for almost every u with a(u)>0, both
    P(w,u)=(w-l_v(u))^n/sqrt(n!),
    f(w,u)=1_{|w-l_v(u)|²<a(u)}
almost everywhere in w. Here l_v(u) is affine complex linear: it is minus the w^(n-1) coefficient multiplied by sqrt(n!)/n. Thus the conditional centroid w given u is l_v(u).

The overall centroid is zero, so the constant part of l_v is zero. The cross covariance between w and u vanishes, since covariance is scalar. Writing l_v(u)=b u, this says b C_u=0, where C_u is the positive definite marginal covariance (in d=1 there is no u). Hence b=0. Consequently f=S_v f almost everywhere for every v. In particular f is an indicator, invariant in L1 under all rank-one complex phase rotations. Every unitary is a product of at most d such rotations by spectral diagonalization, so averaging over Haar probability shows f is radial almost everywhere.

If d>=2, write f(z)=g(|z|²) for a radial indicator. Invariance under one complex fiber symmetrization says that for almost every s=|u|²>0 the restriction of g to [s,infinity) is the indicator of an interval starting at s (by Fubini with radial measure s^(d-2)ds). Choose such s tending to zero. Since total mass is positive, these intervals for sufficiently small s are nonempty with a common overlapping positive-length portion, and their right endpoints must coincide, because the restrictions describe the same g on overlaps. Thus g is the indicator of [0,T] modulo null sets. Finite mass determines T. In d=1 the fiber itself is the disk. Undo whitening and translation to obtain precisely the complex affine ellipsoids. This establishes every equality case for every n>=1.

## 2. Bounded-support qualitative stability

For fixed d,n>=1,V>0,R<infinity, consider all the above densities supported in B_R of mass V (if this class is nonempty). For every epsilon>0 there is a positive gap above D_n(B_V) on the subclass whose L1 distance from every volume-V complex affine ellipsoid indicator is >=epsilon, provided that subclass is nonempty.

Otherwise choose an extremizing sequence of such densities. Weak-* sequential compactness of the unit ball of L-infinity(B_R) (L1 is separable) gives a limit 0<=f<=1 of mass V. All polynomial moments through degree 2n converge, so f is an equality density. By Section 1 it is 1_E for a volume-V complex ellipsoid E. Testing convergence against 1_E on B_R gives integral_E f_j -> V. Since f_j have mass V and lie between zero and one, their L1 distance to 1_E is 2(V-integral_E f_j)->0, contradiction. No uniform modulus over unbounded supports is claimed.

## 3. Sharp isoperimetric inequality for the Fekete–Leja transfinite diameter

For a compact K in C^d let delta(K) be its standard multivariate transfinite diameter: use the full unnormalized monomial list e_alpha=z^alpha, |alpha|<=n, of size M_n=binom(n+d,d); set L_n=sum_{|alpha|<=n}|alpha|=d n M_n/(d+1). Then delta(K)=lim_n max_{K^(M_n)} |det[e_alpha(z_j)]|^(1/L_n). Existence of this limit is Zakharyuta's theorem. For every compact K of positive phase volume V,

    delta(K) >= delta(B_V)
             = (d! V)^(1/(2d)) exp((1-H_d)/2),
    H_d=sum_{i=1}^d 1/i.

Equivalently

    mu_d(K) <= exp(d(H_d-1)) delta(K)^(2d)/d!.

For volume zero the displayed volume inequality is immediate. The constant is sharp, attained by balls and every volume-preserving complex affine image of a ball. No complete equality classification for the asymptotic capacity inequality is asserted; strictness of each finite-degree Gram determinant does not alone give strictness after the root limit.

Proof. Let Dhat_n denote the Gram determinant for the unnormalized monomials. It differs from D_n by the same positive factor for every set. Expanding the determinant and integrating the Vandermonde square over K^(M_n) gives exactly M_n! Dhat_n(K), by permutation expansion. Thus
    max_{K^(M_n)} |VDM|² >= M_n! Dhat_n(K)/V^(M_n)
                              >= M_n! Dhat_n(B_V)/V^(M_n).
The logarithm of the prefactor M_n!/V^(M_n) is O(M_n log M_n)=o(L_n). It remains to identify the ball root limit.

On B_V of radius R=(d!V)^(1/(2d)), normalized monomial squared norms are V d! R^(2l)/(l+d)!, l=|alpha|. Divide the monomial list by these norms' square roots. The sum of squared evaluation values of the resulting orthonormal list, on the whole closed ball, is bounded by
    (1/V) sum_{l=0}^n binom(l+d,d)=O_d,V(n^(d+1)).
Hadamard applied to the evaluation rows gives max |VDM|² <= Dhat_n(B_V) O_d,V(n^(d+1))^(M_n). Its logarithmic prefactor is again o(L_n). Hence the ball's transfinite diameter equals lim_n Dhat_n(B_V)^(1/(2L_n)). The preceding lower bound proves ball minimization.

For the explicit value, take logs of the diagonal unnormalized ball entries V d! alpha! R^(2l)/(l+d)!. Uniform Stirling with 0 log 0=0 gives
    log(alpha!)-log((l+d)!) = l sum_i (alpha_i/l)log(alpha_i/l)+O_d(log(l+2)).
The error sum over the monomial list is o(L_n). At each degree l, the uniformly sampled weak compositions alpha/l converge by Riemann sums to the uniform probability on the (d-1)-simplex. The continuous function sum theta_i log theta_i has mean 1-H_d (for d>=2 use the Beta(1,d-1) marginal and the beta-integral derivative; d=1 trivial). The weighted average across degrees, with weights l N_l, has the same limit. This gives log delta(B_V)=log R+(1-H_d)/2. The known complex affine scaling law for delta also follows from the polynomial change-of-basis determinant above: delta(AK)=|det A|^(1/d) delta(K). This proves sharpness.

## 4. General logarithmic-growth plurisubharmonic lemniscates

Let u be plurisubharmonic on C^d, with u(z)<=log^+|z|+O(1). Suppose that for every nonzero direction z,
    limsup_{|lambda|->infinity} [u(lambda z)-log|lambda z|] >= a
for a common finite constant a. (In particular uniform radial asymptotic u=log|z|+a+o(1) suffices.) Then for every real t,

    mu_d{u<=t} <= exp(2d(t-a))/d!.

The strict-sublevel version follows too. The constant is sharp, as shown by u(z)=log|z-z0|+a. More generally one can replace the directional lower bound by a comparison with the Robin function of any nonpluripolar compact, using the symmetric Robin comparison in DeMarco–Rumely Theorem 3.3; we only need the radial case here.

Proof. Take any compact K of positive volume contained in {u<=t}; the latter is Borel. Its pluricomplex Green extremal function G_K is the upper regularization of the supremum of psh functions with logarithmic upper growth and <=0 on K. Thus G_K>=u-t. Its projective Robin function
    g_K([z])=limsup_{|lambda|->infinity}(G_K(lambda z)-log|lambda z|)
is >=a-t at every projective direction. We use the precise known formula in DeMarco and Rumely, *Transfinite diameter and the resultant*, Proposition 3.1 (equivalently their equation (3.3), arXiv:math/0601109, https://arxiv.org/abs/math/0601109 and https://sites.math.northwestern.edu/~demarco/transdiam.pdf). It applies to every compact nonpluripolar K, in particular positive-volume K. With omega the normalized Fubini–Study form and T_K=omega+dd^c g_K, it states
    -log delta(K)= (H_d-1)/2 + integral g_K dnu_K,
    nu_K=(1/d) sum_{j=0}^{d-1} omega^j wedge T_K^(d-1-j).
The mixed Monge–Ampère measure nu_K is positive of total mass one, since g_K is bounded for nonpluripolar compact K and all currents are cohomologous to omega. Therefore delta(K)<=exp(t-a) exp((1-H_d)/2). In d=1 this is the usual Robin constant formula. Insert this upper bound in Section 3: mu_d(K)<=exp(2d(t-a))/d!. Inner regularity of Lebesgue measure, including if the Borel sublevel is unbounded, gives the result. For prescribed Veronese H, u=(1/k)log(sqrt(k!)||H||) has radial growth with a=0, recovering the exact polynomial sublevel bound; the earlier direct proof additionally supplies its equality rigidity without invoking this capacity theorem.

## 5. Relation to literature and scope

The existence of multivariate transfinite diameter, the known complex-ball value, and the Robin formula are prior literature; the capacity inequality in Section 3 is an immediate mathematical consequence of the new finite Gram inequality. Related but not identical is the relative Alexander–Siciak capacity/volume inequality for subsets of balls and Lelong-class lemniscates in Benelkourchi–Jennane–Zeriahi, *Polya's inequalities, global uniform integrability and the size of plurisubharmonic lemniscates*, arXiv:math/0402096 (https://arxiv.org/abs/math/0402096). Its capacity normalization and hypotheses differ from the Fekete–Leja isoperimetry here. An initial targeted search found the cited Robin and determinant formulas but did not locate the exact sharp absolute volume bound for Fekete–Leja capacity, nor the finite-degree affine equality theorem. This is not a priority certification. Independent reviewers should check earlier multivariate Pólya/volume-capacity literature before any novelty or original-problem-count claim. The density equality theorem and the general psh inequality have rigorous proofs above; the finite-volume unrestricted Fock problem beyond the established sufficiently-small-volume range remains open.
