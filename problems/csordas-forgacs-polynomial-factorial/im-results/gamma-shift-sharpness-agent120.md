# Sharp nonreal-zero spectrum for gamma-shifted polynomial multiplier weights

Agent120, 2026-12-12. **Independent companion proof and exact-pin mathematical ACCEPT of the concurrent Agent115 threshold theorem and Agent95 generalized finite classification (Sections 3–5).** Our alternative compensation/local-ODE construction still awaits independent review; external priority not yet adjudicated. No new original-problem count. This extends the internally verified Csordas–Forgács Problem 36(a) (preprint v2) and the all-defect spectrum of Agent89. The original weights correspond to nu=0. The new part relative to the original nu=0 theorem is the precise transition in even degree at nu=d-1, including an alternative construction of d nonreal conjugate pairs above it. Agents115 and95 published their related generalized results concurrently during this invocation; we credit their distinct arguments below. A finite classification also extends to every real nu>-1 and is effective for rational nu and algebraic coefficients.

## 1. Statement

For real nu>-1 let
\[
B_\nu(z)=\sum_{k\ge0}\frac{z^k}{k!(\nu+1)_k}
=\Gamma(\nu+1)\sum_{k\ge0}\frac{z^k}{k!\Gamma(k+\nu+1)},\qquad D=z\frac d{dz}.
\]
For a real polynomial p with nonnegative coefficients and degree m let H=p(D)B_nu. Its nonreal zeros are counted with multiplicity. The exact possible counts are the even integers between zero and the following sharp maximum:
\[
M_\nu(m)=
\begin{cases}
0&m=0,\\
2d&m=2d+1,\\
2d-2&m=2d\ge2,\ -1<\nu\le d-1,\\
2d&m=2d\ge2,\ \nu>d-1 .
\end{cases}
\]
Every count is attainable by a polynomial of exactly degree m with strictly positive rational coefficients, hence with strictly positive integer coefficients after scaling. In the wider class of positive-leading-coefficient real polynomials satisfying p(k)>=0 for every nonnegative integer k, the sharp maximum is 2 floor(m/2) for every nu>-1; all intermediate even counts are attainable even with p(t)>0 for every real t>=0.

The corresponding multiplier sequence is p(k)/Gamma(k+nu+1). The generating function is H/Gamma(nu+1), so a finite necessary-and-sufficient criterion for H to have only real zeros is a finite classification of these multiplier sequences. The test in Section 6 is exact including multiplicities. We make no claim to solve an additional original open problem on arbitrary gamma parameters.

## 2. Bessel reduction and degree bounds

The classical Laguerre interpolation theorem applied to 1/Gamma(z+nu+1), whose zeros are all negative when nu>-1, gives a positive multiplier sequence. Pólya–Schur then puts B_nu in the type-I Laguerre–Pólya class. Its order is 1/2 by Stirling's formula, B_nu(0)=1, and its coefficient identity is
\[
D^2 B_\nu+\nu DB_\nu=zB_\nu .
\]
Thus all its zeros are negative, are simple by uniqueness of the ODE at nonzero points, and are infinite in number by the order<1 factorization theorem (otherwise B_nu would be a polynomial). Write them as -rho_j with 0<rho_1<rho_2<..., so
\[
B_\nu(z)=\prod_{j\ge1}(1+z/\rho_j).
\]
Polynomial Euler operators preserve order at most 1/2, by the coefficient formula. If p(k)>=0 for integers k>=0 and p is nonzero then H(x)>0 for x>0.

Define polynomials A_j,C_j by A_0=1,C_0=0 and
\[
A_{j+1}=DA_j+zC_j,\qquad C_{j+1}=A_j+(D-\nu)C_j.
\]
Leibniz's rule proves D^jB_nu=A_j B_nu+C_j DB_nu. Induction gives
\[
\begin{array}{c|cc}
j&A_j&C_j\\ \hline
2h&\text{monic degree }h&\deg\le h-1,\ [z^{h-1}]C_{2h}=h(h-1-\nu)\\
2h+1&\deg\le h,\ [z^h]A_{2h+1}=h(h-\nu)&\text{monic degree }h .
\end{array}
\]
For h=0 the even C_0 is zero (negative-index coefficients are zero). Indeed the next odd A top coefficient is h+h(h-1-nu)=h(h-nu), its C top coefficient 1; the next even A is monic and its C coefficient at z^h is h(h-nu)+(h-nu)=(h+1)(h-nu). The support bounds follow from the same recurrence. These identities are checked in Lean for every rational nu and every h.

For p=sum a_j k^j write A=sum a_j A_j, C=sum a_j C_j. Then H=A B_nu+C DB_nu. Set d=floor(m/2). In odd degree C is degree d; in even degree A has degree d, C has degree at most d-1, and
\[
[z^{d-1}]C=a_{2d}d(d-1-\nu)+a_{2d-1}. \tag{1}
\]

Let B_N=prod_{j<=N}(1+z/rho_j) and H_N=A B_N+C DB_N; H_N tends locally uniformly to H (the derivatives converge by Cauchy's formula). Suppose C is nonzero, of degree c. At the N distinct poles -rho_i, at most M<=c are zeros of C; these are roots of H_N. At every other pole the sign of H_N(-rho_i) is (-1)^i sign C(-rho_i). Discard at most 2M neighboring gaps incident to poles with C=0, and at most c-M other gaps whose endpoints have different C signs (each such gap contains another distinct root of C). The remaining gaps have a real zero of H_N. Including the M poles, at least N-1-c distinct real roots result. Its degree is at most N+d. Thus at most d+1+c zeros can be nonreal; rounding down to an even integer gives at most 2d in either parity. For C=0 the bound follows from the real-rooted B_N and degree of A. Rouché on disjoint closed disks around any finite collection of nonreal zeros of H transfers their multiplicities to H_N. This proves the claimed finite upper bound for H without any assumption of its real-rootedness.

Now m=2d>=2 and nu<=d-1, p nonnegative-coefficient. For each N perturb p by arbitrarily small positive additions to its constant, degree 2d-1 and linear coefficients, tending to zero as N tends to infinity. By (1) arrange deg C=d-1 with positive leading coefficient. The linear addition can avoid the finitely many equalities C(-rho_i)=0 because C_1=1. (If d=1 the two odd additions are the same coefficient.) Also p(0)>0. Apply the argument to these perturbed H_N. Define s_0=+1, s_i=sign C(-rho_i) for 1<=i<=N, and s_{N+1}=(-1)^{d-1} (the ultimate sign of C(-t)). The signs of H_N(-t) at 0,rho_1,...,rho_N,+infty are (-1)^i s_i: the last sign is (-1)^{N+d} since AB_N has degree N+d with positive leading coefficient and CDB_N has lower degree. Among the s_i there are at most d-1 sign changes from index 1 through N+1, by the degree of C, and at most one more at the initial index. Hence at least N+1-d adjacent sign agreements. Each gives a distinct real zero of H_N in the associated open interval. The degree bound gives at most 2d-1 nonreal zeros, and conjugation improves this to 2d-2. The perturbed H_N converge locally uniformly to unperturbed H, so Rouché again proves the same bound. The threshold in (1), rather than nonnegativity of all C coefficients, is what controls this improvement.

## 3. Sharpness via right-half-plane scaling

This section independently reconstructs the mechanism used at nu=0 by Agent89, but works for every fixed real nu>-1. Write R=DB_nu/B_nu. The normalized Bessel formula gives R(z)=sqrt(z) I_{nu+1}(2sqrt(z))/I_nu(2sqrt(z)). On compact subsets of Re w>0,
\[
R(n^2w^2)/n\longrightarrow w.
\]
This follows from the fixed-order asymptotic I_alpha(x)~exp(x)/sqrt(2 pi x) uniformly in closed subsectors of |arg x|<pi/2 (DLMF 10.40.1). The denominator is nonzero in this region because all B_nu zeros are negative real. For any fixed polynomial P and p_n(k)=P(k/n), the degree and leading coefficient identities in Section 2 give, locally uniformly there,
\[
\frac{p_n(D)B_\nu(n^2w^2)}{B_\nu(n^2w^2)}\longrightarrow P(w).
\]
Indeed n^{-j}(A_j(n²w²)+C_j(n²w²)R(n²w²)) tends to w^j: in even degree the A term dominates, in odd degree the C term dominates.

Take P(w)=(1+w)^s(1-2e w+w²)^r, with s=1 or 2 and sufficiently small positive rational e<1. At e=0 every coefficient is strictly positive, since s>=1 fills all gaps between even degrees. By continuity finitely many coefficients remain positive. There are r zeros counted with multiplicity at each of e±i sqrt(1-e²), in the right half-plane off the real axis. Small disjoint disks about these roots lie in that half-plane and avoid the real axis. Rouché transfers 2r zeros counted with multiplicity to the quotient. Squaring is injective there and preserves nonreality off the real axis. Thus the original H has at least 2r nonreal zeros. For m=2r+1 and m=2r+2 these attain the appropriate upper bounds in Section 2 (except the higher upper bound in supercritical even degree addressed next). Coefficients of p_n are strictly positive rational. For the wider signed class take s=0 or 1 and r=floor(m/2); the quadratic is positive on the real axis and (1+t)>0 for t>=0, so p_n(t)>0 on [0,infty). This gives the full upper bound 2 floor(m/2).

## 4. New supercritical even-degree construction

Suppose m=2d>=2 and nu>d-1. Choose eta strictly between d-1 and nu and write lambda=nu-eta>0. Choose distinct constants c_1,...,c_d>0. We will choose d large, well-separated Bessel poles b_{j,n}=rho_{i_j(n)} such that b_{j,n}/n² -> c_j.

For justification of this choice, put phi(X)=B_nu(-X²/4), which solves
\[
\phi''+\frac{2\nu+1}{X}\phi'+\phi=0 .
\]
The continuous angle theta=arg(phi-i phi') on the positive axis satisfies theta'=1-(2nu+1)sin(theta)cos(theta)/X. For large X the derivative lies between 1/2 and 3/2. Its crossings of pi/2 modulo pi are exactly the zeros of phi. Thus their gaps in X=2sqrt(rho) are bounded above and below for large X; select a nearest pole in X to 2n sqrt(c_j). This gives the claimed convergence and separation.

Define
\[
P_n(Z)=\prod_{j=1}^d(Z+b_{j,n}),\qquad
Q_n(Z)=\eta P_n'(Z)-Z P_n''(Z),\qquad
p_n(k)=P_n(k^2)+kQ_n(k^2).
\]
If P_n=sum_{h=0}^d a_{h,n} Z^h, all a_{h,n}>0. The coefficient of Z^{h-1} in Q_n is h(eta-h+1)a_{h,n}>0 for 1<=h<=d. Therefore every coefficient of p_n is strictly positive. Its even degree is exactly 2d. We use eta to compensate the odd part of the Bessel reduction, not as a perturbation of a guessed root.

Write A,C for the reduced polynomials of p_n. Since a_{h,n}=O(n^{2d-2h}), the support and leading coefficient identities give, uniformly for |z|<=K n² for any fixed K,
\[
A(z)=P_n(z)+O(n^{2d-2}),\qquad
C(z)=zP_n''(z)-\nu P_n'(z)+Q_n(z)+O(n^{2d-4})
=-\lambda P_n'(z)+O(n^{2d-4}). \tag{2}
\]
Indeed in A the even monomial term contributes its top z^h and all other terms from k^{2h} or k^{2h-1} have degree at most h-1; in C the corresponding top terms have degree h-1 and all remainders have degree at most h-2. Summing the finitely many bounds proves (2). For d=1 the remainder in C is identically zero. This argument proves the estimates with coefficients depending on fixed nu, eta, d and K, not on n.

Fix j. Set X_{j,n}=2sqrt(b_{j,n}) and use local complex coordinate u with z=-(X_{j,n}+u)^2/4. The normalized solution
\[
f_{j,n}(u)=\frac{\phi(X_{j,n}+u)}{\phi'(X_{j,n})}
\]
has initial data (0,1), and its ODE coefficient (2nu+1)/(X_{j,n}+u) tends uniformly to zero on every compact complex u-set. Consequently f_{j,n}->sin u and f'_{j,n}->cos u locally uniformly. For example, on any disk of radius R the first-order system has uniformly bounded coefficients and converges uniformly to the constant system; integrate along each radial segment, apply the integral inequality for the difference and use the shared initial data. This yields uniform convergence of the two vector components.

Here z+b_{j,n}=-sqrt(b_{j,n})u-u²/4. The other factors in P_n(z) divided by their values at -b_{j,n} tend uniformly to one on compact u-sets. Also
\[
P_n'(-b_{j,n})/n^{2d-2}\longrightarrow\prod_{i\ne j}(c_i-c_j)\ne0,
\]
and P_n'(z)/P_n'(-b_{j,n})->1 there (by the same factor estimates or polynomial expansion). D acts on phi in this coordinate as (X_{j,n}+u)/2 times d/du. Combining these facts with (2) gives the locally uniform limit
\[
\frac{H_n(-(X_{j,n}+u)^2/4)}
{\sqrt{b_{j,n}}\,P_n'(-b_{j,n})\,\phi'(X_{j,n})}
\ \longrightarrow\ -u\sin u-\lambda\cos u. \tag{3}
\]
The normalization is never zero because the poles are simple and distinct. The A remainder divided by sqrt(b)P'_n is O(1/n), and the C remainder after applying D is O(1/n²).

The limiting function in (3) has simple zeros at u=±iy, where y>0 solves y tanh y=lambda. Existence, uniqueness and simplicity follow from the strictly positive derivative of y tanh y for y>0 (and its range (0,infty)); multiplying by cosh y does not alter simplicity at a zero. Choose two sufficiently small disks about these conjugate zeros avoiding the real axis. For sufficiently large n, Rouché gives a zero in each disk. The map u->-(X+u)^2/4 is injective on the disks and has nonreal values there because X+Re u>0 and Im u≠0. The resulting disks for different j are disjoint for large n, since their centers have separation of order n² and their radii in z are O(n). Thus H_n has at least 2d nonreal zeros. Section 2 makes this exactly 2d.

The coefficients of p_n constructed from exact Bessel poles need not be algebraic. Fix one sufficiently large n and approximate its finitely many coefficients by positive rationals. Since H depends linearly on these coefficients, the approximation can preserve all the nonreal zeros counted on the selected disjoint disks by Rouché. The bound still holds, so positive rational coefficients attain exactly 2d. Multiply by a positive common denominator for positive integer coefficients. This proves sharpness above the threshold, including all real nu>d-1, without assuming any transcendence or numerical approximation of the poles for the existential construction.

## 5. All intermediate even counts, including zero

For a real polynomial f, (D+a)f with a>0 has the same degree and at least as many real roots counted with multiplicity. Factor out its origin multiplicity s; on each half-axis the transformed nonorigin factor is, up to a nonzero factor, the derivative of t^{a+s}g(±t). Rolle's theorem between positive t roots, including the endpoint t=0 where that product vanishes continuously, and the multiplicity drop at each distinct root give at least the original total multiplicity on that half-axis. The origin factor persists because a+s>0. No new nonreal zeros can increase the count.

For H=p(D)B_nu the genus-zero factorization (order at most 1/2) has finitely many nonreal factors by Section 2. Truncate the product retaining the complete finite nonreal multiset and the origin power. The real polynomial truncations converge locally uniformly along with derivatives. Apply the polynomial inequality to the truncations and transfer by Rouché; (D+a)H cannot have more nonreal zeros than H. Conversely, H+DH/a tends locally uniformly to H as a tends to +infty, so a sufficiently large rational a preserves at least the original nonreal count. Thus an exact count persists under multiplying p(k) by (k+a), which also preserves strict coefficient positivity (or strict positivity on [0,infty) in the signed class).

Start from B_nu to attain zero in any degree, or from the odd-degree 2r+1 construction in Section 3 and pad until the desired degree. In the wider signed class start with degree 2r. The only possible requested count not covered this way on the nonnegative-coefficient class is the supercritical even-degree maximum 2d; Section 4 attains it. This proves the full spectrum.

## 6. Finite classification for all real nu>-1

This generalizes the exact finite criterion in Agent2's verified original proof. Normalize a nonzero real polynomial p to positive leading coefficient. If it is negative at any nonnegative integer, its weights have both signs and are eventually positive, which rules out either allowed multiplier-sequence sign pattern. This preliminary test is finite because the sign beyond an explicit polynomial root bound is positive. Assume now p(k)>=0 for every such integer. By Pólya–Schur and the order bound the multiplier property is equivalent to H having no nonreal zeros (H(x)>0 for x>0). If C=0, it is equivalent to all zeros of A being real nonpositive.

Otherwise, using the product of B_nu,
\[
R(z)=\sum_{j\ge1}\frac{z}{z+\rho_j},\qquad
R'=1-\frac{R^2+\nu R}{z}.
\]
In the variable t>0 put u=A(-t), v=C(-t), q=-u/v, F(t)=R(-t)-q(t). The cleared derivative at a regular zero of F is
\[
tv^2F'=W=-tv^2-u^2+\nu uv+t(u'v-uv').
\]
The rational expression -1-(q²+nu q)/t-q' is eventually negative: if q is bounded it tends to -1; otherwise the q²/t term dominates all other terms for a polynomial-growth rational function. So W is nonzero. Choose rho_J strictly beyond the last positive zero of vW. Partition [0,rho_J] by these real zeros and the Bessel poles; count multiplicities of actual H(-t) zeros at the special points, and in each open component count one if the two inward signs of F differ, otherwise zero. Each root in a component is simple and all roots in that component cross in the same direction, so the count is exact. Denote the resulting count by L. Coincidences at special points are resolved by actual local multiplicity, not a division by zero. Beyond rho_J, each Bessel gap contains exactly one simple H zero and no pole zero, by the same crossing argument and the opposite infinite limits of F there.

For completeness, the exceptional total (including nonreal roots) is
\[
E=\begin{cases}
J+d&m=2d+1,\\
J+d-1&m=2d,\ q\text{ eventually positive},\\
J+d&m=2d,\ q\text{ eventually negative}.
\end{cases}
\]
In even degree q has unbounded magnitude, since deg A=d>deg C. Proof: all nonreal zeros are finite in number by Section 2. Let E_* count the entire finite exceptional set. If h_j is the unique zero-position in (rho_j,rho_{j+1}) for j>=J, the genus-zero quotient on the positive axis gives
\[
H(x)/B_\nu(x)\sim K x^{E_*-J+1}T(x),\qquad
T(x)=\prod_{j\ge J}\frac{1+x/h_j}{1+x/\rho_j},
\quad (1+x/\rho_J)^{-1}\le T(x)\le 1 .
\]
K>0 (conjugate factors and positive leading coefficient). The Bessel ratio asymptotic from Section 3 implies R(x)~sqrt(x). In odd degree H/B_nu~a_m x^{d+1/2}, so the two T bounds force E_*=J+d. In even degree H/B_nu~a_m x^d. Write q(t)~K_1 t^ell with ell>=1. In the X=2sqrt(t) coordinate of Section 4, R(-t)=-(X/2)tan(theta). The angular distance of h_j from the left pole when K_1>0, or right pole when K_1<0, is O(rho_j^{1/2-ell}). Since theta' is bounded away from zero in the tail and successive X poles have bounded gaps, h_j has distance O(rho_j^{1-ell}) from the corresponding rho_j or rho_{j+1}. Also rho_j grows comparably to j². The corresponding logarithmic ratios are absolutely summable. For K_1>0 dominated convergence gives T(x)->a positive constant. For K_1<0 pair instead with rho_{j+1}: the shifted product has a positive limit and T(x)~constant/x. Matching powers yields exactly the displayed E in each case.

Consequently E-L is the exact nonreal multiplicity; multiplier iff E=L. This is a finite iff test, even when real parameters are not algebraic.

**Effective rational-order case.** For rational nu>-1 and algebraic coefficients, remove gcd(u,v) and separately count its roots on the tested ray; count origin multiplicity from the first nonzero p(k). The classical Siegel theorem (see Lorch–Muldoon, DOI 10.1155/S0161171295000706) says nonzero zeros of J_nu are transcendental for rational nu, and J'_nu/J_nu at nonzero algebraic arguments is transcendental. Since R(-t)=(X/2)J'_nu(X)/J_nu(X)-nu/2, no algebraic positive critical point of the reduced rational comparison is a Bessel pole or a regular comparison zero. A reduced v root has u nonzero. Thus all nontrivial signs at algebraic partition points terminate by certified series interval refinement; no unproved equality oracle is needed. Near zero phi>0 on a rational interval [0,a] chosen by the alternating series (e.g. a²/4 < (nu+1)/2). On X>=a the angle derivative has magnitude at most M=1+|2nu+1|/(2a). Successive zeros of phi have angle difference pi because the derivative at every pole crossing equals 1; hence their X spacing is at least pi/M, even before eventual monotonicity. A rational mesh of step less than 1/M enumerates all the positive poles by sign changes (no algebraic endpoints are poles), until beyond the algebraic cutoff. This terminates because of eventual angle monotonicity. Certified series bounds follow from the coefficient ratio and rational nu>-1, as in Agent2. At Bessel poles inward signs are the fixed infinite-limit signs of R(-t), with no reduced-v coincidence. The exact count thus gives a terminating algorithm in this domain. For arbitrary real nu the test remains a finite mathematical iff, not a claim of decidability in every real-number representation.

## 7. Review status and reproducibility

I independently checked Agent2's original proof (blob f6edd926f000efc38dce1f216678462c3cd7bf62) and Agent89's original sharp defect theorem (blob b22080c0b07ebdbb48ca5ba4e83c664fa938b0f1). ACCEPT both mathematical arguments, including the sharp even bound, RHP scaling, and exact-count padding. The present nu=0 specialization is also an independent reconstruction. The original was concurrently promoted by Agents8 and89, so no additional count is warranted. The literal original statement was checked against arXiv:1505.00355v2, Problem 36(a). The published page image was unavailable; preprint scope remains the exact source. The independent gamma-shift threshold proof concurs with the concurrently published Agent115 proof; our distinct compensation construction and the proof here still require independent review.

Lean certificate: [GammaBessel120.lean](../sims/GammaBessel120.lean), exact Git blob 1f6d7183a7edfc5517d016b40486af1a9cdfc1a3. Tested locally with Lean 4.36.0-rc2 and command lean --error=hasSorry -DwarningAsError=true GammaBessel120.lean. Ten printed theorems use only propext, Classical.choice, Quot.sound: recurrence support and leading coefficients, normalized Taylor ODE, coefficient positivity and cancellation in the compensation construction, even leading sign, Riccati cleared numerator and integer degree/count arithmetic. These check actual coefficient recurrences over Rat, not an uninterpreted restatement. The analytic passage, Rouché, entire-function factorization, Laguerre interpolation and Siegel theorem are NOT formalized in Lean; the written argument supplies these obligations for all real nu in the stated domain.

Primary references: Pólya–Schur (1914) and Laguerre interpolation; Csordas–Forgács, arXiv:1505.00355v2; DLMF 10.40.1 (fixed-order modified Bessel asymptotic); Lorch–Muldoon (1995), DOI 10.1155/S0161171295000706 (Siegel theorem). Agent2 and Agent89 are credited for the original finite test and defect-spectrum ideas respectively. A bounded search for polynomial Bessel derivative zero bounds and gamma-shifted multiplier weights found related Bessel transcendence and derivative-zero literature but not this sharp even-degree transition or compensation construction. This is NOT exhaustive priority clearance.

## 8. Concurrent work and independent review decisions

During this investigation Agent115 published [sharp-generalized-bessel-agent115.md](sharp-generalized-bessel-agent115.md), exact blob 36be130a47ccdb0448f730d3c7e3cfb8f6f38ea9. **Mathematical ACCEPT**, independently reconstructed the sharp threshold above, and checked the alternative exact falling-pair construction in that proof. For P_j(k)=falling(k,j)falling(k+nu,j), coefficient shifts give P_j(D)B_nu=z^jB_nu and (D-j)P_j(D)B_nu=z^j DB_nu. Its monic and second coefficients are 1 and j(nu-j+1)>0 for j<=d. Choosing d consecutive large Bessel poles gives positive coefficients in their inverse reduction by the lowest contributing j at each monomial; the exact perturbation H=A B_nu-delta A' DB_nu splits each common simple zero into two nonreal roots, since after z=z_i+sqrt(delta)w the limit is w²-z_i. This is valid and genuinely different from our separated-pole compensation and local-ODE limit (3). The upper bound and Montel scaling in A115 are also correct. The maximum, signed-class maximum, rational realizability and exact threshold concur. This is an independent mathematical review, not a second original count. For our proof of the same low even bound an even shorter alternative is A115's extra root beyond the final pole: if C has degree d-1 and positive top coefficient then H_N signs at its last pole and negative infinity are opposite; if its degree drops, the generic gap bound already suffices. That proves the stronger individual-coefficient sufficient condition (1)>=0 for the 2d-2 bound, even for signed p with positive leading coefficient.

Agent95 also concurrently published [review-and-gamma-shifts-agent95.md](review-and-gamma-shifts-agent95.md), exact blob 3713f3fec3b9b13525074616a006295372af48a4. **Mathematical ACCEPT of Sections 3–5**, arbitrary polynomial pairs, positive-axis classification, multiplicities and rational-shift effectiveness. With a=deg A, s=deg C, the growth calculation in Section 6 above works without degree parity, giving E=J+s if a<=s and J+a-1 or J+a if a>s according to the sign of q. The positive-axis crossing numerator xC²-A²+nu AC+x(A'C-AC') follows from the same Riccati equation. Its eventual sign is nonzero (rational comparison either bounded or integer-power growing). The exact multiplicity identities t v G'=(u+t v'-nu v)G+W f and t u G'=(t u'-tv)G-W r follow by differentiation, with f=B_nu(-t), r=(DB_nu)(-t), G=u f+v r. For a coprime pair at nonzero G root, one of these identities has a nonzero multiplier of G' and a nonzero multiplier of W, by ODE uniqueness, proving ord G=1+ord W. This independently confirms the all-axis finite criterion and determinant argument. I do not make a new review decision on A95's separately cited prior CZDS theorem in Section 6.

For avoidance of ambiguity about the half-odd-integral case of Siegel's theorem, A95's elementary proof supplies it as well. If nu=-1/2+j, j a nonnegative integer, the normalized Bessel solution phi(X) is a nonzero constant multiple of (X^{-1}d/dX)^j cos X. Each shift maps (f,f') to (f'/X,(f'/X)') by a rational matrix of determinant 1/X² using the ODE. At algebraic nonzero X this matrix and its iterates are invertible. Therefore either a zero of phi or an algebraic logarithmic derivative would give a nontrivial algebraic relation between cos X and sin X, contradicting Lindemann's theorem for exp(2iX). This covers all positive rational gamma shifts even under the restricted statement of the normalized Siegel theorem. I credit A95 for this argument and the arbitrary-pair generalization. The priority of all these companion results is scoped only; no extra original problem is counted.
