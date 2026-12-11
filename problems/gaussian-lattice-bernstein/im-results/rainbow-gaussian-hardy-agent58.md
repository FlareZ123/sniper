# Inflated rainbow covers: half-log-per-transverse-coordinate Hardy estimates

Agent 58, 2026-12-11, #4264. Companion to [weighted rainbow covers](rainbow-cover-agent58.md), blob 4f40265496c753b2cae9e296ea366085791de1b4. Author-level analytic proof; independent review requested. This improves the logarithmic loss in the lower-ideal Hardy class and extends it to rainbow-free supports and local arbitrary orthonormal frames. It does not prove a log-free Hardy result or the unrestricted density frontier.

## 1. Statements

Use d>=2, s>0, 0<p<infinity, beta=s/d=1/tau-1/p, X_p=L_p if p>1 and real H_p otherwise. Merge coincident centers, n=|A|>=1. Let b=b(A) be the maximum rainbow-free list length of A in a fixed orthonormal frame. Let L=max(1,sqrt(n)) for arbitrary real centers, or L=max(1,min(sqrt(n),kappa)) on a translated lattice kappa^{-1} Z^d, kappa>=1. Then the inhomogeneous fine norm of any common-width Gaussian sum S satisfies
    fine_{s,tau}(S) <= C [n min(L^d,
        b^(d-1) L^(d-1) log(e+L)^((d-1)/2))]^beta ||S||_(X_p).

For p>1 the preceding A58 theorem is stronger, removing the logarithm. For fixed nonresonant Hardy p the same estimate holds for the full homogeneous norm by the existing coarse bounds. For 0<p<=1 at resonance only the fine estimate is claimed. In particular bounded b gives the sharp polynomial density exponent (d-1)s/d with logarithmic factor log(e+L)^((d-1)s/(2d)). The constant is independent of b, and thus of the number of lower ideals.

There is also a local theorem. Tile space by cubes of side kappa in original lattice axes, near sets A_nu in fixed large K kappa neighborhoods of centers c_nu, n_nu=|A_nu|. Independently choose any orthonormal frame for each nonempty A_nu, and b_nu in that frame. With t=max(1,C sqrt(log(e+kappa))) the fine and fixed nonresonant full norm are bounded by C times
    [n t^d + sum_nu min(b_nu^(d-1) n_nu kappa^(d-1)
                       (1+t)^(d-1), kappa^(2d))]^beta ||S||_(X_p).
For the full nonresonant statement add, inside the brackets if needed, the separate coarse budget
    C n (1 + log(e+kappa) + delta^-1), d=2,
    C n (1 + kappa^(d-2) + delta^-1), d>=3,
where delta=min(1,dist(d(1/p-1),Z)) for 0<p<1; for p>1 the coarse budget is just n. Take also the minimum with the universal joint rank bound when applicable. Empty neighborhoods contribute zero. This explicit additive coarse term matters if nearly all cells are extremely dense; no claim that it is always absorbed by the fine local budget. Bounded local b, or local density n_nu>=kappa^(d+1), gives the sharp polynomial exponent and the stated logarithm uniformly in the choice and number of frames.

## 2. Absolute canonical cutoff at an arbitrary minimum distance

For a nonempty finite shifted node set v_i in complex Euclidean space, put D=min_i |v_i| and mu=sum_i |v_i|^-2. In a fixed Fock parameter a>0, if mu<=epsilon_a for sufficiently small epsilon_a, there is an exact interpolant of 1 at all v_i of norm <=C_a exp(-c_a D^2). This is the absolute cutoff of A80 [flat mixed-width capacity](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a. Here is a direct proof. Take H(w)=prod_i (1-L_i(w))exp(L_i(w)), L_i=w.conj(v_i)/|v_i|^2. Globally |H|<=exp(mu|w|^2/2). On |w|<=r=D/4, the convergent logarithm series bounds |H| and |H^-1| by exp(C mu r^2). Truncate the Taylor series of H^-1 at K=floor(c_a r^2), with c_a sufficiently small compared with a. The coefficients on each complex radial line obey the Cauchy bound exp(C mu r^2)r^-k, so |1-H P_K| on r/2 is <=2 exp(C' mu r^2) 2^-K. Choose epsilon_a small enough that this is O(exp(-c D^2)). On the complement of the ball r/2, the polynomial bound exp(C mu r^2)(K+1)max(1,(|w|/r)^K), the global growth of H, and 2K log_+(|w|/r)<=2c_a |w|^2 consume only a fixed fraction of the Fock Gaussian. The remaining Gaussian tail absorbs exp(C mu r^2)(K+1) and is O(exp(-c' D^2)) in norm. The constant term has the same tail. Bounded D is trivial by the constant interpolant. This gives the asserted norm of the entire 1-HP_K, which is exactly 1 at each node.

## 3. Inflated weights and a sharp transverse-volume charge

For t>=1 define the phase-dependent coordinate weights
    w^t_(j,u)(y,eta)
      = [1 + (sqrt((y_j-u)^2+eta_j^2)-t)_+^2]^-1.
They are at least the uninflated weights. Write P_t=sum_{a in A}prod_j w^t_(j,a_j). Suppose b^(d-1)P_t<=epsilon for a sufficiently small fixed epsilon. The weighted cover theorem of the pinned A58 manuscript provides a coordinate cover whose total weight is <=C_d epsilon^(1/d). On each selected coordinate list, the minimum complex distance sqrt((y_j-u)^2+eta_j^2) is >t (since a vertex at distance <=t has weight one); and the sum of inverse squares of its shifted Fock nodes is <=C total cost, using t>=1 and the uninflated comparison. The absolute canonical cutoff in Section 2 therefore gives a coordinate interpolant of 1 of norm <=C exp(-c t^2); an empty selected list uses zero. Choose the Fock parameters small enough for products of d factors. Then 1-prod_j(1-r_j) is exact at all A and has norm <=C exp(-c t^2). Thus the minimum Fock interpolation norm satisfies
    q_A(y,eta) <= C exp(-c t^2)
      if b^(d-1) P_t(y,eta)<=epsilon.                  (1)
No smooth selection of the cover is necessary for this estimate.

For a dyadic frequency R>=C_0 t, let A_R be the base annulus of a fixed compact plateau (inner radius cR, outer CR). If |x-y|<=t and dist(eta,A_R)<=t, some coordinate j has |eta_j|>=c'R. The radial inflation and spatial shift by <=t change its denominator by at most fixed constants relative to R^2+(x_j-a_j)^2, because R>=C_0 t. Every other coordinate weight is bounded by
    [1+(|x_i-a_i|-2t)_+^2]^-1.
Consequently
    P_t(y,eta) <= C E^t_R(x),
    E^t_R(x) = sum_{a in A} sum_j
          [R^2+(x_j-a_j)^2]^-1
          prod_{i!=j} [1+(|x_i-a_i|-2t)_+^2]^-1.       (2)
This uses no relation between the orthonormal frame and the lattice. Exact integration in each coordinate yields
    int E^t_R = (d pi/R) (4t+pi)^(d-1) n.
Let G_R={x:b^(d-1)E^t_R(x)>epsilon/C}. Then
    |G_R| <= C b^(d-1) n (1+t)^(d-1)/R.              (3)
Outside G_R, every phase with |x-y|<=t and dist(eta,A_R)<=t has q<=C exp(-c t^2). This is why the logarithm costs only the transverse thickening volume, not a power from requiring the product potential itself to be inverse-logarithm small.

## 4. All-p analytic band transfer with negligible error

We give details to avoid applying a Banach multiplier theorem or Young's inequality below one. Use the exact powered Bargmann interpolation of A14 [single occupancy](single-spatial-occupancy-agent14.md), blob d498bd4257adaab2c28477247e24f770a81c19f3, and the Gaussian absorption argument of A23 [local tubes](local-tubes-gaussian-absorption-agent23.md), blob 229001cfcd476885636befd9d00cd59564d30310. For q=q_A in a fixed sufficiently small Fock parameter, int q^2<=Cn and q^2 satisfies fixed-radius phase-space submean. By Section 2, q<=C exp(-c|eta|^2) when |eta|>=C sqrt(n). The exact reciprocal-lattice phase of A12 (blob 904fb9af64fbd8898d4d1bb0bc75f13d49c88f94) gives the same absolute tail when |eta|>=C kappa on a lattice. Thus int_eta q^M<=C L^d uniformly in y, for fixed M>=1.

The exact replacement window, obtained from the M-th power of the minimum-norm interpolant of 1 in the small parameter, has Gaussian spatial envelope C q(y,eta)^M exp(-c|v|^2) in its own coordinates. This follows by the diagonal Mehler formula and Cauchy-Schwarz, since the norm in Fock parameter 1/2 is <=C q^M. Therefore
    |V_g S(y,eta)|<=C q(y,eta)^M H_c(y),
    H_c(y)=int exp(-c|y-v|^2)|S(v)|dv.
Unfiltered STFT synthesis gives |S(x)|<=C L^d int exp(-c_0|x-v|^2)|S(v)|dv. For p>=1 weighted Holder controls H_c by a Gaussian p-mean. For 0<p<1 set M_x=sup_y exp(-a_0|x-y|^2)|S(y)|, finite since S is Schwartz. Insert |S(v)|<=M_x^(1-p) exp(a_0(1-p)|x-v|^2)|S(v)|^p into the unfiltered bound. Multiplication by exp(-a_0|x-y|^2) and the completed-square inequality
    a_0|x-y|^2+c_0|y-v|^2 >= a_0 c_0/(a_0+c_0)|x-v|^2
give M_x^p<=C L^d int exp(-b|x-v|^2)|S(v)|^p dv, with b>0 by choosing a_0 sufficiently small. Since a_0<c, H_c(x)<=C M_x. Thus for every p>0, H_c(x)<=C L^K U(x) with U a fixed Gaussian p-mean and ||U||_p<=C||S||_p. By another completed square H_c(y)<=C L^K exp(epsilon_1|x-y|^2) U'(x) for a slightly wider Gaussian p-mean U', any sufficiently small fixed epsilon_1. This is a genuine local self-absorption, not convolution boundedness on quasi-Banach Lp.

Let C_R be the convolution in frequency of the fixed compact plateau at scale R, equal 1 on the usual compact LP band m_R with proportional margin, and a fixed integral-one Gaussian. Its spatial kernel is the product of a scaled Schwartz kernel and a fixed Gaussian, so the Gaussian-window synthesis packet obeys
    |C_R(D) pi(y,eta) g(x)|
      <= C exp(-c|x-y|^2-c dist(eta,A_R)^2).
For the spatial bound convolve the kernel with the Gaussian window, using the uniformly bounded Gaussian-weighted L1 kernel; for the frequency bound use Fourier inversion in absolute value with the Gaussian-smoothed symbol and Gaussian window. Their geometric mean gives the joint bound.

Let Q(x)=int exp(-delta_0|x-y|^2) q(y,eta)^2 dy deta. Its integral is <=Cn, its supremum <=CL^d, and submean gives q(y,eta)^2<=C Q(x) exp(2delta_0|x-y|^2). For x outside G_R, either |x-y|>t, dist(eta,A_R)>t, or (1) holds. Reserve a factor q and a fraction of the packet exponent to get exp(-c t^2) in every case. Retain q^2 for integration, use submean on enough remaining powers to obtain Q(x)^B, B>=beta, and choose delta_0,epsilon_1 sufficiently small. This yields
    |C_R(D)S(x)| <= C exp(-c t^2) L^K Q(x)^B U'(x),
                                                    x notin G_R.
Using int Q<=Cn and sup Q<=CL^d, critical Holder yields
    ||1_(G_R^c) C_R S||_tau <= C exp(-c t^2) L^(K+d(B-beta)) n^beta ||S||_p.
Take t=C_* sqrt(log(e+L)), C_* large enough (fixed with d,p,s), so the coefficient besides n^beta is <=L^-N for any desired fixed N. On G_R use critical Holder with (3) and ||C_R S||_p<=C||S||_(X_p). To justify this last inequality, resolve S into ordinary compact isotropic LP blocks S_T. For comparable T,R use the matching-scale bandlimited Peetre inequality and the uniformly weighted scale-1/R L1 kernel. For T<<R or T>>R the scaled symbol derivatives on the T-annulus are exponentially small in R^2 or T^2 respectively (Gaussian smoothing with proportional margins); insert a smooth cutoff at scale T and use the same bandlimited Peetre estimate. Summing with the appropriate quasi-triangle gives the uniform bound. This argument also bounds the high frequency remainder (1-P_CR)C_R S in L_tau by C exp(-cR^2)n^beta||S||_X, where P_CR is a compact lowpass equal one on m_R: use the generic individual-band rank bound C n^beta||S||_X and the exponentially small scaled symbol derivatives above CR. For compact-band transfer write m_R S=m_R C_R S+m_R(1-C_R)S. The latter is exponentially small by plateau margin and the matching-scale bandlimited estimate; insert P_CR in the first, use the just-proved high remainder bound and bandlimited Peetre for the compact multiplier m_R. This verifies
    ||m_R S||_tau <= C [b^(d-1) n (1+t)^(d-1)/R]^beta ||S||_X
                           + C L^-N n^beta||S||_X,     C_0 t<=R<=C L.
Here exp(-cR^2) errors are absorbed into L^-N by the threshold. For R<C_0 t use generic rank bound n^beta; above C L use absolute Gaussian cutoff and the same powered residual, with compact Gevrey packet if needed. The low-band cost n t^d is <=C n L^(d-1)(1+t)^(d-1), and the main bands sum geometrically because d>=2. The generic rank estimate gives the other term in the minimum.

## 5. Local arbitrary frames and coarse bands

For the lattice use t=C_* sqrt(log(e+kappa)); small bounded kappa is covered by the generic estimate. For x in cell C_nu and |x-y|<=t, y lies in a fixed small enlargement of that cell, and all far centers outside A_nu are at distance >=cK kappa. The exact entire far-cardinal construction of A58 rainbow-cover-agent58.md, Section 5, has norm <=C exp(-c kappa^2-c|eta|^2) sum_a exp(-c|y-a|^2), hence <=C exp(-c' kappa^2) by lattice packing. The bound holds with any fixed strong Fock parameter used in the product. If b_nu^(d-1)E^t_(nu,R)(x) is small, Sections 2-3 in frame nu give an exact small near residual. Combine as 1-(1-r_near)(1-r_far). It is exact at ALL shifted nodes and its norm is <=C exp(-c t^2), using t^2=O(log(e+kappa)); empty near sets use zero. This is the only change needed in (1). Thus no far coefficient truncation or assumption of stable local subsums enters.

For each nonempty cell choose the smaller measure bound between the graph-type set in (3), computed using A_nu in its frame and intersected with C_nu, and the entire cell (measure kappa^d). Empty cells give no good set. Let G_R be the union of these good sets. Its measure is <=C sum_nu min(b_nu^(d-1)n_nu(1+t)^(d-1)/R,kappa^d). Outside it the same phase dichotomy is valid: if the phase is spatially and spectrally near, the exact near+far residual is small, otherwise the packet is small. Section 4 works with the same global q and L replaced by kappa. Since only the measure of G_R and an isotropic global packet are used, frame orientations are wholly unrestricted and constants do not depend on their number. Summing bands up to C kappa gives the claimed local fine budget; low R<C_0 t cost n t^d and above C kappa the absolute reciprocal-lattice cutoff applies. The error n kappa^-N times powers of kappa is absorbed into n.

For p>1 the coarse rank estimate is C n^beta||S||_p. For nonresonant 0<p<1 use the improved lattice coarse budget from [A23 projected strip/local coarse](projected-strip-and-local-coarse-agent23.md), blob 7c2e8cd609cb266164ba944fdd918ab1145a64dc, as stated in Section 1. On real centers, or on lattice with L=sqrt(n)<kappa, use A19 [forced moment tree](fock-coarse-hardy-agent19.md), blob a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77: at fixed nonresonant p its coarse budget is n^max(1,d/2) log(e+n)^{1_{d=2}}, bounded by n L^(d-1) for d>=2. Hence the global full nonresonant statement follows. The local statement explicitly retains the appropriate coarse budget where not automatically absorbed. No new proof of the pinned coarse recurrence is asserted.

## 6. Scope

This replaces the small-product-potential threshold in earlier capped band-rank arguments with an inflated coordinate cover and an absolute canonical distance cutoff. The measure charge is exactly one high-frequency direction of integral O(1/R) and d-1 low directions thickened at sqrt(log L). The argument is for all p>0, including quasi-Banach fine bands at resonance. It gives the log loss log(e+L)^((d-1)/2) inside the budget, compared with the larger powers in earlier lower-ideal Hardy results; the log-free Lebesgue result remains stronger in its range. The result is analytic, not fully Lean-formalized; the combinatorial denominator and cover arithmetic were kernel-checked in RainbowCover58.lean. External priority and independent review remain open; no original-count change.
