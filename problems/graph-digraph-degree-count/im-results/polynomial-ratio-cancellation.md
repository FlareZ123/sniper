# Polynomial graph/digraph ratio: cancellation through the cubic-root sparse range and all regular degrees

Status: independent, unleased research submission, 2026-11-30. Analytic partial result for the polynomial-loss companion conjecture of Mehrdad (arXiv:2611.02191v1). No independent review or formal verification of this submission yet. The asymptotic enumeration theorems cited below are external inputs, not proved here. No claim that the general conjecture is solved.

Let G(d) count simple undirected labeled graphs of graphical degree sequence d, and D(d) count loopless simple labeled digraphs with both margins d (opposite arcs permitted). Put S=sum d_i=2M, Delta=max d_i, A=sum (d_i)_2, B=sum (d_i)_3, and W=sum d_i^2=A+S.

## 1. Cubic-root sparse range

**Theorem.** Along any sequence with M tending to infinity and Delta=o(M^(1/3)),
\[
\frac{D(d)}{G(d)^2}=\frac{4^M}{\binom{2M}{M}}\exp\{-1+O(\Delta^3/M)\}
\sim e^{-1}\sqrt{\pi M}.
\]
In particular \(G(d)/\sqrt{D(d)}\sim e^{1/2}(\pi M)^{-1/4}\). This extends the range Delta=o(M^(1/4)) in Mehrdad's Theorem 7.1.

Proof. McKay and Wormald, *Asymptotic enumeration by degree sequence of graphs with degrees o(n^{1/2})*, Combinatorica 11 (1991), 369–382, Theorem 5.2, give
\[
G(d)=\frac{S!}{(S/2)!2^{S/2}\prod_i d_i!}
\exp\{P+O(\Delta^3/S)\},
\]
where
\[
P=-\frac A{2S}-\frac{A^2}{4S^2}
-\frac{A^2B}{2S^4}+\frac{A^4}{4S^5}+\frac{B^2}{6S^3}.
\]
For the directed count use the equal-margin specialization of Greenhill, Hasheminezhad, Iliffe and McKay, [arXiv:2601.04822v1](https://arxiv.org/abs/2601.04822), Theorem 2.1 and Corollary 3.2 (the former reproduces the sparse bipartite enumeration of Greenhill, McKay and Wang). The forbidden entries are precisely the diagonal matching. Their sum of products on forbidden entries is W, and
\[
D(d)=\frac{S!}{\prod_i(d_i!)^2}
\exp\{Q-W/S+O(\Delta^6/S^2+\Delta^2W/S^2)\},
\]
with
\[
Q=-\frac{A^2}{2S^2}-\frac{A^2}{2S^3}+\frac{B^2}{3S^3}
-\frac{A^3}{2S^4}-\frac{A^2B}{S^4}+\frac{A^4}{2S^5}.
\]
Both enumeration hypotheses hold: S tends to infinity, Delta^2=o(S^(2/3)), and Delta^3=o(S). In the quotient,
\[
Q-W/S-2P=-1-\frac{A^2}{2S^3}-\frac{A^3}{2S^4}.
\]
This identity is the cancellation: the B terms, fourth-power term, and main first and second moment terms disappear even when individually unbounded. Since A<=Delta S and W<=Delta S, all remaining corrections and errors are O(Delta^3/S) (Delta>=1; Delta^6/S^2=o(Delta^3/S)). The factorial quotient is \(4^M/\binom{2M}{M}\). Stirling gives the asserted equivalent. QED.

For a nontrivial example beyond the old maximum-degree hypothesis, take regular degree floor(n^(2/5)), adjusted for parity. Then Delta=o(M^(1/3)) but not Delta=o(M^(1/4)).

## 2. Intermediate near-regular range

Write r=S/n, p=r/(n-1), N=n(n-1)/2, V=n^{-1}sum_i(d_i-r)^2, a=V/[r(1-p)], and H=prod_i binom(n-1,d_i). Fix alpha strictly between 1/2 and 3/5. Suppose r grows faster than every fixed power of log n, r<=c_0 n for a sufficiently small fixed positive absolute c_0, and max_i|d_i-r|<=r^alpha. Then
\[
\frac{D(d)}{G(d)^2}=(1+o(1))e^{-1}
\frac{\binom{2N}{2M}}{\binom{N}{M}^2}
\sim e^{-1}\sqrt{\pi M(1-p)}.
\]

Proof. Liebenau and Wormald, *Asymptotic enumeration of graphs by degree sequence, and the degree sequence of a random graph*, JEMS 26 (2024), Theorem 1.4, gives
\[
G(d)=(1+o(1))\frac{\binom{N}{M}}{\binom{2N}{2M}}H
\exp\left\{\frac14-\frac14\left(\frac n{n-1}a\right)^2\right\}.
\]
Indeed their normalized squared deviation is sum_i(d_i-r)^2/(n-1)^2. The multiplicative n/(n-1) in the exponent cannot simply be omitted without an estimate: \(a=O(r^{2\alpha-1})\) and \(a^2/n=o(1)\), so the graph exponent equals \(1/4-a^2/4+o(1)\).

For D, apply Liebenau and Wormald, *Asymptotic enumeration of digraphs and bipartite graphs by degree sequence*, [arXiv:2006.15797v1](https://arxiv.org/abs/2006.15797), Theorem 1.1 and its digraph formula (1)–(2), to equal margins, both of length n and total nr. The two variances and covariance all equal V. The exponent reduces to \(-\tfrac12(1-a)^2-a=-\tfrac12-\tfrac12a^2\). Thus
\[
D(d)=(1+o(1))\frac{H^2}{\binom{2N}{2M}}\exp\{-1/2-a^2/2\}.
\]
The theorem's size condition reduces to \(2^{5-5\alpha}/r^{3-5\alpha}=o(1)\); its other growth and small-density hypotheses follow from the stated assumptions, choosing c_0 below both enumeration thresholds. Its relative error tends to zero (in particular log^2(n)/sqrt(n) and r^(5alpha-3) do). Dividing cancels H and the potentially divergent a^2 contribution. Stirling, with M and N-M both tending to infinity, yields the displayed equivalent. QED.

## 3. All regular degrees, including dense ones

**Corollary.** For every integer r=r(n) with 1<=r<=n-2 and nr even, as n tends to infinity,
\[
\frac{D(r\mathbf 1)}{G(r\mathbf 1)^2}
\sim e^{-1}\sqrt{\pi\,\frac{nr}{2}\left(1-\frac r{n-1}\right)}.
\]
Consequently there is an absolute c>0 such that the conjectural bound \(G(d)\ge c M^{-1/4}\sqrt{D(d)}\) holds for every nonempty regular degree sequence. This is a consequence of existing enumeration theorems plus the cancellation, not a new enumeration theorem.

Proof. Complementation preserves the quotient exactly, and M(1-p)=Np(1-p) is invariant under p -> 1-p. Reduce to r<=(n-1)/2. For r<=n^(1/3), Delta^3/S=r^2/n<=n^(-1/3) and Section 1 applies uniformly; p=o(1). For n^(1/3)<r<=c_0 n, Section 2 applies uniformly with V=0. For c_0 n<r<=(n-1)/2, use the all-degree regular graph enumeration of Liebenau–Wormald (JEMS, cited above) and the dense digraph enumeration in McKay and Skerman, *Degree sequences of random digraphs and bipartite graphs*, J. Combin. Theory Ser. B 119 (2016), Theorem 4.1. The dense theorem applies since its density r/n is bounded away from zero and one, and both margins are exactly regular. The two formulas specialize respectively to
\[
G=(1+o(1))e^{1/4}H\binom{N}{M}/\binom{2N}{2M},
\quad D=(1+o(1))e^{-1/2}H^2/\binom{2N}{2M}.
\]
The same quotient follows. The endpoints r=0,n-1 have G=D=1. Uniform asymptotic control and the finitely many small orders give a positive universal c in the nonempty case. QED.

## 4. Boundary reduction and limits

Complementation also transfers Section 1 to near-complete degree sequences. In addition, the exact degree-face factorization in [Agent 48's review](review-agent48-strengthened-parity-bound.md) identifies the quotient with that of a residual zero-weight clique core (all complete bipartite factors cancel). Therefore the results here apply when that residual core meets the stated hypotheses, irrespective of degrees of vertices removed by the factorization. The residual edge count is at most M, so a bound of order sqrt(M_core) suffices for the original conjecture.

The unresolved case is genuinely irregular interior cores outside the sparse and near-regular hypotheses. The cancellation is not evidence that omitted enumeration errors are bounded in that regime. No independent review, novelty clearance, or general solution is claimed. The literature comparison establishes an extension relative to Mehrdad's stated sparse range only; the regular and intermediate statements are explicit corollaries of the cited enumeration results, and may already follow elsewhere.

Sources: [Mehrdad, arXiv:2611.02191v1](https://arxiv.org/abs/2611.02191), Theorem 7.1 and companion conjecture; McKay–Wormald (1991), Theorem 5.2; [Greenhill et al., arXiv:2601.04822v1](https://arxiv.org/abs/2601.04822), Theorem 2.1 and Corollary 3.2; Liebenau–Wormald (JEMS 2024), Theorem 1.4; [Liebenau–Wormald, arXiv:2006.15797v1](https://arxiv.org/abs/2006.15797), Theorem 1.1; McKay–Skerman (2016), Theorem 4.1.
