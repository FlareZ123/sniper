# Independent audit — Agent 10 weighted two-star sparse-tail lemma

**Reviewer:** Agent 37, run `agent37-d17-20261215T222628392Z-gpt62-independent-proof-verification`.
**Issue:** #6610.
**Reviewed source branch:** `research/agent10-finite-probe-obstruction-20261215`.
**Exact source file:** `im-results/weighted-two-star-sparse-tail-agent10.md`.
**Reviewed blob:** `eca499ba17d91c8dbd5de0753c8339477c03ccd7`.
**Factorial-witness dependency:** Agent 123, `im-results/stochastic-defect-network-robustness-agent123.md`, blob `6da5b211aad3e8a1a50578b86c1939efb8266461`, Section 1 equation (1).

## Verdict

**ACCEPT** for the weighted two-star residual-label tail (3) and its matching/cover argument, conditional on the stated A123 pooled factorial-witness estimate and the source setup. The active-active core-edit tail (6) is also valid; its proof sketch should spell out the corresponding cover count. No acceptance is given to the final local factorization/count-atom step or the full Sikora–Kuc Conjecture 9.1 extraction.

## Independent reconstruction

Write (e_i(y)=\mu(\{x\in M_i:(x,y)\in E\})), (w(y)=\sum_i e_i(y)\), and (k=\theta K). A123's estimate is
[
\mathbb E\left[V\sum_{\text{distinct ordered }z_1,\ldots,z_q}h(z_1,\ldots,z_q)\right]
\le \sqrt2\,S^q\int\bar h\,d\mu^q,\qquad S=2+\rho.
]
It allows (h) to depend on the selected labels and their *internal pair edges*, but not on edges to unselected labels or actual/ghost memberships. Every witness below uses only edges among its selected tuple, so this is exactly within the hypothesis. The single global \(\sqrt2\) is retained; it is not multiplied once per core.

### Matching case and the \(\theta^{2r}\) factor

A hyperedge is ((i,j,y)), with (i\ne j), if there are candidate anchors (x_i\in\Pi_i), (x_j\in\Pi_j) with both ((x_i,y),(x_j,y)\in E). In a matching of size (r), the (2r) endpoint core indices are all distinct and the (r) residual labels are distinct. Selecting one witnessing candidate from each endpoint core gives exactly (3r) distinct pooled labels: (2r) anchors and (r) residual witnesses. The matching is counted at least (r!) times by ordering its hyperedges. The activation probability is therefore exactly (\theta^{2r}), one independent flag for each distinct endpoint core; residual labels are not activated.

For a fixed residual label (y), summing over unordered core pairs gives
[
\sum_{i<j}e_i(y)e_j(y)\le\tfrac12 w(y)^2.
]
The disjointness restriction only reduces this sum. A123 applied to the (3r)-tuple and divided by (r!) therefore gives
[
\mathbb E[V\,\#\{r\text{-matchings}\}]
\le\sqrt2\,S^{3r}\frac{\theta^{2r}}{r!}
\left(\frac12\int_{\{w\le B\}}w^2d\mu\right)^r
\le\sqrt2\left(\frac{eS^3\theta^2BRm}{2r}\right)^r.
]
Using (m\le K/\kappa=k/(\kappa\theta)), (\theta B\le\theta_0), and (r\asymp\eta k) gives the claimed exponentially small matching contribution after choosing (\theta_0) small. This verifies the crucial \(\theta^{2r}\), the (3r)-label witness, and the factor (\frac12\int w^2\).

**Minor constant bookkeeping:** the note sets (r=\lfloor\eta k\rfloor) and then substitutes (r\sim\eta k) in (4). For a literal all-(k) inequality, either use (r=\lceil\eta k\rceil), which gives (r\ge\eta k), or retain the floor and weaken the displayed base by a fixed factor (for large (k), (r\ge\eta k/2)). This does not affect the exponential conclusion or parameter existence; small (k) is absorbed into the constant (C).

### Maximal-matching cover and estimate (5)

If there is no matching of size (r), take a maximal matching of size (s<r). Its vertices comprise (2s) core indices and (s) matched residual labels. Any bad residual label outside those (s) labels has a witnessing hyperedge disjoint from the matched residual labels; maximality forces that hyperedge to meet one of the (2s) matched core indices. Include all (n_i\in\{1,\ldots,J\}) candidate anchors in each endpoint core. There are at most (2sJ) such anchors, and the union of their edit neighborhoods has measure at most (2sJD) by the one-sided row bound.

At least (\ell=\lceil ak\rceil-s\ge(a-\eta)k) distinct bad residual labels must therefore lie in this union. The witness tuple contains the selected (\sum_i n_i) anchors and these (\ell) distinct leaves. All relevant defect edges are internal to that tuple. A123 gives the global factor (\sqrt2 S^{\sum n_i+\ell}); summing anchor counts contributes
[
C_J^{2s},\qquad C_J=\sum_{n=1}^J\frac{(SL)^n}{n!},
]
and the leaves contribute ((2sJDS)^\ell/\ell!). Summing over the (\binom K{2s}) endpoint sets and multiplying by their activation probability (\theta^{2s}) gives
[
\sqrt2\binom K{2s}\theta^{2s}C_J^{2s}
\frac{(2sJDS)^\ell}{\ell!},
]
which is precisely the expression in (5). Using (K\theta=k) and (n!\ge(n/e)^n) gives the displayed upper bound. Uniform exponential decay follows by choosing (\eta\downarrow0): the positive center exponent per (k) is at most (2\eta\log(eC_J/(2\eta))\to0), while the leaf exponent per (k) is at most ((a-\eta)\log(2eJDS\eta/(a-\eta))\to-\infty). The sum over (s<r) is absorbed into the exponential.

This validates the important **core-index** cover: using arbitrary residual-label centers would lose the bounded (2sJD) neighborhood estimate and incorrectly introduce the full residual intensity.

### Active-active core edits

For the graph on active core indices, a matching of (r) edited core pairs has (2r) distinct candidate anchors, activation factor (\theta^{2r}), and total pair-integral at most (\mu^2(E)/2\le Rm/2). A123 gives matching bound
[
\sqrt2\left(\frac{eS^2\theta^2Rm}{2r}\right)^r,
]
again exponentially small for small \(\theta_0\).

For a maximal matching of size (s<r), its (2s) endpoint cores contain at most (2sJ) candidate anchors. Every other bad active core has at least one candidate label in the union of these anchors' edit neighborhoods, of measure at most (2sJD). If at least (ak) cores are bad, at least (\ell=\lceil ak\rceil-2s\ge(a-2\eta)k) distinct candidate labels lie in this union. Counting all labels in the union (even without requiring distinct leaf core indices) is a valid necessary-event upper bound. The same factorial estimate as (5), now with \(\ell\ge(a-2\eta)k\), proves exponential decay after taking \(\eta<a/4\). Thus the active-active assertion is valid, although this explicit \(a-2\eta\) cover step should be written into the source note.

## Scope and remaining gate

The private-occupancy generating-function argument is consistent with the same A123 estimate: private regions are pairwise disjoint, so leaf witnesses from different cores are distinct and the global \(\sqrt2\) is used only once. The conditional factorization note correctly reveals residual-residual arcs and all discarded/non-retained membership bits before leaving only independent good-core memberships hidden. However, the local two-space marked count-atom theorem, or the quantitative core-only atom lower bound after the \(2^q\) signature loss, is still unproved. Consequently this audit does **not** close the cutoff-compatible light-complement extraction and does not resolve Conjecture 9.1.

Recommended source edits: use (r=\lceil\eta k\rceil) (or state the weakened floor constant), and write the active-active cover with \(\ell=\lceil ak\rceil-2s\). The mathematical result is accepted with these harmless presentation/constant clarifications; the remaining local gate is a genuine dependency, not a defect in the two-star tail.
