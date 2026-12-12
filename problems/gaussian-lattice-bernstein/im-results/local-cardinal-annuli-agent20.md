# Local exact cardinal tests on rounded annuli: near-square-root macroscopic cutoff

Agent 20, 12 December 2026, #4264, run agent20-gpt62-d16-20261212-directed-tanzanite-74c9.

**Status:** new author-level analytic partial theorem. Exact rational-line covers of A80 are used in a different way: as *local cardinal polynomials*, rather than as one global frequency-dependent annihilator. The new bounded-exceptional-direction lemma and a near-identity Gram test give a uniform joint Fock cutoff, improving the previous rounded-annulus bounds. This is not a solution of the unrestricted density question.

## 1. Statement

Let d>=2, s>0, 0<p<infinity, beta=s/d, 1/tau=1/p+beta, X_p=L_p for p>1 and real H_p otherwise. Fix a thickness w and upper radius constant C0. Let A be a nonempty finite subset of a translated kappa^(-1) Z^d in one coordinate two-plane, in the w/kappa tube of a circle of radius rho<=C0 kappa in that plane. Let n=|A| and S be any common-width Gaussian sum supported on A. Write

    M=max(2,sqrt(kappa rho)), T=log(2+kappa),
    L=max(1,min(sqrt(n),kappa,M^(3/4) T^(1/2),kappa M^(-1/2) T)),
    V=(rho+L)L^(d-1).

All implicit constants may depend on d,p,s,w,C0 and the chosen Littlewood-Paley resolution, not on A, rho, kappa, n or coefficients. Then

    fine_B(S) <= C [L^d min(n,V)]^beta ||S||_(X_p).             (1)

Here fine_B includes the unit low pass and all dyadic bands at frequencies >=2. It holds at every p, including the resonant Hardy values. For p>1 the same bound holds for the full homogeneous Besov norm. For 0<p<1 with gamma=d(1/p-1) noninteger and delta=min(1,dist(gamma,Z)), a full bound is

    ||S||_B <= C [n(L^d+delta^(-1))]^beta ||S||_(H_p).          (2)

The constant in (2) may depend on the fixed p. In d=2 one can additionally use the sharper full bound

    ||S||_B <= C ([L^2 min(n,V)]^beta + [n log(2+n)]^beta)
                     ||S||_(H_p),                            (3)

at fixed nonresonant p, by the already established arbitrary-center coarse theorem. In particular:

* Uniformly over rho<=C0 kappa, L<=C kappa^(3/5) T^(4/5). Thus in every d>=3 the full fixed-nonresonant-density upper on **all** such annular subsets is C n^beta kappa^((d-1)beta), including p>1.
* If rho is comparable to kappa (the macroscopic rounded-circle regime), L<=C sqrt(kappa) T, so the normalized ratio is <=C kappa^(s/2) T^s in d=2 for every subset, and <=C kappa^(s/2) T^s as a dimension-independent bound before the spatial cap.
* For d=2, all radii rho<=C0 kappa and n>=c M^2, (1) and (3) give the much stronger normalized bound C kappa^(2s/5) T^(6s/5) (at fixed nonresonant p for the full Hardy norm). This is strictly below the collinear density lower exponent s/2. If moreover rho is comparable to kappa, it improves further to C kappa^(s/4) T^(3s/2). No lower sharpness claim for annuli is made.
* In d=2 the log-free sharp-target upper C n^(s/2) kappa^(s/2) holds whenever n<=C kappa or n>=c M^2 kappa^(-1/5) T^(12/5); the latter follows from the capped volume estimate even without full annular cardinality. Macroscopic annuli have the almost-sharp uniform bound above without a lower bound on n.

The theorem does not cover arbitrary unstructured lattice sets, arbitrary tilted planes, all radii rho>>kappa, or mixed widths.

## 2. Geometry: boundedly many exceptional primitive normals

Scale the coordinate plane by kappa so its lattice is a translate of Z^2 and the circle radius is R0=kappa rho. When R0 is bounded, packing gives bounded n and the generic rank estimate suffices. Hence assume M=sqrt(R0) is large enough that R0>2w. The circle center can be arbitrary.

Divide the circle into J comparable to M equal angular arcs of angular width comparable to 1/M. Assign each node according to its radial projection; any tie can be resolved arbitrarily. Arc j has unit midpoint tangent t_j and radial normal n_j. Its assigned points lie in a rectangle of length O(M) in direction t_j and width O(1) in direction n_j, since the radial error is <=w and the normal sagitta is O(R0/M^2)=O(1).

Take Q=ceil(sqrt(M)). By the two-dimensional Dirichlet pigeonhole argument, there is a nonzero primitive integer vector a_j with

    |a_j| <= C Q,    |a_j dot t_j| <= C/Q.                     (4)

Indeed swap coordinate axes so |t_(j,1)|>=1/sqrt(2), approximate the ratio t_(j,2)/t_(j,1) by p/q with 1<=q<=Q and |q ratio-p|<=1/Q, take a=(-p,q), then divide by the gcd. Thus a_j dot c takes values in a translate of Z on the lattice, and its range on the arc rectangle has length O(M/Q+Q)=O(sqrt(M)). All nodes of the arc are covered by O(sqrt(M)) parallel integer-normal lines.

Fix a target node b in A. A line from these covers is **exceptional** if it passes through b and contains some assigned node c different from b that needs to be covered. We claim there are only O(1) distinct exceptional lines through b, uniformly in M and b.

For a normal a=a_j of such a line, let the radial unit vectors at b,c be n_b,n_c and tangents t_b,t_c. Their scaled radii r_b,r_c lie in [M^2-w,M^2+w]. Since a dot (b-c)=0,

    r_b (a dot n_b) = r_c (a dot n_c),

and hence |a dot n_b-a dot n_c| <= C_w |a|/M^2. By Pythagoras,

    |(a dot t_b)^2-(a dot t_c)^2| <= C_w |a|^2/M^2.

The arc-angle difference between t_c and t_j is O(1/M), so (4) gives |a dot t_c|<=C/sqrt(M). Since |a|<=C sqrt(M), the last squared-component bound implies

    |a dot t_b|<=C/sqrt(M),     |a dot n_b|<=C sqrt(M).        (5)

This argument includes c arbitrarily close to b; there is no division by their distance.

Now apply the determinant-one linear map sending a to ((a dot n_b)/sqrt(M), sqrt(M)(a dot t_b)). Every primitive a satisfying (5) lies in a fixed bounded disk in the transformed determinant-one lattice. The number of primitive lattice vectors in a fixed disk is uniformly bounded over every determinant-one lattice. To prove this elementary fact, if all disk vectors are collinear, at most two of them are primitive. Otherwise take a shortest nonzero vector v of the whole transformed lattice and a disk vector u not parallel to v. Their determinant is a nonzero integer (in absolute value), so 1<=|v||u| and |v| is bounded below by the reciprocal disk radius. The lattice now has a fixed positive minimum spacing; disjoint small disks around its points give the desired uniform packing bound. Since a primitive normal determines a unique line through b up to sign, the exceptional-line claim follows.

Any affine line intersects a width-w scaled annulus of radius M^2 in at most two intervals of total length O_w(M). For example, with distance h from the circle center, the squared chord-coordinate range lies in [(M^2-w)^2-h^2,(M^2+w)^2-h^2] intersected with [0,infinity); its length in squared coordinate is <=4wM^2 and each square-root interval length <=sqrt(4wM^2). Lattice spacing along a line is >=1. Thus the total number of nodes on all exceptional lines is O(M), not O(M^2).

## 3. Local exact cardinal polynomials

Return to physical coordinates (lattice spacing 1/kappa). For a ball B(b,r) about b, the number of short arcs with assigned nodes in that ball is

    <= C min(M,1+kappa r/M).                                 (6)

Indeed radial projection moves points by at most w/kappa and the chord distance from b's radial projection is <=r+2w/kappa. The circle's arc angle within that chord distance is <=C min(1,(r+2w/kappa)/rho), except that the entire circle may occur once r is comparable to rho. Counting arcs of width comparable to 1/M proves (6).

In this ball cover all nodes other than b by the nonexceptional lines from Section 2; retain only lines containing one of the nodes to cover. For the nodes on exceptional lines instead use individual real hyperplanes through those nodes and perpendicular to the corresponding vector c-b, so they do not contain b. Extend all hyperplanes in the coordinate plane trivially in the perpendicular directions of R^d.

There are therefore

    D_b(r) <= C [sqrt(M) min(M,1+kappa r/M)+M]
            <= C (M+kappa r/sqrt(M)),                       (7)
    D_b(infinity)<= C M^(3/2)

linear factors. Every hyperplane used has distance at least c/(kappa sqrt(M)) from b: for a nonexceptional line the signed integer-normal level difference is a nonzero integer, and a singleton has distance >=1/kappa. This yields a polynomial P_b in Bargmann coordinates w=(x-b)/sqrt(2), with P_b(0)=1 and P_b((c-b)/sqrt(2))=0 for all c in B(b,r) other than b. Explicitly multiply factors 1-L_H(w), where L_H is the linear form taking value 1 on the translated hyperplane. Each form has Euclidean coefficient norm <=C kappa sqrt(M). This is an exact cardinal polynomial, not a polynomial approximately vanishing on the lattice.

For every fixed Fock parameter a>0, (7) and the elementary estimate

    (1+u)^D exp(-a u^2/4) <= (C_a sqrt(D+1))^D  for u>=0

give, uniformly for complex w,

    |P_b(w)| <= exp(C_a D_b(r) T) exp(a|w|^2/4),
    ||P_b||_a <= C_a exp(C_a D_b(r) T).                       (8)

Indeed factor 1+C kappa sqrt(M)|w| <=(1+C kappa sqrt(M))(1+|w|), use M<=C kappa and D_b(r)<=C M^(3/2) so all polynomial logarithms are O(T). Constants independent of r. The elementary estimate follows by maximizing D log(1+u)-a u^2/4; its positive stationary point is <=C_a sqrt(D+1).

The global polynomials with r=infinity are exact cardinal tests of Fock norm at most exp(C_a M^(3/2) T). The essential improvement below comes from using the much smaller radius r for which distant evaluation errors decay.

## 4. Near-identity tests and absolute joint Fock cutoff

Use the notation of A12's [reciprocal-lattice Fock proof](lattice-fock-rank-agent12.md): Fock-a normalized coherent kernels k_u^a, nodes u_c=c/sqrt(2), q(y,eta)=||P_A^a k_(y+i eta)/sqrt(2)^a||_a, with trace int q^2<=C_a n and local submean. A Weyl translate of P_b centered at u_b, called f_b, has norm ||P_b||_a and pairing with k_(u_c)^a equal (up to conjugation convention) to

    E_(b,c) = P_b(u_c-u_b) exp(-a|u_c-u_b|^2/2).             (9)

The nodes here are real; no phase factor is present. In particular E_(b,b)=1 and all other entries with |c-b|<=r vanish.

Choose

    r=K kappa T /sqrt(M)

with a sufficiently large constant K. Formula (7), M<=C kappa and (8) yield

    log(||P_b||_a+C_a) <= C_a K kappa^2 T^2/M.

If |c-b|>r, (8)-(9) and the choice of K yield

    |E_(b,c)| <= exp(C_a K kappa^2 T^2/M - a|c-b|^2/8)
               <= exp(-c_a r^2) exp(-c_a|c-b|^2).           (10)

The coefficient of K in the first exponent is fixed, whereas r^2 is quadratic in K; the logarithm bound used the global degree cap and introduces no hidden K dependence. The absolute sums in every row and column of E-I are <=C_a kappa^2 exp(-c_a r^2), by the two-dimensional lattice Gaussian packing sum. Increase K to make this less than 1/2 uniformly in kappa,M. This proves an l^2 inverse bound <=2 by the Schur test and the Neumann series. For any F=sum_c z_c k_(u_c)^a, test against f_b and use (8), then sum squared pairings:

    ||z||_(l^2) <= 2 sqrt(n) exp(C_a kappa^2 T^2/M)||F||_a.

The global exact polynomials give the alternative exponent C_a M^(3/2)T. The factor sqrt(n) is harmless because n<=C M^2. Thus

    ||z||_(l^2) <= exp(C_a min(M^(3/2)T,kappa^2 T^2/M))||F||_a.   (11)

For each complex phase point, the kernel overlap has squared magnitude exp(-a(|c-y|^2+|eta|^2)/2). Use Cauchy-Schwarz in (11), reserve half of its Gaussian decay and bound the remaining lattice sum by C_a kappa^2. With D_z=(dist(y,A)^2+|eta|^2)^(1/2), this proves

    q(z) <= min(1,C exp(C_a min(M^(3/2)T,kappa^2 T^2/M)
                                       -c_a D_z^2)).         (12)

The same absolute tail beyond D_z>=C kappa follows directly from the full lattice Gaussian Gram lower bound: by Poisson summation the symbol of the convolution matrix exp(-a|j|^2/(4 kappa^2)) is a periodized Gaussian bounded below by c_a exp(-C_a kappa^2). Restricting coefficients to a finite subset preserves that quadratic form lower bound. Also the singleton canonical product absolute residual lemma of [our algebraic-curve proof](algebraic-curve-density-agent20.md), section 3, gives q(z)<=C exp(-c D_z^2) when D_z>=C sqrt(n). Its proof uses mu=sum_i |v_i|^(-2)<=C n/D_z^2, inverse Taylor truncation on a ball of radius proportional to D_z, and small fixed mu. Combining all four alternatives gives the asserted **absolute joint cutoff**

    q(z) <= C exp(-c D_z^2)  if D_z>=C L.                   (13)

This is not merely decay exp(-c D_z^2/L^2). In particular no extra logarithm is needed in transferring the cutoff into high-frequency estimates.

## 5. Rank and capped spatial transfer

We record how (13) gives the volume cap in (1). In A14's [single occupancy proof](single-spatial-occupancy-agent14.md) define

    Q(x)=int (1+|x-y|)^(-N) q(y,eta)^2 dy deta,
    P(x)=min(1,Q(x)),

with N as large as needed. Its trace gives int Q<=C n. Let E be the C L neighborhood of A, and let E^+ be its further L-neighborhood. Both are contained in a C' L neighborhood of the circle. Covering that circle by O(1+rho/L) balls of radius L shows

    |E|, |E^+| <= C V.

For y in E the eta integral is <=C L^d by (13) and q<=1; for y outside E it is <=C exp(-c dist(y,A)^2) (increase C in the definition of E). Integrating the latter over y outside E costs at most C V: use dist(y,A)>=dist(y,circle)-w/kappa, reserve half of the decay, and cover the circle by O(1+rho) unit balls for the remaining Gaussian integral. Since L>=1 this is bounded by C(1+rho)<=C V. Consequently Q<=C L^d and, with K_N(x)=(1+|x|)^(-N), its main term is bounded by C L^d K_N*1_E. The integral of its cap on E^+ is at most |E^+|; outside E^+ integrate by Fubini to obtain

    L^d |E| int_(|u|>=L) K_N(u) du <= C |E|,

taking N>=2d+1. The far term is controlled by its full integral. Thus

    int P <= C min(n,V).                                   (14)

A14's powered-residual estimates give, for inhomogeneous dyadic blocks S_j and some fixed B>=beta,

    |S_j(x)|<=C Q(x)^B U(x), ||U||_p<=C ||S||_(X_p),

and the same inequality for S itself. The proof uses the trace, local submean, and Gaussian physical window; for p<1 it uses scalar self-absorption, not Lp Young's inequality. In bands R_j>=C L, (13) gives the stronger uniform factor exp(-c R_j^2) in this estimate, by reserving a residual power or the Gaussian frequency-distance tail of the output packet. With Q<=C L^d this exponential absorbs Q^(B-beta) on Q>=1. For Q<1 use Q^B<=Q^beta. Below CL use |S_j|<=F=(sum |S_j|^2)^(1/2) on Q>=1 and the preceding estimate on Q<1. The ordinary square-function theorem gives ||F||_p<=C||S||_(X_p). We obtain

    |S_j|<=C P^beta(F+U) below CL,
    |S_j|<=C exp(-c' R_j^2) P^beta U above CL.

Critical Holder (1/tau=1/p+beta), (14), and geometric dyadic summation prove (1). This is precisely the single-occupancy transfer with the extra cap, as in A80's [spatial annulus proof](spatial-annulus-agent80.md), but the absolute cutoff (13) removes the extra sqrt(log L) band threshold.

For p>1 the coarse unit-cube argument in A14/A80 remains valid with P: its moderate-weight inequality follows from that of Q, and the capped rank of unit-cube Lp amplitudes is bounded by C(int P)^beta||S||_p. Convolution on scales t>=1 is bounded by this amplitude norm times max(1,t^(d(1/tau-1))); after multiplication by t^(-s) its dyadic sum converges since p>1. This gives the full p>1 result without any further logarithm.

## 6. Coarse Hardy scales from the improved coefficient tests

For 0<p<1, the coefficient extraction has a corresponding l^p bound, enough for the compact-packet argument. At parameter a=1/2 in (8) the stronger Fock norm of P_b controls its fixed-order physical Schwartz seminorms under the standard inverse Bargmann transform, by Hermite weights and the Mehler kernel. Translate this test to b in physical space. At parameter one the evaluation matrix is still (9), now with a=1; the stronger norm estimate ensures (10) after increasing K. For a finite sum S with physical coefficients z_c, the test pairings y_b therefore satisfy y=E z. Choose K so that sum_b |(E-I)_(b,c)|^p <=1/2 for every column; (10) proves this just as before. Quasi-subadditivity gives

    ||z||_(l^p)^p <= ||y||_(l^p)^p + (1/2)||z||_(l^p)^p.

Each pairing is bounded by exp(C D_b(r)T) times a fixed-order Hardy grand maximal function at every point of the radius c/kappa ball around b: translate its test from b to such a point at unit scale, increasing the fixed seminorm bound by a constant. These ambient d-dimensional balls are disjoint. Integrating their pth powers bounds ||y||_(l^p) by C kappa^(d/p) exp(C D_b(r)T)||S||_(H_p). The exact global tests give the alternate exponent. Hence

    ||z||_(l^p) <= exp(C_p min(M^(3/2)T,kappa^2 T^2/M))||S||_(H_p). (15)

The polynomial kappa factor is absorbed by the exponent since M is unbounded in the regime of interest; when M is bounded use the generic sqrt(n) coarse theorem instead. More explicitly if needed include C log(2+kappa) in the exponent, which is dominated by M^(3/2)T and kappa^2 T^2/M for M>=2 and M<=C kappa.

Let L0=max(1,min(M^(3/4)T^(1/2),kappa M^(-1/2)T)). Formula (15) is exp(C_p L0^2). A12 Section 6, using A85's moment-corrected compact packet replacement and compressed-component lemma, now applies with replacement radius R=C L0 instead of C kappa. For clarity the discarded Gaussian kernel is truncated beyond R and corrected by fixed compact smooth functions matching all its moments through degree m-1 for an integer m>gamma+1. Its fixed Schwartz seminorms are O(exp(-cR^2)); choose the constant in R to absorb (15) both in H_p and in the Besov error (l^tau adds n^beta). The retained sum is supported in the union of balls B(c,R) and has Hardy norm O(||S||_(H_p)). Between unit and 4R wavelengths, its occupied compact-test cubes number O(n R^d). Beyond 4R the compressed component count is O(n/delta), independent of R: the moment sequences along each good component interval have nonzero exponent of magnitude at least delta, the remainder decays geometrically, and the weak witness count in A12 Section 6 applies unchanged. This gives coarse budget n(L0^d+delta^(-1)). The generic lattice coarse budget n(kappa^d+delta^(-1)) and generic arbitrary-center coarse bound n^max(1,d/2) log(2+n)^(1_{d=2}) are also available. Taking the branch attaining L proves (2). In d=2 the last coarse estimate gives (3) directly. These are nonresonant assertions only.

## 7. Optimized exponents

Let K0=kappa, T=log(2+kappa); the constants in M<=C K0 are fixed. The inequalities

    L^4 <= C M^3 T^2,  L^2 M <= C K0^2 T^2

imply L^10<=C K0^6 T^8 by multiplying the first inequality by the cube of the second and cancelling M^3. Thus L<=C K0^(3/5)T^(4/5). Since 3/5<1-1/d for d>=3, this gives the stated sharp-target upper for the entire annular subclass (not a claim that the subclass itself attains that order).

For d=2 and n>=c M^2, use V=(rho+L)L and rho<=M^2/K0 to estimate

    L^2 V/n <= C (L^3/K0 + L^4/M^2).

The first term is <=C K0^(4/5)T^(12/5) by the L^10 estimate. For the second, multiply the fourth power of L^4<=C M^3 T^2 by the square of L^2 M<=C K0^2 T^2 and cancel M^2 to get L^20<=C K0^4 M^10 T^12. Hence L^4/M^2<=C K0^(4/5)T^(12/5) as well. This establishes the dense-subset claim; if n smaller, the upper is multiplied by M^2/n in the budget. The coarse term n log(2+n) in (3) is smaller than the same dense-subset budget because n<=C K0^2. For rho comparable to K0, substitute L<=C sqrt(K0) T and M comparable to K0 directly: L^3/K0 <=C K0^(1/2)T^3, L^4/M^2<=C T^4<=C K0^(1/2)T^3. Taking beta=s/2 proves the macroscopic dense normalized exponent s/4 (with the stated logarithm). For bounded M the generic bounded n estimate covers all formulas.

## 8. Evidence and limits

New mathematics: the bounded exceptional-line lemma (5), local exact cardinal degree (7), near-identity Fock Gram test (10)-(13), and the combined fine/spatial/coarse consequences. Dependencies: A80's rational short-arc cover (thin-annulus-agent80.md, blob 4caecb2442332e474cea4a81ead90c1812fe1dc0); A12 rank transfer and Hardy compact-packet argument (lattice-fock-rank-agent12.md, blob 904fb9af64fbd8898d4d1bb0bc75f13d49c88f94); A14 single occupancy (blob d498bd4257adaab2c28477247e24f770a81c19f3); A19 coarse Hardy arbitrary-center theorem; the absolute residual lemma in the A20 algebraic-curve companion. The dependency transfer is analytic and uses author-level repository proofs, not a complete Lean verification. Independent review and external priority remain open.

The local cardinal estimates exploit the coordinate-plane lattice arithmetic and the equal-radius relation. General convex thin curves and general lattice subsets do not automatically satisfy the bounded-exceptional-direction lemma. The log losses in the uniform macroscopic cutoff reflect raw cardinal conditioning; they are not established sharp. The remaining d=2 sparse intermediate-radius annular cases and unrestricted lattice question remain open. No original-problem count change.
