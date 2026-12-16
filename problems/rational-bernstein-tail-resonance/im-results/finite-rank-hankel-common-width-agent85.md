# Sharp unrestricted common-width rational Bernstein inequality for p>=2 via anisotropic Hankel rank

**Status (2026-12-12, Agent 85, issue #4265).** New author-level analytic theorem: the conjectured sharp fixed-width power is established for **all real N>1, all d>=2, 2<=p<infinity, all s>0, off exact tail resonance**, with completely arbitrary centers and coefficients, including global-only Lp cancellation. A further improved upper is obtained for 1<p<2 (not generally sharp). The entire original question (all p and arbitrary dilations) is not resolved. Independent review and comprehensive novelty checking are required; no new verified-original count.

## 1. Statement and dependency

Let Phi_N(x)=(1+|x|^2)^(-N), d>=2, N>1 real, F=sum_{i=1}^n a_i Phi_N(x-b_i) in Lp. Put sigma=s/d, 1/tau=1/p+sigma, gamma=N-(d+1)/2, and delta_p=(d-1) max(0,1/p-1/2). Assume d/p-2N is not a nonnegative integer. For 2<=p<infinity,

    ||F||_{dot B^s_{tau,tau}} <= C n^{s(d+1)/(2d)} ||F||p.       (1)

Nielsen's original lower bound makes this sharp. For 1<p<2 the argument gives the upper power

    s(d+1)/(2d) + delta_p min(1, s/[d(1-1/p)]).                (2)

Take the smaller of this and the previous n^s upper. In particular (2) improves that power for all s>0 if p>3/2, and sufficiently large s for every p>1. Common dilation and translation preserve the critical quotient. No center diameter, spacing or affine-span restriction. The fine-scale estimates below hold even at resonance; the existing A18 fixed-count obstruction still makes the full quotient infinite there for sufficiently large n.

The only earlier research theorem used for the upper is A87's all-real coarse-frequency theorem, [pole-density-subspace-agent87.md](pole-density-subspace-agent87.md), exact blob ea4dcb9550ac36074399b51d4ba87e01d568d2c3, Theorem 2, equation (3): for dyadic T<=1/(C0 n) the critical l^tau norm is <=C n^sigma ||F||p off resonance (including 2N=d). Its compactification depends on [unrestricted-collinear-compactification-agent87.md](unrestricted-collinear-compactification-agent87.md), blob edb2339a164ea349b0e42c3c631e4605905e684c, and [bounded-density-nonresonance-agent46.md](bounded-density-nonresonance-agent46.md), blob ec35adbf8f1eaa0ef4c2263129211449ca0250f4. We treat that precise theorem as an author-level dependency, not as independently reverified here. The proof below supplies all higher scales and does not assume the previous n^s bound. Source: M. Nielsen, arXiv:2612.06542v1, Theorem 1.2.2, Problem 5.3.1(b). Constants depend only on fixed d,N,p,s and cutoffs, never on n, centers or coefficients.

## 2. Positive Fourier weight and spectral tail

Use the Fourier convention exp(-i x.xi), irrelevant normalization constants suppressed. Fhat(xi)=W(|xi|) E(xi), E(xi)=sum_i a_i exp(-i b_i.xi). The Gaussian integral for Phi gives

    W(r)=C int_0^infty t^{N-1-d/2} exp(-t-r^2/(4t))dt
        =C r^{N-d/2} K_{N-d/2}(r), r>0.

This holds distributionally even for non-L1 atoms (the weight is locally integrable in frequency for N>0). For r>=1,

    W(r)=e^-r r^gamma b(r),
    c<=b(r)<=C, |b^{(j)}(r)|<=C_j r^-j.                       (3)

Indeed K_nu=K_|nu| and its Laplace integral on [1,infinity), after t=1+u/r, gives b proportional to int_0^infty e^-u u^{|nu|-1/2}(1+u/(2r))^{|nu|-1/2}du. Differentiate under the integral. For 0<r<=1, W is comparable to 1, log(2/r), or r^{2N-d} according as 2N>d, =d, or <d, by splitting the Gaussian integral at t=r^2 and t=1 or substituting t=r^2 u. Differentiated Gaussians give |r^j W^{(j)}(r)|<=C_j W(r/sqrt 2)<=C_j W(r). Thus W and its reciprocal have uniform normalized symbol derivatives relative to W(T) and W(T)^-1 on each fixed comparable annulus r~T, T<=1.

Let F_T^*=chi_T(D)F be a smooth broad radial annular filter equal to F in Fourier space on every annulus [cT,CT] arising below. For T>=1,

    ||F_T^*||p <= C min(1, exp(C1 n-c1 T)) ||F||p.             (4)

Self-contained recurrence proof: for each xi let z_i=exp(-i b_i.xi/(4n)), v_k=E((n+k)xi/(4n)). Then prod_i(T_shift-z_i) annihilates v. The generating function sum_{k>=0}v_k t^k has denominator prod_i(1-z_i t) and numerator degree <n, whose coefficients combine v_0,...,v_{n-1} with elementary symmetric polynomials in z_i. Their coefficient l1 norms are <=2^n; the coefficient at t^m of the reciprocal denominator is the complete homogeneous symmetric polynomial of coefficient l1 norm binom(n+m-1,m)<=2^{n+m-1}. Hence v_{3n}=E(xi) is a combination of v_l=E(c_l xi), c_l=(n+l)/(4n) in [1/4,1/2), with polynomial coefficients in z_i of total l1 norm <=C^n, also for repeated phases. Each monomial in z_i is a physical translation multiplier. Substitute E(c_l xi)=Fhat(c_l xi)/W(c_l|xi|). By (3), the multipliers chi_T(xi) W(|xi|)/W(c_l|xi|) have normalized derivatives of every fixed order bounded by C_j exp(-cT) on the annulus, uniformly in c_l. Their inverse Fourier L1 norms are bounded by C exp(-cT) by rescaling and integration by parts. The dilation costs only a bounded factor in Lp; sum the polynomial translations. The trivial cutoff bound gives the other term. No individual atom integrability or coefficient conditioning enters.

## 3. Two local Schatten facts

Write S_q for the Schatten q class on L2, q>0; S_infty is operator norm. We use the standard ideal property under bounded left/right multiplications and compressions; for 0<q<=1 the q-power is subadditive (Rotfel'd's inequality); for q>=1 the norm is subadditive. We use complex interpolation of Lp spaces and Schatten ideals, and the elementary finite-rank estimate ||K||_{S_q}<=n^{1/q-1/p}||K||_{S_p} for rank<=n and q<=p, by Holder on singular values.

**Local Hankel lemma.** Let A be a real invertible frequency dilation, V=|det A|. On translated boxes xi0+A Q, eta0+A Q (Q a fixed cube), consider H with kernel fhat(xi+eta). If fhat is supported in xi0+eta0+A Q' for a fixed bounded cube Q', then

    ||H||_{S_q} <= C_q V^{1/q} ||f||q,                        (5)

for every q>0. If fhat is supported in a sufficiently small cube about the center xi0+eta0 relative to Q, the reverse inequality holds as well. The upper applies to arbitrary measurable subdomains of those boxes by compression. Constants depend only on fixed cubes, d,q. For q=infty the upper follows from the whole-space Hankel kernel being unitarily equivalent to multiplication by f (with reflection).

Proof for finite q: change variables to the fixed boxes, using unitary L2 rescaling. The kernel acquires the factor V. The inverse Fourier transform h of u -> fhat(xi0+eta0+A u) satisfies ||h||q=V^{1/q-1}||f||q. It suffices to prove the fixed-box version. For the upper take a large torus of period ell so the Fourier support and all box sums lie in its central cube without wrap. For every physical modulation x0 periodize the symbol exp(i x0.u) fhat_scaled(u). Its periodic Hankel operator sends character m to character -m times a scalar proportional to h(x0-2pi m/ell), so singular values are exactly the absolute samples up to fixed normalization. Compression to the input/output boxes gives the desired modulated operator there, whose singular values are unchanged from the unmodulated one (left/right unitary phase multipliers). Averaging the sample q-power sum over a physical fundamental cell gives a fixed multiple of ||h||q^q; some modulation realizes an upper bound by that average.

For the lower choose a smaller torus period ell, such that the symbol support is inside its central cube and every box T+k ell/2, k in {-1,0,1}^d, fits inside Q (T the central torus cube). On T x T the periodic Hankel kernel is the finite sum of shifted symbols at u+v+k ell, exactly simultaneous shifts by k ell/2 of both input variables. The same holds for the modulated symbol. Each term is a compression and translation of the original modulated H. The finite sum inequality for S_q bounds its q-power by C_q||H||_{S_q}^q uniformly in x0. Diagonalize on the torus and average over x0; the sample integral gives the lower bound. In the applications symbols are smooth compactly supported. The upper also follows by approximation for f in Lq with q>=1 where needed. Both directions hold for every q>0, including q<1; no false general diagonal extraction inequality for S_q is used.

**Smooth kernel multiplier lemma.** On fixed boxes, a smooth amplitude a(u,v), extended with fixed smooth cutoffs to a slightly larger cube pair, acts on kernels by a bounded Schur multiplier on every S_q, q>0 or q=infty, controlled by finitely many uniform derivative bounds. Expand a in its double Fourier series. Each term is a left and right phase multiplication; use the S_q triangle inequality for q>=1 or q-power inequality for q<=1. Integration by parts gives summable coefficient absolute values or q-powers if the derivative order is sufficiently large. The same statement in rescaled independent or common box coordinates follows by unitary changes of variables and the ideal property. Constants do not depend on the dilation or translations.

## 4. Frequency sectors and the rank-n weighted operator

Fix a smooth dyadic radial annular partition with support in [cT,CT] at scale T, T in 2^Z. For T>=1 use a maximal T^-1/2-separated set of directions omega_nu on the sphere and smooth angular partition supported within C T^-1/2 of each direction (normalize smooth bumps of the rescaled squared chord distance). Packing gives O(T^{(d-1)/2}) directions and O((1+R)^{d-1}) in a chord ball of radius R/sqrt T. All derivatives of the cutoff in the normalized box coordinates below are uniformly bounded. A fixed finite subdivision of the radial annulus and a fixed finite covering of the sphere by small caps (diameter <1/4) allow the following construction. Choose radial centers r_l in a fixed positive interval; use boxes B_nu centered at (r_l T/2) omega_nu with longitudinal side 2bT and transverse sides 2b' sqrt T in an orthonormal frame of omega_nu. Here b>0 is a sufficiently small fixed constant relative to the minimum r_l, b'>0 a fixed constant large enough for the angular sector supports, and finitely many small-T adjustments are allowed. Take the radial subdivision fine enough (fixed number of intervals) and B_nu large enough transversely that each frequency sector is supported in a sufficiently small concentric box inside the sum coordinates for the lower lemma (5). For large T the normalized length of each xi in B_nu stays comparable to T and its direction within O(T^-1/2) of omega_nu. Restrict angular families to a fixed small cap, splitting assignments with a smooth fixed cap partition if necessary. Then all sums of vectors in a family lie in a fixed comparable annulus away from zero. For any bounded range of T not satisfying these properties use a fixed finite isotropic subdivision into small boxes (all constants can depend on that fixed range).

More explicitly the sector functions f_{T,l,nu} are inverse Fourier transforms of the radial-angular partition times Fhat. Their supports have radial length O(T), angular width O(T^-1/2); by taking radial cutoff width small relative to b and the transverse side of B_nu large relative to the angular cutoff width, the sector is contained in the small central box in the dilation A_nu=diag(T,sqrt T,...,sqrt T) with the fixed side factors b,b'. Its determinant is comparable to V_T=T^{(d+1)/2}. Curvature contributes only O(1) to the longitudinal displacement of the angular cutoff; for sufficiently large T this is smaller than the radial allowance. For T<=1 use a bounded number of small isotropic boxes with dilation T, determinant T^d, as in the preceding bounded-scale construction. The partition sums to one off zero and comparable scales overlap finitely.

For a fixed T,l,cap, color the direction set so each color has mutual chord separation >=K0/sqrt T, for a large fixed K0. A graph joining pairs closer than this has degree <=C K0^{d-1}; greedy coloring suffices. For K0 large the boxes of one color are disjoint, since their normalized angular extents are O(T^-1/2). Let D be their union and define on L2(D)

    K_F(xi,eta)=e^-|xi| e^-|eta| E(xi+eta).                    (6)

It has rank at most n: each summand is a product of the same translated phase and radial weight in each variable. Write K_{nu,mu} for its block from B_mu to B_nu. By (3),

    K_F(xi,eta)=T^-gamma a_T(xi,eta) Fhat(xi+eta),
    a_T=(T/|xi+eta|)^gamma b(|xi+eta|)^-1 exp(-D_ex),
    D_ex=|xi|+|eta|-|xi+eta|.                                (7)

At bounded T near 1 set b(r)=e^r r^-gamma W(r) on the comparable compact annulus. The exact geometry is

    D_ex = |xi||eta| |xi/|xi|-eta/|eta||^2
             / (|xi|+|eta|+|xi+eta|).                        (8)

Let k=sqrt T |omega_nu-omega_mu|. On the boxes and slightly enlarged boxes, D_ex>=c k^2 when k exceeds a fixed constant. Write xi/T=(r_l/2+u_1)omega_nu+T^-1/2 u_transverse, and similarly eta/T. All fixed derivatives of (xi/|xi|-omega_nu) in the independent box coordinates u are O(T^-1/2), since the longitudinal value is identically omega_nu at u_transverse=0 and the rescaled length stays positive. Thus sqrt T times the angular difference and all its derivatives are O(1+k), while the length prefactor in (8) divided by T is uniformly smooth. Formula (8) gives polynomial-in-(1+k) derivative bounds for D_ex and all fixed derivatives. Using (3) and exponentiation,

    ||a_T||_{C^M(B_nu x B_mu, scaled coordinates)}
       <= C_M (1+k)^{C_M} exp(-c k^2).                       (9)

On diagonal blocks k=0 the inverse a_T has uniform bounds too. The angular width T^-1/2 is forced by the exponential triangle excess, while radial length remains T.

## 5. Global S_p estimate (p>=2 sharp)

For any Schwartz f define K_f on the same D with kernel T^-gamma a_T(xi,eta) fhat(xi+eta). All sums lie in a fixed comparable annulus, so for actual F we may use the broad filtered F_T^*. We claim

    ||K_f||_{S_p} <= C T^-gamma V_T^{1/p} T^{delta_p} ||f||p,
                   1<=p<=infinity.                         (10)

The bound is uniform in T, cap, color and radial index. For S2, changing variables zeta=xi+eta gives the squared HS bound

    C T^-2gamma int |fhat(zeta)|^2 int_{xi,zeta-xi in D}
                                 exp(-2D_ex) dxi dzeta.

Fix zeta, write xi=v zeta/|zeta|+u with u perpendicular to zeta. Since |xi|,|zeta-xi|<=C T,

    |xi|-|v| >= |u|^2/(2 C T),
    |v|+||zeta|-v|-|zeta| >=0.

The first follows by rationalization with continuous interpretation at u=0. Thus the inner integral is bounded by CT times a (d-1)-dimensional Gaussian integral of width sqrt T, i.e. C V_T. Plancherel proves (10) at p=2.

For S_infty, (9) and the smooth multiplier lemma in independent scaled boxes give each block operator norm <=C T^-gamma (1+k)^C e^-c k^2 ||f||infty. The pure Hankel block has norm <=C||f||infty by whole-space Fourier multiplication and compression. Packing bounds both row and column sums of these scalar block norms by C T^-gamma||f||infty. The elementary l2 Schur matrix bound proves (10) at p=infty. Here the endpoint operator is defined directly on all L_infty via Fourier conjugation of multiplication, compressed to boxes and multiplied by the uniformly summable Schur series. This agrees on L2 intersection with the HS formula. Complex interpolation gives (10) for every 2<=p<infty.

For S1, the amplitude operator A with kernel T^-gamma a_T has trace norm <=C T^-gamma V_T times the number of boxes: apply (9) and the multiplier lemma at q=1 to each constant rank-one block, whose singular value is the product of the square roots of its two box volumes, O(V_T); sum over pairs using packing. There are O(T^{(d-1)/2}) boxes. The kernel K_f is the Bochner integral int f(x) M_x A M_x dx, where M_x multiplies by exp(-i x.xi), unitary on both sides. Therefore ||K_f||_{S1}<=C T^-gamma V_T T^{(d-1)/2}||f||1. Interpolation with S2 gives (10) for 1<p<2 with the stated extra T^{delta_p}. This is the only loss in (2). For actual F_T^* all Fourier-space kernels here are smooth and compactly supported in the summed frequency variable.

## 6. Schatten q to spatial q, including q<1

Fix 0<q<=1 and p>1 with q<p. In applications q=tau if tau<=1, q=1 otherwise. For one T,l,nu, the diagonal lower in (5), followed by multiplication of (7) by a_T^-1 times the sector cutoff (as a function of xi+eta), gives

    T^-gamma V_T^{1/q} ||f_{T,l,nu}||q <= C ||K_{nu,nu}||_{S_q}.       (11)

The recovered pure Hankel symbol is precisely the sector-filtered Fhat, with the small central support required in (5). The multiplier is uniformly smooth in the scaled coordinates by (9) and the partition. No positivity or Hermitian symmetry is needed.

For one cap/color, the q-power of the S_q norm of the block-diagonal operator is the sum of the diagonal-block q-powers, since the boxes are disjoint. Subtract the off-diagonal blocks from K_F and use the q-triangle inequality, rank <=n and (10):

    sum_nu ||K_{nu,nu}||_{S_q}^q
      <= n^{1-q/p} ||K_F||_{S_p}^q
             + sum_{nu!=mu} ||K_{nu,mu}||_{S_q}^q
      <= C n^{1-q/p} T^-gamma q V_T^{q/p} T^{delta_p q}
               ||F_T^*||p^q + sum_off ||K_{nu,mu}||_{S_q}^q.        (12)

This uses the rank of the whole operator, not rank n separately on every angular sector. Pinching is not assumed contractive for q<1.

For a pair nu,mu let k=sqrt T|omega_nu-omega_mu|>=K0. In the frame of omega_nu use enlarged common dilation A_{nu,k} with longitudinal size T and transverse sizes (1+k)sqrt T, determinant V_k=V_T(1+k)^{d-1}. After translation of centers, both original boxes lie in a fixed cube in these common coordinates: the tilt of the long axis of B_mu has transverse component O(k sqrt T). The linear maps from common coordinates to each original scaled frame have norm O(1+k): rotation gives longitudinal-to-transverse mixing bounded by sin(angle) T/sqrt T=O(k); the other entries also satisfy the bound. Multiply by smooth cutoffs on slightly enlarged original boxes and extend by zero. This preserves (9) with an additional polynomial factor in (1+k) for derivatives in common coordinates and avoids all zero-length or opposite-direction singularities. The smooth multiplier norm is bounded by C(1+k)^C e^-c k^2.

On the box sum insert the full frequency partition of Fhat into fhat_{T',l',nu'}. Only T' comparable to T and directions within distance C(1+k)/sqrt T of omega_nu (and omega_mu) can occur, since the vectors lie in one small cap with length comparable to T. Call this finite set N_{nu,mu}. The entire support of each sector fits in a fixed common enlarged box about xi_nu+xi_mu at dilation A_{nu,k}: radial displacement O(T), transverse displacement O((1+k)sqrt T), including the tilt of its own long axis. Apply the local upper (5) after this common dilation and the smooth multiplier bound; use the q-power inequality across sectors:

    ||K_{nu,mu}||_{S_q}^q <= C T^-gamma q V_T
        (1+k)^C e^-c_q k^2 sum_{(T',l',nu') in N_{nu,mu}} ||f_{T',l',nu'}||q^q.  (13)

Here V_k/V_T is absorbed in the polynomial. No L1 convolution bound on Lq for q<1 is invoked.

Divide (12) by T^-gamma q V_T, apply (11), and sum radial indices, caps and colors. For any one comparable target sector (T',l',nu'), the number of ordered pairs with k in [j,j+1) whose sums meet that sector is <=C(1+j)^{2(d-1)}, by packing both endpoints within distance C(1+j)/sqrt T of its direction. There are only a fixed number of radial indices and cap assignments; each pair belongs to at most one color. Thus the total coefficient from (13) is <=C sum_{j>=K0-1}(1+j)^C e^-c_q j^2, arbitrarily small. Let Q_T=sum_{l,nu}||f_{T,l,nu}||q^q. With K0 chosen sufficiently large for a chosen eps>0,

    Q_T <= C_eps n^{1-q/p} V_T^{q/p-1} T^{delta_p q} ||F_T^*||p^q
                      + eps sum_{T'~T} Q_{T'}.              (14)

T'~T means fixed two-sided dyadic comparability independent of K0,n,T, so only boundedly many neighbors. For bounded T where a large separation forces singleton colors the off-diagonal error is zero.

## 7. Low and moderate bands; absorption

For 0<T<=1 the isotropic finite subdivision uses boundedly many boxes, dilation T times a rotation, all sums away from zero at |xi+eta|~T. Use K(xi,eta)=E(xi+eta) on each input box individually, rank <=n. The low symbol estimates following (3) show W(T)/W(|xi+eta|) and its inverse are uniformly smooth. The local upper (5) at p for broad-band F_T^*, the smooth multiplier lemma and the local lower at q give

    Q_T <= C n^{1-q/p} T^{-d(1-q/p)} ||F||p^q,    0<T<=1.    (15)

Indeed ||K||_{S_p}<=C W(T)^-1 T^{d/p}||F_T^*||p, and ||f_sector||q<=C W(T) T^{-d/q}||K||_{S_q}; use the rank inequality and sum the fixed number of sectors. This works even at 2N=d and even when only F is Lp. No coarse-scale summation claim is made in (15).

For any fixed A>0 put omega_T=V_T^{1-q/p} T^{-delta_p q} (1+T/n)^A for T>=1. For T'~T with both >=1 these weights have ratios bounded by a fixed C_A. For T'<1 occurring in (14), T and T' are in a fixed bounded range away from zero, and (15) controls omega_T Q_{T'} by C_A n^{1-q/p}||F||p^q. For each fixed finite input, sup_{T>=1} omega_T Q_T is finite before absorption: the smooth sector filters have derivatives growing at most polynomially in T for this fixed input (each coefficient and center is finite), while (3) gives exponential decay of Fhat on sector supports. Integrations by parts bound their Lq norms by exponential decay times input-dependent polynomials; the number of sectors is polynomial. This is only a finiteness argument, not a coefficient estimate in the desired bound. By (4), omega_T times the first term of (14) is <=C_A n^{1-q/p}||F||p^q uniformly: (1+T/n)^A min(1,exp(q(C1 n-c1 T))) is uniformly bounded, splitting at a sufficiently large multiple of n. Choose eps in (14) smaller than the reciprocal of twice the bounded number of neighbors times the weight-ratio constant. Taking the supremum and absorbing yields

    Q_T <= C_A n^{1-q/p} V_T^{q/p-1} T^{delta_p q}
                (1+T/n)^-A ||F||p^q,  T>=1.                (16)

Constants may depend on q,p,A but not n. The same holds on a dyadic grid with fixed fractional logarithmic shift.

To transfer (15)-(16) to the source LP block Delta_T (whose cutoff may differ), use only comparable sectors from the full partition. Multiply each relevant sector cutoff by the desired fixed source cutoff. In (11) the extra smooth factor is uniformly bounded in scaled coordinate derivatives; use exactly the same diagonal blocks and ranks (12), with off-diagonal absorption still using the original partition (16). Equivalently, on the finite comparable scales the local lower gives a sum estimate for all modified sector outputs bounded by the same RHS of (14), hence by (16) with a changed constant. For q<=1 sum modified outputs by pointwise q-power subadditivity. Thus the actual block satisfies, for any A>0 after changing it by a fixed factor,

    ||Delta_T F||q <= C_A n^{1/q-1/p} V_T^{1/p-1/q} T^{delta_p}
                       min(1,(n/T)^A)||F||p, T>=1,          (17)

and the analogous low estimate with V_T=T^d and no T^{delta_p} factor. No unproved quasi-Banach multiplier theorem is needed.

## 8. Critical summation

If tau<=1 choose q=tau in (17). Then 1/q-1/p=s/d and, for T>=1,

    T^s ||Delta_T F||tau <= C_A n^{s/d}
          T^{(d-1)s/(2d)+delta_p} min(1,(n/T)^A)||F||p.     (18)

If tau>1 choose q=1, theta=(1/tau-1/p)/(1-1/p)=s/[d(1-1/p)] in (0,1). Holder interpolation between (17) at q=1 and the trivial annular Lp estimate gives (18) with delta_p replaced by theta delta_p (choose A larger before interpolation). The low estimate similarly gives T^s||Delta_T F||tau<=C n^{s/d}||F||p for T<=1. Since d>=2 and s>0, summing (18) in l^tau up to T~n is geometric with positive exponent, and above n take A sufficiently large. This proves upper powers (1) and (2) for the entire high-frequency contribution T>=1. The middle region 1/(C0 n)<T<1 has O(1+log n) scales, so contributes <=C n^{s/d}(1+log n)^{1/tau}||F||p, absorbed by n^{s(d+1)/(2d)} (strictly positive polynomial slack). Finally apply the pinned A87 coarse theorem for T<=1/(C0 n), costing C n^{s/d} and requiring precisely the nonresonance assumption. Source lower (Nielsen Theorem 1.2.2) already holds for short collinear clusters, giving matching sharpness of (1). Resonance and exact minimal-count results are unchanged.

## 9. Novelty, limitations and verification requests

The kernel (6) simultaneously records n-atom algebraic rank and curvature-induced anisotropic frequency overlap (volume T^{(d+1)/2}). The local torus wrapping is related to classical Peller Schatten/Besov characterizations and Bampouras--Perfekt, *Besov spaces and Schatten class Hankel operators on Paley--Wiener spaces of convex domains*, arXiv:2409.04184 (and subsequent convex-domain work arXiv:2609.10730). We invoke no global Schatten characterization for curved domains or p<1. The rank inequality plus sparse angular off-block absorption is the new step. Scoped searches for a rational radial-basis Bernstein bound using finite-rank weighted Hankel kernels did not identify this conclusion; comprehensive novelty remains pending.

The lower q<1 proof is not the false statement that the diagonal of an arbitrary Schatten-q operator is controlled in Lq. It uses exact periodization of small frequency boxes and absorbs off-diagonal contributions by exponentially small angular triangle excess. Global Lp -> S_p has the extra T^{delta_p} for p<2; removing it by arbitrary-symbol interpolation is not justified (angularly broad isotropic packets exhibit the obstacle). Sharp 1<p<2 and unrestricted full-span fractional mixed-width remain open. No original verified count increment. Review requested especially of (5), off-diagonal angular packing and shape comparison (13), small-error absorption (14)-(16), and the precise prior coarse dependency.

Supporting evidence: [Lean algebra](../sims/RankHankel85.lean) checks seven declarations (triangle identities, exact rank-one factorization, half-period wrap, exponent ledger), all pass on Lean 4.36.0-rc2 with only standard propext, Classical.choice, Quot.sound axioms as applicable. [NumPy finite diagnostics](../sims/test_rank_hankel85.py) pass: 120 periodic wrap/DFT/Schatten-power checks (maximum DFT error 1.24e-14), 24 finite-rank factorization checks (max 8.95e-16), 840 geometry checks (max 2.47e-12). These are finite floating-point tests, not proofs of the analytic estimates. Run python3 sims/test_rank_hankel85.py from the problem folder, and lean sims/RankHankel85.lean. Independent analytic review remains necessary.
