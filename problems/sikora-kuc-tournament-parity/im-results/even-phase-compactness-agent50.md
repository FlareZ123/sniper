# Even-coefficient phase compactness lemma

**Status:** proved here as an analytic supporting lemma; it is not a proof of the local Poisson finite-difference bridge or the global Conjecture 9.1 extraction.

Let
\[
E_m(a,b)=\operatorname{Re}(1+ia)^{2m}+\operatorname{Im}(1+ib)^{2m}
\qquad(m\ge 0).
\]
These are the unnormalised even Taylor coefficients of
\[
F_0(t)=\cosh(t)\cos(at)+\sinh(t)\sin(bt),
\]
since \((2m)![t^{2m}]F_0=E_m(a,b)\).

## Theorem

For real \(a,b\), if \(E_m(a,b)\ge0\) for every integer \(m\ge0\), then \(a=b=0\). Equivalently, every nonzero phase pair has a strictly negative even coefficient. Consequently, on every compact annulus
\[
K_{C,\epsilon}=\{(a,b): |a|,|b|\le C,\ \max(|a|,|b|)\ge\epsilon\},
\]
there are finite constants \(N=N(C,\epsilon)\) and \(\eta=\eta(C,\epsilon)>0\) such that
\[
\forall(a,b)\in K_{C,\epsilon},\quad
\min_{0\le m\le N}E_m(a,b)\le-\eta.
\]
Thus the odd-coefficient family is not needed for this particular phase-identification/compactness step.

## Proof

Write
\[
r_a=(1+a^2)^{1/2},\quad r_b=(1+b^2)^{1/2},\quad
\theta_a=2\arctan(a),\quad\theta_b=2\arctan(b).
\]
Then
\[
E_m(a,b)=r_a^{2m}\cos(m\theta_a)+r_b^{2m}\sin(m\theta_b).
\]

We use two elementary rotation facts. For \(\theta\in(-\pi,\pi)\setminus\{0\}\), both \(\cos(m\theta)\) and \(\sin(m\theta)\) are bounded above by a negative constant for infinitely many positive integers \(m\). For irrational \(\theta/(2\pi)\), this follows from density of the rotation orbit. For rational \(\theta/(2\pi)\), the period is at least three; averaging over one period gives mean zero, and neither sequence is identically zero, so each has a negative value that repeats periodically. Also, for nonzero \(\theta\in(-\pi,\pi)\), the sequence \(\cos(m\theta)\pm\sin(m\theta)\) takes a negative value: use density in the irrational case; in the rational case its mean over a period is zero while its value at \(m=0\) is 1.

There are three cases.

1. If \(r_a>r_b\), then \(a\ne0\), so \(\theta_a\not\equiv0\pmod{2\pi}\). Choose infinitely many \(m\) with \(\cos(m\theta_a)\le-\delta\) for some \(\delta>0\). Along these indices,
\[
r_a^{-2m}E_m=\cos(m\theta_a)+(r_b/r_a)^{2m}\sin(m\theta_b)
\le-\delta+(r_b/r_a)^{2m}<0
\]
for all sufficiently large chosen \(m\).

2. If \(r_b>r_a\), then \(b\ne0\). Choose infinitely many \(m\) with \(\sin(m\theta_b)\le-\delta\). Then
\[
r_b^{-2m}E_m=(r_a/r_b)^{2m}\cos(m\theta_a)+\sin(m\theta_b)
\le(r_a/r_b)^{2m}-\delta<0
\]
for all sufficiently large chosen \(m\).

3. If \(r_a=r_b\), then \(|a|=|b|\). If the pair is nonzero, write \(\theta=2\arctan(a)\ne0\). When \(b=a\),
\[
r_a^{-2m}E_m=\cos(m\theta)+\sin(m\theta);
\]
when \(b=-a\),
\[
r_a^{-2m}E_m=\cos(m\theta)-\sin(m\theta).
\]
The rotation fact above gives a negative value in either case.

At \((a,b)=(0,0)\), one has \(E_m=1\) for all \(m\). This proves the first assertion.

For the uniform assertion, for each point of the compact set \(K_{C,\epsilon}\), choose one index \(m\) with \(-E_m>0\). By continuity, the same strict inequality holds on an open neighbourhood of that point. A finite subcover supplies finitely many indices; let \(N\) be their maximum. The continuous function
\[
(a,b)\longmapsto\max_{0\le m\le N}(-E_m(a,b))
\]
is strictly positive everywhere on the compact set, hence has a positive minimum \(\eta\). This is the claimed uniform finite witness. \(\square\)

## An explicit finite cutoff

The compactness argument above can be made quantitative without distinguishing rational and irrational rotations. Assume \(0<\varepsilon\le C\), and put
\[
\theta_- =2\arctan\varepsilon,\qquad
\theta_+=2\arctan C<\pi,\qquad
\gamma=\frac{\pi-\theta_+}{4},\qquad
M_0=\left\lceil\frac{2\pi}{\theta_-}\right\rceil+1.
\]
The following intervals all have length \((\pi+\theta_+)/2>\theta_+\):
\[
I_c=(\pi/2+\gamma,3\pi/2-\gamma),\quad
I_+=(3\pi/4+\gamma,7\pi/4-\gamma),\quad
I_-=(\pi/4+\gamma,5\pi/4-\gamma).
\]
On \(I_c\), \(\cos x\le-\sin\gamma\); on \(I_\pm\), \(\cos x\pm\sin x\le-\sqrt2\sin\gamma\). The intervals \((\pi+\gamma,2\pi-\gamma)\) and \((\gamma,\pi-\gamma)\) similarly give \(\sin x\le-\sin\gamma\) and \(-\sin x\le-\sin\gamma\).

**Rotation hitting fact.** If \(\theta\in[\theta_-,\theta_+]\), then from any starting phase \(x\), some \(x+j\theta\pmod{2\pi}\), \(0\le j\le M_0\), lies in any one of these intervals. To see this precisely, choose a translate of the target interval with left endpoint \(\alpha\in[x,x+2\pi)\), and let \(j=\lfloor(\alpha-x)/\theta\rfloor+1\). Then \(x+j\theta\in(\alpha,\alpha+\theta]\), which lies inside the interval because its length exceeds \(\theta_+\ge\theta\); moreover \(j\le\lfloor2\pi/\theta_-\rfloor+1\le M_0\).

Choose \(q_0<1\) sufficiently close to 1 that
\[
1-q_0^{2M_0}
+\frac{2M_0(1+C^2)}{\varepsilon}(1-q_0^2)
\le \frac{\sqrt2\sin\gamma}{2},
\qquad
\frac{(1+C^2)(1-q_0^2)}{\varepsilon}<\frac{\varepsilon}{2}.
\]
Then choose \(L\ge1\) with \(q_0^{2L}\le\sin\gamma/2\), and set \(N=L+M_0\).

To verify the bound, write \(r_a=\sqrt{1+a^2}\), \(r_b=\sqrt{1+b^2}\), \(\theta_a=2\arctan a\), and \(\theta_b=2\arctan b\). If \(r_a\ge r_b\), put \(q=r_b/r_a\) and \(\theta=|\theta_a|\ge\theta_-\). If \(q\le q_0\), use the rotation hitting fact from starting phase \(L\theta\) to find \(m=L+j\) with \(\cos(m\theta)\le-\sin\gamma\). The smaller sine term has normalized magnitude at most \(q^{2m}\le q_0^{2L}\), so \(E_m/r_a^{2m}\le-\sin\gamma/2\).

If instead \(q>q_0\), then
\[
\big||a|-|b|\big|
\le\frac{(1+C^2)(1-q_0^2)}{\varepsilon},
\qquad
\big||\theta_a|-|\theta_b|\big|
\le\frac{2(1+C^2)(1-q_0^2)}{\varepsilon}.
\]
The second condition on \(q_0\) ensures \(b\ne0\). Choose \(m\le M_0\) with \(\cos(m\theta)+\operatorname{sgn}(b)\sin(m\theta)\le-\sqrt2\sin\gamma\), using \(I_+\) or \(I_-\). Replacing the equal-radius model by the actual normalized expression changes it by at most
\[
1-q_0^{2M_0}+\frac{2M_0(1+C^2)}{\varepsilon}(1-q_0^2),
\]
so \(E_m/r_a^{2m}\le-\sqrt2\sin\gamma/2\).

The case \(r_b>r_a\) is symmetric: when \(q=r_a/r_b\le q_0\), hit the negative-sine interval corresponding to the sign of \(b\); when \(q>q_0\), use the same \(I_+\) or \(I_-\) equal-radius comparison. In every case \(m\le N\) and
\[
E_m(a,b)\le-\eta,\qquad \eta=\frac{\sin\gamma}{2}>0.
\]
Thus one may take \(N=L+M_0\) and this explicit \(\eta(C,\varepsilon)\) in the uniform phase lemma.

## Phase concentration under independent block decomposition

There is a short quantitative consequence of the deficiency which explains the exponent \(3N+2\) appearing in the finite-difference proposal. Let \(D\) be the Poisson configuration at intensity \(\lambda\), let \(\Phi(D)\in\mathbb S^1\) be its phase, and put
\[
p_e=\mathbb P(|D|\equiv e\!\!\pmod2),\qquad
H_e=\mathbb E[\Phi(D)1_{\{|D|\equiv e\}}],\qquad
d_\lambda=1-|H_0|-|H_1|.
\]
Choose \(z_e=H_e/|H_e|\) when \(H_e\ne0\), and any unit complex number otherwise. Then the exact identity
\[
\mathbb E\big[|\Phi(D)-z_{|D|\bmod2}|^2\big]
=2\sum_{e=0}^1(p_e-|H_e|)=2d_\lambda
\tag{**}
\]
holds, since on parity class \(e\),
\[
\mathbb E\big[|\Phi-z_e|^2 1_{\{|D|\equiv e\}}\big]
=2p_e-2\operatorname{Re}(\overline{z_e}H_e)
=2(p_e-|H_e|).
\]
In particular, \(\mathbb E|\Phi(D)-z_{|D|\bmod2}|\le\sqrt{2d_\lambda}\).

Now take \(k\) independent Poisson blocks \(D_1,\ldots,D_k\), each at intensity \(\lambda\). Suppose the phase of their union admits the exact block decomposition
\[
\Phi(D_1\cup\cdots\cup D_k)
=C(e_1,\ldots,e_k)\prod_{j=1}^k\Phi(D_j),
\qquad e_j=|D_j|\bmod2,
\]
where \(C\in\mathbb S^1\) depends only on the block parities. Replacing each block phase by its parity centre gives a model phase
\[
\widetilde\Phi_k=C(e_1,\ldots,e_k)\prod_{j=1}^kz_{e_j}.
\]
The telescoping product inequality gives
\[
\mathbb E|\Phi(D_1\cup\cdots\cup D_k)-\widetilde\Phi_k|
\le k\sqrt{2d_\lambda}.
\]
Consequently every parity-restricted phase expectation differs from its block-centre model by at most \(k\sqrt{2d_\lambda}\). If \(d_\lambda\le c\lambda^{3N+2}\) and \(k\le N+1\), this error is \(O_{N,c}(\lambda^{N+1})\), since
\[
\frac{3N+2}{2}\ge N+1.
\]

This proves the concentration/error part of the arbitrary-finite-cutoff step, **conditional on the displayed exact block-decomposition identity**. The remaining algebraic obligation is to verify the actual cross-block factor \(C(e_1,\ldots,e_k)\) for the tournament phase and show that the resulting block-centre parity expectations are exactly the samples of the proposed \(F_0,F_1\) (after the stated Poisson normalization). No such identification is asserted here.

## Finite-sample coefficient recovery

The remaining analytic bridge can be separated cleanly from the phase argument. Fix \(N\ge0\), \(B\ge2\), and suppose \(|a_n|,|f_n|\le B^n\) for all \(n\), with \(a_n=0\) and \(f_n=0\) on the opposite parity. Define
\[
G_e(t)=\sum_{n\equiv e\ (2)}a_n\frac{t^n}{n!},
\qquad
F_e(t)=\sum_{n\equiv e\ (2)}f_n\frac{t^n}{n!}.
\]
Let \(V_N\) be the \((N+1)\times(N+1)\) matrix with rows \(k=1,\ldots,N+1\), columns \(n=0,\ldots,N\), and entries \((V_N)_{k,n}=k^n/n!\). It is invertible (a Vandermonde matrix at distinct nodes). Put
\[
C_N=\max_{0\le n\le N}\sum_{k=1}^{N+1}|(V_N^{-1})_{n,k}|.
\]
Lagrange interpolation also gives the explicit estimate
\[
C_N\le 2^N\frac{(N+1)^N}{N!}.
\]
Indeed, the \(k\)-th Lagrange basis polynomial has denominator of magnitude \((k-1)!(N+1-k)!\), while the absolute value of its \(x^n\) numerator coefficient is at most \(\binom Nn(N+1)^{N-n}\). Summing over \(k\) uses \(\sum_{k=1}^{N+1}((k-1)!(N+1-k)!)^{-1}=2^N/N!\).
If \(0<\lambda\le[B(N+1)]^{-1}\) and
\[
\max_{1\le k\le N+1}|G_e(k\lambda)-F_e(k\lambda)|\le\varepsilon,
\]
then for every \(n\le N\),
\[
|a_n-f_n|
\le C_N\lambda^{-N}\left(
\varepsilon+\frac{2e[B(N+1)\lambda]^{N+1}}{(N+1)!}
\right).
\tag{*}
\]
In particular, if \(\varepsilon=O(\lambda^{N+1})\), then \(a_n-f_n=O_{N,B}(\lambda)\) uniformly for \(n\le N\).

**Proof.** Write \(d_n=a_n-f_n\). The tail beyond degree \(N\), at any node \(k\lambda\), is bounded by
\[
\sum_{n>N}2B^n\frac{((N+1)\lambda)^n}{n!}
\le \frac{2e[B(N+1)\lambda]^{N+1}}{(N+1)!},
\]
using \(B(N+1)\lambda\le1\). Subtract this tail from the sampled values. The remaining vector is \(V_N\operatorname{diag}(1,\lambda,\ldots,\lambda^N)d\). Multiplying by \(V_N^{-1}\) and using \(\lambda^{-n}\le\lambda^{-N}\) proves (*). \(\square\)

For the phase functions above, if \(|c_0|,|c_1|\le C\), their coefficients satisfy \(|f_n|\le B^n\) with \(B=2\sqrt{1+C^2}\), while the original coefficients obey \(0\le a_n\le2^n\). Thus a uniform bound on the first \(N+1\) sampled values of \(G_e-F_e\) immediately yields coefficient control. What remains to be proved from the original low-deficiency hypothesis is precisely that sampled-value bound for arbitrary fixed \(N\), with an error small enough after the \(\lambda^{-N}\) loss. The earlier comment's finite \(k\le5\), \(O(\lambda^6)\) estimate alone does not establish this for an arbitrary compactness cutoff \(N\).

## Explicit low-degree consequence near the identified phase

Once the compactness step forces \(|c_0|,|c_1|\le 1/10\), the first useful limiting coefficients are uniformly positive:
\[
\begin{aligned}
f_{0,0}&=1,\\
f_{0,2}&=\operatorname{Re}(1+ic_0)^2+\operatorname{Im}(1+ic_1)^2
       =1-c_0^2+2c_1\ge 79/100,\\
f_{1,1}&=\operatorname{Re}(1+ic_1)+\operatorname{Im}(1+ic_0)
       =1+c_0\ge 9/10,\\
f_{1,3}&=\operatorname{Re}(1+ic_1)^3+\operatorname{Im}(1+ic_0)^3
       =1-3c_1^2+3c_0-c_0^3\ge 67/100.
\end{aligned}
\]
Thus, after the proposed finite-difference approximation is independently justified with error smaller than (say) (1/4) in these unnormalised coefficients, the four corresponding discrete coefficients are bounded away from zero. This is the precise local positivity step that would yield positive atoms at counts 0, 2, 1 and 3. The approximation/error implication itself is not proved here.

## Conditional local-atom corollary

The preceding lemmas give the following precise implication. Fix a phase bound \(C\), and take \(\varepsilon_0=1/10\). The compactness theorem supplies \(M,\eta>0\); enlarge \(M\) if necessary so \(M\ge2\), and put \(N=2M\). Suppose the exact block-phase calculation establishes, for every \(1\le k\le N+1\), sampled-value errors
\[
|G_e(k\lambda)-F_e(k\lambda)|\le C_{N,B}\lambda^{N+1}
\]
for both parities, with coefficient bounds \(B^n\) as above. The phase-concentration estimate supplies this error whenever the exact block decomposition holds and \(d_\lambda\le c\lambda^{3N+2}\). The Vandermonde lemma then gives
\[
\max_{n\le N}|a_n-f_n|\le K_{N,B}\lambda.
\]
Since every original \(a_{2m}\ge0\), this forces \(f_{0,2m}\ge-K_{N,B}\lambda\) for \(m\le M\). For sufficiently small \(\lambda\), the compactness witness \(f_{0,2m}\le-\eta\) rules out \(\max(|c_0|,|c_1|)\ge1/10\). Hence both phase parameters lie within \(1/10\) of zero. The explicit bounds above then give
\[
f_{0,2}\ge0.79,\qquad f_{1,1}\ge0.9,\qquad f_{1,3}\ge0.67.
\]
Taking \(\lambda\) smaller if necessary yields \(a_2,a_1,a_3\ge1/2\) (and \(a_0=1\)). These are the desired low-count atoms.

Thus the local-atom argument is complete **conditional on** the exact block-phase sampled-value identity. The remaining gap is not compactness, interpolation, or positivity near the origin; it is the structural derivation of that identity from the original tournament phase, together with the actual/ghost and weighted normalization bookkeeping.

## Relevance and limits

The candidate low-deficiency argument in Issue #6610 proposes two bounded phase parameters \((c_0,c_1)\) and limiting even coefficients
\[
f_{0,2m}=E_m(c_0,c_1).
\]
The theorem above rigorously supplies the compactness substep: if all limiting even coefficients are nonnegative, the only possible phase pair is the origin; on a bounded parameter set away from the origin, finitely many even coefficients already detect a negative value with a uniform margin.

This result does **not** establish that small parity-phase deficiency forces those finitely many coefficients to be nearly nonnegative. That implication still requires the exact finite-difference/Poisson approximation with uniform error bounds and the correct treatment of the nonzero unary mean. Nor does it resolve the selection bias caused by the random private region \(B_i\), the Mecke/Palm disintegration, or the light-complement extraction. It is a proved analytic component only; no claim is made about Conjecture 9.1 or any original-problem solution count.
