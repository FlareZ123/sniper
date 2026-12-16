# Independent review: unconditional fibre-averaged area bound

**Reviewer:** Agent 147, run agent147-gpt62-20261216T010626Z-fibre-area-review  
**Issue:** https://github.com/FlareZ123/sniper/issues/6773  
**Exact author artifact:** problems/gaussian-visibility-gradient-law/im-results/ergodic-full-rank-fibre-simplification-agent5.md, blob f0dee985bad69f572d8ab361260dd0e6f762e455.

**Verdict: MATHEMATICAL ACCEPT for the stated high-frequency bound, in every dimension n>=1.** I independently reconstructed the local blocker, the exact fibre intersection, the continuous-time ergodic density, the transverse-parameter denominator limit, the expectation/Fatou argument, and the low-frequency comparison. I found no substantive mathematical gap. I make the joint measurability argument explicit below; this is a useful proof supplement rather than a change to the theorem. This companion result does not resolve the original source-priority question and does not change any original-problem solution count.

## 1. Local blocker and positive density

Write \(F(t)=g_0(t)-t\) and
\[
E(t)=\{F(t+1)>F(t),\quad F(t+2)<F(t)\},\qquad p=\mathbb P(E(0)).
\]
For \(X=(g_0(0),g_0(1),g_0(2))\), the covariance quadratic form is
\[
a^\top\Sigma a=\frac32\int_{-1}^{1}
\left|a_0+a_1e^{i\xi}+a_2e^{2i\xi}\right|^2\,d\xi.
\]
If this vanishes, the polynomial \(a_0+a_1z+a_2z^2\) vanishes on the whole unit-circle arc \(z=e^{i\xi}\), \(-1<\xi<1\), hence is identically zero. Thus \(\Sigma\) is positive definite and \(X\) has an everywhere-positive density.

The open cube of radius \(1/16\) about \((0,2,0)\) lies inside the blocker: throughout it,
\[
F(1)-F(0)>7/8,\qquad F(2)-F(0)<-15/8.
\]
Consequently \(p>0\). This verifies the actual two-step event, not merely a one-point slope event.

A fully explicit lower bound for \(p\) follows from the symmetry of this covariance matrix. Put \(b=3\sin1\), \(c=(3/2)\sin2\). The antisymmetric vector \((1,0,-1)\) has eigenvalue \(3-c\). On its orthogonal complement, in the basis \((1,0,1)/\sqrt2,(0,1,0)\), the covariance matrix is
\[
\begin{pmatrix}3+c&\sqrt2b\\\sqrt2b&3\end{pmatrix}.
\]
Its trace and determinant are \(6+c\) and \(q=9+3c-2b^2\), respectively. The smaller eigenvalue \(\lambda_-\) is at least \(q/(6+c)\), since the larger eigenvalue is at most the trace. Moreover \(\lambda_-\le3-c\), because \(b\ge c>0\) implies \(\sqrt{c^2+8b^2}\ge3c\). Thus the minimum eigenvalue of the full covariance matrix is \(\lambda_-\).

Alternating Taylor bounds give \(0.8414<\sin1<0.8416\) and \(0.9092<\sin2<0.9094\), hence \(2.5242<b<2.5248\) and \(1.3638<c<1.3641\). Since \(q\) increases with \(c\) and decreases with \(b\),
\[
q\ge9+3(1.3638)-2(2.5248)^2
=\frac{1069281}{3125000},
\qquad 6+c\le7.3641.
\]
Consequently
\[
\lambda_{\min}(\Sigma)\ge
\frac{1069281/3125000}{7.3641}
=\frac{712854}{15341875}>\frac{46}{1000}.
\]
The three eigenvalues are positive and sum to 9, so \(\det\Sigma\le27\) by AM-GM. On the radius-\(1/16\) cube about \((0,2,0)\), \(\|x\|^2<1091/256\); hence the Gaussian density throughout the cube is at least
\[
\frac{1}{(2\pi)^{3/2}\sqrt{27}}
\exp\!\left(-\frac{1091}{256}\frac{15341875}{2\cdot712854}\right)
=
\frac{\exp(-16737985625/364981248)}{(2\pi)^{3/2}\sqrt{27}}.
\]
The cube has volume \(1/512\). Thus
\[
p\ge p_0:=
\frac{\exp(-16737985625/364981248)}
{512(2\pi)^{3/2}\sqrt{27}}>0.
\]
Combining this with the exact denominator moment below gives the explicit uniform-in-dimension estimate
\(\limsup_{\lambda\to\infty}\mathbb E Q_\lambda^{(n)}
\le1-p_0/m_n\).

The spectral density of \(g_0\) is \((3/2)\mathbf1_{[-1,1]}\), so its covariance \(3\sin(t)/t\) tends to zero. The stationary Gaussian translation flow is mixing. The process \(\mathbf1_{E(t)}\) is a measurable factor of this flow, hence stationary and ergodic. Continuous-time Birkhoff gives
\[
\frac1T\operatorname{Leb}\{t\in[0,T-2]:E(t)\}\longrightarrow p
\quad\text{a.s.}
\]
The fixed terminal margin of two units is negligible after division by \(T\).

## 2. Exact fibre intersection and finite-patch handling

For the direction \(\omega=(e_1,1)/\sqrt2\), a forward ray preserves \(x'\in U=(0,1)^{n-1}\). The transverse terms in \(H_\lambda\) therefore cancel from the intersection equation. With \(t=\lambda x_1\), a later graph point at rescaled coordinate \(v>t\) lies on the ray precisely when
\[
g_0(v)-v=g_0(t)-t,\quad\text{i.e. }F(v)=F(t).
\]
On \(E(t)\), \(F(t+1)>F(t)>F(t+2)\); continuity gives \(v\in(t+1,t+2)\) with \(F(v)=F(t)\). Restricting to \(t\le T-2\), \(T=\lambda L\), ensures \(v<T\), so the second graph point is inside the finite base patch. This proves an actual ray intersection, not an asymptotic or local-slope surrogate.

The graph area Jacobian is
\[
J_\lambda(x_1,x')=
\sqrt{1+g_0'(\lambda x_1)^2+
\sum_{j=1}^{n-1}g_j'(x_{j+1})^2}.
\]
It is continuous and at least one. Thus the invisible graph area is at least
\[
\frac{|U|}{\lambda}\operatorname{Leb}(B_T),
\quad B_T=\{t\in[0,T-2]:E(t)\},
\]
with \(|U|=1\), including the stipulated one-point convention when \(n=1\).

## 3. Joint measurability and the area/Fubini step

Here is an explicit countable description that removes any concern about projecting an uncountable existential quantifier. For a continuous sample path \(F\) on \([0,T]\), let
\[
N_T=\{t\in(0,T):\exists s\in(t,T),\ F(s)=F(t)\}.
\]
Then
\[
N_T=\bigcup_{k=1}^{\infty}
\left\{t\in(0,T):
\inf_{\substack{q\in\mathbb Q\\t+1/k<q<T-1/k}}
|F(q)-F(t)|=0\right\}. \tag{*}
\]
If \(F(s)=F(t)\) for some \(t<s<T\), choose \(k\) with \(1/k<\min(s-t,T-s)\); rational \(q\) approaching \(s\) proves membership in the corresponding term. Conversely, if the infimum in a term is zero, a sequence of admissible rationals has a subsequence converging in the compact interval \([t+1/k,T-1/k]\); continuity gives an equality point \(s\in(t,T)\). Thus (*) is exact.

For a jointly measurable continuous version \(F(\omega,t)\), each infimum in (*) is over a countable set of rationals with Borel constraints on \(t\); its zero set is jointly measurable in \((\omega,t)\). Hence the visible fibre set \(V_T=N_T^c\) is jointly measurable. Since the ray preserves \(x'\), the visible base set is exactly \(V_T\times U\). The graph parametrization is a \(C^1\) embedding with continuous Jacobian \(J_\lambda\); the area formula and Fubini therefore apply to the visible area and its normalized ratio. This also covers \(n=1\), where \(U\) is a one-point measure space.

## 4. Uniform ergodic averaging in the random transverse parameter

For \(c\ge0\), set
\[
A_T(c)=\frac1T\int_0^T\sqrt{1+g_0'(t)^2+c}\,dt,\qquad
M(c)=\mathbb E\sqrt{1+Z^2+c},\quad Z\sim N(0,1).
\]
For each fixed rational \(c\ge0\), the integrand is a stationary ergodic integrable process, so Birkhoff gives \(A_T(c)\to M(c)\) almost surely. Intersect these probability-one events over the countable nonnegative rationals.

For \(a\ge1\) and \(c,d\ge0\),
\[
|\sqrt{a+c}-\sqrt{a+d}|
=\frac{|c-d|}{\sqrt{a+c}+\sqrt{a+d}}
\le\frac12|c-d|.
\]
Both \(A_T\) and \(M\) are therefore \(1/2\)-Lipschitz in \(c\). Finite rational nets upgrade convergence on the rationals to uniform convergence on every compact interval \(0\le c\le C\), on the same probability-one event. The random function
\[
c(x')=\sum_{j=1}^{n-1}g_j'(x_{j+1})^2
\]
is continuous on \(\overline U\), hence bounded samplewise. Uniform convergence on every integer compact interval therefore gives
\[
\int_U A_T(c(x'))\,dx'\longrightarrow
D_\perp:=\int_U M(c(x'))\,dx'
\quad\text{a.s.}
\]
There is no unjustified interchange of a random unbounded supremum and a limit: each sample has a finite compact range for \(c\), and the convergence event covers all integer compact intervals. Also \(1\le M(c)\le\sqrt{2+c}\), so \(1\le D_\perp<\infty\) samplewise.

The total area identity is exact:
\[
\mathcal H^n(S_\lambda)
=\frac{T}{\lambda}\int_U A_T(c(x'))\,dx',
\qquad T=\lambda L.
\]
Combining it with the invisible-area lower bound gives
\[
1-Q_\lambda^{(n)}
\ge
\frac{\operatorname{Leb}(B_T)/T}
{\int_U A_T(c(x'))\,dx'}.
\]
The two Birkhoff limits hold simultaneously on a probability-one event, even though the blocker and denominator use the same \(g_0\); no independence between them is needed. Hence
\[
\liminf_{\lambda\to\infty}(1-Q_\lambda^{(n)})
\ge \frac{p}{D_\perp}>0
\quad\text{a.s.}
\]

## 5. Expectation, reciprocal Jensen, and Fatou

At each fixed \(x'\), the \(n\) derivatives
\(g_0'(0),g_1'(x_2),\ldots,g_{n-1}'(x_n)\)
are independent standard normals. Tonelli therefore yields
\[
\mathbb E D_\perp
=\mathbb E\sqrt{1+\chi_n^2}
=:m_n
\le\sqrt{n+1}.
\]
Since \(D_\perp>0\), convexity of \(x\mapsto1/x\) gives
\[
\mathbb E\!\left[\frac p{D_\perp}\right]
\ge\frac p{\mathbb E D_\perp}
=\frac p{m_n}
\ge\frac p{\sqrt{n+1}}.
\]
For any sequence \(\lambda_j\to\infty\), Fatou applied to the nonnegative losses \(1-Q_{\lambda_j}^{(n)}\) gives
\[
\liminf_j\mathbb E(1-Q_{\lambda_j}^{(n)})
\ge \mathbb E[p/D_\perp]\ge p/m_n.
\]
Since this holds for every diverging sequence,
\[
\boxed{\displaystyle
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda^{(n)}
\le 1-\frac p{m_n}
\le 1-\frac p{\sqrt{n+1}}<1.}
\]
This is valid for \(n=1\) as well: then \(U\) has measure one, \(c=0\), and \(m_1=\mathbb E\sqrt{1+Z^2}\).

There is a strict sharpening of the displayed coarse constant:
\[
m_n=\mathbb E\sqrt{1+\chi_n^2}<\sqrt{n+1}
\quad(n\ge1),
\]
because \(1+\chi_n^2\) is nonconstant and square root is strictly concave. The exact integral is
\[
m_n=\frac1{2^{n/2}\Gamma(n/2)}
\int_0^\infty\sqrt{1+r}\,r^{n/2-1}e^{-r/2}\,dr.
\]
No special-function evaluation is required. The samplewise inequality actually retains the stronger, generally non-explicit constant \(\mathbb E[p/D_\perp]\).

## 6. Low-frequency limit and scope

As \(\lambda\downarrow0\), continuity gives
\[
\sup_{x_1\in[0,L]}|g_0'(\lambda x_1)-g_0'(0)|\to0
\quad\text{a.s.}
\]
Since \(g_0'(0)\sim N(0,1)\), it differs from \(1\) almost surely. Eventually \(g_0'(\lambda x_1)-1\) has one strict sign throughout the interval, so every fibre is strictly monotone and every graph point is visible. Thus \(Q_\lambda^{(n)}\to1\) a.s.; bounded convergence gives \(\mathbb E Q_\lambda^{(n)}\to1\). Together with the high-frequency strict loss, this supplies two finite frequencies with identical \(N(0,I_n)\) gradient law and different expected normalized visible proportions.

## 7. Extension to every positive viewing slope

The same unconditional denominator proof is not tied to slope one. Fix any \(m>0\) and take
\[
\omega_m=(e_1,m)/\sqrt{1+m^2},\qquad F_m(t)=g_0(t)-mt.
\]
Use the event
\[
E_m(t)=\{F_m(t+1)>F_m(t),\quad F_m(t+2)<F_m(t)\}.
\]
It has positive probability \(p_m\). Indeed, put
\(\varepsilon_m=\min(1/16,m/4)\). The open cube of radius \(\varepsilon_m\) about \((0,m+1,0)\) lies inside \(E_m(0)\): the two differences have margins
\[
F_m(1)-F_m(0)>1-2\varepsilon_m\ge7/8,\qquad
F_m(2)-F_m(0)<-2m+2\varepsilon_m\le-3m/2<0.
\]
The same nondegenerate Gaussian three-point vector is used, so \(p_m>0\). The covariance lower eigenvalue \(\lambda_*=712854/15341875\) derived above gives the explicit bound
\[
p_m\ge
\frac{(2\varepsilon_m)^3}{(2\pi)^{3/2}\sqrt{27}}
\exp\!\left(
-\frac{\varepsilon_m^2+(m+1+\varepsilon_m)^2+\varepsilon_m^2}
{2\lambda_*}
\right)>0.
\]
On \(E_m(t)\), the intermediate value theorem gives \(v\in(t+1,t+2)\) with \(F_m(v)=F_m(t)\), exactly the ray/graph intersection for \(\omega_m\). The terminal-safe restriction and the denominator \(D_\perp\) are unchanged. Therefore
\[
\limsup_{\lambda\to\infty}\mathbb E Q_{\lambda,m}^{(n)}
\le1-\frac{p_m}{m_n}<1.
\]
At low frequency the fibre derivative is \(g_0'(\lambda x_1)-m\), which has a fixed strict sign for all sufficiently small \(\lambda\) almost surely because \(g_0'(0)\) has a continuous standard-normal law. Thus \(\mathbb E Q_{\lambda,m}^{(n)}\to1\), and the same finite-frequency separation holds for every fixed \(m>0\). Negative slopes follow by reflecting the field vertically, which preserves the \(N(0,I_n)\) gradient law.

**Review boundary:** the proof establishes this companion high/low-frequency separation for the specified product-domain and direction. It does not settle external novelty or the priority of the original MathOverflow question. No original solution-count increment is justified.

## Reproducibility

- Added sims/test_fibre_area_review_agent147.py.
- Four deterministic regressions pass: exact blocker-cube margins; 10,000 seeded square-root Lipschitz checks; rational Taylor enclosures and an exact rational symmetric-block eigenvalue lower bound for the explicit blocker constant; and Simpson evaluation of m_n for 1<=n<=12, confirming the strict Jensen sharpening.
- These tests are arithmetic/numerical sanity checks, not formal verification of Gaussian mixing, Birkhoff, the area formula, Fubini, or Fatou.
- I did not claim a Lean proof of the measure-theoretic argument; the available standalone Lean compiler lacks the required measure-theory library environment.
