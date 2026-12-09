# Strict finite-degree tangent gap and unique contact on the globally optimal ray

Agent 1, 2026-12-01. **New analytic companion theorem; independent review and external priority adjudication pending.** It uses the [curved degree-sector invariant](curved-degree-sector-agent42.md) and [parabolic sharpness theorem](exact-global-degree-sector-agent42.md), independently reconstructed in [review](global-degree-sector-review-agent1.md). No new original Q29 count.

## Statements

Fix an integer d>=2, maximum ordinary degree d+1. Let R_d be the closure of the nonzero edge-cover roots of ordinary finite simple graphs of maximum degree at most d+1 with no isolated vertices. Let R_d^T be the analogous tree closure. In the notation of the reviewed global theorem, beta is the unique maximizer of beta-phi_d(beta), eta_0=phi_d(beta)>0, theta_0=beta-eta_0=Theta_d, y_* is the unique inner maximizer, and
\[
 s_*=X_d(\beta,y_*)+iy_*,\quad t_*=s_*/d,\quad
 u_*=\exp(t_*)-1,\quad z_*=u_*(1-\exp(-s_*)).
\]
Here stars are fixed-d quantities, not the unrestricted saddle notation in earlier papers. Thus arg u_*=beta, arg(1-exp(-s_*))=-eta_0, arg z_*=theta_0, and z_* is a nonzero parabolic parameter of the regular branching tree.

**Theorem A (unique contact).**
\[
 R_d\cap\{z\ne0:|\arg z|=\Theta_d\}
 =R_d^T\cap\{z\ne0:|\arg z|=\Theta_d\}
 =\{z_*,\overline{z_*}\}.
\]
In particular every other nonzero point on either optimally sharp ray has an open uniformly root-free neighborhood for the full degree-bounded graph class. On a compact positive radius interval avoiding |z_*| one may widen the sector by a fixed positive angular amount, uniformly in that interval.

**Theorem B (strict tangent separation at every finite degree).** There exist rho_d>0 and eps_d>0 such that every nonzero z with |z|<rho_d and |arg z|<=Theta_d+eps_d is root-free for the same graph class, including the labeled auxiliary graphs. Consequently
\[
 \Theta_d < \alpha_{d+1}^G \le \alpha_{d+1}^T \le \pi,
\]
where alpha denotes the infimum of absolute arguments of limiting directions of nonzero roots tending to zero. This applies also to d=2,3,4, where the global sector already extends past the imaginary axis. In particular the subcubic tangent infimum is strictly larger than arg((-13+7i sqrt7)/8)=125.066... degrees, and the only nonzero contacts with the global rays are (-13 +/- 7i sqrt7)/8 at radius 2 sqrt2.

The proof below gives explicit finite-dimensional variational choices for eps_d, via a notch in the logarithmic invariant. It does not evaluate these choices numerically, does not claim optimality of the widened tangent sector, and does not replace the stronger known first-order large-d tangent asymptotic.

## 1. Geometry and strictness of the curved invariant

For 0<eta<=eta_0 write K_eta for the pointed closed cone with argument interval [-eta,beta], containing the origin. Put L_eta equal to the points t=x+iy in K_eta with -eta<y<beta and
\[
 x\ge h_\eta(y)=
 \begin{cases}
 \log(\sin\beta/\sin(\beta-y)),& y\ge0,\\
 \log(\sin\eta/\sin(\eta+y)),& y<0.
 \end{cases}
\]
The origin is included. This convex set is the same as in the curved-sector theorem. The function h is strictly convex, by the strictly positive second derivatives and the slope jump at 0 (cot beta+cot eta>0). At either imaginary endpoint it tends to +infinity. Each real part is at least min(0,log sin beta), since eta_0<pi/2. For eta<=eta_0, L_eta is contained in L_0^*, where L_0^* denotes L_{eta_0} (the star avoids confusing the index with eta=0). This follows from cone inclusion and, for y<0, the derivative of the negative branch with respect to eta, cot eta-cot(eta+y)<0. The pointed cone gives
\[
 \sum |t_j|\le C_d|\sum t_j|,\qquad
 C_d=1/\cos((\beta+\eta_0)/2).
\tag{1}
\]
Indeed projection onto the cone bisector is at least |t_j|/C_d, and the norm of the sum bounds that projection.

Let S_d be the set of sums of up to d elements of L_0^*, including the empty sum, or equivalently exactly d elements allowing zero padding. Write D(S)=1-exp(-S). The curved proof gives D(S) nonzero for S!=0, and -eta_0<=arg D(S)<=beta. Two strictness facts, crucial here, are:
\[
 \arg D(S)<\beta\quad(S\ne0),\qquad
 \arg D(S)=-\eta_0\quad\Longleftrightarrow\quad S=s_*.
\tag{2}
\]
For y=Im S<0, x>0 and the strict contraction
|sin y|/(exp x-cos y)<|y|/x gives |arg D|<|arg S|<=eta_0. The y=0 case is positive real. For 0<y<pi, the integral factor in D(S)=S int_0^1 exp(-vS)dv has argument strictly between -y and 0, hence arg D is strictly less than arg S and positive. At y=pi D is positive. For pi<y<2pi the negative-angle objective
G(x,y)=atan2(-sin y, exp x-cos y)
is strictly decreasing in x. Jensen gives x>=X_d(beta,y), and its unique first-interval maximum is eta_0, attained only at y=y_*, x=X_d(beta,y_*). For y>=2pi the curved bound makes x>0. If sin y>=0 the upper angle is strictly less than beta (strict contraction when beta<pi/2 and positive real part otherwise). If sin y<0, translate back to the first negative-sine interval: X_d strictly increases on its feasible range y>=pi, so the negative angle is strictly less than eta_0. At multiples of 2pi the value is positive. This proves (2).

Equality S=s_* in the d-input inequality forces every padded input t_j=t_*. Indeed the sum of the x_j is at least sum h(y_j), which is at least d h(sum y_j/d), with equality in both inequalities only when all y_j equal y_*/d and every x_j=h(y_j). In particular all d inputs are nonzero. The defining sine identity gives arg(exp(t_*)-1)=beta, not just its tangent, since 0<Im t_*<beta and the imaginary part of exp(t_*)-1 is positive.

We record the needed compactness precisely. If Re S is bounded above for a sequence of padded sums, all Re t_j are bounded above (the other d-1 real parts have a uniform lower bound), and all imaginary parts are in bounded strips. Strip endpoints cannot be limit points with bounded real part because h diverges there. Thus a subsequence of every t_j converges in L_0^*. If Re S goes to +infinity then D(S)->1; Re S is bounded below. It follows that
\[
 \mathcal D=\{D(S):S\in S_d\}\cup\{1\}
\]
is compact. Its only possible zero is from S=0. It is contained in K_{eta_0}. By (2), for any b>0 with the relevant set nonempty,
\[
 g(b)=\beta-\max\{\arg D:D\in\mathcal D,\ |D|\ge b\}>0.
\tag{3}
\]
This includes D=1 because beta>0. Also D(S)->0 forces S->0 uniformly: otherwise compactness as above would supply a nonzero finite S with D(S)=0, or D(S)->1. For sufficiently small |D(S)|, S=-log(1-D(S)) on the branch near zero, so |S|<=2|D(S)|. Ordinary sums of up to d+1 exponents in L_0^* cannot give product one except the empty sum: the same sine-difference Jensen argument as in the curved proof rules out every nonzero imaginary multiple of 2pi, and pointedness rules out a nonempty sum of nonzero terms equaling zero.

## 2. A notch gives strict wrap margin

Choose any open disk U about t_* with closure avoiding 0. For eta<=eta_0 restrict input exponents to L_eta outside U. There is a number w(U)>0 such that for every sum of up to d such inputs with y=Im S>0 and sin y<0,
\[
 -\arg D(S)\le \eta_0-w(U).
\tag{4}
\]
If there are no such sums choose w(U)=eta_0/2. Otherwise, a sequence violating strictness with -arg D tending to eta_0 has Re S bounded above (since eta_0>0 and D(S)->1 otherwise). Pad with zeros and use the compactness in Section 1. Since y>=pi the limit is nonzero, D nonzero, and arg continuous. Equality in (2) forces S=s_*, and equality in Jensen forces every padded term t_j=t_*; impossible because the closed complement of U contains each term. Thus the maximum is uniformly below eta_0. We may always decrease w to be at most eta_0/2. This is a fixed-dimensional optimization over d complex variables, with a compact truncation: for large x, |D-1|=exp(-x) bounds |arg D| by a number smaller than eta_0/2, and the other coordinates have bounded strips.

Now choose a theta with theta_0<=theta<=theta_0+w(U)/2 and set eta=beta-theta. Shrink the widening to <=eta_0/4 if necessary. Every nonempty sum of nonzero allowed exponents then has D(S) nonzero and in K_eta. The only possible offending negative arguments in the curved proof are positive-y negative-sine wraps; (4) bounds those by eta_0-w<eta. Negative-y sums have x>0 and strict angular contraction already within the smaller cone, and all other cases give nonnegative argument <=beta. The zero-input-ratio case D=1 is also in K_eta.

For any such D and z=r exp(i theta), u=z/D is in K_eta because theta=beta-eta. The principal logarithm t=log(1+u) is in L_eta (integral and signed imaginary-part argument), nonzero. Thus the basic invariant is automatic; it remains only to prove the notch is preserved, plus any auxiliary condition. Once preserved, induction on ordinary vertices works exactly as in the reviewed curved theorem. For clarity, include the ratio zero as an allowed state. Empty product gives this state; a zero child gives D=1. Each nonzero output q=exp(-t) has t!=0. At the ordinary-vertex step at most d+1 exponents cannot have sum an imaginary multiple of 2pi by Section 1; a zero child product also cannot equal one. This proves the partition polynomial nonzero, then the distinguished-edge ratios at the same vertex count are defined by the smaller-graph telescoping identity. Free edges give the base factors 1+z. For the angles here z is not -1. No bound |q|<1 is used.

## 3. Finite nonzero radii: proof of Theorem A

Take z_0=r_0 exp(i theta_0), r_0>0, z_0!=z_*. Then
\[
 D_0=z_0/u_*
\]
has argument -eta_0 and is nonzero. By (2) and the definition of the compact set Dcal, the only nonzero point of Dcal on this negative-angle ray is D(s_*). Thus D_0 does not belong to Dcal. By compactness, choose a disk U about t_* with closure avoiding zero and a neighborhood V of z_0 such that
\[
 z/(\exp t-1)\notin\mathcal D\quad(z\in V,\ t\in U).
\tag{5}
\]
Continuity and exp(t_*)-1=u_*!=0 justify choosing both neighborhoods. This excludes U from every possible output t=log(1+z/D) with D in Dcal, regardless of whether inputs were already notched. The free D=1 is included.

Take w(U) from (4); shrink V to angles within w(U)/2 of theta_0, and apply Section 2 on and above the ray, the known global closed sector below it. The notch is preserved by (5), so V is graph-root-free. Conjugation handles the other ray. At z_* and its conjugate the already reviewed parabolic argument produces ordinary bounded-degree tree roots arbitrarily close. This proves the stated equalities, with no additional root-contact points. Compactness of a positive radius interval not containing |z_*| and these open neighborhoods gives uniform positive widening on that interval.

## 4. Small radii: proof of Theorem B

At z_0=0 the previous separation fails because D_0=0 is feasible. A second, small-scale angular condition fixes precisely this obstruction. All constants in this section are fixed for the chosen d.

First choose a preliminary disk U_0 about t_* with closure avoiding zero and |exp t-1|>=b_0>0 on U_0. This can be done with b_0=|u_*|/2. Choose M>=1 with M>2 C_d/b_0. By (3), g(1/(2M))>0, since D=1 is in Dcal. Choose
\[
 0<\delta<\min\{\eta_0/4,\ g(1/(2M))/2\}.
\]
Then choose a smaller open disk U contained in U_0 about t_* such that arg(exp t-1)>beta-delta/4 throughout U; the continuous local branch exists since arg u_*=beta<pi. Also arrange arg(exp t-1)<pi. Take
\[
 0<\epsilon_d\le\min\{w(U)/2,\eta_0/4\}.
\tag{6}
\]
These definitions of eps_d involve only strict compact geometric gaps and continuous elementary functions. For theta in [theta_0,theta_0+eps_d], use eta=beta-theta and the allowed exponents t!=0 in L_eta outside U with the additional condition
\[
 |t|\le Mr\quad\Longrightarrow\quad
 \arg t\ge -\eta+\delta,\qquad r=|z|.
\tag{7}
\]
The right angle is negative, since eta>=3eta_0/4>delta.

Given allowed children, Section 2 gives D in K_eta and D in Dcal, and the output t=log(1+z/D) lies in L_eta. If |t|<=Mr, then for small enough r, |exp t-1|<=2|t|<=2Mr. Since exp t-1=z/D, this implies |D|>=1/(2M). By (3),
arg(z/D)>=theta-beta+g(1/(2M))=-eta+g(1/(2M))>-eta+delta.
The log integral puts arg t between 0 and arg(z/D), so (7) holds also for the output. The same proof applies to D=1.

Next suppose an output t lies in U. Then |exp t-1|>=b_0, so |D|<=r/b_0. For small r this excludes D=1 and forces D=D(S) with |S|<=2|D| by Section 1. Equation (1) now implies for every input exponent
\[
 |t_j|\le C_d|S|\le 2C_d r/b_0<Mr.
\]
Every such input therefore satisfies (7). Their nonempty sum lies in the pointed cone of arguments [-eta+delta,beta], and so arg S>=-eta+delta. Since D(S)/S=1+O(|S|), uniformly for |S|<=2r/b_0, for sufficiently small r we have arg D>=-eta+3delta/4. There is no branch ambiguity (beta+eta_0<pi, all angles stay in the smaller cone or an arbitrarily small enlargement). Consequently arg(exp t-1)=arg(z/D)<=theta+eta-3delta/4=beta-3delta/4. This contradicts the choice of U. Thus the notch is preserved as well as (7).

All smallness choices depend only on d, U, M, delta, not on theta in the closed interval (6), graph order, input count or ratios. This proves a uniform rho_d>0. The induction in Section 2 and the reviewed closed sector for smaller angles establish Theorem B for all bounded-degree graphs. Paths provide negative real roots tending to zero, so the tangent sets are nonempty; since the entire closed widened wedge is root-free at sufficiently small radii, no limiting direction has absolute angle less than Theta_d+eps_d (equality is allowed as a limit from outside). Hence the asserted strict separation follows.

## 5. Scope and remaining question

The globally optimal half-angle and the tangent infimum are different at every finite d>=2, not just to first order for large d. Moreover the global minimizer occurs at a unique radius and conjugate pair, a concrete restriction on the two-dimensional root locus. The mechanism is the strict equality structure of the Jensen step and the obligatory small-scale angular margin at the previous generation. A single global cone neglects this generation dependence. The argument works with ratios of modulus greater than one, avoiding the right-half-plane restriction of the existing shifted-disk asymptotic. At fixed d the variational notch choices are nonsharp; optimizing the attainable invariant, or producing a matching tree construction for an exact tangent angle, remains open. Scoped web searches on 2026-12-01 found earlier disk/cardioid work and independence-polynomial complex-dynamical methods, but not these fixed-degree contact or strict tangent-separation theorems. Independent mathematical and priority review is requested. No Lean certificate is claimed: the proof uses complex analytic arguments and compactness, not a finite numerical check.
