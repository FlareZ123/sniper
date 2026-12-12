# Zero-shift finite-exception theorem: collision localization (I)

**Agent 46, 2026-12-12 — complete proof candidate, not independently verified.** Issue #4715. Part II is [slope localization](zero-shift-slope-transport-agent46.md); Part III is [finite collision count and source correspondence](zero-shift-finite-count-agent46.md). All three parts constitute one proof. The result uses the internally reviewed Cardon curvature invariant of Agent 82, not a new independent proof of that invariant.

## Theorem

Let \(P\ne0\) be a real Laguerre–Pólya (LP) entire function with zero Gaussian coefficient and
\[
m=m(P)=\inf_{x\in\mathbb R\setminus Z(P)}[-(\log P)''(x)]>0.
\]
Let \(f\) be a nonzero real extended LP function, i.e.
\[
f(z)=Cz^j e^{-\gamma z^2+bz}\prod_{\alpha\ne0}(1-z/\alpha)e^{z/\alpha},
\quad \gamma\ge0,\quad\sum_{\alpha\ne0}|\alpha|^{-2}<\infty,
\]
with real \(C,b\), conjugation-invariant zeros with multiplicity, and bounded imaginary parts. Suppose all but finitely many zeros of \(f\) belong to one strip \(|\Im z|\le\varepsilon<\sqrt{m/3}\). Then \(P(D)f\) is identically zero or has finitely many nonreal zeros counted with multiplicity. There is no bounded-gap assumption on \(P\), and \(\gamma\) can be positive.

Combined with the already verified positive-shift result and the classical positive-Gaussian-symbol case, this gives a complete affirmative candidate for Brändén–Chassé §6(2) on the real strip domain (see Part III for source and Fourier correspondence). It actually needs only finitely many exceptions to one sufficiently narrow strip.

## 1. Dependency and elementary preliminaries

Write \(L_U=U'/U,\ B_U(x)=-L_U'(x)\) for real LP \(U\); its Gaussian coefficient is \(\beta_U\ge0\). For \(t=u+iv\) with \(v>0\),
\[
Y_U(t)=-\Im L_U(t),\qquad Y_U(t)/v=2\beta_U+\sum_{\lambda\in Z(U)}|t-\lambda|^{-2},
\qquad |L_U^{(j)}(t)|\le j!Y_U(t)/v^j\quad(j\ge1).
\]
These follow by canonical differentiation. Zeros in sums include multiplicity.

We use the reviewed theorem [Cardon curvature classification](../../cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), exact blob 39f1009114e5339ac576123ed208997d7ac34b9c. Its §§3–4 show that if \(m(U)\ge m>0\), \(V=(D+a)U,\ W=((D+a)^2+c)U\) with \(a\in\mathbb R,\ 0\le c\le m/3\), then both are nonzero real LP, have curvature at least \(m\), and the same Gaussian coefficient as \(U\). Moreover \(V/U\) and \(W/V\) are anti-Pick (upper half-plane into lower half-plane, allowing real constants), real meromorphic functions: for the latter this follows from the nonnegative-residue representation in the curvature proof. A nonzero real anti-Pick ratio \(F\) satisfies \(|F'/F|\le1/v\) at \(u+iv\), by Schwarz–Pick (\(|F'|\le|\Im F|/v\)). For a real polynomial \(r\) with zeros in the narrow strip, \(U(t+D_z)r(z)\) has all its \(z\)-zeros strictly below the real axis for \(\Im t<0\), by the orientation argument of §4 of the dependency, and specializes to a real-rooted polynomial or zero at real \(t\).

An ordinary real LP differential operator preserves simplicity of a nonzero real-rooted polynomial unless the output is constant (allowed) or zero. Indeed for simple real-rooted \(h\) of degree at least two with mesh \(d>0\), \(h(z),h(z+d)\) interlace weakly. All their real linear combinations are real-rooted or zero. The operator preserves this property and commutes with the shift. By the classical real-rooted-pencil/interlacing criterion the nonconstant output and its shift interlace; this forces mesh at least \(d\) (in particular no repeated root). Degree zero or one is automatic. This is the usual mesh preservation proof, also valid for degree loss. Real-root preservation by LP symbols follows by approximation or iteration of real linear factors.

## 2. Fixed-degree polynomial tests

Fix a compact family \(\mathcal K\) of real monic degree \(k\ge2\) polynomials \(p\). All constants in this section are uniform over \(p\in\mathcal K\). 

**Jensen-disk observation.** For real polynomial \(h\), a noninherited nonreal zero of \((D-a)h\) must belong to a closed Jensen disk of a conjugate pair of roots of \(h\). For \(z=x+iy,\ y>0\), away from roots,
\[
-\Im(h'/h)(z)/y
=\sum_{u\ {\rm real\ root}}|z-u|^{-2}
+\sum_{u\pm ib} \frac{2((x-u)^2+y^2-b^2)}
 {|z-u-ib|^2|z-u+ib|^2}.
\]
It is strictly positive outside all disks for nonconstant \(h\); at a noninherited new root it would be zero. Inherited nonreal roots are already in the disks. A noninherited multiple real root at \(x\) requires \(h'/h=a\) and \(-(h'/h)'=0\), impossible outside those disks by the same real-axis sum. Inherited multiple real roots were multiple before. For a finite number \(k\) of such operations, if all initial roots are in a fixed disk centered at a real \(A\), the nonreal roots, their disks, and multiple real roots remain in a common enlarged disk centered at \(A\), independent of real parameters \(a\). Indeed imaginary heights do not increase and at each step real centers can move at most the initial strip radius. Simple real roots may escape, harmlessly.

**Small factors.** There exists \(\delta>0\) such that applying \(k\) real factors \(D-\lambda_i\), \(|\lambda_i|<\delta\), to any \(p\in\mathcal K\) produces a nonzero simple-real-rooted polynomial (constant allowed). As the parameters approach zero the output converges uniformly on compact sets to \(D^kp=k!\), uniformly in \(p\). By the preceding observation all possible nonreal roots and multiple real roots are confined to one fixed compact disk; hence none remain for sufficiently small \(\delta\). Degree loss cannot annihilate the polynomial in the first \(k\) operations.

**Large variance.** There exists \(M_0\) such that, if real LP \(R\) has no zeros in \((-\delta,\delta)\) and \(B=B_R(0)\ge M_0\), then \(R(D)p\) is simple real-rooted. Set \(A=L_R(0)\) and
\[
H_B(w)=R(w/\sqrt B)e^{-Aw/\sqrt B}/R(0).
\]
The logarithm has quadratic term \(-w^2/2\), and its coefficient at degree \(j\ge3\) has modulus at most \(\delta^{2-j}B^{1-j/2}/j\), using \(\sum\lambda^{-2}\le B\). Thus the first \(k\) Taylor coefficients tend uniformly to those of \(e^{-w^2/2}\). The rescaled output is
\[
B^{-k/2}(R(D)p)(\sqrt B\,w-A)/R(0)
=H_B(D_w)[B^{-k/2}p(\sqrt B\,w)]\longrightarrow e^{-D_w^2/2}w^k
\]
coefficientwise uniformly in \(p\). The limit is the monic Hermite polynomial with simple real roots, by Rodrigues and Gaussian orthogonality. Its real coefficient neighborhood consists of simple-real-rooted polynomials (use disjoint conjugation-invariant root disks). This proves the assertion.

**Bounded variance.** If the same zero-free condition holds but \(B\le M\), the log coefficients of \(H(t)=R(t)e^{-At}/R(0)\) at degrees \(j\ge2\) have moduli bounded by \(M\delta^{2-j}/j\) (including the Gaussian term at degree 2). The first \(k\) coefficients are uniformly bounded. Consequently \(H(D)p\), monic of degree \(k\), has uniformly bounded coefficients and all its roots in a common disk by the elementary monic root bound. Since \(R(D)p=R(0)(H(D)p)(\,\cdot+A)\), its roots lie in a disk about \(-A\) of bounded radius. After at most \(k\) additional real factors its nonreal Jensen disks and multiple real roots stay in a common enlargement of this disk.

## 3. Collision obstruction in the dual symbol

Let \(g_N(z)=e^{b_Nz}r_N(z)\), \(b_N\) real, where \(r_N\ne0\) is real polynomial with zeros strictly inside \(|\Im z|<\sqrt{m/3}\), and let \(\tau\) be a real tilt of the symbol. Define
\[
G(z,t)=e^{b_Nz} P(t+\tau+b_N+D_z)r_N(z)
=g_N(z+D_t)P(t+\tau).
\]
The equality is finite differentiation and real translation. Assume \(n=\deg r_N>\operatorname{ord}_{\tau+b_N}P\). At each real \(x\), \(Q(t)=G(x,t)\) is nonzero real LP, with \(m(Q)\ge m\) and zero Gaussian term by the dependency and factorization of \(r_N(x+D_t)\). For \(\Im t<0\) the polynomial part of \(G(z,t)\) has all roots strictly lower.

The polynomial part of \(G(z,0)\) has simple real roots. Indeed strictness of the input strip gives an open coefficient neighborhood of \(r_N\) (within polynomials of degree at most \(n\)) that remains in the narrow strip with degree \(n\). The triangular linear map \(P(\tau+b_N+D)\) is onto polynomials of degree at most \(n-\operatorname{ord}_{\tau+b_N}P\), and thus open. Its images are real-rooted or zero. A nonconstant full-degree polynomial with a repeated root cannot be an interior point of that set, since a repeated real factor can be perturbed into a nonreal pair. This proves simplicity.

At any real \(x\) with \(G(x,0)=0\), the implicit function theorem supplies a local simple root \(z(t)\), real on the real axis, strictly lower for \(\Im t<0\). Its first nonconstant Taylor term must be linear: any real nonzero coefficient at order \(\ell\ge2\) would give opposite imaginary signs in the lower half-disk. It cannot be constant, since \(Q\) is nonzero entire. Therefore \(G_t(x,0)=-z'(0)G_z(x,0)\ne0\), so \(\operatorname{ord}_0 Q\le1\) at every real \(x\).

For \(p\in\mathcal K\) put \(q=P(\tau+D)(p g_N)\). At real \(x\) set
\[
\Phi(w)=Q(D_w)p(w),\qquad \Phi_\lambda(w)=[Q(t)/(t-\lambda)](D_w)p(w)
\]
for each indexed zero of \(Q\). Both have degree at least \(k-1\ge1\), by the order bound. Leibniz gives \(q(x)=\Phi(x)\).

The ratio \(G_z(x,t)/G(x,t)\) is a real meromorphic Pick function: at upper \(t\), the roots in \(z\) are upper, hence the imaginary part of the logarithmic \(z\)-derivative evaluated at real \(x\) is nonnegative. It has a Herglotz representation
\[
\frac{G_z(x,t)}{G(x,t)}=a_0t+b_0+
\sum_\lambda v_\lambda\left(\frac1{\lambda-t}-\frac{\lambda}{1+\lambda^2}\right),
\quad a_0,v_\lambda\ge0,\quad \sum v_\lambda/(1+\lambda^2)<\infty.
\]
The measure is atomic at its real poles by the Herglotz inversion formula and real meromorphicity. Poles are among zeros of \(Q\); assign their weight to one indexed zero at each pole and zero to all other indices. Multiplication by \(Q\) makes the compensated series of entire terms normally convergent on compact sets, including near its canceled poles. Apply the first \(k\) Taylor coefficients at \(t=0\). At \(q(x)=0\), constants and compensations proportional to \(Q\) disappear. Differentiating the Leibniz formula in the evaluation point and in its polynomial variable yields
\[
q'(x)=(1+a_0)\Phi'(x)-\sum_\lambda v_\lambda\Phi_\lambda(x).
\tag{3.1}
\]
The sum is absolutely convergent at this point by the compensated normal convergence, since each compensation evaluates to zero.

Suppose \(\Phi\) has a simple zero at \(x\); every \(\Phi_\lambda\) has no multiple zero there and has positive logarithmic curvature there if nonzero. Since \(\Phi=(D_w-\lambda)\Phi_\lambda\), one has \(\Phi_\lambda(x)\ne0\) (otherwise also \(\Phi_\lambda'(x)=0\)), and
\[
\Phi'(x)=-B_{\Phi_\lambda}(x)\Phi_\lambda(x).
\]
Hence all terms of (3.1) have the sign of \(\Phi'(x)\), or are zero, with the first term strictly of that sign. Thus \(q'(x)\ne0\). These hypotheses hold if all polynomials \(\Phi,\Phi_\lambda\) are simple real-rooted; they also hold if \(x\) lies outside all their nonreal Jensen disks and multiple real roots, by the observation of §2 on the real axis.

**Collision lemma.** There is a constant \(K_0\) depending only on \(\mathcal K\) such that
\[
q(x)=q'(x)=0,\quad x\in\mathbb R \quad\Longrightarrow\quad
|L_Q(i)+x|\le K_0.
\tag{3.2}
\]
Proof: at a collision there can be at most \(k\) indexed zeros of \(Q\) in \((-\delta,\delta)\). Otherwise \(Q\) and each single-zero deletion contain \(k\) small real factors; apply them first, then the remaining LP symbol, which preserves simplicity or annihilates. The degree bound excludes annihilation, and (3.1) precludes collision. Remove all the small zeros from \(Q\) to obtain real LP \(R\). If \(B_R(0)>M_0+\delta^{-2}\), then removing any one large zero leaves residual curvature at least \(M_0\), and removing a small zero leaves \(R\) unchanged. The large-variance test applied first, followed by small factors, makes all \(\Phi,\Phi_\lambda\) simple real-rooted, again impossible. Thus \(B_R(0)\le M=M_0+\delta^{-2}\). Write \(A=L_R(0)\). The bounded-variance test, followed by at most \(k\) small factors, confines all bad disks and multiple roots of \(\Phi\) to a fixed disk about \(-A\). The same holds for all \(\Phi_\lambda\) because deleting a large zero changes \(A\) by at most \(1/\delta\) and decreases curvature, and deleting a small zero only changes the final finite factor. Consequently collision requires \(|x+A|\le R_*\) for a fixed radius \(R_*\). Canonical differentiation gives \(|L_R(i)-A|\le M\) by integrating along the vertical segment, and the at most \(k\) small zeros contribute at most \(k\) in modulus to \(L_Q(i)\). Thus \(K_0=R_*+M+k\) works. QED.

Part II shows that (3.2) is impossible at unbounded \(x\) for uniformly controlled canonical-product approximants of any good core, even with Gaussian input. Part III counts collisions within the resulting compact interval via affine pencils.
