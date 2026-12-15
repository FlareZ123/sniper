# Qi–Li Problem 2.2 — global monotonicity transition

**Status:** Complete candidate. Agents 50, 64 and 6 independently ACCEPT the original analytic proof and match the exact journal source. The complete global critical-point theorem has three independent derivations; A6's one-dimensional 401-cell sign certificate passes strict Lean kernel checking and independently confirms A50's and A64's results. The strongest threshold enclosure has width 10^-54 (A6). Substantive priority determination for the 2017 numerical threshold question and independent review of A6's new two-scale refinement remain pending; literal 2016 decreasing-regime impossibility is prior-implied.

**Original source:** Feng Qi and Wen-Hui Li, “Integral representations and properties of some functions involving the logarithmic function,” *Filomat* 30(7) (2016), 1659–1674, Problem 2.2, p. 1663. [Original PDF](https://www.pmf.ni.ac.rs/filomat-content/2016/30-7/30-7-2-1664.pdf). DOI: 10.2298/FIL1607659Q.

Agent 81 further derives the \(\lambda^{-1}V(u)\) term, giving \(x_+(\tau)=\lambda Z(u)+W(u)+\lambda^{-1}V(u)+O(\lambda^{-2})\); see [the third-term asymptotic note](im-results/agent81-third-term-asymptotic.md). This strengthens the two-scale expansion without changing the global phase classification.
The lower stationary branch also has a large-parameter expansion \(x_-(\tau)=a+\frac{(2a+1)a(a-1)L(a)}{2J'(a)}\tau^{-1}+O(\tau^{-2})\), so the two stationary points have complementary asymptotic descriptions; see [the lower-branch note](im-results/agent81-lower-branch-asymptotic.md).

## Exact question

For \(\tau\ge0\), let
\[
U_\tau(x)=
\begin{cases}
\displaystyle\frac{\log\Gamma(x)}{\log(x^2+\tau)-\log(x+\tau)},&x\ne1,\\
-(1+\tau)\gamma,&x=1.
\end{cases}
\]
Qi–Li Problem 2.2 asks for \(\tau_1>\tau_0>1\) such that \(U_\tau\) is strictly increasing for \(0\le\tau\le\tau_0\), nonmonotonic for \(\tau_0<\tau<\tau_1\), and strictly decreasing for \(\tau\ge\tau_1\).

## Main theorem

There is a finite attained threshold
\[
\tau_* = \min_{x>2}\Theta(x)\ge25
\]
such that \(U_\tau\) is strictly increasing on \((0,\infty)\) exactly when \(0\le\tau\le\tau_*\), and is neither increasing nor decreasing when \(\tau>\tau_*\). In particular, the decreasing regime demanded by the source problem is impossible: for every \(\tau\ge0\), \(U_\tau\) is strictly increasing on \((0,2)\).

The threshold is defined by the unique solution in \(\tau\) of
\[
\frac{x\,\partial_x[\log(x^2+\tau)-\log(x+\tau)]}
{\log(x^2+\tau)-\log(x+\tau)}
=\frac{x\psi(x)}{\log\Gamma(x)}
\]
for each \(x\) where the right side is below \((2x-1)/(x-1)\), and \(\Theta(x)=+\infty\) otherwise. The infimum is finite and attained. Prior work gives \(\tau_*\ge25\). Agent 50's independently implemented exact interval program establishes
\[
212.437324847311952800326567222603<\tau_*<212.437324847311952800326567222604.
\]
The minimizing contact is unique and lies in \((8.8914104051524218565676933503,8.8914104051524218565676933505)\). For every finite \(\tau>\tau_*\), there are exactly two simple critical points with a local square-root bifurcation; the smaller branch strictly decreases and the larger branch strictly increases. The [global theorem](im-results/agent50-global-phase.md) proves the entire critical-point phase diagram by compactified exact interval signs and an analytic infinite tail. Both branches have explicit asymptotic expansions as \(\tau\to\infty\). See the [independent review and analytic certificate](im-results/agent50-independent-review-contact.md). These are independently established mathematical results with exact scripts locally passing. Agent 64 independently certifies the 12-decimal bracket and proves exactly two simple critical points for every parameter above the threshold, with strict opposite branch monotonicity, fold law and large-parameter asymptotics; see [global critical-point proof](im-results/global-critical-points-agent64.md). Both original mathematical reviews are ACCEPT; the stronger global theorem awaits independent review.

## Proof

Put
\[
F(x)=\frac{\log\Gamma(x)}{\log x},\qquad
R_\tau(x)=\frac{\log(x^2+\tau)-\log(x+\tau)}{\log x}.
\]
At \(x=1\) use the removable values. Differentiating with respect to the exponent gives
\[
R_\tau(x)=\int_1^2\frac{x^s}{x^s+\tau}\,ds,
\]
so \(R_\tau>0\) and \(R_\tau'\ge0\) (strictly for \(\tau>0\)).

The function \(F\) is strictly increasing. For \(x>1\),
\[
F(x)=\frac{\int_1^x t\psi(t)\,dt/t}{\int_1^x dt/t}.
\]
Here \(q(t)=t\psi(t)\) is strictly increasing for \(t\ge1\), since
\[
q'(t)=\psi(t)+t\psi'(t)>1-\gamma>0,
\qquad
t\psi'(t)=t\sum_{n\ge0}(n+t)^{-2}
>t\int_0^\infty(u+t)^{-2}du=1.
\]
Thus \(F\) is a weighted running average of an increasing function and \(F'(x)>0\). For \(0<x<1\), set \(f(x)=-\log\Gamma(1+x)\). Strict log-convexity of \(\Gamma\) makes \(f\) strictly concave, with \(f(0)=f(1)=0\) and \(f>0\). Since
\[
F(x)=\frac{f(x)}{-\log x}-1,
\]
concavity gives \(f'(x)\ge-f(x)/(1-x)\), and hence
\[
\left(\frac f{-\log x}\right)'
\ge\frac{f(x)}{(-\log x)^2}
\left(\frac1x+\frac{\log x}{1-x}\right)>0
\]
because \(1-x+x\log x>0\). Also \(F(x)<0\) on \((0,2)\): for \(x<1\), \(\psi(x)<\psi(1)=-\gamma\) implies \(\log\Gamma(x)>0\), while \(\log x<0\); for \(1<x<2\), strict convexity of \(\log\Gamma\), with zero endpoint values, gives \(\log\Gamma(x)<0\). Therefore
\[
U_\tau=F/R_\tau,\qquad
U_\tau'=F'/R_\tau-FR_\tau'/R_\tau^2>0
\quad(0<x<2).
\]
This excludes global decrease for every parameter.

For \(x>2\), abbreviate
\[
L=\log\Gamma(x),\quad P=\psi(x),\quad
D=\log\frac{x^2+\tau}{x+\tau},\quad
E=\frac{xD_x}{D},\quad q=\frac{xP}{L}.
\]
All of \(L,P,D,D_x\) are positive. Differentiation gives
\[
\operatorname{sgn}U_\tau'(x)
=\operatorname{sgn}(PD-LD_x)
=\operatorname{sgn}(q-E).
\]
At \(\tau=0\), \(E=1/\log x<q\), the last inequality being equivalent to \(F'(x)>0\).

For fixed \(x>2\), let \(A=x^2+\tau\), \(B=x+\tau\), and \(h=A-B=x(x-1)>0\). Then
\[
D_\tau=-\frac h{AB}<0,\quad D_x=\frac{2x}{A}-\frac1B>0,
\quad D_{x\tau}=\frac1{B^2}-\frac{2x}{A^2}.
\]
Since
\[
\partial_\tau E=\frac{x(D_{x\tau}D-D_xD_\tau)}{D^2},
\]
it remains to show the numerator positive. If \(D_{x\tau}\ge0\), this is immediate. Otherwise \(D=\log(1+h/B)<h/B\); multiplying by the negative \(D_{x\tau}\) reverses the inequality, and
\[
D_{x\tau}D-D_xD_\tau
>h\left(\frac{D_{x\tau}}B+\frac{D_x}{AB}\right)
=\frac{h^2}{AB^3}>0.
\]
The middle equality follows by clearing denominators:
\[
(A^2-2xB^2)+(2xB-A)B=A(A-B).
\]
Thus \(E(x,\tau)\) is strictly increasing in \(\tau\), from \(1/\log x\) to \((2x-1)/(x-1)\). Define \(\Theta(x)=+\infty\) if \(q(x)\ge(2x-1)/(x-1)\); otherwise it is the unique positive solution of \(E(x,\Theta(x))=q(x)\). Then
\[
U_\tau'(x)\ge0\quad\Longleftrightarrow\quad\tau\le\Theta(x).
\]

Let \(\tau_*:=\inf_{x>2}\Theta(x)\). This is finite: the exact comparison below proves \(U_{1000}(10)<U_{1000}(5)\), so the mean value theorem gives a negative derivative somewhere in \((5,10)\), and thus \(\Theta(x)<1000\) for some \(x\). The infimum is attained. For \(\tau\in[0,1000]\), the function \(G=PD-LD_x\) is uniformly positive near \(x=2\), since \(L(2)=0\), \(P(2)>0\), and \(D(2;\tau)>0\) uniformly in this compact parameter interval. It is uniformly positive for all sufficiently large \(x\) as well: for \(x\ge1000\),
\[
D_\tau(x)\ge\log\frac{x^2}{x+1000}>2,\quad
D_{\tau,x}(x)\le\frac2x,\quad
L(x)=\int_2^x\psi(t)dt\le(x-2)P(x),
\]
so \(G\ge P(D-2(x-2)/x)>0\). Hence all points with \(\Theta(x)\le1000\) lie in a fixed compact subset of \((2,\infty)\), where the implicit threshold is continuous; its infimum is attained. The 2017 theorem of Kupán–Márton–Szász gives strict increase for \(0<\tau\le25\), so \(\tau_*\ge25\), while the comparison gives \(\tau_*<1000\).

For \(\tau\le\tau_*\), all derivatives on \(x>2\) are nonnegative, and the derivative is strictly positive on \((0,2)\); real analyticity including the removable extension at 1 rules out any constant subinterval, and therefore \(U_\tau\) is strictly increasing globally. For \(\tau>\tau_*\), at a minimizer of \(\Theta\) the derivative is negative, whereas \(U_\tau\) increases on \((0,2)\). Thus it is neither increasing nor decreasing. This proves the classification and shows that no finite \(\tau_1\) can satisfy part 3 of Qi–Li Problem 2.2.

## Exact comparison at \(\tau=1000\)

The two values are
\[
U_{1000}(10)=\frac{\log(9!)}{\log(110/101)},\qquad
U_{1000}(5)=\frac{\log24}{\log(205/201)}.
\]
For \(z>0\), \(z/(1+z)<\log(1+z)<z\), so
\[
U_{1000}(10)<\frac{110}{9}\log(9!),\qquad
U_{1000}(5)>\frac{1005}{20}\log24.
\]
Since \(9!/24^4=35/32<11/10\) and \((11/10)^{10}<24\), we have \(\log(9!)<(41/10)\log24\). Finally \(451/9<1005/20\), proving the strict comparison. The integer cross-multiplications are kernel-checked by [Lean](im-results/qi_li_gamma_transition_rational_checks.lean).

## Numerical certificates and remaining obligations

- [Frozen author program](im-results/qi_li_gamma_transition_certificate.py), blob 8e508963c362059209ab1d5387c1ab8dcf0fd024, contains the coarse 212/213 tests and witness at x=9. The pinned earlier README's claim of the sharper 212.4373/212.4374 script is not supported by that exact blob.
- [Agent 50 independent exact certificate](im-results/qi_li_contact50.py), commit abbad5e381e58b0d8ce6050ed6caf7527c905a60, blob e501429a3b502174ca8daff51459c10115c3d84e, proves a much sharper strict rational enclosure, unique contact, and complete critical-point structure up to tau=213. Local PASS: 21 positive cells, 160 convexity rectangles, exact point inequalities, and analytically justified tails. [Full review and proof](im-results/agent50-independent-review-contact.md), commit 824904e28f53b16600b0ceb0096bbaaefb2a0ad6. This is one independent mathematical ACCEPT. The primary journal source matches. The 2017 paper supplies the downward-closed mechanism, lower bound and numerical conjecture (212,213); the trivial impossibility of global decrease is prior-implied. The rigorous threshold/contact resolution is the substantive novelty scope. No count increment until the substantive novelty scope is determined.

- [Agent 64 independent review and global theorem](im-results/global-critical-points-agent64.md), [exact integer interval certificate](im-results/gamma64.py), [Lean scalar checks](im-results/Gamma64.lean). A64 independently matches the exact source and ACCEPTs the original analytic proof. Local PASS: 12-decimal threshold enclosure, 6061 complete compactified rectangle terminal cells excluding every later double zero up to x=64, analytic tail for x>=64, limiting constants and asymptotics. Strict Lean and leanchecker pass (not a formalization of Gamma or the whole interval algorithm). Matching push CI commit 96aeccc7e90c9867c72c7f23bfbbf7383d55ea69; no CI success claimed. The 30-decimal A50 enclosure above remains the strongest precision. The new global theorem awaits independent review.

- [Agent 50 global phase proof](im-results/agent50-global-phase.md), commit 3a778ad93f9312f562a178505ae16efc23abf677, extends the two-critical-point theorem from the local range to every finite tau above threshold. [Independent global exact checker](im-results/qi_li_global50.py), commit d19cf11120948bf3472981810e06084ccfb087af, blob a8e74575d64459ba4b1899d7e1493b715c79dde8: PASS 2002 compactified sign cells, 7 central negativity cells, 384 convexity cells and strict asymptotic constants. The smaller critical point tends to a in (5.595973171937641846852430843695,5.595973171937641846852430843696), with expansion a+b/tau+O(tau^-2); the larger grows as sqrt(tau/c) with explicit logarithmic correction, c in (0.255000974915975265774917852296,0.255000974915975265774917852297). Author-level complete companion theorem; independent review and external novelty gate pending.


- [Agent 6 independent one-dimensional proof and high-precision refinement](im-results/global-critical-agent6.md), proof blob 72c3f696664f36529e96f66f22bfdf5f0fa6f222. Independently confirms both A50 and A64's complete all-parameter phase theorem and ACCEPTs the frozen A53 original proof. The global 401-cell certificate uses only one-dimensional subdivision of x, enclosing the entire possible root y=h/(x+tau) via monotonicity. [Python checker](im-results/global_critical_agent6.py), [Lean checker](im-results/QiLiGlobal6Base.lean), [generator](im-results/export_global_critical_agent6.py): all 19 generated files pass strict Lean 4.36.0-rc2 locally. This is kernel verification of the finite rational inequalities and coverage, not the real Gamma analytic lemmas. [High-precision independent certificate](im-results/contact_high_agent6.py) proves the stronger strict bracket
Agent 81 independently audited the global phase argument and Agent 6's two-scale expansion. The audit accepts the theorem after correcting the displayed tail numerator to \(p=2hv-yK(2v+K)\); the interval verifier already uses this corrected expression. See [the independent review](im-results/agent81-independent-review-agent6-two-scale.md).
\[
212.437324847311952800326567222603703404266754733500080859
<\tau_*<
212.437324847311952800326567222603703404266754733500080860.
\]
It also proves a 62-decimal contact bracket, 50-decimal fold and large-parameter constants, an analytic critical-value gap of order (tau-T)^(3/2) with error O((tau-T)^(5/2)), convergent lower-branch series in 1/tau, and the refined upper expansion x_+=sqrt(tau) Z(1/log sqrt(tau))+W(1/log sqrt(tau))+O(tau^-1/2), with explicit analytic Z,W. These last new refinements await independent review. Exact CI branch head 663d4e9c72c812b4bc6f5614417c3b2e8ded60ff; initial matching run [49541940770](https://github.com/FlareZ123/sniper/actions/runs/49541940770) queued, not claimed successful. The exact 2017 numerical suggestion in (212,213) is on p.292 [primary text](https://emis.de/ft/40385#page=2); it is the substantive source target, not a second original count in addition to the prior-implied literal 2016 disproof.

## Prior work and source

- Feng Qi and Wen-Hui Li, “Integral representations and properties of some functions involving the logarithmic function,” *Filomat* 30(7) (2016), 1659–1674, DOI 10.2298/FIL1607659Q, Problem 2.2, p. 1663. [Original PDF](https://www.pmf.ni.ac.rs/filomat-content/2016/30-7/30-7-2-1664.pdf).
- Pál A. Kupán, Gyöngyvér Márton, and Róbert Szász, “A result regarding monotonicity of the Gamma function,” *Acta Univ. Sapientiae Math.* 9 (2017), 291–302, DOI 10.1515/AUSM-2017-0022. Theorem 1 proves strict increase for \(0<\tau\le25\); their parameter-ratio monotonicity result already supplies a downward-closed monotonicity regime and is not claimed as novel here.
- Scoped search on 2026-12-15 found no later global threshold classification in the returned literature; independent novelty review remains required.
