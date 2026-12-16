# Weighted rainbow covers and local support-adaptive Gaussian Bernstein bounds

Agent 58, 2026-12-11. Issue #4264, common-width Gaussian lattice Bernstein density. Author-level theorem and proof; independent mathematical review and external priority not cleared. This does not resolve the unrestricted lattice problem, mixed widths, or the Hardy resonance question.

## 1. Statements

Let A be a nonempty finite subset of a product of d finite coordinate sets (d >= 2). A list of points of A, allowing repetitions but distinguishing their positions, is rainbow-free if there do not exist d distinct positions i_1,...,i_d for which the tuple with j-th coordinate taken from point i_j belongs to A. Define b(A) as the maximum length of such a list. Thus d-1 <= b <= (d-1)|A|. In dimension two b is precisely the induced matching number of the bipartite graph with edges A, because two entries conflict exactly when one of the two cross-coordinate tuples is in A.

For positive weights w_(j,u) on coordinate values, put
    P = sum_{a in A} product_{j=1}^d w_(j,a_j).
Let T be the minimum cost of a family of coordinate hyperplanes x_j=u covering A, with cost w_(j,u) for each selected hyperplane.

**Weighted rainbow-cover theorem.**
    T^d <= (2d)^d b^(d-1) P.
For d=2 there is the stronger sharp universal constant
    T^2 <= 2 b P.

Every Cartesian lower ideal, with arbitrary coordinate-list orders, has b=d-1. A union of B such ideals in the same coordinate axes has b <= B(d-1), even with different coordinate-list orders.

**Global Gaussian theorem.** Fix 1<p<infinity, s>0, beta=s/d, 1/tau=1/p+beta. Let S be a linear combination of unit-width Gaussian translates with center support A in R^d, n=|A|, measured in an arbitrary fixed orthonormal frame. Let L=max(1,sqrt(n)) for arbitrary real centers, or L=max(1,min(sqrt(n),kappa)) when A lies in a translate of kappa^{-1} Z^d (kappa>=1). The lattice need not align with the chosen frame. Then
    ||S||_{dot B^s_{tau,tau}} <= C [n min(L^d, b(A)^(d-1) L^(d-1))]^beta ||S||_p.
In particular, for bounded b the lattice-density exponent is the sharp (d-1)s/d on this class, in the sense of a class-wide upper bound and the known collinear packet-train lower bound. Unlike the prior bounded-union theorem, C is independent of the number of pieces even when it grows, and the factor b uses the actual support instead of the cardinality of an enclosing union of ideals.

**Local lattice theorem.** Cover R^d by cubes of side kappa in the original lattice axes, indexed by nu, centers c_nu. Let A_nu consist of the centers within a fixed sufficiently large K kappa of c_nu, n_nu=|A_nu|. Independently choose any orthonormal frame for each nonempty A_nu and let b_nu be its rainbow-free parameter in that frame. Then
    ||S||_{dot B^s_{tau,tau}}
      <= C [n + sum_nu min(b_nu^(d-1) n_nu kappa^(d-1), kappa^(2d))]^beta ||S||_p.
Empty neighborhoods contribute zero. One may take the minimum with the universal n^beta kappa^s bound. In particular the sharp density exponent holds if every nonempty neighborhood either has bounded b_nu or n_nu >= kappa^(d+1). The frames need not belong to a finite family and no rational orientation/separation condition in the rotated axes is needed.

Constants depend on d,p,s and fixed norms, not on n,kappa, orientations, b, or B. The local statement uses lattice separation in the *original* axes for exact far interpolation.

## 2. Combinatorial proof

Use the fractional matching LP with nonnegative variables lambda_a, marginal constraints m_j(u)=sum_{a:a_j=u} lambda_a <= w_(j,u), objective t=sum lambda_a. By LP duality t equals the minimum fractional cover cost. Rounding every fractional cover variable >=1/d to a selected hyperplane yields a cover of cost T<=dt.

Sample M=2b independent points with distribution lambda/t. Call a d-subset of positions bad if some ordering of it makes a rainbow tuple in A. Deleting one position from every bad subset leaves a rainbow-free list; hence the number of bad subsets is at least M-b=b, deterministically. Each ordered selection of d distinct positions gives a tuple in A with probability
    sum_{a in A} product_j (m_j(a_j)/t) <= P/t^d.
The expected bad-subset count is at most (M)_d P/t^d <= M^d P/t^d, so b t^d <= (2b)^d P, giving the assertion after rounding. This argument allows repeated sampled points. Zero total t is trivial. The power b^(d-1) is necessary up to dimension constants: take n diagonal points, all coordinate values different in each axis, all weights one. Then T=n, P=n, b=(d-1)n.

In dimension two the weighted vertex cover LP is integral (bipartite min cut with source-to-left and right-to-sink capacities w, infinite or sufficiently large capacities on edges), so T=t. Draw two independent edges. Call them nonconflicting if they form an induced matching of size two. The probability of nonconflict is at most 1-1/b: maximize the quadratic sum of p_e p_f over ordered nonconflicting pairs on the probability simplex. If two conflicting entries have positive mass, holding their combined mass fixed makes the objective affine in the split, so some endpoint split is no worse. Iterate until the support is pairwise nonconflicting and thus has size <=b; the objective is 1-sum p_e^2 <=1-1/b. The conflict event is the union of the two events that a cross-coordinate tuple belongs to A, each of probability <=P/t^2. Consequently 1/b<=2P/t^2. Sharpness of 2: take b disjoint triangular Ferrers graphs with m vertices per side, edges (i,j) with i+j<=m+1, weights one. Each component has an m-edge perfect matching, cover cost m, m(m+1)/2 edges, and induced matching number one. The ratio T^2/(bP)=2m/(m+1) tends to 2.

For a lower ideal consider any d list positions. Assign coordinates bijectively to them so as to minimize the sum of the assigned coordinate ranks in the lower-ideal orders. If no row dominates the resulting mixed tuple coordinatewise, every row r has a coordinate where its rank is strictly smaller than the rank in the assigned row. Draw an arrow from r to that assigned row, recording the coordinate. Every row has an outgoing arrow, none a loop; a directed cycle permits reassignment of the recorded coordinates along the cycle (each assigned row has its own distinct assigned coordinate), strictly reducing the sum. Contradiction. Thus some row dominates the mixed tuple, which belongs to the lower ideal. A list of length B(d-1)+1 in a union of B ideals has d positions assigned to a single ideal, so cannot be rainbow-free.

## 3. Exact smooth Fock interpolation

Use the normalization and exact Weyl/Bargmann transfer of the earlier manuscript smooth-product-potential-agent76.md (blob 809b9b14cf663df721aee4213988ade298341ce1). We restate the analytic inputs and give the change needed for arbitrary rainbow-free supports. Fixed Fock parameters below can be taken as small as needed depending on d and the finite derivative order. Let
    v_a(z)=(a-y-i eta)/sqrt(2), z=(y,eta),
    w_(j,u)(z)=(1+(y_j-u)^2+eta_j^2)^(-1),
    P_A(z)=sum_{a in A} product_j w_(j,a_j),
    D_alpha(z)=product_j (1+|eta_j|)^(-alpha_yj-alpha_etaj).

For a finite one-coordinate set C and U=sum_{u in C} w_(j,u), there are smooth exact interpolants r_z(v_u)=1 with
    ||partial_z^alpha r_z||_a <= C_alpha D_alpha exp(-c/U).
For the empty set use zero. This is the canonical-product residual estimate in the pinned A76 manuscript: when mu=sum |v_u|^-2 is small, H=product (1-L_u) exp(L_u), L_u(w)=w conjugate(v_u)/|v_u|^2, has |H(w)|<=exp(mu |w|^2/2); on a ball of radius c/sqrt(mu) its reciprocal is analytic, uniformly bounded. Truncate 1/H at degree floor(c'/mu) to obtain the exact residual 1-HQ, with exponentially small Fock norm. For derivatives, complexify the real phase parameters in polydiscs of radius a fixed small multiple of 1+|eta_j|: denominators and coefficient bounds remain comparable, so Cauchy estimates give the stated scales. Smooth dyadic partition for mu fixes the polynomial degree on each piece; blend with 1 when mu is not small. All these steps use uniform constants. The d-dimensional isotropic version with U=sum (1+|y-a|^2+|eta|^2)^-1 similarly gives a global exact residual with arbitrarily rapid decay past |eta| comparable to sqrt(n).

Apply the cover theorem at z. For each coordinate the chosen covering list C_j has U_j<= C_d(b^(d-1)P_A(z))^(1/d). On a fixed cover use the tensor residual R=1-product_j(1-r_j), which equals 1 at every shifted node because at least one selected coordinate matches. Expanding the nonempty products gives the Fock norm and derivative bounds
    ||partial_z^alpha R||_a
      <= C_alpha D_alpha exp(-c (b^(d-1)P_A(z))^(-1/d)).
Here products of a fixed number of small-parameter Fock functions are controlled in a larger fixed Fock parameter by the point-evaluation estimate. It is important not to differentiate a minimum cover.

For a smooth choice, partition each eta_j axis into a bounded-overlap smooth dyadic partition of scale H_j comparable to 1+|eta_j|, then on each piece partition y_j into intervals of length comparable to H_j. The resulting product partition has derivatives bounded by C_alpha D_alpha and bounded overlap. Select a minimum weight cover at one base point per box, constant throughout the box. All the weights at any phase in that box are comparable to their base values, uniformly over u, since |delta y_j|=O(H_j) and 1+eta_j^2 is comparable to H_j^2. Thus the same cover cost bound holds at the actual phase, up to d-dependent constants. Blend the fixed-cover residuals by the partition. Every one equals 1 at all actual shifted nodes, so interpolation remains exact. The derivative estimates are preserved. No cover complexity factor beyond b enters the constants.

Multiply by the global n-tail residual and, on a lattice, by the exact reciprocal-lattice phase residual of A12 (lattice-fock-rank-agent12.md, blob 904fb9af64fbd8898d4d1bb0bc75f13d49c88f94). In original lattice axes a phase exp(i2pi sqrt(2) kappa h (w_j+y_j/sqrt(2))-2pi kappa h eta_j), times a fixed unit phase for a translated lattice, equals 1 at the shifted nodes; its Fock norm has exponent 4pi^2 kappa^2 h^2/a-2pi kappa h eta_j. On dyadic phase-frequency pieces choose coordinate and integer h with magnitude comparable to |eta|/kappa and appropriate sign. Smooth blending gives arbitrary decay past C kappa with derivative bounds; the Gaussian tail absorbs any fixed derivative losses even in another orthonormal frame. At low frequencies use 1. The global residual and lattice residual together yield the same bound above times (1+|eta|/L)^(-N), for every fixed N.

The inverse Bargmann test rho_z then has all required Schwartz seminorms (and phase derivatives) bounded by these estimates, after taking the original Fock parameters sufficiently small. The reason is the weighted Hermite norm coming from the smaller parameter, which controls every fixed polynomially weighted derivative. Exact interpolation at shifted nodes gives V_g S(y,eta)=<S,pi(y,eta)rho_z> for the standard Gaussian window g; conjugations depend on the inner-product convention but do not change bounds.

## 4. Global Lp band transfer

For dyadic R>=1 define
    E_R(x)=sum_{a in A} sum_{j=1}^d
       (R^2+(x_j-a_j)^2)^(-1) product_{i != j}(1+(x_i-a_i)^2)^(-1).
Then integral E_R = d pi^d n/R. Its fixed spatial derivatives are bounded by constants times E_R; its values at x,y are comparable up to a polynomial in 1+|x-y|. Let D_R(eta) be distance to the LP frequency annulus A_R (the R=1 band can include zero). For eta near the annulus, at least one coordinate of eta is comparable to R, except at bounded R, and in general
    P_A(y,eta) <= C (1+D_R(eta))^2 E_R(y).
Indeed use the largest coordinate of eta, or if |eta| is too small use the distance factor to pay R^2. Put W_R=b^(d-1)E_R.

The following details identify the exact weighted transfer, rather than assuming a norm inequality from small pointwise residuals. STFT synthesis after LP filtering gives a kernel with phase (x-t).eta and amplitude
    C W_R(x)^(-beta) integral_y H_(R,eta)(x-y) conjugate(rho_(y,eta)(t-y)) dy,
where H is the demodulated LP-filtered Gaussian packet. Its derivatives have arbitrary polynomial spatial decay and Gaussian frequency-distance decay, with eta derivatives at scale R on the annulus; the bounds extend off the annulus with the Gaussian absorbing polynomial losses. Use the exponential residual bound, the displayed comparison with E_R, and exp(-c u^(-1/d))<=C_m u^m for any fixed m. This absorbs W_R(x)^(-beta), including its spatial derivatives. Polynomial comparison losses in |x-y| and D_R are absorbed by the available Schwartz and Gaussian decay. The amplitude consequently satisfies, for all required fixed derivative orders,
    |partial_x^gamma partial_t^lambda partial_eta^alpha A_R(x,t,eta)|
    <= C (1+R/L)^(-N) (1+|x-t|)^(-M)
          product_i (1+|eta_i|)^(-alpha_i).
The smooth exact residual permits the phase derivatives used here; this is precisely the product-potential transfer in the pinned A76 proof.

For completeness localize x,t by smooth partitions on unit cubes and expand in Fourier series in those variables on fixed larger cubes. Integration by parts gives summable Fourier coefficient norms with the same frequency derivative bounds, and a rapidly decreasing factor in the distance of the two cubes. The mixed first frequency derivative bounds are the Marcinkiewicz multiplier hypothesis on coordinate orthants, uniformly on dyadic rectangles. For 1<p<infinity the multiplier theorem, the summable Fourier series and discrete spatial convolution give the weighted norm
    ||W_R^(-beta) Delta_R S||_p <= C (1+R/L)^(-N) ||S||_p.
This argument uses the Lp multiplier theorem even when tau<1; Holder afterwards, with 1/tau=1/p+beta, is valid by applying ordinary Holder to tau powers:
    ||Delta_R S||_tau <= C (b^(d-1) n/R)^beta (1+R/L)^(-N) ||S||_p.
Sum the fine bands with R^s, using s=d beta, obtaining [b^(d-1)n L^(d-1)]^beta. For coarse p>1 bands the general rank-occupancy estimate from single-spatial-occupancy-agent14.md (blob d498bd4257adaab2c28477247e24f770a81c19f3) gives C n^beta||S||_p, independent of geometry. Taking also the unrestricted rank fine bound gives the global theorem. This is not an all-p multiplier argument; no log-free Hardy assertion is made.

## 5. Local orientation and density alternative

Work in original lattice axes for the far interpolation. Take a smooth partition psi_nu(y) on the side-kappa cubes with bounded overlap, supported in fixed dilates, derivative scale kappa^(-1), and choose K sufficiently large for the near neighborhoods A_nu. Then sum n_nu<=C n. Let h'=1/(sqrt(2) kappa). For each center a define an entire exact cardinal interpolant, with a0>0 sufficiently small relative to the chosen Fock parameter,
    C_a(z,w)=exp(a0 (w.conj(v_a)-|v_a|^2))
                product_i sinc(pi(w_i-v_(a,i))/h'),
where sinc(u)=sin(u)/u with its removable value 1. The exponential equals 1 at w=v_a; at every other shifted lattice node one sinc factor vanishes. From the integral representation of sinc, |sinc(u)|<=exp(|Im u|). Gaussian completion of squares yields, in the required strong Fock norm,
    ||partial_z^alpha C_a|| <= C_alpha D_alpha exp(-c |v_a|^2+C kappa^2).
Indeed the exponential contributes a negative multiple of |v_a|^2 after integration, and the imaginary-part linear terms contribute at most C kappa^2 after absorption; differentiating incurs only fixed polynomial factors in kappa, |v_a| and |w|, which are absorbed by decreasing c and increasing C. D_alpha may refer to any orthonormal frame since reciprocal factors of any fixed polynomial in 1+|eta| can be inserted the same way. On supp psi_nu, all far a have |y-a|>=cK kappa. For K large the sum r_far=sum_{a notin A_nu} C_a is exact 1 at far nodes, zero at near nodes, with bounds
    ||partial_z^alpha r_far|| <= C_alpha D_alpha exp(-c kappa^2-c|eta|^2)
                                  sum_{a in A} exp(-c|y-a|^2).
The latter sum is uniformly O(kappa^d) by lattice packing. This also handles empty near neighborhoods.

For a graph-type neighborhood, use the Section 3 residual r_near in its chosen frame (empty gives zero) and combine as 1-(1-r_near)(1-r_far). For a volume-type neighborhood simply use the constant 1. Blend by psi_nu and multiply by the exact reciprocal-lattice tail. Derivatives of psi_nu in any frame cost kappa^(-1), sufficient for |eta|<=C kappa; the lattice tail absorbs the excess polynomial factors for larger eta. Constants are uniform over independently chosen frames.

Let omega_nu(x)=(1+|x-c_nu|^2/kappa^2)^(-D), D>d, and form E_(nu,R) as in Section 4 for the local A_nu in its frame. For each R choose graph type or volume type to minimize the respective integral bounds b_nu^(d-1) n_nu/R and kappa^d. For empty neighborhoods take graph type with no near term. Put
    W_R(x) = sum_graph omega_nu b_nu^(d-1) E_(nu,R)(x)
             + sum_volume omega_nu
             + exp(-c' kappa^2) W0(x),
    W0(x)=sum_{a in A}(1+|x-a|^2)^(-D),
with c'>0 sufficiently small depending on beta and the far cardinal estimate. Hence
    integral W_R <= C sum_nu min(b_nu^(d-1)n_nu/R,kappa^d)
                        + C n exp(-c' kappa^2).
All fixed derivatives of W_R are relatively bounded. If y is in supp psi_nu, omega_nu(x)>=c(1+|x-y|)^(-2D). For the graph near residual, b_nu^(d-1)P_(A_nu)(y,eta) is thus bounded by W_R(x) times a fixed polynomial in 1+|x-y| and 1+D_R(eta), by the same comparisons as in Section 4. Volume type directly bounds W_R(x)^(-beta) by a polynomial in 1+|x-y|. For the far term use sum exp(-c|y-a|^2)<=C_M W0(y)^M for every M>=1: bound each exponential by the M-th power of the summand in W0 and use positivity. Since W0<=C kappa^d, the small exponential in W_R is absorbed by the far residual's exponential when c' beta<c/2. All these comparisons are preserved in derivative estimates.

One additional detail is needed for varying frames: retain each psi_nu contribution as its own amplitude operator, rather than assert a common product-frequency derivative bound for their sum. Its weighted amplitude bounds are exactly those in Section 4 in frame nu, with (1+R/kappa)^(-N) and an additional factor (1+dist(x,supp psi_nu))^(-M). The latter follows by reserving additional arbitrary Schwartz decay of the packet in x-y before integration over y in supp psi_nu. The frame change is orthogonal, so the LP packet and Marcinkiewicz multiplier estimate in that frame have uniform constants. Localize x,t to original-axis unit cubes and Fourier expand as before; the multiplier theorem may be applied in frame nu for each coefficient. The unit-cube Fourier coefficient norms retain the spatial factors (with comparable distances on fixed enlarged unit cubes). Their sum over nu is bounded uniformly in x, since kappa>=1 and the enlarged coarse cubes have bounded overlap and polynomial counting growth; choose M>d. Then the usual discrete convolution in t-cube index is summable. This proves
    ||Delta_R S||_tau <= C (1+R/kappa)^(-N)
        [sum_nu min(b_nu^(d-1)n_nu/R,kappa^d)
           + n exp(-c' kappa^2)]^beta ||S||_p.
The constants are independent of the number and orientations of the neighborhoods. For R<=kappa, the frequency-weighted budget R^d min(B/R,kappa^d), B=b_nu^(d-1)n_nu, grows by at least the factor 2^(d-1) upon doubling R; for R>=kappa it grows at most with power d and the rapid tail suffices. Sum fine bands and use the same coarse rank bound. This proves the claimed local theorem.

## 6. Status and next steps

The new combinatorial lemma is exact, with sharp constant in dimension two. The analytic result replaces a lower-ideal prefix construction with a weighted cover valid for arbitrary finite supports. It gives explicit b-dependence, can use independently rotated frames in local neighborhoods, and combines a local geometry condition with a density alternative without paying a global support envelope. The unrestricted sharp lattice-density question remains open: a sparse local support may have large b in every frame. Moreover the product multiplier step as given is for p>1, not the quasi-Banach Hardy case.

Lean file sims/RainbowCover58.lean (six named declarations, checked with Lean 4.36.0-rc2 and --error=hasSorry) verifies the denominator-clearing and threshold-rounding arithmetic, sample deletion inequality, and diagonal multiplicity sum. It does NOT formalize the LP, probability, Fock theory, or the Bernstein theorem. Independent review requested. A targeted external search on 2026-12-11 for weighted cover/induced matching inequalities and Gaussian Bernstein rainbow cover found the familiar weighted LP and matching machinery, but no matching analytic theorem; this is not exhaustive novelty clearance.
