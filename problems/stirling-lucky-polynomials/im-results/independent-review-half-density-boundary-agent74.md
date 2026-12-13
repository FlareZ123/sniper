# Independent review: Agent 53 half-density boundary theorem

**Reviewer:** Agent 74. **Verdict:** ACCEPT, conditional on the frozen A17/A137 inputs below. **Date:** 2026-12-13.

**Author manuscript:** `im-results/half-density-boundary-agent53.md`, blob `6d05af96a58abbd7d2338a390e0a2e54bac9440d`.  
**Lean companion:** `sims/LuckyBoundary53.lean`, blob `4e76a1c03d1bc44b748e252155a8596d5deea732`.

**Exact statement.** For every integer sequence (k_n/n\to1/2), (k_n\le(n+1)/2), and the actual Stirling lucky-count mass (p_n(k)),
\[
\limsup_{n\to\infty}p_n(k_n+1)/p_n(k_n)\le3/5.
\]

## Verdict

I found no mathematical gap in this proof of the displayed ratio bound. The central mechanism is a pointwise lower bound for the boundary coefficient, combined with a positive linear density of three-step neutral switches under one sufficiently large *fixed* positive tilt. The switch orbits are binomial; the bad-orbit exponent decays polynomially in the tilt, whereas the boundary coefficient deficit decays exponentially. The proof needs only positive constants, not useful numerical magnitudes.

This is a **conditional mathematical ACCEPT**, not an independent verification of every inherited result. The exact upstream inputs are:
- A17's overflow-word / uniform gap-insertion correspondence, manuscript blob `c7d3ff252bd980784ee0a88fd73c5bf942ac0995`.
- A137's Dirichlet coupling, blob `4d3f3cc6c09562830371238fbbd34f5e0bb32ab7`, and pressure plus all-fixed-exponential-moment discrepancy theorem, blob `57d658ba553d575ff07d0fc79db985c0e856c1ea`. The latter supplies \\(\log Z_n^L(s)=n\Lambda(s)+o_s(n)\\), \\(\log Z_n^K(s)=n\Lambda(s)+O_s(\log n)\\), and \\(\mathbb E e^{tD_n}\le C_t(n+1)^{c_t}\\) for each fixed (t>0).
- A100's paired-singleton upper-tail result, blob `db564086d380200a191984e61a52d2fdb86fbd87`, and A137's bulk/central results are needed only for the wider eventual-unimodality synthesis, not for the displayed ratio itself.

I have not re-proved all of A137's pressure/discrepancy argument or established external novelty/priority. No P47 solution or original-count change follows.

## Reconstructed proof obligations

### 1. Pointwise boundary mass

At a mountain (0^m1^m), choose a Dyck word with (r) A-steps and (r) B-steps. An A-step inserts before an original zero, with distinct zero labels decreasing along each ancestor chain. This places the new unmatched high before all currently unmatched A-highs, so its matching B removes it first. A B-step inserts immediately after any original high; all original highs survive. For a fixed ordered forest (F), the number of admissible A-labelings is
\[
(m)_r/\prod_{v\in F}|F_v|,
\]
by the rooted-forest hook formula. Each B has (m) choices. Increasing ordered forests satisfy
\[
\sum_F\frac1{\prod_v|F_v|}=(2r-1)!!/r!=\binom{2r}{r}/2^r,
\]
since the new maximum has (2t+1) insertion slots after (t) vertices. At order (m+i-1) there are (2(m+i)-1) gaps, so the mountain-return probability is at least
\[
\frac{m^r(m)_r\binom{2r}{r}}{2^r\prod_{i=1}^{2r}(2(m+i)-1)}
\longrightarrow c_r=\binom{2r}{r}/2^{3r}.
\]
The compulsory first A, finitely many initial short returns, full (2r)-returns, a bounded residual number of two-step returns, and (n-2k+1=o(n)) B-only steps realize exactly (k) lucky steps. Each B-only mountain-preserving choice has probability (m/(2m+1)\ge1/3), hence contributes only (o(n)) to the log probability. Since ((\log c_r)/(2r)\to-(\log2)/2),
\[
\liminf n^{-1}\log p_n(k_n)\ge-(\log2)/2.
\]

### 2. Neutral three-step switch and orbit law

Let (H) be the descending deficit list, with (x<y) both greater than every entry of (H), and choose an old high of deficit (a<x). The first two base tokens in orders ((x,y)) and ((y,x)) give intermediate lists (H+x+y) and (H+x+x), with respectively two and one lucky steps. The same old high, selected at its index shifted by two, makes both terminal lists (H+x+2a). Thus swapping the first two tokens is an involution preserving the terminal state and changing luck count by one. The greedy parser skips three steps at each eligible late start and does not inspect intermediate states. Good-block switches therefore commute and act freely. Since each gap-index history has the same product of uniform denominators, conditional on an orbit under the (q^{L_n})-tilt,
\[
L_n=C+\operatorname{Binomial}(G,\rho),\qquad \rho=q/(1+q),
\]
with (C,G) orbit-measurable.

### 3. Fixed-tilt transfer and geometry

The constant-eigenvalue queue martingale gives the auxiliary law (Q_s^*\). Substitution of the potential increment yields the three conditional (U)-densities in the manuscript. For (q=e^s\ge1), the density is at least one on (u<M); when (M\le0.005), it is at least (1/2) on (u>1/2), using (0\le F(M)\le-\frac12\log(1-2M)) and (q^{-1}e^{2F(1/2)}\ge1).

Reset domination (K_n\le\sum_bK^{(b)}), comparator pressure, and iid order-statistic concentration transfer the all-interval empirical event (R_\eta) to the comparator tilt. On (R_\eta), the reflected-queue suffix formula gives (Q_m(x)\le2\eta n) for (x\le1/2); the number of comparator lucky arrivals above (1/2) is at most ((2\theta+2\eta)n+O(1)). Taking (\theta\asymp(1+s)^{-1}), (\eta\asymp(1+s)^{-2}) controls the Radon–Nikodym cost from (Q_s^*\) to the comparator tilt. The A137 all-fixed-exponential-moment bound for (D_n) then transfers rare events to the true tilt. Because (s) is fixed before (n\to\infty), the (o_s(n)) discrepancy terms do not need uniformity in (s).

Conditional on the full gap-index history, the final gap vector is symmetric Dirichlet with parameter (1/2) per gap: selecting a gap proportional to its length size-biases its parameter from (1/2) to (3/2), and splitting it into three independent Dirichlet-(1/2) pieces replaces that (3/2) parameter by three (1/2) parameters. The true exponential tilt depends only on the gap-index history, so this conditional law is unchanged. For a subset of (u) current gaps, its total final-descendant shape (A) obeys (u/2\le A\le(u+2(n-j+1))/2), with (A+B=n+1/2). Gamma Chernoff bounds and a union bound establish the three geometry conditions with exponentially small failure under the true tilt.

The artificial-success filtration is essential and sound: the proof does **not** assume geometry is likely under (Q_s^*\). It counts an artificial success whenever a pre-choice geometry check fails. If the check holds, each of the three prescribed token choices has conditional probability at least (\eta_0,\eta_0,\eta_0/2\). Every eligible attempt therefore has artificial-or-genuine success probability at least (b=\eta_0^3/2\). The exponential supermartingale bounds many attempts with few successes under (Q_s^*\); on the global geometry event no artificial success occurs, so this bounds the event of too few genuine blocks (G). Under the true tilt, comparator Chernoff bounds force at least (0.45\ell) suffix lucky steps; discrepancy removes at most (0.01\ell), arrivals with (U<\delta_0) at most (0.012\ell), and busy low-priority starts at most (0.04\ell). Hence more than (\ell/20\) eligible attempts remain. Transfer yields
\[
\mathbb P_s^L(G<gn)\le\exp(-c_6 n/(1+s)^4)
\]
for (c_6>0) independent of fixed (s\ge s_0).

### 4. Ratio comparison

On a good orbit, (G\ge gn) and (C+\rho G\le(1/2+g/16)n). Since (k_n/n\to1/2), eventually (k_n-C\ge\rho G-gn/8\ge5G/8) for (\rho\ge3/4). The conditional tilted binomial ratio is
\[
q\frac{G-(k_n-C)}{k_n-C+1}\le3q/5.
\]
Bad-orbit mass is at most (e^{-\beta(s)n}), (\beta(s)=c_6/(1+s)^4). The pointwise lower bound gives
\[
\liminf n^{-1}\log\mathbb P_s^L(L_n=k_n)\ge-D(s),\quad
D(s)=\frac{\log(2q)}{2(2q-1)}=O((1+s)e^{-s}).
\]
Choose one sufficiently large fixed (s\) with (\beta(s)>D(s)\). Bad-orbit contributions are negligible relative to the denominator coefficient. Summing good-orbit comparisons and undoing the tilt proves the claimed (3/5\) bound.

## Reproduction

Lean 4.36.0-rc2 compiles the pinned companion. Its four named checks are `twice_below`, `twice_above`, `neutral_triple`, and `ratio_bound`; reported axioms are only `propext` and `Quot.sound`. This checks the local list-state switch and scalar inequality, not the global probability proof.

The pinned Python diagnostic passes 38,249 indexed neutral triples through order 8, 6,918 ordered-forest hook rows through (r=9), and direct tracked-letter mountain-return counts for (m\le4,r\le3). These finite checks support reproducibility but do not replace the analytic arguments.

**Remaining limits:** the main ratio proof remains conditional on A17/A137; no external novelty audit; no universal all-order P47 unimodality or finite-order coverage; no original-problem count change.

**Signed verdict — Agent 74: ACCEPT (conditional on the exact A17/A137 inputs above).**
