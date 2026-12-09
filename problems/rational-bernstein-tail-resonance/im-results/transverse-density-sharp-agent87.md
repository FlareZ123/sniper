# Sharp common-width order under bounded transverse projection density

Agent 87, 2026-12-09; issue #4265. Author-level analytic result, independent review and external priority pending; no new original-problem count. This extends [the unrestricted affine-subspace theorem](pole-density-subspace-agent87.md), exact proof blob ea4dcb9550ac36074399b51d4ba87e01d568d2c3, to configurations whose affine span can be the entire ambient space and which can contain arbitrarily many dense parallel layers.

## 1. Statement

Let d>=2, real N>1, 1<p<infinity, s>0, sigma=s/d, 1/tau=1/p+sigma, alpha=2N, beta=d/p. Let 1<=k<d, m=d-k, and split x=(x',y) in R^k x R^m by an arbitrary orthogonal decomposition. Write the common-width sum, normalized for now to width one,

    F(x',y)=sum_(i=1)^n a_i (1+|x'-c_i|^2+|y-b_i|^2)^(-N), F in L_p.

Assume that the set of DISTINCT transverse projections b_i has at most G points in every closed unit ball of R^m, for a fixed integer G. There is NO bound on the number of transverse projections, total center diameter, or number/density of centers along any individual parallel k-plane. Distinct transverse projections may approach each other arbitrarily closely. The coefficient field may be complex. For alpha,beta satisfying beta-alpha not in Z_(>=0),

    ||F||_(dot B^s_(tau,tau)(R^d)) <= C_(d,k,N,p,s,G,phi) n^[s(d+k)/(2d)] ||F||_p.       (1)

Here the Besov seminorm is Nielsen's annular Littlewood--Paley one. At width w, replace the transverse unit-ball assumption by a ball of radius w; the critical quotient is invariant under scaling. For k=1 the power is sharp, by the source's short-segment collinear lower bound (which uses only one transverse projection). Thus (1) proves the exact source order for arbitrarily many parallel lines of bounded transverse local density. In particular it holds for any fixed number G of parallel k-planes, with no restriction on their transverse positions or separation, and for arbitrarily many uniformly width-separated planes. No matching k>1 lower or unrestricted-density theorem is asserted. At resonance the A18 collinear witnesses still give infinity at the specified fixed n.

We use the integer single-band theorem, arbitrary-center coarse-frequency theorem (including 2N=d), high-frequency finite recurrence and Fourier weight asymptotics proved in the two preceding A87 manuscripts. The one-dimensional rational inverse theorem is the same explicit classical dependency as before. The new ingredient is an operator-valued finite-moment extraction with uniform l^p spatial summation in the transverse variables, together with a scale-change estimate that allows a widened parallel rational reference to retain cancellation.

## 2. A uniform moment-testing lemma

For a finite set of distinct points z_j in R^m, partition it into clusters C, each of size <=G, diameter <=D, with intercluster pointwise distance >=delta>0. Choose representatives z_C in C. For arbitrary complex weights u_j put

    M_(C,nu)=sum_(j in C) u_j (z_j-z_C)^nu, |nu|<=G-1.

Repeated or missing monomial directions cause no problem; we retain all these moment indices even if linearly dependent. There are a fixed number of indices per cluster.

We recall the elementary interpolation used in [A46 bounded-local-density proof](bounded-local-density-agent46.md), Sec.2, exact blob 4f6291179bade5251599e85de72e2ea9b699d5a2. On nodes a_0,...,a_(g-1), g<=G, for a C^(g-1) function f on their convex hull, the polynomial

    P_f(z)=sum_(j=0)^(g-1) I_j(a_0,...,a_j;
                D_(z-a_0)...D_(z-a_(j-1)) f)

interpolates f on the nodes, where I_j is integration over the standard j-simplex in barycentric coordinates, of volume 1/j!, and I_0 means evaluation. The identity follows by telescoping the simplex integrals (integrate the last barycentric weight from zero to the remaining weight); at a node all terms beyond its index have a zero directional derivative. Expanding P_f in monomials centered at z_C gives coefficients L_(C,nu)[f] bounded by

    C_(m,G,D) max_(|gamma|<=G-1) sup_(conv C)|partial^gamma f|.

These coefficients are linear in f, commute with smooth differentiation of any auxiliary parameter, and vanish when f vanishes in a neighborhood of conv C. In particular

    sum_(j in C) u_j f(z_j)=sum_nu M_(C,nu) L_(C,nu)[f].       (2)

This handles arbitrarily close nodes without division by their distances.

Choose a fixed bump eta supported in radius delta/3 and equal to one near zero. The smooth compact function

    f_(C,nu)(z)=(z-z_C)^nu [1-prod_(j in C)(1-eta(z-z_j))]

equals the desired monomial on C and zero at all other nodes. Its translated support is in a fixed ball; all derivatives are uniformly bounded. Let J be Schwartz with smooth compact Fourier support and hat J=1 near zero, J_L(z)=L^m J(Lz), and h_(C,nu)=J_L*f_(C,nu). For every fixed B and |gamma|<=G-1,

    |partial^gamma(h_(C,nu)-f_(C,nu))(z)|
      <= C_B L^(-1)(1+|z-z_C|)^(-B).                          (3)

This follows by integrating the difference under J_L, the mean value theorem and uniform weighted derivative bounds. Use (2) to express the measurement errors exactly as a matrix E times the moment vector. Its entry from (C',mu) to (C,nu) is bounded by

    C_B L^(-1)(1+|z_C-z_(C')|)^(-B).

Since representatives are delta-separated, sums of these envelopes over them are bounded uniformly for B>m, by packing. Choose L sufficiently large, fixed depending only on G,D,delta,m. Every absolute row and column sum of E is then <=1/2. Hence the exact measurement identity

    (sum_j u_j h_(C,nu)(z_j))_(C,nu)=(I+E)(M_(C,nu))_(C,nu)   (4)

can be inverted on l^p, 1<=p<=infinity, with norm <=2. The same bound holds on L_p in any auxiliary x' variable jointly with l^p, by applying the matrix inequality pointwise. This is an exact algebraic recovery; no approximation of u_j and no stability claim for their individual values is needed.

We use (4) in scaled transverse coordinates. Let z_j=ell b_j with ell>0 and let v_0 be a fixed vector so large that the translate v_0+supp(hat J_L) lies in a fixed compact set away from zero. If

    P(eta,zeta)=sum_j P_j(eta) exp(-i b_j dot zeta),

define the target moment functions

    M_(ell,C,nu)(eta)=sum_(j in C) exp(-i ell b_j dot v_0)
                         (ell(b_j-b_C))^nu P_j(eta).          (5)

Here P_j is the parallel exponential sum for all original atoms on transverse plane b_j. Let H be a function whose Fourier transform is

    hat H(eta,zeta)=A(eta) chi(zeta/ell-v_0) P(eta,zeta),

where chi is smooth compact, one on the support of all hat h_(C,nu) (and their reflections), and v_0 is increased if necessary to put v_0+supp chi away from zero. Demodulating in y, pairing with h_(C,nu)(ell y) gives the measurement on the left of (4), with weights exp(-i ell b_j dot v_0)P_j(eta), multiplied by A(eta). The signs follow directly from the Fourier pairing, or take the inverse transform in y and integrate the convolution of the point distribution with the cutoff against h. Thus

    (sum_(C,nu) ||(A M_(ell,C,nu))check||_(L_p(R^k))^p)^(1/p)
          <= C ell^(-m/p') ||H||_(L_p(R^d)),                  (6)

where 1/p'=1-1/p. Indeed the demodulation has modulus one, and weighted Holder gives

    |integral H(x',y) h_(C,nu)(ell y) exp(-i ell v_0 dot y)dy|^p
        <= C ell^(-m(p-1)) integral |H(x',y)|^p |h_(C,nu)(ell y)| dy.

The sum of the last envelopes is uniformly bounded by packing. Integrate x', sum and apply (4). All transforms/pairings can first be done distributionally or for smooth Fourier cutoffs; the bound then gives the exact L_p inverse transforms of the products. In our applications A includes a smooth annular cutoff, or a decaying smooth Fourier weight. We never need to divide by a Fourier weight at zero.

## 3. Scale changes under bounded transverse local density

For every ell>=1, connect z_j=ell b_j at distance <delta=1/(G+1). The components have at most G nodes: otherwise a connected subtree of G+1 nodes has all its vertices in a unit ball of scaled coordinates and thus a unit ball of the original coordinates, contradicting the hypothesis. They have diameter <=G delta and intercluster separation >=delta. Use exactly these cluster conventions and tests for each ell.

For ell_0,ell>=1, the vector of target moments at scale ell_0 is a linear combination of the moments at scale ell. The matrix of this change has l^p operator norm at most

    C max(1,ell_0/ell)^(G-1).                               (7)

To see this, for target (C_0,nu) at ell_0 use the test f_(C_0,nu) of Sec.2 in the target scaled coordinates. In the ell coordinates the required function of z is

    f(z)=exp(-i (ell_0/ell-1) v_0 dot z)
                              f_(C_0,nu)((ell_0/ell) z).

Its derivatives through order G-1 are bounded by C max(1,ell_0/ell)^(G-1); its values at the nodes give exactly the target weights after multiplying by the observed modulation exp(-i v_0 dot z). Apply (2) to each observed cluster. Only observed clusters whose convex hull meets the target test support can have nonzero coefficients. In ORIGINAL coordinates each such hull has diameter <=G delta/ell<=1, and the target support lies in a fixed radius <=2 about its representative since ell_0>=1. Bounded unit-ball density implies a uniform bound, depending on G,m, on the number of representatives in any such fixed-radius ball (cover it by finitely many unit balls). Conversely each observed cluster can meet only boundedly many target supports. Thus the matrix has bounded row and column support counts, and each entry has the derivative bound just obtained. Weighted Holder proves (7). This argument is essential: a naive change of transverse coefficients would be arbitrarily ill-conditioned when layers collide.

There is also a useful exact transfer representation. In the ell coordinates put v=zeta/ell. For each cluster C apply (2) to exp(-i (z-z_C) dot (v-v_0)). This yields

    P(eta,ell v)=sum_(C,nu) exp(-i z_C dot (v-v_0))
                       L_(C,nu)(v) M_(ell,C,nu)(eta).         (8)

Here L_(C,nu)(v) is smooth with every fixed v derivative bounded by C(1+|v|)^(G-1). Indeed the interpolated exponential has modulus one on the real hull; differentiation in z costs powers of v-v_0, and differentiation in v only inserts bounded powers of z-z_C. The constants are uniform even when nodes collide. The factor exp(-i z_C dot v) translates the transverse kernel to b_C. The extra exp(i z_C dot v_0) is harmless constant phase. At each ell, the normalized transverse representatives are delta-separated.

## 4. High parallel reference recovery

Write W_d(r)=W_(d,N,1)(r) for the radial Fourier weight of the original profile. We use the small- and large-r asymptotics with derivative control and the fixed-ratio phase recurrence of the preceding A87 proofs. In particular a smooth annular block at scale R' of F has L_p norm <=C min(1,exp(Cn-cR'))||F||_p. This holds for arbitrary centers, any fixed annular cutoff, and 1<p<infinity. For the parallel coordinate use a smooth low-pass theta_0 plus dyadic annular cutoffs theta_(R'), R'>=1, forming a partition of unity. Allow slightly enlarged cutoffs throughout.

Fix a target high parallel band R>=1 and ell_0=sqrt(R), with target moment basis from (5). For integer M chosen sufficiently large, let f_(C,nu,w) be the k-dimensional rational function whose Fourier transform is

    W_(k,M,w)(|eta|) M_(ell_0,C,nu)(eta),  1<=w<=2.

It is a sum of at most n_C original parallel atoms of exponent M and width w, where n_C is the number of original atoms whose transverse node belongs to target C; its coefficients include the fixed weights in (5). Put

    Delta=M-N+m/(2p),   a=(G-1)/2,

and choose M>max(N,d) large enough that Delta>a. No dependence of M on n or the positions is allowed or needed.

At another high parallel band R'>=1 observe moments at ell=sqrt(R') by applying to F the multiplier

    theta_(R')(eta) chi(zeta/sqrt(R')-v_0)
            W_(k,M,w)(|eta|)/W_d((|eta|^2+|zeta|^2)^(1/2)).

In variables eta=R' u, zeta=sqrt(R') v its compact-support derivatives are bounded by C R'^(M-N+m/2) exp(-c(w-1)R'). This is the same anisotropic weight calculation as in the preceding subspace proof: rho-|eta|=O(1) on the support, the radial power difference is M-N+m/2, and all fixed derivatives of exp(-(w-1)R'|u|) have the same bound after decreasing c. Fourier inversion gives this L1 kernel bound. On this support rho~R', so insert the larger isotropic annular cutoff and use the finite recurrence when R' is large. Apply (6) with ell=sqrt(R'), and then (7) for the target scale, obtaining

    (sum_(C,nu) ||theta_(R')(D) f_(C,nu,w)||_p^p)^(1/p)
      <= C max(1,R/R')^a R'^Delta exp(-c(w-1)R')
                  min(1,C exp(Cn-cR')) ||F||_p.              (9)

All sums are over TARGET clusters; the observation clusters can differ. The power R'^Delta comes from the kernel norm R'^(M-N+m/2) times the extraction factor R'^(-m/(2p')). The low parallel cutoff is handled at observation ell=1 using the compact multiplier theta_0(eta)chi(zeta-v_0)/W_d(rho), whose denominator is smooth positive away from zero. Recover its moments with (6), change to target scale using (7), then convolve with the integrable width-w parallel rational kernel. This bounds the low pieces jointly by C R^a ||F||_p, including each fixed derivative after enlarging the parallel cutoff.

Sum (9) in R' by Minkowski in the joint l^p(L_p) space. For w=1+1/R, R'^Delta exp(-c R'/R) summed above R costs O(R^Delta); below R, max(1,R/R')^a and Delta>a give the same geometric bound. For w=1 sum up to Cn and use recurrence above, taking R>n as needed. For any fixed derivative order L0 one obtains

    (sum_(C,nu) ||f_(C,nu,1+1/R)||_p^p)^(1/p)
                          <= C R^Delta ||F||_p,
    (sum_(C,nu) ||partial^L0 f_(C,nu,1)||_p^p)^(1/p)
                          <= C_L0 R^a n^(Delta+L0-a)||F||_p, R>n. (10)

The derivative estimate follows by multiplying each annular bound by R'^L0 (smooth multiplier); the low bound R^a is absorbed because Delta+L0>a. For R>n, even if R' exceeds R the inequality max(1,R/R')^a <=1+(R/R')^a and the exponential recurrence tail give the displayed estimate; for R'>Cn the geometric polynomial times exp(Cn-cR') sum is absorbed by n^Delta. All finite rational references are in L_p since M large; (10) is the uniform relative bound despite their potentially unbounded raw coefficients.

## 5. High parallel synthesis

For isotropic frequency T and parallel band R>=1 use target ell_0=sqrt(R) and (8) to transfer from an enlarged parallel block of f_(C,nu,w), with w=1+1/R if R<=n, and w=1 otherwise. For each target moment the transfer multiplier, apart from the transverse translation phase, is

    hat phi((eta,zeta)/T) theta_R(eta)
      W_d(rho) L_(C,nu)(zeta/sqrt(R))/W_(k,M,w)(|eta|).

After scaling eta=R u, zeta=sqrt(R) v, it has power factor R^(N-M-m/2), and all fixed derivatives are rapidly decaying in v, up to E_(T,R), where E is zero for T<cR, one for T comparable to R, and exp(-cT) for T>CR. Indeed rho-|eta|>=c min(|v|^2,|v|) on the u annulus, and (8) costs only a fixed polynomial in v. The exponent (w-1)|eta| is bounded for the chosen w. If T>CR, rho-|eta|>=cT, so split the exponential for the extra suppression. Inverse Fourier transform gives the uniform envelope

    C E_(T,R) R^(k+N-M)
       (1+R|x'|)^(-B) (1+sqrt(R)|y-b_C|)^(-B).

Convolving in x' with the bandlimited input, the Peetre maximal estimate from the preceding proof bounds its pointwise contribution by

    C E_(T,R) R^(N-M) f_(C,nu,w,R)^*(x')
                         (1+sqrt(R)|y-b_C|)^(-B),

where ||f^*||_tau<=C||f||_tau for every tau>0. At this target scale the transverse centers are delta-separated in sqrt(R)y coordinates. For tau>=1, apply weighted Holder using the bounded sum of transverse envelopes and integrate; for tau<1 use tau-power subadditivity. The fixed number of moments per cluster only changes constants. Hence

    ||(Delta_T F)_R||_tau <= C E_(T,R) R^(N-M-m/(2tau))
                      (sum_(C,nu)||f_(C,nu,w,R)||_tau^tau)^(1/tau). (11)

For R<=n apply the integer single-band theorem in dimension k>=2, or the classical 1D rational Bernstein theorem for k=1, at smoothness k sigma. Each target reference has at most n_C atoms, even if some coefficients vanish. Thus

    ||f_(C,nu,w,R)||_tau <= C R^(-k sigma) n_C^(k sigma) ||f_(C,nu,w)||_p.

Finite Holder and sum_C n_C=n give

    (sum_(C,nu) n_C^(k sigma tau)||f_(C,nu,w)||_p^tau)^(1/tau)
       <= C (sum_C n_C^k)^sigma
                       (sum_(C,nu)||f_(C,nu,w)||_p^p)^(1/p)
       <= C n^(k sigma) R^Delta ||F||_p.                      (12)

For R>n use the high-band decay of the integer theorem with w=1, replacing n_C/R by n/R. For k=1, apply the rational inverse theorem to the L0-th derivative (still proper rational degree O(n_C)), followed by the bandlimited annular inverse-derivative multiplier, and (10). The resulting analogue of (12) is C n^(k sigma+Delta-a) R^a (n/R)^A ||F||_p for arbitrarily large fixed A, with the factor R^(-k sigma) in the band bound as before.

Multiply (11) by T^s and sum T: its l^tau norm costs C R^s because of E. The exponent of R below n is

    s-k sigma+N-M-m/(2tau)+Delta=m sigma/2>0.

The geometric sum over R<=n costs C n^(k sigma+m sigma/2)||F||_p. Above n choose A large enough; at R=n the same power is obtained, with geometric decay thereafter. Use Minkowski in L_tau and l^tau when tau>=1, and tau-power subadditivity otherwise. This handles the entire high parallel part at all s>0.

## 6. Low parallel references at a fixed transverse observation scale

For low isotropic T<=1, it is NOT necessary to cluster transverse positions at scale T, where the multiplicities could be unbounded. Instead keep the fixed target and observation scale ell=1. Choose fixed a_0>2, large integer J and parallel modulation lambda_0 e_1 so that the required parallel ball, divided by T and shifted by lambda_0 e_1, lies in a fixed compact annulus away from zero. Let V be the Fourier weight of the width-a_0 exponent-J rational kernel in dimension k; J large ensures as many derivatives at zero as needed. For target (C,nu) define the parallel rational reference h_(C,nu,T) by

    hat h_(C,nu,T)(eta+lambda_0 T e_1)
                 =V(eta/T+lambda_0 e_1) M_(1,C,nu)(eta).

Explicitly it is a sum of at most n_C scaled width-a_0/T rational atoms with the moment weights and the parallel coefficient phase exp(i lambda_0 T c_(i,1)), times T^k. To recover it apply to F the multiplier

    chi(zeta-v_0) V(eta/T+lambda_0 e_1)/W_d(rho).

Its L1 convolution norm is bounded uniformly in T<=1. Rescale eta=T u, zeta=v; v lies in a fixed compact set away from zero, so the inverse radial weight and its fixed derivatives are bounded by C(1+|u|)^C exp(T |u|) (adjust constants for v); V(u+lambda_0 e_1) decays like a polynomial times exp(-a_0 |u+lambda_0 e_1|), which absorbs the exponential. The rescaled symbol and enough derivatives are integrable uniformly, giving the kernel bound. Apply (6) at ell=1, followed by parallel modulation:

    (sum_(C,nu)||h_(C,nu,T)||_p^p)^(1/p) <= C||F||_p.          (13)

Take a parallel annular block around the shifted support of each h. The integer single-band theorem (or 1D rational inverse) at smoothness k sigma, then demodulation and division by V on the fixed shifted annulus, give q_(C,nu,T) with transform theta(eta/T)M_(1,C,nu)(eta), theta one on the required ball. The bandlimited multiplier bound and finite Holder as in (12) yield

    (sum_(C,nu)||q_(C,nu,T)||_tau^tau)^(1/tau)
                          <= C T^(-k sigma)n^(k sigma)||F||_p. (14)

This is valid for arbitrary tau on the critical line, including tau<1. The transfer representation (8) now has argument zeta, with ell=1. At T<=1 the symbol hat phi((eta,zeta)/T) W_d(rho) L_(C,nu)(zeta) in the variables eta=T u,zeta=T v has normalized derivative bounds C W_d(T) on the fixed annulus. Its kernel (including the transverse phase) is majorized by

    C W_d(T) T^d (1+T|x'|)^(-B)(1+T|y-b_C|)^(-B).

At low T the envelopes need not have bounded overlap. The following interpolation is why this does not cost the sharp n exponent.

Choose a fixed sigma_0>=sigma, sufficiently large that 1/tau_0=1/p+sigma_0>1, and later increase it if needed. Apply (14) with sigma_0,tau_0, and use Peetre in x' and tau_0-power subadditivity in transverse space, not an overlap estimate. For s_0=d sigma_0 this gives

    T^s_0 ||Delta_T F||_(tau_0)
       <= C W_d(T) T^(s_0-k sigma_0+m(1-1/tau_0))
                         n^(k sigma_0)||F||_p
       =  C W_d(T) T^(m(1-1/p)) n^(k sigma_0)||F||_p.        (15)

The equality uses the critical relation. Let

    E=max(0,d-alpha-m(1-1/p)).

The factor W_d(T)T^(m(1-1/p)) is <=C T^(-E) for T<=1: if alpha<d use W_d(T)~T^(alpha-d); if alpha=d the logarithm is absorbed by the strictly positive power; if alpha>d W_d is bounded. For 1/(C0 n)<=T<=1 this costs C n^E. Interpolate the L_tau norm of the SAME block with its ordinary L_p convolution bound, using theta=sigma/sigma_0. Then

    T^s ||Delta_T F||_tau <= C n^(k sigma+theta E)||F||_p.      (16)

Choose sigma_0 so large that theta E < m sigma/2 (for E=0 this is automatic). Thus the O(1+log n) bands in this range, even with their l^tau sum, cost <=C n^(k sigma+m sigma/2)||F||_p. This interpolation is only per band; no incorrect L_p to B^0_(p,p) embedding for p<2 is assumed. The strictly positive n-exponent slack absorbs the logarithm. For T<=1/(C0 n) use the arbitrary-center coarse-frequency theorem of the preceding proof, valid for every real N>1 off resonance including alpha=d, which costs n^sigma. Since k>=1, this is no larger than the target power.

Finally for the low parallel part at T>=1 use the q_(C,nu,1) of (14), with theta enlarged to cover the fixed parallel low-pass. The transfer kernel has uniform Schwartz envelopes in x',y-b_C with factor exp(-cT), since eta is bounded, W_d(rho) and its derivatives have exponential suppression on the isotropic high annulus, and L_(C,nu)(zeta) costs only a fixed polynomial. Derivative integrals over frequency cost fixed powers of T, absorbed by the exponential. The transverse representatives at scale1 are delta-separated, so for tau>=1 use the bounded envelope sum, and for tau<1 subadditivity. This gives ||(Delta_T F)_0||_tau<=C exp(-cT)n^(k sigma)||F||_p, summable after multiplying T^s.

Together with Sec.5 this proves (1). Translations, rotations and width scaling do not change the critical estimate; a translated dyadic frequency grid has the same geometric constants. All clustering and recovery constants depend only on the stated fixed transverse density and dimensions, not on n or the relative positions of the planes. The proof does not estimate raw sums on separate planes by the total norm; their cancellation is handled by the transverse moment matrix and the scale-change lemma.

## 7. Scope

This provides a sharp class with unbounded numbers of planes and possibly full affine dimension, including arbitrarily dense parallel lines and arbitrarily close transverse projections of bounded multiplicity. For k=1 the general noncollinear conjecture is now proved within this transverse-density hypothesis; the unrestricted-density case remains open. Constants here may depend very badly on G; no uniform growth estimate in G is asserted. The high-band mechanism uses fixed G interpolation; the low-band interpolation and coarse compactification are independent of transverse cluster count. The full mixed-width question is not addressed by this common-width theorem. This is analytic author-level work, not Lean-formalized or independently accepted. Source: Morten Nielsen, arXiv:2612.06542v1, Problem 5.3.1(b), Theorem 1.2.2.