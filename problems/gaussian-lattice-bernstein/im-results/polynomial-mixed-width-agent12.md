# Polynomial atom-count Bernstein bounds for arbitrarily many separated lattice widths

Agent 12, 2026-12-14, issue #4264. This is a new quantitative partial theorem, not the sharp lattice Bernstein conjecture or a solution of a new original question. It upgrades the arbitrary-width-count fixed-lattice nonresonant finiteness frontier to a polynomial n-bound, uniformly in the width gaps. It uses the uniform finest-width extraction and annular cutoff in [weighted-triangular-alias-agent12.md](weighted-triangular-alias-agent12.md), proof blob 13fac15099e359bab59233f626606dc639ab78b6. The proof below also needs classical maximal-function theory for Lp and real Hp, and the elementary bandlimited Peetre inequality (proved below).

## 1. Statement

Let d>=1, kappa>=1, s>0, 0<p<infinity, beta=s/d, 1/tau=1/p+beta, gamma=d(1/p-1). Let Xp=Lp for p>1, and real Hp for 0<p<1. For the latter assume delta=dist(gamma,Z)>0. Consider a finite sum S of n Gaussian atoms, with B distinct occupied widths 0<w_1<...<w_B and w_(i+1)/w_i>=2, each width on its own translated lattice o_i+(w_i/kappa)Z^d (complex coefficients and independently translated lattices allowed). Normalize each atom g_w to integral 1; this does not restrict its coefficient. Width ratios need not be integers. Assume S is in Xp.

There are constants C depending only on d,p,s and the fixed norm convention such that, setting

    L=C(1+kappa^2 B+log(2+n)),  Q=C L(n+1),

one has

    ||S||_{dot B^s_{tau,tau}} <= C [n L^(d+1)]^beta ||S||_p,  p>1,         (P)
    ||S||_{dot B^s_{tau,tau}} <= C [n L^d B log(2Q)
                                  + n(B+1)/delta]^beta ||S||_Hp,
                           0<p<1, gamma not integer.                    (H)

In particular at fixed kappa, arbitrary dyadic width sets (including B=n) have a bound C_kappa n^((d+2)s/d) in (P) and C_kappa n^((d+2)s/d)(log(2+n))^(s/d) in (H), for fixed nonresonant p. These powers are not claimed optimal. For small B the preceding exponential-width-count bound may be stronger, so take the minimum. The Hardy delta term isolates the arithmetic cost of geometric moment sequences; other constants here are only asserted for fixed p (no uniform resonance asymptotics claimed). No claim for p=1 or resonant Hardy p. No claim that uncompensated width-group coefficients can be bounded polynomially.

The mechanism is to pay the exponential coefficient bound only as a logarithmic spatial/spectral localization parameter, and to treat all arbitrarily long genuine width gaps by compensated compact-cluster moments. A bare count of occupied phase-space cells over all scales would be invalid in the Hardy case, precisely because an uncanceled low-order moment can persist over a very long gap.

## 2. Analytic preliminaries and exponential mass bound

Use the Fourier convention hat f(xi)=integral f(x) exp(-i x.xi) dx. Write the homogeneous Besov norm using any fixed smooth dyadic annular resolution m(t xi), t in 2^Z, with the usual finite overlap and partition of unity. Constants in what follows may depend on this resolution. Let G(f) be the Hardy grand maximal function with sufficiently many fixed Schwartz seminorms, or for p>1 the Hardy-Littlewood maximal of |f|. A test at scale t with fixed bounded Schwartz seminorms, centered within O(t) of x, has normalized convolution at most C G(f)(x); ||G(f)||_p<=C||f||_Xp. We use the usual grand maximal characterization of real Hp. All compact tests below have one fixed sufficiently large number of derivatives bounded and a fixed support radius.

We recall a useful elementary Peetre estimate. If F is Schwartz and bandlimited to |xi|<=C Lambda, choose a reproducing Schwartz kernel at scale Lambda. For a>d/q and 0<q<=1 put
    Z_x=sup_y (1+Lambda|x-y|)^(-a)|F(y)|.
Then
    Z_x^q <= C integral Lambda^d (1+Lambda|x-y|)^(-aq)|F(y)|^q dy.       (2.1)
Indeed in the reproducing convolution insert
|F(z)|^(1-q)<=Z_x^(1-q)(1+Lambda|x-z|)^(a(1-q)).
Multiply by (1+Lambda|x-y|)^(-a), use
1+Lambda|x-z| <= (1+Lambda|x-y|)(1+Lambda|y-z|),
and absorb the resulting a-th power in the rapid kernel decay. Take the supremum and divide by Z_x^(1-q) if nonzero. For q>=1 the corresponding bound follows by Holder, or take q=1 and then a suitable Holder inequality. Consequently a matching-scale Schwartz multiplier on a bandlimited input is bounded on every Lq, q>0, with constants controlled by finitely many rescaled symbol derivatives. A multiplier at the smaller frequency R acting on input bandlimited at C D R costs at most C D^C in Lq, by the same weighted supremum and integration. An annular-bandlimited Schwartz function has Hp norm <=C||F||p: insert an annular reproducing cutoff into the grand maximal tests, whose resulting kernels at the annulus scale have uniform rapid-decay bounds, for every test scale (at large scales use the arbitrarily many fixed derivatives of the tests); apply (2.1) with q=p if p<=1. These elementary uses of bandlimited convolution do not assert Young's inequality for p<1.

Let atom nu have center a_nu, width w_nu, coefficient c_nu, and put A_nu=|c_nu| w_nu^gamma. The preceding weighted-alias theorem gives
    ||S_i||p <= exp(C kappa^2 B)||S||p.                               (2.2)
The same estimate holds for every broad tail sum of groups, by successive finest-group extraction; also each such sum inherits the annular cutoff at its own minimum width. To control individual coefficients within one width let P_i=2 pi kappa/w_i and choose smooth compact chi with sum_{l in Z^d} chi(z-l)=1. Fourier coefficient inversion on the reciprocal torus gives exactly
    c_a=P_i^(-d) integral exp(i a.xi) chi(xi/P_i)
                         exp(w_i^2|xi|^2/4) hat S_i(xi) dxi.
The integrand after removing chi is periodic because a is a site of that width's lattice. Its kernel is bounded by
    C exp(C kappa^2) P_i^(-d) P_i^d (1+P_i|x-a|)^(-N)
for any fixed N (differentiate the compact rescaled symbol; its derivatives cost exp(C_N kappa^2)). For p>=1 Holder bounds the weighted convolution by C P_i^(d/p)||S_i||p. For p<1 use the one-width positive self-envelope from the weighted-alias theorem and its scalar absorption proof: for a large fixed a, the Peetre supremum at scale P_i is at most
    C (integral P_i^d(1+P_i|x-y|)^(-ap)|S_i(y)|^p dy)^(1/p).
The same reasoning as (2.1) applies because the one-width reproducing majorant holds pointwise. Choose N>a+d, so the coefficient convolution is at most C times this supremum. In particular it is <=C P_i^(d/p)||S_i||p. Thus in both cases, using (2.2),
    A_nu <= exp(C kappa^2 B)||S||Xp.                                  (2.3)
All bounds below are homogeneous; set ||S||Xp=1. Choose L sufficiently large as in the statement to absorb (2.3), the number n of atoms, B<=n, and every fixed polynomial in L into any of the exponentially small errors below. Constants in L can be chosen once depending on d,p,s. This is the only use of an exponential coefficient bound.

## 3. Uniform compact annular tests with exponential broad suppression

Choose smooth eta>=0 supported on a fixed annulus away from zero and equal to 1 on a neighborhood of the support of m. Choose integer M with 2M>s. Let
    eta_L=eta * [(L/pi)^(d/2) exp(-L|.|^2)].
Its inverse Fourier kernel is check eta(y) exp(-|y|^2/(4L)). Let chi_0 be a fixed smooth cutoff equal to 1 on the unit ball and supported on the double ball. For a fixed large D_0 define
    psi_L(y)=(-Delta)^M [check eta(y) exp(-|y|^2/(4L))
                                   chi_0(y/(D_0 L))].
This is supported in a ball of radius C L, has uniformly bounded Schwartz seminorms of every fixed order, and all moments of orders below 2M vanish. Its symbol is
    a_L(z)=|z|^(2M)(eta_L(z)+e_L(z)),
where every fixed Schwartz seminorm of e_L is <=C_N exp(-c L). Indeed the removed kernel is supported at |y|>=D_0 L; differentiating any fixed number of times, its Gaussian factor and polynomial weights leave exp(-c L). Increasing the fixed lower bound on L, a_L is bounded away from zero on supp m, with uniform derivative bounds for the reciprocal there. (Choose the neighborhood of supp m before L.)

Uniformly in L,
    ||f||_B  comparable to
       (sum_{t in 2^Z} [t^(-s)||psi_{L,t}*f||tau]^tau)^(1/tau),         (3.1)
where psi_{L,t}(x)=t^(-d)psi_L(x/t). Here and below f is Schwartz with finite homogeneous norm. For the forward estimate, decompose into the fixed annular bands at frequency T. On a band at T, the symbol a_L((T/R)z), R=1/t, has every fixed rescaled derivative bounded by
    C_N min((T/R)^(2M),(R/T)^N)
on its supporting annulus. Use (2.1) for the corresponding matching-scale multipliers and the dyadic sequence convolution estimate (use powers min(1,tau) if necessary). The weighted decay is summable because 2M>s. For the reverse estimate use q_R with symbol m(xi/R)/a_L(xi/R), compact annular and uniformly smooth. If tau>=1, ordinary convolution suffices. For arbitrary tau use a lowpass theta(xi/(D R)), theta=1 on the unit ball, supported on the double ball, with D large fixed, on the input psi_{L,t}*f; q_R is unchanged by that cutoff. The bandlimited multiplier bound gives
    ||m(D_x/R) f||tau
       <= C D^C ||theta(D_x/(D R))(psi_{L,t}*f)||tau.
In this formula D_x is Fourier differentiation and D is the cutoff constant. Subtract the high-frequency tail of psi_{L,t}*f. This tail is the sum of fixed annular bands of f at T>=c D R acted on by matching-scale multipliers with bound C_N(R/T)^N (the transition cutoff also has uniform rescaled derivatives). Sum the tau powers, with weights R^(s tau), of the resulting inequality over R. The tail coefficient of ||f||_B^tau is <=C_N D^{C'-(N+s)min(1,tau)} (using the geometric convolution; for tau>1 Holder gives the same conclusion with a harmless fixed exponent). Choose N larger than C' and then D large so that it is <1/2. Absorb. This proves (3.1), with constants independent of L. The exponent in D for the lowpass multiplier is fixed by (2.1), independent of N. In particular we have not used an Ltau convolution bound on unrestricted input for tau<1.

We need the explicit suppression of atoms with h=w/t>=sqrt L. In dimensionless variables multiply a_L(z) by exp(-h^2|z|^2/4). For its main term complete the square under the eta integral:
    L|z-v|^2+(h^2/4)|z|^2
       = Q_h |z-mu v|^2+D_h |v|^2,
    Q_h=L+h^2/4, mu=L/Q_h, D_h=L h^2/(4Q_h).
The inverse Fourier transform, after the 2M differentiations, is bounded by
    C (L/Q_h)^(d/2)(mu+Q_h^(-1/2))^(2M)
                  exp(-c D_h) exp(-c |y|^2/Q_h).
This follows by integrating v on the fixed annulus and differentiating the shifted Gaussian kernel; the polynomial factors in y/sqrt(Q_h) are absorbed in a smaller Gaussian exponent. For h>=sqrt L, Q_h is comparable to h^2, D_h>=cL, and mu+Q_h^(-1/2)<=C L/h. The error e_L term after z'=hz has inverse transform bounded by C_N exp(-cL) h^(-d-2M)(1+|y|/h)^(-N), by its Schwartz seminorms and Gaussian factor. Thus for an atom c g_w(.-a), after multiplying the Ltau norm by t^(-s), the bound is
    C A L^(d/2+2M) exp(-cL) h^(s-2M),    h>=sqrt L.                   (3.2)
Indeed the scale prefactor is |c| t^gamma=A h^(-gamma), and d/tau-d-gamma=s. Since 2M>s, this is summable over all dyadic t in that range. Summing over atoms, using the quasi-triangle inequality with fixed power min(1,tau), costs <=exp(-c' L) by (2.3) and the choice of L. Arbitrarily large widths or ratios cause no loss.

## 4. Compact atom replacement and a weak phase-space count

For the Hardy case choose integer J>=0 with J+1>gamma, and for p>1 take any fixed J>=0. Replace g_1 by a smooth cutoff at radius D_1 sqrt L plus moment corrections supported on the unit ball, preserving moments through order J. The corrections exist with coefficients O(exp(-cL)): take derivatives up to J of a fixed smooth bump of integral 1, whose moment matrix ordered by degree is triangular with nonzero diagonal, and solve for the missing tail moments. Increase D_1 as needed. The removed difference has moments zero through J and every fixed Schwartz seminorm <=C_N exp(-cL). It has both Xp norm and homogeneous Besov norm <=C exp(-cL). To see the Hardy and coarse Besov bounds directly, subtract its Taylor moments against test kernels for scales >=1; one gains decay of order J+1, and the integrable normalized dyadic factor at coarse scale t is t^(gamma-J-1); at fine scales use arbitrary derivatives and the annular cancellation. The grand maximal function of such a Schwartz profile decays at least as (1+|x|)^(-d-J-1), which is Lp since J+1>gamma. For p>1 ordinary Schwartz decay and the same dyadic estimate suffice. By critical scaling and translation, the scaled difference E_nu for each atom costs <=C A_nu exp(-cL) in both norms. In addition the compact replacement u_nu has support in B(a_nu,C sqrt L w_nu) and L1 norm <=C |c_nu|.

Write U=sum u_nu, E=S-U=sum E_nu. All subsets of the E_nu have norm <=exp(-c' L) in Xp and B by (2.3), and also the sum of any fixed positive powers of their individual norms is exponentially small. In particular ||U||Xp<=C, and U has finite homogeneous Besov norm: in the Hardy case its moments through floor(gamma) vanish because those of S do (Schwartz Hp), and in the Lebesgue case gamma<0. Both are also clear from S being a finite Gaussian sum of the stated class and from E's cancellation. By the forward bound in (3.1), the sum of the discarded broad-band filter contributions of E_nu is exponentially small. Thus (3.2) holds for the purpose of the total discarded broad-band cost with u_nu in place of its original Gaussian.

We use the following weak counting fact. For a collection of dyadic-scale witnesses W of volume comparable to t^d at their associated scales t, with bounded overlap at each fixed scale, suppose b_W<=C t^(d/p) inf_W G with G in Lp. Then
    #{W:b_W>lambda} <= C lambda^(-p)||G||p^p,
    (sum_{W in any finite subcollection of size N} b_W^tau)^(1/tau)
                       <= C N^beta||G||p.                            (4.1)
For qualifying W, t^(-d)<=C lambda^(-p)G(x)^p on W. Sum t^(-d)1_W(x) over qualifying witnesses; at each x the dyadic geometric sum is at most a constant times its largest reciprocal volume, using bounded overlap. Integrate and use |W| comparable to t^d. The second assertion follows by decreasing rearrangement and tau<p. The same proof applies to infinite collections by finite exhaustion. In particular for the *full* U filter, sup over a t-cube of the normalized coefficient t^(d/p)|psi_{L,t}*U| is at most C t^(d/p) inf on that cube of G(U), uniformly in L. The equality t^(-s)||f_t||tau = (integral t^(-d)|t^(d/p)f_t|^tau)^(1/tau) explains why this count bounds the critical norm.

## 5. Lebesgue proof

For p>1 discard also each compact atom at h=w/t<=exp(-C_2 L). Its support radius divided by t is at most C sqrt L h<1. The uniform Schwartz filter envelope and the L1 bound on u_nu give
    |psi_{L,t}*u_nu(x)| <= C_N |c_nu| t^(-d)(1+|x-a_nu|/t)^(-N).
After normalization its Ltau norm is <=C A_nu h^(-gamma). Since -gamma>0, summing over these dyadic levels and the atoms costs <=exp(-c'L) for sufficiently large C_2 (depending on p). Together with (3.2) the remaining atom/scale pairs satisfy
    exp(-C_2 L)<w/t<sqrt L.
There are O(L) dyadic t per atom. At each pair, the compact supports of u_nu and psi_{L,t} give a ball of radius C(sqrt L w+L t)<=C L t, covered by O(L^d) t-cubes. The remaining output at scale t vanishes outside the union of these balls. On that union bound its Ltau norm by the full U filter and the discarded contributions; off the union only the discarded contributions remain. The number of selected cubes over all scales is <=C n L^(d+1), not depending on width gaps or center separation. Apply (4.1) to the full U filter on those cubes, sum the exponentially small errors, and use (3.1) and the compactification error. This proves (P).

## 6. Hardy transition levels and recovery in long width gaps

For 0<p<1, simply discarding arbitrarily coarse h is not valid, since gamma>0. For every dyadic t call the atoms with w<=sqrt L t active; let U_t be their compact sum. The entire inactive filter cost is exponentially small by (3.2). Choose Q=C L(n+1), with C sufficiently large. Call t a bad temporal level if an occupied width belongs to [t/Q,Q t]. There are at most C B log(2Q) such dyadic levels. At each level the active filter support is within n balls of radius C L t, hence covered by at most C n L^d cubes. By (4.1) for the full U filter and the already discarded broad part, the total cost of these levels is <=C [n L^d B log(2Q)]^beta.

At a good temporal level the active widths are all <t/Q and the inactive widths all >Q t. Narrow compact supports have radius <t/100 after increasing C in Q. The crucial assertion for all good levels is the existence of a single G' in Lp, with norm <=C, such that for any compact test phi with fixed support radius and sufficiently many fixed derivatives bounded, centered at x,
    t^gamma |integral U_t(y) phi((y-x)/t) dy|
         <= C t^(d/p) inf_{z in B(x,C_3 t)} G'(z).                     (6.1)
The support and witness radius constants here may be any fixed ones chosen in advance. This is a statement about local active tests, not that U_t itself has bounded Hp norm.

To prove (6.1), group the possible good-level splits into at most B+1 states. For a split with both sides nonempty, let w_a be the largest narrow width and w_b the smallest broad width, so w_b/w_a>Q^2. Let V_j be the original broad Gaussian sum and U_{>,j} its compact replacement. By the preceding weighted-alias theorem,
    ||V_j||p <= exp(C kappa^2 B), 
    ||Delta_R V_j||p <= C exp(-c(R w_b)^2)||V_j||p
                               when R>=C kappa/w_b.
Choose a smooth lowpass theta equal to 1 near zero, and set
    Lambda_j=C_4 sqrt L/w_b,   F_j=theta(D_x/Lambda_j)V_j.
Here C_4 is fixed sufficiently large. By decomposing the highpass into its fixed annular bands at R>=c Lambda_j, applying (2.1) and the annular Hp bound to each, and summing their p powers, one obtains
    ||F_j-V_j||Hp <= C exp(-c C_4^2 L)||V_j||p.
There is no assertion that V_j belongs to Hp: the highpass difference has frequency support away from zero and is Schwartz. The same argument gives the Lp bound, or use Hp controlling Lp. Compactification shows that e_j=F_j-U_{>,j} has both norms exponentially small. Their sums of any fixed positive power over j are bounded, since there are at most B+1 states. For the split with no broad atoms simply use F_j=e_j=0; the split with no narrow atoms has U_t=0 and needs no estimate.

Let Omega_j be the union of all narrow compact atom supports for this state. Then
    |Omega_j| <= C n L^(d/2) w_a^d,
    Lambda_j^d |Omega_j| <= C n L^d Q^(-2d).
For the latter bound use the genuine gap and absorb fixed constants by increasing Q. Pick 0<q<min(1,p) and a>d/q. Apply (2.1) at Lambda_j to F_j. The portion of its weighted q-integral on Omega_j is <=C Lambda_j^d |Omega_j| Z_x^q. The right side coefficient is <1/2 by the choice of Q, even for d=1. Absorb it. On the complement of Omega_j, F_j=U+e_j. Bound the remaining weighted integral by a constant times the Hardy-Littlewood maximal of |U|^q+sum_j |e_j|^q at x (radial decaying integrable weights are bounded by this maximal). Thus the Peetre sup for every split is at most
    G_0(x)=C [M_HL(|U|^q+sum_j |e_j|^q)(x)]^(1/q).
Its Lp norm is <=C since p/q>1, ||U||p<=C, and the errors are exponentially small even after summing q powers. For a good level of this split, Lambda_j t<=C_4 sqrt L/Q. Hence for y,z within any fixed O(t) of the test center, |F_j(y)|<=C G_0(z). Let
    G'=C (G(U)+G_0+(sum_j G(e_j)^q)^(1/q)).
The Hardy grand maximal characterization and the exponential errors imply ||G'||p<=C. The equality U_t=U-F_j+e_j now gives (6.1) by testing, using gamma+d=d/p. The positive estimate on F_j is valid despite the absence of an Hp bound on it. This mask absorption is essential: a bound on the broad groups by their original coefficients would retain an exponential loss.

## 7. Hardy coarse moment count across the good levels

Here are details of the geometric compression, including the long-gap issue. At each dyadic t form a graph on the active atoms, joining two if their centers have distance <=t/16. As t increases, vertices are activated monotonically and components merge monotonically. Distinct nonempty component sets form a laminar merge forest with at most 2n-1 nodes (one leaf per atom, each genuine merge consumes at least two children; if a new vertex joins immediately include it as a new leaf). Repeated coincident centers cause no problem. Each component set occurs on a single interval of dyadic levels. Within that interval call the component geometrically good if its diameter is <=t/4 and its distance to all other active centers is >C_5 t, for a sufficiently large fixed C_5. The diameter condition becomes easier as t grows; external active centers only increase, so the second condition becomes harder. The geometric-good levels of a component are therefore one interval, possibly empty. Intersecting with the good temporal levels (complement of at most B intervals of dyadic levels) splits this into at most B+1 intervals. Consequently the total number of nonempty good component intervals is at most (2n-1)(B+1).

Consider tests with one fixed support radius, and t-cubes intersecting the possible support of the corresponding active output. At good temporal levels every narrow support radius is <t/100, so only cubes within a fixed O(t) of an active center matter. Assign each such cube to a nearby active center. There are only O(n) cubes over all scales assigned to a geometrically bad component. We give the charging argument to avoid an artificial logarithm in n or in the diameter. For any assigned center a in a bad component, either some other center in its component is at distance >t/8 from a, in which case along a connecting path of steps <=t/16 one finds a pair with a as endpoint and distance in (t/8,3t/16], or the component diameter is small and another component has a center within C t of a. In the latter case the pair distance is >t/16, since otherwise the components join. More explicitly if the component fails the diameter condition then for every a some vertex lies farther than t/8; otherwise external proximity and diameter <=t/4 give the second pair. Thus in all cases there is a pair at distance comparable to t, one endpoint within O(t) of the charged cube.

Use the 3^d adjacent nested dyadic grids with coordinate shifts (-1)^k theta at side 2^k, theta in {0,1/3,2/3}^d. They are nested since 3theta is integral. At a fixed sufficiently larger dyadic side C_6 t, the two endpoints lie together in a cube of one grid (in each coordinate avoid the at most one shifted boundary between points whose coordinate separation is less than a third of that side). Their smallest common ancestor in that grid is a branching cube of side comparable to t and within O(t) of the charged cube. For the fixed finite set of all distinct centers, each grid has at most n-1 branching cubes, by the finite forest count, even if its extreme-scale grid has several disconnected trees. Each branching cube receives at most a fixed number of charges (side comparability allows finitely many dyadic t and nearby cubes). This proves the claimed O(n) bound. On these bad cubes apply (6.1), with witness cube, and (4.1).

For each remaining cube its assigned geometrically good component is the only possible contributing component if C_5 is chosen large relative to the test support radius. It has O(1) assigned cubes, since its diameter is <=t/4. Fix a good component interval I, first scale t_0, component C, and one center a_C in it. The fixed compact sum U_C of its atoms is supported in B(a_C,t_0/3). All other active compact supports stay far from a_C at every scale t in I. Fix integer J with J+1>gamma as above, and define the full moments
    M_{C,alpha}=integral U_C(y)(y-a_C)^alpha dy,   |alpha|<=J.
At t in I, these moments can be tested *exactly* by a fixed cutoff equal to 1 on B(0,1/3) and supported on B(0,1), times the corresponding scaled monomial. Therefore
    h_{C,t,alpha}=t^(gamma-|alpha|) M_{C,alpha}
has absolute value <=C t^(d/p) inf_{B(a_C,t)} G', by (6.1). Good component witness balls have bounded overlap at each fixed t, even counting the fixed finite number of alpha. Apply the first half of (4.1) to the entire moment family. For any fixed component interval and alpha the moment sequence is geometric in dyadic t, with nonzero exponent of magnitude >=delta. Keep at most ceil(1/delta) terms from the larger-amplitude end of the interval. If the sequence increases towards an infinite endpoint, it must be zero by the weak bound. Partition the rest of each interval into consecutive blocks of that size starting from the larger end: their amplitudes are bounded by corresponding retained entries times 2^(-k) for block number k. The total retained count is <=C n(B+1)/delta. Summing the geometric copies and using the second half of (4.1) shows
    (sum_{I,t,alpha} |h_{C,t,alpha}|^tau)^(1/tau)
                        <= C [n(B+1)/delta]^beta.                      (7.1)
This counts a long good interval once, rather than charging all of its scales.

For the compact test centered in one of the assigned cubes at t in I, Taylor expand in y about a_C through order J. The polynomial terms in its t^gamma-normalized pairing are controlled by sum_{|alpha|<=J}|h_{C,t,alpha}|. For the remainder use the active-test bound at t_0: after rescaling to t_0 and multiplying by a fixed cutoff supported in B(a_C,t_0) and equal to 1 on the support of U_C, the remainder has the required fixed C^N test norm <=C(t_0/t)^(J+1). For derivatives of order <=J this is Taylor's theorem on the fixed rescaled ball; higher derivatives gain at least J+1 powers by the chain rule. No other active component at t_0 intersects this cutoff. Thus its normalized pairing at scale t is bounded by
    C b_I (t_0/t)^(J+1-gamma),
    b_I=t_0^(d/p) inf_{B(a_C,t_0)}G'.
The b_I are a subfamily of witnesses with bounded overlap at each scale, with at most C n(B+1) entries. By (4.1) their Ltau sequence norm is <=C [n(B+1)]^beta. Summing the geometric remainder over t in I costs only a fixed factor because J+1>gamma. Together with (7.1) and the bad-geometry cube count, this bounds the normalized active compact-test output over all good temporal levels and cubes by C[n(B+1)/delta]^beta.

Finally apply this estimate to the actual uniformly Schwartz psi_L: decompose it by a fixed smooth unit-scale partition of unity into translated compact tests on fixed balls. Their fixed C^N seminorms are bounded by C_K(1+|m|)^(-K) for every fixed K, uniformly in L and lattice translate m. Moving the test center by t m does not change its Ltau integral over x. Sum with these rapid weights (tau-power triangle for tau<1), so the same bound holds for psi_L on the active sums at all good levels. Combining with the bad temporal levels, the exponentially small inactive filter cost, (3.1), and E completes (H).

## 8. Scope, certificate, and remaining problem

This argument gives a polynomial bound for the full nonresonant separated-width lattice dictionary without a bound on B or on scale ratios; it is not restricted to separated spatial groups or a fixed number of scales. The central new ingredients are the compact annular test with exponential broad-atom suppression, and the bandlimited recovery of the broad tail outside the union of tiny narrow supports. The latter allows exact moment compression of the active clusters even though the full-width raw group stability constant grows exponentially with B. No unsupported positive convolution on Lp for p<1 was used.

The Lean 4.36.0-rc2 file [PolynomialMixed12.lean](../sims/PolynomialMixed12.lean) checks seven discrete arithmetic facts used in the budget: dyadic geometric summation, merge-node count via binary refinement, temporal window and interval counts, a mask-volume exponent bound, transition budget, and retained endpoint count. All pass with --error=hasSorry and only the standard reported axioms propext and Quot.sound (or no axioms). This is supporting combinatorial arithmetic, not a formalization of the harmonic-analysis proof.

The sharp conjectural n^(s/d) estimate at fixed kappa remains open. The polynomial losses L^d and B log(2Q) come from using a worst-case coefficient exponent to choose one global compact filter and charging every transition cell, respectively. A path toward sharpness is to replace both with a local compensated phase-space budget controlled by the actual width-overlap tree, not the global number of scales. In particular the proof does not contradict the existing fine-scale density obstruction to unconditioned width-group stability. External priority and independent mathematical review remain to be established; no change to the original-question solution count.
