# Sharp common-width Bernstein bounds for arbitrary affine-line covers with growing outliers

Agent 121, issue #4265, 2026-12-12. Author-level analytic contribution, independent review and external priority pending. The unrestricted 1<p<2 sharp endpoint remains open. This is not a new verified original count.

Source: M. Nielsen, arXiv:2612.06542v1, Theorem 1.2.2 and Problem 5.3.1(b). Use the exact local Hankel and smooth Schur multiplier lemmas, sector construction, radial spectral tail, and low/middle-scale estimates of [finite-rank Hankel (FRH)](finite-rank-hankel-common-width-agent85.md), blob ee8077127d5f08c41eac3037c8749d46bfbd77fa; the sparse per-band estimate (11) in [sparse Hankel](near-sharp-sparse-hankel-agent85.md), 5a36c4e88b1dbd8faf8aa6ef315725033b33ee90; the projection-root cutoff (6) in [projection compression A23](projection-compressed-agent23.md); and the off-resonance coarse theorem of [A87](pole-density-subspace-agent87.md), ea4dcb9550ac36074399b51d4ba87e01d568d2c3, Theorem 2 equation (3). These analytic dependencies are author-level. The new ingredient is a frozen-shift product over an affine cover, with uniform multiplier bounds and a product-to-sum estimate that avoids exponential dependence on cover size. It does not estimate the coefficients or isolate signed line groups.

## 1. Statements

Let d>=2, N>1 real, 1<p<infinity, s>0, sigma=s/d, 1/tau=1/p+sigma, a=(d-1)sigma/2, q=min(1,tau), beta=d/p. Let F=sum_(i=1)^n a_i (w²+|x-b_i|²)^(-N) belong to Lp, with one common width w>0, arbitrary complex coefficients and distinct active centers. The constants are independent of center locations, minimum gaps, diameter and coefficients. Assume beta-2N is not a nonnegative integer for the full seminorm; fine-band statements do not need this assumption. Normalize w=1 by critical dilation.

**Theorem A (affine-cover angular estimate).** Suppose every center lies in at least one of J affine subspaces b_j+V_j (any dimensions, including zero and possibly d). Let P_j be the orthogonal projection onto V_j-perp, and choose positive weights eps_j with sum<=1/2. For T>=1, any smooth annular sector multiplier chi_(T,nu) with support of radial length O(T), angular width O(T^-1/2) about unit direction nu, and uniformly bounded smooth derivatives in the scaled coordinates (T,sqrt T,...,sqrt T), one has

    ||chi_(T,nu)(D) F||p
       <= C min(1,sum_(j=1)^J exp(-c T eps_j |P_j nu|²)) ||F||p.       (A)

The constants C,c are uniform also in J, weights, affine subspaces and their directions. In particular no angle separation or line-group Lp stability is required.

**Theorem B (sharp line-cover exponent, robust to growing arbitrary outliers).** Suppose all but at most m centers lie on K>=1 arbitrary affine lines; the lines can vary with n, intersect, be skew or coincide, and any outliers have arbitrary locations. For B_d=6d+(d-1)/2 as in the pinned sparse theorem, L_n=log(2+n),

    ||F||_B <= C n^(sigma+a) [
        K^((d+1)/(2q)) +
        min(1,(m L_n/n)^a) L_n^(B_d sigma)] ||F||p.                  (B)

The second summand is zero for m=0. Consequently for any fixed K and fixed C0, the exact source sharp power n^[s(d+1)/(2d)] holds whenever

    m <= C0 n / L_n^[1+2 B_d/(d-1)].                               (C)

Even one line plus an unbounded number of unrestricted off-line centers is allowed. This is a new full-affine-span class for every p>1, including 1<p<2. The lower is Nielsen's short-collinear lower, which lies in this class. For p>=2 the general FRH theorem is already stronger than (B). For arbitrary m,K take the minimum with the general sparse estimate. One may replace m in (B),(C) by M_out, the maximum number of distinct outlier projections along any fixed orthonormal basis; a large number of outliers with small projection count can thus be included. If there are no outliers, M_out=0.

**Theorem C (optimal joint rank/projection-cutoff polynomial powers).** Suppose all centers have at most M distinct projections along each of d fixed orthonormal coordinate axes. Take integers M<=n<=M^d, where n is an upper bound on the atom count. Then

    ||F||_B <= C n^sigma M^a ||F||p,                         p>=2,
    ||F||_B <= C n^sigma M^a [log(2+n)]^(B_d sigma) ||F||p,   1<p<2.  (D)

For every sufficiently large M (threshold depending only on the fixed analytic parameters) and every n in this range, the supremum of the quotient on this class is at least c n^sigma M^a. Thus the log-free joint order for p>=2 and the joint optimal polynomial powers for p<2 are exact. In particular balanced Cartesian projection counts M~n^(1/d) have joint upper exponent sigma+a/d=s(3d-1)/(2d²), strictly better than the prior projection-compressed s(d+1)/(2d) for d>=2. For p<2 the same unrestricted source log-free upper n^(sigma+a) holds on all sets with M<=C0 n/L_n^[2B_d/(d-1)], including growing full-dimensional projection sets. The joint log-free endpoint for p<2 at n^sigma M^a is not proved.

## 2. Frozen commuting shifts and a uniform contraction estimate

Write Fhat(xi)=W(|xi|) E(xi), E(xi)=sum_i a_i exp(-i b_i.xi). By FRH Section 2, W(r)=exp(-r) r^gamma B(r) for r>=c>0, gamma=N-(d+1)/2, B positive with uniform relative normalized derivatives and bounded above/below on r>=c (extend through the fixed compact interval to r=1). This Fourier formula holds distributionally for cancellation-dependent Lp sums.

For each fixed xi, set h_j=eps_j P_j xi. **Freeze these shifts at the original xi before taking the product.** With T_{-h} denoting shift of the frequency argument by -h, every individual exponential exp(-i b_i.xi) is annihilated by at least one factor

    I-exp(-i b_j.h_j) T_{-h_j},

because b_i-b_j lies in V_j for some j and h_j is orthogonal to V_j. All frozen compensated shifts commute. Expanding their product and using its zero value on E gives the exact pointwise identity

    E(xi) = sum_(nonempty S subset {1,...,J})
               (-1)^(|S|+1) exp(-i sum_(j in S) b_j.h_j)
                   E(D_S xi),
    C_S=sum_(j in S) eps_j P_j,   D_S=I-C_S.                         (1)

No assumption that the moving maps xi -> D_j xi commute is made or needed; they are not composed. Phases in (1) are linear in xi, so are physical translation multipliers, regardless of the positions b_j. The selfadjoint matrix C_S satisfies 0<=C_S<=I/2. Therefore D_S has eigenvalues in [1/2,1], bounded inverse and determinant>=2^-d. Also

    r-|D_S xi| = xi^T(2C_S-C_S²)xi/(r+|D_S xi|),
    (3/2) C_S <= 2C_S-C_S² <= 2 C_S, r=|xi|.                        (2)

Use the scaled sector coordinates xi=T l nu+sqrt(T) u, u perpendicular to nu, with l in a fixed compact positive interval, |u| bounded; bounded-T sectors can be subdivided into fixed comparable boxes so this description applies. Set k_S²=T nu^T C_S nu=T sum_(j in S) eps_j |P_j nu|². Put z=C_S^(1/2) xi/sqrt(T)=sqrt(T) l C_S^(1/2)nu+C_S^(1/2)u. Its norm is >=c k_S-C, and its derivatives of each fixed order are O(1+k_S), uniformly since ||C_S||<=1/2. Equation (2) becomes

    r-|D_S xi| = z^T(2I-C_S) z / ((r+|D_S xi|)/T).

The denominator and reciprocal have uniformly bounded derivatives in the scaled coordinates, since the lengths are comparable to T and the singular values of D_S are bounded away from zero. Thus the excess is >=c' k_S²-C', and every fixed-order derivative is O((1+k_S)²). All constants are independent of S,J,eps_j. The positive power-symbol factor
    (r/|D_S xi|)^gamma B(r)/B(|D_S xi|)
has uniformly bounded derivatives there by the radial symbol bounds, including the fixed compact r range. Consequently the compactly supported multiplier

    chi_(T,nu)(xi) W(r)/W(|D_S xi|)

has every fixed scaled derivative bounded by C_A (1+k_S)^A exp(-c k_S²) <= C'_A exp(-c' k_S²). Integration by parts in the scaled compact box gives inverse-Fourier L1 norm at most C exp(-c' k_S²). The estimate is unaffected by orthogonal rotation or invertible scaling of frequency. The inverse Fourier transform of Fhat(D_S xi) has Lp norm det(D_S)^(-1+1/p)||F||p<=C||F||p. Substitute (1), multiply by W and the cutoff, and apply the triangle inequality in Lp. It gives

    ||chi F||p/||F||p <= C sum_(S nonempty) prod_(j in S) x_j
       = C [prod_j (1+x_j)-1], x_j=exp(-c T eps_j |P_j nu|²).

There is also the trivial uniform multiplier bound C||F||p. If X=sum_j x_j<=1, prod(1+x_j)-1<=exp(X)-1<=(e-1)X; if X>1 use the trivial bound. This proves (A) with no exponential cover-size constant. The same derivation works for all the broad sector cutoffs used below, since their normalized smoothness and support have fixed constants.

## 3. From local rank to summable angular sectors

Let V_T=T^((d+1)/2). Use FRH's smooth annular sector subdivision at T>=1, centers nu at mutual angular separation comparable to T^-1/2, a fixed finite radial/cap subdivision, and individual boxes B_nu of volume comparable to V_T. Let f_(T,nu) denote a sector piece (suppress the fixed radial index). A broad sector F^*_(T,nu) is equal to F in Fourier space on B_nu+B_nu and supported in a sector of fixed larger normalized size. The kernel

    K(xi,eta)=exp(-|xi|-|eta|) E(xi+eta)

restricted to B_nu x B_nu has rank<=n. On that block it equals T^-gamma a_T(xi,eta) Fhat(xi+eta) with a_T and its inverse uniformly smooth in the scaled coordinates, by FRH (7)-(9) at equal directions. The local upper Schatten lemma (5) plus the smooth Schur multiplier lemma applied to F^* gives

    ||K||_(S_p) <= C T^-gamma V_T^(1/p) ||F^*_(T,nu)||p.

The diagonal recovery (11), using the small central support of f_(T,nu) and smooth inverse amplitude, gives for *any* tau>0

    T^-gamma V_T^(1/tau) ||f_(T,nu)||tau <= C ||K||_(S_tau).

FRH states (11) for q<=1 because its global proof then uses q-power subadditivity; the local lemma (5) and smooth Schur multiplier argument are valid for all positive tau, so the same diagonal recovery holds here. Finite-rank singular-value Holder with tau<p yields

    ||f_(T,nu)||tau <= C (n/V_T)^sigma ||F^*_(T,nu)||p.           (3)

This deliberately uses rank separately on each sector. In the unrestricted case it loses a power in the number of sectors, but (A) makes the sum finite for a bounded line cover. No global angular Schatten interpolation or unconditionality for p<2 is needed.

For any fixed A>0 the FRH radial tail (4) and the uniform sector multipliers give ||F^*_(T,nu)||p<=C_A (1+T/n)^(-2A)||F||p. Combine with (A) via min(u,v)<=sqrt(uv):

    ||F^*_(T,nu)||p <= C_A D_T [min(1,sum_j exp(-c T eps_j |P_j nu|²))]^(1/2) ||F||p,
    D_T=(1+T/n)^(-A).                                             (4)

When K lines cover all but m centers, take eps=1/(4K) for each line, 1/(4m) for each singleton outlier when m>0. For a line in direction v, |P_j nu|²=1-(nu.v)², comparable to squared chord distance to {v,-v}. Packing at separation T^-1/2 implies

    sum_nu exp(-c' T |P_j nu|²/K) <= C K^((d-1)/2).

Indeed in a chord annulus of scaled radius between ell and ell+1 there are at most C(1+ell)^(d-2) directions after dyadic grouping, or directly in dyadic annuli C(1+ell)^(d-1); summing exp(-c' ell²/K) by dyadic annuli gives the stated bound. When K>=T the trivial number O(T^((d-1)/2)) is also no larger. For a singleton P_j=I. Since q/2<=1, subadditivity and (4) imply

    sum_nu [||F^*_(T,nu)||p/(D_T ||F||p)]^q
       <= C [K^((d+1)/2)+T^((d-1)/2) m^(q/2) exp(-c_q T/m)].       (5)

The last term is absent at m=0. For T>=T0=A0 m log(2+n), it is O(1), with A0 a sufficiently large fixed constant depending on q,d. This follows by writing T=m y, bounding m^(d-1+q)/2<=n^(d-1+q)/2, and absorbing the y polynomial into exp(-c_q y/2). Uniform also above n. For m=0 take T0=1. If tau<=1 use its power subadditivity on the sector sum, and if tau>1 use the triangle inequality (q=1). Equations (3)-(5) give, for T>=max(1,T0),

    T^s ||Delta_T F||tau <= C n^sigma T^a D_T K^((d+1)/(2q)) ||F||p. (6)

Choose A>a+1. Dyadic summation yields the first term of (B), even if T0>n. The line directions and offsets may be arbitrarily close or intersect.

For the projected outlier refinement: at each sector choose a coordinate axis e_l with |nu.e_l|>=1/sqrt(d). Group all outliers by their distinct projections on that axis, so each group lies on an affine hyperplane normal to e_l. If there are M_l such groups take eps_j=1/(4 M_l) for them, keeping the line weights unchanged. Then their sum in (A) is M_l exp(-c T |nu.e_l|²/M_l)<=M_out exp(-c' T/M_out). This is uniform in sector, since M_l<=M_out. Each group is annihilated exactly by its frozen transverse shift; no subtraction of outliers is needed. Use this estimate in (5)-(6) with M_out instead of m.

## 4. Low bands and the growing-outlier threshold

For 1<=T<T0 use A85 sparse (11). With any chosen large A, after absorbing its negligible X^-M' remainder into the first term (take M'>s, n,T>=1), it is

    T^s ||Delta_T F||tau <= C n^sigma T^a [log(2+n+T)]^(B_d sigma)
                                  (1+T/n)^(-A)||F||p.           (7)

This uses a smooth Gevrey annular partition; the local estimate (6) applies to that same partition. The pinned proof also provides equivalence with the source smooth annular seminorm for tau<1 using oversampling, so there is no Ltau convolution assumption. If T0<=n, sum (7) geometrically, obtaining C n^sigma T0^a L_n^(B_d sigma)||F||p. If T0>n, sum all (7), with the polynomial tail above n absorbing log(T/n), to get C n^(sigma+a)L_n^(B_d sigma)||F||p. Fixed A0 in T0 only changes constants. This proves the second term of (B). For intermediate T in (1/(C n),1), the pinned FRH isotropic rank estimate gives C n^sigma per band, total at most C n^sigma (1+log n)^(1/tau); this is bounded by C n^(sigma+a) since a>0. At T<=1/(C n) use A87's pinned coarse theorem, costing C n^sigma off resonance. Thus (B) holds in the actual homogeneous Besov norm. The condition (C) makes (T0/n)^a L_n^(B_d sigma) bounded because B_d sigma/a=2B_d/(d-1). The result is exact log-free on the stated robust class, not an unrestricted solution. Lower bounds from collinear centers are admissible without requiring the lines or outliers to be used.

## 5. Joint rank/projection-cutoff theorem

For a fixed orthonormal basis and at most M distinct projections per axis, the exact projected-root recurrence of A23 gives every broad radial annular filter the tail
    ||F_T^*||p<=C_A (1+T/M)^(-A)||F||p.
The constants are independent of n,M and projection spacings. In particular the use of n in FRH Section 2 is replaced by M only in the tail; the actual global Hankel rank remains <=n. In FRH's absorption step (14)-(16), the factor (1+T/M)^A is comparable for T'~T uniformly, exactly as with n; the polynomial initial estimates needed for the absorption still have finite degree in T,n. Thus for p>=2 FRH (17) gives the per-band bound

    T^s ||Delta_T F||tau <= C_A n^sigma T^a (1+T/M)^(-A)||F||p.

Alternatively the same bound follows by repeating the global S_p interpolation and rank estimate with the compressed radial tail in every term; angular geometry does not depend on M. Summing dyadically above and below M proves the high-scale p>=2 part of (D).

For p<2 replace the D_T=(1+T/n)^(-A) in A85 sparse (3) by (1+T/M)^(-A) using the preceding compressed-tail FRH absorption, retaining X=2+n+T and the rank n. All subsequent errors and estimates (4)-(10) are polynomial in X times D_T and depend on n only through rank and X; their Gevrey cutoffs and chosen logarithmic parameters remain unchanged. Consequently (7) holds with (1+T/M)^(-A). Summing up to M, where log(2+n+T)<=C L_n, and above M, where log(2+n+T)<=C(L_n+log(T/M)), gives C n^sigma M^a L_n^(B_d sigma). The intermediate and coarse estimates just used cost C n^sigma(1+log n)^(1/tau), absorbed into n^sigma M^a because n<=M^d and a>0. No improved coarse cutoff is necessary. For an actual count smaller than the upper bound n, both estimates increase monotonically in n. If all projections have counts <=M then actual count<=M^d. This establishes (D).

**Matching joint lower.** Nielsen's source construction gives for each sufficiently large M an at-most-M-atom collinear common-width sum G in Lp with ||G||_B/||G||p>=c M^(sigma+a). Choose its line to be the first coordinate axis by rotation. Off resonance its full Besov seminorm is finite by the known upper, so a finite set of annular witness bands gives at least half the lower (even if an infinite supremum were involved, a finite set suffices for a fixed lower). Let g=floor(n/M), so n/(2M)<=g<=M^(d-1). Select g distinct grid locations from {1,...,M}^(d-1), in the transverse coordinate space, and translate identical copies of G by these locations times a common spacing D. The resulting sum F_D uses at most gM<=n centers and at most M coordinate projection values on each axis (the first coordinate nodes of G are identical at all copies, the other projection values are grid coordinates). For fixed M,n,G, as D->infinity,

    ||F_D||p^p -> g ||G||p^p,
    ||Delta_T F_D||tau^tau -> g ||Delta_T G||tau^tau

on each of the finitely many witness bands. This follows from compact-support approximation and disjointness of translated compact functions. At tau<1 use the inequality ||f+g||tau^tau<=||f||tau^tau+||g||tau^tau in both directions for the approximation error; at exponents >=1 use the triangle inequality. Every band of G is Schwartz since its Fourier symbol is smooth compactly supported away from zero. Therefore for D large the quotient is >=c' g^sigma M^(sigma+a)>=c'' n^sigma M^a. This lower does not require integrability of individual atoms, since each G already has the source Lp cancellation. The threshold on M merely ensures that the source lower is available. If individual atoms belong to Lp, the fixed bounded-M cases also follow by replication with one atom and fixed constants. This proves joint sharpness as stated, not a sharp log-free joint bound for p<2. The exponent in the balanced case is sigma+a/d=s(3d-1)/(2d²).

## 6. Verification and limits

[AffineCover121.lean](../sims/AffineCover121.lean) kernel-checks five integer algebraic declarations for the product expansion, nonempty-subset complement, covered-root annihilation/reconstruction and unsigned product formula, Lean 4.36.0-rc2 with standard axioms only (propext, Quot.sound). The same elementary identities used over complex scalars are explicitly proved in Section 2; the analytic argument is not end-to-end formalized. The new uniform estimates (A),(B) use only frozen shifts, positive matrix contractions and the exact local Schatten bounds. The projected-cutoff sharp joint theorem is a new synthesis of the precise A23 and A85 results with matching lower, not a claim that the earlier A23 theorem was erroneous. No independent review yet. The general p<2 endpoint for configurations with no finite line cover and no substantial projection compression, and the arbitrary-width all-real question, remain open. The next plausible step is a truly adaptive angular/physical rank estimate, not further global Gevrey cutoff tuning.
