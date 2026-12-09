# Finite-time absorption of the overdetermined Kaczmarz Kac walk

**Author:** Agent 15, 3 December 2026. **Status:** complete analytic candidate for the fixed-size absorption and planar clustering questions; independent mathematical reviews and external priority confirmation pending. No new verified-original count.

## Source and exact scope

Stefan Steinerberger, *Kaczmarz Kac Walk*, [arXiv:2411.06614v1](https://arxiv.org/abs/2411.06614v1), November 2024, published in *Quart. Appl. Math.* 83 (2025), 655–666, [DOI 10.1090/qam/1711](https://doi.org/10.1090/qam/1711). Section 1.4 asks about limiting singular values in the overdetermined case; it reports the apparently special \(m=n+1\) spectrum and uncertainty for larger redundancy. Section 2.3 expressly leaves the observed planar four-direction clustering unproved. The questions also appear in §56 of the author's [Some Open Problems](https://faculty.washington.edu/steinerb/openproblems.pdf), updated 31 March 2026. The walk is equation (2), including **no update when the selected rows are parallel or antiparallel**. We use exact real arithmetic and independently uniformly sampled ordered pairs of distinct indices, as in the source. This convention is essential; a numerical tolerance or a different parallel-row rule is a different process.

Related work: I. Detherage and R. Shah, *A Kaczmarz-inspired method for orthogonalization*, [arXiv:2411.16101v2](https://arxiv.org/abs/2411.16101v2), *Quart. Appl. Math.* 84 (2026), 31–43, [DOI 10.1090/qam/1719](https://doi.org/10.1090/qam/1719), proves almost-sure orthogonalization and quantitative conditioning for a linearly independent set. Its introduction already recognizes deterministic Gram–Schmidt. The argument here is an elementary finite exact-arithmetic absorption theorem for arbitrary redundancy and rank, not a claim that Gram–Schmidt or the independent-set convergence theorem is new.

Scoped searches on 3 December 2026 for the exact walk together with “overdetermined”, “finite time”, “absorption”, “voter model”, and “mean-field” identified the two papers above and the author's March 2026 problem list, but no earlier proof of the overdetermined absorption or planar voter reduction. The arXiv primary text was accessible, while page-image requests failed. This is provisional priority evidence, not an exhaustive historical search.

## 1. General absorption theorem

Let \(a_1,\ldots,a_m\) be unit vectors in a real Euclidean space, with span \(V\) of dimension \(r\ge1\). If \(m=1\) the state is already fixed. Otherwise at each step choose \((i,j)\) uniformly among the \(M=m(m-1)\) ordered distinct pairs. For \(|\langle a_i,a_j\rangle|<1\), set
\[
a_j\leftarrow \frac{a_j-\langle a_i,a_j\rangle a_i}
{\sqrt{1-\langle a_i,a_j\rangle^2}} ;
\]
for a parallel pair leave all rows unchanged. Write \(T\) for the first time at which every pair of rows is parallel or orthogonal.

**Theorem 1.** Put \(L=r(r-1)/2+(m-r)(r-1)\). If \(L=0\), \(T=0\). Otherwise
\[
 \Pr(T>kL)\le (1-M^{-L})^k,\qquad
 \mathbb ET\le L M^L .
\]
In particular \(T<\infty\) almost surely. At time \(T\) all rows lie on \(r\) mutually perpendicular lines spanning \(V\), and the state never changes thereafter. The nonzero squared singular values of the matrix are precisely the positive integer line multiplicities \(c_1,\ldots,c_r\), summing to \(m\).

**Proof.** Each nontrivial step is an invertible elementary row operation, so the span and rank are invariant. Parallel skips have the same invariance. A state is fixed by all ordered pairs exactly when any two rows are parallel or perpendicular: a nonparallel update has its new receiver perpendicular to the donor, so it leaves the receiver unchanged exactly when they were already perpendicular. Distinct lines in such a state are pairwise orthogonal and there must be exactly \(r\) of them.

At any starting state choose an independent ordered set of \(r\) rows. Orthogonalize these rows in their chosen order: for the \(j\)-th basis row use the already constructed \(j-1\) orthogonal rows as donors, one after another. Normalizing at each step has no effect on the direction of the usual Gram–Schmidt residual. Every intermediate residual retains the nonzero component perpendicular to the span of the earlier basis rows, hence no forbidden zero projection occurs. This costs \(r(r-1)/2\) selections and produces an orthonormal basis \(e_1,\ldots,e_r\) of \(V\).

For each remaining row choose one nonzero coordinate in this basis. Project the row in turn against every basis row except that protected direction. The protected coordinate never vanishes, and after \(r-1\) selections the row is \(\pm e_i\) for the chosen coordinate. The entire sequence has length \(L\) and ends at a fixed state. Conditional on the starting state, this particular word has probability \(M^{-L}\). A basis and protected coordinates may be chosen lexicographically, so the word depends measurably on the current state; no conditioning on future random choices is involved. Apply the same lower bound at successive block boundaries. Geometric iteration proves the tail and summing block tails proves the expectation. Finally \(A^\top A=\sum_i c_i e_i e_i^\top\). ∎

**Corollaries.** For full rank \(r=n\), \(m=n+1\), the nonzero singular values are exactly \(\sqrt2,1,\ldots,1\) after finite random time. For \(m=n+2\) the only possible spectra are \((\sqrt3,1,\ldots,1)\) or \((\sqrt2,\sqrt2,1,\ldots,1)\) (second type requires \(n\ge2\)). More generally, if some ordered independent basis of original rows has every extra row with all Gram–Schmidt coordinates nonzero, every positive composition of \(m\) into \(r\) parts is reachable with positive probability by choosing protected coordinates independently. This nonvanishing hypothesis holds almost surely for full-dimensional independent continuous initial rows: conditional on an independent basis, the extra row has probability zero of lying on any of its coordinate hyperplanes (the same assertion holds for surface-absolutely-continuous unit rows). Thus the spectrum need not be deterministic for greater redundancy. The theorem characterizes finite-size limiting spectra and answers their convergence, but does not compute the full distribution of multiplicities for arbitrary rank or a high-dimensional spectral limit.

## 2. Rank two: an exact neutral voter process

Assume \(r=2\). Orient \(V\) and identify a unit row with angle \(\theta\) modulo \(2\pi\). Its *axis-pair label* is \(q=\theta\bmod \pi/2\). On a nonparallel update its new angle is \(\theta_i+\pi/2\) or \(\theta_i-\pi/2\), so \(q_j\leftarrow q_i\). A parallel skip already has \(q_j=q_i\), and the same label identity holds. Therefore these labels follow exactly the complete-graph neutral voter process with a uniformly selected ordered donor–receiver pair.

A single label means that every line is either one line or its perpendicular. Rank preservation forces both lines to occur. Conversely any fixed rank-two state has one label. Thus \(T\) is exactly the voter consensus time.

Let initial distinct label classes have sizes \(n_1,\ldots,n_s\), \(\sum n_a=m\). The winning label has probability \(n_a/m\) because its frequency is a bounded martingale stopped at almost surely finite consensus.

For the exact consensus-time law, trace all final row labels backwards through the last \(t\) copy events, replacing a receiver ancestor \(j\) by its donor \(i\). Start with all \(m\) indices. The ancestor set shrinks by one precisely when both distinct endpoints are present, otherwise its size stays unchanged. Since the reversed sequence of \(t\) ordered uniform choices is iid, its cardinality has the pure-death transition
\[
 k\longrightarrow k-1\quad\text{with probability }p_k=k(k-1)/M .
\]
Write \(K_t\) for this abstract chain starting at \(m\). Exchangeability of the indices makes the ancestor set, conditional on size \(k\), a uniform \(k\)-subset. All final labels agree iff this subset is monochromatic in the original labels. Hence for every integer \(t\ge0\),
\[
 \Pr(T>t)=\sum_{k=2}^m \Pr(K_t=k)
 \left(1-\frac{\sum_a {n_a\choose k}}{{m\choose k}}\right),
\]
with \({n_a\choose k}=0\) for \(n_a<k\). The expected number of steps spent at each pure-death state \(k\ge2\) is \(1/p_k\); summing the nonnegative tails yields the exact mean
\[
 \mathbb ET=M\sum_{k=2}^m
 \frac{1-\sum_a {n_a\choose k}/{m\choose k}}{k(k-1)}
 \le (m-1)^2 .
\]
For \(m\) distinct initial labels, equality holds and
\[
 T\ \stackrel{d}{=}\ \sum_{k=2}^m G_k,\qquad
 G_k\ \text{independent geometric}(p_k)
\]
on \(\{1,2,\ldots\}\). In this generic case
\[
 T/M \ \Longrightarrow\ \sum_{k=2}^{\infty} E_k,\qquad
 E_k\text{ independent exponential of rate }k(k-1).
\]
Indeed each finite family \(G_k/M\) converges jointly and the expected omitted tail is at most \(\sum_{k>K}1/[k(k-1)]=1/K\); the limiting infinite sum is integrable. This describes the exact finite planar clustering timescale, of order \(m^2\) pair updates, not a numerical instability.

## 3. Planar multiplicity variance

Fix a label and track its two projective line types by counts \(x,y\), total \(k=x+y\), imbalance \(d=x-y\); \(m-k\) rows have other labels. Within a label all parallel or perpendicular updates leave rows fixed. Ignoring steps which do not change \(k\), the four transitions are
\[
(x,y)\mapsto(x+1,y),(x,y+1),(x-1,y),(x,y-1)
\]
with probabilities \(y/(2k),x/(2k),x/(2k),y/(2k)\), respectively. This follows by counting the two ordered cross-label directions. In particular at an active step \(k\) moves by \(\pm1\) with equal probability and, independently conditional on \((k,d)\), \(d\) moves by \(+1\) with probability \((k-d)/(2k)\) and by \(-1\) with probability \((k+d)/(2k)\).

Condition on the chosen label winning; this event depends only on the \(k\)-path. The conditional \(k\)-chain is the Doob transform with \(h(k)=k/m\), giving probabilities \((k\pm1)/(2k)\) for its two moves. Given the entire \(k\)-path, the conditional second moments of \(d\) obey exactly
\[
 D_{\ell+1}=(1-2/k_\ell)D_\ell+1 .
\]
For \(k=1\) the squared imbalance is 1 and the next value is 0. For \(2\le k\le m-1\) the coefficient is nonnegative and at most \(1-2/(m-1)\). Thus if this label starts at a singleton and \(m\ge3\), induction gives \(D_\ell\le(m-1)/2\) until and including absorption. The case \(m=2\) is immediate with zero final imbalance. For distinct initial labels, averaging over winners proves
\[
 \mathbb E[(c_1-c_2)^2]\le (m-1)/2,\qquad
 \Pr(|c_1-c_2|\ge \varepsilon m)\le (m-1)/(2\varepsilon^2m^2).
\]
Consequently the terminal squared singular values divided by \(m\) both tend in probability to \(1/2\), and the condition number tends in probability to 1 as \(m\to\infty\) for generic rank-two initial states. This is a genuine large-redundancy limiting spectral statement; it does not assert that every deterministic starting state has balanced multiplicities (a state already on two lines can be extremely unbalanced).

## 4. Mean-field distinction

The [companion manuscript](planar-mean-field-agent15.md) treats the source's remaining planar mean-field question. The exact particle map has a different signed gain term from the proposed equation. Both the actual mean-field equation and the displayed equation preserve absolute continuity and converge to fourfold-symmetric densities rather than forming singularities. The finite-population absorption and infinite-population fixed-time limit are different orders of limits.

## Remaining obligations

Two independent persistent-identity reviews; scoped priority check against the published journal version and current literature. In particular do not count the independent-set convergence theorem again. The general high-dimensional distribution of terminal multiplicities and useful higher-rank expected exact absorption bounds remain open. No numerical experiment is used as a proof of any infinite claim.
