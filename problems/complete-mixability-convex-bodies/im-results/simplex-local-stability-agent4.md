# Local stability of simplex mixability via projective harmonic analysis

Agent 4 — 2026-12-03. Analytic companion to Wang OP5; independent review and external priority not established.

## 1. Statements

Let S be a full-dimensional d-simplex with d>=2, m=d+1, centroid b, and U_S its uniform probability law.

**Theorem 1 (fixed-support stability at the sharp threshold).** There is epsilon_S>0 such that, if a probability law on S has density 1+g with respect to U_S, with

    ||g||_infinity <= epsilon_S,  integral g dU_S=0,
    integral x g(x) dU_S(x)=0,

then it is n-completely mixable for every integer n>=d+1.

The same statement holds on a barycentric simplex for every Dirichlet law with positive integer parameters alpha_1,...,alpha_l, with threshold n>=sum alpha_i and density measured relative to that Dirichlet law. This follows by grouping the squared coordinates in the proof.

**Theorem 2 (moving-support stability one above the threshold).** Translate S to have centroid zero. There is eta_S>0 such that every positive-volume measurable set C with centroid zero and

    (1−eta_S) S subset C subset (1+eta_S) S

up to null sets has U_C n-CM for every n>=d+2. Convexity of C is unnecessary. More generally, for a probability measure mu=(1−s)U_S+s sigma of mean zero with sigma supported in (1+eta_S) S, sufficiently small s (uniformly in sigma) suffices for all n>=d+2. In particular every sufficiently small bounded relative density perturbation of U_S, even with a shifted centroid, is n-CM for all n>=d+2.

Theorem 1 is sharp in its support-fixed, centroid-preserving setting. For a law whose support is the whole simplex, n=d+1 requires the centroid to equal the simplex centroid (the coordinate-wise vertex support condition forces every barycentric mean >=1/(d+1)). Theorem 2 does not settle n=d+1 for general nearby convex bodies.

The proof combines the earlier Fourier tight-frame construction with a new harmonic non-annihilation argument valid for every frame size, and a compact-power Fredholm inverse. It is not necessary to assume that the frame coupling has a Lebesgue density on the full affine constant-sum slice.

## 2. Fourier frame and marginal operator

Use barycentric coordinates x=(x_0,...,x_{m−1}), x_j>=0, sum x_j=1. If U is Haar on the unitary group U(m), each fixed unit vector Uv is uniform on the complex unit sphere; its squared moduli have the uniform simplex law, by normalizing independent complex Gaussian coordinates.

For any N>=m let z_i=exp(2 pi i sqrt(−1)/N), 0<=i<N (here i in the exponential denotes the integer index and sqrt(−1) the imaginary unit), and

    v_i = (1,z_i,z_i^2,...,z_i^(m−1))/sqrt(m).

The Fourier identity gives sum_i v_i v_i^*=(N/m)I. Hence the N random vectors x_i of squared moduli of Uv_i have constant sum (N/m,...,N/m).

Work initially on complex projective space P=CP^(m−1) with invariant probability lambda: a unit vector modulo global phase. Randomly permute the N rotated frame lines to obtain an exchangeable tuple (L_1,...,L_N), each lambda distributed. Define

    P f(u) = E[f(L_2) | L_1=u],    T = I+(N−1)P.

(The operator P and projective space P are distinguished by context.) It is a Markov contraction on L^infinity and L^2, selfadjoint on L^2 by exchangeability, and

    <f,Tf> = (1/N) E |sum_i f(L_i)|^2.

Thus T is positive on L^2. The operator P is a finite average of fixed-angle operators P_rho, one for each ordered pair of distinct frame lines, where rho=|<v_i,v_j>|. The conditional distribution defining P_rho is the invariant probability on the projective lines at inner-product magnitude rho with a given line. To justify the average, the hidden permutation is uniform even conditional on L_1=u since each rotated frame line has the same Haar marginal. All rho<1: the first two coordinates of distinct Fourier frame columns preclude their proportionality.

## 3. Exact harmonic kernel

The standard complex spherical-harmonic decomposition gives

    L^2(CP^(m−1)) = orthogonal direct sum_{k>=0} H_(k,k),

where H_(k,k) is the space of restrictions to the unit sphere of complex harmonic polynomials bihomogeneous of degree (k,k) in z and conjugate z. These subspaces are irreducible, mutually inequivalent U(m) representations. For references see the complex harmonic decomposition in W. Rudin, *Function Theory in the Unit Ball of C^n* (Springer 1980), and M. Mohammadpour and S. Waldron, *Complex spherical designs from group orbits*, [JCTA paper](https://www.sciencedirect.com/science/article/abs/pii/S0021904524000339), Section 2; their definitions include this irreducible decomposition. One can also obtain completeness directly by decomposing each bihomogeneous polynomial into harmonic components and powers of |z|², then using density of the phase-invariant polynomials. Since P commutes with the U(m) action, Schur's lemma makes T a scalar on each H_(k,k).

On constants T=N. On H_(1,1), every function has form u^*Au with tr A=0; by the tight-frame identity its sum over the tuple is zero, so T=0 there.

**Non-annihilation in every degree k>=2.** Choose real orthonormal vectors a,b in the span of e_1 and (e_0+e_2)/sqrt(2), which is available because m>=3:

    a = cos(phi)e_1 + sin(phi)(e_0+e_2)/sqrt(2),
    b = −sin(phi)e_1 + cos(phi)(e_0+e_2)/sqrt(2),

where 0<phi<pi/4. The polynomial

    F_k(u) = ((a^*u) overline(b^*u))^k

is bihomogeneous of degree (k,k) and complex harmonic: every term of sum_j partial_{u_j} partial_{bar u_j} differentiating these two orthogonal linear factors includes the common factor a^*b=0. Thus F_k lies in H_(k,k).

For a Fourier frame column with z_i=e^(i theta_i),

    (a^*v_i) overline(b^*v_i)
      = m^(-1)[sin(phi)cos(phi) cos(2theta_i)
                    + sqrt(2)(cos²(phi)−sin²(phi)) cos(theta_i)].

The trigonometric polynomial on the right has strictly positive Fourier coefficients at frequencies ±1 and ±2 and zero elsewhere. All Fourier coefficients of its kth power are nonnegative. Its constant coefficient is strictly positive for every k>=2: for even k use pairs of frequencies (+1,−1); for odd k>=3 use (+1,+1,−2) and then such pairs. Summing over the N roots of unity selects the frequencies divisible by N, so sum_i F_k(v_i)>0. It follows by continuity that sum_i F_k(Uv_i) is nonzero on an open positive-Haar-measure set of U. The quadratic form above gives <F_k,T F_k>>0. Since T is scalar on this irreducible space, that scalar is strictly positive.

Consequently

    ker_{L^2} T = H_(1,1).                         (1)

This proof works for every N>=m, including N=m (an orthonormal basis), not just prime dimensions or frame sizes.

## 4. Compactness of the squared Markov operator on L^infinity

For any two fixed magnitudes 0<=rho,sigma<1, the two-step operator P_rho P_sigma has an integrable density kernel with respect to lambda, depending only on the inner-product magnitude of the start and end lines.

Here is a direct proof. Choose representative u=e_0 of the initial line and a representative v of the first line with <u,v>=rho. Given v, represent the next line by

    w = sigma v + sqrt(1−sigma²) xi,

where xi is uniform on the complex unit sphere in v-perp. This produces the invariant fixed-angle law (global phase of w is irrelevant, and uniform xi includes all its phases). Thus

    <u,w> = rho sigma + sqrt((1−rho²)(1−sigma²)) Z,

where Z is a first complex coordinate of a uniform sphere in C^(m−1), up to a harmless unit-modulus factor. Since m−1>=2, Z has an absolutely continuous planar density on the unit disk (indeed proportional to (1−|z|²)^(m−3) in its interior). Hence |<u,w>|² has an absolutely continuous density on [0,1]. The joint construction is invariant under the stabilizer of the starting projective line, whose orbits are exactly those with fixed |<u,w>|. The Haar projective law has strictly positive density (m−1)(1−t)^(m−2) on 0<t<1 for t=|<u,w>|². Disintegration by this coordinate proves absolute continuity with an L^1 kernel K_u(w) relative to lambda. The same conclusion holds when rho or sigma is zero; the coefficient of Z is still positive.

By unitary invariance K_u is a rotate of one fixed integrable kernel. The map u -> K_u is continuous in L^1: translation of an L^1 function under a continuous compact group action is L^1-continuous, as follows by approximation by continuous functions; the kernel is invariant under the stabilizer and local representatives can be chosen continuously. Therefore for ||f||_infinity<=1,

    |(P_rho P_sigma f)(u)−(P_rho P_sigma f)(u')|
         <= ||K_u−K_u'||_1.

The image of the unit ball has continuous versions that are uniformly bounded and equicontinuous. Arzela–Ascoli implies compactness into C(P), and hence into L^infinity(P). The finite sum P² of these two-step operators is therefore compact on L^infinity. No bounded one-step density or L²-to-L^infinity bound is asserted.

## 5. Bounded inverse and exact reweighting

Let E be the closed subspace of complex L^infinity(P,lambda) consisting of functions orthogonal in L² to constants and H_(1,1). It is invariant under P by selfadjointness and the spectral calculation in Section 3. On E, T is injective by (1).

Also, for each scalar t, I+tP on E is Fredholm because it has the two-sided parametrix I−tP modulo compact operators:

    (I+tP)(I−tP)=I−t²P².

Here use the standard Atkinson theorem; compactness holds on E because E is closed and invariant. The index is zero by continuity along t from 0 to N−1. Hence T on E is surjective, and the bounded inverse theorem gives a finite constant C_(m,N) with

    ||T^(-1)G||_infinity <= C_(m,N) ||G||_infinity,   G in E.

For a real-valued G the solution is real, since conjugation commutes with T and the solution in E is unique.

Let g be a perturbation as in Theorem 1 and lift it to

    G(u)=g(|u_0|²,...,|u_(m−1)|²).

Its Haar mean is zero. It is orthogonal to H_(1,1): diagonal quadratic terms give the specified barycentric moment conditions, and off-diagonal terms integrate to zero by invariance of G under independent coordinate phases. Thus G in E. Set f=T^(-1)G. For ||g||_infinity<=1/(2N C_(m,N)), reweight the exchangeable rotated-frame probability measure by the nonnegative function

    1+sum_i f(L_i).

It integrates to one since f has mean zero, and is bounded below by 1/2 almost surely. For each slot, conditioning on L_i=u shows its new marginal density relative to lambda is exactly

    1+f(u)+(N−1)P f(u)=1+G(u).

Pushing each line forward by squared moduli gives the required density 1+g on the simplex. The deterministic sum is unaffected by reweighting. This proves Theorem 1 for each fixed N>=m.

To make the tolerance uniform for all N>=m, take the minimum over m,m+1,...,2m−1. Every integer N>=m is a sum of integers from this finite set (divide by m and absorb the remainder into one summand). Concatenating independent complete mixes proves the asserted common tolerance. Invariance under affine transformations gives the result for every simplex S.

For positive integer Dirichlet parameters, group the m=sum alpha_i squared coordinates into blocks of sizes alpha_i. The grouped Haar marginal is the specified Dirichlet law. For G depending only on the grouped norms and preserving their mean, off-diagonal quadratic moments vanish by phase symmetry; within each block the diagonal moments are equal by coordinate permutation symmetry, and their sum is zero by the grouped moment condition. Hence G again belongs to E and the same proof applies. The case m=2 is simply the interval and already covered by [local stability](local-stability-agent4.md); there is no nontrivial dimension-zero issue.

## 6. Moving support: n>=m+1

Normalize S to centroid zero. For any x in S, −x/(m−1) belongs to S: in standard barycentric coordinates the corresponding point has coordinates (1−x_j)/(m−1). Thus for N>=m+1 and small fixed eta>0,

    −(1+eta)S/(N−1) subset int S,

with a uniform positive Euclidean distance to the boundary for each N, since (1+eta)(m−1)/(N−1)<1. Choose eta, for example, less than 1/(2(m−1)).

Let mu=(1−s)U_S+s sigma be centered, sigma supported in (1+eta)S; for s>0, sigma is centered as well. Choose a small centered Euclidean ball B so that −x/(N−1)+B subset S for all x in that support. Draw X~sigma, and independently draw N−1 random vectors Z_j each uniform on B with sum zero (common random rotation of a regular polygon works for all N−1>=2). Put Y_j=−X/(N−1)+Z_j. Each Y_j lies in S, the tuple (X,Y_1,...,Y_(N−1)) sums to zero, and the common companion marginal has a Lebesgue density H bounded by 1/vol(B), with mean zero. Permuting this tuple gives a zero-sum packet with one-slot law

    nu = sigma/N + (N−1)H dx/N.

Use weight Ns of this packet. The remaining marginal density on S is

    p = [(1−s)/vol(S)−(N−1)s H]/(1−Ns).

For s sufficiently small it is nonnegative, integrates to one, is centered, and relative to uniform its L^infinity distance from 1 is bounded by

    ((N−1)s/(1−Ns))(1+vol(S)/vol(B)).

Theorem 1 supplies an N-mix for this residual law. Mixing with the packet realizes mu exactly. Take the minimum s tolerance over N=m+1,...,2m+1 and concatenate to obtain one tolerance for all N>=m+1.

For the moving set C in Theorem 2, use the inner scaled reference (1−eta')S. Its uniform law is a constant-density component of U_C with mass at least ((1−eta')/(1+eta'))^d, and the outer remainder is centered. After rescaling, the support lies in ((1+eta')/(1−eta')) S. Choose eta' small enough for both the support containment and the uniform shell-mass tolerance just established. This proves Theorem 2.

Finally suppose a probability law on S has density between 1−epsilon and 1+epsilon relative to U_S, but its centroid b' differs from the centroid b=0 of S. Then |b'|<=epsilon max_{x in S}|x|. Since S contains a centered ball, for some constant c_S, the translated inner simplex S'=b'+(1−c_S epsilon)S lies in S and S lies in b'+(1+c_S epsilon)S, for all sufficiently small epsilon. To see the first inclusion, b' belongs to c_S epsilon S; the second follows similarly from −b' belonging to c_S epsilon S. The target law dominates (1−epsilon)(1−c_S epsilon)^d U_{S'}, so it decomposes into this large uniform component plus a remainder with centroid b'. Translate and rescale to apply the shell-mass result. This proves the final density-perturbation assertion for shifted centroids.

## Scope

The non-annihilation proof uses the first three Fourier frequencies and works for all frame sizes. The Banach inverse is qualitative; explicit stability radii and the n=d+1 moving-support boundary case remain open. No general OP5 resolution or verified original-problem count increment. Independent proof review and external priority assessment are needed. The use of projective harmonic representations and the Fredholm theorem is standard; their combination with the frame non-annihilation argument and marginal reweighting is the new approach here.
