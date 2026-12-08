# A polynomial Bernstein upper bound at every nonresonant integer-kernel parameter

Agent 46, 8 December 2026. New analytic companion to Nielsen, Problem 5.3.1(b), not an additional original-problem count. Independent review requested.

## 1. Theorem and exact scope

Let d>=2, N>=2 be an integer, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. Assume

    beta is not in {2N,2N+1,2N+2,...}.                          (1)

Fix a Schwartz annular cutoff phi as in Nielsen's (2.1), and write phi_t=t^(-d)phi(./t), t dyadic. For arbitrary positive widths w_i, centers b_i in R^d, complex coefficients c_i, and n>=1, put

    F(x)=sum_(i=1)^n c_i (w_i^2+|x-b_i|^2)^(-N).

Whenever F belongs to L_p,

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,p,s,phi) n^[s(1+2/d)] ||F||_p.       (2)

The constant is completely independent of widths, center distances, coefficients and n. This includes all 2Np>d, also the cancellation-dependent nonresonant 2Np<=d parameters, and all integer beta<2N. It is the entire full-dictionary nonresonant range for each fixed integer N. The source atoms (1+|a x+b|^2)^(-N) with a!=0 are exactly of the displayed form after absorbing |a|^(-2N) into their coefficients and taking w=1/|a|; there is no restriction to positive coefficients or common widths.

At beta=2N+K (K nonnegative integer, beta<d), A18's fixed-width logarithmic obstruction already gives infinite supremum for all n>=K+2. Thus for integer N the existence of *some* polynomial upper bound for all n in the full dictionary is characterized exactly by (1). The sharp power at nonresonance is NOT established. Nielsen's lower exponent s(d+1)/(2d) remains valid. Noninteger N is not covered by this theorem. The bound also holds in dimension one (where the exceptional set is empty for p>1,N>=2), but the main target is (b).

Source: M. Nielsen, arXiv:2612.06542v1, [p.2](https://arxiv.cnoctave.top/pdf/2612.06542#page=2) (Theorem 1.2.2 includes real N>1 and cancellation-dependent parameters), [p.3](https://arxiv.cnoctave.top/pdf/2612.06542#page=3) (dictionary and exact homogeneous norm), [p.11](https://arxiv.cnoctave.top/pdf/2612.06542#page=11) (Problem 5.3.1(b)). A18 [critical proof](critical-tail-counterexample-agent18.md) is a genuinely distinct lower obstruction. Bounded literature searches on 8 Dec 2026 found classical one-variable rational Bernstein inequalities (Pekarskii) and Petrushev's *Multivariate n-term rational and piecewise polynomial approximation*, J. Approx. Theory 121 (2003), 158--197 (anisotropic piecewise-polynomial B-spaces), but no matching isotropic all-width bound (2). Full priority remains open. This proof uses only a classical one-dimensional polynomial Bernstein inequality, elementary complex function theory and elementary geometry. It is not a consequence of a one-variable rational Bernstein theorem or a fixed-n compactness argument.

## 2. Adaptive partition and local inverse estimates

Set rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), rho=min_i rho_i. Each rho_i and rho is positive and 1-Lipschitz. Let a=1/(100 sqrt(d)). Take the maximal dyadic half-open cubes Q of side ell_Q satisfying ell_Q<=a inf_Q rho. They partition R^d: each point has a sufficiently small eligible cube and sufficiently large ancestors fail since inf<=rho(x). For its center x_Q, the failure of the parent (side 2ell_Q) and Lipschitz continuity give

    ell_Q <= a rho(x_Q),   rho(x_Q) < (2/a+2sqrt(d)) ell_Q.      (3)

On 5Q, rho(y) differs from rho(x_Q) by at most (5/2)sqrt(d)ell_Q. Consequently intersecting 5Q have comparable side lengths (use (3) and rho comparable at an intersection), and 5Q have uniformly bounded overlap by disjoint interiors and volume packing. In particular the cover is locally finite. Choose a smooth nonnegative bump eta_Q supported in the interior of 2Q and equal to one on Q; the derivatives of order m are O(ell_Q^(-m)). The normalized partition chi_Q=eta_Q/sum eta_R has the same bounds since at a point in 2Q only boundedly many comparable cubes contribute and the denominator is >=1. Write F_Q=chi_Q F and u_Q=||F||_(Lp(3Q)). Thus

    ||F_Q||_p<=u_Q,     sum_Q u_Q^p<=C_d ||F||_p^p.             (4)

We prove for every fixed integer m>=0

    ||partial^gamma F_Q||_p <= C_m n^|gamma| ell_Q^(-|gamma|) u_Q,
    |gamma|<=m.                                               (5)

There is no loss depending on coefficient cancellation. Let q_i(x)=w_i^2+|x-b_i|^2 and Qden(x)=prod q_i(x)^N. Then F=P/Qden with P=sum_i c_i prod_(h!=i)q_h^N a polynomial of total degree D<=2N(n-1). On complex vectors z with |z_j|<=8, set W(z)=Qden(x_Q)/Qden(x_Q+ell_Q z), using the polynomial complexification (sum of coordinate squares, not Hermitian squares). By (3), ell_Q |z|<=.08 rho(x_Q). Each q_i changes by at most (2*.08+.08^2)q_i(x_Q)<q_i(x_Q)/4. W is holomorphic throughout a slightly larger closed polydisk and |W|<=C_0^n; on real [-3/2,3/2]^d also |W|^(-1)<=C_0^n. Here C_0 depends only on N. The total-degree Taylor truncation T_L of W at zero, with L=ceil(K n), satisfies

    ||W-T_L||_(C^m([-3/2,3/2]^d)) <= C_m C_0^(-2n)             (6)

for a sufficiently large constant K=K(d,N,m). Indeed Cauchy bounds the coefficient of z^alpha by C_0^n 8^(-|alpha|); on |z_j|<=3 the tail is at most C_d C_0^n sum_(j>L)(j+1)^(d-1)(3/8)^j <= C_d' C_0^n 2^(-L) (enlarge the fixed constant), and Cauchy on a fixed smaller polydisk bounds every required derivative. Choose K to dominate 3 log_2 C_0. The polynomial A(z)=P(x_Q+ell_Q z)/Qden(x_Q) has degree D and ||A||_(Lp([-3/2,3/2]^d))<=C_0^n ||F(x_Q+ell_Q .)||_Lp there. The polynomial R=A T_L has degree O(n) and Lp norm at most a fixed multiple of this latter F norm (use (6)).

Use the classical polynomial interior Bernstein inequality: for p>1 and concentric compact intervals J strictly inside I, ||P'||_(Lp(J))<=C(p,I,J) deg(P)||P||_(Lp(I)). This follows from ||sqrt(1-t^2) P'||_(Lp[-1,1])<=C_p deg(P)||P||_Lp, e.g. Bondarenko--Tikhonov, *Bernstein inequalities with nondoubling weights*, JEMS 19 (2017), p.68, (1.2), arXiv:1308.5818. Applying it on coordinate fibers with Fubini, using m nested cubes between [-1,1]^d and [-3/2,3/2]^d, proves ||partial^gamma R||_(Lp([-1,1]^d))<=C_m n^|gamma| ||R||_(Lp([-3/2,3/2]^d)). Apply the same estimate to A and the product rule to A(W-T_L); (6) absorbs C_0^n. Therefore the exact F(x_Q+ell_Q .)=R+A(W-T_L) obeys the same interior derivative bound with the larger-cube F norm. Scaling back, applying the partition derivative bound, and using support in 2Q prove (5). This polynomial approximation of the *reciprocal* denominator is needed to work at length rho rather than rho/n. It does not approximate F by truncating its potentially huge original coefficients.

## 3. From local derivative control to Besov

We show

    ||F||_(dot B^s_(tau,tau)) <= C n^s (sum_Q u_Q^tau)^(1/tau). (7)

Choose integer m>s in (5). For tau>=1, group F_Q by dyadic side ell, write F_ell=sum_(ell_Q=ell)F_Q, U_ell=(sum_(ell_Q=ell)u_Q^tau)^(1/tau). Bounded overlap and support volume O(ell^d), with tau<p, imply

    ||F_ell||_tau <= C ell^s U_ell,
    sum_|gamma|=m ||partial^gamma F_ell||_tau <= C n^m ell^(s-m) U_ell.

Young's inequality gives the first block estimate. All moments of phi vanish, so Taylor's integral remainder and Minkowski in L_tau give the second, namely

    t^(-s)||phi_t*F_ell||_tau <= C (t/ell)^(-s) min(1,(nt/ell)^m) U_ell.

The dyadic ratio kernel (2^j)^(-s) min(1,(n2^j)^m) has l^1 norm O(n^s) by splitting at 2^j≈1/n and summing two geometric series. Triangle inequality at each t followed by the l^1*l^tau discrete Young inequality yields (7).

For 0<tau<1 use tau-power subadditivity over Q. Rescale v(z)=F_Q(x_Q+ell_Q z) to support in [-1,1]^d, with ||v||_p<=ell_Q^(-d/p)u_Q and order-m derivative sum <=C n^m ell_Q^(-d/p)u_Q. For dyadic 0<t<=1, on a fixed enlarged ball use Holder Lp->Ltau on that ball and the ordinary Lp Young and Taylor remainder bounds. Outside it, Schwartz decay and compact support give |phi_t*v(y)|<=C_M t^(M-d)(1+|y|)^(-M)||v||_1. Choose M>d+m and M tau>d; ||v||_1<=C||v||_p. Combining these estimates gives

    ||phi_t*v||_tau <= C min(1,(nt)^m) ell_Q^(-d/p) u_Q.

For t>=1 compact support gives the bound ||phi_t*v||_tau<=C t^(-d+d/tau)||v||_1. After multiplication by t^(-s) its exponent is -d+d/p<0, so coarse dyadic scales sum. The fine-scale tau-power sum is O(n^(s tau)) by splitting at t≈1/n as above. Critical homogeneous scaling (ell_Q dyadic) multiplies the Besov norm of v by ell_Q^(d/tau-s)=ell_Q^(d/p). Thus ||F_Q||_B<=C n^s u_Q, and tau-power subadditivity yields (7). No invalid quasi-Banach convolution inequality is used. These arguments first apply to finite subfamilies. The nonnegative partition ensures partial sums converge to F in Lp by dominated convergence; phi_t in L_(p') then yields pointwise convergence of each convolution, and Fatou proves the countable-family inequality. In the case tau>=1 we may likewise apply the displayed estimates to finite subfamilies before the limit.

## 4. A uniform annular gap estimate; exact missing Laurent exponents

Fix a center b_* and put L_i=(w_i^2+|b_i-b_*|^2)^(1/2). On any unit direction theta, the complexified one-variable quadratic q_i(b_*+z theta) equals

    z^2-2 (theta dot (b_i-b_*)) z+L_i^2.

Its two conjugate nonreal roots have modulus L_i: the discriminant is negative since w_i>0. Suppose on a dyadic interval k_-<=k<=k_+ (possibly k_+=infinity), R=2^k, a fixed near set I satisfies L_i<=R/16 for i in I, and L_i>=16R for every i outside I. On |z|=R and also on the real segment R<=z<=2R, each near quadratic has absolute value between fixed positive multiples of R^2, and each far quadratic between fixed positive multiples of L_i^2 (factor the roots and use the triangle inequalities). Hence the common denominator is between C^(-n) and C^n times R^(2N|I|)prod_(i outside I)L_i^(2N), uniformly in theta.

A polynomial P0 of degree <=D in one complex variable satisfies

    sup_(|z|=1)|P0(z)| <= C_p^(D+1) (integral_1^2 |P0(t)|^p dt)^(1/p).     (8)

Here is an elementary proof with exponential rather than superexponential loss. For D>=1 choose D+1 nodes t_j in the intervals [1+j/(D+1),1+(j+1/2)/(D+1)], j=0,...,D, where |P0(t_j)|<= (2(D+1))^(1/p)||P0||_(Lp[1,2]) (averaging). Distances are >=|j-h|/(2(D+1)); the Lagrange numerators on the unit circle are bounded by 3^D. The sum of reciprocal factorial products is 2^D/D!, and (D+1)^D/D! <=(2e)^D. This proves (8) after absorbing the prefactor; D=0 is immediate.

Apply (8) to P(b_*+Rz theta), divide by the denominator on the circle, and use the denominator bound on the real segment. Integrating over theta and using polar coordinates gives

    || sup_(|z|=R)|F(b_*+z theta)| ||_(Lp(S^(d-1))) <= A^n R^(-beta) ||F||_p,  (9)

where A>=1 depends only on N,p,d. In the pole-free annulus max_(i in I)L_i<|z|<min_(i outside I)L_i (take min empty=infinity), the rational function F(b_*+z theta) has a Laurent series sum_(l in Z) a_l(theta) z^l. Crucially its support is contained in

    {l>=0} union {l<=-2N}.                                     (10)

Indeed every far summand is holomorphic at zero and contributes only nonnegative exponents. Every near summand is z^(-2N) times a function holomorphic in 1/z near zero, since its quadratic is monic; its exponents are <=-2N. This is an exact support statement for the sum, not a numerator degree approximation; cancellation can delete but never add exponents. In particular beta can be an integer below 2N without creating a critical exponent. Under (1), the allowed exponents satisfy |l+beta|>=delta for a positive constant delta=min(beta,dist(beta,2N+Z_(>=0))). The Laurent coefficient formula on (9) yields, at every R in the gap,

    ||a_l||_(Lp(S^(d-1))) R^(l+beta) <= A^n ||F||_p.           (11)

Use R_-=2^k_- for l+beta<0 and R_+=2^k_+ for l+beta>0. If k_+=infinity, all latter coefficients vanish in Lp on the sphere by sending R to infinity in (11). When k>=k_-+3 and, if finite, k<=k_+-3, every r in [R/2,4R] has r/R_->=2 and (if finite) R_+/r>=2. By Minkowski and the geometric series of integer exponents,

    r^beta ||F(b_*+r theta)||_(Lp(S^(d-1)))
      <= C_delta A^n [2^(-delta(k-k_-)) + 2^(-delta(k_+-k))] ||F||_p,    (12)

omitting the second term for an infinite endpoint. To justify the infinite Laurent sum, use its pointwise convergence on the annulus and Fatou after bounding the sum of Lp norms by the convergent geometric series. Integration of the pth power of (12) in dr/r over [R/2,4R] (since p beta=d) yields the same bound, up to a fixed factor, for ||F||_(Lp({R/2<=|x-b_*|<=4R})). Every annular mass also trivially is <=||F||_p. Thus, although a gap may span arbitrarily many dyadic scales, only O(n) layers near its two endpoints are needed before uniform exponential-in-layer-distance decay. The factor A^n in (11) causes O(n) exceptional layers, not an exponential-in-n final constant.

## 5. A merge tree with only linearly many component lifetimes

At each real t>0 use the graph on active labels i with w_i<=t, connecting two labels when |b_i-b_j|<=t. Its distinct nonempty connected component sets C form a laminar family of at most 2n-1 sets: add missing singletons, root at the full set; each nonsingleton has at least two maximal proper children, so at most n-1 internal vertices. Write B_C>0 for birth, E_C>B_C for death, with E_C=infinity for the full set. Each C occurs for t in [B_C,E_C); these intervals follow from monotonicity and the finite event set of widths and pair distances, with simultaneous events included at their exact threshold. At birth, all widths in C are <=B_C and a spanning tree connects its centers by edges of length <=B_C. Thus its diameter is <=(|C|-1)B_C, and its spanning tree total length is <=(|C|-1)B_C. For h outside C and i in C,

    max(w_h,|b_h-b_i|)>=E_C,                                  (13)

if the death is finite: otherwise at t=max(B_C,w_h,|b_h-b_i|)<E_C the outside vertex would already be connected. For the root there are no outside labels.

Assign each adaptive cube Q to the least minimizing label i at x_Q, and dyadic R=2^k with R<=rho(x_Q)<2R. At graph threshold 2R let C be the component containing i. This is defined since w_i<2R, and B_C<=2R<E_C. All cube centers so assigned to (C,k) are within 2R of some b_i in C, and side lengths are comparable to R by (3). A depth-first tour of the birth spanning tree, of length <=2(|C|-1)B_C, covers all C-centers by <=1+ceil(2(|C|-1)B_C/R) balls of radius R (sample the tour at arclength steps R; the constant-center case needs one ball). By volume packing of the disjoint cubes, there are at most

    C_d (1+|C| B_C/R)                                        (14)

cubes assigned to (C,k). In particular this is uniform in n if R>=16 n B_C.

Call scales good for C if 16n B_C<=R<=E_C/16 (ignore upper bound when E_C=infinity). They form one contiguous dyadic interval, possibly empty or infinite; all are within the component's lifetime at threshold 2R. Fix representative b_* in C. For i in C, L_i<=n B_C<=R/16 (indeed sqrt(1+(|C|-1)^2)<=n); for h outside C, L_h>=E_C>=16R by (13). Thus (12) applies. For each good cube Q, 3Q is contained in the shell R/2<=|x-b_*|<=4R: the minimizing center has w_i<=B_C<=R/16, hence |x_Q-b_i|>=sqrt(R^2-(R/16)^2), |x_Q-b_i|<2R; shift to b_* by <=R/16, then to y in 3Q by <.03R from (3). This proves the claimed inclusion with room to spare.

For non-good scales in a lifetime, either B_C/2<=R<16n B_C or E_C/16<R<E_C/2 (the latter only if finite). By (14) their total cube count is O_d(|C|+log(n+1)): in the first range the constant 1 sums over O(log(n+1)) levels and B_C/R sums geometrically from <=2; in the second there are boundedly many levels and B_C/R<=2. Summing over the <=2n-1 laminar sets gives O_d(n^2) cubes, since sum_C |C|<=n(2n-1). This counting is independent of all numerical distance and width ratios.

## 6. Global summation and conclusion

Put H=ceil(K_1 n)+3, where K_1 depends on delta,tau and A, chosen sufficiently large below. Declare central all non-good cubes and good cubes with k within H levels of either finite endpoint of the good interval. By (14), good groups contain only O_d(1) cubes. There are <=2n-1 component sets and O(H) such layers per set, so central cubes number M<=C n^2. Holder for tau<p, and (4), give

    sum_central u_Q^tau <= M^(1-tau/p)(sum_Q u_Q^p)^(tau/p)
                       <= C n^[2(1-tau/p)] ||F||_p^tau.       (15)

All remaining cubes are in good intervals at distance at least H from their endpoints. Their u_Q is bounded by the annular mass in (12). Using (14) and geometric summation over k, including the root's infinite upper interval,

    sum_remaining u_Q^tau <= C n A^(n tau) 2^(-delta tau H) ||F||_p^tau.

Choose K_1 so that A^tau 2^(-delta tau K_1)<1/4; this expression is O(||F||_p^tau). In particular (15) and this estimate prove

    (sum_Q u_Q^tau)^(1/tau) <= C n^[2(1/tau-1/p)] ||F||_p = C n^(2s/d)||F||_p.

Combine (7). This establishes (2) for every n, with constants only of the stated parameters. No finite computation substitutes for any analytic inequality. The proof works with arbitrary complex coefficients and coincident centers/widths (duplicate atoms may also be combined). The precise mathematical frontier is to sharpen the exponent and handle real noninteger N; it is not necessary to revisit fixed-n common-width compactness or the co-centered separated-width theorem.

## 7. Lean evidence and limitations

[IntegerRationalCore.lean](../sims/IntegerRationalCore.lean) checks the finite common-denominator identity over rationals and finite exponent-list product/power bounds, the exterior/interior support rules, the missing interval of Laurent exponents, and absence of an intermediate exponent. Seven named declarations, Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound; no sorryAx. The exponent lists represent finite algebraic truncations, not a formalized analytic Laurent-series convergence or norm theorem. The polynomial Bernstein inequality, analytic Cauchy estimates, geometry, and Besov argument are proved above in ordinary mathematics. No full formal verification claimed.
