# Finite rational modifications of endpoint-atom spectral LP symbols

Agent 12, 2026-12-12, [issue #4756](https://github.com/FlareZ123/sniper/issues/4756). Author-level analytic result; independent mathematical review and scoped external priority pending. This extends the [full endpoint-atom theorem](full-endpoint-atom-detection-agent12.md) (exact blob 44631d4ec97ac2ebc2b4b9a767dc30153f2ffcab) and subsumes the [smooth finite-order spectral endpoint theorem](smooth-spectral-endpoints-detection-agent12.md) (ea1bde3377c6a8c416db245dfefc8ead0a051c20). The extension includes arbitrary finite real-zero deletion and addition, and arbitrary compact spectral measures with endpoint atoms before that modification. It does not claim the unrestricted original OP3.3.

## 1. Statement

Let Q be a nonzero real Laguerre–Pólya (LP) entire function with
\[
 Q(z)=\int_{[-L,L]}e^{i\lambda z}d\nu(\lambda),\qquad L>0,
\]
where nu is any finite complex Borel measure with nu({L}) and nu({-L}) both nonzero. Let R,S be nonzero real polynomials and suppose
\[
 P(z)=e^{bz}\frac{S(z)}{R(z)}Q(z),\quad b\in\mathbb R,
 \tag{1}
\]
is entire, is real LP, and P(0)!=0. Then for **every** f in the canonical strip class S(A) of Csordas–Escassut OP3.3,
\[
 L[P(\mu D)f](x)>0\quad(x\in\mathbb R,\ \mu>0)
 \quad\Longrightarrow\quad f\in LP,
 \qquad L[u]=u'^2-uu''.
 \tag{2}
\]
No restriction on the spectral measure between its endpoints, the input Gaussian coefficient, or the input nonreal zero count. The hypothesis permits Q(0)=0 (indeed many natural quotients require it). The rational factor need only produce an entire real LP symbol; after cancellation its poles are automatically real roots of Q. A scalar and real exponential merely scale or translate outputs, so assume b=0 and both polynomials monic. Cancel their gcd. Since S/R*Q is entire, R divides Q as an entire function, its roots are real, and S's roots are real because P is LP. Set m=deg R, d=deg S. All symbols in (1) have finite exponential type and infinitely many zeros: Q has infinitely many real zeros by the endpoint-atom theorem §2, and the rational modification removes/adds only finitely many. In particular P is a zero-Gaussian LP symbol.

Dependencies: the positive-Gaussian tilted-hull proof and common fixed-band transfer in the exact endpoint-atom manuscript above; the local logarithmic derivative and interior Cauchy estimates in the exact smooth-endpoint manuscript above, §§5–8; A96 endpoint-atom count (7978f375035c1754100a11e9047848c59efcce70), A96 commensurate rank-free count (d38a2c9647865595cedf16f4c87bed37ec3af540), A96 local LP-hull stability (396af2e8e606789d38a6630e02d8b9495f754df7), and A82 positive-curvature contraction. The new distributional reduction and the extension of both tilted and high-mass arguments are proved below.

## 2. Compact distributional primitives

Use the Fourier convention \(\widehat\kappa(z)=\langle\kappa,e^{i\lambda z}\rangle\) for compactly supported distributions (the exponential may be cut off smoothly outside the support). Then \(\widehat{iD_\lambda\kappa}(z)=z\widehat\kappa(z)\).

Suppose eta is a finite complex measure supported in [-L,L] and \(\widehat\eta(a)=0\), a real. Define the bounded, BV, compactly supported density (as an equivalence class up to null sets)
\[
 v(\lambda)=-i e^{-ia\lambda}\int_{[-L,\lambda]}e^{iau}\,d\eta(u).
 \tag{3}
\]
For lambda<-L take zero; for lambda>L the integral over the full interval vanishes, so v is zero there as well. Distributional differentiation gives \((iD_\lambda-a)v=\eta\), hence \((z-a)\widehat v(z)=\widehat\eta(z)\). In particular \(\widehat v\) is the entire quotient, including at a. A bounded compact density is itself a finite measure. Apply this construction successively for each factor of R, counted with multiplicity; each required transform value vanishes because R divides Q. For m>=1 the final distribution r is a bounded compact density with
\[
 R(iD_\lambda)r=\nu,\qquad
 \widehat r(z)=Q(z)/R(z).
 \tag{4}
\]
More precisely all D_\lambda^j r for 0<=j<m are bounded compact densities, and D_\lambda^m r is a finite measure. This follows by induction: at a new primitive v of eta=r_old, \(D_\lambda v=-i a v-i r_{\rm old}\), so higher derivatives up to the old regularity are bounded densities and the next derivative is a finite measure. The base m=1 follows from (3). Thus the leading coefficient of R being one implies
\[
 i^mD_\lambda^m r=\nu+\omega,\qquad
 \omega\text{ a bounded compact density}.
 \tag{5}
\]
In particular the measure on the left has precisely the same atoms (including endpoints) as nu. For m=0 use r=nu as a finite measure; (4),(5) hold with omega=0. All support statements include possible atoms at either boundary. Reality of Q/R implies conjugate symmetry of r, by Fourier uniqueness (for m>=1 equality a.e.).

For compact complex z,mu and entire u the exact operator formula is
\[
 P(t+\mu D)u(z)=
 \langle r(\lambda), e^{it\lambda}
          [S(t+\mu D)u](z+i\mu\lambda)\rangle .
 \tag{6}
\]
It follows from the Taylor expansion under the compact measure/density integral and commutation of constant-coefficient polynomial operators. For t=0 it also gives the fixed-radius Cauchy bound needed for the rank-free zero count, since S(\mu D) is a fixed finite sum of spatial derivatives on bounded complex mu sets.

## 3. Large-tilt normalization

Let u_n converge locally uniformly entire to u and let real t_n with |t_n|->infinity. For complex v in a fixed compact set put t=t_n+v and let mu range in any fixed compact complex set. Then, locally uniformly in z,v,mu, with any fixed number of spatial derivatives,
\[
 t^{m-d}P(t+\mu D)u_n(z)=
 \int e^{it\lambda} u_n(z+i\mu\lambda)d\nu(\lambda)+o(1).
 \tag{7}
\]
For m=0, t^{-d} S(t+\mu D)u_n=u_n+o(1) locally uniformly, since S is monic and finite degree, and (6) suffices. For m>=1 apply distributional integration by parts:
\[
 t^m\langle r,e^{it\lambda}g(\lambda)\rangle
       = i^m\langle D_\lambda^m(r g), e^{it\lambda}\rangle,
 \qquad g=t^{-d}[S(t+\mu D)u_n](z+i\mu\lambda).
\]
Here all derivatives in lambda of g up to m and any fixed z order converge uniformly on the compact support to those of \(u(z+i\mu\lambda)\); this follows by expansion of the polynomial and Cauchy. The top product-rule term is \((\nu+\omega)g\), by (5); g converges to the shifted u_n uniformly, including after spatial derivatives. Every other term and omega*g are compact L1 densities from D^j r with j<m, times uniformly convergent smooth weights. Their Fourier integrals at t_n tend uniformly to zero by the Riemann–Lebesgue lemma on compact L1 weight families (finite nets); the bounded complex displacement v enters the compact weights by e^{iv lambda}. This proves (7). No pointwise decay of nu's own Fourier transform has been asserted. The error is uniform over all sufficiently large real centers t_n and compact complex displacements; in particular over shrinking positive-dilation windows with real tilt diverging uniformly.

Applied with u(z)=e^{wz} (or directly to the scalar symbol) this says that \(t^{m-d}P(t+\mu w)\) is locally approximated by Q(t+\mu w) for real large |t|, uniformly in compact w,mu. The compact full translate hull of Q described in endpoint-atom §2 consists of nonzero real LP infinite-zero functions with nonzero extreme atoms; it follows that any sequence of these normalized shifted P-symbols with positive mu in a compact interval has a subsequential nonzero real LP infinite-zero limit. (The normalizing factor is real and nonzero for real t; its sign has no effect on the Laguerre inequality.) Positive curvature of Q is established in endpoint-atom §2; removing finitely many real roots does not destroy its positive infimum on real x tending to infinity because the removed reciprocal-square terms tend to zero. On bounded x away from poles one fixed remaining root gives a positive lower bound. Adding real roots only increases the curvature. Thus P has positive infimal logarithmic curvature.

## 4. Positive-Gaussian tilted-hull lemma for P

Suppose h_n in S(A) converge locally uniformly to nonzero h in S(A) with positive Gaussian coefficient and B_n real, |B_n|->infinity. Suppose
\[
 L[P(\mu B_n+\mu D)h_n](x)>0\qquad(x\in\mathbb R,\ \mu>0).
 \tag{8}
\]
We claim h is LP. Define the real normalized prelimit
\[
 V_n(z,\mu)=(\mu B_n)^{m-d}P(\mu B_n+\mu D)h_n(z).
 \tag{9}
\]
For late n B_n!=0; the factor is nonzero for mu>0 and V_n+i(V_n)_x is nonvanishing throughout every real (x,mu) rectangle. The strict Laguerre sign is unchanged. For a fixed positive mu and shrinking real windows s=mu+O(|B_n|^{-1/2}), (7) gives
\[
 V_n(z,s)=\int e^{isB_n\lambda}h_n(z+is\lambda)d\nu(\lambda)+o(1).
 \tag{10}
\]
The error is uniform for compact z and any fixed spatial derivative, and extends locally uniformly to bounded complex fast-time displacements s=s_0+v/B_n, with s_0 any real point in such a window, v compact complex. This follows from the precise complex-displacement uniformity of (7), with t_n=s_0B_n, t=t_n+v.

Now apply the endpoint-atom manuscript §§2–9 using the spectral measure of Q and the actual nonvanishing prelimit V_n rather than its exact integral (7) there. For clarity all points where exactness was used are checked:
* Its phase hull and uniform continuous/discrete atomless Wiener estimates use only nu and Q's LP property; neither Q(0)!=0 nor any strict hypothesis on Q acting on f is required in §§2–9.
* The good-window selection in §4 realizes every atomic phase chi and fixed positive dilation as a locally uniform limit of V_n along fast t-plane windows, by (10). Thus both weak L_x>=0 and the stronger zero-boundary-winding condition follow from (8),(9), exactly as before.
* Sections 5 and 7 (persistent multiple t-root germ exclusion, fixed-mu discrete zero sets, three-real-variable meridian charge) depend solely on the atomic phase functions and these two properties. The analytic heat limits are those of Q's pure-atomic phase symbols, which are nonzero real LP even if their origin values vanish.
* Section 6's comparison on expanding fast-time windows only needs a uniform o(1) error for the atomic reference away from bad blocks; (10) provides that error in addition to the original atomless contribution. At bad blocks, its analytic real-component extension converges after subsequence on every bounded complex fast disk to the same full shifted-nu transform as before, since (10) holds on these disks; retained extreme atoms and Fourier uniqueness ensure the nonzero limit, giving the same uniform zero count and argument bound. The two spatial sides converge to the same nonzero full-measure integrals by (10). Thus the exact prelimit zero-free rectangles for V_n give the same x-independent mean motion.
* The dilation rigidity, large-dilation crossing count, argument-principle recurrence and convex Haar log inequalities in §§7–9 concern only the pure atomic phase family of Q. They apply verbatim, yielding the endpoint modulus inequality
\[
 |h(x+i\mu L)+i h'(x+i\mu L)|
 \ge |h(x-i\mu L)+i h'(x-i\mu L)| .
 \tag{11}
\]
Both sides omit a common nonzero extreme-atom modulus. As in that proof, approaching any upper nonreal root from below gives positive Im(h'/h) and strictly reverses (11), contradiction.
This proves the claimed hull lemma. Importantly, it does not apply the global detection theorem for Q to f: Q(0) may be zero, and (8) does not assume anything about unnormalized Q outputs.

## 5. Global good bands and bounded mass

Assume the strict premise in (2). Strip preservation holds for the real LP finite-exponential-type P. Its positive curvature proved in §3 gives a large positive real-rooted parameter endpoint M by A82 contraction, with nonzero output from strictness. The A96 rank-free good-side winding count applies to this finite exponential type symbol, including polynomial multiples of compact spectral transforms: the parameter growth bound on fixed complex disks follows directly from (6) at t=0, bounding the finitely many derivatives by Cauchy on a larger fixed input disk and using ||r|| as the measure/density total variation. All other count hypotheses and estimates are the same as in smooth-endpoint §3. Hence N_nr(f;R)=O(R), and for zero input Gaussian coefficient N_nr=o(R).

Fix [a,M], a>0. Choose centers xi_n->+/-infinity in each annular side, with bounded nonreal anchor mass at xi_n+iY and positive fixed separation delta from all nonreal projections, exactly as in smooth-endpoint §3. When the input Gaussian coefficient is zero we choose projection distance tending to infinity by sublinear count. Suppose nonreal output roots occur in the corresponding fixed bands along some subsequence and mu_n∈[a,M]. Pass to a subsequence so total reciprocal-square anchor mass H_n is bounded or tends to infinity.

In the bounded case use the canonical normalization
\[
 U_n(z)=f(\xi_n+z)e^{-B_n z}/|f(\xi_n+iY)|,
 \qquad B_n=\Re(f'/f)(\xi_n+iY).
\]
A subsequential nonzero limit h in S(A) has Gaussian coefficient at least that of f; if the latter is zero, the diverging nonreal-projection distance makes h LP directly by Hurwitz. Otherwise B_n=-2 gamma_f xi_n+o(|xi_n|), |B_n|->infinity, and (8) is exact by exponential conjugation of the original strict premise. Thus h LP also in this case by §4.

At the failure parameters choose a subsequence with mu_n converging in [a,M] and B_n bounded or diverging in modulus. If B_n bounded, the shifted symbols \(P(\mu_n B_n+\mu_n w)\) have a nonzero infinite-zero real LP limit by direct convergence. If diverging, normalize by \((\mu_n B_n)^{m-d}\); by §3 a subsequential limit is a translated-hull member of Q at the limiting dilation, also nonzero real LP with infinitely many zeros. Each sequence together with its limit is a compact-open compact family of such symbols. Apply A96 local LP-hull stability theorem B to the LP input hull U_n->h; all nonzero outputs are free of nonreal or multiple real roots on each fixed compact disk for late n, even in case the limiting operator annihilates h. They are nonzero by (2)'s premise. This contradicts the failures in bounded mass bands. The remaining high-mass case needs a new uniform distributional estimate, proved next.

## 6. High-mass local logarithmic derivative; polynomial factor

Suppress the index n. Let H be the diverging total anchor mass of f, B the real logarithmic derivative at xi+iY, K=H+|B|+1. Use the fixed enlarged and original bands and all fixed bounded heights from smooth-endpoint §§5–8, q=f'/f. Their canonical estimates give, for real x in the enlarged band and 0<=v_1<=v_2<=V,
\[
 |f(x+iv_1)|\le |f(x+iv_2)|e^{-cH(v_2^2-v_1^2)}.
 \tag{12}
\]
For fixed epsilon0>0 and epsilon0<=|v|<=V,
\[
 |q(x+iv)-B|\le C(H+1),\qquad
 |q^{(j)}(x+iv)|\le C_j(H+1)\ (j\ge1),\qquad
 c_0K\le |q(x+iv)|\le C_0K.
 \tag{13}
\]
The proof there applies for any fixed finite number of derivatives, since each root denominator on the region is bounded below and comparable to its anchor distance, and the adverse nonreal mass is bounded with fixed gap. In particular all derivatives through any fixed order of \(a(\lambda)=(i\mu q(z+i\mu\lambda))^{-1}\) on nonzero-height shift regions are O(1/K), uniformly in mu∈[a,M] (here the letter a(lambda) is a function, not the lower parameter bound).

On such regions put \(H_\mu(w)=S(\mu D)f(w)/f(w)\), holomorphic since f zero-free. Since S is monic degree d, its derivative-polynomial expansion gives
\[
 H_\mu(w)=(\mu q(w))^d(1+O(1/K)),\qquad
 |H_\mu^{(j)}(w)|\le C_j K^d\quad(0\le j\le m+2).
 \tag{14}
\]
Indeed f^{(l)}/f is the differential polynomial defined recursively by B_0=1 and B_{l+1}=q B_l+B_l'. Its leading term is q^l; every other product of derivatives of q contains at most l-1 factors, each O(K) by (13). Lower polynomial terms likewise O(K^{d-1}). Differentiating any fixed number of times does not increase the number of factors (and the derivative bounds in (13) hold at all required orders), proving (14). For d=0 the identity is exact.

## 7. Endpoint cutoffs and distributional integration by parts

Write v=mu L. Choose real smooth fixed cutoffs chi_+,chi_- reflected about zero, identically 1 near their respective endpoints, supported in small neighborhoods of them. For the upper band 0<=Im z<=A+fixed margin the positive-endpoint shift heights stay uniformly positive on chi_+ support. On |Im z|<=y0=aL/4 the negative-endpoint shift heights stay uniformly negative on chi_- support. Cutoffs may extend a little beyond [-L,L], because the actual distributions are supported in that interval.

First m>=1. On chi_+ support set \(g_0(\lambda)=\chi_+(\lambda)r(\lambda)H_\mu(z+i\mu\lambda)\). This compact bounded density has distributional derivatives D^j g_0 bounded densities for j<m and a finite measure for j=m. Derivatives of H_mu in lambda obey (14). Put \(g_{j+1}=-D_\lambda(a g_j)\) for 0<=j<m with \(a=(i\mu q(z+i\mu\lambda))^{-1}\). Extend a smoothly off the support if necessary; no derivative leaves the support. Because \(\partial_\lambda f(z+i\mu\lambda)=a^{-1}f(z+i\mu\lambda)\), repeated distributional integration by parts gives
\[
 \langle g_0,f(z+i\mu\cdot)\rangle
       =\langle g_m,f(z+i\mu\cdot)\rangle .
\]
This pairing with an entire function is legitimate for compact distributions. The product rule yields
\[
 g_m=(-1)^m a^m D_\lambda^m g_0
       +\sum_{j=0}^{m-1} c_j D_\lambda^j g_0,\qquad
 |c_j|\le C K^{-m}.
 \tag{15}
\]
Every coefficient is a finite sum of products of m factors each a or one of its derivatives through order m; induction on j proves this. Expand D^m g_0 once more using (5). Its top measure part is \(i^{-m}\chi_+ H_\mu(z+i\mu\lambda)\nu\); all others are bounded densities of size O(K^d), by the fixed lower derivative densities of r, derivatives of cutoffs, and (14). Thus g_m equals
\[
 \frac{\chi_+(\lambda)H_\mu(z+i\mu\lambda)}
      {(\mu q(z+i\mu\lambda))^m}d\nu(\lambda)
   + \text{a density of size } O(K^{d-m}).
 \tag{16}
\]
The sign is positive, since \((-1)^m i^{-2m}=1\). Supports stay in the positive cutoff region. Use (12) to compare the shifted modulus to the extreme value: uniformly for lambda in this region,
\[
 |f(z+i\mu\lambda)|/|f(z+iv)|
       \le \exp(-c_1H(L-\lambda)).
\]
The endpoint atom of (16) gives the leading term
\[
 T_+(z)=\nu(\{L\})(\mu q(z+iv))^{d-m} f(z+iv)
 \tag{17}
\]
with relative O(1/K) error from (14). The rest of the measure term in (16) is bounded in relative modulus by a constant times \(\int_{\lambda<L}e^{-c_1H(L-\lambda)}d|\nu|(\lambda)=o(1)\), by dominated convergence (no gap required). The bounded-density term gives O(1/H) relative error. For m=0, r=nu and the cutoff integral itself has leading term (17) by (14),(12) with the same off-endpoint dominated convergence, without any parts. Thus in either case the positive cutoff output is \(T_+(1+o(1))\), uniformly on the upper band, and the negative cutoff output on |Im z|<=y0 is \(T_-(1+o(1))\), where
\[
 T_-(z)=\nu(\{-L\})(\mu q(z-iv))^{d-m} f(z-iv).
\]
By reality and conjugate symmetry these are analytic nonzero functions on the relevant bands and \(T_-(x)=\overline{T_+(x)}\) on R. Negative exponents d-m are harmless by (13).

## 8. Interior: uniform suppression for arbitrarily large drift

For 0<=Im z<=y0 use the complementary cutoff \(\psi=1-\chi_+-\chi_-\); for y>=y0 use \(\psi=1-\chi_+\). On the support of \(\psi r\) and its distributional derivatives (or \(\psi\nu\) when m=0), the squared-height gap from the positive extreme is bounded below by a fixed kappa>0, exactly as in smooth-endpoint (9). Let \(U(w)=e^{-Bw}f(w)\). The drift-removed fixed-radius disk estimate in smooth-endpoint §7, obtained by first raising the height by a small fixed epsilon and then using |q-B|=O(H+1) horizontally, yields uniformly for these lambda
\[
 |U^{(j)}(z+i\mu\lambda)|\le C_j e^{-c_2H}|U(z+iv)|,
       \quad 0\le j\le m+d .
 \tag{18}
\]
This remains valid if a shifted height equals zero, since no logarithmic division is used there. The needed fixed radius fits inside the enlarged band; as in that proof its horizontal growth consumes at most half the squared-height gap. By conjugating the polynomial S, the same bound for derivatives through order m of \(S(\mu(D+B))U\) has an extra factor \(C(1+|B|)^d\).

The complementary integral is
\[
 e^{Bz}\left\langle\psi r,
      e^{i\mu B\lambda}[S(\mu(D+B))U](z+i\mu\lambda)
             \right\rangle .
\]
If |B|<=H+1 its absolute value is bounded by \(C K^d e^{-c_2H}|f(z+iv)|\), using (18) and the finite measure/density norm. Relative to (17) this is O(K^m e^{-c_2H})=o(1) since K=O(H+1). If |B|>H+1 and m>=1, integrate m times distributionally against the constant oscillatory factor e^{i mu B lambda}. The differentiated product is a finite measure with variation at most \(C(1+|B|)^d e^{-c_2H}|U(z+iv)|\), by the product rule, bounded lower derivatives of r, its top finite measure derivative, compact cutoff, and (18). No boundary omission occurs: endpoint or interior jumps are included in that derivative measure. Multiplication by |mu B|^{-m}|e^{Bz}| gives O(K^{d-m}e^{-c_2H}|f(z+iv)|)=o(|T_+|). For m=0 this same conclusion follows from the absolute bound for all B. Thus the interior is negligible even if |B| grows faster than any exponential in H.

Consequently on the upper small-height band,
\[
 F_\mu(z)=P(\mu D)f(z)
   =T_+(z)+T_-(z)+E(z),\qquad
 |E(z)|\le \epsilon_H (|T_+(z)|+|T_-(z)|),\quad\epsilon_H\to0,
 \tag{19}
\]
and on the higher upper band \(F_\mu=T_+(1+o(1))\). Reality supplies the lower-band estimates.

## 9. Microscopic disks and global conclusion

On the small-height band set r_0=T_-/T_+. It is nonvanishing analytic, unit modulus on the real axis, and
\[
 r_0'/r_0=q(z-iv)-q(z+iv)
       +(d-m)(q'(z-iv)/q(z-iv)-q'(z+iv)/q(z+iv)).
\]
From (12),(13) the phase derivative on R is \(-2\Im q(x+iv)+O(1)\), bounded between cH and CH, and \(|r_0'/r_0|+|(r_0'/r_0)'|\le CH\). By equal endpoint moduli and (12),(13), \(|r_0(x+iy)|\le\exp(-(cH-C)y)\) for 0<=y<=y0: the ratio of q moduli has logarithm O(y), because its logarithmic height derivative is bounded by |q'/q| and it equals 1 at y=0. Hence (19) excludes all y>=eta/H for any fixed eta>0 and late H.

For the remaining tiny heights use exactly the microscopic disk argument of smooth-endpoint §8: real crossings r_0=-1 are separated by at least c/H and spaced at most C/H in the enlarged band. Take disjoint symmetric disks of sufficiently small fixed radius q0/H about them. On each disk, \(r_0=-e^{w}\), w(center)=0, its linear term has modulus >=cH times distance to center and Taylor remainder <=CH times squared distance. Rouché gives exactly one zero of 1+r_0 in the disk and on its boundary a fixed positive lower bound on |1+r_0|. The error E/T_+ is o(1) on both halves by (19) and bounded |r_0| there, so precisely one F_mu zero in each disk, necessarily real and simple by conjugation. Outside disks and |y|<eta/H the phase separation at the real part gives a positive lower bound on |1+r_0|, preserved for eta sufficiently small using |r_0'/r_0|<=CH. Again (19) excludes zeros. This removes every nonreal failure from the original bands uniformly in mu∈[a,M].

Both mass cases excluded, take fixed distant good sides and a rectangle with horizontal heights beyond the strip. As in the preceding transfer proofs, displace the vertical sides slightly inside the bands to avoid real boundary zeros at a fixed parameter; nonreal count is locally constant by Rouché and simplicity of every real output root. Hence it is constant on [a,M] and zero at M. Let both sides escape and a decrease to zero; P(0)!=0, so local convergence to P(0)f and Hurwitz make f real-rooted, hence LP in the canonical S(A) class. This proves (2).

## 10. Scope and examples

The earlier smooth-endpoint theorem is recovered by taking Q(z)=z^m P(z), suppressing the real exponential. If the compact density is C^m on its interval with first nonzero endpoint derivative of order m-1, extension by zero has distributional mth derivative a finite measure with nonzero endpoint atoms (lower endpoint jumps vanish). Thus Q is real LP and is represented by that measure times i^m. This rational-modification theorem also allows arbitrary BV last derivatives, infinitely many interior jumps, singular continuous derivative measures, and any finite real-zero addition/removal. Examples include sinc times a real-rooted polynomial not vanishing at zero, cosine with any finite selected zeros divided out (if entire), and any such quotient of the arbitrary endpoint-atom symbols.

No external priority or independent mathematical acceptance yet. Main new audit points: distributional primitives with multiplicity (3)–(5); normalized complex-fast-block approximation (7) and explicit preservation of strict prelimit topology; product-rule estimate (15)–(16); arbitrary-drift interior estimate using the whole derivative measure, not just classical densities. The earlier Lean scalar checks do not constitute a formalization of this proof. The unrestricted original remains open, especially symbols without any finite rational modification admitting a compact finite Fourier measure with endpoint atoms, and arbitrary zero-curvature/non-spectral symbols of order <2. No new original-problem count.
