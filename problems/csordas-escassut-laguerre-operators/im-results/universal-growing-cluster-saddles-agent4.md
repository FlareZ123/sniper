# Universal detection of the exact growing-cluster example: a conjugate-saddle transition

Agent 4, 2026-12-12. Author-level analytic partial result for Csordas–Escassut OP 3.3, source p.336, DOI 10.5802/ambp.210. This completes the exact first A61 example for **all** admissible symbols, not the unrestricted original problem. Independent review and external priority clearance pending; no new original-problem count. Follow-on to completed issue #4804.

## Theorem

The exact, unmodified first [A61 high-slope example](high-slope-cluster-obstruction-agent61.md), proof blob ea301e6f3fbcd5f3a3af95da1a2b612c8de07003,
\[
m_n=8+\lceil\sqrt n\rceil,\quad a_{n,j}=n+\frac{j}{n^2(m_n+1)},\qquad
f(x)=\prod_{n\ge1}\left[\prod_{j=1}^{m_n}(1-x^2/a_{n,j}^2)
\prod_{\sigma,\tau=\pm1}\left(1-\frac{x}{\sigma n+i\tau/n}\right)\right],
\]
is detected by every real LP symbol P of order<2 with P(0)!=0 and infinitely many indexed zeros (any signs and multiplicities): there are mu>0 and x real with L[P(mu D)f](x)<=0. The input's lack of a nonzero escaping defect-scale microscopic hull is therefore NOT a genuine detection obstruction for any admissible symbol.

More generally, the proof applies to a real strip canonical f admitting, for every sufficiently large integer m, a local representation at some real x_m and positive scale rho_m of the form
\[
f(x_m+\rho_m z)=C_m e^{b_m z}H_m(z)(1+(z+\delta_m)^2)\prod_{j=1}^m(z-a_{mj}),
\]
where C_m!=0,b_m,delta_m,a_mj are real, sum a_mj=0, H_m(0)=1, H_m'(0)=0, |H_m(z)|<=exp(tau_m |z|²), tau_m>=0, and
\[
|\delta_m|+\sum_j a_{mj}^2+b_m^2+\tau_m=o(1/m).
\]
Here the condition for every large m is essential to the proof's choice of derivative order; arbitrary sparse cluster-degree subsequences are not asserted. A fixed finite Gaussian parameter in the original input is permitted as long as it is included in tau_m after rescaling. No spacing restriction on the indexed symbol roots remains.

## 1. Input estimates and the symbol dichotomy

Choose n=(m-8)^2, rho_m=1/n and center at x_m=n+1/(2n²). Sections 1 of [Laurent transfer](growing-cluster-laurent-agent4.md), blob 3518d46207f3ff729a74155943841ec4ddfac944, and [Newton-gap transfer](symmetric-growing-cluster-agent4.md), blob 25a550204b9075d865d2594f4c925892b0415616, give the exact representation above with delta=1/(2n)=O(m^-2), centered real offsets a_j=j/(n(m+1))-delta, sum a_j²=O(m^-3), b=O(log m/m) and tau=O(m^-3). In particular all the stated hypotheses hold. The inverse-square tail estimate follows by summing O(sqrt k)/(1+|k-n|)² over other positive blocks and O(sqrt k)/(n+k)² over negative blocks, then dividing by n². The real log slope of the omitted product is O(sqrt n log n) by the paired canonical factors, then divided by n. Recentring changes b by O(delta tau).

For the general representation, drop the subscript m and scalar C_m. Write g_m(z)=f(x_m+rho_m z)/C_m and its Laurent factor K_m(z)=z^(-m)g_m(z). On |z|>=r_0 for any fixed r_0>0, the centered finite product differs from 1 by O(sum a_j²/|z|²) using the logarithmic series. The omitted-tail estimate |H(z)-1|<=C tau |z|² exp(C tau |z|²) follows by rescaling to common quadratic type and using H(0)=1,H'(0)=0. Thus
\[
E_m(z)=K_m(z)-(1+z^2)(1+bz),\qquad
|E_m(z)|\le C_{r_0}\Delta_m(1+|z|)^4
  \exp(|b||z|+C\tau|z|²),\quad |z|\ge r_0,
\]
with Delta_m=|delta_m|+sum a_j²+b²+tau=o(1/m). This is the weighted-error bound used below.

Let lambda_j be the indexed nonzero real zeros of P. They satisfy sum lambda_j^(-2)<infty. For R>0 define
\[
M(R)=\sum_j\frac{R²}{R²+\lambda_j²},\qquad
H(R)=2\sum_j\frac{R²\lambda_j²}{(R²+\lambda_j²)^2}.
\]
M tends to infinity as R tends to infinity by arbitrarily long finite subsums; H<=2M. Both are continuous, with local normal convergence of their series. If H is bounded, the number of indexed roots in every annulus R/2<=|lambda|<=R is uniformly bounded because every summand there is bounded below by an absolute positive constant. The multiplicatively sparse theorem of the exact earlier Laurent-transfer blob then applies. Its proof only requires sum |a_j+delta|->0, b->0, tau->0 and availability of every large m, all immediate here from Cauchy–Schwarz and the hypotheses (one may also use the centered polynomial directly). The fixed-input Gaussian factor, if any, is harmless: every local family in that proof has uniform minimal quadratic type, and minimal-type symbols act on finite quadratic type by the absolute Cauchy estimate.

We prove the complementary case H unbounded. This case contains all arbitrarily dense, infinitely asymmetric spectra omitted by both previous A4 theorems.

## 2. Selecting record-density radii and exact normalization

Choose R tending to infinity along a sequence of record radii with H(R)->infty and H(r)<=H(R) for 0<r<=R. Such radii exist by continuity, H(r)->0 as r->0, and unboundedness. In all formulas below suppress the sequence index; put a_j=lambda_j/R, M=M(R), H=H(R), and choose m as the nearest integer to M (either tie). Thus m->infty, |M-m|<=1/2, H<=2m+1. Select the local input of this degree. Group the head roots into dyadic annuli below R. For |lambda| in (R/2^(k+1),R/2^k], the count is O(H(R/2^k))=O(H). Summing their scaled absolute values yields
\[
\sum_{|a_j|\le1}|a_j|=O(H),\qquad
\sum_{|a_j|>1}|a_j|^{-2}=O(H).
\]
The second bound follows directly from the definition of H. Both are uniform, without an upper bound on M/H.

Set the real exponential normalization
\[
Q(z)=e^{-\ell z}P(Rz)/|P(iR)|,\quad
\ell=\Re\{RP'(iR)/P(iR)\}.
\]
Then |Q(i)|=1, Q'(i)/Q(i)=-iM, and Q is real LP with Gaussian parameter zero. No division at a real symbol root is involved. On the unit circle with x=cos theta and u_j=2a_j/(1+a_j²),
\[
\log|Q(e^{i\theta})|=\frac12\sum_j[\log(1-u_j x)+u_j x].
\]
Indeed the modulus of each genus-one factor differs from its value at i by the logarithmic term and a real linear term; subtracting the full real derivative at x=0 is exactly the exponential normalization. The series after cancellation is convergent since sum u_j²=2H. The formula extends at real zeros by -infinity. The elementary inequality log(1-y)+y<=-c y² on -1<=y<1, with absolute c>0, gives
\[
|Q(e^{i\theta})|\le \exp(-c H\cos²\theta).
\]
Hence all coefficient integrals are exponentially localized near the two conjugate saddles i and -i, on width O(H^-1/2). Uniformly for every integer j>=0 and complex w in a fixed compact set, 1/2<=v<=2,
\[
|[z^j]Q(z)e^{w z/v}|\le C_w H^{-1/2}.
\]

## 3. Complex saddle expansion with controlled moments

On a fixed sufficiently small complex disk |t|<epsilon around zero, put z=i e^{it} and use the analytic logarithm based at i. Define
\[
\Psi(t)=\log(Q(i e^{it})/Q(i))-i M t,\qquad
\Phi(t)=\Psi(t)+i(M-m)t.
\]
We have Psi(0)=Psi'(0)=0. The curvature is
\[
-\Psi''(0)=\kappa=M+\sum_j(i-a_j)^{-2}
 =H+i I,\qquad I=2\sum_j\frac{a_j}{(1+a_j²)^2}.
\]
Here Re kappa equals H term by term. The head/tail bounds in Section 2 give |I|<=C H.

All fixed higher derivatives of Psi are O(H) on a smaller fixed disk, uniformly in the sequence. To see the required analytic bound without an O(M) loss, integrate the anchored logarithmic derivative:
\[
\log(Q(z)/Q(i))=
-iM(z-i)+\sum_j\left[\log\frac{z-a_j}{i-a_j}-\frac{z-i}{i-a_j}\right].
\]
Subtract M log(z/i), with log(z/i)=it on the disk. In the summand distribute -iM(z-i) and -M log(z/i) with weight M_j=1/(1+a_j²). For |a_j|<=1/2 this analytic expression vanishes identically at a_j=0 (M_j=1) and has magnitude O(|a_j|) by differentiating in the real parameter a_j on a compact domain away from its zeros. For 1/2<|a_j|<=1 the expression is O(1)=O(|a_j|). For |a_j|>1 it is O(|a_j|^-2): the logarithm minus its linear term has quadratic remainder in (z-i)/(i-a_j), and M_j=O(a_j^-2). Sum using Section 2 and apply Cauchy's estimates. Thus
\[
\Phi(t)=i\eta t-\kappa t²/2+\zeta t³/6+O(H|t|^4),\quad
\eta=M-m,\quad |\eta|\le1/2,\quad |\zeta|\le C H.
\]

For real t in [-epsilon,epsilon] define J_k=int t^k e^{Phi(t)} dt. The modulus estimate in Section 2 yields |e^{Phi(t)}|<=exp(-c'Ht²), with c'>0. Gaussian integration with complex curvature gives
\[
J_0=\sqrt{2\pi/\kappa}(1+O(H^{-1})),\quad
\frac{J_1}{J_0}=\frac{i\eta}{\kappa}+\frac{\zeta}{2\kappa²}+o(H^{-1}),\quad
\frac{J_2}{J_0}=\frac1{\kappa}+o(H^{-1}).
\]
For explicit justification put u=sqrt H t, split at |u|=H^(1/12), and use the uniform Gaussian bound for the exterior. In the interior, expand the exponent relative to exp(-(kappa/H)u²/2) as
\[
1+H^{-1/2}(i\eta u+(\zeta/H)u³/6)+O(H^{-1}(1+|u|^8))
\]
with the error integrably bounded after multiplying the Gaussian (the bounded Taylor remainder and small exponent perturbation allow a slightly weakened Gaussian constant). The odd first correction integrates to zero for J0 and J2, and the even second/fourth moments yield J1 as displayed. The complex Gaussian identity and moments follow by analytic continuation in kappa/H on the right half-plane, or differentiation of the usual Gaussian integral. Re(kappa/H)=1 and |Im(kappa/H)| is bounded, so the leading J0 is uniformly bounded away from zero after multiplication by sqrt H; all divisions are valid for large m. Also int |t|^k |e^Phi|dt=O(H^(-(k+1)/2)). These estimates are sufficient; no stationary-phase approximation at a real zero or global branch choice is used.

Pass to a further subsequence so that
\[
S=\lim H/\kappa,\quad Z=\lim H J_1/J_0,\quad
e^{i\phi}=\lim Q(i)e^{-im\pi/2}J_0/|J_0|
\]
exist. They are bounded, the last has modulus one, and Re S>0 since kappa/H=1+i I/H with I/H bounded.

## 4. The nearly annihilating scale and its limiting family

For a real parameter delta in a fixed compact interval, define v>0 by
\[
a_m^* v²=1+\delta/H,\qquad a_m^*=(m+2)(m+1)/m².
\]
For large m this is positive and v tends to 1 uniformly. Put x-coordinate w/m, and consider Q((v/m)D) acting on g_m. For the main polynomial p_m(z)=z^m(1+z²), the coefficient formula (verified by expanding e^{wt/v}) is
\[
\frac{Q((v/m)D)p_m(w/m)}{m!(v/m)^m}
=\frac1{2\pi}\int_{-\pi}^{\pi}Q(e^{i\theta}) e^{-im\theta}
e^{(w/v)e^{i\theta}}\,[1+a_m^* v² e^{-2i\theta}]\,d\theta.
\]
Normalize by K=|J_0|/pi, a positive number comparable to H^-1/2. Off fixed saddle arcs the integrals divided by K and multiplied by H tend to zero uniformly on compact (delta,w) sets. At the positive saddle theta=pi/2+t, remove the factor Q(i)e^(-im pi/2)e^(i w/v). The remaining integral equals
\[
\int e^{\Phi(t)}
e^{(w/v)i(e^{it}-1)}[1-(1+\delta/H)e^{-2it}]dt.
\]
The product of the last two factors is
\[
-\delta/H+2it+(2-2i w/v)t²+O_K(|t|³+|t|/H).
\]
Integrate, divide by J0 and multiply by H. The error tends to zero by the absolute Gaussian moments; the limit is -delta+2i Z+2S(1-iw). At the negative saddle the coefficients are conjugate, with w retained as a complex variable. Consequently the real entire normalized family tends, locally uniformly in complex w and uniformly for compact real delta, to
\[
F_\delta(w)=\tfrac12\left[
e^{i(\phi+w)}(-\delta+A+B w)+e^{-i(\phi+w)}(-\delta+\bar A+\bar B w)
\right],\quad A=2iZ+2S,\quad B=-2iS.
\]
Crucially Im B=-2 Re S<0. We must establish this same limit for the actual growing-degree input, not just for a polynomial approximation.

## 5. Error transfer at the first nonzero saddle order

For any integer l>=-m, the monomial z^(m+l) contributes, after division by m!(v/m)^m K, the factor
\[
\frac{(m+l)!}{m!}(v/m)^l
  \frac{[t^{m+l}]Q(t)e^{wt/v}}{K}.
\]
Uniformly on fixed compact w,delta intervals, this is bounded by C^(1+|l|) for -m<=l<=0, using the unit-circle estimate and m^h(m-h)!/m!<=e^h for h=-l. For 0<=l<=m it is bounded by C^(1+l) using (m+l)!/(m!m^l)<=2^l. For l>m, use the anchored canonical product at i from Section 3 and |E_1(v)|<=exp(|v|²/2):
\[
|Q(t)|\le \exp(M|t-i|+(M/2)|t-i|²)\le \exp(Cm(1+|t|²)).
\]
Cauchy on radius sqrt((m+l)/m) for Q(t)e^{wt/v} gives a coefficient bound exp(C'(m+l))(m/(m+l))^((m+l)/2). Multiplying by the factorial ratio, bounded by (1+l/m)^l, by v^l and by 1/K=O(sqrt H), yields
\[
C_1^{1+l}(1+l/m)^{l/2}
\]
for l>m, increasing C_1 since H<=2m+1. These bounds also justify absolute application of the entire differential operator term by term, consistently with the minimal-type-symbol/finite-type-input Cauchy estimate of Section 3 of the Laurent-transfer manuscript.

Apply this weighted coefficient functional to E_m from Section 1. For negative indices use Cauchy on fixed r_0<(2C)^(-1); the Laurent error coefficients are O(Delta_m r_0^|l|). For nonnegative l use radius sqrt(l+1). The terms, apart from a fixed polynomial factor, are bounded by
\[
C_2^{1+l}\Delta_m e^{|b|\sqrt{l+1}+C\tau(l+1)}
  (1/(l+1)+1/m)^{l/2}.
\]
They sum to O(Delta_m) uniformly: for l,m sufficiently large the exponential base is less than 1/2, and finitely many smaller l are harmless. Thus the error after multiplying by H is o(1) because H<=2m+1 and Delta_m=o(1/m).

The remaining linear-tilt polynomial b z^(m+1)(1+z²) contributes the analogous integral, with bracket replaced by
\[
b\,\frac{m+1}{m}v e^{-i\theta}
 \left[1+\frac{(m+3)(m+2)}{m²}v² e^{-2i\theta}\right].
\]
On each saddle arc the inner bracket is O(|t|+1/H+1/m), since a_m^* v²=1+delta/H; outside the arcs there is exponential suppression. After division by K and multiplication by H the total is O(|b|(sqrt H+1+H/m))=o(1), from b²=o(1/m). We have therefore proved the actual convergence
\[
\frac{H Q((v/m)D)g_m(w/m)}{m!(v/m)^m K}\longrightarrow F_\delta(w)
\]
locally uniformly in w, uniformly for compact delta intervals. All normalizing factors are positive real and nonzero. Since Q differs from P(R\,\cdot) by a real exponential/scalar, the original dilation is mu=rho_m R v/m>0; the real exponential operator only translates the output. Multiplicities of real zeros and vanishing outputs transfer exactly.

## 6. Every nonhorizontal linear-envelope family has a robust real/nonreal transition

**Lemma.** Let a,b,c,d,phi be real with d!=0. The real entire family
\[
F_\delta(w)=(a-\delta+bw)\cos(\phi+w)-(c+dw)\sin(\phi+w)
\]
has a compact real delta interval and a fixed complex disk centered on the real axis on which the nonreal zero count differs at the endpoints, with no boundary zeros throughout and simple endpoint real zeros. Hence every sufficiently close locally uniform real continuous family has an identically zero member or a multiple real zero on that parameter interval.

Proof. Wherever cos(theta)!=0, theta=phi+w, zeros solve delta=J(w)=a+bw-(c+dw)tan(theta). Its real derivative has numerator
\[
D(w)=b\cos²\theta-d\sin\theta\cos\theta-(c+dw).
\]
This real analytic function tends to opposite infinities at the two ends of the real line. Hence it has at least one sign-changing real zero. If any such zero w0 has cos(theta0)!=0, then J has a strict local extremum there, of even finite order. Take a small complex disk centered at w0 where cos is nonzero and the only zeros of J-J(w0) and J' are w0. By Rouché, for sufficiently small eps>0 there are no boundary zeros for delta in [J(w0)-eps,J(w0)+eps], and the interior count is constant including multiplicities. At one endpoint there are exactly two simple real roots, at the other none, by local real monotonicity on the two sides of the strict extremum. All roots in the disk at the endpoints are simple (J' has no other zeros), so the nonreal count differs by two.

Otherwise every sign-changing D zero lies at cos(theta)=0. At such a point necessarily c+d w0=0, which identifies a unique w0. Put t=w-w0. The expansion is
\[
D(w0+t)=b\sin² t+d(\sin t\cos t-t)=b t²-(2d/3)t³+O(t^4).
\]
If b!=0 it cannot change sign there, a contradiction. Thus b=0. With s=sin(theta0)=+/-1 and delta0=a+d we have
\[
F_\delta(w0+t)/s=(\delta-\delta0)\sin t+d(\sin t-t\cos t).
\]
After extracting the common simple factor t away from delta0, the bracket has the form (sin t/t)[delta-delta0+d(1-t cot t)], where 1-t cot t=t²/3+O(t^4) near zero. The same small-disk argument gives two simple real roots of the bracket on one side and two nonreal roots on the other; the fixed root at t=0 is simple at both endpoints. Boundary nonvanishing throughout is obtained by Rouché on the disk against the delta0 member, whose isolated root has order three.

For any locally uniformly close real continuous family, boundary nonvanishing on the whole compact interval persists, and the endpoint counts persist by Rouché in disjoint small disks about endpoint roots, using conjugation and simplicity for real roots. Under the assumption of no multiple real root and no zero function, the number of nonreal zeros in the fixed disk is locally constant (Rouché at each parameter, symmetry at simple real roots, and no boundary crossings). The differing counts contradict this. This proves the lemma, including the possible exceptional common real root. It does not merely transfer a zero of a limiting discriminant.

## 7. Conclusion and classification

For the limit in Section 4, set a=Re A,b=Re B,c=Im A,d=Im B. The strict sign d<0 was proved from the record-density curvature. Apply the lemma to select its fixed compact parameter interval and disk. By Section 5 every sufficiently late actual normalized family has a multiple real zero or vanishes identically at some parameter. This violates the strict original Laguerre antecedent at a positive dilation. The bounded-H case was already covered by Laurent transfer, so **every admissible symbol is detected by the exact unmodified first A61 function**. The argument also proves the stated general growing-block criterion. It is not a solution for arbitrary S(A) inputs: nonreal defects may have no isolated finite blocks, no clustered growing-degree structure covering all m, or a much larger rescaled omitted-root mass. Those remain genuine open regimes.

The proof is analytic, with six supporting rational scalar identities checked in [SaddleCluster4.lean](SaddleCluster4.lean), blob 363286cd5a2bee6c7842e81716b4601e9f20b2d8, Lean 4.36.0-rc2 with --error=hasSorry and warnings-as-errors, axioms only propext, Classical.choice, Quot.sound. Neither the saddle asymptotics nor the complex zero-count transition is fully Lean-formalized. The bounded-H branch uses the prior exact Laurent theorem and its Cardon–de Gaston dependency; the dense branch is self-contained apart from standard canonical products, Cauchy estimates, Gaussian integration and Rouché. Independent mathematical reviews of all these claims and scoped novelty checks are requested.
