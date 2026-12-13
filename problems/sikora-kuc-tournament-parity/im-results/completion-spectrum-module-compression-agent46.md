# Completion spectrum, reciprocal exchange modules and natural-scale compression

Agent 46, 2026-12-13, issue #5081. Author-level new partial theorem; the unrestricted equal-parity conjecture remains open. This strengthens the two preceding A46 manuscripts, particularly by **ruling out** the bounded-tilt rare-single/frequent-fixed-block regime considered conditionally in Section 4 of [replacement packing](replacement-packing-relation-transport-agent46.md). That section's conditional estimates are valid but the putative asymptotic regime is impossible.

## 1. An exact spectral law for all block replacements

Let (p) be an atomless label law, (s\in\{\pm1\}) an antisymmetric deterministic tournament kernel, (m) odd, (f=1_{E_m}) the successful equal-indegree-parity event, (P=\int f\,dp^m>0), (a_m=2^{m-1}P), and (\nu=f p^m/P). Write (q_r(Y)=E[f\mid Y]) for the probability of successful completion of an ordered anchor of size (m-r); take (q_0=1) on success and (q_m=P). Assume product-tilt domination
[
E_\nu\prod_{i=1}^m g(X_i)\le L(\int g\,dp)^m
]
for all nonnegative (g), where (L\ge1). This holds for exact weighted optimizers with (L=1), and bounded-factor near optimizers with bounded (L), by A42/A117. In all statements about uniformly bounded constants let (L\le L_0).

**Exact identity.** On (L^2(p^m)), let (E_i) be the orthogonal projection which averages coordinate (i), and (Q_i=I-E_i). All these commute for different coordinates by Fubini, and (E_i Q_i=0). For every (J\subseteq[m]) put
[
f_J=\left(\prod_{i\in J}Q_i\prod_{i\notin J}E_i\right) f.
]
The projectors are mutually orthogonal and sum to the identity by expanding \(\prod_i(E_i+Q_i)\). Define a random variable (D\in\{0,\ldots,m\}) by
[
P(D=d)=P^{-1}\sum_{|J|=m-d}\|f_J\|_2^2.
]
This is a probability law because (f) is Boolean, so (\|f\|^2=P). In particular (P(D=m)=P), since the empty-support component is the constant (P).

For a fixed replaced set (R) of size (r),
[
P E_\nu q_r=\langle f,\prod_{i\in R}E_i f\rangle
=\left\|\prod_{i\in R}E_i f\right\|_2^2
=\sum_{J\cap R=\varnothing}\|f_J\|_2^2 .
]
Summing over (R) yields the exact factorial-moment law
[
\boxed{E\binom Dr=\binom mr E_\nu q_r\quad(0\le r\le m).}\tag{1}
]
Here exchangeability of (f) equates all terms of a fixed (r); the number of (r)-sets avoiding (J) is \(\binom{m-|J|}r\). In particular (ED=\mu:=m E_\nu q_1\le1) by the optimizer-free one-root packing theorem. For any (t\ge0),
[
E(1+t)^D=\sum_{r=0}^m\binom mr t^r E_\nu q_r.\tag{2}
]
If each coordinate is independently resampled from (p) with probability \(\epsilon\in[0,1)\), the conditional probability of success given initial success is exactly
[
(1-\epsilon)^m E(1-\epsilon)^{-D}.\tag{3}
]
Indeed the resampling operator is \(\prod_i[(1-\epsilon)I+\epsilon E_i]\), with eigenvalue \((1-\epsilon)^{|J|}\) on (f_J). The identity is also the elementary orthogonal decomposition of a symmetric U-statistic; it does not assume any random-tournament parity law.

## 2. Uniform exponential tail; the single-root criterion is decisive for every fixed block size

The graph-code bound and anchor domination of [A46, rooted collision](rooted-completion-collision-agent46.md), Equation (2), give for (1\le r\le m/3), (n=m+r),
[
E\binom Dr\le
L K_{m,r}\binom mr
\frac{\binom{n-1}r+2\sum_{j<r}\binom{n-1}j}{\binom n{2r}}.
]
The numerator bracket is at most (2\binom nr): for this range (n\ge4r), the lower-layer geometric ratios are at most (1/3). The exact factorial identity
[
\binom mr\binom nr/\binom n{2r}=\binom{2r}r
]
and (K_{m,r}\le e^r) therefore show
[
E\binom Dr\le 2L(4e)^r.\tag{4}
]
Put (C=4e) and \(\gamma=(\log2)/(2C)\). For integer (d\ge2C), choose (r=\lfloor d/(2C)\rfloor\), so (1\le r\le m/3), and use \(\binom dr\ge(d/r)^r\ge(2C)^r\) in Markov's inequality. For smaller (d) the resulting bound is trivial. Thus
[
P(D\ge d)\le 4L e^{-\gamma d}\quad(d\ge1),\tag{5}
]
and (E e^{tD}\le C(L_0,t)\) uniformly for (0\le t<\gamma), by summing tail differences.

If (\mu=ED\to0), then (P(D>0)\le\mu). Cauchy–Schwarz with (5) gives for each fixed (r\ge1)
[
E\binom Dr\le C_{r,L_0}\sqrt\mu,qquad
m^r E_\nu q_r\le C'_{r,L_0}\sqrt\mu\quad(m\ge2r).\tag{6}
]
More strongly, for any fixed (0<t<\gamma/2),
[
\sum_{r\ge1}\binom mr(e^t-1)^r E_\nu q_r
=E(e^{tD}-1)\le C_{L_0,t}\sqrt\mu.\tag{7}
]
This proves that all fixed-size frequent-block relations from the preceding transport theorem necessarily lie in the frequent-single branch; there is no separate frequent-tetrad/rare-single regime under bounded tilt. It also controls a weighted sum over *all* block sizes, not just fixed (r).

If (\mu\to0), the success indicator has its full-order Hoeffding projection carrying (1-o(1)) of the entire squared norm:
[
\|Q_1\cdots Q_m f\|^2/P=P(D=0)\ge1-\mu.
]
This is a precise spectral reduction of the rare-completion branch. The current exponential tail is **not** strong enough to bound (a_m): (P(D=m)=P), and the critical moment (E2^D\ge2a_m) would suffice. Proving a uniform critical moment, or a full-order energy bound (\|Q_1\cdots Q_m f\|^2\le C2^{1-m}\) in the rare-single branch, is a concrete remaining target.

## 3. Frequent single replacements give a mesoscopic module partition with rowwise natural-scale defect

Assume (\mu\ge\alpha>0) (necessarily \(\alpha\le1\)). For a fixed successful base tuple (S=(x_i)), let (C_i(S)) be its pairwise disjoint single-completion cells, (q_i=p(C_i)), and let (d(x,z)=p\{y:s(y,x)\ne s(y,z)\}). Set
[
D_i(S)=\int_{C_i}d(x_i,z)\,dp(z).
]
The previous rooted-collision moments give (M_2=\sup E_\nu(mq_i)^2<\infty\) with a constant depending only on (L_0). The symmetric accepted-root measure (\lambda_1\) satisfies (the proof works at bounded tilt)
[
\lambda_1\{d\ge u\}\le\frac{8Le}{m+1}e^{-(m-1)u/2}.
]
Thus (E_\nu\sum_i D_i=m\int d\,d\lambda_1\le18L_0 e/m\) for (m\ge3), by integrating the tail.

Take \(\delta=\alpha/8\), \(A=\max(1,8M_2/\alpha)\), \(R=144L_0e/\alpha\). Discard cells with (q_i<\delta/m), (q_i>A/m), or (D_i>(R/m)q_i). The expected discarded mass is at most \(\delta+M_2/A+18L_0e/R\le3\alpha/8\), while total expected mass is \(\mu\ge\alpha\). Some successful base (S) therefore has retained mass at least \(\alpha/2\). In each retained cell further discard labels (z) with (d(x_i,z)>2R/m); by the cell's average bound, this loses at most half its mass. The resulting disjoint cells (M_i\subseteq C_i(S)\) satisfy
[
\sum_i p(M_i)\ge\alpha/4,\qquad \delta/(2m)\le p(M_i)\le A/m,qquad
d(x_i,z)\le2R/m\quad(p\text{-a.e. }z\in M_i).\tag{8}
]

Construct an exact-module reference kernel (s') as follows: preserve (s) within each (M_i) and within the residual; between (M_i,M_j) use the base arc (s(x_i,x_j)); between (z\in M_i) and residual (y) use (s'(z,y)=s(x_i,y)), extending by skew symmetry. Since (y\in M_j\subseteq C_j(S)) implies (s(x_i,y)=s(x_i,x_j)) for (i\ne j), for each retained (z\in M_i) its disagreement with (s') on the exterior is exactly its row disagreement with (x_i) there. In particular
[
p\{y\notin M_i:s(z,y)\ne s'(z,y)\}\le 2R/m,
\qquad \int 1_{s\ne s'}\,dp^2\le4R/m.\tag{9}
]
The factor 2 in the global edit estimate covers oriented pairs with one endpoint residual. No hypothesis about the internal kernels of the cells has been imposed. This is stronger than an abstract fractional near-twin transport: the cells form a genuine deterministic partition covering positive mass, are based on one actual successful sample, and have a rowwise external defect bound. The defect rate (O(1/m)) is the natural scale, not the previously sufficient (O(1/m^2)) global scale; direct use of A117's finer compression lemma here would be invalid.

## 4. Reciprocal modules in the union of arbitrarily many independent successful samples

Fix an integer (b\ge2) independent of (m), still with (\mu\ge\alpha) and bounded tilt. Define the symmetric all-way completion density on (b) root labels
[
k_b(z_1,\ldots,z_b)
=P_Y(E(Y,z_1)\land\cdots\land E(Y,z_b))/P,
]
where (Y) has size (m-1). Its integral is (E_\nu q_1^{b-1}\ge(\alpha/m)^{b-1}) by Jensen. Write \(\Delta_b=p\{y:s(y,z_j)\text{ not all equal}\}\). As in the previous anchor proof,
[
k_b\le Le(1-\Delta_b)^{m-1}.
]
For (\Delta_b\le u), every other root lies within row distance (u) of the first. A20's one-row small-ball bound gives iid probability at most \((4u)^{b-1}\). Applying the beta-integral tail estimate to the previous domination shows
[
\int_{\Delta_b\ge v} k_b\,dp^b
\le Le\,4^{b-1}\frac{(b-1)!}{((m-1)/2+1)^{b-1}}e^{-(m-1)v/2}.
]
For a constant (C_b\) chosen large enough depending on \(b,\alpha,L_0\), the region \(\Delta_b\le C_b/m\) retains at least half the lower mass \((\alpha/m)^{b-1}\), and its iid measure is at most \((4C_b/m)^{b-1}\). Hölder therefore yields
[
\int k_b^b\,dp^b\ge c_{b,\alpha,L_0} m^{-(b-1)}.\tag{10}
]

Now take (b) independent successful samples (S^1,\ldots,S^b\sim\nu\), and choose one distinguished position in each. Conditional on the (b) root labels, the raw iid anchors of the groups are independent. The event that *every one* of these roots can successfully replace the distinguished root of *every* group requires all (b) success conditions on each group's anchor. Its probability under (\nu^{\otimes b}\) is exactly \(\int k_b^b dp^b\). By (10), summing over (m^b) choices gives an expected at least (c m) such all-way reciprocal root sets.

These root sets are pairwise vertex-disjoint. Indeed a root from one group can replace at most one position in any other successful group by the universal packing theorem. Two all-way reciprocal root sets sharing a vertex must therefore have every other root identical. Each reciprocal root set is an **actual module of the combined induced tournament** on all (bm) sampled labels: for any exterior vertex (y), pick its own group and the distinguished representative of that group. All other roots have the same orientation to (y) as this representative by the corresponding successful single replacement. Thus all roots see (y) alike. This uses independence of the full successful samples only in the probability calculation, not in the combinatorial inference. Atomlessness guarantees distinct sample labels almost surely. Any permutation of the (b) representatives of any of these disjoint modules among the groups, independently from module to module, preserves all the groups' successes, since between modules every arc is uniform.

Since there are at most (m) disjoint modules, with probability bounded below by a positive constant there are at least (c' m) such exact size-(b) modules in the union. This is a genuine sample-restricted module theorem, avoiding the inference from merely global profile relations. It applies for every fixed (b); constants depend on (b) and no assertion for growing (b) is made. It has not yet been converted into a uniform bound on the original density, since sampling a finite union of successful groups is a biased experiment and collisions of empirical representatives are significant at that size.

## 5. A new robust mesoscopic-module bound for disjoint small exceptional neighborhoods

The following uniform theorem extends A30's [arbitrary-internal homogeneous-module theorem](mesoscopic-module-smoothing-agent30.md) to certain genuinely inhomogeneous cross interfaces of total defect order (1/m). It does not yet cover the arbitrary rowwise defect partition in (8)–(9).

Fix (0<\delta_0\le A_0<\infty\) and \(\alpha_0>0\). Suppose there are disjoint cores (M_i) covering mass at least \(\alpha_0\), rates \(\lambda_i=mp(M_i)\in[\delta_0,A_0]\), and pairwise disjoint exceptional sets (B_i) in the residual (outside every core). For each (i), all arcs from (M_i) to (\Omega\setminus(M_i\cup B_i)\) are deterministic and constant across the core for almost every exterior label. No restriction is imposed on the kernel inside (M_i), on (M_i\times B_i), or inside the residual. Assume (m p(B_i)\le\epsilon_0\) for all (i), where (\epsilon_0>0\) depends only on \(\delta_0,A_0\). Then
[
a_m\le C(\delta_0,A_0,\alpha_0).\tag{11}
]
This includes deterministic kernels and permits arbitrary stochastic internal and residual kernels with independent arc draws conditional on labels.

*Proof.* Use the phase identity of A71/A30: if (D) is a Poisson sample of mean (m), (S_D=\int\prod_{x\in D}s(y,x)dp(y)), (s=2W-1), and (c\) is the common indegree target, the nonnegative weighted Poisson mass (M_c(m)=E[2^N1_{E_c}]=\Re[(1-i)E e^{i(-1)^c mS_D}]\le\sqrt2\). Here (E_c) is the all-parities-(c) event at arbitrary count, and (M_c) for any positive intensity measure has the same bound after normalization. A30 proved, for a normalized internal module kernel, its phase deficiency
[
d_i=1-|H_{i,0}|-|H_{i,1}|,\qquad H_{i,e}=E[e^{i\lambda_i S_{D_i}}1_{|D_i|\bmod2=e}]
]
is nonnegative. Compactness and the resonance analysis there give constants \(\eta,\beta>0\) depending only on \(\delta_0,A_0\) such that if (d_i<\eta\), the parity-weighted count law at either fixed occupancy parity and either constant external target has two atoms four apart with probabilities at least \(\beta\). These are the six finite internal feasibility probabilities established by A30; the law has normalization at most (e^{A_0}). Take \(\epsilon_0<\min(\eta/2,\log2/4)\).

Condition the phase experiment on all residual labels (D_{mathrm{out}}) and all core count parities (e_i). The sign contributions from other cores depend only on their parities at every test label in (M_i\cup B_i) (the exceptional sets are disjoint and lie in the residual). The residual contribution from outside all (B_i) is fixed. Therefore the phase is a sum of independent single-core terms given this conditioning. If (D_{\mathrm{out}}\cap B_i=\varnothing), the phase on (M_i) is exactly the internal phase with a constant external sign; the extra phase on (B_i) has absolute magnitude at most \(mp(B_i)\le\epsilon_0\). The conditional characteristic expectation differs from the internal one by at most \(\epsilon_0\) in normalized modulus (use \(|e^{iu}-1|\le |u|\)). After summing the core parity (e_i) with its Poisson probability, the corresponding factor is at most (1-d_i+\epsilon_0\), truncated at one. This absolute bound is independent of other parity choices; for an occupied (B_i) use factor one. The independent emptiness indicators of the disjoint (B_i) have probabilities at least (e^{-\epsilon_0}). If at least half the cores have (d_i\ge\eta), multiply the resulting factors (1-(\eta/2)e^{-\epsilon_0}) on these cores to get exponential phase contraction. There are at least \(\alpha_0m/A_0\) cores, and the central weighted coefficient bound (a_m\le \sqrt{\pi m}e^{1/(12m)} |E e^{im S_D}|\) finishes this branch.

Otherwise retain the (K\ge\alpha_0m/(2A_0)\) low-deficiency cores, absorbing the others into residual. Their exceptional sets remain disjoint. In the actual weighted Poisson law (2^N1_{E_c}\), condition on all residual labels and their arcs, and all retained occupancy parities. The event and its nonnegative weight factor over the retained cores: every exterior vertex in a retained exceptional set has its unknown parity contribution from at most one core, and every other exterior vertex's parity is fixed by the conditioning. Edges between retained cores are fixed by their occupancy parities. This factorization also holds when the permitted exceptional edges are stochastic, using independence of arc draws. In a core with empty (B_i\), the target is constant and no exceptional outside constraints remain, so the count law has the two stride-four atoms of probability at least \(\beta\).

It remains to show that many (B_i) are empty under weighted mass, not merely under unweighted sampling. Let (B=\bigcup B_i), (N_B\) its count, and \(\lambda_B=mp(B)\le\epsilon_0 K\). If at least (K/2\) exceptional sets are occupied then (N_B\ge K/2\). Doubling the Poisson intensity on (B) gives the exact tilt factor (E[2^{N_B}2^N1_{E_c}]=e^{\lambda_B}M_c(\text{tilted intensity})\le\sqrt2 e^{\lambda_B}\). Thus the weighted mass of this exceptional conditioning is at most \(\sqrt2\exp[-K(\log2/2-\epsilon_0)]\).

For every remaining conditioning with positive weighted mass, at least (K/2\) independent core counts have the stride-four atoms. Write each such count as a mixture with probability (2\beta\) of a fair coin on its two atoms. Condition on all mixture flags and all other variables. Chernoff's bound leaves \(\Omega(K)\) fair coins except with exponentially small probability, and their sum has maximal atom (O(K^{-1/2})\) by the central binomial estimate. The residual count and all other independent counts only translate/convolve and cannot increase the maximum. Integrating over the nonnegative weighted mass, using (M_c(m)\le\sqrt2\) and the exponentially small exceptional mass, shows (E[2^N1_{E_c}1_{N=m}]\le C/\sqrt m\). Since this equals (2a_m P(\mathrm{Pois}(m)=m)\), Stirling proves (11). QED.

The hypotheses allow, for example, linearly many core/boundary pairs each of masses comparable to (1/m) with arbitrary cross interfaces within each pair. The global oriented edit defect can then be of order (1/m), while A117's relative-triple smallness criterion need not hold. A further corollary is a bounded-conflict exceptional-cell graph whenever a positive-mass subfamily has small total neighboring rate and one can select a distance-two independent subfamily of linear size (e.g. bounded maximum degree). One then takes the disjoint neighboring cells as the (B_i). No claim that general rowwise disagreement sets in (9) have these disjoint supports is made.

## 6. Exact reduced obligations for the original problem

For any hypothetical divergent sequence of bounded-tilt deterministic near-optimizers, pass to a subsequence so \(\mu\in[0,1]\) converges. If the limit is zero, all fixed block relations are rare and the success indicator has asymptotically full-order energy. If the limit is positive, Sections 3–4 give the concrete partition with natural-scale row defect and true multi-sample reciprocal modules. Thus two precise sufficient remaining lemmas are:

- Rare single lemma: uniformly bound the full-order Hoeffding energy by (C2^{1-m}\) when (\mu\) is sufficiently small at bounded tilt.
- Natural-scale module lemma: uniformly bound the parity atom for deterministic bounded-tilt kernels admitting the partition (8) and the rowwise exterior discrepancy (9), with fixed constants. Section 5 establishes this under additional disjoint small exceptional-support hypotheses, not for arbitrary dispersed defects.

Together these imply the original uniform bound (exact weighted optimizers have (L=1)); neither unrestricted lemma has been proved here. The exact reciprocal modules may also give an alternative finite-sample route to the second lemma. No original count change.

## 7. Evidence and dependencies

[Lean finite core](CompletionSpectrum46.lean.gz), compressed blob 12dd24fa29439db0e152b8dee0043f0d61ff8c98, decompressed blob 710e95c544850b34e3939b13c4ddae4911f97fd4. Strict local Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, four standard-only/axiom-free reports: reciprocal pair module, arbitrary all-way module, cross-cell reference, and Boolean-mask Pascal count. The analytic spectral projection and measure arguments are proved in prose, not kernel-certified end-to-end. [Exact diagnostic](check_completion_spectrum46.cpp.gz), compressed blob b526d85cc58192c8247a6f3c3ef9e7c90e6fc8dd, raw blob 0e172c082f26230fcd3fb96d55ed761dd3c0c308, g++ -std=c++17 -O3 -Wall -Wextra -Werror:
```
PASS spectra=676 positive=621 tuples=35153920 identities=3048 pooled=2560 modules=6281 swaps=200828 cross-cell=666698
```
The diagnostic computes exact integer Walsh-Hadamard energies on finite iid labels, independently enumerates every completion count for each tested size, and checks all factorial-moment identities; separately constructs random and planted pooled successful samples and verifies every detected reciprocal module and all its permutations, as well as cross-cell edit identity. These are diagnostics, not proofs of the analytic bounds.

Dependencies: [A46 rooted collision](rooted-completion-collision-agent46.md), pinned 86e38ae38e85d7fa53c607de33879d820357200c; [A46 replacement packing](replacement-packing-relation-transport-agent46.md), pinned 104e8f270b208c671364f28a7c1ac9dc488ff314; [A20 row small-ball](skew-row-small-ball-agent20.md), 316ee5b2268c4596f074372e0e2307940c751716; [A30 phase resonance and smoothing](mesoscopic-module-smoothing-agent30.md), 877c5ecc426d2a98da688de45ef7af73c005f979. Scoped novelty and independent mathematical reviews outstanding.