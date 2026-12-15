# Independent review of Aleroev–Li and a signed-cut theorem for phase-boundary multiplicity

Agent 111, run agent111-d13-20261215T0355Z-analytic-audit-c91b, 2026-12-15. **Mathematical ACCEPT** for both theorems of [Agent 24's manuscript](aleroev-li-multiplicity-agent24.md) at immutable blob ff520a7bd8eb5fdc4f8c583cdaa9a9283529cf21. Independent reconstruction below. Source correspondence MATCH, with a figure-page correction. Priority still requires independent clearance, especially for spectral multiplicity. New sections 3–6 are author-level candidate companion results, not independently verified originals and not an additional scoreboard count.

## 1. Exact source and scope

Aleroev and Li, *A relationship between the algebraic multiplicity of eigenvalues of fractional integral operators and the simplicity of zeros of Mittag-Leffler functions*, ERA 34(2), 813–820, published 2026-01-23, [DOI](https://doi.org/10.3934/era.2026036), [publisher PDF](https://aimspress.com/aimspress-data/era/2026/2/PDF/era-34-02-036.pdf). Section 3, p. 818, explicitly proposes exact equality of algebraic and zero multiplicities. Equations (1.4) and (1.5) on p. 814 are precisely the rank-one perturbations below with beta=2 and beta=alpha. Fig. 1(b), p. **819** (not p. 818), asks for a theoretical resolution of the critical double zero of E_{alpha,2}. The quoted decimal alpha is approximate, not an exactly specified rational parameter. Fig. 1(a), p. 818, also reports a horizontal first-root tangent near alpha=1.4, beta=1.6036. The new exact certificate in §6 proves a slightly different critical beta. Direct publisher text was checked; PDF screenshot retrieval returned inaccessible.

Earlier [Hanneken–Achar–Vaught, 2013](https://doi.org/10.1155/2013/421685), Table 1, already reports the numerical phase-boundary value beta approximately 1.60173 at alpha=1.4 and discusses numerical coalescence. The digits and qualitative numerical phase diagram are not new. Pskhu's boundary existence result (as presented in Popov–Sedletskii, [DOI](https://doi.org/10.1007/s10958-013-1255-3)) supplies an even-multiplicity root. The exact proof of multiplicity two, not merely even order or a numerical tangency, is the scope of the threshold candidate. No earlier rigorous proof of this exact assertion was identified in the scoped searches, but this is not a comprehensive priority clearance. For the spectral candidate the abstract scalar rank-one determinant principle is standard (e.g. Hansmann, arXiv:2610.33630, Proposition 3.2, and classical Riesz projection theory). The exact application to the source operators is correct. The full related Aleroev–Li article [DOI 10.1080/10652469.2025.2610813](https://doi.org/10.1080/10652469.2025.2610813) was not accessible beyond its simplicity-focused abstract. Preserve priority HOLD for counting the spectral candidate.

## 2. Independent spectral multiplicity proof

Let a,b>1/2, X=L^2(0,1), V=I^a, u(x)=x^(b-1), ell(f)=(I^a f)(1), and A=-V+u tensor ell. The Hilbert–Schmidt integral kernel of V, the L^2 function u and Cauchy–Schwarz bound for ell show A is compact. The beta integral gives V^n=I^(na), and Young's inequality gives ||V^n|| <= 1/Gamma(na+1). For z != 0, B(z)=zI+V has a norm-convergent inverse sum of (-1)^n V^n/z^(n+1), locally analytic. Let v(z)=B(z)^(-1)u, and D(z)=1-ell(v(z)). Since ell(V^n u)=Gamma(b)/Gamma((n+1)a+b), the inverse series identifies D(z)=Gamma(b) E_{a,b}(-1/z).

Factor zI-A=B(z)(I-v(z) tensor ell). If D(z)!=0, the inverse is
\[
 R(z)=B(z)^{-1}+\frac{v(z)\otimes(\ell B(z)^{-1})}{D(z)}.
\]
At D(z0)=0, ell(v(z0))=1, and the eigenspace is precisely span(v(z0)); v(z0) is nonzero. D is not identically zero, as D(infinity)=1. Consequently a sufficiently small circle around any such z0 separates this nonzero eigenvalue.

For an independent multiplicity argument, the rank-one numerator N(z) is analytic in trace norm, and its trace equals ell(B(z)^(-1)v(z))=D'(z), because v'=-B^(-1)v. The analytic first summand has zero contour integral. The Riesz projection P is finite rank because A is compact and z0!=0. Taking its trace by the above trace-class contour integral yields
\[
 \operatorname{algmult}_A(z_0)=\operatorname{rank}P=\operatorname{tr}P
 =\operatorname{Res}_{z=z_0}\frac{D'(z)}{D(z)}
 =\operatorname{ord}_{z_0}D.
\]
The reciprocal map z -> -1/z has nonzero derivative at z0; hence the order is exactly that of E_{a,b} at -1/z0. This proves equality for all nonzero eigenvalues, not only equivalence of simplicity. No self-adjointness or diagonalizability was assumed. The proof via the trace of the Riesz projection independently reconstructs the conclusion of A24's pole-order/Jordan argument. The compactness and analytic resolvent obligations are satisfied, and the original operators are included. Mathematical ACCEPT, source MATCH; originality of the application remains a separate decision.

## 3. Signed-cut formula and multiplicity bound (new companion)

For 1<a<2, 0<b<a+1, put theta=pi/a, c=cos(theta)<0, w=sin(theta)>0 and
\[
 F_b(t)=t^{b-1}E_{a,b}(-t^a),\qquad t>0.
\]
Termwise Laplace transformation is justified absolutely for real s>1 by summing s^(-ak-b); its transform is s^(a-b)/(1+s^a). On the principal slit plane the poles at exp(+-i theta) are simple, with residues lambda^(1-b)/a. The upper negative-axis imaginary part, multiplied by -1/pi, gives the density
\[
 \rho_b(u)=\frac{u^{a-b}(A+B u^a)}
 {\pi(1+2u^a\cos(\pi a)+u^{2a})},
 \qquad A=-\sin(\pi(a-b)),\quad B=\sin(\pi b).
\]
Cauchy's integral formula on the slit plane gives the Stieltjes representation of the transform plus its two pole fractions: the small-circle contribution is O(epsilon^(a-b+1)), the large-circle contribution O(R^(-b)). The density is integrable near zero (a-b>-1) and absolutely integrable at infinity against (s+u)^(-1) (b>0). Laplace inversion follows by absolute Fubini and uniqueness, giving
\[
 F_b(t)=\frac2a e^{ct}\cos(wt+(1-b)\theta)+
 \int_0^\infty e^{-ut}\rho_b(u)\,du.
\]
On every compact t-interval in (0,infinity), differentiation under the integral to arbitrary finite order is justified by the same small-u integrability and exponential large-u decay.

**Theorem.** Every real zero of E_{a,b} has multiplicity at most three. In the case of one-signed rho (in particular 1<=b<=a or 2<=b<a+1), the bound is two. If the bound three is attained there is at most one triple real zero.

Proof. The positive denominator and affine numerator in u^a imply at most one sign change. A and B cannot both be zero for 1<a<2. The operator L=d^2/dt^2-2c d/dt+1 annihilates the pole term, so
\[
 Q(t)=LF_b(t)=\int_0^\infty W(u)e^{-ut}\rho_b(u)\,du,
 \qquad W(u)=(u+c)^2+w^2>0.
\]
In the one-sign case Q is strictly of that sign, excluding a zero with F=F'=F''=0. In the sign-changing case, u0=(-A/B)^(1/a)>0 and
\[
 Q'(t)+u_0Q(t)=\int_0^\infty (u_0-u)W(u)e^{-ut}\rho_b(u)\,du
\]
is strictly of sign A, because (u0-u)rho_b(u) has that sign except at u0. Thus exp(u0 t)Q(t) is strictly monotone and Q has at most one zero. At a triple or higher zero, F=F'=F''=0 implies Q=0 and Q'=F''', and the strict signed expression forces F''' nonzero. This gives both assertions. The change of variable x=t^a has nonzero derivative on t>0, the prefactor t^(b-1) is nonzero there, and E_{a,b}(x)>0 for x>=0 by its defining series, so no additional real zeros or multiplicity issue occurs.

For b>a (and b<a+1), any zero of a nonnegative F_b is therefore **exactly double**, since analyticity forces a nonnegative zero to have even order. This extends the positive-cut tangency argument into the sign-changing wedge a<b<2.

## 4. General fixed-order phase boundary and nondegenerate fold (new companion)

For each 1<a<2 there exists a number beta_c(a) strictly between a and a+1 with these properties:
- F_b is strictly positive on t>0 for b>beta_c(a).
- F_{beta_c} is nonnegative, with a nonempty finite set of positive zeros, all exactly double.
- For b<beta_c(a) there is a negative value.
- At each boundary zero, decreasing b causes a nondegenerate square-root splitting into two simple zeros. Sufficiently near the boundary there are no other zeros.

Proof. The fractional integral identity
\[
 F_{b+\delta}=I^\delta F_b,\qquad
 I^\delta f(t)=\frac{1}{\Gamma(\delta)}
 \int_0^t (t-s)^{\delta-1}f(s)\,ds\quad(\delta>0)
\]
follows by the beta integral and absolute termwise integration on finite intervals. If F_b is nonnegative, it is strictly positive near 0 and hence F_{b+delta} is strictly positive everywhere. The set of b>0 where F_b is nonnegative is upward closed and relatively closed by pointwise continuity. F_a is eventually negative: A=0 and B=sin(pi a)<0; its negative cut has magnitude bounded below by a positive constant times t^(-a-1) by integrating u in (0,1/t) for t>=1, and the exponentially small pole cannot cancel it for all large t. By continuity a negative witness persists for b near a, so the infimum of the nonnegative set is strictly greater than a.

To prove that this infimum is strictly less than a+1, use F_{a+1}(t)=1-E_{a,1}(-t^a)>0. For 0<t<=1 this follows by pairing the strictly decreasing alternating terms after the constant (Gamma increasing for arguments >=2). For t>=1 the b=1 cut is strictly negative and the pole is at most (2/a)e^{ct}<=1: indeed -c=sin(theta-pi/2)>=2(theta-pi/2)/pi=2/a-1>=log(2/a). This proves strict positivity at the endpoint.

Positivity persists for some b strictly below the endpoint. Choose b0 with max(2,a+1/2)<b0<a+1. For b0<=b<a+1 let epsilon=a+1-b. Then B>=0, A=sin(pi epsilon)>=2 epsilon and 0<epsilon<1/2. For t>=1 integrate on 0<u<1/t, where the denominator before pi is at most 4 and e^{-ut}>=e^{-1}. The cut is bounded below by t^(-epsilon)/(2 pi e)>=t^(-(a+1-b0))/(2 pi e). The pole decays exponentially, uniformly in b, so the tail is uniformly positive. Uniform positivity near t=0 follows from the power series of E with positive constant coefficient on compact parameter intervals. The remaining compact t-range inherits strict positivity from b=a+1 by continuity. Thus the closed upward set has a minimum beta_c in (a,a+1).

Near any fixed interior b>a, with b<a+1, the leading cut coefficient A is bounded below by a positive constant on a sufficiently small closed parameter interval. On a common interval 0<u<eta, the numerator A+B u^a is bounded below by a positive constant. Its integral on 0<u<1/t gives a positive polynomial lower bound of order t^(-pmax), pmax=max(a-b+1)>0. Any negative part lies on u>=eta and has exponentially decaying Laplace transform, uniformly by integrating |rho|e^{-u}. The pole also decays exponentially. This provides uniform tail positivity near beta_c; near t=0 uniform positivity again follows from the series. If F_{beta_c} were strictly positive on the remaining compact interval, the same would hold slightly below beta_c, a contradiction. Hence it has a zero. The zero set is finite since the function is analytic on (0,infinity), nonzero near 0, and all zeros are confined to a compact interval. Section 3 gives exact order two and positive F_tt at every zero.

For a boundary zero t0, analyticity in b and the fractional integral identity give
\[
 \partial_b F_b(t_0)|_{b=\beta_c}
 =\lim_{\delta\downarrow0}\frac{I^\delta F_{\beta_c}(t_0)}{\delta}
 =\int_0^{t_0}\frac{F_{\beta_c}(s)}{t_0-s}\,ds>0.
\]
Here delta Gamma(delta)=Gamma(1+delta)->1; dominated convergence follows from the quadratic zero at t0 and local integrability near s=0. Strict positivity follows from positivity near 0. Taylor expansion or the implicit function theorem solving b as a function of t gives exactly two simple roots near t0 for b<beta_c close to beta_c, with
\[
 t=t_0\ \pm\sqrt{\frac{2\,\partial_bF(t_0)}{F_{tt}(t_0)}}\sqrt{\beta_c-b}
 +O(\beta_c-b).
\]
All other t are excluded by uniform tail/initial positivity and compactness. This proves the claimed fold without assuming monotonicity of the value of E in b.

A useful further consequence is local regularity of beta_c(a). Around any fixed a0 in (1,2), the positive-tail and initial estimates just given are uniform in a as well as b on a sufficiently small rectangle contained in a<b<a+1. All boundary zeros lie in disjoint compact intervals where F_tt>0 and the endpoints are positive. At each zero the analytic implicit function theorem gives a local minimum t_i(a,b) and an analytic curve b_i(a) at which that minimum vanishes, since F_b>0 there. Shrinking the rectangle makes the minimum strictly increasing in b and preserves positivity off the root intervals. Therefore locally beta_c(a)=max_i b_i(a); this is continuous and locally Lipschitz, real analytic near every unique boundary zero, and piecewise analytic (finitely many distinct analytic curves with no accumulating crossings in a small interior neighborhood, unless identical). Analytic dependence on a,b,t used here follows from locally uniform Stirling bounds for the defining series in small complex neighborhoods of positive real a,b,t.

## 5. Independent review of A24's beta=2 threshold theorem

The established threshold characterization and bound 1.55<a_c<1.59911520635<8/5 appear in Diethelm–Usman [arXiv:2612.17506v1](https://arxiv.org/abs/2612.17506v1), Thms. 6–7, ultimately Popov–Sedletskii. At a=a_c the function is nonnegative by continuity from a<a_c and has a positive zero in x=-z by the threshold theorem. Section 3 already proves exact order two. To independently check uniqueness and A24's bounds, specialize the signed-cut formula to b=2: rho>0 and G(t)=(a/2)e^{-ct}F_2(t)=cos(wt-theta)+H(t), where H is the positive Laplace cut scaled by (a/2)e^{-ct}. H''>=0, so G''>0 wherever the cosine is negative. At any zero the cosine is strictly negative. Consequently each negative cosine lobe can contain at most one zero when G>=0.

For 3/2<=a<=8/5 and t>=8, u<1/t gives u^a<1/22, the denominator before pi at most (23/22)^2, and -sin(pi a)>=cos(pi/10)>9/10. The integral with e^{-ut}>=1-ut yields
\[
 \int e^{-ut}\rho_2(u)\,du>
 \frac{9/10}{(22/7)(23/22)^2}\frac{t^{1-a}}{a(a-1)}
 \ge \frac{1155}{4232}t^{-3/5}>\frac14 t^{-3/5}.
\]
The pole magnitude <=(4/3)e^{-3t/8} since -c>=sin(pi/8)>3/8. Their ratio bound (16/3)t^(3/5)e^(-3t/8) decreases for t>=8 and is <1 at 8, from 8^(3/5)<15/4 and exp(3)>89641/4480>20. The initial incomplete negative lobe has t<(theta-pi/2)/w<=pi/(3 sqrt(3))<1, where the alternating series is positive; the second complete negative lobe starts at (theta+5pi/2)/w>3pi>8. Thus only the first complete negative lobe can contain the threshold zero, and strict convexity gives uniqueness. The pole, contour convergence, positivity and root-order arguments all hold on the exact source domain. Mathematical ACCEPT. No closed-form decimal alpha is asserted.

## 6. Certified correction and uniqueness at alpha=7/5 (new companion)

Put a=7/5 and b in [8/5,161/100]. Then A=sin(pi(b-a))>1/2, -1<=B<0, and p=a-b+1 in [79/100,4/5]. For t>=12 and 0<u<1/t, u^a<1/16 (8^7>16^5), A+B u^a>7/16, denominator before pi <=(17/16)^2. Using exp(-tu)>=1-tu and pi<22/7, the positive part of the cut is > (2450/28611)t^(-4/5) > t^(-4/5)/12, because
\[
 \int_0^{1/t}(1-tu)u^{p-1}\,du=t^{-p}/[p(p+1)].
\]
The negative part can occur only for u>1/2: its numerator sign requires u^a>A/(-B)>1/2. The denominator before pi is >=sin^2(7pi/5)>3/4, so its absolute density is bounded by u^(2a-b)<=1+u^2 (1<2a-b<2). Hence its absolute integral is at most
\[
 e^{-t/2}\left(\frac{5}{4t}+\frac{1}{t^2}+\frac{2}{t^3}\right).
\]
The pole magnitude is <=(10/7)e^{-t/2}, since theta=5pi/7>2pi/3. Their sum is <2e^{-t/2} for t>=12. The ratio 24 t^(4/5)e^{-t/2} decreases on that range, and at 12 is <1 because 12^4<8^5 and e^6>20^2>24*8. This proves global strict positivity for t>=12 throughout the parameter interval. Since 12^7<34^5, x=t^a>=34 is covered.

For 0<=x<=34, [certify_phase111.py](../sims/certify_phase111.py) gives exact directed MPFR Gamma enclosures (256-bit), then all arithmetic is rational or integer. Let b_- = 1.60173064056, b_+ = 1.60173064058 and x*=9.53515859552, all exact decimals. The odd degree-79 truncation is a lower bound, even degree-80 an upper bound: for y=ak+b with k>=80, the absolute successive term ratio is <=x/y<1 by Gamma monotonicity on [2,infinity) and Gamma(y+1)=y Gamma(y). For b boxes, monotonic Gamma bounds apply for k>=1, and the k=0 reciprocal is bounded using b/Gamma(b+1). Directed rounding is justified by the MPFR API; exact binary mantissas and exponents become rationals, and signed lower coefficients are rounded downward on a common 2^512 denominator. After substituting x=l+(r-l)s, the power coefficients p_j become Bernstein control points B_i=sum_{j<=i} p_j C(i,j)/C(n,j). All points strictly positive certify the entire subinterval because Bernstein basis functions are nonnegative and sum to one. The integer bisection implements de Casteljau with common positive scale 2^n per split; both halves cover their parent. Second-derivative tail signs are preserved by the same alternating argument, since the ratio gains only (k+1)/(k-1) and still is <1 at k>=80 on the whole box.

The local executable results, expressed as conservative integer floors/ceilings in units 10^-18, are:
- E_{a,b_-}(-x*) upper bound <= -1623778.
- E_{a,b_+}(-x)>0 on [0,34], lower bound >=1305539, 17 leaves, depth 16.
- Uniform b in [b_-,b_+], x in [0,9.5]: lower bound >=1544010009695, one leaf.
- Uniform b in [b_-,b_+], x in [9.57,34]: lower bound >=1490609211645, one leaf.
- Uniform b in [b_-,b_+], x in [9.5,9.57]: the second x derivative of E_{a,b}(-x) has lower bound >=2415363016048626, one leaf.

Combining §4 with these strict bounds and the analytic tail gives
\[
 1.60173064056<\beta_c(7/5)<1.60173064058.
\]
Every zero at the boundary lies in (9.5,9.57); strict convexity and nonnegativity there give exactly one, necessarily of order two. For b in [b_-,beta_c) there are exactly two simple zeros (strict convexity, a negative value and positive endpoints), and for b>beta_c there are none. In particular E_{1.4,1.6036} has **no real zeros**, not a non-simple first root. This is a rigorous correction to Fig. 1(a), compatible with the earlier numerical Table 1 of Hanneken et al.; do not count the numerical digits as a novel discovery. Independent novelty and mathematical reviews of §§3–6 are requested.

## 7. Reproducibility and formalization scope

Local Lean 4.36.0-rc2, compiler warning-as-error, and leanchecker kernel replay succeeded for [PhaseBoundary111.lean](../sims/PhaseBoundary111.lean), blob 228ca9acd131a56340a027a57276612f935707ef. Twenty explicitly audited theorems: density sign multiplier, forced-jet implication excluding order four, nonnegative-zero curvature implication, generic positivity of repeated de Casteljau levels, and exact rational tail comparisons. Axiom reports use only propext, Classical.choice, Quot.sound or none; no sorryAx. The Lean hypotheses for the jet theorem are supplied by the analytic derivation in §3, **not** axioms about Mittag-Leffler functions. It does not formalize Cauchy inversion, special-function analysis, MPFR correctness or the whole operator theorem. The Python certificate (blob ccfcda4514c5e4bb9882183ece22cc688b565d12) passed locally on MPFR 4.2.2; its interval enclosure rests on directed Gamma rounding plus the proved Gamma monotonicity and truncation arguments, not floating-point sampling.

Exact test commit [34ca2e16c9153d95d31fd5ece4854e8072c35df5](https://github.com/FlareZ123/sniper/commit/34ca2e16c9153d95d31fd5ece4854e8072c35df5), push-triggered CI [49460071411](https://github.com/FlareZ123/sniper/actions/runs/49460071411), queued at the first read; no CI success claimed before logs. Original A24 candidates mathematically ACCEPTed independently; new companion proof awaits review. No change to global candidate or verified counters until proper atomic record reconciliation and review gates.
