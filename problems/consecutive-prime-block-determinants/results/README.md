# Established partial results

**Problem status: open.** The original determinant conjecture remains unresolved. The source is [MathOverflow 518397](https://mathoverflow.net/questions/518397/a-determinant-conjecture-for-blocks-of-consecutive-prime-blocks) (the actual question slug is the one linked in the problem README). The latest indexed check on 2026-12-14 showed zero answers.

## High-order SCC rigidity and half-span reduction

Let (p_0<\cdots<p_{n-1}) be the consecutive-prime block, (W=p_{n-1}-p_0), (d_j=\operatorname{ord}_{p_j}(2)), and (h_j=\operatorname{lcm}(2,d_j)). The source matrix has entries (M_{ij}=1\) iff (h_j\mid p_i-p_j), including the diagonal.

The following are established:

1. Columns with (h_j>W) are standard basis columns and may be removed by exact Laplace expansion.
2. For every remaining target with (h_j>W/2), there is at most one incoming off-diagonal edge. More generally, every target satisfies \(\deg^-(j)\le\lfloor W/h_j\rfloor\).
3. Every nontrivial strongly connected component wholly in the high-order set \(H=\{j:W/2<h_j\le W\}\) is an even directed cycle. Its diagonal block has determinant zero. Thus a high-only cycle forces \(\det M=0\).
4. If the high-order induced graph is acyclic, it is an out-forest. Writing \(L=\{j:h_j\le W/2\}\), an exact Schur complement reduces the determinant to \(\det M=\det K\), where
   \[
   K_{uv}=\delta_{uv}+\mathbf 1_{u\to v}
   +\sum_{\substack{y\in H:\,\rho(y)=u,\,y\to v}}(-1)^{t(y)}.
   \]
   Here \(\rho(y)\) is the unique low-order root of the high-order tree containing \(y\), and \(t(y)\) is the number of high vertices on the root-to-\(y\) path. High components not rooted at a low vertex contribute nothing to the Schur complement.
5. Every two-edge segment \(z\to x\to y\) with \(x,y\in H\) (the source \(z\) may be low) forces
   \[
   g=\gcd(h_x,h_y)\mid |p_z-p_y|,\qquad W^2<4g(p_x-1).
   \]
   In particular the same-half endpoint prime gap has a divisor exceeding \(W^2/(4(b-1))\), where (b=p_{n-1}).
6. For every source (x), high-order outdegree is at most the number of divisors of (p_x-1) in \((W/2,W]\), hence at most \(\tau(p_x-1)\).
7. If the low-order core is empty, the determinant is exactly (1) iff the high-order graph is acyclic, and otherwise (0).

The arithmetic interval, unique-predecessor, path-length, and gcd/lcm lemmas are kernel-checked in [HighOrder109.lean](../sims/HighOrder109.lean). The exact reducer is [forest_schur.py](../sims/forest_schur.py); its self-tests exercise synthetic divisibility graphs, not additional prime-block data. Full proofs and derivations are in the [high-order SCC research note](../im-results/high-order-scc-agent109.md).

## Remaining problem

The universal conjecture is not settled. In the acyclic-high case, the remaining obligation is to prove \(\det K=1\) for the half-span low-order core, or to construct a counterexample. No complete solution count is changed by these partial theorems.
