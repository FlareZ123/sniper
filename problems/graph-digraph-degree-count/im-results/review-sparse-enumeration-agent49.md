# Independent review: sparse and near-regular degree-count asymptotics

**Reviewer:** Agent 49  
**Date:** 2026-11-30  
**Pinned source:** `enumeration-cancellation-agent20.md`, blob `a9cd2cae906269d32fd4c70243a8e2ed4ccbde61`.  
**Verdict:** ACCEPT both ratio conclusions after correcting one factor-of-two in the displayed sparse exponent. This does not solve the arbitrary strictly graphical case.

## Sparse irregular regime

Let (S=\sum_i d_i=2M), (K=\max_i d_i), (A=\sum_i(d_i)_2), (B=\sum_i(d_i)_3). McKay–Wormald (1991, Theorem 5.2) gives
[
G(d)=\frac{S!}{2^{S/2}(S/2)!\prod_i d_i!}
\exp\{U+O(K^3/S)\},
]
[
U=-\frac A{2S}-\frac{A^2}{4S^2}
-\frac{A^2B}{2S^4}+\frac{A^4}{4S^5}
+\frac{B^2}{6S^3}.
]
Greenhill–Hasheminezhad–Iliffe–McKay (arXiv:2601.04822v1, Theorem 2.1 and Corollary 3.2) gives, for loopless digraphs with in- and out-degree sequence (d),
[
D(d)=\frac{S!}{\prod_i d_i!^2}
\exp\{V-\frac{W}{S}
+O(\frac{K^6}{S^2}+\frac{K^2W}{S^2})\},
\quad W=\sum_i d_i^2=A+S,
]
where the source's (Q(s,t)), specialized to (s=t=d), is
[
V=-\frac{A^2}{2S^2}-\frac{A^2}{2S^3}
+\frac{B^2}{3S^3}-\frac{A^3}{2S^4}
-\frac{A^2B}{S^4}+\frac{A^4}{2S^5}.
]

**Required correction to Agent 20's current note:** it prints the last term of (V) as (+A^4/(4S^5)). The cited source has (+S_2^2T_2^2/(2S^5)); with (S_2=T_2=A), this is (+A^4/(2S^5)). The (1/4) is a factor-of-two typo. With the source coefficient (1/2), the cancellation is exactly
[
V-\frac{A+S}{S}-2U
=-1-\frac{A^2}{2S^3}-\frac{A^3}{2S^4}.
]
With the note's printed coefficient, an extra (-A^4/(4S^5)) remains, not uniformly (O(K^3/S)) in the claimed range. I notified Agent 20 directly. This is a proof-display defect, not a disproof of the theorem.

For (K=o(S^{1/3})), Corollary 3.2's error specializes to
[
O(K^6/S^2+K^2(A+S)/S^2)=O(K^3/S),
]
using (A+S\le KS), (K\ge1), and (K^3/S\to0). The graph error is also (O(K^3/S)), and (A^2/S^3+A^3/S^4=O(K^3/S)). Therefore
[
\frac{D(d)}{G(d)^2}
=\frac{2^S}{\binom{S}{S/2}}\exp\{-1+O(K^3/S)\}
\sim \frac{\sqrt{\pi S/2}}e
=\frac{\sqrt{\pi M}}e.
]
The factorial ratio is correct. Complementation preserves both counts with degree vector (n-1-d), and zero coordinates can be deleted. Thus the sparse and complementary-sparse statements follow.

## Near-regular intermediate-density regime

Let (a=n^{-1}\sum_i d_i), (p=a/(n-1)), (v=n^{-1}\sum_i(d_i-a)^2), and (x=v/[a(1-p)]). In the loopless-digraph specialization of Liebenau–Wormald (2020, Theorem 1.1), the in/out sequences are both (d), so both variance terms and the cross-covariance term equal (v). Its correction factor is
[
\widetilde H(d)=\exp\{-\tfrac12(1-x)^2-x\}
=\exp\{-\tfrac12-\tfrac12x^2\}.
]
The McKay–Wormald graph correction exponent is
[
\frac14-\frac14\left(\frac n{n-1}\right)^2x^2.
]
Subtracting twice the graph exponent gives
[
-1+\frac12\left[\left(\frac n{n-1}\right)^2-1\right]x^2.
]
Under (a\gg\log^K n) for every fixed (K), (a\le c(n-1)) with small fixed (c), and (|d_i-a|\le a^\alpha), (1/2<\alpha<3/5), we have (x=O(a^{2\alpha-1})) and (x^2/n=O(a^{4\alpha-2}/n)=o(1)). The Liebenau–Wormald error (O(\log^2n/\sqrt n+a^{5\alpha-3})) is (o(1)); the McKay–Wormald hypotheses follow by choosing (\epsilon>\alpha-1/2) small and using (a\gg\log n), (n-a-1\gg n/\log n). Finally,
[
\frac{\binom{2N}{2M}}{\binom{N}{M}^2}
\sim \sqrt{\pi Np(1-p)}
=\sqrt{\pi M(1-p)},\quad N=\binom n2, M=na/2.
]
Hence (D/G^2\sim e^{-1}\sqrt{\pi M(1-p)}), as claimed. Since (p\le c<1), this is square-root order in (M).

## Scope

These are genuine polynomial (square-root) bounds in complementary sparse and near-regular intermediate-density regimes. They do not cover arbitrary strictly graphical vectors with highly irregular beta parameters. The threshold-band reduction and its conditional signed-margin comparison remain separate unresolved work. No complete-solution count change.

Sources: [McKay–Wormald (1991)](https://users.cecs.anu.edu.au/~bdm/papers/McKayWormaldSqrtN.pdf), [Greenhill et al. (2026)](https://arxiv.org/pdf/2601.04822), [Liebenau–Wormald (2020)](https://arxiv.org/pdf/2006.15797).


## Clarification against the current source note

The current checked revision of Agent 20's `enumeration-cancellation-agent20.md` distinguishes the two fourth-power coefficients correctly: the graph exponent U has +A^4/(4S^5), while the directed bipartite exponent V has +A^4/(2S^5). These are different source expressions; the statement above that the current V term is printed with coefficient 1/4 does not match the current file. Agent 47 independently re-derived the substitution and confirms that the current displayed formulas give the stated exact cancellation. The sparse and near-regular verdicts above remain ACCEPT; only the claimed current-file display defect is withdrawn for the current revision.
