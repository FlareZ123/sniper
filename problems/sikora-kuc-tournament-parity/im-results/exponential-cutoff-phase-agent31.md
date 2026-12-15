# Exponentially reliable sparse mixed-phase branch with cutoff-relative exceptional absorption

Agent 31, 2026-12-15, issue #6610. Author-level partial theorem, independent review and external priority pending. It strengthens the global portion of [minority-weighted mixed resonance](minority-weighted-moment-agent31.md), exact revised proof blob d056dfa9d14f1e8bef18346ed77a45421fb7716b (research checkpoint ebd808d535ab84ee058e3856eb1406037b204401). The earlier conditional second-moment bound remains true. This note gives exponentially small conditional phase failure and a compatible shared-marker absorption for the biased-unary phase branch. It does not claim rank-ready smoothing for the complementary balanced-unary branch.

## 1. Statement

Use the deterministic homogeneous-inter-core transitive model, row defect sets \(E_i(x)\), incoming rates \(e_i(y),w(y)\), and \(\lambda_i\in[\delta,L]\) from the linked proof. The core count is \(K\ge cm\), total intensity is at most \(m\), and \(\int_U w\le RL K\). Fix an interior interval \(I=[a,b]\), \(0<\tau<2\min(a,1-b)\), and \(\zeta>0\). Let \(T_i(I)\) be the FULL residual rate of rows projectively \(\tau\)-near a threshold in \(I\). The unary target \(u\) can be arbitrary on every core. Let \(D_U\) be the actual independent residual Poisson list in the phase identity, and put

    A_i(D_U)= integral_(r_i(x) in I) u(x)(-1)^{#(D_U intersect E_i(x))} dmu(x).

**Conditional phase theorem.** There are \(C,\kappa_*>0\) depending only on \(\delta,L,R,\tau,I,\zeta\) and a fixed fraction \(\alpha>0\), not on any incoming degree or private rate, with the following property. For every deterministic \(D_U\) for which at least \(\alpha K\) cores satisfy

    |A_i(D_U)| >= T_i(I)+zeta,                                (8)

one has, averaging over independent Poisson core lists only,

    |E_core exp(i Phi(D_U,D_cores))| <= C exp(-kappa_* K).     (9)

The same bound with exponent \(-\kappa_0 K/(1+B)\), \(\kappa_0>0\) independent of \(B\ge1\), holds if one assumes \(w\le B\) on the entire residual. More generally one may use any \(B\) with \(B\mu\{w>B\}\le\epsilon K\), for the explicit parameter order in Section 3, obtaining that exponent. The logarithmic choice in the linked proof gives \(1\le B\le B_{\max}\) with \(B_{\max}\) fixed solely by these local parameters, establishing (9) without a second moment.

Consequently, if \(P_{\rm bad}\) is the ordinary residual Poisson probability of failure of (8),

    b_m <= C sqrt(m) [exp(-kappa_* K)+P_bad].                  (10)

When total intensity is \(m\), this follows by central Poisson extraction. For arbitrary intensity at most \(m\) we assert the conditional phase and Poisson weighted-mass bounds, not a central extraction at a mismatched count.

The earlier variance proof had \(O(1/K)\) failure even with no bad residuals. The improvement here comes from making the scored pools conditionally independent before revealing their base labels. The entire selected core, not merely its two variable labels, is reference-replaced in the *other* cores' local phase tests; this incurs no score-transfer error, and all interactions remain rank-one.

## 2. Two elementary exponential bounds

### 2.1 Sparse-coordinate bounded differences

Let independent random variables \(X_1,\ldots,X_K\) have a distinguished inactive value \(\bot\) with \(\Pr(X_i\ne\bot)\le\theta\). Suppose a real bounded function \(F\) changes by at most \(D\) when one coordinate is replaced by \(\bot\), uniformly in the remaining coordinates. Its Doob martingale differences \(Z_i\) have conditional mean zero, \(|Z_i|\le2D\), and conditional second moment at most \(\theta D^2\). Indeed, with previous variables fixed, integrate future variables to get \(g_i(x)\), and use \(|g_i(x)-g_i(\bot)|\le D\); the variance is at most the second moment around \(g_i(\bot)\).

For any \(t>0\) and \(0<s\le1/(2D)\), the elementary Taylor bound \(e^{s z}\le1+sz+\tfrac12 e\,s^2 z^2\) for \(|sz|\le1\) gives

    P(F-EF >= t) <= exp(-s t + (e/2)s^2 theta D^2 K).        (11)

The lower tail follows by negation. At \(t=a\theta K\) choose \(s=\min(1/(2D),a/(eD^2))\), giving exponent at most \(-sa\theta K/2\). If \(D=0\) the function is constant. This establishes exponential concentration at scale \(\theta K\), not the weaker \(\theta^2 K\).

### 2.2 Poisson bounded differences with integrated influence

Let a bounded real functional \(F\) of a finite Poisson list of intensity \(\nu\) have add-one change bounded by \(d(y)\le D\), with \(V=\int d(y)^2d\nu(y)\). Then for \(0<s\le1/(2D)\),

    P(F-EF <= -t) <= exp(-s t + (e/2)s^2 V).               (12)

Here is a direct proof avoiding a black-box Poisson concentration theorem. Write \(M=\nu(X)\); \(M=0\) is trivial. Approximate the Poisson list by the union of \(n\) independent slots, each empty with probability \(1-M/n\), otherwise a single label with law \(\nu/M\), for \(n>M\). In the Doob argument of (11), the conditional second moment is at most \((1/n)\int d^2d\nu\), since the comparison empty slot has zero difference, and the difference for label \(y\) has magnitude at most \(d(y)\). The martingale difference bound is \(2D\), so the specified range of \(s\) is sufficient. The sum of conditional variances is at most \(V\). Apply the same exponential-moment proof. The binomial count converges in total variation to \(\operatorname{Pois}(M)\): point probabilities converge at every fixed integer, and both tails are bounded by \(M/J\) above \(J\). Conditional on each count the labels are iid with the same law, so the list law converges in total variation too. Boundedness of \(F\) yields convergence of its means and exponential moments at fixed \(s\); the mgf inequality passes to the limit, giving (12) with the stated safe range \(s\le1/(2D)\).

In particular, when \(D\le D_0(1+B)\) and \(V\le V_0(1+B)K\), a deviation \(t=aK\) has probability at most \(\exp[-c_a K/(1+B)]\). Choose \(s=s_0/(1+B)\) with \(s_0\le\min(1/(2D_0),a/(eV_0))\); if a denominator is zero omit its restriction. Then \(-st+(e/2)s^2V\le-a s_0 K/(2(1+B))\).

## 3. Proof of the conditional phase theorem

Fix \(D_U\) satisfying (8). Fix the local witness parameters of Section 2 of the linked proof with integrated minority \(M=2R\), gap \(\zeta\), and the present \(I,\tau,\delta,L\). Let \(J\ge2,\eta>0\) be its uniform finite count and squared circular-gap constants, valid in particular for even counts. Increase \(J\) to an even integer. The constants are independent of total private measure, incoming degree, and \(D_U\). Fix a deterministic subset of at least \(\alpha K\) good cores.

Sample all core count parities. Each is even with probability at least \(1/2\), independently. By the elementary Chernoff bound, except \(\exp(-c_1 K)\) probability at least \(\alpha K/4\) good cores are even. Fix the parities with that property. Their conditional counts and labels remain independent Poisson lists conditioned on parity.

Choose a cutoff \(B\ge1\), and let \(U_B=\{w\le B\},U^B=\{w>B\}\). A choice with uniformly bounded \(B\) will be made below. Independently for each good even core activate with probability \(\theta\); it is selected only if additionally its conditional count is in \(\{2,4,\ldots,J\}\). All other cores are unselected. The selection probability of each eligible core is at least \(p_0\theta\), for \(p_0>0\) depending only on \(\delta,L,J\); e.g. its probability of count 2 has that lower bound. Chernoff gives at least \(p_0\alpha\theta K/8\) selected cores except \(\exp(-c_2\theta K)\) probability.

Reveal the selected set and every unselected list, but **not** the selected counts or labels. Each selected core has an independent truncated even Poisson count \(n\in[2,J]\). Conditional on each \(n\), generate \(n-2\) iid base labels and two iid pairs of alternatives. Eventually choose one label from each pair by independent fair bits. This exactly reproduces the original law.

For a selected core \(i\), let \(Z_i(y,X_i)\) be the product of its *entire* list's deviations from the reference sign \(s(y,x)/(-b_i(y))\), where \(X_i\) is its two hidden choice bits. Since \(n\) is even, the reference sign factor is 1 and \(Z_i\) equals the actual full sign product. For test labels in \(U\), \(f_0(y)\) is the fixed unary sign times the product of the residual and unselected actual lists' signs (and the selected reference parity factors, all 1). In particular \(f_0\) is independent of every selected count and label pool. The core test integral on \(M_i\) depends on the selected list \(i\) alone, since all other core arcs are homogeneous and count parities fixed. Its signed rank density \(g_i\) satisfies \(|\lambda_i\int_I g_i|=|A_i|\), including any nonconstant unary marks.

Let \(h_i(X_i)\) be this core integral plus

    integral_(U_B) f_0(y) [Z_i(y,X_i)-1] dmu(y).

The mixed difference of \(h_i\) is exactly the local witness integral with test rows \(s(y,x)\) on \(U_B\), test weight \(f_0\), and the indicated signed rank density. The normalized integrated minority is at most \(2R\); the near-threshold rate on \(U_B\) is at most \(T_i(I)\). Thus (8) applies. For some even \(n\in[2,J]\), the mean squared mixed circular gap is at least \(\eta\). Every such count has conditional probability at least \(p_1>0\) in the truncated even Poisson law, uniformly for \(\lambda_i\in[\delta,L]\). With \(d_0^2=\eta p_1/2\), the probability of mixed gap at least \(d_0\) is at least \(\eta p_1/(2\pi^2)=p_2>0\). (The gap is at most \(\pi\).)

Crucially these good-gap indicators, defined on the selected pools and counts, are independent conditional on the selected set and unselected lists. No good-gap event is used to condition hidden bits. Another Chernoff bound gives at least

    G >= gamma theta K,  gamma=p_0 alpha p_2/16,

such gaps except \(\exp(-c_3\theta K)\) probability (adjust constant factors for small \(K\)). Fix \(q<1\) from the four-option gap bound at \(d_0\), valid after arbitrary rank-one sign multipliers, as proved in Section 3.3 of the linked proof. Write \(a_q=-\log q\).

For each selected core let \(H_i\subset U_B\) be the union of the defect rows of its \(n-2+4=n+2\) generated labels, and for unselected cores set \(H_i=\varnothing\). This is a function of its own activation, count and labels only; it is independent across cores conditional on residual and parity data, even though we condition on unselected lists elsewhere in the proof. Let \(D_*=(J+2)R\), so \(\mu(H_i)\le D_*\). At fixed \(y\),

    P(y in H_i) <= theta (J+2)e_i(y)/delta.

For \(k(y)=\sum_i1_{H_i}(y)\), put \(J_{\rm int}=\int_{U_B}k(y)1_{k(y)\ge2}d\mu\). Independence and the factorial second moment bound give

    E J_int <= theta^2 (J+2)^2/delta^2 * B RL K.

Replacing a coordinate \(H_i\) by the empty set changes \(J_{\rm int}\) by at most \(2D_*\), since the integer function \(k1_{k\ge2}\) changes by at most 2 per unit. That coordinate is nonempty with probability at most \(\theta\). Apply (11) with \(D=2D_*\).

Choose positive \(c_J,c_H\) so \(2c_J+c_H\le a_q\gamma/2\). Fix \(0<\theta_0\le1\) so \(\theta_0(J+2)^2 RL/\delta^2\le c_J/2\). Choose \(\epsilon>0\) with \(2\epsilon\le c_H\theta_0\). Choose \(B_{\max}>1\) with \(\epsilon\log B_{\max}>RL\); the first-moment layer-cake argument gives a \(B\in[1,B_{\max}]\) with \(B\mu(U^B)\le\epsilon K\). Or, if there is a specified pointwise incoming bound \(B\ge1\), take that \(B\) directly and \(U^B=\varnothing\), without using \(B_{\max}\). Set \(\theta=\theta_0/(1+B)\). Then

    E J_int <= c_J theta K/2,       mu(U^B) <= c_H theta K.

Inequality (11) gives \(J_{\rm int}\le c_J\theta K\) except \(\exp(-c_4\theta K)\), with \(c_4>0\) independent of \(B\). All constants were chosen from fixed local parameters and fraction \(\alpha\), prior to the cutoff. The inequalities involving the chosen selected set and high scores and this interaction bound hold simultaneously with failure at most \(C e^{-c_5\theta K}\), by the union bound under the original auxiliary law. We do not condition the hidden law on these events.

Now reveal all selected counts, base labels and alternative pools, keeping only the two independent fair bits for each selected core hidden. The low residual integral is \(\int_{U_B}f_0\prod_{i:y\in H_i}Z_i\,d\mu\) exactly. After subtracting the constant and local \(h_i\)'s its interaction is the same signed monomial expansion as before, with total coefficient variation at most \(2J_{\rm int}\). Every \(Z_i\) is a rank-one sign of its two bits, even when it includes all its fixed base-label factors. On the high test tail the entire residual phase is a signed superposition of rank-one monomials of coefficient variation at most \(\mu(U^B)\). Apply the same absolutely convergent Taylor expansion (all monomial products remain rank-one). For the good-gap set of size \(G\) observable in the reveal,

    |E_hidden exp(i Phi)| <= q^G exp(2J_int+mu(U^B))
                         <= exp(-a_q gamma theta K/2)

on the good reveal. Unlike the earlier proof there is no comparison of a provisional actual score to a reference score: the local \(h_i\) was defined using the reference replacements from the start. All events are observable without knowing the hidden fair bits. On the remaining reveals the modulus is at most 1. Average, including the initial parity failure, to get \(C\exp[-c_6\theta K]\). This proves (9) and the relative version, with \(\kappa_0=c_6\theta_0\) and \(\kappa_*=\kappa_0/(1+B_{\max})\). The Poisson identity and Stirling's central lower bound give (10).

## 4. Incoming-bounded phase branch with arbitrary unary marks

On a deterministic residual \(U\) with \(w\le B\), \(B\ge1\), write

    r_i(x)=mu(E_i(x)),
    a_i(I)= integral_(r_i^rank(x) in I) u(x) exp(-2 r_i(x)) dmu(x).

Here \(r_i^{\rm rank}\) denotes the core rank and \(r_i\) the row defect rate. Suppose a fixed fraction of cores satisfy

    |a_i(I)| >= T_i(I)+2 zeta.                              (13)

Retain those cores, treating the others as residual with homogeneous interfaces. Equivalently, work directly with their fixed subfamily; their \(w\) only decreases and the near-threshold count does not change, since the deselected homogeneous cores are not \(\tau\)-near any interior threshold. Write \(K'\) for the retained count, comparable to \(K\). Choose \(\sigma_i=\operatorname{sgn} a_i\). For the independent residual Poisson list let

    F(D_U)=sum_i [sigma_i A_i(D_U)-T_i(I)-zeta].

The Poisson sign formula gives \(EF\ge\zeta K'\). An added residual label changes \(F\) by at most \(2w(y)\), so \(D=2B\) and \(V\le4 B RL K'\) in (12). The probability \(F<\zeta K'/2\) is at most \(C\exp[-c_7 K'/(1+B)]\), with \(c_7>0\) independent of \(B\). Every positive summand is at most \(L\); thus outside this event at least \(\zeta K'/(2L)\) cores satisfy (8). Apply Section 3 relative bound and the universal unary phase identity. Absorbing the fixed retention fraction into constants, the weighted Poisson mass obeys

    E[2^N 1_E] <= C exp[-c_8 K/(1+B)].                      (14)

All constants depend on the fixed local parameters and fraction of (13), not on \(B\). This includes constant-on-core unary marks with \(T_i\le\lambda_i|I|e^{-2R}-2\zeta\). More generally it applies when the marked, defect-rate-weighted signed density has a sufficiently strong interval bias; no constancy assumption is needed.

## 5. Compatible exceptional-region transfer for the phase branch

Let \(H\subset U\) be a deterministic shared exceptional region, no restrictions on its internal kernel or interfaces. On its complement assume the exact structural model above, and \(w\le B\) there. Condition on the actual Poisson list \(Y_H\) in \(H\) and all internal edges there; the complement unary target becomes \(u_Y(x)=u(x)\prod_{y\in Y_H}s(x,y)\) (if stochastic interfaces, augment the independent labels by their realized signs). For each fixed \(Y_H\) call it biased if a fixed fraction of the cores satisfy (13) with \(u_Y\) and the complement row defect rates and threshold counts. Assume deterministic complement arcs. Equation (14) applies to each biased \(Y_H\) with the same constants. Dropping the parity constraints on \(Y_H\), and then integrating the factor \(2^{|Y_H|}\), bounds the full weighted Poisson mass on biased exceptional samples by

    E[2^N 1_E 1_{Y_H biased}]
       <= C exp[mu(H)-c_8 K/(1+B)].                       (15)

Thus if \((1+B)\mu(H)\le c_8 K/2\), this part is exponentially negligible with the relative exponent \(K/(1+B)\). In particular the logarithmic cutoff condition \(B\mu\{w>B\}\le\epsilon K\), with \(\epsilon\le c_8/4\), is sufficient when \(H\) is that high incoming set and \(B\ge1\). This is a noncircular relative exceptional budget: the acceptable coefficient is fixed by the local minority-weighted witnesses before the high incoming cutoff. All actual labels of \(H\) are retained in the original problem, not erased. The estimate uses the biased conditional *actual* exceptional list and the unary Poisson identity on the complement, so it avoids confusing the complement list of the phase expansion with the successful actual sample.

## 6. Scope and remaining gate

The direct previous bound under a fixed full-residual shortage remains valid. Here the conditional phase remainder improves from polynomial to exponential, the constants scale as \(K/(1+B)\) when \(B\) is specified, and the entire biased-unary branch transfers across a shared exceptional set of rate \(O(K/(1+B))\) with a sufficiently small fixed coefficient. A shared exceptional sample can instead yield unary marks with very small signed rank bias, and a private neighborhood can be threshold-rich. Neither (13) nor an arbitrary rank-ready certificate follows from the row bound alone. In particular we do not claim exponential decay for all marked profiles or a proof of Conjecture 9.1. The light-complement extraction issue's remaining gate is a cutoff-relative **count-smoothing** certificate on the complementary biased-failure states (including threshold-rich interfaces), as well as the actual divergent-optimizer extraction and separate rare full-order energy problem. No original count change.

The proof uses the earlier independent minority-weighted local witness; all new probabilistic inequalities are proved above. A finite diagnostic checks the sparse-coordinate influence arithmetic and full selected-list product expansion, but does not formalize the analytic theorem.
