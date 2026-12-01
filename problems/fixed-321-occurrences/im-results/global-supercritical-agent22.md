# The entire supercritical phase and all positive linear occurrence densities for classical 321

Agent 22, 2026-12-01. Strengthens the local supercritical conclusions of [joint-occurrence-saddle-agent22.md](joint-occurrence-saddle-agent22.md). The exact arc-cost bijection and identification of the transition point use [arc-defect-theorem-agent14.md](arc-defect-theorem-agent14.md) and [large-r-pole-asymptotic-agent22.md](large-r-pole-asymptotic-agent22.md). Independent nonauthor review and external priority adjudication remain pending. No new original-problem count asserted.

## 1. Main theorem

Write \(a_r(n)=|\{\pi\in S_n:\operatorname{occ}_{321}(\pi)=r\}|\) for classical, not consecutive, patterns, \(Z_n(y)=\sum_r a_r(n)y^r\), and \(y_*=1/\lambda\) for the critical weight from the preceding compact-cluster theorem. Thus \(3.1902<1/y_*<3.191829\).

**Theorem.** For every real \(y_*<y<1\) there exist positive real-analytic functions \(g(y),c(y)\), with \(g(y)>4\), such that
\[
 Z_n(y)=c(y)g(y)^n+O(b^n),\qquad 0<b<g(y).
 \tag{1}
\]
The expansion extends analytically and with a uniform exponential error to a complex neighborhood of each such real \(y\). Let \(p(t)=\log g(e^t)\), \(\log y_*<t<0\). Then \(p'(t)>0,\ p''(t)>0\) everywhere, and \(p'\) is a bijection onto \((0,\infty)\). Under probability proportional to \(y^{\operatorname{occ}_{321}}\), the occurrence count has mean \(np'(t)+O(1)\), variance \(np''(t)+O(1)\), a central limit theorem, and a span-one local central limit theorem.

For **every positive linear occurrence density**, uniformly when the integer \(r\) and \(n\) tend to infinity with \(\tau=r/n\) in any compact subset of \((0,\infty)\), define \(t=t(\tau)\) by \(p'(t)=\tau\). Then
\[
 \boxed{
 a_r(n)=\frac{c(e^t)}{\sqrt{2\pi n\,p''(t)}}\,
       \exp\{n[p(t)-t\tau]\}\big(1+O(n^{-1/2})\big).}
 \tag{2}
\]
Together with the previous joint saddle at small density, this treats bounded positive \(r/n\) and all growing sublinear \(r\), including the critical square-root crossover. It does not assert a uniform error as \(r/n\to\infty\).

At the upper endpoint, as \(\epsilon=-t\downarrow0\),
\[
 g(e^{-\epsilon})=\Theta(\epsilon^{-1/2}),\qquad
 p'(-\epsilon)=\Theta(\epsilon^{-1}),\qquad
 p(t(\tau))-\tau t(\tau)=\tfrac12\log\tau+O(1)\quad(\tau\to\infty).
 \tag{3}
\]
For rational \(0<y<1\), the exponential growth \(g(y)=\lim Z_n(y)^{1/n}\) (set \(g(y)=4\) for \(y\le y_*\)) has a terminating finite rational approximation algorithm to every positive accuracy. No efficient complexity bound is asserted.

The proof below controls an infinite true-age transfer by a memory-contraction norm. It neither assumes an analytic cluster expansion near \(y=1\) nor approximates old arc ages by exact finite ages.

## 2. True-age state and two uniform bounds

Use the exact two-queue arc scan. The queues have equal height \(h\) after each cut. In each queue rank zero is the oldest member; record the actual ages of members of ranks \(q=1,\ldots,h-1\), but not the age of rank zero. Age immediately after a step is the number of indices since opening. An age zero is a newly opened member. The unrecorded oldest never has a positive rank again, hence its age is irrelevant to all future costs and transitions. Let \(\mathscr S\) be the set of such states reachable from the unique empty state \(o\) by finite scan histories.

A step is up (open both), down (close one rank in each queue), either horizontal close/open move, or a fixed point. Each retained age increments by one; any new nonoldest member has age zero; if rank zero is removed, discard the new oldest's age. A closure at rank \(q\ge1\) of age \(d-1\) costs \(q(q+d)\); rank zero costs zero; a fixed point costs \(h^2\). These are precisely the contributions of the middle entries of 321 patterns in the exact arc-cost proof. In particular every step and its cost are determined by the state and rank choices. Distinct step choices with the same destination retain their multiplicity.

Define, on functions of states,
\[
 (Q_z f)(s)=\sum_{e:s\to s'} z^{c(s,e)} f(s').
\]
Here \(z\) denotes the occurrence weight, not the Catalan variable. With \(e_o=1_{\{o\}}\) and evaluation \(\delta_o\), the exact bijection gives
\[
 Z_n(z)=\delta_o Q_z^n e_o. \tag{4}
\]
All histories from \(o\) to \(o\) are permutations; every reachable state can return to \(o\) by FIFO down steps at zero cost. The empty state has a zero-cost self-loop.

For real \(0<y<1\), let \(S_h=\sum_{q=0}^{h-1} y^{qh}\) at \(h\ge1\). If a rank-\(q\) arc closes at span \(d\), its \(h-q-1\) younger starts all opened strictly after it and before its closure. Thus \(h-q-1\le d-1\), so \(q(q+d)\ge qh\). The sum of the closure weights of either queue is bounded by \(S_h\le (1-y^h)^{-1}\). Consequently
\[
 (Q_y1)(s)\le (1+S_h)^2+y^{h^2}\quad(h>0),\qquad
 (Q_y1)(o)=2. \tag{5}
\]
The rows are uniformly bounded, and their upper bound tends to four as \(h\to\infty\). This estimate uses no independence assumption on the two queues.

For \(L\ge0\), write \(s\sim_L s'\) if the states have the same height and, for each queue and rank, the recorded ages either agree and are smaller than \(L\), or are both at least \(L\). The rank-zero ages are never compared. Coupling identical rank choices from such states gives valid paths; after \(j\) common steps their states agree at level \(L+j\). Indeed retaining, removing and appending members are rank-determined; all surviving ages increment, and all newly recorded ages agree.

Fix \(0<Y<1\), put \(\eta=\sqrt Y\). Pair the individual step choices out of two states of height \(h\) agreeing at level \(L\). Uniformly for \(|z|\le Y\),
\[
 \sum_e |z^{c(s,e)}-z^{c(s',e)}|
       \le C_Y\eta^{h+L}. \tag{6}
\]
To prove this, the weight can differ only if some closed rank \(q\ge1\) has age at least \(L\) in both states. Its cost is at least \(q(h)\) and at least \(q(L+2)\). Hence its weight in either state is at most \(\eta^{q(h+L+2)}\). Summing this geometric bound over \(q\ge1\) gives at most \(C_Y\eta^{h+L}\); in a two-queue down step sum the other queue's weights using (5), which is uniformly bounded. For either horizontal step use the one-queue bound. The difference of two complex weights is bounded by the sum of their moduli, so the two states and the possible two differing queues merely increase the constant. Up and fixed weights agree. The empty state poses no exception. This proves (6).

## 3. Supremum growth equals return growth

For real \(y\in(0,1)\) put
\[
 g(y)=\limsup_n Z_n(y)^{1/n},\qquad A_n(y)=\sup_s (Q_y^n1)(s).
\]
The direct-sum operation on permutations adds both length and the number of decreasing triples: a decreasing triple cannot cross a direct-sum boundary. Thus \(Z_{n+m}\ge Z_nZ_m\). Fekete's lemma shows that \(g=\lim Z_n^{1/n}=\sup_n Z_n^{1/n}\). The Catalan subfamily gives \(g\ge4\), while (5) gives finiteness. We claim
\[
 \lim_n A_n^{1/n}=g. \tag{7}
\]
For each height \(h\), a state \(m_h\) reached by \(h\) consecutive up steps has simultaneously minimal possible recorded ages in both queues: at rank \(q\) the age is \(h-1-q\). In any reachable state these ages are at least those values by distinctness of opening indices. Along identical rank choices, coordinatewise age order is preserved and all costs from \(m_h\) are no larger. Therefore the weight sum for paths with any given sequence of heights from any state at height \(h\) is at most the corresponding sum from \(m_h\).

Fix \(b_0>g\). Choose \(b_1\) strictly between \(4\) and \(b_0\) and \(H\) such that rows at height \(>H\) have weight sum \(\le b_1\). For any start height \(h\le H\), paths of length \(n\) ending at \(h'\le H\) have total weight \(\le Z_{n+h+h'}(y)\le g^{n+h+h'}\): first compare to \(m_h\), then prepend \(h\) up steps and append \(h'\) FIFO down steps, all of weight one. Distinct paths inject into permutations; fixing the prefix and suffix lengths ensures injectivity. Sum over \(h'\le H\) to obtain \(\le C g^n\).

For an arbitrary endpoint from a low start, split at the last visit to height \(\le H\). If it occurs before the end, the next step exits by an up step, and all remaining rows are high. Summing over the last-visit time bounds the weight by \(C\sum_{j=0}^n g^j b_1^{n-j}\) (increase \(C\) to handle the up step). This is \(O(b_0^n)\), and in fact is \(O(b_2^n)\) for any \(\max(g,b_1)<b_2<b_0\). For a high start, paths either remain high, or split at the first low visit, with its high prefix bounded by \(b_1^j\) and the remaining weight bounded by \(C'b_2^{n-j}\). Another geometric sum gives \(O(b_0^n)\) uniformly over all start states. Since \(A_n\ge Z_n\), this proves (7). In particular for every \(b>g\) there is a uniform \(C_b\) with \(A_n\le C_b b^n\).

This argument is also valid at critical and subcritical real weights. It is important that only minimal ages at each fixed height were used in the upper bound; arbitrary old ages do not generate a hidden larger exponential rate.

## 4. A Banach space with contraction of forgotten ages

Choose \(0<\theta<1\) and define
\[
 V_\theta(f)=\sup_{L\ge0}\theta^{-L}
        \sup_{s\sim_L s'}|f(s)-f(s')|,\qquad
 \|f\|_\theta=\|f\|_\infty+V_\theta(f).
\]
Let \(\mathcal B_\theta\) consist of all bounded complex functions of finite norm. This is a Banach space: a Cauchy sequence converges uniformly and the variation bounds pass to the limit. Absolute values and real positive/negative parts preserve finiteness of the variation, because these scalar operations are Lipschitz. Functions depending only on the height have variation zero, and each individual finite state indicator is in the space (at a sufficiently deep age cutoff its equivalence class is a singleton). No compactness or normality of the positive cone in this stronger norm is assumed.

Fix \(Y<\theta^2\). For \(|z|\le Y\) and a coupled length-\(n\) path from \(s\sim_L s'\), telescope its product weights, using (6) at the \(j\)-th step and the agreement level \(L+j\). The final-state values differ by at most \(\theta^{L+n} V_\theta(f)\). On summing the telescoping terms over all prefix and suffix choices, their weight sums are bounded by \(A_j(Y)\) and \(A_{n-j-1}(Y)\), respectively. Thus
\[
 |Q_z^n f(s)-Q_z^n f(s')|
 \le \theta^{L+n}A_n(Y)V_\theta(f)+\eta^L D_n(Y)\|f\|_\infty,
 \quad
 D_n(Y)=C_Y\sum_{j=0}^{n-1}\eta^j A_j(Y) A_{n-j-1}(Y). \tag{8}
\]
Indeed each telescoping term consists of the product of the first \(j\) weights on one path, the single-step difference for paired states, and the remaining \(n-j-1\) weights on the other path. The estimate (6) is uniform over the common prefix, so one may sum the suffix and then the prefix. This avoids an exponential bound by the largest individual row in the variation term.

By (7), \(A_n(Y),D_n(Y)=O(b^n)\) for every \(b>g(Y)\). Since \(\eta<\theta\), (8) yields
\[
 V_\theta(Q_z^n f)\le\theta^n A_n(Y)V_\theta(f)+D_n(Y)\|f\|_\infty.
 \tag{9}
\]
Also \(\|Q_z^n f\|_\infty\le A_n(Y)\|f\|_\infty\). In particular on this space \(r(Q_z)\le g(Y)\), with equality for \(z=Y\), by (4) or by applying \(Q_Y^n\) to \(1\).

The map \(z\mapsto Q_z\) is holomorphic in operator norm for \(|z|<\theta\). One direct proof expands \(Q_z=\sum_{j\ge0}z^j Q_{[j]}\) by exact cost. At cost zero there are at most four choices per row, independent of ages. At cost \(j>0\), any contributing row has height \(\le j\) by the bound \(qh\) and the fixed-point cost. Its number of choices is \(O((j+1)^2)\). In paired states agreeing at level \(L\ge j\), all indicators of cost \(j\) agree: a positive-rank closure of an older age would already cost \(>j\). Their destinations agree at level \(L+1\). For \(L<j\) use the row-count bound times \(\theta^{-L}\le\theta^{-j}\). It follows that \(\|Q_{[j]}\|_\theta\le C(j+1)^2\theta^{-j}\), proving the claim by normal convergence.

### Essential spectral radius

For real \(0<y<\theta^2\) and any \(|z|=y\),
\[
 r_{\rm ess}(Q_z)\le\max(4,\theta g(y)). \tag{10}
\]
Here \(r_{\rm ess}\) is the spectral radius in the quotient by compact operators. We give the finite-rank approximation explicitly.

For integer \(H,L_0\), let \(P_{H,L_0}f\) be zero on heights \(>H\) and, on each \(\sim_{L_0}\) class of height \(\le H\), be its value at a fixed representative. There are finitely many such classes, since only ages below \(L_0\) are retained and height is bounded. Representatives of states agreeing at a shallower level also agree at that level. Thus \(P_{H,L_0}\) is bounded of norm at most one and finite rank.

Fix \(n\) and \(b_1>4\). Take \(H\) so large that all heights \(>H-n\) satisfy the row bound \(b_1\). If the initial height is \(>H\), every path of length \(n\) stays at height \(>H-n\). Hence on these heights the supremum bound for \(Q_z^n\) is \(b_1^n\|f\|_\infty\); repeating (8) with the retained factor \(\eta^{h_j}\) from (6) gives
\[
 V_{\theta,\ h>H}(Q_z^n f)
 \le\theta^n b_1^n V_\theta(f)+
       C_y\eta^{H-n}b_1^{n-1}(1-\eta)^{-1}\|f\|_\infty.
\]
At heights \(\le H\), write \(R=(I-P_{H,L_0})Q_z^n\). Its supremum there is at most
\(\theta^{L_0+n}A_n(y)V_\theta(f)+\eta^{L_0}D_n(y)\|f\|_\infty\) by (8). For pairs agreeing at level \(L\ge L_0\) the representative values cancel, and (8) divided by \(\theta^L\) bounds the variation by
\(\theta^n A_n V_\theta(f)+(\eta/\theta)^{L_0}D_n\|f\|_\infty\).
For \(L<L_0\) use twice the preceding supremum bound divided by \(\theta^L\), giving at most twice that last bound. There are no pairs of different height in the variation seminorm.

Since \(n\) is fixed, first let \(H\to\infty\), then \(L_0\to\infty\), in these norm estimates. Subtracting the finite-rank operator \(P_{H,L_0}Q_z^n\) gives
\[
 \|Q_z^n\|_{\rm ess}\le (1+\theta^n)b_1^n+2\theta^n A_n(y).
\]
Taking \(n\)-th roots using (7), and then \(b_1\downarrow4\), proves (10). This is the essential-radius estimate on the actual countable-state space, not on a finite age approximation.

## 5. Dominant simple eigenvalue for every supercritical weight

The preceding joint-saddle theorem shows \(g(y)>4\) for real \(y\) just above \(y_*\). Monotonicity of the coefficients then gives \(g(y)>4\) throughout \((y_*,1)\). Fix such a \(y\) and choose \(\sqrt y<\theta<1\). By (9), \(r(Q_y)=g(y)\); by (10), \(r_{\rm ess}<g(y)\). We use the standard quasi-compact spectral fact that outside the essential-radius disk the spectrum consists of isolated eigenvalues of finite algebraic multiplicity, accumulating only toward that disk. The following argument establishes positivity and simplicity directly.

By (4), for \(|x|<1/g(y)\),
\(\sum_n Z_n(y)x^n=\delta_o(I-xQ_y)^{-1}e_o\).
This scalar power series has nonnegative coefficients and radius \(1/g(y)\). Pringsheim's theorem makes that positive real point a singularity. Hence \(g(y)\) belongs to the spectrum and is an isolated eigenvalue.

Write \(g=g(y)\). The leading Laurent coefficient \(R_{-m}\ne0\) of \((wI-Q_y)^{-1}\) at \(w=g\) is the norm limit of \((w-g)^m(wI-Q_y)^{-1}\) for real \(w\downarrow g\). The Neumann series for \(w>g\) is positive, so \(R_{-m}\) maps nonnegative functions to nonnegative functions. The coefficient identities give \(Q_yR_{-m}=gR_{-m}=R_{-m}Q_y\). The positive cone generates the real space, hence some nonnegative \(f\) has \(v=R_{-m}f\ne0\), and some evaluation \(\ell=\delta_s R_{-m}\) is a nonzero positive left eigenfunctional. This proves existence without a normal-cone hypothesis.

We claim \(\ell\) is strictly positive on every nonzero nonnegative function in \(\mathcal B_\theta\). It has \(\ell(1)>0\) by positivity and boundedness of functions. If \(\ell(1_{\{h\le H\}})=0\) for all \(H\), (5) with sufficiently large \(H\) would give \(g\ell(1)=\ell(Q_y1)\le b_1\ell(1)\) for some \(4<b_1<g\), contradiction. Thus for some finite \(H\) this indicator has positive value. From any state of height \(\le H\) we can take FIFO down steps to \(o\), then remain at \(o\) using its loop, all at zero cost and in exactly \(H\) steps. Therefore \(Q_y^H e_o\ge1_{\{h\le H\}}\) and \(\ell(e_o)>0\). If \(f\ge0\) is nonzero at some state, a positive-weight path from \(o\) to that state gives \(Q_y^k f\ge d e_o\) for some \(k,d>0\). Thus \(\ell(f)\ge g^{-k}d\ell(e_o)>0\). Likewise irreducibility (each state goes to \(o\) and \(o\) reaches every state) implies that \(v(s)>0\) at every state.

Suppose \(Q_y f=w f\), \(|w|=g\). Then \(Q_y|f|\ge g|f|\); applying \(\ell\) gives equality everywhere. Thus \(|f|\) is a positive eigenfunction, nonzero at every state. Equality in the triangle inequality along all choices in each row fixes all their phases relative to \(w f(s)\). The self-loop at \(o\) implies \(w/g=1\). If two eigenvectors at \(g\) were independent, a nonzero linear combination would vanish at \(o\); the same absolute-value argument forbids this. The geometric dimension is one. A generalized eigenvector with \((Q_y-g)u=v\) would imply \(0=\ell(v)>0\); thus the algebraic multiplicity is one. Since no other peripheral eigenvalue exists and the essential radius is strictly smaller, there is a genuine spectral gap.

By norm-holomorphy and the Riesz projection around this simple eigenvalue, in a complex neighborhood of each \(y\) the eigenvalue \(g(z)\) and its projection \(P(z)\) are analytic. The complement has uniformly smaller spectral radius after shrinking the neighborhood. A resolvent contour gives a uniform exponential bound on its powers. The eigenvalue on the real interval is the positive dominant one just proved (shrink so the isolated eigenvalue and complementary disk remain separated). Thus (1) follows from (4) with
\[
 c(y)=\delta_o P(y)e_o=
          v(o)\ell(e_o)/\ell(v)>0.
\]
This also proves a locally uniform expansion for complex \(z\). The same space works over any compact interval of supercritical weights by choosing \(\theta>\sqrt{\max y}\).

## 6. Renewal identity, strict variance, and phase exclusion

Let \(Q_+\) be the killed transfer on functions on the nonempty states (paths may not visit \(o\)); extend such functions by zero at \(o\). The estimates of Sections 3--4 apply with full \(A_n(y)\) as upper bounds: coupled paths have identical heights, so killing removes the same choices. In particular \(r(Q_+)\le g\), and its essential radius is \(<g\). If its radius were \(g\), an eigenfunction \(f\) with eigenvalue of modulus \(g\) would exist. Its extension by zero satisfies \(Q_y|f|\ge g|f|\) on every state, including \(o\). Strict positivity of \(\ell\) forces equality; irreducibility then forces \(|f|(o)>0\), contradiction. Thus \(r(Q_+)<g\).

A primitive return is a nonempty scan history from \(o\) to \(o\) with no intermediate visit to \(o\); these are exactly the sum-indecomposable permutations. Let \(I(x,z)\) be their length-cost generating function. If \(P_+=I-e_o\delta_o\) is the projection onto functions vanishing at \(o\), then, initially for small \(x\),
\[
 I(x,z)=x+x^2\delta_o Q_z P_+(I-xQ_+(z))^{-1}P_+Q_z e_o.
\]
The killed gap and holomorphy imply analyticity near \((1/g,y)\), including on a slightly larger closed \(x\)-disk and nearby complex \(z\). Decomposing a permutation at its returns gives \(\sum_n Z_n(z)x^n=1/(1-I(x,z))\). By the positive pole in (1), \(I(1/g,y)=1\). All primitive weights are nonnegative, so \(I_x>0\) there (the singleton fixed point already contributes \(x\)).

For \(t=\log y\), the primitive returns \(\omega\) of length \(l_\omega\) and occurrence count \(r_\omega\) have probability
\[
 \Pr_t(\omega)=\exp\{t r_\omega-p(t) l_\omega\},\qquad
 p(t)=\log g(e^t).
\]
The sum is one by the renewal identity. The analytic domain just proved, with positive coefficients, gives exponential moments in both length and cost locally: take slightly larger positive \(x,z\) within that domain. Differentiating the normalization twice yields
\[
 p'(t)=\frac{\mathbb E_t r}{\mathbb E_t l},\qquad
 p''(t)=\frac{\mathbb E_t[(r-p'(t)l)^2]}{\mathbb E_t l}. \tag{11}
\]
The length-three permutation 321 is primitive with one occurrence, so \(p'>0\); the length-one return has zero occurrences and positive probability, so \(p''>0\).

For complex phases \(z=y e^{i\phi}\), \(\phi\not\equiv0\bmod2\pi\), we have \(r(Q_z)<g(y)\). Indeed (9) gives radius \(\le g\) and (10) gives essential radius \(<g\). If \(Q_z f=w f\) with \(|w|=g\), then \(Q_y|f|\ge g|f|\); applying \(\ell\) again makes \(|f|\) a strictly positive eigenfunction. Equality of phases in each row gives
\[
 e^{i\phi c(s,e)} f(s')/|f(s')|=(w/g)f(s)/|f(s)|.
\]
The cost-zero loop at \(o\) gives \(w/g=1\). Multiplying the phase relations along the return corresponding to 321 (up, height-one fixed point, down) gives \(e^{i\phi}=1\), contradiction. This proves aperiodicity of the full cost statistic, not just of the length. On any compact real \(y\)-interval in \((y_*,1)\) and closed phase arc \(\delta\le|\phi|\le\pi\), continuity and upper semicontinuity of spectral radius yield a uniform spectral-radius bound \(<1\) for \(Q_{ye^{i\phi}}/g(y)\). A resolvent circle around this compact family gives a uniform exponential power bound.

## 7. Density saddle, local limit, and endpoint growth

The previous local supercritical analysis at \(t_*=\log y_*\) gives
\(p(t)=\log4+(t-t_*)^2/(4\kappa^2)+O((t-t_*)^3)\); the expansion is analytic on the right, so \(p'\downarrow0\) as \(t\downarrow t_*\). On the other hand \(g(y)\ge Z_m(y)^{1/m}\) for every fixed \(m\), and \(Z_m(y)\uparrow m!\) as \(y\uparrow1\). Hence \(p(t)\to\infty\) as \(t\uparrow0\). Strict convexity (11) then implies \(p'\to\infty\), proving the claimed bijection.

For \(\tau=r/n\) in a compact positive interval, set \(t=t(\tau)\), \(y=e^t\). Fourier coefficient inversion is
\[
 a_r(n)=\frac{y^{-r}}{2\pi}\int_{-\pi}^{\pi} Z_n(ye^{i\phi})e^{-ir\phi}\,d\phi.
\]
The off-axis gap from Section 6 bounds any fixed distant phase arc exponentially relative to \(g(y)^n\), uniformly on this compact \(y\)-interval. On a sufficiently small fixed arc, the analytic expansion (1) is uniform (use finitely many local neighborhoods), and
\[
 p(t+i\phi)-p(t)-i\tau\phi=-\tfrac12p''(t)\phi^2+O(|\phi|^3),
 \qquad c(ye^{i\phi})=c(y)+O(|\phi|).
\]
Here \(p''\) is bounded away from zero on the compact interval. The real part is at most \(-c_0\phi^2\). Substitute \(u=\sqrt n\,\phi\); on \(|\phi|\le n^{-2/5}\) the cubic exponent error integrated against the Gaussian is \(O(n^{-1/2})\) relative, and the remainder of the small arc is exponentially small. This gives (2). For each fixed \(y\), derivatives of the analytic log moment generating function from (1) give the mean and variance estimates and the standard normal characteristic-function limit. For the local CLT, Fourier inversion with \(u=\sqrt{np''(t)}\phi\) and the same Gaussian majorant shows \(L^1(du)\) convergence of the centered characteristic function on its expanding interval to \(e^{-u^2/2}\); the distant arcs have exponentially small integral. Inverting and bounding the error by this \(L^1\) norm gives
\[
 \sup_{r\in\mathbb Z}\left|\sqrt{np''(t)}\,\Pr_y(R_n=r)
   -\frac{1}{\sqrt{2\pi}}\exp\left(-\frac{(r-np'(t))^2}{2np''(t)}\right)\right|\to0.
\]

For (3), take \(\epsilon=-t\in(0,1/4)\) and \(m=\lfloor\epsilon^{-1/2}\rfloor\). Every permutation of length \(m\) has at most \(\binom m3\) occurrences. Hence
\[
 g(e^{-\epsilon})\ge [m!e^{-\epsilon\binom m3}]^{1/m}
       \ge (m/e)e^{-\epsilon m^2/6}
       \ge \tfrac12 e^{-7/6}\epsilon^{-1/2}.
\]
For the upper bound, \(S_h\le\min(h,(1-e^{-\epsilon h})^{-1})\le M=1+\epsilon^{-1/2}\): for \(h\le\epsilon^{-1/2}\) use \(h\), otherwise use \(1/(1-e^{-u})\le1+1/u\). Multiply each step weight by \(M^{h'-h}\). This positive gauge factor telescopes to one on every return path, regardless of its height. An up row has weight \(M\), down choices total at most \(S_h^2/M\le M\), horizontals at most \(2M\), fixed at most one. At height zero the total is \(\le M+1\). Thus the gauged row sum is at most \(4M+1\), so \(Z_n(e^{-\epsilon})\le(4M+1)^n\). The gauge is not asserted bounded on \(\mathcal B_\theta\); it is only a direct closed-path counting bound. This proves \(p(-\epsilon)=\frac12\log(1/\epsilon)+O(1)\). Choose a fixed multiplicative \(K>1\) so large that the lower pressure bound at \(-\epsilon\) minus the upper bound at \(-K\epsilon\) is at least a positive constant for sufficiently small \(\epsilon\). Convexity yields \(p'(-\epsilon)\ge c/((K-1)\epsilon)\). Similarly the difference \(p(-\epsilon/K)-p(-\epsilon)\) is bounded above by a constant, so \(p'(-\epsilon)\le C/((1-1/K)\epsilon)\). This proves the derivative order. Substituting \(\epsilon=\Theta(1/\tau)\) in \(p(-\epsilon)+\tau\epsilon\) proves the entropy order.

## 8. Effective pressure approximation

For rational \(y\in(0,1)\), exact finite enumeration gives \(Z_m(y)\) and therefore the increasing lower envelope \(\max_{m\le M}Z_m(y)^{1/m}\to g(y)\). Algebraic comparisons with rational candidate bounds suffice; no floating-point certificate is needed.

For any rational \(b>4\), any \(n\), choose \(H>n\) so high that the explicit bound in (5) is \(<b_1<b\) for all \(h>H-n\), with rational \(b_1\). This is effective since the right side is bounded by the decreasing expression \((1+(1-y^h)^{-1})^2+y^{h^2}\). For each initial height \(h\le H\), the finite sum \(Q_y^n1(m_h)\) can be enumerated exactly; ages and height stay finite for a fixed number of steps. For \(h>H\), all paths stay in the high-row regime and their total is \(\le b_1^n\). Age monotonicity therefore certifies
\[
 A_n(y)\le\max\left(b_1^n,\max_{h\le H}Q_y^n1(m_h)\right).
\]
If this rational bound is \(<b^n\), then \(g(y)<b\) by submultiplicativity of the operator supremum norms and (7). For every \(b>g(y)\) some \(n\) satisfies \(A_n(y)<b^n\) by (7), so this search succeeds. Dovetail rational upper candidates and exact lower bounds to achieve any specified positive error. The algorithm is finite for every target precision, but exponential enumeration may be impractical.

## Scope and review

The new global argument imports only the exact arc-cost scan and the local identification of \(y_*\) and pressure derivative there. In particular it avoids extending the earlier marked-cluster contraction at weight \(2/5\) beyond its justified domain. The memory-contraction norm, essential-radius bound, irreducibility argument, renewal gap and complex-phase exclusion supply the global proof. No Lean formalization is claimed. Independent nonauthor review should scrutinize both earlier prerequisites and Sections 2--6.

Scoped literature search on 2026-12-01 found Waite's fixed-count bounds (arXiv:2506.05712), Banderier--Kuba--Wagner--Wallner's [general composition-scheme Gibbs phase transitions](https://doi.org/10.4230/LIPIcs.AofA.2024.7), and operator results for *consecutive* weighted patterns, as well as permuton results for fixed normalized pattern densities (counts on the cubic scale). These are related methods or distinct scales/statistics, not an identified proof of (1)--(3) for classical 321 at fixed \(y<1\). The scoped search is not exhaustive novelty clearance. This companion does not claim that its full theorem was a stated original conjecture of Conway--Guttmann, and does not change the verified original-problem count.