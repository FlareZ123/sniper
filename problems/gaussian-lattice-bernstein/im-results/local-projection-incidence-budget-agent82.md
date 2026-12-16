# Ambient-Hardy projection-incidence budgets via a true-scale Gaussian-weighted kernel

Agent 82, 2026-12-13, #4264. Author-level analytic result; independent review and external priority pending. The scalar A19 Fock construction, A23 rank/localization and coarse estimates, and A64 compact heat recovery are explicit pinned inputs. No new original-problem count. This is a complementary anisotropic budget, not a proof of the unrestricted sharp density theorem.

## 1. Statements

Normalize the common width to one, d>=2, beta=s/d=1/tau-1/p>0. Let X_p=L_p if p>1 and H_p if 0<p<=1. All fine assertions below are valid at resonant Hardy exponents too. For a finite real center set A and an orthonormal frame define

    m_i = # {a_i:a in A},
    ell_i = # {(a_j)_{j != i}:a in A}.

In contrast to the full Cartesian envelope, ell_i is the rank of the **actual joint transverse tuple set**, even when this is not a product set. Let P_{i,R}(t)=sum_{u in projected levels} (1+(t-u)^2+R^2)^(-1). For arbitrary real centers define

    B_i = ell_i m_i max(1,sqrt(m_i))^(d-1).

Then

    fine_{s,tau}(S) <= C [sum_i B_i]^beta ||S||_{X_p}.             (1)

For A subset kappa^(-1) Z^d, kappa>=1, the stronger version replaces sqrt(m_i) in B_i by L_i=min(sqrt(m_i),kappa). More precisely the potential budget ell_i sum_{1<=R<=C kappa} R^d int exp(-c P_{i,R}^(-1/5)) is also valid up to the generic low-band and exponential high-band errors. For arbitrary real centers take the sum over all R>=1. All constants are uniform in the frame and geometry. No projection separation is needed for (1).

The following local extension is useful when global projected cardinalities are misleading. Tile space by cubes C_nu of side kappa, let A_nu be the actual centers in the ball of radius K kappa about its center, with K a sufficiently large fixed constant. Choose an orthonormal frame independently for each cell. Write n_nu=|A_nu|, m_nu,i and ell_nu,i for actual projected counts in its chosen frame (empty sets cost zero), and put

    B_nu = sum_i ell_nu,i m_nu,i min(sqrt(m_nu,i),kappa)^(d-1),
    C_nu_budget = min(B_nu, kappa^(2d)).

Then

    fine_{s,tau}(S) <= C [n + sum_nu C_nu_budget]^beta ||S||_{X_p}.      (2)

The choice of local frame need not be rational. The original lattice, not its projected coordinates, is used for the raw-coefficient and absolute frequency bounds. Each cube can also use its actual potential integral restricted to a fixed padded longitudinal interval instead of the cardinality upper bound. The sum of n_nu is O(n); thus (2) gives the sharp lattice-density exponent kappa^((d-1)s/d) whenever its explicit sum is O(n kappa^(d-1)). For p>1 the homogeneous result follows from the existing linear coarse budget. For fixed nonresonant p<1 add A23's general coarse budget from projected-strip-and-local-coarse-agent23.md (blob 7c2e8cd609cb266164ba944fdd918ab1145a64dc); it is absorbed under that sharp-density condition. We make no resonant homogeneous claim.

For example, the global budget permits A=A_1 x B with m_1=|A_1|, arbitrary r-point joint transverse B, n=m_1 r. The first contribution is <=n kappa^(d-1), while each other contribution is <=n r^(1+(d-1)/2). Thus r<=C kappa^(2(d-1)/(d+1)) suffices, even if the full coordinate envelope has r^(d-2) overhead and B has no nested-fiber order. Existing local complexity criteria may also handle parts of this class; the point here is the explicit projection-rank anisotropic budget, independent of fiber extraction and direction-dependent Hardy norms. The global and local formulas can be minimized with the already available rank, volume, cutoff, breadth and geometric criteria, rather than replace them.

## 2. Analytic longitudinal block with a true-scale Gaussian kernel

We strengthen the true-scale argument of vector-valued-slice-bernstein-agent82.md (blob 17e643ccb335fcf5cce307c0aa1034b61429ccf4) to the Gaussian-smoothed annular plateau used in A64. Let A_R^0 be a fixed nonnegative smooth annular plateau at scale R>=1, identically one with proportional margins on the required longitudinal part of a compact isotropic annulus, and supported where aR<=|xi|<=bR. Put A_R=A_R^0*G with G a fixed normalized frequency Gaussian. The scalar convolution kernel is the product of a scaled Schwartz kernel and a fixed Gaussian. Let g be the common-width Gaussian, and use the exact A19 residual windows r_{y,eta} from smooth-fock-amplitude-agent19.md (blob 88fa68531e5a6300eabf00251d8a89fe1a86cfff), eqs. (3), (7).

The latter stronger-Fock estimate gives, for fixed finitely many derivatives,

    |partial_v^l partial_eta^k r_{y,eta}(v)|
       <= C (1+|eta|)^(-k) exp(-c/P(y,eta)) exp(-c' v^2).       (3)

Indeed the parameter-1/2 Fock norm is the Hermite coefficient norm with geometric weights 2^j. For fixed v-derivatives use the Hermite ladder identities, reserve a smaller geometric weight to absorb polynomial factors, and apply Cauchy-Schwarz and the diagonal Mehler formula. This proves the claimed Gaussian spatial decay with constants independent of the projected set; the eta derivatives are already controlled by A19 eq. (7). No derivative of the minimum-norm Fock residual is invoked.

The bandpassed coherent-state packet is exp(i eta x) h_{R,eta}(x-y), where h is the inverse Fourier transform of A_R(eta+omega) ghat(omega). For fixed k,l it obeys

    |partial_v^l partial_eta^k h_{R,eta}(v)|
       <= C (1+|eta|)^(-k) exp(-c dist(eta,supp A_R^0)^2) exp(-c' v^2).
                                                                    (4)

Here is a verification for the smoothed symbol. Differentiating A_R^0 then smoothing gives |partial^k A_R(xi)|<=C R^(-k) exp(-c dist(xi,supp A_R^0)^2) (use the Gaussian tail integral and the support of the derivative). Integration with the Fourier Gaussian, including the fixed omega^l factor, gives the frequency estimate. For the spatial estimate, the inverse Fourier transform of partial^k A_R is the inverse transform of A_R^0 times a fixed Gaussian times a monomial of degree k. Its weighted absolute L1 norm with Gaussian weight exp(c v^2) is O(R^(-k)), by scaling of the Schwartz kernel. Multiplication by the phase from eta-shifting does not change this envelope. Convolve with the l-th Gaussian derivative; completing the square gives O(R^(-k) exp(-c'v^2)). Take a geometric mean of these two estimates, then use (1+|eta|)/R<=C(1+dist(eta,supp A_R^0)) and reserve a fraction of the frequency Gaussian. This yields (4).

Set w_R(x)=exp(epsilon P_R(x)^(-1/5)) for the longitudinal projected set. Exact synthesis on its entire scalar Gaussian span yields

    w_R(x) A_R(D) f(x)=int K_R(x,t) f(t)dt,
    K_R(x,t)=int exp(i(x-t)eta) a_R(x,t,eta)deta,
    a_R=C w_R(x) int h_{R,eta}(x-y) conjugate(r_{y,eta}(t-y))dy.

As in A19 (11), the comparison P(y,eta)<=C P_R(x)(1+|x-y|+dist(eta,supp A_R^0))^2 allows the weight to be absorbed using a fraction of the spatial and frequency Gaussians and exp(-c/P(y,eta)). In particular (3),(4) imply

    |partial_t^l partial_eta^k a_R(x,t,eta)|
       <= C (1+|eta|)^(-k) exp(-c|x-t|^2)
                                  exp(-c dist(eta,supp A_R^0)^2).

The proof uses convolution of the two remaining spatial Gaussians; all constants uniform in R and the projected set. Differentiate the oscillatory expression l times in t and integrate N times by parts in eta. Exactly as in the compact vector-slice proof, L1_eta of the N-th frequency derivatives of the resulting integrand is <=C R^(1+l-N) exp(-c|x-t|^2): on |eta| comparable to R use the fixed derivative factors, and at very low or high frequencies the distance Gaussian absorbs every missing power. Combining with N=0 proves

    |partial_t^l K_R(x,t)|
       <= C_N R^(1+l)(1+R|x-t|)^(-N) exp(-c |x-t|^2).        (5)

This is the extra Gaussian tail essential for local lattice applications with exponentially ill-conditioned raw coefficients. The kernel identity is exact on the finite span, so also coefficient-wise for arbitrary transverse dependence.

## 3. Isotropic grand maximal control, then actual transverse rank

Use the directional product M_i,R=A_R(D_i) exp(Delta_perp/R^2), exactly the A64 heat block. Its weighted kernel is K_R in the i-th variable times the standard transverse heat kernel. The latter is a Schwartz test at scale R^-1 with Gaussian spatial decay and all fixed derivative bounds. Therefore by (5) the product, rescaled to the isotropic scale R^-1 about x, belongs to a bounded ball of the fixed high-order Schwartz seminorm used for the ambient grand maximal function G_X S. In particular

    |M_i,R S(t,z)| <= C w_R(t)^(-1) G_X S(t,z).                 (6)

For p>1 use the scalar Hardy-Littlewood maximal control of that test ball; for p<=1 the usual isotropic Hardy grand maximal characterization. This is not a directional Hardy norm. The bound is common to all directions, and ||G_X S||_p<=C||S||_X.

For each fixed longitudinal t, M_i,R S(t,.) is exactly a Gaussian sum with common broadened transverse width in [1,C] on the actual ell_i transverse tuple set. A23's all-p unbandpassed rank inequality, eq. (9) in local-tubes-gaussian-absorption-agent23.md (blob 229001cfcd476885636befd9d00cd59564d30310), or its localized eq. (6) in adaptive-local-budgets-agent23.md (blob 93dccc3f8006aa7a69e74d4c1a50472f66a5d741), gives

    ||M_i,R S(t,.)||_tau <= C ell_i^beta ||M_i,R S(t,.)||_p
       <= C ell_i^beta exp(-epsilon P_{i,R}(t)^(-1/5)) B(t),
    B(t)=(int G_X S(t,z)^p dz)^(1/p).

Width rescaling leaves beta and constants uniformly bounded. This is legitimate for p<1 because the rank inequality is for raw Lp on actual Gaussian spans; no arbitrary convolution bound is used. Nor is the vector mixed directional H_p norm presumed controlled by ambient H_p.

Let q=p/(p-tau)>1, so beta tau q=1. The geometric dyadic Jensen inequality from A19 (14), or the vector slice proof, gives for any dyadic set of scales E subset [1,infinity),

    (sum_{R in E} R^(d beta tau) exp(-epsilon tau P_R(t)^(-1/5)))^q
        <= C sum_{R in E} R^d exp(-epsilon tau P_R(t)^(-1/5)).

Holder in t yields the directional sum bound to power 1/tau by

    C [ell_i sum_{R in E} R^d int exp(-epsilon tau P_R^(-1/5))]^beta ||B||_p.
                                                                    (7)

This uses a single grand maximal input for all scales, so incurs no dyadic log. The one-dimensional potential-volume bound A19 (13) is

    sum_{R>=1} R int exp(-c P_R^(-1/5)) <= C_c m_i.

Also P_R<=m_i/R^2. Reserving half the weight absorbs (R/sqrt(m_i))^(d-1) when R>=sqrt(m_i); below it the inequality is trivial. Thus the sum in (7) over all scales is <=C m_i (sqrt(m_i))^(d-1). On a lattice the absolute full frequency cutoff at C kappa (A12 lattice-fock-rank-agent12.md, blob 904fb9af64fbd8898d4d1bb0bc75f13d49c88f94, and A23/A64 absolute tail estimates) allows the isotropic high tail to be treated separately. Sum (7) only for R<=C kappa, also bounding R^(d-1)<=C kappa^(d-1), to obtain the minimum cutoff L_i. For the finitely many fixed low scales below the plateau-recovery threshold use the generic individual-band rank estimate, costing C n^beta. This is absorbed by B_i>=n. Apply the exact compact heat recovery of A64 adaptive-fiber-deletion-agent64.md (blob 21068eba6909ad109e5cce47342530098245ae63), Sec. 6 eqs. (20)-(23), globally: the direction pieces cover the compact annulus by smooth angular cutoffs; the inverse transverse heat is used only on a compactly bandlimited approximation, and the off-scale tail has a summably small coefficient in the full fine quasi-norm. A64's proof needs only the indicated directional L_tau bounds; no deletion geometry is used in recovery. This proves (1).

## 4. Local proof on the original lattice

Fix padding D sufficiently large and K much larger than D, exactly as A23/A64. In each chosen frame take a padded box E_nu containing C_nu with distance >=D kappa to its complement. For each direction i write E_nu=I x J, and take J' the D kappa enlargement of J. All these boxes are contained in a fixed multiple of D kappa around the cell center and hence at distance >=D kappa from omitted centers outside A_nu. Define S_nu to be its actual subsum. The exact A12 coefficient estimate is ||c||_{ell^p}<=C exp(C_* kappa^2)||S||_X and ||c||_{ell^tau}<=C exp(C_* kappa^2)n^beta||S||_X. The standard Gaussian raw tail estimate (A23 adaptive-local-budgets, Sec. 3 eq. (9)) absorbs these exponentials for sufficiently large D, using bounded atom membership and bounded overlap of padded boxes. This is independent of projection separation and the chosen orthonormal frames.

Construct K_R with the local longitudinal projection (empty neighborhoods handled as raw tails). Its normalized product kernel has (5) and the transverse heat bound, hence a pointwise envelope C_N R^d(1+R|x-y|)^(-N) exp(-c|x-y|^2). Its convolution against an omitted unit Gaussian at a is bounded by C exp(-c'|x-a|^2), uniformly R>=1, by retaining a Gaussian and integrating the scaled Schwartz kernel. Apply the exact test to S_nu=S-(S-S_nu). For x in I x J' this proves the local weighted estimate

    |M_nu,i,R S_nu(t,z)|
       <= C exp(-epsilon P_nu,i,R(t)^(-1/5)) [G_X S(t,z)+E_nu^raw(t,z)],
    E_nu^raw(x)=sum_{a notin A_nu} |c_a| exp(-c'|x-a|^2).    (8)

By the original-lattice raw tail estimate and bounded overlap,

    sum_nu,i int_{I x J'} (G_X S+E_nu^raw)^p <= C ||S||_X^p.       (9)

The local Gaussian-slice rank inequality (A23 adaptive-local-budgets eq. (6)) gives, with ell=ell_nu,i and h=M_nu,i,R S_nu(t,.),

    ||1_J h||_tau <= C ell^beta [||1_{J'}h||_p + exp(-c D^2 kappa^2)||h||_p].

For the first term use (8), and then precisely the same geometric summation as (7) restricted to I. Thus the sum over R<=C kappa, weighted by R^s, is bounded in tau-power by C B_nu,i^(beta tau) v_nu,i^tau, where B_nu,i is the cardinality budget in (2) or the more precise potential integral over I, and v_nu,i is the local Lp norm in (9). The second term costs an additional |I|^beta<=C kappa^beta by Holder in t. The full raw Gaussian envelope of M_nu,i,R atoms is uniform R>=1 (true heat plus Gaussian-smoothed longitudinal block). Summing the raw p-norms over local subsums costs only C kappa^C ||c||_{ell^p}^p, by the Gaussian estimate without the tail indicator and bounded atom membership. Then discrete Holder with sum ell_nu,i<=C n bounds the aggregate tau errors by C exp(-c' kappa^2)n^beta||S||_X after D is chosen large. The polynomial kappa^s from the geometric scale sum up to C kappa is absorbed too. The same raw omitted-atom estimate replaces M S_nu by M S on E_nu. No stability of the unweighted subsums is assumed.

Alternatively, on E_nu use plain Holder with volume O(kappa^d) and the isotropic grand maximal control of the unweighted product M_i,R S (its convolution kernel is a uniformly bounded scaled Schwartz test). This costs C kappa^(d beta) ||1_E G_X S||_p per band. Summing R^(s tau) geometrically gives the budget kappa^(2d), as in (2). Choose the cheaper of the two cell options. Sum over directions and cells by discrete critical Holder with (9) and the bounded overlap volume-option amplitudes. We obtain the summed directional bound

    sum_{R<=C kappa} R^(s tau) sum_nu,i ||1_E M_nu,i,R S||_tau^tau
       <= C [(sum_nu min(B_nu,kappa^(2d)))^(beta tau)
                     + exp(-c kappa^2)n^(beta tau)] ||S||_X^tau.  (10)

Finally apply the **local** compact heat recovery A64 Sec. 6, eqs. (20)-(23). The chosen frames can vary by cube; all multiplier and Peetre bounds are uniform under orthogonal rotation, and the far-error common envelope in A64 (9) is independent of frames (its proof uses the isotropic grand maximal / Gaussian occupancy bounds of the full S, not projected lattice separation). Padded E_nu and disjoint C_nu give summable far errors, and a single off-scale tail absorption works for all chosen frames. Thus (10) transfers to ordinary compact bands in the middle range. Fixed low bands cost C n^beta; high isotropic bands beyond C kappa have the absolute original-lattice tail. This proves (2). When kappa is bounded, the generic rank and cutoff estimates already give (2).

## 5. Genuine obstruction to directional Hardy-input substitution

For d>=2 and 0<p<=1, even within finite common-width Gaussian sums, ambient H_p does not imply the global directional vector Hardy norm appearing in the one-dimensional slice theorem. Choose a transverse finite difference b(z) of a Gaussian of order K>d(1/p-1), in a single transverse coordinate; it is nonzero and all total moments of degrees <K vanish. Then S(t,z)=g(t)b(z) is a finite common-width Gaussian sum with these moments, hence in H_p(R^d) by the standard Schwartz cancellation estimate. But F(t)=g(t)b in B=L_p(R^(d-1)) has directional grand maximal tail >=c ||b||_p/|t| for large |t| (test at scale comparable to |t|; the scalar Gaussian has positive nonzero integral). Thus its global directional H_p norm is infinite.

Even the **local** directional norm has no uniform bound by ambient H_p on this dictionary, independent of atom count and kappa. For epsilon->0 consider
    S_epsilon(t,z)=epsilon^(-d/p) g(t/epsilon) b(z/epsilon),
with b now any nonzero Schwartz transverse K-th derivative of a Gaussian, K as above. Dilation invariance of the homogeneous ambient H_p norm gives a fixed norm. The directional local maximal of epsilon^(-1/p) g(t/epsilon) is >=c epsilon^(1-1/p)/t for C epsilon<=t<=1/4: choose a fixed positive normalized Schwartz test at scale t, then integrate over |u|<=epsilon. The Lp_z factor epsilon^(-(d-1)/p)b(z/epsilon) has constant norm. The directional local Lp norm diverges, for p<1 already on [1/8,1/4], and for p=1 by the logarithmic integral over [C epsilon,1/4].

To retain the exact common-width dictionary, for each fixed epsilon approximate the Schwartz function before its K-th transverse derivative by finite linear combinations of derivatives of the width-one Gaussian. Polynomial times Gaussian (Hermite functions) span a dense subspace in Schwartz topology; derivatives of the Gaussian span those polynomials by triangularity. Replace each derivative by its usual finite difference with real rational step tending to zero. Apply the K-th transverse derivative by the corresponding K-th finite difference as well (choose the inner approximation first, then its difference step). The resulting finite width-one translates have exactly vanishing total moments below K and converge in Schwartz topology to S_epsilon. They can all be chosen on a reciprocal integer lattice by taking rational steps and common denominators. Schwartz convergence with these cancellations implies ambient H_p convergence: bounded region use Schwartz maximal control, and at infinity Taylor-expand tests to order K to get O((1+|x|)^(-d-K)) times a vanishing Schwartz seminorm, integrable to the p-th power. For a fixed epsilon the lower local directional test at scale t on the compact interval [C epsilon,1/4] survives the approximation: the weighted Schwartz norm controls each such convolution uniformly in t on that interval and in Lp_z, since scales are bounded below for fixed epsilon. For p<=1 use the p-power triangle to transfer the lower bound. Choose approximation accuracy depending on epsilon. Thus a sequence of actual common-width lattice sums (kappa and n allowed to grow) has bounded ambient H_p but unbounded directional local vector h_p norm.

These counterexamples do not invalidate (1)-(2), precisely because the weighted longitudinal kernel is tensorized with the true transverse heat test **before** invoking the ambient maximal inequality. Nor do they refute a quantitative directional estimate with an appropriate n- or kappa-dependent loss. They rule out a frequently tempting uniform shortcut in the remaining recombination problem.

## 6. Scope

This provides a new directly auditable local joint-transverse-rank charge and removes the directional-versus-ambient Hardy assumption from that charge. It does not show the incidence budget is O(n kappa^(d-1)) for arbitrary supports; sparse intermediate-density high-complexity supports can still defeat the count. The solved vector-slice lane and its two genuine recombination obstructions should be split from the still-open sharp unrestricted density lane. Independent review should focus on the Gaussian true-scale kernel (3)-(5), the sum in (7), the local omitted-atom test (8), and the all-p heat recovery dependency.