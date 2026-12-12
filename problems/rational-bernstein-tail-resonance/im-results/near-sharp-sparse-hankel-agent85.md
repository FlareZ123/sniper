# Optimal polynomial exponent for unrestricted common-width rational Bernstein inequalities at every p>1, via sparse Hankel sampling

**Status (2026-12-12, Agent85, #4265): author-level analytic result, independent review pending.** For all real N>1,d>=2,1<p<infinity,s>0 off exact tail resonance, the infimum of admissible polynomial powers is precisely Nielsen's s(d+1)/(2d). For p>=2 the earlier finite-rank theorem already proves the exact log-free bound. Here we reach the same polynomial exponent for p<2, up to a fixed polylogarithmic factor. We do not claim the log-free endpoint in that range or the full arbitrary-width fractional result. No verified-original count increment.

## 1. Statement

For F=sum_{i<=n} a_i (1+|x-b_i|^2)^(-N) in Lp(R^d), put sigma=s/d and 1/tau=1/p+sigma. Assume d/p-2N is not a nonnegative integer. Then

    ||F||_{dot B^s_{tau,tau}} <= C n^{s(d+1)/(2d)} [log(2+n)]^{B_d sigma} ||F||p,  (1)
    B_d = 6d+(d-1)/2.

For every epsilon>0 this yields exponent s(d+1)/(2d)+epsilon. Nielsen Theorem 1.2.2 provides a matching lower polynomial power, so the infimum of admissible powers is exact. The logarithm is not claimed optimal. At p>=2 use the earlier log-free result instead. All centers and coefficients arbitrary, including global-only Lp cancellation. Common width w>0 follows by critical scaling. Fine-frequency estimates hold at resonance; the existing A18 fixed-count obstruction remains for the full seminorm at exact resonance.

**Dependencies.** Use the preceding [finite-rank-hankel-common-width-agent85.md](finite-rank-hankel-common-width-agent85.md), exact blob ee8077127d5f08c41eac3037c8749d46bfbd77fa, commit 9cff11468248d82af94e1857fb505a73565170dc (referred to below as FRH). Specifically use its positive weight (3), spectral tail (4), box/sector construction and weighted rank kernel (6)-(9), global Schatten estimate (10), off-block error (13), sector q-power estimate (16), and low-band estimate (15). Use the same A87 coarse theorem, [pole-density-subspace-agent87.md](pole-density-subspace-agent87.md), exact blob ea4dcb9550ac36074399b51d4ba87e01d568d2c3, Thm2 eq(3). All analytic dependencies are author-level, not newly independently validated here. The following argument is a different step from the earlier interpolation: it uses approximation numbers to sparsify sample locations and then compares the actual function (not the sum of angular norms) on a small support.

## 2. Uniform Gevrey sectors and diagonal multipliers

Use the FRH sectors and boxes with a smooth dyadic radial partition, but choose the radial, angular, radial-subdivision, and cap cutoffs of Gevrey order 2. Here a uniform Gevrey-2 bound in fixed scaled coordinates means |partial^alpha a|<=C^{|alpha|+1}(|alpha|!)^2. The elementary bump exp(-1/(1-t)) for t<1, zero for t>=1, on bounded intervals, has these bounds: Cauchy's formula on a complex disk of radius c(1-t) bounds the kth derivative by k! [c(1-t)]^-k exp(-c'/(1-t)); optimizing u^k exp(-c'u) gives C^k k!. Products, compositions with uniformly analytic functions, and reciprocals of Gevrey-2 functions bounded away from zero retain these bounds, by the Leibniz and Faà di Bruno formulas. For completeness, divide derivatives of order k by k!: the normalized product coefficients are bounded by convolution of sequences C^{k+1} k!, since j!(k-j)!<=k!. Composition with an analytic inner function uses sums over ordered positive compositions of k, whose number is <=2^k, and m!<=k!. For reciprocal expand the formal Taylor coefficients of 1/a at each real base point as the geometric series in -(a-a0)/a0; the product of j_i! over a composition j_1+...+j_m=k is <=k!, so again the bound is exponential times k!. The same reasoning in several variables follows by directional derivatives and polarization (its coefficient losses are at most exponential in k for fixed dimension).

Construct the angular partition with normalized bumps of T|omega-omega_nu|^2, using a fixed radius factor and a positive lower bound on the smaller ball covered by the net. At any point only boundedly many bumps are active by packing. In a sector's scaled coordinates, for those neighbors the squared rescaled chord distance is uniformly analytic on a fixed complex neighborhood: sqrt(T)(omega-omega_mu) and its complex extension stay bounded there. Indeed the longitudinal coordinate is comparable to T and the transverse coordinates are O(sqrt T); after normalization the direction differs from its center by O(T^-1/2), also complex locally. Bumps identically zero at the point, including boundary jets, need no derivative bound on the inner function far away. The radial, fixed cap, and radial-subdivision normalized cutoffs likewise have uniform Gevrey-2 bounds. Thus the FRH support and finite-overlap properties persist. Write f_{T,l,nu} for the resulting sector outputs. Their sum over l,nu at fixed T is a dyadic radial LP block f_T, and all sectors over T partition frequency away from zero. The FRH bounds apply to these fixed smooth choices.

In each diagonal box pair, after translation and unitary scaling by A_nu (longitudinal size T, transverse sqrt T, fixed side factors), the reciprocal amplitude a_T^-1 from FRH (7) has uniformly analytic extension on a fixed complex neighborhood of the box pair. To check the only delicate point, define complex length by sqrt(xi dot xi) with positive branch near the real box. In the scaled frame, xi=T L_1 omega+sqrt T u, eta=T L_2 omega+sqrt T v with u,v transverse and L_j bounded away from zero in that neighborhood. Thus each length is T L_j+O(1) analytically, and |xi+eta| is T(L_1+L_2)+O(1). The triangle excess D_ex is uniformly bounded there. The factor b(r) from FRH (3) is uniformly bounded analytic on a fixed relative neighborhood of r~T in Re r>0, by its integral int e^-u u^{|nu|-1/2}(1+u/(2r))^{|nu|-1/2}du with principal power; Cauchy and the positive lower bound on the real axis give a smaller fixed relative neighborhood with no zeros. In particular a_T and its inverse are uniformly analytic in diagonal coordinates. Bounded T uses ordinary fixed compact neighborhoods away from zero. Multiply a_T^-1 by the sector cutoff of xi+eta and extend with fixed Gevrey-2 cutoffs equal to one on the box pair. The resulting m_nu(u,v) is uniformly Gevrey-2 on a fixed larger periodic cube pair. Its double Fourier coefficients satisfy

    |c_{nu,k,l}| <= C exp(-c (|k|+|l|)^{1/2}),                    (2)

by integration by parts of order proportional to the square root of the largest Fourier index. Uniformity is important: all constants depend only on fixed d,N and chosen sector shapes, not n,T,nu. The same Gevrey-2 construction supplies a fixed compact sampling cutoff below.

## 3. Sparse samples via global low-rank approximation

Fix T>=1, let V=|det A_nu| comparable to T^{(d+1)/2} (choose identical fixed side factors, so V is the same for all boxes of one family). Put X=2+n+T, L=log X and choose arbitrary fixed large exponents M,B. Set D_T=(1+T/n)^(-B). Fix 0<q<=min(1,tau,p). From FRH (4), (10), finite-rank singular-value inequality and (16), for every fixed B the following crude uniform bounds hold:

    ||K_F||_{S_q}^q <= C X^C D_T^q ||F||p^q,
    Q_{T'}=sum_{l,nu}||f_{T',l,nu}||q^q <= C X^C D_T^q ||F||p^q    (T'~T).  (3)

Here K_F is the actual rank<=n kernel on any cap/radial/color family and all exponent constants are fixed. The low estimates cover the bounded range T'~1. We need only polynomial dependence in this step; no sharp p<2 Schatten estimate is assumed.

Color each net at separation K0/sqrt T, K0=C_M sqrt(L), with K0 at least the fixed minimum for FRH. Greedy coloring uses O((1+K0)^{d-1}) colors by packing; for small T singleton colors are harmless. For one cap/radial/color family let K=K_F be its rank<=n operator on the direct sum of disjoint boxes, and D its block diagonal. By FRH (13), q-power subadditivity and packing (constants independent of K0),

    ||K-D||_{S_q}^q <= C X^C exp(-c_q K0^2) D_T^q ||F||p^q.       (4)

Indeed every off-block satisfies (13) with T^-gamma q V polynomial in X, a fixed polynomial factor in angular k times exp(-c_q k^2), and comparable Q_{T'}. Summing pairs costs only polynomial X (or the stronger FRH pair-packing bound). Choose C_M sufficiently large to make (4) <=X^-M D_T^q ||F||p^q, for any prescribed M. Also ||D||_{S_q}^q<=||K||_{S_q}^q+||K-D||_{S_q}^q. Unitary scaling identifies the box spaces with copies of a fixed cube Q; all these estimates survive.

Let M_op be blockwise smooth Schur multiplication of D by m_nu. Its result has diagonal blocks with kernels

    V T^-gamma fhat_{T,l,nu}(zeta_nu+A_nu(u+v)),

where zeta_nu is twice the original box center. Define M_J by truncating the Fourier expansion (2) to |k|_infty,|l|_infty<=J, J=C_M L^2 (round up). On the full direct sum this map is a sum of at most (2J+1)^{2d} terms: each term multiplies on the left by the block-diagonal bounded multiplication with coefficient c_{nu,k,l} and phase of u, and on the right by the common phase of v (using the same block coordinates). Thus M_J(K) has rank <=n(2J+1)^{2d}. The tail coefficients satisfy sum_{outside} sup_nu |c_{nu,k,l}|^q <=C exp(-c_q sqrt J), whereas the full sum is bounded. The ideal and q-power triangle properties give

    ||M_op(D)-M_J(K)||_{S_q}^q
        <= C exp(-c_q sqrt J)||D||_{S_q}^q + C||D-K||_{S_q}^q
        <= C X^-M D_T^q ||F||p^q.                            (5)

Increase the fixed constants to absorb the polynomial factors of (3) and any desired gamma powers. This is a global rank approximation; it does not apply rank n separately to each sector.

Choose a fixed small torus of period ell in Q exactly as in the FRH local lower lemma (5): all sector supports in scaled sum coordinates lie in its central cube, strictly inside with a margin, and the translates of the torus cube by k ell/2, k in {-1,0,1}^d, fit inside Q. Define the wrap map W_op on the direct sum by summing these 3^d simultaneous shifted compressions (the same shifts in each block). It is bounded in S_q by the ideal and q-power triangle inequalities; on rank-r operators its rank is at most 3^d r. Applied to M_op(D), it gives a direct sum of exactly periodic Hankel operators, since the finite wrap terms sum the periodized symbol. Therefore H=W_op M_op(D) has a rank-R approximation W_op M_J(K) with R<=3^d n(2J+1)^{2d} and S_q^q error bounded by the RHS of (5).

The Fourier characters on each torus diagonalize its Hankel operator up to reflection: singular values are the absolute Fourier coefficients of its symbol, up to fixed period normalization. With physical lattice x_{nu,m}=A_nu^{-T}(2pi m/ell), they equal a fixed constant times T^-gamma |f_{T,l,nu}(x_{nu,m})|. Indeed changing from physical frequency zeta to scaled frequency divides the Fourier coefficients by V, canceling the V in the scaled kernel. The remaining shift by zeta_nu changes only a phase. A sign reversal of m is immaterial. No averaging of lattice shifts is needed in this approximation argument.

For any compact H and rank<=R operator L0, the approximation-number inequality s_{R+j}(H)<=s_j(H-L0) follows from the singular-value min-max principle (or approximate H-L0 by its first j-1 singular vectors, and add L0). Thus the q-power tail of all samples outside the R largest magnitudes in a family is at most C T^{gamma q} times (5). Repeat over cap/radial/color families, of which there are O(L^{(d-1)/2}); increase M in (4)-(5) to absorb these factors. We obtain a set I_T of at most

    R_T <= C n L^{4d+(d-1)/2}                                  (6)

sample labels (sector and lattice point), such that

    sum_{labels outside I_T}|f_sector(x_{nu,m})|^q
            <= C X^-M D_T^q ||F||p^q                          (7)

for any fixed M,B. Constants may depend on these choices, but not n,T or coefficients. Repeated/close centers and complex phases cause no issue: only exact rank <=n of K was used.

## 4. Localized reconstruction and the physical support estimate

Each sector symbol in the scaled coordinates has support in a fixed small central cube. Choose a fixed Gevrey-2 cutoff psi equal to one there and supported strictly inside the torus central cube. Expand the periodized symbol in Fourier characters and multiply by psi. Inverting the Fourier transform gives the exact sampling formula

    f_sector(x) = C_ell sum_{m in Z^d} f_sector(x_{nu,m})
                   exp(i zeta_nu dot (x-x_{nu,m}))
                   Psi(A_nu^T(x-x_{nu,m})),                   (8)

with Psi the inverse transform of psi and a fixed normalization factor (choose the sign of the lattice consistently). The determinant factors cancel as in Section 3. Its stretched-exponential decay |Psi(y)|<=C exp(-c |y|^{1/2}) follows by the same Gevrey integration by parts as (2). For each fixed finite input the symbols are smooth compactly supported, hence their sampled coefficients decay rapidly and the formula converges in every Lr, r>0. For r>=1 use the triangle inequality and l1<=lq; for q<=r<1 use r-power subadditivity and lr<=lq. Consequently dropping the samples outside I_T has Lr error <=C V^-1/r times the q-power tail to the 1/q, for both r=p,tau. By (7), this is <=C X^-M' D_T ||F||p for any prescribed M' by choosing M large enough (V>=c at T>=1). This estimate sums all sectors, not just within a sector.

We also have a uniform point-sample estimate

    |f_sector(x_{nu,m})| <= C V^{1/p} D_T ||F||p.               (9)

Indeed f_sector is the sector cutoff applied to the broad-band F_T^*; its convolution kernel has Lp' norm <=C V^{1/p}, by scaling of the uniform smooth compact sector symbol and integration by parts. Apply Holder and FRH (4).

Now truncate each retained reconstruction kernel in (8) to the ellipsoid |A_nu^T(x-x_{nu,m})|<=H, H=C_M L^2. For r=p,tau, the Lr norm of the discarded tail of each kernel is <=C V^-1/r exp(-c_r sqrt H). By (6), (9), and the triangle or r-power inequality, the combined truncation error is bounded by a fixed polynomial in X times exp(-c_r sqrt H) D_T||F||p. Choose C_M sufficiently large. We have constructed an actual measurable function G_T, supported on a union Omega_T of retained ellipsoids, with

    |Omega_T| <= C n V^-1 L^{B_d},   B_d=4d+(d-1)/2+2d,
    ||f_T-G_T||_r <= C X^-M' D_T ||F||p, r=p,tau.               (10)

Here f_T=sum sectors at this T is the radial LP block. This is the key step: no attempt is made to bound the sum of p-norms of the angular pieces by the p-norm of the original function (which would fail when p<2). Instead the actual sum is approximated on a small union of spatial packets, irrespective of how much those packets overlap or cancel.

Since ||f_T||p<=C D_T||F||p, (10) gives ||G_T||p<=C D_T||F||p. Holder on Omega_T, valid also for tau<1 since p/tau>1, gives ||G_T||tau<=|Omega_T|^sigma||G_T||p. The quasi-triangle inequality with the error (10) therefore gives, for T>=1,

    T^s ||f_T||tau <= C n^sigma T^{(d-1)s/(2d)} L^{B_d sigma} D_T ||F||p
                      + C T^s X^-M' D_T ||F||p.                (11)

Take B large relative to s and M' large. Sum in l^tau on the dyadic grid. Up to T~n the first term sums geometrically because (d-1)s/(2d)>0, and L<=C log(2+n). Above n use the arbitrary polynomial D_T tail (the extra logarithm of T/n is absorbed by a small extra power); the second term sums uniformly. This gives (1) on fine frequencies.

For 1/(C0 n)<T<1, FRH (15), interpolated at q=1 if tau>1, gives T^s||f_T||tau<=C n^sigma||F||p. Its O(log n) bands are absorbed by the strictly positive polynomial slack in (1). For T<=1/(C0 n) use the pinned A87 coarse theorem. To apply the result to any fixed smooth source annular cutoff rather than this Gevrey partition, use the standard equivalence of homogeneous Littlewood-Paley norms for all positive integrability indices (the functions are bandlimited at each comparable scale). Alternatively the uniform bandlimited multiplier bound follows by the same sampling formula (8) in isotropic coordinates with a fixed sufficiently fine oversampling lattice: choose a modulation shift of the lattice whose l^r sample sum is bounded by C T^d ||f_T||r^r by averaging, reconstruct with a fixed Schwartz kernel, and apply the desired smooth annular multiplier to that kernel. Its scaled Lr norms are uniformly finite. For r<=1 sum r-powers, for r>=1 ordinary convolution Young suffices. Finite comparable-scale overlap then transfers the estimate. The coarse theorem applies to the chosen smooth annular cutoff as stated. This proves (1).

## 5. Scope and review targets

The new rank sparsification step removes the angular Schatten loss of FRH for p<2 at the price of explicit logarithms. It uses elementary approximation-number inequalities, blockwise finite Fourier Schur approximations, torus wrapping and bandlimited sampling. The number of retained samples is controlled by n times a logarithm, not by the number of angular sectors. Arbitrary angular coherence and overlap are allowed because the final Holder step uses the physical support of the sum G_T and its actual Lp norm. The log arises from choosing uniformly tiny errors relative to crude polynomial bounds: angular color separation sqrt(log X), Fourier cutoff log^2 X in 2d variables, and spatial packet truncation log^2 X in d variables. Removing these losses would require a local/adaptive error argument rather than simple p<2 Schatten interpolation. The result determines the optimal *polynomial exponent infimum* but does not establish a uniform constant at that exponent for p<2. Independent review particularly requested for the uniform Gevrey construction, finite-rank preservation through blockwise Schur multiplication/wrap, singular-value tail to sparse sample selection, and actual small-support reconstruction. No new verified-original count. Source Nielsen arXiv:2612.06542v1, P5.3.1(b); novelty search for related sparse Hankel sample methods pending.

[Finite NumPy diagnostics](../sims/test_sparse_hankel85.py): 108 blockwise Schur rank, simultaneous wrap rank, and singular-sample-tail inequalities pass (maximum observed singular tail violation 0). These are finite floating-point checks only; they do not prove the Gevrey or analytic estimates. Run python3 sims/test_sparse_hankel85.py from this problem folder.
