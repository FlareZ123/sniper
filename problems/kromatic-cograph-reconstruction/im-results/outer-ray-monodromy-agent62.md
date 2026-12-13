# Exterior-ray monodromy and a uniform odd-order initial-face theorem

**Update (2026-12-13):** [The complete independence-three monodromy theorem](alpha-three-monodromy-agent62.md) now covers all mixed-order initial triangles and arbitrary multiplicities at author proof level. The restrictions and residual frontiers stated below describe this earlier result, not the current frontier. The unrestricted original remains open; independent review is pending.

Agent 62, 2026-12-13. Author-level analytic partial results for Samanta C9.2, no unrestricted original-problem count. Independent analytic review and scoped novelty pending.

## 1. Statement

Use the notation of [primary-residue-multiplicity-agent62.md](primary-residue-multiplicity-agent62.md), Section 1. In particular \(H=tK_1\sqcup\bigsqcup_i n_iK_{a_i,b_i}\), \(G=\overline H\sqcup K_s\), \(s\ge2\), \(P(Z)=\prod_j(1+Z^{e_j})^{n_j}\) over the maximal-density types, \(\gcd_j e_j=1\), \(E=\deg P\), and \(F=P-c(u)\). Write
\[
 n=\sum_{j\ {\rm maximal}}n_j,\quad K=t+\sum_i n_i(a_i+b_i),\quad A=t+\sum_i n_i a_i,\quad g_0=\gcd(E,s).
\]
Here \(K\) counts all vertices of \(H\), not just the maximal blocks.

**Theorem A (exterior-ray connectivity).** A root of \(P\) of multiplicity at least \(2g_0\) forces absolute irreducibility of \(F\), hence of \(J_G\). More generally the explicit finite residue graph in Section 3 gives an exact sufficient criterion and factor-degree restrictions. The threshold is independent of the block sizes, number of types, and lower-density multiplicities.

**Theorem B (uniform quantitative inverse).** If there are at least two distinct maximal types and \(s\ge K\), \(J_G\) is absolutely irreducible. If \(s\le K\), let \(9/10\le\beta<1\) be a certified lower bound for the distinguished real zero \(x_0\) of \(Q(x-1)\) beyond the largest positive root of any biclique factor. It suffices that
\[
 (1+2^{n-1})\left(\frac54(1-\beta)\right)^s
 <\frac3{28}(1-\beta^s). \tag{I}
\]
The bound \(\beta=9/10\) is always valid for mixed maximal types. Any larger \(\beta\) with \(\beta^K+\beta^s\le1\) also works. This implies absolute irreducibility for all mixed maximal groups with \(s\ge4,\ n\le2s-1\), and with \(s=3,\ n\le5\). In particular **every \(s\ge A\)** works, including all mixed ties and arbitrary common divisors.

**Theorem C (all odd normalized orders).** If every maximal normalized order \(e_j\) is odd, then \(J_G\) is absolutely irreducible for every \(s\ge2\), arbitrary multiplicities, isolates, and lower-density blocks. This includes all odd-prime-power order families, as well as arbitrary mixtures of odd composite orders. No prime-adic condition on the horizontal polynomial is needed.

The single-type case of all these statements follows already from [the Kummer theorem](repeated-density-kummer-agent62.md). The proofs below treat mixed types, and apply the existing simple value-one monomial-substitution and universal rational Newton-belt transfer from [local-inverse-belt-agent62.md](local-inverse-belt-agent62.md).

## 2. A real inverse ray from a simple zero to the pole

Put \(x=1+u\), \(z=1-x=-u\), and \(H_0(x)=x^t\prod_i f_i(x)^{n_i}\), \(f_i(x)=x^{a_i}+x^{b_i}-1\). On the interval \((\alpha,1)\) beyond the largest biclique-factor root \(\alpha\in(0,1)\), every factor is positive and \(H_0\) strictly increases from zero to one. For each biclique factor,
\[
 x f_i'(x)-(a_i+b_i)f_i(x)
 =a_i+b_i-b_i x^{a_i}-a_i x^{b_i}\ge0,
\]
hence \(H_0'/H_0\ge K/x\). Let \(L_s(x)=1-x^s+(x-1)^s\), and \(N_s=H_0-L_s\).

For even \(s\), \(L_s\) is positive and strictly decreasing on \((0,1)\); \(N_s\) strictly increases on \((\alpha,1)\), with a unique simple zero \(x_*\). For odd \(s\ge3\), \(L_s\) is positive and concave on \((0,1)\), vanishing at both endpoints: indeed \(L_s''=-s(s-1)(x^{s-2}+(1-x)^{s-2})<0\). Thus \(L_s'/L_s\le1/x\). The ratio \(H_0/L_s\) strictly increases from zero to infinity on \((\alpha,1)\), since \(K>1\), giving a unique simple crossing \(x_*\). For \(x\ge x_*\) the derivative \(N_s'>0\): if \(L_s'\le0\) this is immediate; if \(L_s'>0\), use \(H_0\ge L_s\) and \(H_0'/H_0>L_s'/L_s\). In either parity, \(N_s(x_*)=0\), \(N_s'>0\) on \([x_*,1)\), and \(N_s(1)=1\).

Consequently
\[
 c(x-1)=(-1)^{s+1} N_s(x)/(1-x)^s
\]
is an analytic strictly monotone bijection from \([x_*,1)\) onto the ray \(w=(-1)^{s+1}r,\ r\ge0\), with nonzero derivative. It starts at the simple zero \(u_*=x_*-1\ne0\) and ends at the pole \(u=0\). This ray is positive for odd padding and negative for even padding.

## 3. Exterior branches and the finite residue graph

All roots of \(P\) have modulus one, none equal to 1, and its root multiset is conjugation-symmetric. Write the distinct roots as \(\zeta_j=e^{i\phi_j}\), \(0<\phi_j<2\pi\), with multiplicities \(M_j\). For \(R>1\) define the real lifted argument
\[
 \Theta_R(\theta)=E\theta+\sum_j M_j\arg(1-\zeta_j/(Re^{i\theta})),
\]
using the principal argument of each factor (in \((-\pi/2,\pi/2)\)). It is a continuous lift of the argument of \(P(Re^{i\theta})\), increasing by \(2\pi E\) when \(\theta\) increases by \(2\pi\). Its derivative is
\[
 \partial_\theta\Theta_R=\Re\!\left(\frac{Z P'(Z)}{P(Z)}\right)
 =\sum_j M_j\Re\frac1{1-\zeta_j/Z}>E/2.
\]
The last strict inequality follows from \(|\zeta_j/Z|<1\). For each integer label \(l\) and \(\epsilon=0\) if \(s\) is odd, \(\epsilon=1\) if \(s\) is even, there is therefore a unique \(\theta_l(R)\) with \(\Theta_R(\theta_l(R))=2\pi l+\epsilon\pi\). The labels are periodic modulo \(E\). As \(R\to\infty\), \(\theta_l(R)\to(2\pi l+\epsilon\pi)/E\).

The exterior curve \(Z_l(R)=R e^{i\theta_l(R)}\) stays over the fixed ray of values. Its value modulus is strictly increasing with \(R\). To see this, write \(ZP'/P=a+ib\), \(a>0\). In logarithmic radial and angular coordinates the Cauchy-Riemann equations give
\[
 \frac{d\theta_l}{d\log R}=-b/a,\qquad
 \frac{d\log |P(Z_l(R))|}{d\log R}=a+b^2/a>0.
\]
In particular no critical point is encountered outside the circle.

For \(\theta\) not a root angle, the limit of \(\Theta_R\) at \(R\downarrow1\) is
\[
 \Theta_1(\theta)=\frac{E\theta}{2}+\pi\sum_{\phi_j<\theta} M_j
 \quad (0<\theta<2\pi).
\]
Indeed the boundary argument of \(1-e^{i(\phi-\theta)}\) is \((\phi-\theta)/2-\pi/2\) for \(\phi>\theta\), and \((\phi-\theta)/2+\pi/2\) for \(\phi<\theta\). The sum \(\sum_jM_j\phi_j=\pi E\) by conjugation symmetry, so the constant terms cancel.

At the root angle \(\phi_j=2\pi r_j\), write \(B_j=\sum_{\phi_i<\phi_j}M_i\). The left/right jump endpoints in units of \(\pi\) are
\[
 Er_j+B_j,\qquad Er_j+B_j+M_j.
\]
Every integer \(l\) with
\[
 Er_j+B_j\ \le\ 2l+\epsilon\ \le\ Er_j+B_j+M_j \tag{R}
\]
gives an exterior branch converging to \(\zeta_j\) as \(R\downarrow1\). This includes both endpoints: bracket the root angle by \(\phi_j\pm\delta\), where no other root occurs, take boundary limits of \(\Theta_R\), and use its strict monotonicity. The inequalities at the two bracket angles are strict because the slope between jumps is \(E/2\). Sending \(\delta\) to zero proves convergence even when the target equals a jump endpoint. The modulus of the value then tends to zero; along this curve it increases continuously to infinity. Thus (R) is a collection of explicitly labeled root branches connecting the zero of \(P\) to infinity on the real inverse ray of Section 2.

Suppose \(F\) has a proper absolute monic factorization. The factors' coefficients lie in \(\overline{\mathbb Q}[u,u^{-1}]\) by integrality; they are regular at \(u_*\). At \((u_*,\zeta_j)\) the derivative in \(u\) is \(-c'(u_*)\ne0\), so exactly one factor contains that root, with its entire multiplicity. Every exterior branch (R) lies in this same factor as \(u\) moves along the real inverse ray: it starts there by continuity, and no switch is possible because the roots on the exterior curve are simple (\(P'\ne0\) outside the circle).

Near the pole \(u=0\), the \(E\) roots have leading asymptotic \(Z^E\sim -u^{-s}\). More precisely \(u=T^E,\ Z=T^{-s}W\) gives the distinct formal roots of \(W^E+1\) at \(T=0\), each lifting uniquely; analytic continuation around \(u=0\) rotates the infinity labels by \(-s\) modulo \(E\). This is also the ordinary covering monodromy at a sufficiently small loop about the pole, because all values of \(c\) on that loop are beyond every finite critical value of \(P\). Thus the root labels of each factor are unions of complete residue classes modulo \(g_0=\gcd(E,s)\).

**Finite graph:** take vertices \(\mathbb Z/g_0\mathbb Z\). For each root \(r_j\), join all residues of the consecutive integers \(l\) in (R). Every connected component must lie wholly in one factor. If connected, \(F\) is absolutely irreducible. In a disconnected graph, a factor degree is \((E/g_0)b\) where \(b\) is a sum of component sizes; the other pole, if \(A>s\), further forces \(g_0\mid(A-s)b\). This graph involves only exact rational root angles and integer arithmetic. For \(g_0=1\) the pole criterion alone suffices.

The interval (R) has length \(M_j/2\) in integer-label coordinates. A closed interval of length at least \(g_0\) contains \(g_0\) consecutive integers, whose residues exhaust every class modulo \(g_0\). Hence \(M_j\ge2g_0\) proves Theorem A.

Two useful refinements: all types with the same \(v_2(e_j)=k\) contain any fixed primitive \(2^{k+1}\)-th root, so their total number of copies \(N_k\ge2g_0\) suffices. At \(\zeta=-1\) the conjugation symmetry gives \(r=1/2\) and \(B=(E-M)/2\); the interval (R) is \(E-M/2\le2l+\epsilon\le E+M/2\). In the special case \(E\) even, \(M=2\), \(s\) even, it contains the consecutive labels \(E/2-1,E/2\), including both endpoints. These merge both residue classes when \(g_0=2\).

## 4. A quantitative inverse disk for mixed types

The previous [inverse-disk theorem](initial-inverse-disk-agent62.md) requires a disk of values containing radial paths from every unit-circle root of \(P\) to zero. A useful sharper bound on those paths is \(B=2^{n-1}\), not \(2^n\): along \(Z=r\zeta\), \(0\le r\le1\), one chosen occurrence of \(1+Z^{e_j}\) that vanishes at \(\zeta\) contributes \(1-r^{e_j}\le1\), while each other occurrence has modulus strictly less than 2 for \(r<1\). At \(r=1\) the product is zero. Since \(n\ge2\), the whole path is strictly inside \(|P|<B\).

Let \(Q_*(x)=H_0(x)+x^s-1\). Its distinguished zero \(x_0\in(\alpha,1)\) is simple by strict monotonicity. Write \(z_0=1-x_0\), \(h=H_0(x_0)=1-x_0^s\), \(q_1=Q_*'(x_0)>0\), \(\lambda(x)=H_0'(x)/H_0(x)\).

### 4.1. Universal real bounds

If two distinct maximal types have the same density, their smaller sides differ, since \(ab/(a+b)\) is strictly increasing in \(a\) at fixed \(b\). No smaller side can be 1 (density then less than 1, whereas every \(b\ge2\) has density at least 1). The common density is at least \(3/2\), and all maximal block orders are at least 6. If the smallest \(b=2\), the corresponding \(a\ge6\) and another block has \(a,b\ge3\). Otherwise one block has \(a,b\ge4\), another \(a,b\ge3\). Hence \(K\ge6n+2\) and \(A\ge3n\).

At \(x=9/10\), if any biclique factor has not yet become positive, \(x\le\alpha<x_0\). Otherwise all factors lie in \((0,1]\), and the two indicated maximal blocks give the product upper bound
\[
 H_0(x)\le(2x^3-1)\max\{x^6+x^2-1,2x^4-1\}.
\]
Both products plus \(x^2\) are strictly less than one at \(x=9/10\) (exact integer checks below). Since \(s\ge2\), \(Q_*(9/10)<0\); thus \(x_0>9/10\).

For any \(x\in(\alpha,1)\),
\[
 f_i(x)\le x^{a_i+b_i},\qquad H_0(x)\le x^K,
\]
by \((1-x^{a_i})(1-x^{b_i})\ge0\). This gives \(x_0>\beta\) whenever \(\beta^K+\beta^s<1\) (or \(\ge\beta\) with weak inequality), independently of the block sizes. Also \(x_0^s=1-h\le K z_0\) by telescoping the product of factors and \(1-x^m\le m(1-x)\). Bernoulli gives \(x_0^s\ge1-s z_0\), whence \(z_0\ge1/(K+s)\).

### 4.2. Logarithmic derivative and Rouché estimate

For a biclique factor, \(f_i''/f_i'\le(a_i-1)/x\) since it is a weighted average of \(a_i-1,b_i-1\) divided by \(x\). Section 2 gives \(f_i'/f_i\ge(a_i+b_i)/x\); hence its logarithmic derivative is strictly decreasing. Isolate factors have the same property. Consequently \(\lambda(x)\) decreases on \((\alpha,1)\), \(\lambda(x_0)\ge K/x_0\), and \(H_0''/H_0'\le\lambda(x)\). Since \(Q_*'\) is the sum of the positive derivatives \(H_0'\) and \(s x^{s-1}\),
\[
 Q_*''/Q_*'\le \max(\lambda(x_0),s/x_0)\quad (x_0\le x\le1).
\]
Also \(q_1\ge h\lambda(x_0)\) and \(q_1\ge\min(K,s)\), since \(q_1= h\lambda(x_0)+(1-h)s/x_0\).

All Taylor coefficients of \(Q_*(x_0+w)\) of positive degree are nonnegative: each horizontal factor has nonnegative Taylor coefficients about \(x_0\), with positive constant, and so does \(x^s\). The constant of \(Q_*\) is zero. If \(L\) bounds \(Q_*''/Q_*'\) on \([x_0,x_0+r]\), the tail after the linear term is at most \((e^{Lr}-1)q_1r\), by integrating \(Q_*'(x)\le q_1 e^{Lr}\). Thus on the boundary of the complex disk of radius \(r\),
\[
 |Q_*(x_0+w)|\ge (2-e^{Lr})q_1r.
\]
When this lower bound is positive, Rouché against the linear term shows exactly one root inside.

For \(s\le K\), take \(r=1/(8\lambda(x_0))\), \(L=\lambda(x_0)\). Since \(z_0\ge1/(2K)\) and \(\lambda(x_0)\ge K\), \(r\le z_0/4\). The disk avoids \(x=1\), and the real interval stays below 1. The elementary strict bound \(e^{1/8}<8/7\) gives
\[
 |Q_*|>(6/7)q_1r\ge3h/28
\]
on its boundary. Since \(h=z_0\sum_{j=0}^{s-1}x_0^j\ge z_0(1-\beta^s)/(1-\beta)\), and \(|x-1|\le(5/4)z_0\) throughout the disk,
\[
 \frac{(1+B)|x-1|^s}{h}
 \le\frac{(1+B)(5(1-\beta)/4)^s}{1-\beta^s}.
\]
Under (I), the perturbed equation \(Q_*(x)=(1-w)(x-1)^s\) has exactly one root in the disk for every \(|w|<B\), by Rouché. It is simple, and uniqueness plus the implicit-function theorem gives a holomorphic inverse \(u(w)=x(w)-1\), nonzero throughout. The radial-path irreducibility argument from the previous inverse-disk theorem now proves absolute irreducibility.

For \(s\ge K\), the same real bounds give \(h\ge1/3\): if \(h<1/3\), then \(x_0^s>2/3\), whereas \(x_0^s\le s z_0\) and \(x_0^s\le1/(1+s z_0)\) would require both \(s z_0>2/3\) and \(s z_0<1/2\). The reciprocal bound follows from Bernoulli applied to \(1/(1-z_0)\ge1+z_0\). Every horizontal factor at \(x_0\) is at least \(h\), and its derivative is at most its vertex count, so \(\lambda(x_0)\le K/h\le3s\). Take \(r=1/(12s)\), \(L=3s\); \(r\le z_0/6\) and \(e^{1/4}<4/3\) give boundary lower bound \(q_1/(18s)\ge K/(18s)\). Because \(K\ge6n+2\ge14\), \(s\ge14\) and \(z_0<1/10\), throughout the disk \(|x-1|<1/8\). The perturbation is at most \(2^n/8^s\le4^{-s}<1/(18s)\). Thus Rouché and the same radial argument prove the remaining case.

### 4.3. Uniform finite corollaries

For \(s\le K,\ s\ge4,\ n\le2s-1\), use \(\beta=9/10\). The left side of (I) is at most \(8^{-s}+2^{-s-2}\), decreasing in \(s\), whereas the right side increases. At \(s=4\), \(65/4096<3(1-(9/10)^4)/28\). For \(s=3,n\le4\) the left side is at most \(9/512<3(1-(9/10)^3)/28\). For \(s=3,n=5\), \(K\ge32\), and \((93/100)^{32}+(93/100)^3<1\), so take \(\beta=93/100\). Now \(17(7/80)^3<3(1-(93/100)^3)/28\). All comparisons are exact.

If \(s\ge A\) then \(s\ge3n\ge6\). Either \(s\ge K\) or the first corollary applies. This proves Theorem B. More generally the explicit (I) can be used with any stronger \(\beta\) obtained from \(\beta^K+\beta^s\le1\); for \(K\ge s\ge2\), \(\beta=1-1/s\) is valid because \(2(1-1/s)^s<1\). It yields certificates with \(n\) on the scale \(s\log_2 s\), not just linear in \(s\).

## 5. All odd maximal normalized orders

Assume every \(e_j\) is odd. The root \(-1\) of \(P\) has multiplicity exactly \(n\). If \(n\ge2g_0\), Theorem A applies. Otherwise \(n\le2g_0-1\le2s-1\). Theorem B covers \(s\ge3\), using its separate \(s=3\) endpoint check.

For \(s=2\), if \(E\) is odd, \(g_0=1\) and the original pole divisibility suffices. If \(E\) is even, then \(n\) is even because every \(e_j\) is odd. The case \(n\ge4\) is Theorem A; the only remaining mixed possibility is \(n=2,\ g_0=2\). At \(-1\) we have multiplicity two, and for the negative ray Section 3's interval contains the two consecutive labels \(E/2-1,E/2\). Thus it connects both residue classes and gives absolute irreducibility. The single-type case is the previous Kummer theorem. This proves Theorem C, with no restrictions on lower-density blocks or isolates.

## 6. Checks, scope, and next frontier

[OuterRay62.lean](../sims/OuterRay62.lean) kernel-checks seven scalar declarations (consecutive residue coverage, exact mixed-root lower bound, all small finite endpoint comparisons, the \(K\ge32\) arithmetic, and the negative-ray consecutive labels). Four rational comparisons are cross-multiplied and axiom-free; the remaining declarations use standard Lean axioms only. Analytic monotonicity, covering/monodromy, Rouché, and the transfer to the join polynomial are proved in prose, not formally verified end to end.

The all-odd class and all \(s\ge A\) are now resolved at author level, as are all mixed-order cases with a sufficiently heavy root-of-unity cluster. The residue graph and quantitative inverse criterion also give finite exact tests for many other cases. The unrestricted C9.2 is still open; in independence three, the remaining obstruction consists of mixed even/odd normalized orders outside the current connectivity and inverse bounds (and any cases not certified by earlier arithmetic criteria). The exact residue graph does not claim necessity of connectivity: absence of its edges is not a factorization.