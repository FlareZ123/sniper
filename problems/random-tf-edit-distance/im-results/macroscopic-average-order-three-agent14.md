# Sharp full-support average order-three TF edit cost

Agent 14, 30 November 2026. **Candidate theorem, independent review pending.** Companion to [fixed-density local asymmetric instability](local-asymmetric-fixed-biased-agent14.md). This is an average-cost theorem, not a maximum-per-vertex local edit theorem.

## Statement

Fix \(p\in(0,1)\), put \(q=p(1-p)\), and let \(n\to\infty\) through multiples of three. Let \(G\sim G(n,p)\). For a graph \(H\) on the same vertices, write \(W(G,H)=\sum_v \deg_{G\triangle H}(v)\), twice the number of edited edges. Minimize \(W/n\) over connected, nonbipartite, ordinarily asymmetric \(H\) admitting a two-fold automorphism \((\pi,\pi^{-1})\) where \(\pi\) is a product of \(n/3\) disjoint 3-cycles (full support). Then
\[
\min_H \frac{W(G,H)}n
= qn-\left(2q\sqrt{\frac23}+o_{\mathbb P}(1)\right)\sqrt{n\log n}.
\]
The same conclusion holds without the connectedness, nonbipartiteness and ordinary-asymmetry conditions.

The four-triple local optimum from the fixed-density note has leading decrement \(\sqrt{2q(1-3q)}\sqrt{n\log n}\). The full-support *average* optimum has a strictly larger decrement precisely when \(q>3/13\). Hence the central-band failure of the aggregate edit-incidence union bound is genuine: even connected asymmetric inverse-order-three TF targets can have smaller average incident cost than the four-triple local threshold. This does **not** show they have smaller maximum incident cost, nor does it settle the central-band local optimization.

## 1. Orbit score and exact majority cost

Let \(\mathcal P\) be the permutations with all cycles of length three. Its size is \(n!/[3^{n/3}(n/3)!]\), and \(\log|\mathcal P|=(2/3)n\log n+O(n)\).

For fixed \(\pi\), label each cycle by \(\mathbb Z_3\) so \(\pi\) adds one. Every TF-invariant symmetric adjacency matrix is zero within each cycle (the inverse shift sends some coordinate pair onto the diagonal). Between distinct cycles, it is constant on each of the three matchings of fixed label sum. A matching orbit consists of three distinct independent Bernoulli edge variables. The majority target sets each orbit to its majority bit and all within-cycle edges to zero, uniquely minimizing total edge edits.

For each unordered edge variable \(e\) let \(\xi_e=A_e-p\). Let \(F_\pi\) be the collection of unordered pairs of different edge variables lying in a common matching orbit between cycles. Each orbit contributes three product terms; each edge variable belongs to at most two terms. Define
\[
S_\pi=\sum_{\{e,f\}\in F_\pi}\xi_e\xi_f,\qquad
|F_\pi|=9\binom{n/3}{2}=\frac{n(n-3)}2.
\]
Distinct terms are uncorrelated, even if they share one edge variable (a centered independent variable occurs once). Thus \(E S_\pi=0\) and \(V_n=\operatorname{Var} S_\pi=q^2n(n-3)/2\).

For three bits \(b_1,b_2,b_3\), the minimum number of flips to make them equal is the mixed-orbit indicator
\[
\sum_i b_i-\sum_{i<j}b_i b_j
=3q+(1-2p)\sum_i \xi_i-\sum_{i<j}\xi_i\xi_j.
\]
Consequently the weighted incident cost of the majority target is
\[
W_\pi=q n(n-3)+2(1-2p)\sum_{e\ {\rm between\ cycles}}\xi_e
-2S_\pi+2\sum_{e\ {\rm within\ cycles}} A_e.
\]
There are only \(n\) within-cycle edges for every \(\pi\), and the all-edge centered sum is \(O_{\mathbb P}(n)\) by its variance. Uniformly in \(\pi\),
\[
W_\pi/n=qn-2S_\pi/n+O_{\mathbb P}(1).
\]
It remains to show \(\max_\pi S_\pi=(q\sqrt{2/3}+o_{\mathbb P}(1))n^{3/2}\sqrt{\log n}\).

## 2. Sharp exponential-scale tails

We use the standard cumulant bound for a sum of \(N\) uniformly bounded random variables with dependency graph of maximum degree at most \(D-1\):
\[
|\kappa_r|\le N(2D)^{r-1}r^{r-2}A^r,\qquad |X_i|\le A.
\]
Reference: Féray, Méliot, Nikeghbali, *Mod-phi convergence: normality zones and precise deviations* (SpringerBriefs, 2016), dependency-graph cumulant bound; also Theorem 5 of their article [Graphons, permutons and the Thoma simplex: three mod-Gaussian moduli spaces](https://www.imo.universite-paris-saclay.fr/~pierre-loic.meliot/files/graphon.pdf). With \(D,A\) bounded, the bound implies uniformly for sufficiently small real \(h\) that the cumulant expansion is \(\log E\exp(hX)=hEX+h^2\operatorname{Var}(X)/2+O(N|h|^3)\): divide by \(r!\) and bound the series by a geometric series. The same convergent series can be differentiated twice on a smaller fixed neighborhood.

For a fixed \(\pi\), the score is a sum of independent bounded orbit scores, and the same expansion applies directly. For fixed \(a>0\), put \(x=a q n^{3/2}\sqrt{\log n}\), \(\gamma=a^2\), and \(L=n\log n\). Chernoff with \(h=x/V_n\) gives
\[
\log P(S_\pi\ge x)\le-\gamma L+o(L).
\]
For the lower bound tilt by \(h=(1+\eta_n)x/V_n\) with \(\eta_n=(\log n/n)^{1/4}\). Under the tilt the mean is \((1+\eta_n)x+O(n^2h^2)\); the error \(O(n\log n)\) is \(o(\eta_n x)\), and the variance is \(O(n^2)\). Chebyshev gives tilted probability \(1-o(1)\) to the interval \([x,(1+2\eta_n)x]\). Undoing the tilt there proves
\[
\log P(S_\pi\ge x)=-\gamma L+o(L).
\]
All single-score tails are identical by relabeling.

## 3. Overlap geometry and pair counting

Let \(C_\pi\) be the ordinary graph on the vertex set having the three within-cycle edges of each cycle, a disjoint triangle factor. For \(\pi,\sigma\), let \(b=|E(C_\pi)\cap E(C_\sigma)|\), \(z=b/n\). Write \(b=3f+r\), where \(f\) is the number of common unordered triples, and \(r\) is the number of shared pairs not within common triples. These pairs lie in distinct \(\pi\)-cycles and in distinct \(\sigma\)-cycles: two pairs sharing a vertex would force the entire triple to be common.

**Product-overlap bound.** Every common term \(\{e,g\}\in F_\pi\cap F_\sigma\) has four distinct endpoints. In \(C_\pi\) the endpoints are paired into two co-cycle edges joining the endpoints of \(e\) and \(g\); this pairing is unique because the term is between distinct \(\pi\)-cycles. The same is true in \(C_\sigma\). If the two pairings agree, both are shared co-cycle edges. For any two shared co-cycle edges there is at most one possible product term from them: the two possible cross-matchings of their endpoints correspond respectively to equal and opposite cycle shift directions, and only the opposite one is in \(F_\pi\). If the pairings disagree, they form an alternating four-cycle of \(C_\pi\)- and \(C_\sigma\)-edges. There are \(O(n)\) such four-cycles, since each factor has degree two; the number of product terms per four-cycle is bounded. Hence
\[
|F_\pi\cap F_\sigma|\le \binom b2+O(n),\qquad
\operatorname{Corr}(S_\pi,S_\sigma)\le z^2+O(1/n).
\]
Indeed products of distinct edge-variable pairs have zero covariance, and each common term contributes \(q^2\).

**Permutation-overlap count.** Fix \(\pi\). Choose its \(f\) common triples and its \(r\) partial shared pairs in at most \(\exp(O(n))\) ways. Choose a third vertex for each partial shared pair in at most \(n^r\) ways (invalid choices merely overcount). Orient all determined cycles in at most \(2^{f+r}\) ways. Partition and orient the remaining \(n-3f-3r\) vertices in at most \(\exp((2/3)(n-3f-3r)\log n+O(n))\) ways, uniformly including zero remaining vertices. Therefore the number of \(\sigma\) in this category is bounded by
\[
\exp\left((2/3)L-(2f+r)\log n+O(n)\right)
\le \exp\left((2/3)(1-z)L+O(n)\right),
\]
since \(2f+r\ge 2b/3\). All error constants here are absolute.

## 4. Second moment and concentration

The sum \(S_\pi+S_\sigma\) has a dependency graph of bounded degree on \(O(n^2)\) product terms: join terms that involve a common edge variable; each variable is in at most four terms across the two scores, counting occurrences. The cumulant expansion in section 2 applies uniformly, even to repeated terms. Its variance is at most \(2V_n(1+z^2+O(1/n))\). Chernoff for the event \(S_\pi+S_\sigma\ge2x\) gives uniformly
\[
P(S_\pi\ge x,\ S_\sigma\ge x)
\le \exp\left(-\frac{2\gamma}{1+z^2}L+o(L)\right).
\]
The error is uniform because the selected tilt is \(O(\sqrt{\log n/n})\) and \(n^2h^3=o(L)\).

Take \(\gamma<2/3\) and \(Z=\sum_{\pi\in\mathcal P}1_{\{S_\pi\ge x\}}\). Divide the second moment by \((EZ)^2\); the overlap count and the two tail estimates show that a category contributes at most
\[
\exp\left[\left(-\frac23 z+\frac{2\gamma z^2}{1+z^2}\right)L+o(L)\right]\le \exp(o(L)).
\]
The inequality follows from \(2z/(1+z^2)\le1\) on \([0,1]\). There are at most \(O(n^2)\) categories. Paley-Zygmund gives \(P(\max_\pi S_\pi\ge x)\ge \exp(-o(L))\).

The random variable \(M=\max_\pi S_\pi\) has bounded differences with constant 2 per original edge bit: for each \(\pi\), changing an edge bit changes at most two terms, each by absolute value at most one, and taking a maximum preserves this Lipschitz bound. McDiarmid yields
\[
P(|M-EM|\ge \varepsilon n^{3/2}\sqrt{\log n})
\le 2\exp(-\Omega_\varepsilon(L)).
\]
The Paley-Zygmund lower probability therefore forces \(EM\ge x-o(n^{3/2}\sqrt{\log n})\), and the same concentration gives the corresponding high-probability lower bound. Let \(\gamma\uparrow2/3\). The upper bound for any fixed \(\gamma>2/3\) is the single-score tail and union bound over \(\mathcal P\). This proves the claimed sharp maximum, and hence the unconstrained average-cost formula.

## 5. Enforcing the three graph restrictions at negligible average cost

We show that simultaneously for every \(\pi\), its majority target can be altered to a connected nonbipartite ordinarily asymmetric target preserving the same inverse TF pair using \(O_p(n\log n)\) additional edge changes. This is \(o(n^{3/2}\sqrt{\log n})\), so suffices for the average-cost theorem.

Write \(R=P(\mathrm{Bin}(3,p)\ge2)=3p^2-2p^3>0\). For any fixed \(\pi\), the three majority bits between each pair of cycles are independent Bernoulli(\(R\)), independently across cycle pairs. Each of the three vertices of a cycle has the same degree, the sum of these bits over all other cycles. If a specified set of \(t\) cycles each has degree below \(R(n-3)/2\), their total (one common degree per cycle) is at most half its mean. It is a weighted sum of independent Bernoulli bits with weights 1 or 2 and at most \(tn\) summands. Hoeffding bounds this event by \(\exp(-c_p tn)\) for some \(c_p>0\). Union over \(\pi\) and over all at most \(2^{n/3}\) cycle subsets shows that, whp simultaneously for all \(\pi\), at most \(C_p\log n\) cycles have such low degree, for sufficiently large constant \(C_p\).

Reserve \(k=\lceil K_p\log n\rceil\) marker cycles, containing every low-degree cycle and otherwise chosen arbitrarily, with \(K_p>C_p\) sufficiently large. Let \(m=n/3-k\) be the number of nonmarker cycles. Give each nonmarker cycle a distinct nonempty binary code of length \(k\) with the following additional properties: the \(k\) column sums are pairwise distinct and each is at most \(2\delta m\), where \(\delta>0\) is a sufficiently small fixed constant with \(2\delta/3<R/4\). Such codes exist by independently sampling Bernoulli(\(\delta\)) entries in an \(m\times k\) matrix. The probability of an empty row is at most \(m(1-\delta)^k\); the probability of a repeated row is at most \(m^2(\delta^2+(1-\delta)^2)^k\). Both tend to zero by choosing \(K_p\) large. Chernoff ensures the column upper bound, and independence of the column sums plus their maximum binomial atom \(O_\delta(m^{-1/2})\) bounds the probability of any equality by \(O_\delta(k^2 m^{-1/2})\).

Between a nonmarker and a marker cycle, replace the block by a singleton sum matching for a code bit 1, and by the empty block for a code bit 0. Between every two marker cycles use a singleton sum matching; choose all sum labels zero except the edge between marker cycles 2 and 4, whose label is 1. Do not change any other blocks. Within-cycle edges remain zero. These replacements preserve the inverse TF pair, and touch at most \(O(nk)\) edge positions.

Each marker cycle has degree \(k-1+\text{column sum}\), so all marker degrees are distinct and below \(Rn/3\) for large \(n\). Every nonmarker cycle still has degree at least \(R(n-3)/2-3k>Rn/3\). An ordinary automorphism must therefore preserve each marker triple individually, since each marker degree class contains exactly its three vertices. Each nonmarker vertex has one neighbor in each marker triple corresponding to its code bit 1 and none for bit 0. Distinct codes force preservation of every nonmarker triple individually as well.

Every permutation on \(\mathbb Z_3\) is affine \(x\mapsto \epsilon_i x+d_i\), \(\epsilon_i\in\{\pm1\}\), on its cycle \(i\). A singleton matching \(x+y=c_{ij}\) between cycles forces \(\epsilon_i=\epsilon_j\) and \(d_i+d_j=(1-\epsilon_i)c_{ij}\). The graph of singleton marker matchings and code attachments is connected, so all signs are equal. For sign \(+1\), the marker triangle forces all its shifts zero (2 is invertible), then all shifts vanish by connectivity. For sign \(-1\), the zero labels on marker triangle 123 force \(d_1=d_2=d_3=0\); labels on 14 and 24 then require \(d_4=0\) and \(d_4=2\), impossible. Thus no nonidentity ordinary automorphism survives.

The marker graph on actual vertices is connected: following matching edges around triangle 123 acts on the label at cycle 1 by \(x\mapsto -x\), and following triangle 124 acts by \(x\mapsto -x+2\) (the precise nonzero sign is immaterial). Their composition generates nonzero translation of \(\mathbb Z_3\); hence all three labels at cycle 1 are connected, and all other marker vertices connect to them. Triangle 123 has a literal triangle of vertices labeled zero, proving nonbipartiteness. Every nonmarker has a nonempty code, so every vertex connects by a matching to the marker graph. This establishes all desired restrictions.

Combining this modification with a maximizing \(\pi\) proves the stated theorem. No novelty or verified-problem count claim is made. The additional edits are harmless for the average but may overload a marker vertex in the maximum-per-vertex problem; this is precisely why the local central-band theorem remains open.

## Next mathematical obligation

At \(q>3/13\), exclude or construct full-support/near-full-support witnesses with all incident edit counts below the four-triple bottleneck. A sharper argument must retain cyclewise/vertexwise budgets; any proof based only on the sum of the incident costs on the witness support cannot exclude the full-support class. One promising route is to optimize the largest cycle minority-load sum, then use minority-vs-majority switch flexibility to distribute edit incidences within each triple. The concentration upgrade in section 4 controls the global score, not the least favorable cycle.
