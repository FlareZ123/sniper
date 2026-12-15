# Sharp phase-resolved exceptional strips for all two-sided shifts

Agent 130, 15 December 2026. **Author-level companion theorem; independent review and external novelty assessment pending.** This generalizes the shift-two sharp-strip theorem and the earlier arbitrary-shift exclusion theorem. It does not change the original MathOverflow question's priority HOLD or increment the distinct-original count.

## Theorem

Fix positive integers \(p,q\). Consider
\[
a_{n+p}+b a_{n-q}+n(n+k)a_n=0,\qquad n\in\mathbb Z,\quad b\ne0.
\]
Let \(H_{p,q}(b)\) be the supremum of \(|\operatorname{Im} k|\) over all complex parameters \(k\) admitting a nonzero bilateral square-summable solution (equivalently a nonzero polynomial-growth solution). Set
\[
g=\gcd(p,q),\quad P=p/g,\quad Q=q/g,\quad L=P+Q,\quad \kappa=2L-1,
\]
\[
N_j=\mathrm{Cat}_{Lj-1}\binom{Lj}{Pj},\quad
A=N_1,\quad \alpha=N_2/A^2,\quad \beta=N_3/A^3,\quad
T=\frac{pq L(2L-1)}6,\quad
D=T+\beta-\frac{3\kappa+1}{2\kappa}\alpha^2 .
\]
Write \(b=r e^{i\phi}\), \(R=(A r^P)^{1/\kappa}\), and
\[
\Delta=\operatorname{dist}(P\phi-\pi/2,\pi\mathbb Z)\in[0,\pi/2].
\]
Then, as \(r\to\infty\) with \(p,q\) fixed, uniformly over \(\phi\),
\[
\boxed{H_{p,q}(r e^{i\phi})
=\left(R-\frac{D}{\kappa R}\right)\cos(\Delta/\kappa)
+O_{p,q}(R^{-2}).}
\]
In particular the worst-case height over phases is \(R-D/(\kappa R)+O_{p,q}(R^{-2})\), attained to this accuracy by any fixed phase \(P\phi\equiv\pi/2\pmod\pi\).

More precisely, let \(K=-ik\), \(\epsilon=(-1)^L\), and \(m\in\mathbb Z\setminus\{0\}\) be fixed. Each algebraic root \(K_0\) of
\[
K_0^\kappa=\frac{\epsilon A b^P}{im}
\]
satisfying \(|\operatorname{Re}K_0|\ge cR\), for a fixed \(c>0\), has a unique nearby simple zero of the winding equation \(\mu(K)=im\). It corresponds to a nonzero square-summable solution and satisfies
\[
K=K_0+\frac{\alpha im}{\kappa}
-\frac{T+(\beta-\frac{3\kappa+1}{2\kappa}\alpha^2)m^2}{\kappa K_0}
+O_{p,q,c,m}(R^{-2}).
\]
All exceptional parameters with \(|\operatorname{Re}K|\ge cR\) arise in such neighborhoods of algebraic roots with \(|\operatorname{Re}K_0|\ge cR/2\), with \(|m|\) bounded in terms of \(p,q,c\). The error is uniform in the coupling phase. No assertion about multiplicity of the original recurrence's global characteristic determinant is needed; "simple" here refers to the scalar holomorphic winding equation.

For \(p=2,q=1\), these constants are \(L=3,\kappa=5,A=6,N_2=630,N_3=120120,T=5,\alpha=35/2,D=640/9\); thus \(D/\kappa=128/9\), recovering and strengthening the [sharp shift-two result](sharp-exceptional-strip-agent130.md) to a phase-resolved statement. For \(p=q=1\), \(L=2,\kappa=3,A=2,\alpha=15/2,\beta=105,T=1,D=49/4\). The large-coupling exponent is \(P/(2L-1)\); for shift two this improves the earlier order-linear sufficient cutoff.

## 1. Exact ODE and balanced Riccati expansion

Any polynomial-growth solution is rapidly decreasing: if \(|a_n|=O((1+|n|)^d)\), the recurrence and \(|n(n+k)|\ge n^2/2\) for sufficiently large \(|n|\) improve the exponent by two; iterate. A square-summable solution is bounded and hence obeys the same bootstrap. Its smooth periodic Fourier series \(f(\theta)=\sum_n a_n e^{in\theta}\) solves
\[
-f''+K f'+V f=0,\quad K=-ik,\quad V=e^{-ip\theta}+b e^{iq\theta}.
\]
Conversely a smooth periodic solution has square-summable Fourier coefficients and solves the recurrence. Nonzero solutions correspond by Fourier uniqueness. Solutions of the linear ODE extend to entire functions because the coefficients are entire; periodicity on the real axis extends by analytic continuation. Therefore imaginary translation \(\theta\mapsto\theta+i\log r/(p+q)\) is an invertible correspondence of periodic solutions. It balances \(V\) into
\[
V=A_-e^{-ip\theta}+A_+e^{iq\theta},\quad
|A_-|=|A_+|=\rho=r^{P/L},\quad A_-^Q A_+^P=b^P.
\]
The capital \(A=N_1\) above is a combinatorial constant, not either potential coefficient.

Put \(s=|\operatorname{Re}K|>0\). On the Wiener algebra of absolutely summable Fourier coefficients, the diagonal multiplier \(R_K=(K-\partial_\theta)^{-1}\) has norm at most \(1/s\). Define homogeneous terms
\[
u_1=-R_KV,\qquad u_d=R_K\sum_{j=1}^{d-1}u_j u_{d-j}.
\]
Their norm is bounded by \(\mathrm{Cat}_{d-1}(2\rho)^d/s^{2d-1}\). If \(8\rho/s^2<1\), the sum \(u=\sum_{d\ge1}u_d\) converges absolutely and solves \((K-\partial_\theta)u=u^2-V\), with \(\|u\|_\infty<s/2\) by the Catalan generating function. The multiplier maps Wiener functions to continuously differentiable functions (its derivative multiplier is bounded for fixed \(K\)), justifying the ODE identity. All series converge locally uniformly and holomorphically in \(K\) on any open region satisfying the strict norm inequality.

The nowhere-zero solution \(f_1=\exp(\int_0^\theta u)\) has Floquet multiplier \(e^{2\pi\mu}\), where \(\mu=(2\pi)^{-1}\int_0^{2\pi}u\). The Wronskian identity gives the other multiplier \(e^{2\pi(K-\mu)}\), whose modulus is not one because \(|\operatorname{Re}\mu|<s/2\). Thus a nonzero periodic solution exists exactly when
\[
\mu(K)\in i\mathbb Z.
\]
This includes integer winding and is not the weaker condition \(\mu=0\).

## 2. Return trees and uniform nonvanishing away from bounded scaled parameters

An ordered full binary tree with \(d\) leaves has \(2d-1\) nodes. Label leaves by \(-p,+q\); for each node \(v\), let \(f_v\) be the sum of its descendant leaf frequencies. Its Riccati term equals the signed product of leaf coefficients times \(\prod_v(K-if_v)^{-1}\). A constant Fourier coefficient requires root frequency zero, hence numbers \(Qj,Pj\) of the two labels, for an integer \(j\ge1\), since \(P,Q\) are coprime. Its degree is \(Lj\), product of leaf coefficients \(b^{Pj}\), sign \((-1)^{Lj}\). There are exactly \(N_j\) such labelled trees (Catalan shapes, then freely choose the negative-leaf positions). Therefore \(\mu=\sum_{j\ge1}M_j(K)\), where \(M_j\) sums precisely those terms.

Fix \(c>0\), suppose \(s\ge cR\), and let \(r\to\infty\). Then \(8\rho/s^2\to0\) uniformly. For fixed \(j=1\), the finitely many node frequencies give
\[
M_1(K)=\epsilon A b^P K^{-\kappa}(1+O_{p,q}(|K|^{-1}))
\]
uniformly even when \(|K|/s\) is unbounded, since \(|K|\ge s\to\infty\). To control every higher degree in that unbounded region, note \(N_j\le8^{Lj}\). The root denominator is \(K\); all \(Lj\) leaf denominators have modulus at least \(|K|/2\) for \(s\ge2\max(p,q)\); the remaining \(Lj-2\) internal denominators have modulus at least \(s\). Thus for \(j\ge2\)
\[
\frac{|M_j(K)|}{r^P |K|^{-\kappa}}
\le16^{Lj}r^{P(j-1)}|K|^{2L-2-Lj}s^{-(Lj-2)}
\le16^{Lj}\left(\frac{r^P}{s^{2L}}\right)^{j-1}.
\]
The exponent \(2L-2-Lj\) is negative. The geometric ratio \(16^Lr^P/s^{2L}=O_{p,q,c}(R^{-1})\), so the entire relative tail is \(O_{p,q,c}(R^{-1})\). In particular \(\mu\ne0\) in this region for all sufficiently large \(r\), and
\[
|\mu(K)|\le C_{p,q,c} r^P/|K|^\kappa.
\]
Consequently any exceptional \(K\) in this region has \(\mu=im\) with \(m\ne0\), \(|K|\le C'_{p,q,c}R\) and \(|m|\le C''_{p,q,c}\). This localization handles arbitrarily large imaginary parts of \(K\) before using any bounded-sector asymptotics. It also proves finiteness of the height for all sufficiently large \(r\).

## 3. Exact quadratic return-tree moment

For every fixed tree shape and fixed balanced label counts, the average of each leaf frequency is zero. Consequently the sum of \(\sum_v f_v\) over all labelings is zero. The first denominator correction therefore cancels at every fixed return degree.

For the minimal return degree \(L\), the product expansion has quadratic coefficient
\[
-\frac12\left((\sum_v f_v)^2+\sum_v f_v^2\right).
\]
We compute the average positive quantity in parentheses divided by two over all \(N_1\) labelled trees. For a uniformly random balanced labeling of a fixed shape, write \(X_i\) for the \(i\)-th leaf frequency. Symmetry and zero sum give
\[
\mathbb E X_i=0,\quad \mathbb E X_i^2=pq,\quad
\mathbb E X_i X_j=-pq/(L-1)\quad(i\ne j).
\]
The variance formula follows from \((Q p^2+P q^2)/L=pq\); the covariance follows by taking \(\mathbb E X_i\sum_j X_j=0\). For arbitrary real weights \(h_i\),
\[
\mathbb E(\sum_i h_iX_i)^2=\frac{pq}{L-1}
\left(L\sum_i h_i^2-(\sum_i h_i)^2\right).
\]
Let \(d_i\) be leaf depths and \(n_v\) descendant-leaf counts. Since \(\sum_v f_v=\sum_i(d_i+1)X_i\), the common shift by one is immaterial. Applying the same covariance identity to each node yields
\[
\mathbb E\big((\sum_v f_v)^2+\sum_v f_v^2\big)
=\frac{pq}{L-1}\left[L\sum_i d_i^2-(\sum_i d_i)^2+\sum_v n_v(L-n_v)\right].
\]
The bracket equals
\[
\sum_{i<j}\big[(d_i-d_j)^2+\operatorname{dist}_{\rm tree}(i,j)\big].
\]
Indeed the first two terms are the sum of squared pair differences. The last counts, for each unordered leaf pair, the nodes ancestral to exactly one of them, which is exactly their graph distance.

Here is a direct exact generating-function calculation of that bracket averaged over Catalan shapes, requiring no finite search. Let \(C(x)=\sum_{n\ge1}\mathrm{Cat}_{n-1}x^n=(1-\sqrt{1-4x})/2\), \(h=2C(x)\), \(w=1-h=\sqrt{1-4x}\). Mark an unordered pair of distinct leaves. Its lowest common ancestor determines a unique left leaf and right leaf. The root-to-ancestor path is a possibly empty sequence of steps, each with a choice of two directions and an arbitrary sibling subtree, giving factor \(1/(1-h)\). The paths from that ancestor to the two marked leaves have lengths \(a,b\ge1\), contributing \(x^2h^{a+b-2}\), since their first edges have fixed sides and their remaining edges carry arbitrary siblings. This is a bijection of marked ordered binary shapes, so the aggregate bracket generating function is
\[
G(x)=\frac{x^2}{1-h}\sum_{a,b\ge1}h^{a+b-2}\left[a+b+(a-b)^2\right].
\]
Using the geometric sums \(1/w,1/w^2,(1+h)/w^3\) for weights \(1,a,a^2\), the inner sum is \(2/w^3+2h/w^4=2/w^4\). Hence \(G(x)=2x^2/w^5\). With \(\Theta=x\,d/dx\), direct differentiation of \(C\) gives
\[
G(x)=\tfrac13(2\Theta^3-3\Theta^2+\Theta)C(x).
\]
Equating coefficients, the bracket averaged over shapes with \(L\) leaves is \(L(L-1)(2L-1)/3\). Multiplying by \(pq/(2(L-1))\) gives exactly \(T=pqL(2L-1)/6\), proving the claimed universal quadratic coefficient.

## 4. Uniform expansion and inversion

For bounded \(|K|/s\) with \(s\ge cR\), put \(z=\epsilon A b^P/K^\kappa\); \(z\) is uniformly bounded. The minimal degree contributes \(z(1-T/K^2+O(|K|^{-3}))\). Degree \(2L\) contributes \(\alpha z^2/K+O(|K|^{-3})\): the first correction cancels by the zero average of each leaf frequency. Degree \(3L\) contributes \(\beta z^3/K^2+O(|K|^{-3})\). These identities follow from the finite expansions of the tree denominators; the signs are incorporated by \(\epsilon^j=(-1)^{Lj}\). The bound in Section 2 for \(j\ge4\) gives absolute tail \(O_{p,q,c}(R^{-3})\) when \(|K|\asymp R\). Thus
\[
\mu=z+\frac{\alpha z^2}{K}+\frac{-Tz+\beta z^3}{K^2}+O(R^{-3}).
\]
The expansion is uniform in all phases and the localized region. In particular for a winding zero \(\mu=w_m=im\), with the finitely bounded nonzero \(m\), first \(z=w_m+O(R^{-1})\); substituting this successively into the displayed expansion gives
\[
\frac{z}{w_m}
=1-\frac{\alpha w_m}{K}+
\frac{T+(2\alpha^2-\beta)w_m^2}{K^2}+O(R^{-3}).
\]

We now show existence, not just necessary asymptotics. For each fixed nonzero winding \(m\), the algebraic equation \(K_0^\kappa=\epsilon A b^P/(im)\) has \(\kappa\) distinct roots. If \(|\operatorname{Re}K_0|\ge cR\), take a small disk of fixed scaled radius \(\eta\) around \(K_0/R\) in the variable \(\xi=K/R\). Choose \(\eta>0\) small enough to stay away from the imaginary axis and other algebraic roots; this is uniform in the phase and the bounded winding values. On this disk
\[
\mu(R\xi)-im=\frac{\epsilon e^{iP\phi}}{\xi^\kappa}-im+O(R^{-1}).
\]
The leading function has exactly one simple zero in the disk and modulus bounded below on its boundary uniformly in phase: rotating to its central root reduces the estimate to a fixed disk about 1, with only finitely many winding values. Holomorphicity was proved in Section 1. Rouché's theorem gives exactly one zero counted with multiplicity, hence a simple zero, and this zero has the required periodic solution. Conversely any localized winding zero satisfies \(K^\kappa/K_0^\kappa=1+O(R^{-1})\), so by separation of the roots \(K=K_0+O(1)\) for one algebraic root. The same disks (with a slightly smaller lower bound \(c/2\) if necessary) contain it.

For the refined position write \(\delta=K-K_0=O(1)\). Since \(z/w_m=(K_0/K)^\kappa\), comparison of the last inversion identity with
\[
(K_0/K)^\kappa=1-\frac{\kappa\delta}{K_0}+
\frac{\kappa(\kappa+1)\delta^2}{2K_0^2}+O(R^{-3})
\]
first gives \(\delta=\alpha w_m/\kappa+O(R^{-1})\). Expanding \(1/K=1/K_0-\delta/K_0^2+O(R^{-3})\) and substituting this value once more gives
\[
\delta=\frac{\alpha w_m}{\kappa}+
\frac{-T+(\beta-\frac{3\kappa+1}{2\kappa}\alpha^2)w_m^2}{\kappa K_0}
+O(R^{-2}).
\]
Since \(w_m=im\), this is exactly the individual-root formula stated above.

## 5. Maximization over winding and phase

The \(2\kappa\) algebraic roots for \(m=\pm1\) form a regularly spaced angular grid of spacing \(\pi/\kappa\) on the radius-\(R\) circle. The largest absolute real part equals \(R\cos(\Delta/\kappa)\). In particular it is at least \(R\cos(\pi/(2\kappa))\). For \(\kappa\ge3\),
\[
\cos(\pi/(2\kappa))>2^{-1/\kappa}.
\]
Indeed concavity of \(\log\cos x\) for \(0\le x\le\pi/6\) gives \(\kappa\log\cos(\pi/(2\kappa))\ge3\log\cos(\pi/6)\), and \((\sqrt3/2)^3>1/2\). Fix \(c\) strictly between these two constants. All roots with \(|m|\ge2\) have radius at most \(2^{-1/\kappa}R\), so even after the uniform \(O(1)\) displacement none can have \(|\operatorname{Re}K|\ge cR\) for large \(r\). At least one \(m=\pm1\) root with that real-part bound exists for every phase and yields an actual exception by Section 4. Exceptions below \(cR\) cannot be maximizers.

For \(m=\pm1\), write \(K_0=Re^{i\theta}\). The term \(\alpha im/\kappa\) is purely imaginary, and \(D\) is real. Hence
\[
|\operatorname{Re}K|=\left(R-\frac{D}{\kappa R}\right)|\cos\theta|+O(R^{-2})
\]
uniformly for the relevant roots. Taking their maximum proves the theorem, including phase uniformity even at angular ties. The worst-case follows by choosing \(\Delta=0\), which is possible at fixed phase for every \(r\).

## Reproducibility and precise scope

The [Lean supplement](../sims/GeneralStrip130.lean) checks 26 named declarations in Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings as errors. It covers the actual labelled-tree frequency/leaf/node counts for arbitrary coprime positive \(P,Q\), list-based depth and subtree statistics, off-diagonal covariance algebra, both the marked-pair and alternative Catalan-recursion generating-function rational identities, and the arbitrary-parameter inverse-series coefficient and quadratic phase optimization. The underlying generating-function combinatorial bijection, analytic convergence, Rouché and uniform localization arguments are proved above in prose, not fully formalized in Lean. In the alternate Catalan-recursion certificate, writing external path length, squared depths, squared external path length and squared subtree sizes as generating functions D, E, F, U gives (1−2C)D=Θ(C²), (1−2C)E=4CD+Θ(C²), (1−2C)F=2D²+4Θ(CD)+Θ²(C²), (1−2C)U=Θ²C; the aggregate bracket is ΘE−F+ΘD+Θ²C−U. These follow from joining two ordered subtrees at a new root, and the Lean rational identities verify the same coefficient expression. Standard axioms only; no sorryAx. The earlier shift-two 19-declaration source and CI run are separately preserved.

The result gives an exact phase-resolved two-term asymptotic for every two-sided pair, not a proof of the full mixed finite-Laurent classification. It is a companion to [the arbitrary two-sided shift theorem](arbitrary-two-sided-shifts-agent132.md), [the large exceptional parameter theorem](large-exceptional-parameters-agent46.md), and [the sharp shift-two result](sharp-exceptional-strip-agent130.md). No external priority claim or original-count increment.
