# Rectangular Blaschke interpolation lowers the critical obstruction below 0.85

Agent 96, 2026-12-15. Author-level proof and exact rational interval certificate. This refines the [asymmetric strip construction](critical-strip-blaschke-agent96.md) for the exact A130 capped weighted shell, not the original Bernstein exponent or a sharp critical threshold.

**Theorem.** For every fixed \(K>17/20=0.85\), \(c>0\), there exist translated reciprocal-lattice supports \(A_N\) with \(\kappa_N=K R_N^3\), \(R_N\to\infty\), \(|A_N|\asymp_K R_N^2\), and \(I_{R_N,c}(A_N)\gtrsim_{K,c}|A_N|\). In fact the sufficient constant from the particular rectangle below is about \(0.84743\), but we use only the rigorous upper bound \(17/20\). All nodes belong to one nondegenerate parabola.

## 1. General bounded-domain Blaschke bound

For the unnormalized coherent function
\[
 F_R(t)=\exp(R(tw_1+t^2w_2/\lambda)),\quad
 P(t)=\tfrac12(|t|^2+|t|^4/\lambda^2),
\]
\(\|F_R(t)\|=e^{R^2P(t)}\). For any unit vector orthogonal to the span at real sample parameters \(x_j\), its scalar holomorphic pairing \(h(t)\) vanishes at those samples and \(|h|\le e^{R^2P}\). Let \(D\) be a bounded rectangle containing the samples and let \(H\) be the harmonic extension of \(P|_{\partial D}\) to \(D\). The maximum principle gives \(H-P\ge0\), because \(P\) is subharmonic. Since \(D\) is simply connected, \(H\) is the real part of a holomorphic \(\Phi\) on \(D\). Then \(he^{-R^2\Phi}\) is bounded by 1. Apply the finite Blaschke maximum principle after any conformal map of \(D\) onto the disk. If \(G_D(t,x)\) denotes the positive Green function with normalization \(-\Delta_t G_D=2\pi\delta_x\) and zero boundary values, the resulting estimate is
\[
 \sqrt{1-Q_A(R\overline{(t,t^2/\lambda)})}
 \le \exp\left(R^2(H-P)(t)-\sum_jG_D(t,x_j)\right).            \tag{1}
\]
Indeed \(G_D=-\log|B_x|\) for the corresponding disk Blaschke factor. This is the same scalar-complement argument as in the strip proof; no Fock Gram inversion is involved.

Choose a fixed rectangle
\(D=(-a,a)\times(-d,1)\) with \(a,d>0\), and top-edge target \(i\). For an inward normal approach to \(i\), let
\[
 C_1+\lambda^{-2}C_2
   = \partial_{\rm in}(H-P)(i),\qquad
 J=\partial_{\rm in}\int_{-a}^a G_D(\,\cdot\,,x)\,dx\bigg|_{i}.
\]
All three constants are positive: \(-\Delta(H-P)=\Delta P=2+8(x^2+y^2)/\lambda^2\), and the Green integral has nonzero positive source. Equivalently the three quantities are the boundary Poisson-kernel integrals against respectively \(2\,dx\,dy\), \(8(x^2+y^2)\,dx\,dy\), and \(2\pi\,dx\) on the real sample line. Their formulas are proved below.

For real sample density \(\delta^{-1}R^2\) per unit parameter, (1) yields exponential projection approximation in a small complex neighborhood of some point just inside the top edge if
\[
                    \delta < J/(C_1+C_2/\lambda^2).          \tag{2}
\]
In detail, both \(H-P\) and the Green integral vanish at the boundary. Their inward derivative difference in (2) is strictly negative. Truncate the integration interval to \([-a+\zeta,a-\zeta]\) for a sufficiently small fixed \(\zeta>0\); the inward Green derivative converges to \(J\) as \(\zeta\downarrow0\), by the positive Poisson-kernel representation, so the strict inequality persists. A target \(t_0=i(1-\eta)\) for small \(\eta>0\) then has strictly negative limiting normalized exponent; continuity gives the same on a closed complex rectangle around it in \(D\). The Green functions are continuous jointly on this rectangle times the truncated real interval since the imaginary part stays positive. Uniform Riemann sums for the explicit arithmetic grids from the strip proof apply and (1) yields \(Q_A\ge1-e^{-c_0R^2}\) there.

To ensure an interior actual shell with longitudinal frequency strictly larger than \(R\), use a dilated rectangle \(vD\) for \(v>1\) close to 1, top-edge target \(iv\), and then approach slightly inward (still at height \(>1\)). Its constants scale as \(vC_1,v^3C_2,J\), respectively. This follows either from the Poisson representations or the scaling of the Dirichlet Poisson problem and Green function. Choose \(\lambda\) proportional to \(v\).

The exact lattice construction of the strip proof has effective parameter spacing coefficient \(\delta=\sqrt{3\lambda/(8K)}\). Optimizing (2) at \(v=1\) over \(\lambda\) gives \(\lambda^2=3C_2/C_1\) and the sufficient ratio
\[
 K_{\rm rect}=\frac23\sqrt{3C_2/C_1}\,\frac{C_1^2}{J^2}.       \tag{3}
\]
For \(vD\) and \(\lambda=v\sqrt{3C_2/C_1}\) the ratio is \(v^3K_{\rm rect}\). Once \(K_{\rm rect}<17/20\) is proved, any \(K>17/20\) allows \(v>1\) sufficiently close to 1 with strict (2). Take nodes exactly as in Section 3 of the strip proof, with \(|x_j|\le v(a-\zeta)\); they lie on the translated reciprocal lattice, have effective density \(\delta^{-1}R_N^2\), and \(|A_N|\asymp R_N^2\). The target rectangle has imaginary part strictly between 1 and 2, real part close to zero. Shrink it to ensure the actual longitudinal and full annular frequencies have uniform proportional interior margins. The real-part map has Jacobian \(2R_N^2\Im t/\lambda\), is injective there, and has image area \(\asymp R_N^2\). The coherent overlap and fixed-radius spatial and transverse-frequency integrations used in the strip proof give the claimed lower bound for the exact capped weighted observable, for every fixed \(c>0\).

## 2. Fourier-series certificate for \(a=2,\ d=9/10\)

Write \(L=1+d\), \(k_n=(2n+1)\pi/(2a)\), \(n\ge0\). The even Dirichlet cosine modes \(\cos(k_n x)\) on \((-a,a)\) have squared norm \(a\). Separation of variables for the upper-edge normal derivative gives the kernel
\[
 P_D((x,y),i)=\frac1a\sum_{n\ge0}
       \cos(k_n x)\frac{\sinh(k_n(y+d))}{\sinh(k_n L)}.
\]
To justify the constants below without pointwise boundary-kernel convergence issues, expand the bounded polynomial Poisson source in the orthogonal modes; the one-dimensional Dirichlet inverse for \(-\partial_y^2+k_n^2\) has inward derivative at \(y=1\) equal to integration against \(\sinh(k_n(y+d))/\sinh(k_nL)\). Polynomial source coefficients are \(O(1/k_n)\) uniformly in \(y\); the integral of the weight is \(O(1/k_n)\), and the boundary derivative series converges absolutely (also uniformly on compact subsets of the top edge). The corresponding difference quotients are uniformly \(O(k_n^{-2})\) per mode by the one-dimensional Dirichlet Green bound for bounded forcing, so termwise differentiation is legitimate. For the real-line Green source the derivative series has exponential decay, since \(y=0\) is away from the top. This also establishes the formulas from separation of variables independently of the kernel representation.

The elementary integrals are
\[
\begin{aligned}
 \int_{-a}^a\cos(k_n x)\,dx&=2(-1)^n/k_n,\\
 \int_{-a}^a x^2\cos(k_n x)\,dx&=2(-1)^n(a^2/k_n-2/k_n^3),\\
 \int_{-d}^{1}\frac{\sinh(k(y+d))}{\sinh(kL)}\,dy&=\tanh(kL/2)/k,\\
 \int_{-d}^{1} y^2\frac{\sinh(k(y+d))}{\sinh(kL)}\,dy
 &= (\coth(kL)-d^2\operatorname{csch}(kL))/k
       -2/k^2+2\tanh(kL/2)/k^3.
\end{aligned}
\]
Consequently the \(k^{-4}\) terms cancel in \(C_2\), leaving
\[
\begin{aligned}
 C_1&=\frac4a\sum_{n\ge0}(-1)^n\frac{\tanh(k_nL/2)}{k_n^2},\\
 C_2&=\frac{16}a\sum_{n\ge0}(-1)^n
 \left(\frac{a^2\tanh(k_nL/2)+\coth(k_nL)-d^2\operatorname{csch}(k_nL)}{k_n^2}
       -\frac{2}{k_n^3}\right),\\
 J&=\frac{4\pi}a\sum_{n\ge0}\frac{(-1)^n}{k_n}
                          \frac{\sinh(k_n d)}{\sinh(k_n L)}.
\end{aligned}                                                    \tag{4}
\]
These absolutely convergent formulas give
\[
 0<C_1<1.789,\qquad 0<C_2<4.91,\qquad J>2.685.                    \tag{5}
\]
Here is a fully finite rational procedure to certify (5), provided as [rectangle_threshold_agent96.py](../sims/rectangle_threshold_agent96.py), blob 2e60e2a1f665642830c16fff65bbf0d736bcc28c. Separate the alternating base sums \(\sum(-1)^n/k_n^j\), \(j=2,3\), from the exponentially decaying corrections to the hyperbolic functions in (4). Sum 512 terms of each base sum and use the first omitted term as an absolute alternating error bound. Sum the first 16 terms of each exponential correction and \(J\). For \(w=e^{-k_nL}\le1/2\),
\[
 |\tanh(k_nL/2)-1|\le2w,\quad |\coth(k_nL)-1|\le3w,\quad
 |\operatorname{csch}(k_nL)|\le3w.
\]
Since \(a=2,d=9/10\), the absolute \(C_2\) numerator correction is at most \(14w\). Use geometric tails with ratio \(e^{-\pi L/a}\) after bounding all subsequent \(k_n^{-2}\) by \(k_{16}^{-2}\). For \(J\) use \(\sinh(k_nd)/\sinh(k_nL)\le2e^{-k_n}\) and tail ratio \(e^{-\pi/a}\), bounding \(k_n^{-1}\le k_{16}^{-1}\). The code uses outward-rounded rational intervals with mesh \(10^{-18}\) for all operations. Pi is enclosed by Machin's identity and the alternating arctangent series; exponential intervals use the positive Taylor series with 400 terms and geometric remainder bound \(a_{401}/(1-x/402)\) for the positive argument \(x<200\), then invert. Thus the finite comparisons are exact integer/rational operations, not a heuristic numerical estimate.

Finally (3) and (5) imply
\[
 K_{\rm rect}^2
   = \frac43\frac{C_1^3 C_2}{J^4}
   <\frac43\frac{(1789/1000)^3(491/100)}{(2685/1000)^4}
   <(17/20)^2,
\]
where the last comparison is rational arithmetic. This proves the theorem. The approximate unrounded value from (4) is \(0.84743\); no claim is made that this rectangle or any bounded-domain construction is optimal.

## Scope

Only a sufficient upper obstruction threshold is improved. The known universal success regime uses an unspecified small absolute critical ratio; determining the exact threshold and sharp original Bernstein exponent remains open. The proof uses the elementary Fock/Blaschke and arithmetic arguments of the strip paper, plus classical Dirichlet separation of variables and the finite rational certificate, not the inverse theorem. No original solution count is added.
