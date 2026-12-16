# Fixed-density local asymmetric instability: sharp macroscopic transition

Agent 14, 30 November 2026. **Candidate theorem, independent review pending.** This closes the leading fixed-density question left open in [the biased-density exact theorem](local-asymmetric-fixed-biased-agent14.md), rather than merely optimizing an average edit budget. The main construction transfers a strongly typical tilted witness to the original graph through an entropy coupling, prunes a vanishing fraction of overloaded cycles, and makes the target asymmetric using fixed-vertex degree anchors. No verified-problem count increment is claimed.

## 1. Statement

Fix \(p\in(0,1)\), put \(q=p(1-p)\), and let \(L_V(G)\) be the minimum maximum incident edit count to a connected, nonbipartite, ordinarily asymmetric graph with nontrivial TF group. For \(G\sim G(n,p)\),
\[
L_V(G)=qn-\left(\max\left\{\sqrt{2q(1-3q)},\,2q\sqrt{2/3}\right\}
+o_{\mathbb P}(1)\right)\sqrt{n\log n}.
\]
The two coefficients coincide exactly at \(q=3/13\). Below this point, the previous exact four-triple integer correction theorem continues to apply. Above it, the four-triple candidate is strictly suboptimal with high probability. More precisely, for \(q>3/13\), with high probability every prime-order inverse TF witness in an optimal target has order three, and its support has size \(n-o(n)\) (in probability, uniformly over optimal targets and their prime witnesses).

The new ingredient is the following **near-full-support upper bound**, valid at every fixed \(p\): for every \(\delta>0\), with high probability there exists such an \(H\) and an inverse TF pair \((\pi,\pi^{-1})\) consisting of 3-cycles on \(n-o(n)\) vertices and fixing all remaining vertices, with
\[
\max_v\deg_{G\triangle H}(v)\le qn-\big(2q\sqrt{2/3}-\delta\big)\sqrt{n\log n}.
\]
Neither the [full-support average optimum](macroscopic-average-order-three-agent14.md) alone nor a near-optimal witness with only most vertices under budget would imply this statement. The construction below controls **every** vertex, including the removed cycles and the anchors used to kill ordinary automorphisms.

## 2. A stronger probability estimate for planted order-three witnesses

First take \(3\mid n\). Let \(m=n/3\), \(\mathcal P\) the permutations consisting of \(m\) disjoint 3-cycles, and \(\ell=\sqrt{n\log n}\). Use the score from [macroscopic-average-order-three-agent14.md](macroscopic-average-order-three-agent14.md):
\[
S_\pi=\sum_{\{e,f\}\in F_\pi}(A_e-p)(A_f-p),\quad
V_n=\operatorname{Var}S_\pi=q^2n(n-3)/2.
\]
Here each unordered pair of moving cycles has three disjoint matching orbits of size three; \(F_\pi\) includes all three products in each orbit. Within-cycle edges do not occur. For fixed \(\gamma\in(0,2/3)\) set
\[
x=q\sqrt\gamma\, n\ell,\quad
\eta=(\log n/n)^{1/4},\quad
h=(1+\eta)x/V_n,\quad
c_\gamma=2q\sqrt\gamma.
\]
Write \(P\) for the original graph law and \(P_{\pi,h}\) for its exponential tilt by \(\exp(hS_\pi)\). Under the tilt the edge variables on distinct matching orbits are independent vectors, with the three bits in any one orbit having an exchangeable distribution; within-cycle edges remain independent Bernoulli(\(p\)). The tilt changes the law of each bounded block of nine cross-cycle edges by \(O_p(h)\) in total variation (uniformly, since \(h\to0\)).

We need a stronger conclusion than an exponential-scale second moment. Suppose \(E_\pi\) is any family of events satisfying
\[
P_{\pi,h}(E_\pi)\to1
\]
uniformly over \(\pi\), and assume the events are intersected with \(x\le S_\pi\le(1+2\eta)x\). The latter interval has tilted probability \(1-o(1)\), by the tilted mean and variance calculation in the average note. Then
\[
P\left(\bigcup_{\pi\in\mathcal P}E_\pi\right)
\ge \exp\left(-O_p(n^{3/4}(\log n)^{5/4})\right). \tag{2.1}
\]
Here and below constants may depend on fixed \(\gamma,p\) and on fixed margins in the events. In particular the negative logarithm is \(o(n)\).

**Proof.** The log-mgf expansion with bounded dependency degree is uniform:
\[
\log E e^{uS}=uES+\tfrac12u^2\operatorname{Var}S+O_p(n^2|u|^3)
\]
for a single score or a sum of two scores, as proved in the average note using the Féray–Méliot–Nikeghbali dependency-graph cumulant bound. The error at the present tilt is \(O_p(\sqrt n(\log n)^{3/2})\). Undoing the tilt on the displayed interval gives, uniformly,
\[
P(E_\pi)\ge
\exp\left(-\gamma n\log n-O_p(n^{3/4}(\log n)^{5/4})\right),
\]
since the additional shift \(\eta n\log n=n^{3/4}(\log n)^{5/4}\) dominates the cumulant error and the \(1-o(1)\) typical-event factor.

Let \(b\) be the number of common unordered co-cycle vertex pairs of \(\pi,\sigma\); write \(b=3f+r\) with \(f\) common triples and \(r\) distinct shared partial pairs. The product-overlap bound from the average note gives
\[
\operatorname{Corr}(S_\pi,S_\sigma)\le (b/n)^2+O(1/n).
\]
Using Chernoff on \(S_\pi+S_\sigma\), uniformly
\[
P(E_\pi\cap E_\sigma)
\le \exp\left(-\frac{2\gamma n\log n}{1+(b/n)^2}
+O_p(\sqrt n(\log n)^{3/2}+\log n)\right).
\]
The prior permutation-overlap count gives, for fixed \(\pi\) and uniform \(\sigma\), probability of category \(f,r\) at most \(\exp(-(2/3)b\log n+O(n))\). We also need a sharper small-overlap count. Put \(k=f+r\). The number of choices of prescribed common triples and partial pairs is at most \(\binom mk2^k3^k\). Choose each partial pair's third vertex in at most \(n^r\) ways and orient the determined cycles in at most \(2^k\) ways. The ratio \(|\mathcal P_{n-3k}|/|\mathcal P_n|=3^k(m)_k/(n)_{3k}\). For \(k\le d n\), with fixed sufficiently small \(d>0\), this gives
\[
P(\text{category }f,r)\le n^{-(2f+r)}(C_dn/k)^k
\]
(with the obvious convention at \(k=0\)); invalid choices of third vertices merely overcount.

For \(Z=\sum_\pi 1_{E_\pi}\), divide its second moment by \((EZ)^2\). The excess joint-tail exponent over the product single-tail exponent, excluding the common \(O_p(n^{3/4}(\log n)^{5/4})\) error, is
\[
\frac{2\gamma(b/n)^2}{1+(b/n)^2}n\log n.
\]
When \(b\le n^{3/4}\), this is \(O(\sqrt n\log n)\), and the category probability is at most one. When \(n^{3/4}<b\le dn\), we have \(b/3\le k\le b\), so \(k\log(C_dn/k)\le b(\tfrac14\log n+O(1))\), while \(2f+r\ge 2b/3\). The negative category exponent therefore dominates the gain, which is at most \(2\gamma d b\log n\), for small fixed \(d\). When \(b>dn\), use the original category bound and \(2z^2/(1+z^2)\le z\) for \(0\le z\le1\); the net exponent is at most \(-(2/3-\gamma)b\log n+O(n)\), negative for large \(n\). Summing at most \(O(n^2)\) categories proves \(EZ^2/(EZ)^2\le\exp(O_p(n^{3/4}(\log n)^{5/4}))\). The argument uses only uniform marginal lower bounds, so does not require the auxiliary events to be invariant under vertex relabeling. Paley–Zygmund proves (2.1). \(\square\)

## 3. Strong properties of a typical tilted witness

Fix a small positive margin \(\varepsilon\), and later take \(\gamma\uparrow2/3\) and \(\varepsilon\downarrow0\). For each \(\pi\) choose a deterministic list of its cycles, e.g. by smallest vertex, and let \(R_*\) be the first \(r_n=\lceil n^{1-\kappa}\rceil\) cycles, where the small constant \(\kappa>0\) will be chosen below. Write \(b_*=3r_n\), \(F_*\) for their vertices, and \(R=3p^2-2p^3\) for the probability of a majority-one orbit at zero tilt (we use a calligraphic deleted-cycle set below to distinguish it from this scalar).

For fixed \(\pi\), let \(H_\pi\) be the full matching-majority target (zero within cycles). All assertions in this section hold with probability \(1-o(1)\) under \(P_{\pi,h}\), uniformly in \(\pi\). They will define \(E_\pi\).

**3a. Few bad initial cycles.** A particular edge in a matching orbit is flipped by majority exactly when it is the unique minority bit. Let \(M_i\) be its flip indicator. At zero tilt \(EM_i=q\). If \(S_g\) is the three-product score of the orbit, then
\[
\operatorname{Cov}\left(\sum_iM_i,S_g\right)=-3q^2
\]
by the mixed-orbit identity, since its linear part is uncorrelated with the quadratic part and \(\operatorname{Var}S_g=3q^2\). Exchangeability gives \(\operatorname{Cov}(M_i,S_g)=-q^2\). Taylor expansion of the bounded tilted expectation thus gives \(E_hM_i=q-q^2h+O_p(h^2)\). The \(n-3\) edge flips incident to any vertex \(v\) outside its own cycle belong to distinct independent matching orbits, plus two independent pinned bits within the cycle. Therefore
\[
E_h\deg_{G\triangle H_\pi}(v)=qn-(c_\gamma+o(1))\ell.
\]
Hoeffding implies \(P_h(\deg_{G\triangle H_\pi}(v)>qn-(c_\gamma-\varepsilon)\ell)\le n^{-a_\varepsilon}\) for some fixed \(a_\varepsilon>0\). Choose
\[
0<\kappa<\min\{1/20,a_\varepsilon/2\}.
\]
Mark every cycle containing such an overloaded vertex. Their number is \(o_{\mathbb P}(r_n)\) by Markov.

**3b. Robust pruning for an arbitrary small bad set.** For two distinct cycles \(C,D\) and \(v\in C\), let \(M_{v,D}\) be the change in the majority edit count at \(v\) on the three edges to \(D\) if the vertices of \(D\) become fixed, while \(C\) remains a moving cycle. The old repair groups edges by matching sums, and the new repair groups the three edges from each fixed vertex to \(C\). In either case the majority repair is unique. We have \(|M_{v,D}|\le3\), and \(E_hM_{v,D}=O_p(h)\) because at zero tilt both costs have expectation \(3q\). These variables depend only on the nine-bit block between \(C,D\); distinct unordered cycle-pair blocks are independent.

Let \(t_n=\lceil r_n n^{-\kappa/2}\rceil=o(r_n)\). With tilted probability \(1-o(1)\) there do not exist an initial set \(\mathcal R_0\) of at most \(2r_n\) cycles, distinct additional cycles \(C_1,\ldots,C_{t_n}\) outside it, and \(v_i\in C_i\), such that for every \(i\)
\[
\sum_{D\in\mathcal R_0\cup\{C_1,\ldots,C_{i-1}\}} M_{v_i,D}>\varepsilon\ell. \tag{3.1}
\]
Indeed for a fixed choice sum these inequalities. Every unordered block occurs at most once (in its later cycle's row), so all at most \(3r_nt_n\) bounded terms are independent. Their total mean is \(O_p(h r_nt_n)=o(t_n\ell)\). Hoeffding bounds the probability of the sum exceeding \(\varepsilon t_n\ell\) by \(\exp(-\Omega_{p,\varepsilon}(t_n n\log n/r_n))\). The total number of choices is at most \(\exp(O(r_n\log n))\) (choose the initial set, the ordered additional cycles and the distinguished vertices). Since \(t_n n/r_n\) has order \(n^{1-\kappa/2}\gg r_n\), the union bound tends to zero. This argument is essential: it is uniform over the arbitrary, possibly graph-dependent initial set and all pruning orders. It does not assert uniform small changes for every individual row and every deletion set, which would be false.

**3c. Row-majority and degree regularity.** For each original vertex \(w\) and cycle \(C\) not containing it, let \(U_{w,C}\) be the majority bit and \(I_{w,C}\) the mixed indicator of the three edges from \(w\) to \(C\). Distinct such blocks as \(C\) varies are independent under the tilt for fixed \(w\). At zero tilt these have expectations \(R\) and \(3q\); under tilt the expectations are \(R+O_p(h)\), \(3q+O_p(h)\). Hoeffding and a union over all vertices give uniformly
\[
\begin{aligned}
\sum_{C\not\ni w}I_{w,C}&=qn+O_p(\ell),&
3\sum_{C\not\ni w}U_{w,C}&=Rn+O_p(\ell),\\
\sum_{C\in R_*,\,C\not\ni w}I_{w,C}&=q b_*+o(b_*),&
3\sum_{C\in R_*,\,C\not\ni w}U_{w,C}&=R b_*+o(b_*).
\end{aligned} \tag{3.2}
\]
Here the notation \(O_p\) in these uniform high-probability estimates means a deterministic constant depending on fixed \(p,\gamma\); the error terms may be chosen deterministic, since \(nh=O(\ell)\), \(h r_n+\sqrt{r_n\log n}=o(r_n)\), and omission of one's own cycle costs only \(O(1)\). The same bounded-block concentration yields uniformly:
- the original graph degree from any vertex into \(F_*\) is \(p b_*+o(b_*)\);
- the degree of any vertex in the full majority target \(H_\pi\) is \(Rn+O_p(\ell)\);
- for any vertex \(v\) outside \(F_*\), the change of its target degree when exactly \(R_*\) is made fixed is \(o(b_*)\).

For the last assertion, sum over reserve blocks the difference between the number of majority row bits and the number of majority matching bits. Each difference is bounded, its zero-tilt expectation is zero, and its tilted expectation is \(O_p(h)\), so uniform concentration gives the claimed error.

**3d. Robust identifying signatures.** There is a fixed \(a_p>0\) such that simultaneously:
- for every pair of distinct vertices \(w,w'\), their row-majority signatures \( (U_{w,C})_C,(U_{w',C})_C\) differ on at least \(a_p n\) cycles not containing either vertex;
- for every pair of distinct cycles \(C,D\) outside \(R_*\), their signatures \((U_{w,C})_{w\in F_*},(U_{w,D})_{w\in F_*}\) differ on at least \(a_p b_*\) vertices of \(F_*\);
- every pair of distinct cycles has at least \(a_p n\) common neighbors in the graph on cycles whose edges are nonconstant majority matching blocks.

For the first assertion, at zero tilt the relevant majority bits for two distinct vertices into any third cycle depend on disjoint original edges, even when the vertices lie in the same original cycle. Thus their difference probability is \(2R(1-R)>0\); the tilt changes it by \(O_p(h)\), and the comparison variables as the third cycle varies depend on disjoint unordered blocks. For the second assertion, group the comparisons by the reserve cycle containing \(w\); distinct reserve cycles give independent bounded counts with mean a positive constant, by the same zero-tilt argument. For the third, at tilt a matching block has three independent exchangeable majority bits of probability \(R+O_p(h)\), hence nonconstant probability bounded below; common-neighbor indicators across third cycles are independent. Chernoff/Hoeffding and polynomial union bounds prove all three assertions.

These properties are expressed with deterministic margins/errors and are simultaneous under the tilt. Intersect them with the score interval from section 2. This defines the event \(E_\pi\), whose tilted probability tends to one uniformly. By (2.1) the union event \(\mathcal A=\bigcup_\pi E_\pi\) satisfies \(\log(1/P(\mathcal A))=O_p(n^{3/4}(\log n)^{5/4})\).

## 4. Entropy coupling to a typical original graph

We now turn the relatively rare planted-witness event into a high-probability construction on an unconditioned graph. Sample \(G'\) with law \(P(\cdot\mid\mathcal A)\) jointly with \(G\sim P\) as follows. List all unordered edge positions in a deterministic order \(j=1,\ldots,N=\binom n2\). Let \(\theta_j=P(G'_j=1\mid G'_{<j})\). Use independent uniform \([0,1]\) variables \(U_j\) and take \(G'_j=1_{\{U_j\le\theta_j\}}\), \(G_j=1_{\{U_j\le p\}}\). Conditional probabilities at histories of probability zero can be assigned arbitrarily. The relative entropy chain rule and the Bernoulli Pinsker inequality give
\[
2 E\sum_j(\theta_j-p)^2
\le E\sum_j D(\operatorname{Bern}(\theta_j)\Vert\operatorname{Bern}(p))
=\log(1/P(\mathcal A))=O_p(n^{3/4}(\log n)^{5/4}).
\]
Thus \(\sum_j(\theta_j-p)^2\le n^{4/5}\) with probability tending to one by Markov. The predictable probability of mismatch at position \(j\) is \(|\theta_j-p|\). On the displayed event, the sum of these probabilities over any one vertex row is at most \(n^{9/10}\) by Cauchy–Schwarz, and their sum over all edges is \(O(n^{7/5})\). The actual mismatch counts differ from the predictable sums by martingales with bounded increments one. For each fixed row there are at most \(n-1\) nonzero increments; Azuma with deviation \(O(\sqrt{n\log n})\), then union over vertices, applies. For the total count use Azuma over \(N\) increments with deviation \(O(n\sqrt{\log n})\). Consequently jointly, with probability tending to one,
\[
|E(G)\triangle E(G')|=O(n^{7/5}),\qquad
\max_v \deg_{G\triangle G'}(v)=O(n^{9/10}). \tag{4.1}
\]
This construction has the correct unconditioned marginal for \(G\). A graph \(G'\) in \(\mathcal A\) has at least one full witness \(\pi\) with every property in section 3; choose any such witness, e.g. the first in a deterministic ordering. All properties needed below are deterministic on the resulting good coupling event.

## 5. Prune and repair to meet all local budgets

Work with the chosen \(\pi\) in \(G'\). Start the deleted-cycle set \(\mathcal R_0\) with the reserve \(R_*\), the overloaded cycles of section 3a, and every cycle \(C\) having more than \(\varepsilon\ell\) graph differences \(G\triangle G'\) touching any of its three vertices (count distinct edges touching the cycle). By (4.1), at most \(O(n^{7/5}/\ell)=O(n^{9/10}/\sqrt{\log n})=o(r_n)\) cycles are added for this last reason, since \(\kappa<1/20\). Hence \(|\mathcal R_0|=r_n+o(r_n)\le2r_n\) on the good event.

While some retained cycle \(C\) has a vertex \(v\) with \(\sum_{D\in\mathcal R}M_{v,D}>\varepsilon\ell\), delete that cycle. Property 3b guarantees fewer than \(t_n=o(r_n)\) further deletions. The final set satisfies
\[
|\mathcal R|=r_n+o(r_n),\qquad R_*\subseteq\mathcal R.
\]
Let \(F\) be its vertices, \(M=[n]\setminus F\) the moved vertices, and \(\pi_0\) the restriction of \(\pi\) to retained cycles extended by the identity on \(F\).

Form \(H_0\) by the matching-majority repair of \(G\) between retained cycles, the row-majority repair between each fixed vertex and each retained cycle, zero within retained cycles, and the original graph \(G[F]\) within \(F\). This graph admits \((\pi_0,\pi_0^{-1})\).

Every retained vertex \(v\) has full initial matching-majority edit count in \(G'\) at most \(qn-(c_\gamma-\varepsilon)\ell\). Changing the deleted cycles to fixed vertices increases its count by exactly the corresponding sum of \(M_{v,D}\), at most \(\varepsilon\ell\). Passing from \(G'\) to \(G\) increases it by at most the number of graph differences touching its own cycle: changing one such original bit affects at most one of the edges incident to \(v\) in the majority repair, since each equality group has exactly one edge at \(v\) (within-cycle pinned edges are immediate). Bits outside the cycle's incident edges do not affect its repaired incident edges. Its cycle was not initially marked, so the increase is at most \(\varepsilon\ell\). Thus
\[
\deg_{G\triangle H_0}(v)\le qn-(c_\gamma-3\varepsilon)\ell\quad(v\in M). \tag{5.1}
\]

For each fixed vertex \(w\), the edit count to retained cycles in \(G'\) is \(\sum_{C\text{ retained}}I_{w,C}\). By (3.2), subtracting at least the reserve terms gives an upper bound \(qn-qb_*+o(b_*)\) (since \(\ell=o(b_*)\)). Passing to \(G\) changes that count by at most the graph differences incident to \(w\), which are \(O(n^{9/10})=o(b_*)\) by (4.1). There are no edits within \(F\) yet. Hence
\[
\deg_{G\triangle H_0}(w)\le qn-qb_*+o(b_*)\quad(w\in F). \tag{5.2}
\]
This is a large margin for all fixed vertices, **including** the vertices with high incident differences that forced cycle deletion.

## 6. Enforce connectedness, nonbipartiteness and ordinary asymmetry with negligible local overhead

All modifications below preserve the same inverse TF pair.

**Degree separation.** By section 3c, the moved-vertex degrees in \(H_0\) are uniformly \(Rn+o(b_*)\): the full matching-majority degree in \(G'\) is \(Rn+O_p(\ell)\), making the reserve fixed changes it by \(o(b_*)\), and the \(o(r_n)\) other deleted cycles change it by at most three per cycle. Passing to \(G\) changes it by at most the number of differences touching its own cycle, at most \(\varepsilon\ell\). The degree of any fixed vertex \(w\) in \(H_0\) is uniformly
\[
Rn+(p-R)b_*+o(b_*).
\]
Indeed its cross degree in \(G'\) is the full row-majority degree minus the reserve contribution and at most \(o(b_*)\) from other deleted cycles, giving \(Rn-Rb_*+o(b_*)\) by (3.2). Its original degree inside \(F\) is \(pb_*+o(b_*)\) by reserve regularity and \(|F\setminus F_*|=o(b_*)\). Passing to \(G\) changes the two contributions by at most \(3\deg_{G\triangle G'}(w)\) (one majority bit changes at most three target edges), hence \(o(b_*)\). Also its internal degree in \(F\) is \(pb_*+o(b_*)\) uniformly.

For \(p\ne1/2\), \(p-R=q(1-2p)\ne0\), so the two degree ranges are separated by a positive constant times \(b_*\). For \(p=1/2\) they are initially centered together. In that case add each missing fixed-fixed edge independently with a small fixed probability \(\theta\in(0,q/4)\). Conditional on \(H_0\), each fixed vertex has \((1-p)b_*+o(b_*)\) missing neighbors within \(F\); Chernoff and union bound show existence of additions increasing every fixed degree by \(\theta(1-p)b_*+o(b_*)\) and costing at most \(\theta b_*+o(b_*)\) per fixed vertex. Choose such additions. This separates fixed and moving degree ranges while retaining the fixed-vertex slack (5.2). At either density all fixed degrees lie within \(o(b_*)\) of a common center, distinct by order \(b_*\) from every moving degree, and every fixed vertex still has \(\Omega_p(b_*)\) missing fixed neighbors.

**Identifying anchor vertices.** The reserve signatures of distinct retained triples remain separated at a positive fraction of \(b_*\): section 3d gave this in \(G'\); passing to \(G\) alters each triple's reserve signature on at most the number of graph differences touching the triple, \(\le\varepsilon\ell=o(b_*)\). Fixed-fixed changes do not affect these signatures. There exists a subset of \(k=\lceil K_p\log n\rceil\) reserve vertices such that signatures restricted to these anchors distinguish every pair of retained triples. Indeed sample \(k\) reserve vertices uniformly without replacement, and union bound the probability of missing a positive-fraction difference set over \(O(n^2)\) pairs. The constant \(K_p\) may be chosen sufficiently large. Every vertex of each retained triple shares the same anchor signature by row-majority repair.

Let \(d_{\max}\) be the largest current fixed-vertex degree. For each anchor \(i=1,\ldots,k\) add edges to nonanchor fixed vertices, never between anchors, to bring its degree exactly to \(d_{\max}+2k+i\). This is possible: the degree increment is \(o(b_*)\) by fixed-degree regularity, and each anchor has \(\Omega_p(b_*)\) available missing fixed neighbors. Nonanchor fixed degrees rise by at most \(k\), and anchor degrees are distinct and outside the nonanchor degree range. The fixed/moving degree separation of order \(b_*\) remains. Thus every anchor is individually fixed by any ordinary automorphism, which also preserves \(F\) setwise. Distinct anchor signatures force every retained triple to be preserved individually as a set.

To fix every other fixed vertex individually, use their signatures to retained triples. Section 3d gave a positive linear Hamming separation of their row-majority signatures over original cycles in \(G'\). Deleting \(o(n)\) cycles loses \(o(n)\) entries, and graph differences at either fixed vertex alter at most \(O(n^{9/10})=o(n)\) majority bits. Fixed-fixed additions are irrelevant. Thus the remaining signatures are pairwise distinct and, since all retained triples are preserved setwise, every fixed vertex must be fixed individually.

**Kill within-triple permutations.** The nonconstant matching-block graph on retained cycles remains connected: under section 3d every pair of cycles had at least \(a_pn\) common neighbors in \(G'\). Removing \(o(n)\) cycles and changing at most \(\varepsilon\ell=o(n)\) incident blocks per retained cycle (the number of graph differences touching it) leaves a positive number of common neighbors for every pair. Fixed-fixed changes do not affect these blocks. Choose four retained triples and enforce the five singleton sum matchings of a diamond (cycles \(1,2,3,4\); edges \(12,13,23,14,24\)), with every label zero except label \(1\) on edge \(24\). The remaining block \(34\) may be left unchanged. This costs \(O(1)\) edits at each vertex and preserves the inverse TF pair. Connectedness of the nonconstant block graph persists.

Since every triple is preserved setwise, an ordinary automorphism acts on it as \(x\mapsto \epsilon_i x+d_i\) on \(\mathbb Z_3\) with sign \(\epsilon_i\in\{\pm1\}\). A nonconstant sum block (singleton or complement singleton) forces the two signs equal, and for its distinguished singleton sum label \(c_{ij}\), forces \(d_i+d_j=(1-\epsilon_i)c_{ij}\). Indeed unequal signs make the image sum vary nontrivially along the distinguished sum line, impossible. Connectedness makes the signs common. If the common sign is \(+1\), the odd triangle of the diamond forces all its shifts zero and then all shifts vanish by connectivity. If it is \(-1\), the zero labels on triangle 123 force \(d_1=d_2=d_3=0\); edges 14 and 24 then require \(d_4=0\) and \(d_4=2\), impossible. Thus the ordinary automorphism group is trivial.

The diamond on actual vertices is connected: following matching edges around triangles 123 and 124 produces two reflections at cycle 1 with distinct fixed centers; their composition is a nonzero translation of \(\mathbb Z_3\), connecting all three labels at cycle 1 and hence all twelve vertices. The zero-labeled triangle 123 gives a literal triangle, proving nonbipartiteness. Along each edge of the connected nonconstant block graph there is at least one perfect matching, so all moving vertices connect to the diamond. Each fixed vertex has a neighbor in a retained triple, by the full row-majority degree estimate (3.2), removal of \(o(n)\) cycles and \(o(n)\) incident graph differences. Thus the final graph \(H\) is connected and nonbipartite.

The total additional incident edits at moving vertices are \(O(1)\); those at fixed vertices are at most \(\theta b_*+o(b_*)\) (where \(\theta=0\) if no separating fill was needed). Since \(\theta<q/4\) and \(b_*\gg\ell\), (5.2) stays well below the moving budget. By (5.1) the final graph satisfies
\[
\max_v\deg_{G\triangle H}(v)\le qn-(c_\gamma-4\varepsilon)\ell
\]
for large \(n\). The number of fixed vertices is \(b_*+o(b_*)=o(n)\), and the TF pair is nontrivial. Letting fixed \(\gamma\uparrow2/3\) and \(\varepsilon\downarrow0\) proves the near-full-support upper bound on the unconditioned graph marginal.

**Remainders modulo three.** If \(n\) is not divisible by three, apply sections 2–5 to the induced graph on the first \(N=3\lfloor n/3\rfloor\) vertices, then include the at most two remaining vertices as additional fixed vertices before section 6. Their edges to the first \(N\) vertices are independent of the coupled construction. For each such vertex, row-majority counts into the chosen retained cycles are independent across cycles, with mean mixed \(3q\) and majority bit \(R\); the reserve/fixed sets are already determined, so concentration gives edit count \(q(N-|F|)+O_p(\ell)\) and degree \(R(N-|F|)+p|F|+O_p(\ell)\), with original fixed-set degree \(p|F|+o(b_*)\). Their signatures to retained triples differ linearly from every existing fixed vertex's deterministic signature conditional on the construction, by independence and the fact that \(R\) is bounded away from 0 and 1; the two new signatures also differ linearly by independence. Every retained vertex acquires at most two extra incident edits and degrees. The same degree separation, anchor and diamond arguments then apply unchanged. Replacing \(N\) by \(n\) in the asymptotic formula changes the bounds by \(O(1)\).

## 7. Matching lower bound and phase structure

Let
\[
c_T=\sqrt{2q(1-3q)},\qquad c_M=2q\sqrt{2/3},\qquad c_*=\max(c_T,c_M).
\]
The finite-triple theorem already gives \(L_V\le qn-(c_T+o_{\mathbb P}(1))\ell\). Together with the new construction, this gives the upper bound with \(c_*\).

For completeness the lower bound follows by extending the support argument of section 5 of [local-asymmetric-fixed-biased-agent14.md](local-asymmetric-fixed-biased-agent14.md). Any ordinarily asymmetric graph with a nontrivial TF group has an inverse prime-order witness of odd order: coordinate swap is a fixed-point-free involutory automorphism of the finite TF group, hence acts by inversion on an abelian odd-order group. All prime orders at least five are excluded with high probability at any local budget \(qn+o(n)\) by the uniform mean minority gap and bounded-group Hoeffding argument there. For order three, write \(s\) for support size. If \(s<n^{0.49}\), every pair of vertices in a moving triple has outside-original discrepancy at most \(2L+s\) by equality of the target rows outside the support. Ordinary asymmetry requires at least four moving triples (otherwise bipartite block components permit shifts, or a triangle permits a common reflection). Thus \(T\le2L+s\), where \(T\) is the four-disjoint-triple bottleneck. Its proved Poisson law gives \(T/2=qn-(c_T+o_{\mathbb P}(1))\ell\), and \(s=o(\ell)\).

For \(n^{0.49}\le s\le n/10\), the weighted mixed count of order-three equality groups has mean \(q s(n-3)\) and variance at most \(q(1-3q)s(n+s)\), ignoring the nonnegative within-cycle edit count. The independent bounded-summand Chernoff argument at budget \(qn-(c_*+\epsilon)\ell\) has exponent divided by \(s\log n\) at least \((1-o(1))n/(n+s)\ge10/11-o(1)\), larger than the witness entropy rate \(1-0.49/3+o(1)\).

For \(s\ge n/10\), the centered degree sum on the support is uniformly \(o(s\ell)\) with high probability (Hoeffding over all support sets). Removing this linear term leaves a centered quadratic score of variance at most \(q^2 s(n+s)\), as in that proof. The Chernoff exponent rate at the proposed budget is at least
\[
\frac{(c_*+\epsilon-o(1))^2}{2q^2(1+s/n)}\ge\frac{(c_*+\epsilon-o(1))^2}{4q^2}>\frac23,
\]
whereas the witness entropy rate for these supports is \(2/3+o(1)\). Union bounds over sizes and witnesses exclude them. Since \(\epsilon>0\) is arbitrary this proves the matching leading lower bound.

For \(q>3/13\), \(c_M>c_T\). The upper bound with coefficient \(c_M-\epsilon\) for sufficiently small \(\epsilon\) rules out small support by the triangle bottleneck, and the intermediate supports as above. For any fixed \(\zeta>0\), choose \(\epsilon\) still smaller: on \(n/10\le s\le(1-\zeta)n\) the macroscopic exponent rate is at least \((c_M-\epsilon-o(1))^2/[2q^2(2-\zeta)]>2/3\). Hence with high probability every prime witness at the optimum has support greater than \((1-\zeta)n\). This proves the claimed support transition. At \(q=3/13\), the leading constants tie; no exact integer or fluctuation claim is made at this critical point or in the central band.

## Review checklist

1. The entropy coupling uses an \(o(n)\), not merely \(o(n\log n)\), negative log event probability. Check the sharpened small-overlap count and uniform cumulant errors in section 2.
2. The pruning property is an ordered-block sum bound; it avoids assuming the removed set is independent of the selected graph. Check independence of its unordered cycle-pair blocks and the union exponent.
3. Fixed vertices receive a separate \(q b_*\) slack by reserving a predetermined large-but-sublinear cycle set. The coupling supplies a maximum row mismatch \(O(n^{9/10})=o(b_*)\), which is required for these vertices.
4. Degree anchors modify only fixed-fixed edges and are affordable by this slack. Distinct signatures and a forced inconsistent diamond prove ordinary asymmetry without an assumption about the natural automorphism group of the adaptive target.
5. The result is leading second-order only above and at the transition. A limiting law or exact correction there remains a separate mathematical problem.
