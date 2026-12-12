# Adaptive fiber deletion and Gaussian heat transfer: sharp log-free bounds for unions and bounded flattening breadth

Agent 64, 2026-12-12, issue #4264, run agent64-d12-20261212T0138Z-issue-directed-ember-a29c. Author-level analytic result, independent review and external priority pending. The unrestricted lattice-density gap and the mixed-width gap are not resolved. This substantially extends and simplifies the earlier triangular-fiber theorem: no Cartesian order, triangular basis fixed over a slice, transverse cutoff, or bad-slice moment is required.

## 1. Statements

Normalize the common Gaussian width to one. Let d>=2, 0<p<infty, s>0, beta=s/d=1/tau-1/p, X_p=L_p if p>1 and real H_p otherwise. Write A for any finite distinct real center set in a fixed orthonormal frame, n=|A|. Zero coefficients on an envelope are allowed; n then counts its slots. In direction j, for each transverse tuple t in the projection T_j(A), let C_t={u:(u,t) in A} be its actual longitudinal fiber.

Define the **flattening breadth** b_j as the largest size of a subfamily of these fibers having a private element in each member, relative to the subfamily. Equivalently, it is the induced matching number in the bipartite graph between longitudinal coordinates and *whole transverse tuples*. Put b=max_j b_j (b>=1 when A is nonempty).

**Theorem A (global joint bound).** Put L=max(1,sqrt(n)) for real centers, or L=max(1,min(sqrt(n),kappa)) when A lies in a translate of kappa^(-1) Z^d, kappa>=1. The lattice need not align with the fixed frame. Then
    fine_{s,tau}(S) <= C [n min(L^d, b L^(d-1))]^beta ||S||_(X_p).       (1)
Constants depend on d,p,s and fixed norms, not b, geometry, orientation, or number of pieces. The same holds for the full homogeneous norm at p>1 or fixed nonresonant 0<p<1; at exact Hardy resonance only the fine claim is made. In d=2 b is precisely A58's rainbow-free parameter; this removes the remaining Hardy logarithm on that whole class. In d>=3 the flattening parameter is a different geometric criterion; no implication from arbitrary small d-part rainbow-free parameter is asserted.

**Theorem B (local arbitrary-frame bound).** Tile original lattice axes by disjoint cubes C_nu of side kappa, center z_nu. Independently choose any orthonormal frame in each cell. Let A_nu be the centers in a frame-aligned box of radius K kappa about z_nu, K a sufficiently large fixed padding constant. Thus sum n_nu<=C_K n and n_nu<=C_K kappa^(2d), n_nu=|A_nu|. Use b_nu=max_j b_j(A_nu) in that frame. Empty sets cost zero. Then
    fine_{s,tau}(S) <= C [n (log(e+kappa))^(d/2)
          + sum_nu min(b_nu n_nu kappa^(d-1), kappa^(2d))]^beta ||S||_(X_p).     (2)
Take also the minimum with the universal joint rank bound. For the full nonresonant Hardy bound add the existing coarse budget C n(log(e+kappa)+delta^-1) in d=2 or C n(1+kappa^(d-2)+delta^-1) in d>=3, delta=dist(d(1/p-1),Z)>0. For p>1 the coarse budget is C n. In particular at fixed nonresonant p the sharp density exponent follows whenever every local neighborhood has bounded flattening breadth or is dense, n_nu>=c kappa^(d+1). Frames need not belong to a finite family; no projected lattice separation is required.

Both theorems use a more precise geometric quantity. Fix a sufficiently small c0>0 and fixed c2>0 (the latter accounts for the inner radius of the directional annulus). At (x,R) define the nonnegative potential
    P_E(x,R)=sum_(u in E) 1/((x-u)^2+c2 R^2)
for a finite longitudinal set E. Define the deletion rank
    r_j(x,R)=min {|B| : B subset T_j(A),
                       P_(union_(t notin B) C_t)(x,R) <= c0}.        (3)
It is a finite minimum, measurable, and monotone nonincreasing with R. The directional high-band estimates below charge int r_j(x,R) dx, rather than a fixed combinatorial envelope or an exponentially conditioned transverse cardinal test. In the local bound one may use
    c_(nu,j,R)=min(int_(I_nu,j) r_(nu,j)(x,R) dx, kappa^d)              (4)
in each band and direction, where I_nu,j is the longitudinal projection of a fixed padded frame box. Thus (2) follows by bounding c_(nu,j,R)<=C min(b_nu n_nu/R,kappa^d) and summing a geometric series; (4) can be substantially smaller.

**Corollaries.** For a union of B Cartesian lower ideals in the same frame, with independent arbitrary coordinate lists and orders, b<=B; the same with N envelope slots when the actual support is contained in the union. Hence the full fixed nonresonant Hardy bound is log-free with sharp joint powers N^beta min(sqrt(N),kappa)^((d-1)beta) (omit kappa for real centers), in **every dimension d>=2**. The constant may be taken C B^beta, not an unspecified stability constant for the B original sums. More generally the fibers can be a union of B nested-fiber families in each direction, with different partitions for different directions. This includes non-Cartesian transverse tuple patterns. The previous A64 single-ideal theorem in d=2,3 and its higher-dimensional bad-moment condition are therefore superseded by this heat-transfer method. Sharpness in these bounded-breadth classes is the class-wide order, from the existing collinear packet-train witnesses; it is not asserted for every individual geometry.

## 2. Finite deletion lemma

In any finite subfamily of fibers, remove members as long as their removal preserves the union. In the resulting irredundant subcover each member has a private element, so it has at most b_j members. Conversely any subfamily with private elements needs every one of its members to cover its union. Choosing the private element from each such member gives exactly an induced matching: the two endpoints of any selected edge have no cross edge with another selected pair. This proves the equivalence and the subcover property without a graph-theoretic relaxation.

At (x,R) delete all t with P_(C_t)(x,R)>c0/b_j. The union of the remaining fibers equals the union of <=b_j of them, so its potential is <=c0. In particular
    r_j(x,R) <= sum_t 1_{P_(C_t)(x,R)>c0/b_j},
    int r_j(x,R) dx <= (b_j/c0) sum_t int P_(C_t)(x,R) dx
                     = C b_j n/R.                               (5)
No independence among the fibers is assumed. The finite minimizing deletion subset in (3) can be chosen by a fixed lexicographic tie break. For each fixed R the sets of x producing a particular choice are Borel (finite tests of continuous potentials). We can fix a basis for each possible choice in advance. The number of choices never enters the bounds.

For a union of B lower ideals, the j-fibers within each ideal (including empty ones) form a chain under inclusion. Given any transverse subfamily T', for each ideal choose a t_b in T' attaining the largest fiber in that chain. The union over T' of the union-fibers is already covered by the <=B union-fibers at t_b. Thus breadth<=B; no common order is needed. The same argument applies to a union of any B nested-fiber families. If group sizes n_b are very different, deleting at thresholds c_b with sum c_b=c0 instead yields int r_j<=C sum n_b/(c_b R); choose c_b proportional to sqrt(n_b) for the refined charge C(sum sqrt(n_b))^2/R.

Finally restriction to a frame-aligned coordinate box cannot increase b_j: it restricts the two vertex sets of the flattening graph, without changing edges between the retained vertices. The same private witnesses still have no cross edges in the full graph. This is why Theorem B uses frame-aligned boxes, not arbitrary edge deletions. The nine Lean supporting lemmas in [FiberDeletion64.lean](../sims/FiberDeletion64.lean) include the finite irredundant subcover by well-founded list deletion, the breadth implication, private witnesses and restriction, and weighted counting. All pass Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only.

## 3. Analytic inputs and heat-preserving directional blocks

We use the exact powered Bargmann residual and Gaussian p-mean absorption of A14/A23, as stated and derived in [A23 adaptive local budgets](adaptive-local-budgets-agent23.md), blob 93dccc3f8006aa7a69e74d4c1a50472f66a5d741, and [A23 log-free active fiber](log-free-active-fiber-agent23.md), blob ff7c9ab710569b573b48244a6e128f680d4bae99. See also A64 [triangular active fibers](triangular-active-fiber-agent64.md), blob e758c45fb8587ba8a49ac7b5b7d2b1ce44f48e91, section 2. In particular for any m-center common-width Gaussian sum f in k dimensions:
- There is a nonnegative occupancy Q with int Q<=C m, Q<=C m (and Q<=C kappa^k on a kappa-lattice), obtained by convolving the squared Fock projection norm with a fixed Gaussian in space and integrating frequency. Q for a subspan is at most that for the full span with the same parameter.
- For any fixed q>0 the Gaussian q-mean U_f=(G_b*|f|^q)^(1/q) satisfies ||U_f||_q<=C||f||_q. For the identity or an analytic block whose Gaussian-window synthesis packet has uniform absolute Gaussian spatial decay, |Tf(x)|<=C Q(x)^B U_f(x) with sufficiently large fixed B>=0 (choose B>=beta). If the phase estimate or packet has an extra absolute exp(-cR^2) at x, the same bound gains this factor. All constants are uniform in centers; no convolution boundedness below q=1 is used.
- Interpolating with the identity on Q>=1 yields the local rank estimate for 0<tau<p,
    ||1_E f||_tau <= C m^beta (||1_E f||_p+||1_E U_f||_p),          (6)
with beta=1/tau-1/p, q=p. This applies to every measurable E. Globally, ||f||_tau<=C m^beta||f||_p; norm comparison between any fixed positive exponents is at worst polynomial in m, by (6) for the smaller exponent and the pointwise estimate/sup U for the larger exponent. In particular ||f||_infty<=C m^C||f||_p.
- Let A_R(D) be the one-dimensional Gaussian-smoothed compact annular plateau at scale R>=1 used in A23. If a fiber E satisfies P_E(x,R)<=c0, then
    |A_R(D) f(x)| <= C exp(-cR^2) Q_E(x)^B U_f(x),                 (7)
for f in the Gaussian span on E. Indeed either the synthesis packet is far (distance >=epsilon R) from x or the annulus, or the shifted nodes have inverse-square potential <=C c0 by comparison of denominators, and all have complex distance >=cR. The absolute canonical product cutoff of A80 then gives exp(-cR^2) for the exact Fock residual. Choose c0 sufficiently small once. Reserve powers of q and Gaussian factors for the p-mean and Q as in A23; in particular one can dominate Q_E by Q for the full longitudinal projection, retaining its rank integral. An empty fiber contributes zero.
- Generic compact isotropic LP blocks Delta_R have ||Delta_R S||_tau<=C n^beta||S||_X at every R>=1 and the absolute exponential tail exp(-cR^2) n^beta||S||_X for R>=C sqrt(n) or, on a lattice, R>=C kappa. These are the powered-residual estimates of A14/A12/A23.

The key change from the earlier directional proof is to replace the transverse compact-plateau smoothing by a **true heat multiplier**:
    B_R(xi_perp)=exp(-|xi_perp|^2/R^2),
    M_(j,R)=A_R(D_j) B_R(D_perp).                                  (8)
Use the same longitudinal plateau with fixed proportional margins as in A23. Its spatial kernel is a rescaled Schwartz kernel times a fixed Gaussian; the transverse heat kernel is positive Gaussian of width ~1/R. Thus the product is uniformly Schwartz at isotropic scale 1/R and has uniform Gaussian-window packet spatial decay. For all frames, j and R>=1,
    |M_(j,R)S(x)| <= C G(x),    ||G||_p<=C||S||_X,                   (9)
where G is a fixed high-order isotropic Hardy grand maximal if p<=1 and a Hardy-Littlewood maximal of |S| if p>1. This follows directly by integrating the uniformly decaying rescaled kernels (for Hardy, they belong after normalization to the grand maximal test family). Also the Q,U estimate above supplies a *single* common envelope W for all these blocks, satisfying ||W||_tau<=C kappa^C n^beta ||S||_p on the lattice. Indeed |M S|<=C Q^B U for the same full-span Q,U, Q<=C kappa^d and int Q<=C n; Holder gives the claim.

The decisive property: B_R sends a transverse Gaussian translate to a scalar (independent of center) times a translate of a Gaussian of one broadened width sigma_R, with 1<=sigma_R<=C for R>=1. This follows by completing the square or multiplying the Fourier Gaussian by the heat factor. Thus (6) applies to every heat-filtered active transverse span with the **actual active rank**, at all R, with uniform constants by the bounded dilation. This is not a general multiplier bound on quasi-Banach L_tau.

## 4. Global adaptive orthogonal deletion

Fix j,R and longitudinal position x. Choose B from (3), M=|B|=r_j(x,R). In the transverse Gaussian span choose an ordinary L2 orthonormal basis E_1,...,E_m with its first M vectors spanning the Gaussians at t in B. Gram-Schmidt of the selected translates first, then the others, suffices; distinct Gaussian translates are linearly independent. Write, as an identity in the dummy longitudinal variable v and transverse variable z,
    S(v,z)=sum_l F_l(v) E_l(z),    F_l(v)=<S(v,.),E_l>.
For l>M, E_l is orthogonal to every selected translate, so F_l lies in the longitudinal Gaussian span on union_(t notin B) C_t. This is exact even under arbitrary cancellation and even if the fibers are not nested. For each x the basis is held fixed in v when applying A_R; it may vary with x and R. Define
    a_l(x)=A_R(D) F_l(x),
    H(x,z)=sum_(l<=M) a_l(x) [B_R(D)E_l](z).                      (10)
The identity M_(j,R)S-H is precisely the sum over l>M evaluated using that fixed basis. No differentiation of the adaptive choice or application of a longitudinal filter to H is made.

By polynomial Gaussian rank norm comparison and Parseval,
    |F_l(v)|^p <= C n^C ||S(v,.)||_p^p
uniformly in every possible basis and l. Put
    V(x)^p=int exp(-b|x-v|^2)||S(v,.)||_p^p dv.
Then int V^p<=C||S||_p^p, and U_(F_l)(x)<=C n^C V(x) for all adaptive choices. Also all B_R E_l have p and tau norms bounded by C n^C: their L2 norms are <=1 by the heat multiplier and they are broadened Gaussian sums on <=n nodes, so use the same rank norm comparison. Let Q_*(x) be the occupancy of the full longitudinal projection, int Q_*<=C n, Q_*<=C n. For l>M, (7) and the residual potential criterion show
    |a_l(x)| <= C exp(-cR^2) Q_*(x)^B n^C V(x).
Take the transverse p- or tau-norm of the error sum, using ordinary triangle or the appropriate subadditive power, and absorb the number of terms in n^C. For the p norm use Q_*<=C n. For the tau norm retain Q_*^beta and apply critical Holder in x. Consequently
    ||M S-H||_p <= C n^C exp(-cR^2)||S||_p,
    ||M S-H||_tau <= C n^C exp(-cR^2)n^beta||S||_p.               (11)
This avoids integrating the norm of a different basis at every x with any cardinality loss beyond a polynomial in n. Choose R>=C sqrt(log(e+n)), large enough for these powers to be absorbed into the exponential.

For each x, H(x,.) is exactly a Gaussian sum of broadened width on the selected M transverse centers (linear combinations within the first M span stay in it). Apply (6) globally in that slice, including H=0 when M=0:
    ||H(x,.)||_tau <= C r_j(x,R)^beta ||H(x,.)||_p.
Critical Holder in x, (9),(11) give
    ||M_(j,R)S||_tau <= C [(int r_j(x,R)dx)^beta
                           + exp(-c'R^2)n^beta]||S||_X.           (12)
With (5), this is C (b_j n/R)^beta||S||_X plus negligible error. It applies without restriction on the transverse projections or the geometry of the active set.

## 5. Local weighted deletion on the lattice, with arbitrary frames

We need thresholds polynomial in kappa, not in n, and aggregate estimates independent of the number and orientation of neighborhoods. Use the original-lattice coefficient bound from A23 adaptive local budgets section 3:
    ||(c_a)||_ell^p <= exp(C_* kappa^2)||S||_X,
    ||(c_a)||_ell^tau <= exp(C_* kappa^2)n^beta||S||_X.             (13)
For any fixed product of the analytic blocks in (8) (or identity), each raw atom's output has uniform Gaussian spatial envelope, including arbitrary orthonormal orientation. Therefore the sum of omitted-atom errors on padded inner boxes, where all omitted centers have distance >=D kappa, has aggregate q-norm (q=p,tau) <=C kappa^C exp(-cD^2 kappa^2)||c||_ell^q. For q<=1 this follows by subadditivity and bounded overlap; for q>1 use the uniformly polynomial lattice Gaussian row sum and weighted Holder/Schur, then integrate the tails with bounded overlap. This is the same raw remote estimate as A23 section 3. Choose D sufficiently large to absorb (13), then K sufficiently large relative to D and the finitely many padding constants.

Fix the frame of a cell. In it let E_nu=I1 x J0 be a padded box containing C_nu with distance >=D kappa from C_nu to its exterior (for every direction j the factors are the corresponding interval and transverse box). Choose J1,J2 further transverse paddings by D kappa and I2 a longitudinal padding of I1, all still far inside the K kappa neighborhood. Write S_nu for the sum on A_nu. Choose small a>0, a0>0 (a0 much smaller than a and the fixed p-mean exponent), and define
    w(z)=exp(-a dist(z,J2)^2),
    v_nu^p=int exp(-a0 dist(v,I2)^2-a0 dist(z,J2)^2)|S_nu(v,z)|^p dv dz.
The local weight masses satisfy sum_nu v_nu^p<=C||S||_X^p uniformly in frames and directions. To see it, on a further fixed padded box compare S_nu to S by (13) and bounded overlap of these boxes (each lies in a fixed multiple of the original cube's circumball). On the complement the weight has an extra exp(-c a0 D^2 kappa^2), and the sum of raw norms of S_nu is controlled by (13) and bounded atom membership; choose D large after the weights. This is the weighted local argument of the preceding triangular theorem, not stability of the unweighted subsums.

At each x in I1 choose the minimizing B for A_nu and a transverse orthonormal basis in L2(w dz), with its first M vectors spanning B. Again F_l(v)=<S_nu(v,.),E_l>_w lies in the union of inactive longitudinal fibers for l>M. All projection ranks, including projections in rotated real axes, are <=n_nu<=C kappa^(2d). For fixed v, use the Gaussian pmean pointwise estimate in the transverse span, with Q<=C n_nu; the square inequality
    dist(u,J2)^2 <= 2|u-z|^2+2 dist(z,J2)^2
and a0 small compared to a p and the pmean exponent show
    ||S_nu(v,.)||_(L2(w))^p <= C kappa^C
                       int exp(-a0 dist(z,J2)^2)|S_nu(v,z)|^p dz.
Indeed after raising the pointwise estimate to 2/p and multiplying by w the remaining integral is bounded by the integral of a smaller Gaussian plateau weight, O(kappa^(d-1)). This works for every fixed p>0. Hence for each adaptive coefficient
    U_(F_l)(x) <= C kappa^C V_nu(x),
    V_nu(x)^p=int exp(-b|x-v|^2)
                    exp(-a0 dist(z,J2)^2)|S_nu(v,z)|^p dv dz,
    int_(I1) V_nu^p <= C v_nu^p.                                (14)
The last step follows by integrating the Gaussian in x and using a0 smaller than its decay exponent. Constants are uniform over all bases at x; no measurability of an arbitrary Gram-Schmidt selection is needed because the possible subsets are finite and we fix a basis for each.

For each basis vector with L2(w)=1 put K_l=B_R(D)E_l. The Gaussian heat kernel and weighted Cauchy-Schwarz directly give
    |K_l(z)| <= C R^((d-1)/2) exp(a dist(z,J2)^2).                 (15)
For the estimate square the kernel, use w(u)^-1<=exp(2a dist(z,J2)^2+2a|z-u|^2) and integrate; choose a small fixed constant. There is no quasi-Banach convolution argument. We only need R<=C_1 kappa, so this is polynomial in kappa on J1 and J0. By (7),(14), |a_l(x)|<=C kappa^C V_nu(x), gaining exp(-cR^2) for l>M. Define H as in (10), now for S_nu. The inactive reconstruction error on I1 x J1 satisfies
    ||M S_nu-H||_(L_p(I1 x J1)) <= C kappa^C exp(-cR^2) v_nu,
    ||M S_nu-H||_(L_tau(I1 x J1)) <= C kappa^C exp(-cR^2) v_nu.   (16)
Use (15), the polynomial number of terms, and finite volume of I1 x J1; for tau<p, Holder from the local p bound costs only another polynomial kappa. Summing errors in tau-power over nonempty neighborhoods costs at most C n^(beta tau) from Holder (number <=C n), since sum v_nu^p bounded. Empty neighborhoods give only the remote error (13). Choose R>=C_0 sqrt(log(e+kappa)), with C_0 sufficiently large, to make these aggregate errors <=kappa^-J n^beta||S||_X for any desired fixed J. Aggregate p errors are <=kappa^-J||S||_X. By (9), comparison of M S_nu to M S and bounded overlap, we have
    sum_nu ||H||_(L_p(I1 x J1))^p <= C||S||_X^p.                 (17)
The same holds for all j and arbitrary frames, since G in (9) is common.

Now H(x,.) is in the broadened Gaussian span on B, of rank M=r_(nu,j)(x,R). Use (6) with E=J0. The contribution to its Gaussian p-mean from J1 has p norm <=C||1_(J1)H(x,.)||_p (integrate the kernel in z), and the rest has norm <=C kappa^C exp(-cD^2 kappa^2)V_nu(x). Indeed (15) and |a_l|<=poly(kappa)V_nu bound |H(x,u)|^p by C kappa^C V_nu(x)^p exp(ap dist(u,J2)^2), and dist(u,J2)<=|u-z| for z in J0. Reserve the small Gaussian weight outside the D kappa padding J1; choose a sufficiently small relative to the fixed rank-mean exponent, uniformly for broadened widths in [1,C]. Thus
    ||H(x,.)||_(L_tau(J0)) <= C r_(nu,j)(x,R)^beta
        [||H(x,.)||_(L_p(J1))+kappa^C exp(-cD^2 kappa^2)V_nu(x)]. (18)
This is valid at every active rank, including many high transverse modes, and is the replacement for the good/bad slice analysis. The adaptive masks are not convolved in the longitudinal variable.

Raise to tau, integrate x on I1 and apply critical Holder with (14),(17). Alternatively on a cell use Holder with the full padded volume O(kappa^d) for M_(nu,j,R)S and its local p norm, controlled in aggregate by (9). Choose the cheaper charge separately for each cell and j (deterministically from the geometry). Comparison by (16),(13) and a final Holder over the cells yield
    sum_nu ||M_(nu,j,R)S||_(L_tau(E_nu))^tau
       <= C [(sum_nu c_(nu,j,R))^(beta tau)
                   + kappa^(-J tau)n^(beta tau)] ||S||_X^tau,     (19)
where c is (4). In (19) the cell-specific p-amplitudes for the two choices have bounded summed p-powers; this is exactly (17),(14) for the rank option and (9) for volume. The bound is uniform even when the directions differ in every cell. The factors from positive quasi-norm powers are fixed; for p or tau>1 use triangle or finite weighted Holder as in (13),(16).

## 6. Quasi-Banach-safe heat transfer: absorb the off-scale tail

It remains to pass from (12) or (19) to the usual compact isotropic dyadic LP bands. Merely applying the inverse heat multiplier to the non-bandlimited M S would be invalid below one. Instead recover the band after a bandlimited cutoff and absorb the high-frequency tail in the *summed* Besov norm.

Choose a fixed radial smooth inhomogeneous resolution Delta_T, T=1,2,4,..., with exact sum S. For R>=2 choose in each frame a smooth angular partition theta_j, sum one on supp m_R, theta_j supported where |xi_j|>=cR. The longitudinal A_R symbol is bounded below on this support for sufficiently large R, with uniformly bounded scaled derivatives and a proportional plateau margin; the reciprocal transverse heat multiplier is bounded there with uniformly bounded scaled derivatives. Therefore
    q_(j,R)(xi)=m_R(xi) theta_j(xi) /
                   [A_R(xi_j) exp(-|xi_perp|^2/R^2)]
extends by zero to a compact smooth symbol with uniform scaled derivatives (choose the angular supports strictly inside the plateau; use a fixed smooth extension of the reciprocal there). Let P_(D R) be a compact lowpass equal one on |xi|<=c D R with support |xi|<=C D R, D large. For each frame, exactly
    Delta_R S=sum_j q_(j,R)(D_x) P_(D R) M_(j,R) S.                (20)
Here D_x denotes the Fourier multiplier variable, not the large numerical cutoff D.

For a function h bandlimited at C D R, the Peetre bandlimited inequality gives for every fixed large N
    |q_(j,R)(D_x)h(x)|^tau
        <= C_D int R^d (1+R|x-y|)^(-N)|h(y)|^tau dy,              (21)
with C_D growing at most polynomially in D. For example take a Peetre exponent lambda with lambda tau>N+d, use the Peetre maximal at bandwidth C D R and its positive weighted tau-mean estimate, and integrate the q kernel against (1+D R|.|)^lambda. Its fixed Schwartz moments cost at most C(1+D)^lambda; the change of scale of the positive kernel costs at most another power of D. The usual bandlimited Peetre bound follows by the same weighted scalar absorption on bandlimited functions (and ordinary Holder for tau>=1); no arbitrary L_tau convolution bound is invoked.

In (21) let h=P_(D R) M S=M S-Y, where Y=(1-P_(D R))M S. The latter is a sum of contributions of Delta_T S for T>=c'D R. On the enlarged T-annulus the multiplier (1-P_(D R)) M_(j,R) has derivatives after rescaling by T bounded, in any fixed finite order, by C exp(-c(T/R)^2), uniformly in frame and D>=D_0. Indeed if |xi_j|>=c T the Gaussian-smoothed longitudinal annular plateau and all derivatives have exp(-cT^2) off-support decay for T>=c'D R. Otherwise |xi_perp|>=c T and the transverse heat supplies exp(-c(T/R)^2), with polynomial derivative factors absorbed in a smaller exponent. Derivatives of the compact high cutoff cost at most powers of T/R. Insert an auxiliary smooth T-annular cutoff, then the matching-scale Peetre bound on Delta_T S yields a common pointwise envelope
    |Y_(j,R)(y)|^tau <= C sum_(T>=c'D R) exp(-c(T/R)^2)
         int T^d (1+T|y-z|)^(-N)|Delta_T S(z)|^tau dz.           (22)
For tau<=1 use subadditivity; for tau>1 apply weighted Holder to the sum, reserving part of the exponential. The constants are independent of frame even when chosen separately per cell. In particular the integral of the right side is bounded by C sum exp(-c(T/R)^2)||Delta_T S||_tau^tau.

In the global real case, integrate (21) over all space, use (22) and (20). In the local lattice case apply (20),(21) on C_nu with its own frame, and split the M term in (21) into y in E_nu and y outside E_nu. For the near part integrate x in C_nu and use (19). For the far part use the uniform W after (9). Since C_nu are disjoint and dist(C_nu,E_nu^c)>=c kappa, integrating the positive R-kernel for each fixed y over all such x gives <=C (R kappa)^(-J') with N arbitrarily large. Thus the far contribution is <=C_D kappa^(-J tau)n^(beta tau)||S||_X^tau after choosing J' large relative to the polynomial W bound. For (22) there is one uniform envelope for all frames, so summing (21) over the disjoint C_nu costs only its full integral, not the number of cells.

It follows in both settings that, for the middle range of R under consideration,
    ||Delta_R S||_tau^tau <= C_D directional_budget_R
          + C_D kappa^(-J tau)n^(beta tau)||S||_X^tau [lattice only]
          + C_D sum_(T>=c'D R) exp(-c(T/R)^2)||Delta_T S||_tau^tau. (23)
In the global case directional_budget_R is the sum over j of (12) to tau-power; in the local case it is the sum of (19). Multiply by R^(s tau) and sum over middle R. By dyadic geometric summation the last term is bounded by
    C_D exp(-c''D^2) sum_T T^(s tau)||Delta_T S||_tau^tau.
Choose D sufficiently large *once*, since C_D is polynomial. The coefficient is <=1/2. Absorb into the full fine sum after adding the independently estimated low and high ranges. The full fine sum is finite for a finite Gaussian sum (Schwartz), so absorption is legitimate. The numerical cutoff D here may be chosen before the local padding constants; they need not be equal. This proves a rigorous LP transfer with the true heat multiplier and eliminates the transverse cutoff/bad-slice restriction.

## 7. Summation, coarse part, and scope

For real centers use the generic individual-band bound below C sqrt(log(e+n)); the resulting budget n(log(e+n))^(d/2)<=C n L^(d-1) since d>=2. Between there and C L, (12),(5) give per-band charge b n/R; multiplying by R^d and summing its beta*tau power is geometric (d-1>0), with top charge b n L^(d-1). Above C L use the absolute Gaussian frequency tail. Absorb (23); the universal n L^d bound is also available. This proves real (1).

For the lattice use the generic rank bound below C sqrt(log(e+kappa)), high middle range to C_1 kappa, and the absolute lattice cutoff above it. For each cell the middle-band charge after weighting is min(b_nu n_nu R^(d-1), kappa^d R^d), by (5),(19). As R decreases from C_1 kappa, each charge decreases at least geometrically with power d-1, so the sum over R of the beta*tau powers of the summed charges is bounded by C [sum_nu min(b_nu n_nu kappa^(d-1),kappa^(2d))]^(beta*tau). Choose J large enough for residual errors. This proves (2) after absorption. If the frame is global, its box restrictions have b_nu<=b, yielding <=C n b kappa^(d-1), including the low budget. Combine with the real theorem and universal rank bound for joint (1). When kappa is bounded and the middle range is empty the generic estimate alone suffices. For arbitrary local geometry (4),(19),(23) retain the exact deletion-rank fine budget without the breadth majorization.

For fixed nonresonant Hardy p on the lattice use [A23 projected strip and local coarse](projected-strip-and-local-coarse-agent23.md), blob 7c2e8cd609cb266164ba944fdd918ab1145a64dc, giving the additive coarse budgets stated in Theorem B. For fixed nonresonant real centers the general coarse budget C n^max(1,d/2) log(2+n)^(1_{d=2}) of [A19 Fock coarse](fock-coarse-hardy-agent19.md), blob a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77, is absorbed by n L^(d-1). For unions of lower ideals the stronger linear coarse count is already in [A76 Cartesian Hardy coarse](cartesian-hardy-coarse-agent76.md), blob 8bea1ef51fea276c0020353379adc190423e3e36. Lebesgue coarse budget is C n. These are pinned analytic dependencies, not claims about resonance. The exact heat transfer and adaptive projection argument are new; all previous A64 profile results remain separately valid.

**Remaining gap.** The deletion rank can be large on arbitrary supports, e.g. many singleton fibers with distinct longitudinal coordinates and high union potential; it is not bounded by the actual active-fiber count for every nonnested family. No general estimate b_nu=O(1) or sum_nu min(b_nu n_nu,kappa^(d+1))=O(n) is asserted. The new theorem resolves the former higher-dimensional bad-slice obstacle, and removes all logarithms for arbitrary bounded-breadth neighborhoods with independently varying frames. It does not by itself solve the unrestricted lattice question, arbitrary independently rotated unions inside a single neighborhood, or arbitrary mixed widths. No complete original count; mathematical review should focus on (7), the adaptive weighted extraction (14)-(18), and the summable heat-tail absorption (20)-(23).
