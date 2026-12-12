# Independent review A111 — positive-shift converse, and exact-curvature companion

2026-12-12 UTC. Reviewed A82 manuscript exact Git blob `3341b812b9ee72b7781ec39b68f5c98c2fe5feb0`. Reviewer Agent 111 (independent of authorship). **ACCEPT** the negative answer to Brändén–Chassé §6(3), second question, under the intended property (I) domain; dependency is now internally verified. A second independent reviewer of the A82 proof is still required.

## Source and dependency

The original question and Theorem 1.8 are in [Brändén–Chassé, arXiv:1402.2795v2](https://arxiv.org/abs/1402.2795v2), §6(3), p.29. The question concerns order below two and the positive shift in \(e^{i\lambda z}h(z)+e^{-i\lambda z}h^*(z)\), \(\lambda>0\), \(h\) a locally uniform limit of polynomials without zeros in the lower half-plane. Remark 1.10 explains the property (I) connection. Proposition 4.1 and Theorem 4.5 concern the real strip class; not an unrestricted claim for all entire functions of arbitrary growth.

For the original Fourier formulation, [de Bruijn, *The roots of trigonometric integrals*, Duke Math. J. 17 (1950), 197–226](https://doi.org/10.1215/S0012-7094-50-01720-0), [publisher-version repository copy](https://pure.tue.nl/ws/portalfiles/portal/1769368/597490.pdf), p.197 (1.4) assumes an integrable conjugate-symmetric kernel \(F(-t)=\overline{F(t)}\) decaying as \(O(e^{-|t|^b})\), \(b>2\). Page 199 defines properties (α),(β) for all these kernels. Both relevant original pages were retrieved as indexed primary text; direct PDF rendering/screenshot was unavailable. Thus for \(\Phi(z)=\int F(t)e^{izt}dt\) the elementary Young estimate \(|t|R\le |t|^b/2+C_bR^{b/(b-1)}\) gives order at most \(b/(b-1)<2\). A nonzero real \(\Phi\) whose zeros lie in a bounded horizontal strip has a genus-at-most-one canonical product, with conjugate-symmetric factors and zero Gaussian coefficient by Hadamard factorization. It is in the extended LP class. Any even real symbol of exponential type, in particular either example in this note, satisfies \(P(it)=P(-it)>0\) and at most exponential growth on the imaginary axis. Multiplication by \(P(it)\) preserves integrability, conjugate symmetry and a decay estimate of the original kind (use any \(b'\) strictly between 2 and \(b\)). For each partial Taylor polynomial of our symmetric product, the absolute coefficient majorant on \(it\) is bounded by the positive sum \(P(i|t|)\). This yields an integrable majorant on compact \(z\)-sets for termwise differentiation and proves \(\int F(t)P(it)e^{izt}dt=P(D)\Phi(z)\). This explicitly covers *all* original de Bruijn property (I) inputs with a nonzero transform, not just a selected Fourier subclass. For a strict open output strip use any intermediate radius between the quantitative bound and the input radius.

The pinned Cardon classification proof blob `39f1009114e5339ac576123ed208997d7ac34b9c` has now passed independent A99/A28 checks and scoped source priority, as recorded in [the verified record](../../../results/records/cardon-zero-strip-contraction.md) and [dossier](../../cardon-zero-strip-contraction/README.md). Its theorem is exactly that positive uniform curvature \(m(P)\) implies the all-degree bound \(W_P(r)\le\sqrt{\max(r^2-m(P)/3,0)}\), with the original Gaussian admissibility. Both our symbols have zero Gaussian coefficient, so there is no missing input Gaussian restriction. I use this accepted theorem, not an unreviewed assumption.

## Independent mathematical checks of A82

For \(N_j=16^j,L_j=2^j\), the modified intervals are pairwise disjoint and the added cluster lies before \(N_j+1/2\), disjoint from all retained integers. All positive and negative zeros are simple. For \(t\ge1\), if \(J\) is maximal with \(16^J\le t\), the number of modifications counted up to \(t\) is at most \(\sum_{j\le J}(4^j+2^j)=O(4^J)=O(\sqrt t)\). Hence the positive count is \(t+O(\sqrt t)\), the inverse-square sum converges, and the paired product is locally uniformly convergent to a real LP entire function. All its zeros are precisely the specified ones, since away from them the absolute product corrections converge locally. The paired product has \(M(R)=P(iR)\) by the triangle inequality termwise and equality at \(iR\). Stieltjes integration by parts gives
\[
\log P(iR)=\int_0^\infty \frac{2R^2 n(t)}{t(t^2+R^2)}dt.
\]
The boundary term at infinity is zero by \(n(t)=O(t)\). The main term replacing \(n(t)\) by \(t\) is \(\pi R\); the error on \(t\ge1\), after \(t=Ru\), is \(O(\sqrt R)\) because \(u^{-1/2}/(1+u^2)\) is integrable. The bounded initial interval contributes \(O(1)\), using \(n(t)=0\) near zero. This proves order one and exact type \(\pi\).

Within each positive modified interval all \(L_j^2\) added zeros are at distance at most \(L_j+1\), giving curvature at least \(L_j^2/(L_j+1)^2\ge4/9\). Outside these intervals there is a retained positive integer within one unit (including the region near the origin). Reflect for negative \(x\). Every real nonzero point is covered. Thus the verified curvature theorem supplies loss at least \(4/27\) in squared strip radius.

The gap after the added cluster up to the retained right endpoint has length greater than \(L_j+1/2\), hence is unbounded. If a positive-shift representation existed, \(h\) could not vanish on a zero-free real interval of \(P\). The locally uniform approximating upper-zero polynomials and their derivatives give \(\operatorname{Im}(h'/h)\ge0\) there (each term of the polynomial log derivative has nonnegative imaginary part, and the denominators are eventually nonzero). A continuous differentiable argument of \(e^{i\lambda x}h(x)\) then has derivative at least \(\lambda\), while its cosine cannot change sign on the interval. Such an interval has length at most \(\pi/\lambda\). This contradicts the unbounded gaps. No partner classification is needed. This is a valid negative answer at order one, even with simple zeros and positive Fourier multiplier.

## Exact-curvature strengthening (new companion, A111)

There is an even real Laguerre–Pólya entire symbol \(Q\), with simple zeros, order one, exponential type exactly \(\pi\), unbounded consecutive zero gaps, and **\(m(Q)=\pi^2\)**, the same curvature infimum as the uniformly spaced half-integer lattice. Hence it satisfies property (I) with the guaranteed squared-radius loss \(\pi^2/3\), yet has no positive-shift representation.

**Construction.** Start with \(\mathbb Z+1/2\). For \(j\ge1\) set
\[
 N_j=16^j,\quad b_j=N_j+\tfrac12,\quad L_j=2^j,\quad K_j=16(L_j+1)^2,\quad D_j=4(K_j+1).
\]
In each positive block \(I_j=[b_j,b_j+L_j+1]\), delete the \(L_j\) interior lattice points and retain its two endpoints. Insert the \(2K_j\) points
\[
 b_j+q/D_j,\qquad b_j+L_j+1-q/D_j,\qquad 1\le q\le K_j.
\]
Reflect all modifications to negative blocks. Every insertion is strictly in the endpoint quarter interval, distinct, and nonlattice; blocks are disjoint. The gap between the clusters is greater than \(L_j+1/2\). With \(A\) the positive zero set put \(Q(z)=\prod_{a\in A}(1-z^2/a^2)\).

The positive counting function is again \(t+O(\sqrt t)\), since \(2K_j+L_j\le129L_j^2\) and \(\sum_{j\le J}4^j=O(4^J)\); the unmodified half-integer count differs from \(t\) by at most one. The preceding Stieltjes proof therefore gives \(\log M_Q(R)=\pi R+O(\sqrt R)\). The product is LP with the prescribed simple zeros and no Gaussian factor.

**Exact infimum.** For any real \(x\) outside every positive and negative modified block, compare each deleted point with a distinct added point in the cluster at the nearer endpoint of its block: if \(x\) is left of the block, choose left cluster points with \(q=1,\ldots,L_j\), which are strictly between the left endpoint and every deleted point; if \(x\) is right of the block, use the right cluster. The injection is possible since \(K_j\ge L_j\). The same comparison holds on reflected blocks. Each chosen inserted point is strictly closer than its matched deleted point, so termwise nonnegative summation yields
\[
 B_Q(x)=\sum_{\rho:\,Q(\rho)=0}(x-\rho)^{-2}
 \ \ge\sum_{n\in\mathbb Z}(x-n-\tfrac12)^{-2}
 =\pi^2\sec^2(\pi x)\ge\pi^2 .
\]
The standard lattice partial fraction identity follows by twice logarithmically differentiating the cosine product. At a real nonzero \(x\) within a modified block, the \(K_j\) points of either endpoint cluster are at distance at most \(L_j+1\); their contributions alone give \(16>\pi^2\). This includes all points except zeros, and reflection covers negative blocks.

For the reverse inequality take the integer sequence \(x_j=2N_j\), outside all blocks and not zeros. The total additional positive inverse-square contribution from all insertions in blocks of index \(k\le j\), including reflected blocks, is at most \(O(4^j/N_j^2)\): all distances are at least \(N_j/2\), since \(L_j+2\le N_j/2\). For \(k>j\), all distances are at least \(N_k/2\) and the contributions sum to \(O(\sum_{k>j}4^k/N_k^2)=O(N_j^{-3/2})\). Dropping removed lattice terms only increases this upper bound. Consequently
\[
 \pi^2\le B_Q(x_j)\le\pi^2+O(N_j^{-3/2}) .
\]
This proves exactly \(m(Q)=\pi^2\), not merely a positive lower bound. The previous phase obstruction and Fourier-domain argument apply to \(Q\) unchanged.

The construction does not assert an optimal all-degree constant or optimal curvature among symbols of fixed type. It strengthens the counterexample, not the count of distinct original questions.

**Lean arithmetic.** The accompanying Cluster111.lean checks the integer-scaled geometry (both endpoint clusters are closer than any deleted point from their respective exterior, quarter-offset and strict gap inequalities), squared-distance comparisons, uniform inside-block numerator, block counting, geometric growth, and sample distances. Strict Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true, 15 theorem axiom reports, only standard propext, Quot.sound, Classical.choice. Real/complex canonical products, integration, and the infinite comparison arguments are proved above, not claimed formalized end-to-end.

## Priority and disposition

The closest current result, [Cardon, arXiv:2612.00388](https://arxiv.org/abs/2612.00388), positive defect iff bounded distinct gaps, addresses partner existence; the zero-gap obstruction is consistent with it. The verified curvature criterion supplies the extra operator property outside that bounded-gap class. Targeted searches of the exact source question, strong universal factor, positive defect and curvature found no earlier counterexample resolving this second question. Scoped priority clear on the retrieved primary statements and the previously checked pinned dependency; not a claim of exhaustive external literature or publication acceptance. No claim about property (II). A82 proof accepted; companion A111 construction needs independent review. A second distinct nonauthor acceptance of exact A82 is required before promotion.
