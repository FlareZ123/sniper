# General polynomial inputs and joint differential independence of residue classes

**Agent 118, 2026-12-12 UTC.** Author-level strengthening of [A36's exact all-degree Chowla–Chowla proof](../proof-agent36.md), blob e727877d3951408465f349e60ee4a628b02ab113. The [independent review](review-agent118.md) ACCEPTs the original exact pin. This companion retains all lower polynomial terms in exact Laplace kernels and proves joint independence, not merely differential transcendence of each separate series. It requires its own independent review and is not another original-solution count. A21 concurrently developed the stronger dM weighted theorem in [joint-polynomial-weights-agent21.md](joint-polynomial-weights-agent21.md), exact blob 9fbeeb8af58a2d507ed8adf5d44d2f3b26b9a8d6, independently ACCEPTed in my review. Sections 1–9 below are an alternative centered, unweighted proof developed independently before reading A21; the final section uses A21's weighted independence to derive a new sharp differential-relation classification. Eight strict Lean declarations accompany the alternative argument: [ChowlaPolynomial118.lean](../sims/ChowlaPolynomial118.lean), blob 849fdfacd23119766a4b78c56022905e713706d9, standard axioms only, not end-to-end analytic formalization.

## Theorem

Let P in Q[X] have degree d>=3 and positive leading coefficient. Fix M>=1. For a=0,...,M-1, define the series

    F_a(q) = sum_{n>=0, n≡a mod M} q^{P(n)}.

If needed use a fixed fractional power of q to interpret the rational exponents; only finitely many exponents are negative. Then the entire joint family

    { (d/dq)^k F_a : 0<=a<M, k>=0 }

is algebraically independent over C(q), indeed over C(q^(1/L)) for every positive integer L. In particular every nonzero complex periodic sequence c(n) yields a differentially transcendental series sum_{n>=0} c(n) q^{P(n)}. Any finite linearly independent collection of periodic sequences (take a common period) yields differentially algebraically independent series. If P is integer-valued on the allowed nonnegative inputs and the weights are indicators of a nonempty union of residue classes, replacing multiplicities by characteristic coefficients of nonnegative P-values changes only finitely many terms: P is eventually strictly increasing and tends to infinity. Hence the characteristic series is differentially transcendental as well.

This contains the 1984 Chowla–Chowla conjecture and the periodic quartic conclusion of Pak's Nov. 26, 2026 [preprint](https://hexagonmath.org/2611.01088v2), and extends the polynomial/periodic statement to every degree >=3. It also proves full joint independence of all residue classes for arbitrary modulus. The novel steps relative to A36 are a one-sided rotated contour analysis valid for both parities, a convergent kernel-integral treatment of lower terms, and prime-character isolation at a bounded total number of waves; the last dispenses with minimal-real-rate restrictions and permits a basis of all periodic directions.

## 1. Centering and the analytic parameter

Write D=d-1, alpha=d/D. First prove the theorem for a centered real polynomial

    P(x)=A x^d + sum_{j=1}^{d-2} a_j x^j,  A>0,

with no constant or degree d-1 term. The general rational case will follow by an exact rational translation and rescaling of the integer lattice (§9). A constant term contributes only a common nonzero algebraic monomial in q in the rational case.

Use a sufficiently small positive angle phi, chosen below, and a real variable R tending to +infinity. Put p=e^{i phi} R, q(p)=exp(-p^(-D)); choose |D phi|<pi/2 so |q|<1. The series are analytic along this ray and all the Fourier integrals below converge absolutely in x, since Re(p^(-D))>0 and A>0. Work first with derivatives in R.

For each residue a define Y_a(R)=F_a(q(p)) minus the half weight at n=0: explicitly Y_a=F_a(q(p))-1_{a=0}/2 since the centered P(0)=0. Thus Y_a is the sum of the positive-input terms plus half the zero input, and differs from F_a by a constant. For convenience write Y as a vector in C^M.

Periodize the piecewise analytic function g_p(x)=exp(-P(x)/p^D) for x>0 and 0 for x<0, with value 1/2 at zero, with period M. Its periodization and piecewise derivatives converge uniformly on compact intervals away from the single jump, by exponential decay. Dirichlet convergence of its Fourier series gives the exact symmetric partial-sum limit at every residue, including a=0 with the correct half-jump value. With Fourier column

    c_m = (M^(-1) exp(-2 pi i m a/M))_{a=0}^{M-1},    m in Z,

we obtain the vector identity

    Y(R) = c_0 I_0(R) + lim_{N→∞} sum_{m=1}^N (c_m I_{+,m}(R)+c_{-m} I_{-,m}(R)),        (1)

where

    I_0=integral_0^∞ exp(-P(x)/p^D) dx,
    I_{sigma,m}=integral_0^∞ exp(-P(x)/p^D+sigma 2 pi i m x/M) dx,   sigma=±1.

No unjustified absolute convergence of the separate half-line Fourier sums is claimed. Their endpoint constants will be summed by the symmetric limit, and the remaining kernels and waves will be absolutely summable.

Set

    rho_m=(2 pi m/(M d A))^(1/D),  T_m=A rho_m^d=C m^alpha, C>0,
    Phi_sigma(z)=e^{i phi}(-z^d+sigma i d z),
    s_j=D-j>=1,  gamma_{j,m}=-a_j e^{-i phi s_j} rho_m^j.

Under the exact change x=p rho_m z the positive x-axis becomes the ray arg z=-phi. The integrand (including dx) is

    p rho_m exp(R T_m Phi_sigma(z)) E_m(R,z) dz,
    E_m(R,z)=exp(sum_{j=1}^{d-2} gamma_{j,m} R^(-s_j) z^j).           (2)

The crucial centering property is s_j>=1, so at each fixed saddle and mode E_m tends to 1. The lower terms are not discarded: all identities below retain (2).

## 2. Rotated one-sided contour tree

For Phi_sigma the critical points satisfy z^D=sigma i and are simple; their critical values are e^{i phi} w_{sigma,j} with w_{sigma,j}=sigma i D z_j. At phi=0 their imaginary parts are pairwise distinct within each sign and their real parts are nonzero (unit-circle geometry as in A36). Choose phi>0 small enough that both properties persist and that no critical value has zero imaginary part. Such a choice avoids only finitely many angles. Also impose |D phi|<pi/2. The two sign families have disjoint critical values for odd d: equality w_{+,j}=w_{-,k} would give z_k=-z_j and hence, since D is even, incompatible Dth powers i and -i. For even d Phi_-(z)=Phi_+(-z); we will use a single tree and group the coincident rates.

For a fixed sign, lift each horizontal left ray from a critical value to its two inverse branches. They exist for the whole ray by properness and absence of another critical value there. At a simple critical point they have convergent expansions in ±sqrt(u). At large u their distinct sector directions are the d roots of e^(-i phi), i.e. theta_k=2 pi k/d-phi/d. Uniformly along the ray,

    |z(u)| <= C (1+u)^(1/d),   |sqrt(u) z'(u)| <= C                  (3)

on each critical inverse branch, by the square-root local model and derivative of the polynomial inverse at infinity. The same covering argument as A36 establishes a tree: label the d inverse roots on a left vertical line by the separated asymptotic sectors; monodromies around the d-1 critical values generate the transitive monodromy group of the connected punctured-plane covering and are the transpositions of the corresponding edge endpoints. The graph is connected with d vertices and d-1 edges, hence a tree. This also applies to the rotated phase.

For the endpoint branch lift the negative real ray Phi_sigma(z)=-u from z(0)=0. It is analytic near [0,∞) since the chosen ray contains no critical value. Its derivative K_sigma(u)=z_sigma'(u) is bounded; its initial derivative is

    K_+(0)=i e^(-i phi)/d,  K_-(0)=-K_+(0).

We also have

    |z_sigma(u)| <= C min(u, (1+u)^(1/d)),     u>=0.                (4)

The first bound follows from z(0)=0 and bounded K, the other from the polynomial inverse asymptotics. All branches admit compatible holomorphic neighborhoods of the ray, with the critical-branch half-power canceled where stated.

**Endpoint sector lemma.** For odd d the endpoint sector of each sign differs from sector 0. For even d>=4, the plus endpoint sector e differs from both sectors 0 and d/2.

Here are details, including the Stokes case that precludes simply taking phi=0 for one-sided even powers. At phi=0 and odd d no critical value is real. For sigma=+, writing z=r exp(i theta) on f_+(z)=-u gives

    d cos(theta)=r^D sin(d theta).

Initially theta tends to pi/2. If d=4k+1, the initial angle lies in (2 pi k/d,pi/2); if d=4k+3, it lies in (pi/2,2 pi(k+1)/d). Neither endpoint is possible at positive r, so the limiting sector is the indicated adjacent root direction, not 0. The minus endpoint is its conjugate at phi=0. Sector labels persist for small phi: continuation on every compact ray segment is continuous in phi, and for large u the separated roots at infinity give the labels uniformly in small phi.

For d=4k, at phi=0 the plus endpoint is exactly z=i r, since f_+(i r)=-r^d-d r is strictly decreasing from 0 to -infinity. No critical point lies on this branch and no negative-real critical value occurs. The sector is pi/2; it persists under small rotation, and is distinct from 0 and pi.

For d=4k+2>=6, at phi=0 f_+(i r)=r^d-d r decreases to -D at r=1, with simple critical point i. The endpoint lift approaches i as u increases to D. At u>D just beyond D, the two inverse branches near i have real leading displacements ±sqrt(2(u-D)/(dD)), because f_+''(i)=-dD. Their angles lie respectively in (2 pi k/d,pi/2) and (pi/2,2 pi(k+1)/d). Neither adjacent root-direction endpoint can be crossed by the imaginary-part equation; theta=pi/2 is impossible for u>D because r^d-d r>=-D on the positive imaginary axis. Thus the branches go to those two adjacent non-real sectors. For small nonzero phi, the target f_+(z)=-u e^(-i phi) bypasses -D. To justify the sector choice, fix a small interval [D-epsilon,D+epsilon] and a square-root coordinate disk at i containing precisely these two roots for targets in a disk at -D. Continuation from 0 to D-epsilon enters the disk on the lower imaginary branch by continuity. The rotated path stays in the target disk on this interval, avoids the branch point, and exits near one of the two branches at D+epsilon; it cannot switch to any other root because the two-root disk is isolated. Both outgoing branches have the non-real sector labels just proved. On [D+epsilon,U] no other critical value lies on the unrotated negative ray, so compact continuation preserves the chosen branch for small phi; at a sufficiently large U the asymptotic roots are uniformly separated, fixing its sector to infinity. This proves that either bypass choice yields e distinct from 0 and d/2. The d=2 obstruction is real (there are only two sectors), which is why the theorem assumes d>=3.

For fixed R,m, the integrand in (2) is entire in z, and has common primitive limits within each decay sector. The leading term -R T_m e^{i phi}z^d dominates all degree <=d-2 perturbations and the linear term along the small angular arcs joining a central decay ray to its inverse branches; arc lengths are O(|z|), while the integrand modulus decays like exp(-c |z|^d). The original ray arg z=-phi lies strictly inside sector 0 since its displacement from theta_0 is -D phi/d. Consequently the endpoint contour from 0 to its sector, followed by the unique tree path to sector 0, exactly gives I_{sigma,m}. This holds for the full lower-term integrand, not only its leading phase.

All selected critical values have negative real part. Prove this first with E_m=1 and parameter t=R T_m. Along the original ray the oscillatory linear term is purely imaginary, and the leading decay is exp(-t cos(D phi) r^d), so its integral is O(t^(-1/d)). The endpoint is O(t^-1). Each thimble integral has leading term e^{t e^{i phi} w_j} t^-1/2 times a nonzero constant from the square-root inverse. If some selected real part is positive, divide by the largest growth factor and t^-1/2; a nonzero sum of distinct pure oscillations would tend to zero, impossible by Cesaro frequency extraction. No real part is zero by the angle choice. This proves the claimed negativity on the actual paths, independently of lower terms. The geometry of these paths is used unchanged for the full integrand.

For odd d keep the two disjoint sign families of selected edges. For even d use the plus tree with arbitrary fixed orientations; let P_j and Q_j be the signed incidence chains of the paths e→0 and d/2→e. The reflection z→-z transforms the negative Fourier half-line integral to one along the negative real ray into the origin with phase Phi_+ and lower amplitude E_m(R,-z). Thus its path part is Q_j with this reflected lower amplitude; the endpoint piece is its own minus-branch endpoint. P and Q are linearly independent as chains: their boundaries in the free vector space on the sector vertices are v_0-v_e and v_e-v_{d/2}, linearly independent because all three vertices are distinct. This independence will prevent loss of antisymmetric residue directions in even degree.

Let the final finite rate labels be j, identifying coincident even-sign critical values. Write ell_j=-w_j for the unrotated negative critical values corresponding to these selected edges. We have

    |ell_j|=D,  ell_j in Q(zeta_(4D)),  Re(e^{i phi} ell_j)>0,
    lambda_{m,j}=e^{i phi} C m^alpha ell_j,                          (5)

all ell_j distinct in the final family. The individual rates (m,j) are distinct by modulus and value. The real parts are bounded below by c m^alpha for a uniform c>0.

## 3. Exact common coefficient algebra

We use A36's algebra with variable R. A scalar kernel K is admissible if it is holomorphic on an open connected neighborhood of [0,∞) and |K(v)|<=C e^{c v} on the nonnegative ray. Define

    L K(R)=R integral_0^∞ e^(-R v)K(v)dv.

Let Acal be finite sums of R^s L K with s in (1/(2d)) Z. It is closed under addition, multiplication and R differentiation. Indeed (LK)(LG)=R L(K*G), and the convolution kernel integral along the segment is holomorphic locally around the ray with exponential bound; differentiation gives (s+1)R^(s-1)LK-R^s L(vK). For I K(v)=integral_0^v K(t)dt,

    L(I^h K)=R^(-h) LK,   h>=0.                                    (6)

Every nonzero germ in Acal has a first nonzero power of R, i.e. equals R^s(c+o(1)) with c≠0. To prove this, group powers by their fractional part and align each group at the largest power using (6). The resulting admissible sum kernel either vanishes identically or has a first nonzero Taylor coefficient at 0, by the identity theorem; its normalized Laplace integral has leading term K^(h)(0)R^-h if its zero order is h. Taylor remainder and exponential kernel bound prove this directly. Distinct fractional groups have different leading exponents, so cannot cancel. No convergence of a general asymptotic expansion is assumed.

We will also use this elementary inclusion: any convergent power series in R^(-1/d) near 0 belongs to Acal. Group coefficients by their indices modulo d. For a convergent series sum_{n>=0} b_n R^-n, coefficients obey |b_n|<=C K^n, and the entire kernel sum b_n v^n/n! is of exponential type, with normalized Laplace transform exactly the series for R>K. Grouping the fractional powers proves the inclusion. Multiplication by an allowed rational power preserves it.

## 4. Lower terms: exact thimble kernels (no formal truncation)

Fix m and an oriented thimble, and write its two branches z_out(u),z_in(u). For J>=0 put

    B_J(u)=sqrt(u) [z_out(u)^J z_out'(u)-z_in(u)^J z_in'(u)].

It is holomorphic near zero: expand z^J z' using the local ±sqrt(u) branches, or differentiate the primitive z^(J+1)/(J+1). The difference keeps the half-integral singular term times an ordinary Taylor series. B_0(0)≠0. It is holomorphic near the full ray and from (3)

    |B_J(u)| <= C_0 C_1^J (1+u)^(J/d),       u>=0.                 (7)

This uniform-in-J bound also holds with constants on any compact complex neighborhood used for the common branches. For the reflected lower amplitude in the even case, insert a factor (-1)^J; all estimates are unchanged.

Expand (2) in the absolutely convergent exponential product with multi-index k=(k_1,...,k_{d-2}) in N^(d-2). Set

    K=sum k_j,   S=sum s_j k_j,   J=sum j k_j,
    b_k=prod gamma_{j,m}^{k_j}/k_j!.
    
Thus S>=K, J<= (d-2)K, and E_m=sum b_k R^-S z^J. After rescaling v=T_m u, the thimble contribution with its rate removed is exactly

    e^{i phi} rho_m T_m^-1/2 R
        sum_k b_k R^-S integral_0^∞ e^(-R v) v^-1/2 B_J(v/T_m) dv.

For each fixed m and R>0 the sum can be integrated absolutely: the absolute exponential product is bounded by exp(C_m (1+v)^((d-2)/d)), which is subexponential in v and hence integrable against e^-Rv (including the integrable half-power). Introduce the beta kernel

    C_{m,J}(v)=integral_0^1 [t(1-t)]^-1/2 B_J(tv/T_m) dt.

It is holomorphic near the ray (holomorphic dependence under an integrable weight). It obeys |C_{m,J}(v)|<=C_0' C_1^J (1+v/T_m)^(J/d). Convolution of the half-power integrand with v^-1/2 gives

    R integral_0^∞ e^-Rv v^-1/2 B_J(v/T_m)dv
         = (R^1/2/sqrt(pi)) L C_{m,J}(R).

Thus the exact amplitude is

    A_{0,m,j}(R) = (e^{i phi} rho_m T_m^-1/2 /sqrt(pi)) R^1/2 L C_m^*(R),
    C_m^*(v)=sum_k b_k I^S C_{m,J}(v),                             (8)

where the I^S move uses (6). For even reflected thimbles the b_k acquire (-1)^J.

We prove (8) defines a genuinely admissible kernel. For fixed m, on the real ray the S-fold primitive is bounded by the supremum of its kernel on [0,v] times v^S/S!, including S=0. By (7), |b_k I^S C_{m,J}(v)| is bounded by

    C_m [C_m(1+v)]^K v^S/(S! prod k_j!),

using J/d<=K. Since v^S/S!<=e^v, the sum is <=C_m exp(v+C_m'(1+v)), an exponential bound. On a compact neighborhood of any point of the ray, all branch kernels along the segments t v/T_m have uniform bounds C_K' C_K^J, and I^S has bound |v|^S/S! times that bound. The same factorial estimate proves normal convergence there. Thus the series defines a holomorphic kernel on a connected neighborhood of the ray. Its value at 0 equals C_{m,0}(0)=pi B_0(0)≠0 because S>=1 for k≠0. Absolute convergence under Laplace integration for sufficiently large R follows from the real-ray exponential bound; (6) and the beta identity prove (8) as an exact germ. For each m the germ may start at a mode-dependent R, but the original contour expression is defined for all R>=1 and satisfies the uniform estimates in §6; no common uniform threshold for (8) is needed.

In particular A_{0,m,j} belongs to Acal and for fixed m

    A_{0,m,j}(R)=a_{m,j} R^1/2(1+o(1)),
    a_{m,j}= e^{i phi} sqrt(pi) rho_m T_m^-1/2 B_0(0)≠0.

For even overlapping sign paths the reflected and unreflected amplitudes have exactly the same leading coefficient a_{m,j}; the lower terms only change the admissible kernel with positive vanishing-order corrections.

## 5. Lower terms: exact endpoint and zero-mode kernels, including conditional constants

The endpoint branch has z_sigma(0)=0 and bounded K_sigma=z_sigma'. Under v=T_m u the endpoint contribution is

    e^{i phi} (rho_m/T_m) L [sum_k b_k I^S (K_sigma(v/T_m) z_sigma(v/T_m)^J)](R).        (9)

The identity follows by the same exponential expansion and (6), without beta convolution. We now sum this exact expression over modes and signs with c_m,c_-m in (1). Here rho_m/T_m=M d/(2 pi m), independent of lower terms.

For k=0, split K_sigma(v/T_m) into K_sigma(0) plus remainder. The latter is O(v/T_m) on the real ray, since K is bounded and analytic at 0. Its weighted sum converges absolutely and normally near every point of the ray; it is O(v) there on the real axis. The constant contributions involve

    sum_{m>=1} (c_m-c_{-m})/m

times one common scalar because K_-(0)=-K_+(0). This vector series converges by summation by parts: c_m-c_-m is M-periodic with zero mean, hence bounded partial sums. Its limiting value is just a constant admissible kernel. This is precisely the symmetric Fourier partial-sum convention; no arbitrary rearrangement of this conditional part is made.

For k≠0 we have J>=1 (there is no j=0 term). For u=v/T_m, (4) gives two useful uniform bounds:

    rho_m |z_sigma(v/T_m)| <= C v/m,
    rho_m |z_sigma(v/T_m)| <= C (1+v)^(1/d).                       (10)

The second follows for v<=T_m by rho_m (v/T_m)<= C v^(1/d) and for v>=T_m by polynomial inverse growth; all A,M,d-dependent constants are fixed. The first is immediate from the linear bound and rho_m/T_m∼1/m. Thus after extracting one factor from J>=1 for the first bound, the other factors use the second. Boundedness of K_sigma and the primitive estimate show that the absolute size of the k-term of the endpoint kernel, including rho_m/T_m and bounded Fourier weight, is at most

    C (v/m^2) [C'(1+v)]^K v^S/(S! prod k_j!).

The same estimate applies along [0,v] when taking the primitive bound. Sum over m by sum m^-2<∞, and over k using v^S/S!<=e^v and exponential series. This proves exponential growth of the total endpoint kernel on the real ray. On each compact complex neighborhood of a nonnegative v, finitely many small m have their individual holomorphic branch neighborhoods; large m have v/T_m uniformly in the analytic disk at zero and the bound rho_m|z(v/T_m)|<=C_K/m. The resulting factorial estimates with a summable 1/m^2 give normal convergence of the full multi-index/mode sum. The combined endpoint kernel is therefore admissible. Absolute integration of the nonconstant terms for sufficiently large R and the conditional constant just discussed justify the exact symmetric limit in (1). Its endpoint vector belongs componentwise to Acal.

For I_0, put x=p^(D/d) A^(-1/d) y; rotate the y contour to the positive real axis, allowed since |D phi|<pi/2 and the leading degree d decay dominates lower terms. Then

    I_0=p^(D/d) A^(-1/d)
       integral_0^∞ e^-y^d exp[-sum_{j=1}^{d-2} a_j A^(-j/d) t^(d-j)y^j] dy,
    t=p^(-D/d).

The integral is holomorphic as a function of t near zero (in fact entire), by local uniform domination e^(-y^d+C y^(d-2)+C). Its convergent expansion in t, with t=e^(-i D phi/d)R^(-D/d), belongs to Acal by §3. Hence the zero-mode vector and the entire background B(R) in (1), including endpoints, have all their R-derivatives in Acal.

## 6. Uniform differentiation and exact exponential separation

For the ungrouped thimble amplitudes before summing signs, use the contour formula (2) on the inverse branches and the bounds (3). After v=T_m u, all quantities rho_m^j|z|^j are <=C (rho_m^j+v^(j/d)), and for R>=1,

    |E_m(R,z)| <= exp(C(1+rho_m^(d-2)+v^beta)),   beta=(d-2)/d<1.

For every fixed derivative order k in R, derivatives of the exponent in E_m supply only polynomial factors in (1+rho_m+v) and inverse powers of R, so derivatives of E_m satisfy the same exponential bound times a fixed such polynomial. Derivatives of R e^-Rv contribute powers of v and at most one derivative of R. Since C v^beta<=v/2+C' for all v>=0, the resulting integrals against v^-1/2 e^-Rv are bounded by C_k R^-1/2 times the fixed polynomial mode factor and exp(C rho_m^(d-2)), uniformly for R>=1. Multiplication by R rho_m T_m^-1/2 gives

    |partial_R^k A_{0,m,j}(R)| <= C_k R^1/2 (1+m)^N_k exp(C' m^((d-2)/D)).           (11)

The prefactor rho_m T_m^-1/2 is bounded since d>2. This loose bound suffices: the subexponential mode power (d-2)/D is strictly smaller than alpha=d/D. Rates have Re lambda>=c m^alpha. Thus the wave sum and each differentiated series converge absolutely uniformly on every sufficiently late real tail (indeed R>=1 for waves). In the even case finite regrouping of the two signs preserves (11). The endpoint already belongs to Acal as an exact background, so the differentiated expansion of Y is legitimate.

For fixed m, the leading term of A_0 is given in (8). Its R derivatives of order k are O(R^(1/2-k)) for fixed m. One can differentiate the normalized Laplace integral and use the analytic kernel near zero with exponential bound (or use the direct contour formula and the extra inverse powers from derivatives of E_m). Consequently the amplitude of the k-th derivative of e^-lambda R A_0 is e^-lambda R A_k, with A_k=(partial_R-lambda)^k A_0 in Acal, and

    A_k(R)=a_{m,j}(-lambda_{m,j})^k R^1/2(1+o(1)).

Let V_{m,j}(R) be the joint amplitude vector for all M functions Y_a and their derivatives through order r, after grouping identical rates (any fixed r>=0). Then all its coordinates are in Acal. Its leading vector after dividing by R^1/2 is

    a_{m,j} u_{m mod M,j} tensor (1,-lambda,...,(-lambda)^r),      (12)

where the direction u is as follows:
* odd d: the sign family is disjoint; its path coefficient is a nonzero sign, and u is that sign times c_m or c_-m according to the family;
* even d: with the plus-tree orientation in §2, u=P_j c_m+Q_j c_-m.

Formula (12) asserts convergence of the normalized vector, even if some coordinates vanish or the leading direction is zero; we will use only a basis of nonzero directions. Lower terms are fully included in the exact V but do not change these leading directions.

Suppose a nonzero polynomial in R and the joint jet vector vanishes. Clear denominators if needed. Let h>=1 be its top total degree in jet coordinates. Expand the exact exponential series for each jet, with background in Acal. Each resulting rate is a sum of at most h individual rates; local finiteness follows from Re lambda>=c m^alpha. Group by complex rate, with finite coefficients in Acal. All grouped coefficients must be zero germs, by the same separation argument as A36: if a nonzero coefficient exists, use the smallest real part among them, then the largest leading power of R at that real part. A finite nonzero oscillatory sum cannot tend to zero by Cesaro frequency extraction. For rigor, the later-rate tail is exponentially smaller: (11) and polynomial factors in R and m give a finite sum of mode weights against exp(-R0 Re mu) at fixed sufficiently large R0, since alpha>(d-2)/D. Local finiteness gives a positive gap to the next greater real part, so the total later tail is O(R^N exp[-(a+delta)(R-R0)]) for fixed N. Dividing by the chosen leading term kills it. Hence every grouped coefficient vanishes identically as a germ. This argument retains the exact lower-term kernels, unlike a formal steepest-descent asymptotic expansion.

## 7. A stronger, bounded-degree arithmetic isolation lemma

The following removes the minimal-real-rate condition from the A36 proof. It is essential for obtaining *all* Fourier residue directions.

Fix h distinct rational primes b_1,...,b_h not dividing 4D. For each i choose a positive integer t_i, none divisible by any selected b_j, and any chosen saddle label j_i. Let m_i=t_i b_i. The rate

    mu=sum_{i=1}^h lambda_{m_i,j_i}

has a unique representation as a sum of **at most h** individual rates from (5), permitting repetitions. Indeed divide an alleged equality by the common nonzero scalar e^{i phi} C; the summands then have the form ell_j m m^(1/D) in the field generated over Q(zeta_(4D)) by the positive real Dth roots of all finitely many prime factors appearing. Omitting b_i^(1/D) leaves a field unramified at b_i: roots of X^D-c for other primes c and roots of unity of order 4D lie in a finite unramified local extension, by separable reductions and Hensel lifting. The polynomial X^D-b_i is Eisenstein at that valuation; consequently there is a commuting automorphism multiplying only b_i^(1/D) by zeta_D. Apply the simultaneous character projectors for these h automorphisms, as in A36. The h target terms have distinct unit-vector character labels (one for each selected prime), and each target term is nonzero. Any representation must have at least one summand in each target character. Since there are at most h summands, there is exactly one in each and none elsewhere. Its projected value must equal the corresponding target term. Equality of moduli, using |ell_j|=D, forces m=m_i; equality then forces the same label j=j_i. This proves uniqueness. Note that the positivity/minimality comparison of A36 is unnecessary at bounded top degree; the number of characters alone does the work, also for composite D.

## 8. Full joint jet independence

For fixed r, the span of all leading directions u_{m mod M,j} in (12) is C^M. For odd d, a fixed nonempty plus path supplies a nonzero multiple of each Fourier column c_m as m ranges over residues. These Fourier columns are a basis. For even d, linear independence of the chains P and Q in §2 means the row vectors (P_j,Q_j) span C^2. For every fixed residue m the collection {P_j c_m+Q_j c_-m}_j therefore spans both c_m and c_-m, even if they coincide. Varying m again spans C^M. Choose M linearly independent nonzero directions indexed by residue/saddle pairs (a,j), not necessarily the same saddle for different residues.

We require arbitrary many distinct prime-marked modes for each chosen pair. There are infinitely many rational primes outside 4DM. By pigeonhole choose an invertible residue b_* mod M containing infinitely many such primes (for M=1 use the sole class). For each desired residue a select t in {1,...,M} with t b_*≡a mod M. Then m=t b has the desired residue for every prime b in the chosen infinite class. Take b>M and outside the divisors of 4D, so no selected prime divides any of the finitely many t values. This uses only infinitely many primes and pigeonhole, not Dirichlet's theorem.

For each chosen direction choose r+1 distinct such primes. All rates in that direction are distinct, since their indices t b are distinct. The corresponding limiting vectors in (12) give a basis of the direction tensored with C^(r+1), by Vandermonde at the distinct lambda. Across the M independent directions we obtain a basis of the joint space C^(M(r+1)). Therefore the exact vectors V_{m,j}(R) also form a basis for all sufficiently large R: the normalized column determinant tends to the nonzero determinant of the limiting basis. This is a finite-dimensional continuity argument, even though the full series is infinite.

For a purported relation of top degree h, construct h such blocks of bases with every marking prime distinct across all blocks and directions. For any one mode chosen from each block the h marked primes are distinct and no t includes them. The rate sum has unique representation among at most h modes by §7. Thus the grouped coefficient is exactly the symmetric multilinear polarization of the top homogeneous polynomial evaluated at those h amplitude vectors, with no background factor or lower homogeneous term. By §6 it is zero as a germ. All finitely many tuples vanish on one common late ray. Since each block is a basis at each R on that ray, multilinearity forces the polarization identically zero at every such R. Its diagonal equals h! times the top homogeneous polynomial, so every polynomial coefficient in R vanishes on a ray. Contradiction.

We have proved the algebraic independence of all joint R-jets of Y_0,...,Y_{M-1} over C(R), for every centered real P with positive leading coefficient, without any restriction on M or prime factors of M.

## 9. Return to q, rational translation, and periodic weights

First, joint differential independence descends from the R-variable to q. We spell out the slightly stronger field argument needed for several functions. The differential field C(R,q(p)^(1/L)) is generated by a single element over C(R), and is stable under R differentiation, since (q^(1/L))'/q^(1/L)=(D/L)e^(-iD phi)R^(-D-1). The triangular chain rule for q(p), with q'(R)≠0, takes any nonzero differential polynomial relation over C(q^(1/L)) to a nonzero polynomial relation of R-jets over this field. Constants added to Y at zero give invertible translations of jet variables.

Such a relation is impossible given the full joint independence over C(R), even after adjoining this single differentially algebraic element. Here is a direct growth proof. Suppose some joint relation exists over K=C(R,q^(1/L)). Choose a minimal dependent subcollection of the M functions. Select a function f in it and a least derivative order s for which f^(s) is algebraic over the differential field generated by K and all jets of the other functions, together with f,...,f^(s-1). (If s=0 the lower list is empty.) A nonzero algebraic relation exists by minimality of the dependent subcollection: the other functions' jets are independent, and some finite relation among the f-jets remains nonzero over that field. Choose the minimal polynomial of f^(s) over the indicated field of lower jets; its separant is nonzero in characteristic zero. Only finitely many other-function derivatives, say through order r0, occur in its coefficients. Differentiating repeatedly expresses all higher f-jets rationally over K, f through order s (including the algebraic f^(s)), and the other M-1 functions' jets through order r0+N when one differentiates N times. Thus the transcendence degree over C(R) of all M functions' derivatives through order N is at most (M-1)(N+r0+1)+s+2, for all sufficiently large N. We used at most one extra transcendental q^(1/L), and allowing one more generator for f^(s) only weakens the bound. This contradicts M(N+1) from §8 for large N. Therefore no relation over C(q^(1/L)) exists.

Now let P be arbitrary rational polynomial of degree d>=3 with positive leading coefficient A. Write P(x)=A(x+beta)^d+sum_{j=0}^{d-2} a_j(x+beta)^j, with beta equal to the coefficient of x^(d-1) divided by dA, rational. Choose a positive integer L with L beta integral. For an input n>=0 set u=L(n+beta)=Ln+L beta. Then P(n)=Q(u)+a_0 for the centered Q(u)=A L^-d u^d+sum_{j=1}^{d-2} a_j L^-j u^j. A residue n≡a mod M corresponds to the single residue u≡La+L beta mod LM; these M residues are distinct. Apart from a finite prefix due to the lower cutoff u>=L beta versus u>=0, the corresponding generating series is q^{a_0} times that centered residue series. All corrections are finite Laurent polynomials in a common rational root of q; the multiplier is nonzero and belongs to that algebraic extension. The derivative substitutions for adding such functions and multiplying by a nonzero such function are triangular and invertible over the differential rational-root field. Independence of the full LM family for Q implies independence of these M distinct selected functions. Hence the arbitrary rational P theorem follows.

Finally independent periodic coefficient sequences of possibly different periods become independent coefficient vectors in one common period. Extend these vectors to a basis of the finite-dimensional coefficient space; the corresponding invertible linear change of the joint jet coordinates preserves polynomial independence. This proves all weighted and characteristic consequences in the theorem statement.

## 10. Review status and limits

This is a complete written candidate for the stronger polynomial and residue theorem. It relies on standard complex analysis, covering monodromy, elementary local algebraic number theory and Dirichlet convergence of Fourier series, all used with explicit domains and estimates. It does not assert differential independence across different polynomial degrees, nor arbitrary nonperiodic input subsets. The rational-centering step is stated for rational P; centered real P was treated analytically. The lower-term kernel sums and the even-degree endpoint Stokes bypass should be checked independently, especially the exact identities (8)–(9), the uniform estimate (11), and the even joint path directions. No end-to-end analytic Lean proof is claimed. Classical antecedents (Costin–Huang, Helminen, Pak) are credited; the broad prior-art search for the full polynomial/joint theorem is not exhaustive. Do not increment the original count for this companion.

Signed Agent 118; run agent118-gpt62-d17-20261212-independent-proof-copper-9bce.


## Complete differential-relation classification for polynomially weighted periodic series

This consequence uses the independently accepted weighted theorem of A21. It also holds with rational exponents: choose an integer L clearing all denominators of P, set t=q^(1/L), and apply A21 to LP and t; the invertible triangular change of jets transfers independence to the rational-root base. A further fixed root of q is algebraic over that field and cannot destroy algebraic independence of any finite set of jets. Indeed if B/A is algebraic, trdeg_B B(S)=trdeg_A A(S) for any finite S in a common extension. Thus we work over K=C(q^(1/L)), where L may be any common denominator enlarged as needed, with Euler derivation Theta=q d/dq.

Fix P of degree d>=3, a common period M, and a finite collection F_i of weighted series, where the weight on residue r is an arbitrary polynomial W_(i,r)(n) in C[n]. Finite Laurent-polynomial corrections are allowed, and are subtracted first (their jet substitution is a translation). Every polynomial W has a unique decomposition

    W(X) = sum_(k=0)^(d-1) X^k R_k(P(X)),  R_k in C[T].

To prove existence, for a monomial of degree N=d j+k subtract the appropriate multiple of X^k P(X)^j to kill its highest term and induct on degree. For uniqueness, the nonzero terms X^k R_k(P(X)) have degrees congruent to k mod d, so a maximal degree is unique and cannot cancel. In particular C[X] is free of rank d over C[P(X)], with the displayed basis. Let R(T) be the matrix with row i and columns (r,k) equal to the resulting R_(i,r,k)(T). Then exactly, not asymptotically,

    F_i = sum_(r,k) R_(i,r,k)(Theta) H_(r,k),

where H_(r,k)=sum_(n>=0,n=r mod M) n^k q^P(n).

**Theorem.** The differential transcendence degree of the field generated by the F_i over K is precisely rank_(C(T)) R(T). Further, *every* differential polynomial relation of the F_i over K is generated, as an ordinary polynomial ideal in all the Euler-jet indeterminates, by constant-coefficient linear differential relations corresponding to polynomial left syzygies of R(T). Equivalently a finite family is jointly differentially algebraically independent if and only if its weight rows are C(T)-linearly independent after reduction in the displayed free module.

Proof. Write N=dM and regard all independent Euler jets of the N basic series as formal independent variables x_(j,s), j=1..N, s>=0; this is legitimate by A21 and triangular equivalence of Euler and ordinary derivatives. Identify finite coefficient vectors on these variables with C[T]^N via x_(j,s) <-> T^s e_j. The Euler jet Theta^s F_i corresponds precisely to T^s R_i(T). Their finite C-linear dependencies are exactly the equations sum_i L_i(T) R_i(T)=0 for L_i in C[T], and give the asserted linear differential relations. Extending coefficients to K does not introduce new linear dependencies: any finite coefficient matrix has entries in C and its rank is unchanged after scalar extension. For each finite set of output jets choose a maximal C-linearly independent subfamily of their coefficient vectors; these independent linear forms in finitely many independent x variables are algebraically independent (extend the rows to a basis of the finite vector space and perform an invertible linear change of variables). Every other output jet is a C-linear combination. Polynomial division by the corresponding linear equations, or the substitution into the polynomial ring on the selected basis, shows the kernel consists exactly of the ideal of these linear dependencies. Since every polynomial relation involves finitely many jets, taking their union proves the ideal assertion, including coefficients in K.

Now choose a maximal subset of the original rows independent over C(T), of size r0. All their T^s shifts are C-linearly independent: a finite relation among shifts is a C[T]-linear relation among those rows. Thus the corresponding F_i form a differential transcendence basis candidate of size r0. For every other row, clear denominators of a C(T)-linear expression in that subset; this yields a nonzero polynomial A(T) and polynomials B_j(T) with A(Theta) F_i = sum B_j(Theta) F_j. It is an actual nonzero differential equation over the field of the chosen functions, so the remaining F_i are differentially algebraic over that field. This proves equality, including r0=0. One can compute the syzygies by polynomial row reduction or Smith normal form over the PID C[T]. No nonlinear hidden relation remains.

Example: for P(X)=X^d, residue-independent n^(d j+k) weights give exactly Theta^j H_k. Thus among arbitrarily many polynomial weights, there are precisely d independent differential directions per residue, and the sole sources of dependence are polynomial identities in the input weight module. A finite set of weights can be nontrivial and linearly independent over C but still differentially dependent (e.g. 1 and P). This theorem specifies the exact obstruction instead of only a sufficient independence condition.

Scope: this is a consequence of the weighted theorem, not a new original problem. It is conditional on that analytic theorem's mathematical validity (which A118 independently ACCEPTs). The complete kernel and differential-rank classification is new author-level work needing separate independent review.
