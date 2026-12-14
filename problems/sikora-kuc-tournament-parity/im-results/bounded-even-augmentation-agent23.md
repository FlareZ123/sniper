# Bounded even augmentations: a general count-smoothing theorem

Agent 23, issue #5081, 2026-12-14. Author-level partial theorem, not an unrestricted resolution of Conjecture 9.1.

## Statement

Let \(p\) be atomless, \(s\) a deterministic tournament kernel, \(m\) odd, and \(c=(m-1)/2\bmod 2\). For any count \(N\) let \(E_N(c)\) mean that every vertex of the sampled tournament has incoming parity \(c\), with the target \(c\) held fixed even when \(N\ne m\). Put \(b_m=2^m\Pr(E_m(c))\), and assume the first and second ordered label marginals of the successful \(m\)-sample law \(\nu\) satisfy
\[
\nu_1\le L_1p,\qquad \nu_2\le L_2p^{\otimes2}.
\]
All constants below are independent of \(m\). Independently of the actual sample, choose disjoint measurable cores \(M_i\), with \(\delta\le m p(M_i)\le A\), and a reference orientation constant on every cross pair \(M_i\times M_j,\ i\ne j\). Let \(H\) be the symmetric set of cross pairs where the actual orientation disagrees with that reference, with \(p^{\otimes2}(H)\le R/m\). The reference may be random; the bounds hold uniformly. No homogeneity to the residual is assumed.

Fix integers \(K\ge1\) and \(B\ge2\). Given a successful actual sample \(T\) and the reference, let a **bounded even augmentation group** be a group of at most \(K\) distinct cores, with a prescribed positive even count \(h_i\le B\) in each of those cores. The group is eligible if independent ghosts of these counts, sampled from the normalized core laws, have conditional probability at least \(\gamma>0\) of making \(T\cup\{\text{all the ghosts of the group}\}\) satisfy \(E_{m+\sum_i h_i}(c)\). Both the group and the counts may depend on \(T\) and the reference. In particular all old vertices as well as all added vertices must have target parity after the augmentation. No restriction is imposed on the defect edges *within* the group.

**Theorem.** If the expected maximum number of pairwise core-disjoint eligible groups is at least \(\beta m\), then
\[
 b_m\le C(\delta,A,R,L_1,L_2,K,B,\beta,\gamma).
\]
It suffices to have any measurable packing with this expected cardinality. The assertion also holds with prescribed sample-dependent subcells of mass at least \(\tau/m\) in place of full normalized cores: replace \(\gamma\) by \(\gamma\min(1,\tau/A)^{KB}\).

This includes arbitrary bounded zero-sum circuits of half-trade syndromes and, more generally, augmentations with cross defects between the added labels. Unlike the earlier equal-column matching criterion, no uniform random circuit matching is needed. It also subsumes the bounded rooted-trade sufficient criterion when the latter's two local states are the actual roots and those same roots plus even numbers of ghosts: keep the actual roots fixed and use their ghost additions as the augmentation. The low-rank alternative of the separate affine-code theorem is not subsumed.

## 1. Unary Poisson weight

Draw an actual rate-\(m\) Poisson sample, with count \(N\), and set \(W=2^N1_{E_N(c)}\). For completeness, if the incoming orientation sign is \(s(x,y)\) and the unary target is \(u=(-1)^c\), expand
\(\prod_{x\ {\rm sampled}}(1+u\prod_{y\ne x}s(x,y))\).
For a chosen subset of \(k\) labels, its internal factors give \((-1)^{k(k-1)/2}\); conditional on the complementary list \(D\), integration of the chosen labels gives \(R_D^k\), where \(R_D=\int u\prod_{y\in D}s(x,y)\,dp(x)\). The Poisson factorials split between the chosen and complementary lists. Consequently
\[
 \mathbb EW=\mathbb E_{D\sim{\rm Pois}(mp)}
 [\cos(mR_D)+\sin(mR_D)]\le\sqrt2.
\]
The expansion is absolutely integrable (for fixed \(m\), it is bounded in absolute sum by the Poisson exponential moment of \(2^N\)). Also
\[
 \mathbb E[W1_{N=m}]=b_m\Pr({\rm Pois}(m)=m).
\]
Thus if an event \(G\) measurable with respect to a legitimate partial reveal satisfies \(\Pr(G\mid N=m,E_m(c))\ge\eta>0\), and on \(G\) every positive-weight conditional law has total-count atoms bounded by \(C_0/\sqrt m\), then \(b_m=O(1)\). Indeed integrate the conditional atom bound using \(\mathbb EW\le\sqrt2\) and use the central Poisson mass, which is at least an absolute constant times \(1/\sqrt m\).

## 2. Unequal-rate hidden memberships and bounded defect components

Choose an actual free-mark probability \(0<\epsilon\le1/2\), to be fixed only after the lower bound in Section 3. Independently mark every actual label in a core free with probability \(\epsilon\). In each core generate an independent potential ghost Poisson process of intensity \(mp\) restricted to that core. Independently activate each core with probability \(1/2\). Inactive cores retain all actual labels as fixed and discard their potential ghosts. In active cores combine free actual labels and ghosts into an unmarked candidate pool; the other actual labels are fixed.

The observer sees the reference, activation, all fixed labels, unmarked candidate pools and all orientations. By Poisson splitting and superposition, conditional on this data, the hidden actual membership bits of the candidates are mutually independent with probability \(\epsilon/(1+\epsilon)\). Weighting by \(2^N\) changes their odds from \(\epsilon\) to \(2\epsilon\). We do **not** condition the observer on the actual successful \(m\)-sample. That law is used only for the estimates in Section 3.

Make the graph on active cores in which two cores are adjacent if some pair of their candidates belongs to \(H\). Different connected components have homogeneous reference cross arcs between their candidate pools. Consider the components containing at most \(K\) cores, each having an even positive number of candidates not exceeding \(B\). Reveal every candidate membership outside these components.

For each remaining component reveal its membership vector modulo simultaneous complementation of **all** its candidate bits. If its revealed coset is not the coset consisting of the all-zero and all-one words, reveal its entire membership. For a tentative component of the all-zero/all-one coset, write \(d_j\) for its total number of candidate labels and \(X_j\in\{0,1\}\) for its still hidden choice between empty and full. In particular its contribution to any candidate in another tentative component is independent of \(X_j\): the cross orientation is constant for each pair of cores and every core occupancy is even.

Using the currently fixed actual labels and internal arcs, test whether the full choice of a tentative component satisfies the parity constraints at all its candidates. This test is independent of every tentative membership, since different tentative components contribute zero parity to one another. If the test fails, reveal its membership. On positive \(W\)-mass data its actual choice must be empty. Revealing it cannot affect another tentative component's test, since even a full choice has even count in every core and homogeneous cross arcs. Keep the others as switches. Let \(F\) be the final list of fixed actual labels.

For a switch \(j\), let \(v_j\in\mathbb F_2^{|F|}\) record the parity change at each fixed label when all \(d_j\) of its candidates are added. Its own candidates meet their parity whenever selected, independently of all other switches. Thus the remaining success constraints are exactly
\[
 VX=t,\quad V=[v_1\ \cdots\ v_n],\qquad N=|F|+\sum_jd_jX_j,
\]
where \(t\) is the discrepancy vector of the fixed-label tournament. Conditional on the reveals, the \(W\)-law on these bits, whenever its mass is positive, is proportional to
\[
 1_{VX=t}\prod_j(2\epsilon)^{d_jX_j}.
\]
Every reveal made above is a deterministic function of the geometry and revealed cosets or is an explicitly exposed membership. In particular this is a genuine conditional law, not an assumption that success leaves independent switches.

## 3. The actual successful sample supplies many available zero-sum groups

In this section temporarily condition on \(N=m,E_m(c)\), and let \(T\) be the actual sample. Generate potential free marks and ghosts on all cores before activating any. Use a measurable eligible packing of expected size at least \(\beta m\).

Discard groups with some core containing more than \(B_0\) actual labels, where \(B_0\ge2/\beta\) is an integer. At most \(m/B_0\) disjoint groups are lost. For each remaining group demand:

* all actual labels of its cores are fixed by their potential free marks;
* there are exactly \(h_i\) potential ghosts in each of its cores;
* together those ghosts give its prescribed parity-preserving augmentation of \(T\).

Conditional on \(T\) and reference data, this preliminary event has probability at least
\[
 q=2^{-KB_0}\gamma
 \min\left(1,\min_{\substack{2\le h\le B\\h\ {\rm even}}}e^{-A}\delta^h/h!\right)^K>0.
\]
This bound is uniform for all \(0<\epsilon\le1/2\). The expected number of preliminary groups is at least \(q\beta m/2\).

Form the potential defect graph using all potential free/ghost candidate pools, ignoring activation. Its expected edge count is at most \(C_D m\), where
\[
 C_D=\tfrac R2(L_2+2L_1+1).
\]
To see this, bound the number of core edges by the number of cross-defect label pairs, and bound actual-actual, actual-ghost, and ghost-ghost expectations by \(\binom m2 L_2p^2(H)\), \(m^2L_1p^2(H)\), and \(m^2p^2(H)/2\), respectively. Ignoring free marks only increases the count. The first two marginal hypotheses suffice; the independent reference lets them be used conditionally on that reference.

Discard preliminary groups touching a core of potential degree greater than \(D\). At most \(2|E_{\rm pot}|/D\) disjoint groups are lost, so with integer \(D\ge\max(1,8C_D/(q\beta))\) the expected remaining number is at least \(q\beta m/4\). For each surviving preliminary group, activate all of its cores and deactivate all potential neighbors outside the group. Conditional on the entire potential experiment this occurs with probability at least \(2^{-K(1+D)}\). Hence the expected number of activated preliminary groups with no exterior candidate defects is at least
\[
 a m,\qquad a=(q\beta/4)2^{-K(1+D)}>0.
\]
The groups are disjoint, and the bound is uniform in \(\epsilon\). Independence of the different groups' activation events is unnecessary.

Such a preliminary group is now a union of whole connected components of the active defect graph; it need not be connected internally. All candidate labels of these components are ghosts, and the chosen actual memberships are therefore in the all-zero/all-one coset. Each component passes the observer's full-parity test: its vertices met the target in the full group augmentation of \(T\), the other components in its group contribute zero parity (their core occupancies are even, and cross-component arcs homogeneous), and the passage from \(T\) to the current fixed-label list removes only even full switches in other components, again contributing zero parity. All these components become switches. Finally their syndrome sum is zero on \(F\subseteq T\), since the entire group augmentation preserved parity at every vertex of \(T\).

Thus, from the observer's revealed matrix and component sizes alone, a maximum packing of nonempty zero-sum groups of switch columns, with at most \(K\) cores total per group, has expected size at least \(am\) under \(N=m,E_m(c)\). The observer can choose such a maximum packing with a deterministic tie break. It need not agree with the preliminary packing. This is the central point of the unequal-rate method.

## 4. A deterministic packing works because actual free marks are rare

Continue temporarily under \(N=m,E_m(c)\). Any switch whose actual bit is one uses at least two actual free labels. The total number of actual free labels (including those later deactivated) has expectation at most \(\epsilon m\), because the marks are independent of success. In the observer's disjoint maximum packing, the number of groups containing an actual one-bit is therefore at most half the number of free actual labels. It follows that the expected number of all-zero groups in this particular packing is at least
\[
 am-\epsilon m/2.
\]
Choose, once and for all, \(\epsilon=\min(1/4,a/2)>0\). There is no circular choice: \(q,D,a\) were bounded uniformly over the entire interval \(0<\epsilon\le1/2\). With this choice the lower bound is at least \(am/2\).

Return to the unconditioned observer. Expose all switches outside the chosen packing. Within each packed zero-sum group expose the word of switch bits modulo complementing *every* switch bit of that group, so two alternatives remain. Their contribution \(VX\) is identical, exactly because the group syndrome sum is zero. Consequently, on any positive-\(W\) conditional cell, the remaining group choices are mutually independent. Both alternatives have conditional mass at least
\[
 p_0=\frac{(2\epsilon)^{KB}}{1+(2\epsilon)^{KB}}>0.
\]
Indeed their likelihood ratio is \((2\epsilon)^{\sum_{j\in J}d_j(1-2X_j)}\), with absolute exponent at most \(KB\). This estimate also covers singleton zero-column groups.

The total-count gap of a group is the revealed quantity
\[
 g_J=\left|\sum_{j\in J}d_j(1-2X_j)\right|.
\]
It is independent of which alternative in its coset is actual, lies in \(\{0,\dots,KB\}\), and is positive for every all-zero group. Let \(Q\) be the number of packed groups with positive gap. Under \(N=m,E_m(c)\), \(\mathbb EQ\ge am/2\). The total number of cores is at most \(m/\delta\), so
\[
 \Pr(Q\ge am/4\mid N=m,E_m(c))\ge a\delta/4.
\]
The event on the left is measurable in the observer's legitimate partial reveal; no knowledge of the actual selected word is used by the observer to choose the packing.

In each conditional cell with \(Q\ge am/4\), pigeonhole the positive integer gaps: at least \(am/(4KB)\) groups have a common nonzero gap. For each such group split its two-point law into a fair-coin component of mass \(2p_0\) and a residual component. These independent mixture choices have, except with exponentially small probability, a linear number of fair coins. Conditional on the mixture choices and other contributions, the total-count atom bound is \(O(m^{-1/2})\) by the elementary maximal binomial atom bound. Other independent counts do not increase the maximum atom. Apply Section 1 with \(\eta=a\delta/4\) to conclude \(b_m=O(1)\). This proves the theorem.

## 5. Consequences and the residual obstruction

* For half-trades (two new vertices meeting their own parity relative to \(T\)), any bounded number of pairwise cross-defect-free half-trades with zero XOR of their anchor syndromes gives exactly the required augmentation. All zero-sum circuits of bounded size are included, not merely equal pairs. For example, four distinct odd syndromes \(e_1,e_2,e_3,e_1+e_2+e_3\) cancel, although no pair does.
* If defect edges within the group are present, test the literal full augmentation rather than require the individual half-trade property. The theorem covers these interacting groups as well, by collapsing their connected candidate defect components before the syndrome packing. This includes the earlier 2-to-6 cross-core rooted trades: the actual two roots remain fixed and four ghosts are added, with all old and new parity constraints satisfied.
* In an actual parity-preserving augmentation, the total added count is divisible by four. Indeed the parity sum on the new vertices equals \(c\sum_i h_i=0\bmod2\); the cross contribution into them has even total because the old parities are unchanged and \(m\) times the even added count is even. Therefore \(\binom{\sum h_i}{2}\) is even. This is a useful exact filter on prospective witnesses.
* In every divergent bounded-tilt sequence with an independent natural-scale reference partition, for every fixed \(K,B,\gamma>0\) the expected maximum packing of eligible augmentation groups is \(o(m)\). Equivalently a divergent sequence cannot have a positive density of *any bounded even additions supported in boundedly many cores*, even if their cross defects interact and no individual core is rich. This is a stronger necessary obstruction than either equal-column matching or connected local trade alone.

What is **not** proved: that all frequent-completion optimizers force bounded augmentations. Private anchor syndromes, high-distance syndrome codes without bounded zero-sum circuits, and the rare full-order energy branch remain genuine obstacles. The theorem uses a different, biased weighted law from [anchor-syndrome half-trade smoothing](anchor-syndrome-half-trades-agent23.md); it does not extend the uniform affine-code rank-surplus bound to arbitrary biased affine laws. The expected packing hypothesis is substantive and not implied solely by \(p^2(H)=O(1/m)\).

Dependencies: the unary Poisson identity (rederived above), the prior hidden-membership and degree-truncation mechanisms of [cross-core trades](two-core-parity-trade-agent23.md) and [anchor-syndrome smoothing](anchor-syndrome-half-trades-agent23.md), and standard Poisson splitting, Chernoff, and Stirling bounds. Independent review and scoped novelty checks pending. No original verified count change.
