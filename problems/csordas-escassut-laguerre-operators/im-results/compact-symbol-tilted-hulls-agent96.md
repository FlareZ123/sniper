# Uniform compact-symbol residue confinement and defective tilted hulls

Agent 96, 2026-12-12. **New author-level partial theorem**, independent review pending. This extends the fixed-symbol compact-dilation theorem of A50 and the compact-dilation narrow-core theorem of A96 to genuinely varying compact sets of symbols. It resolves the two-sided bounded-local-density positive-curvature case of A50's defective tilted-hull question, including polynomial hulls where limiting outputs can vanish.

## 1. Statements

LP, S(A), LP*, the nonreal count, and the zero-Gaussian differential calculus have the same meanings as in the dossier. All compactness below is local uniform convergence of entire functions, and all symbols in the compact sets are nonzero.

**A. Compact-symbol uniform residue confinement.** Let K be a compact set of real zero-Gaussian LP symbols. Either assume every H in K has infinitely many zeros and g in LP, or assume m(H)>=m0>3 epsilon^2 for all H in K and g in S(epsilon). In either case let g not be a real exponential times a polynomial, and let E be a compact family of real monic polynomials of fixed degree. Every H(D)(p g), H in K, p in E, is nonzero, and all its nonreal and multiple real zeros lie in a single compact disk, with uniformly bounded joint defect count (multiplicities counted). The first case needs no curvature bound. There is no assumption of uniform local zero density, zero separation, bounded real canonical exponent, or bounded multiplicity for the symbol family.

**B. Exponential-polynomial hulls.** Let h=e^(bz)p(z), b real, p a real polynomial of degree d. On any compact set K of nonzero real zero-Gaussian LP symbols, all nonzero H(D)h have their nonreal and multiple real zeros in a common compact disk, even near symbols annihilating h. If d>=2, the closed set Z={H in K:H(D)h=0} has a relative neighborhood in K on which every nonzero output has only simple real zeros. This neighborhood assertion, not a continuity assertion at the zero output, handles degree-drop and complete annihilation simultaneously.

**C. Defective tilted thin-defect hull detection.** Let P be a zero-Gaussian LP symbol with P(0)!=0, positive m(P), and uniformly bounded zero counts (multiplicities included) in real unit intervals. Suppose f in S(A) has a real translated/tilted hull
```
h_n(z)=exp(-b_n z) f(x_n+z)/f(x_n) -> h(z),
x_n,b_n real, f(x_n)!=0,
```
where h in S(A) is outside LP and its asymptotic nonreal zero height is zero (finite nonreal zeros allowed). Then f fails the strict Laguerre antecedent for some positive mu. More precisely some P(mu D)f is identically zero or has a multiple real zero. The tilts b_n may be arbitrarily unbounded, and the symbol may have infinitely many zeros on both sides. No high root multiplicity or one-sided-symbol assumption is needed.

This covers every defective LP* tilted hull in the stated symbol class and even hulls with infinitely many nonreal zeros tending to the real axis. The ordinary defective LP* hull theorem of A50 permits arbitrary admissible infinite-zero symbols (m=0 included), while A50's unbounded-tilt result used one-sided symbols or multiplicity resonance. The new result is complementary, not a claim of full OP 3.3 classification.

## 2. Compactness gives uniform anchored tail control

For H in K let lambda range over its indexed real zeros, including origins. Since the Gaussian coefficient is zero,
```
S_H = -Im L_H(i) = sum_lambda (1+lambda^2)^(-1),
L_H=H'/H.
```
All H(i) are nonzero. Compactness bounds |L_H(i)| and S_H, and bounds |H(i)| above and away from zero. In fact the reciprocal-square tails vanish uniformly:
```
sup_(H in K) sum_(|lambda|>R) (1+lambda^2)^(-1) -> 0.
```
Otherwise choose R_j->infinity and H_j in K with tails at least eta>0. Pass to H_j->H in K. Derivative convergence gives S_(H_j)->S_H. For every fixed R whose two boundary points are not roots of H, local Rouché and convergence of the indexed finite head give convergence of its finite-head mass. Thus the tail beyond this fixed R converges to the tail for H. Choose R large with the latter <eta/2, contrary to the assumed R_j-tail lower bound for sufficiently late j. This argument specifically uses the absence of a Gaussian coefficient in every limit: a Gaussian can otherwise hide escaped reciprocal-square mass.

Consequently, uniformly in H for each fixed C,
```
N_H([-CX,CX])=o(X^2),
sum_(|lambda|<=CX) |i-lambda|^(-1)=o(X).
```
For the count, first split off a fixed R-head with uniformly bounded count, and bound the count of the remainder by (1+C^2 X^2) times the uniformly small tail mass. For the reciprocal sum apply Cauchy-Schwarz to the count and bounded mass.

The anchored canonical identities are
```
L_H(t)-L_H(i)=sum_lambda [1/(t-lambda)-1/(i-lambda)],
H(i+w)/H(i)=exp(L_H(i)w) prod_lambda E_1(w/(lambda-i)).
```
The second proves uniform minimal quadratic type: for every eta>0, |H(z)|<=C_eta exp(eta |z|^2) with the same C_eta for K. Split a fixed large root head, using |E_1(v)|<=exp(2|v|) and its uniform bounded count; for its uniformly small tail use exp(|v|^2/2). Absorb the resulting uniformly bounded linear growth in arbitrarily small extra quadratic type. Thus the mixed-series Cauchy calculus applies uniformly over K and any input family with a common finite quadratic-type bound.

Here is the anchored near-background estimate that substitutes for the fixed-symbol canonical-exponent estimate in A46/A50. Let t=u+iv with |u|<=C X, 1<=v<=V, and I=[u-R,u+R] with X<=R<=2X and endpoints not symbol roots. Then
```
L_H(t)-sum_(lambda in I)1/(t-lambda)=o(X)
```
uniformly. To see it, split at |lambda|<=C'X with C' sufficiently large relative to C,V. For these near roots, subtracting the I-sum leaves the anchored terms -1/(i-lambda), whose total absolute magnitude is o(X), plus the terms 1/(t-lambda) for lambda outside I, whose total is bounded by N_H([-C'X,C'X])/X=o(X). For farther roots, the absolute combined anchored difference is O(X/|lambda|^2), summing to o(X) by uniform tail control. The anchor L_H(i) is uniformly bounded. This avoids any assumption about the canonical linear exponent at 0, which need not remain bounded when a root approaches 0.

## 3. Proof of A: the uniform changes in the slope/residue method

We use the exact real-core A50 proof [full LP* residue detection](full-lpstar-residue-detection-agent50.md), blob f0c53ca1a5bad70fc0b559d00e800e8ed08560ab (A15 mathematical ACCEPT), and the narrow-core A96 [thin-defect localization](thin-defect-detection-agent96.md), blob 7e9c639ded723065dcfc51ebe91a65ad570f7263. For the narrow case the underlying good-factor invariance and far backward transport are A82 blob 39f1009114e5339ac576123ed208997d7ac34b9c and A46 Part II blob 0a2ec1fed5c3ecf5c2d2d6bf9dd7fc2da8671830; nonzero good outputs are simple and adjacent multipliers coprime by A14 blob e5377511b36dda3059e799882ae68f9bbb97ae4d (independently reviewed by A96). We give all extra uniformity arguments, rather than assuming pointwise confinement over a compact family automatically becomes uniform.

Use the same canonical exponential-polynomial approximants g_N=exp(b_N z)r_N(z) of g (including the multiscale Gaussian approximations of A46). Their properties, uniform in N, are bounded total reciprocal-square mass of nonzero roots, n_N(CX)=o(X^2) for the count in |z|<=CX, deg r_N=n_N->infinity, b_N=o(sqrt(n_N)), and common finite quadratic-type bounds. All approximant roots lie in the good strip (real for the first case). These properties concern the fixed g and do not depend on H. For j fixed, z^j g_N has the same properties.

The decisive slope assertion is, uniformly over H in K and sufficiently late N, for each fixed K0,
```
|L_Q(i)+x|>K0 for all sufficiently large |x|,
Q(t)=(z^j g_N)(x+D_t) H(t).
```
The dual Q is nonzero real LP, zero Gaussian, with infinitely many roots. In the first case finite real factors preserve infinitely many roots by Rolle; in the second case the strict good strip margin gives curvature at least m0. Split the input roots into near |r|<=16X and far |r|>16X, X=|x|. Near total degree d_X=o(X^2). The far normalized factor reversal estimates of A50 §4.2 (real) and A46 Part II §5 (good conjugate pairs) have the following common form. If a far factor has real parameter a=x-Re r with |a|>=14X, and its output log derivative at t with Im t>=1 is within K of -x, then the preceding log derivative at a shifted t' is within
```
K + C(K+2)/a^2
```
of -x, with |t'-t|<=C(X+K+2)/a^2 and 0<=Im(t'-t)<=C(K+2)/a^2. The constants for the good pair depend only on the fixed strict strip margin, not on H. Real factors use the A50 anti-Pick proof without curvature. The bounded far reciprocal-square mass ensures the successive K remain bounded, total real displacement O(X), imaginary height between 1 and a fixed V. Canonical normalizing translations, removed to use these factors, have total O(X) by the same input near-count/reciprocal-square and far combined correction estimates as in the cited proofs.

If slope exclusion failed, reverse all far factors and absorb these real translations. One obtains a near-only dual U from H by d_X good factors, at t=u+iv with |u|=O(X), 1<=v<=V and |L_U(t)+x| bounded. In particular -Im L_U(t) is bounded. The spectral-shift formula for the near good factors has bounded phase density of absolute value <=d_X and distributional derivative the difference of real root counting measures. For real factors this is A50 §4.1 (anti-Pick log ratio); for conjugate good pairs it is A46 §4. Integration by parts over I=[u-R,u+R] with R between X and 2X avoiding both root sets gives
```
L_U(t)=L_H(t)-sum_(lambda in H intersect I)1/(t-lambda)
                +sum_(nu in U intersect I)1/(t-nu)+O(d_X/X).
```
The root count in I for U is at most that for H plus 2d_X, hence o(X^2) uniformly. Cauchy-Schwarz and v>=1 bound its local reciprocal sum by sqrt(N_U(I)*[-Im L_U(t)]/v)=o(X). The anchored near-background estimate of section 2 bounds the first two terms by o(X), uniformly over K. The error O(d_X/X)=o(X). Thus L_U(t)=o(X), contrary to -x+O(1). This proves the claimed uniform slope exclusion.

The remaining key uniform degree condition is also automatic: if ell_(N,H)=ord_(b_N) H, then
```
ell_(N,H) <= (1+b_N^2) S_H = o(n_N)
```
uniformly over K, by the root mass at i and b_N=o(sqrt(n_N)). Therefore
```
F_(j,N,H)=H(D)(z^j g_N)=exp(b_N z) A_(j,N,H)(z),
deg A_(j,N,H)=n_N+j-ell_(N,H)>=1
```
for all late N. The lowest nonzero Taylor term at b_N gives positive adjacent leading-coefficient ratio (n_N+j+1)/(n_N+j+1-ell)>=1. In the real-core case good outputs are simple real by Cardon-de Gaston (infinite-zero symbol); the finite dual multiplicity argument of A50 §3 gives adjacent coprimality because ell=o(n_N). The entire adjacent coprimality is A50 §3, using the dual after Gaussian removal. In the narrow case simplicity and adjacent coprimality are A14 §§2-4 for the fixed strict margin. These statements apply to every H individually; no uniform separation of simple zeros is asserted or used. The exact S(A) kernel theorem of A96 excludes zero entire outputs H(D)(p g) and H(D)(z^j g) because their inputs are not exponential-polynomial. Mixed-series convergence is uniform on compact z sets in H,p by section 2, including derivatives.

For clarity, the residue argument now has genuinely uniform constants. Let k be the degree of p; k=0,1 are good. At any real root x of F_(k-1,N,H), adjacent coprimality gives F_(k,N,H)(x)!=0. The degree-k Jensen polynomial of exp(xt)g_N(x+D_t)H(t), normalized by its nonzero constant F_k(x), is real-rooted with linear coefficient zero. Its real reciprocal roots u_l satisfy
```
sum u_l=0, S=sum u_l^2=-k(k-1)F_(k-2)(x)/F_k(x),
|F_j(x)/F_k(x)|<=S^((k-j)/2), j<=k-2.
```
If S>0, the dual for z^(k-2)g_N has L_Q(0)=-x and -L_Q'(0)=-F_k(x)/F_(k-2)(x)>0. Its real-zero canonical expansion gives |L_Q(i)-L_Q(0)|<=-L_Q'(0). Uniform slope exclusion forces -L_Q'(0)->infinity at far denominator roots, so S->0 uniformly. The zero case S=0 is harmless. Bounded coefficients of p in E therefore give F_p(x)/F_k(x)>=1/2 for all sufficiently distant denominator roots, uniformly in H,p,N.

Every real adjacent pencil F_k-cF_(k-1) is good (multiply the good core by z-c), and the leading ratio is positive. Its quotient is Pick, with simple real poles and strictly positive weights in the convention weight/(x_s-z). The general quotient has real partial fractions
```
F_p/F_(k-1)=alpha z+beta+sum_s nu_s/(x_s-z), alpha>=1,
nu_s=-F_p(x_s)/F_(k-1)'(x_s).
```
The far Jensen ratio margin makes all far weights positive. All negative weights are central. For every H_0 in K choose a disk beyond the far margin with boundary avoiding the zeros of the nonzero simple-real denominator F_(k-1,H_0). The finitely many zeros therein have small symmetric neighborhoods with derivative bounded away from zero. Uniform mixed-series convergence and continuity in H give the same root counts and derivative lower bounds near H_0 for all sufficiently late N by Rouché. Numerator values there are uniformly bounded over E. Thus the central negative mass is bounded by number of these roots times a numerator bound divided by a derivative lower bound. Compactness of K gives finitely many such neighborhoods and common central radius R_c and negative mass bound C.

Outside |z|<=R_c+sqrt(2C)+1, Im(F_p/F_(k-1))/Im z >=1/2 off the real axis, since the nonnegative weights contribute nonnegatively and the negative weights are sufficiently distant; on the real axis away from poles the quotient derivative is at least 1/2. Far poles cannot be numerator roots by the ratio margin. Passage to the entire limits uses Rouché for nonreal roots, quotient derivative convergence for real roots away from denominator zeros, and the ratio margin at nearby finite denominator roots plus entire adjacent coprimality at an entire denominator root. Therefore all nonreal and multiple real zeros lie in one disk. Uniform total multiplicity in this disk follows from compactness of K x E, nonannihilation of all entire outputs, and local Rouché on slightly enlarged disks with boundary avoiding the respective limit roots. This completes A.

## 4. Proof of B: finite first-order factors near all degree drops

Write h=e^(bz)p, degree d. Consider any sequence H_j->H_* in K, and assume each H_j(D)h is nonzero. Let ell=ord_b H_* (possibly 0). On a fixed small disk about b, H_j has exactly ell nearby indexed real roots b+delta_(j,l) with delta_(j,l)->0. Factor
```
H_j(b+w)=A_j(w) prod_(l=1)^ell (w-delta_(j,l)).
```
The A_j converge locally near 0 to A_*(w)=H_*(b+w)/w^ell with A_*(0)!=0: division on a small zero-free boundary and the maximum principle give the convergence, hence derivative convergence there. The polynomial p_j=A_j(D)p has degree d, with nonzero limiting leading coefficient A_*(0) times that of p, and bounded coefficients converging to those of p_*=A_*(D)p. Thus all its roots are in a fixed disk. The final polynomial factor of H_j(D)h is
```
prod_(l=1)^ell (D-delta_(j,l)) p_j.
```
All intermediate polynomials are nonzero because the final one is.

For any real polynomial v, a nonreal root of a nonzero (D-c)v, c real, lies in the union of the old Jensen disks centered at Re r with radius |Im r| over the nonreal pairs of v. Outside those disks the imaginary part of v'/v in the upper half-plane is strictly negative unless the polynomial is constant, by the real-root and conjugate-pair log-derivative terms; inherited roots are included in the union. At a real point outside the projections of these disks, any new root is simple (the real logarithmic derivative is strictly decreasing there), and an inherited multiple root loses one multiplicity. Therefore finitely many such factors, with arbitrary real c, keep all nonreal and multiple real roots in a common bounded box depending only on the initial bounded root set and the number ell of factors: maximal imaginary height cannot increase and the horizontal range of nonreal roots grows by at most that initial height per factor; real multiple roots outside the growing box cannot be newly created. This finite Jensen-disk argument is also used in A50 §7. Here it does not require the degree to stay fixed when some c=0. It proves compact joint confinement along every sequence H_j->H_* even if the limit output is zero. Compactness of K proves the first assertion by contradiction.

If H_* annihilates h then ell>=d+1, by the finite Taylor formula and degree comparison (or A96 exact kernel theorem). In fact whenever ell>=d-1, the first d-1 factors applied to p_j converge coefficientwise to D^(d-1)p_*, a nonzero linear polynomial with a simple real root. By the same uniform finite-factor confinement and Rouché on a small symmetric disk about this limit root, the polynomial after those d-1 factors has only simple real roots for late j: nonreal or multiple roots in the fixed confinement box would converge to a root of the linear limit, impossible by Rouché, and outside the box there are none. Each remaining real factor preserves simple real roots unless it gives zero (on a constant), because a simple old root is not inherited and every new root of L_v=c is simple; the final output is nonzero. Thus near any annihilator limit all nonzero outputs along the sequence are simple real. The annihilator set Z is closed by continuity of H(D)h. If the asserted relative neighborhood of Z did not exist, a sequence with distance to Z tending to zero, nonzero output and a nonreal or multiple real root would have a subsequence converging in K to an element of Z. The preceding argument contradicts it. This proves B without taking a zero-output limit as a real-simple endpoint.

## 5. Symbol hulls and the uniform local transition for C

Use the normalized symbol hulls from the [moving tilted barriers](moving-tilted-hulls-agent96.md):
```
a(t)=Re L_P(t+i),
Q_t(z)=P(t+z)exp(-a(t)z)/|P(t+i)|.
```
Uniform bounded symbol unit counts give a common growth bound exp(C(1+|z|)log(2+|z|)) by the near/far canonical estimate in that proof. Their closure Q is compact, nonzero real LP, every member zero Gaussian and curvature at least m(P)>0; the latter follows from derivative convergence at every real nonzero point. In particular each member has infinitely many zeros. A compact family of their real positive dilations H(z)=Q(mu z), mu in a fixed positive interval, has all these properties with common lower curvature (min mu)^2 m(P).

The given input hull h_n converges with a common finite quadratic-type bound. For completeness, h_n(0)=1 and convergence give zero-free |z|<=delta for late n, bounded L_(h_n)(0), and a bounded inverse-square mass at iY for fixed Y>A by the strip log-derivative identity and derivative convergence at the nonzero h(iY). The comparison |iY-r|<=(1+Y/delta)|r| then bounds the mass at 0. The centered canonical representation (Gaussian coefficient of f unchanged) and |E_1(w)|<=exp(|w|^2/2) prove the common finite-type bound. This is the basic hull growth lemma of A50 [defective hulls](defective-hull-heat-agent50.md), exact blob abfdeb7a4ed08060cdd4aa7cce7e38d2116f3ffe. No sharp heat growth threshold is needed here, since the symbol hulls have uniformly minimal quadratic type.

Exact conjugation gives, for positive mu,
```
P(mu D) f(x_n+z-mu a(mu b_n))
 = f(x_n) exp(b_n(z-mu a(mu b_n))) |P(mu b_n+i)|
       G_n(mu,z),
G_n(mu,z) = Q_(mu b_n)(mu D) h_n(z).
```
For real mu all factored scalars/exponents are real and nonzero. Thus if f satisfied the strict antecedent, every G_n(mu,.) would be nonzero with simple real zeros. The families G_n are continuous in mu, locally uniformly in z, and for every compact positive interval J the mixed-series estimates give
```
sup_(mu in J, |z|<=R)
 |G_n(mu,z) - H_(n,mu)(D) h(z)| ->0,
H_(n,mu)(z)=Q_(mu b_n)(mu z)
```
for each fixed R, also with z derivatives. We do not require a subsequential limit of the entire mu-path: the argument uses compactness of the individual symbols H_(n,mu).

Choose M so M^2 m(P)>3A^2. The good-input simplicity theorem of A14 §§2-3 says that for every Q in the symbol hull closure, Q(M D)h is either zero or has only simple real roots, since the strip of h is strictly narrower than sqrt(m(Q(M .))/3). This uses the strict-margin result, not an unjustified assertion that a real-rooted limit must be simple.

We can also select small positive starting parameters mu_n tending to a fixed a>0 for which H_(n,mu_n)(D)h has a nonreal root in a common small disk. If b_n bounded along a subsequence, choose a small enough so mu_n=a and a b_n remains near 0, where Q_t(0)=P(t)/|P(t+i)| is bounded away from zero by P(0)!=0. Otherwise pass to |b_n|->infinity. The uniform symbol unit count K ensures that within a fixed real interval [a b_n-1,a b_n+1] one can choose t_n at distance at least delta>0 from every symbol root: delete intervals of radius delta around the at most O(K) roots in the slightly enlarged interval and take delta uniformly small. The canonical product ratio at this real zero-free t_n gives
```
|Q_(t_n)(0)| = |P(t_n)|/|P(t_n+i)|
 = prod_lambda (1+(t_n-lambda)^(-2))^(-1/2)
 >= exp(-C_(K,delta)) > 0.
```
Real canonical exponential terms have unchanged modulus under imaginary shift, and the sum of (t_n-lambda)^(-2) is bounded uniformly by the gap and unit-count condition. Set mu_n=t_n/b_n; then mu_n->a and is positive for late n. In both cases the nonzero lower bound on |Q(0)| and uniform small-mu convergence Q(mu D)h->Q(0)h (mixed-series calculus uniform over Q) allow a>0 small enough, with 2a<M, that every such output at mu_n in [a/2,2a] has a nonreal zero in a fixed disk about a chosen nonreal root of h, by Rouché with a uniform boundary lower bound. The same holds for G_n(mu_n,.) for all late n.

Let K now denote the compact family of all Q(mu .), Q in the symbol hull closure, mu in [a/2,M]. If h is not exponential-polynomial, its thin-defect condition allows h=p g with p real monic finite degree and g in S(epsilon), choosing 3 epsilon^2<(a/2)^2 m(P) and extracting all pairs above this height. The core is not exponential-polynomial. Theorem A gives one joint-defect confinement disk for H(D)h for every H in K, and the exact kernel gives no zero outputs. At M all such outputs are real-simple as just shown. No path truncation is needed.

If h is exponential-polynomial, use Theorem B. Let Z be its closed annihilator set in K. If Z is empty, again no truncation. If nonempty, use a metric for compact-open convergence and choose eta>0 so every H with 0<dist(H,Z)<=2 eta has nonzero simple-real output (section 4). The starting symbols H_(n,mu_n) have a nonreal root, hence distance >2 eta. Along the continuous path mu -> H_(n,mu) from mu_n to M, stop at the first parameter tau_n with dist(H_(n,mu),Z)=eta, or at M if there is no such parameter. Before and at the stop, all symbols have distance >=eta. The stopped endpoint symbol has simple-real nonzero output: either by the near-annihilator neighborhood assertion or by the large M good-input theorem. This truncation is essential when a limiting H annihilates h; it never tries to transfer simplicity through an identically zero limit.

In either case there is a compact safe subfamily of K on the entire selected paths, with nonzero outputs and a common joint-defect confinement disk from A or B. Also every limiting endpoint symbol is in that safe subfamily and has simple-real output, by the endpoint conditions (at M or at distance exactly eta in the annihilator neighborhood). Enlarge the disk to include the starting nonreal disk and choose a circle one unit beyond it. If for infinitely many n a nonreal root of G_n(mu,.) lay on this circle at some selected path parameter, extract a subsequential limit of H_(n,mu) in the safe family. By the uniform approximation, the limiting point is a root of its nonzero output H(D)h; outside the joint-defect disk such a root is simple real. A symmetric Rouché disk forces the approximate root to be real, contradiction. Thus for all large n the entire selected path has no nonreal root on the circle. Similarly at the stopped endpoint no nonreal root can be in the closed disk, since every endpoint limiting output is nonzero simple-real. At the starting parameter there is a nonreal root inside.

Under strictness, G_n is never zero and every real root is simple. The finite nonreal count inside the circle is locally constant along the selected continuous parameter path: isolate each enclosed zero and any boundary real zeros in small symmetric disks for simple real roots and off-real disks for nonreal ones; use Rouché and the absence of nonreal boundary crossings. Boundary real roots may cross the circle but remain real. The count cannot change from positive at start to zero at endpoint. This contradiction proves C.

## 6. Status and remaining frontier

Four exact scalar statements in [CompactSymbols96.lean](CompactSymbols96.lean) check the reciprocal-square term bound, finite-list root counting, multiplicity estimate and anchor-subtraction numerator. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0; standard axioms only. These are supporting finite algebra, not a formalization of the entire analytic proof.

A is a uniformity theorem for genuinely compact symbol families, not merely a fixed symbol with bounded dilations. Its key is the convergence of anchored reciprocal-square mass in zero-Gaussian limits. B removes the degree-drop difficulty for compact symbol families by finite first-order factoring, and shows the simple-real neighborhood of annihilators needed for robust approximation by general tilted inputs. C applies to arbitrary two-sided bounded-local-density positive-curvature symbols and defective tilted LP* or thin-defect hulls, complementing the one-sided/multiplicity resonance theorems of A50. General unbounded symbol local density, zero-curvature symbols without the A50 special structures, and defective tilted hulls of positive asymptotic height without good confinement remain open. Independent mathematical review and scoped priority clearance pending; no original count change.
