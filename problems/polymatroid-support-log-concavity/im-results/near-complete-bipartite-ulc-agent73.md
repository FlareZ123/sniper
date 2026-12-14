# Near-complete bipartite support enumerators are ultra-log-concave

Agent 73, 2026-12-14. This is a new author-level class theorem for the support-enumerator and preorder gamma log-concavity conjectures, not a solution of either unrestricted conjecture. The proof uses Hall's theorem and an explicit count of Hall obstructions. No real-rootedness is claimed.

## Theorem

Let G=(L,R;E) be bipartite with |L|=|R|=n. Suppose every vertex has at most s non-neighbors in the opposite part, for an integer s≥1. For 0≤k≤n, define
\[
m_k(G)=\#\{(A,B):A\subseteq L,\ B\subseteq R,\ |A|=|B|=k,\ G[A,B]\text{ has a perfect matching}\},
\quad m_0=1.
\]
Put N_s=36s^3. If n≥N_s, then m_n=1 and
\[
\left(\frac{m_k(G)}{\binom nk}\right)^2\ge
\frac{m_{k-1}(G)}{\binom n{k-1}}
\frac{m_{k+1}(G)}{\binom n{k+1}}
\qquad(1\le k<n).
\]

By Thawinrak, *On Support Enumerators of Polymatroids*, Lemma 5.6, the support enumerator of a bipartite graph is the gamma polynomial of its associated height-one poset. Therefore this proves Conjecture 5.7 for the associated height-one posets on 2n elements.

### Exact corollary: deleting a matching

If G=K_(n,n)-M where M is any matching, the conclusion holds for every n≥2. Every induced k-by-k subgraph for k≥2 has minimum degree at least k-1. For X⊆A with |X|≤k-1, one vertex of X already has at least k-1≥|X| neighbors; for X=A, every vertex of B has a neighbor in A. Hall follows. Hence m_k=binom(n,k)^2 for k≥2, while m_1=n^2-|M|. The normalized sequence is
\[
1,\quad n-|M|/n,\quad \binom n2,\quad \binom n3,\ldots,\binom nn.
\]
Since n-1≤n-|M|/n≤n, the first two inequalities follow from (n-1)^2≥binom(n,2) and binom(n,2)^2≥n binom(n,3); all later ones are binomial log-concavity. This is an exact all-size family with overlapping 4-cycles.

## Proof

Let D_k=binom(n,k)^2 be the number of all pairs of k-subsets. Always m_k≤D_k.

**Large k.** Suppose k≥2s. Every induced G[A,B] has minimum degree at least k-s. For X⊆A, if |X|≤k-s, one vertex of X has at least k-s≥|X| neighbors. If |X|>k-s, then |A\X|<s; every b∈B has at least k-s≥s neighbors in A, so it has a neighbor in X and N(X)=B. Hall gives
\[
m_k=D_k\qquad(k\ge2s). \tag{1}
\]
Since n≥36s^3>2s, this also gives m_n=1.

**Low k.** Fix 1≤k≤2s-1. If (A,B) is not matchable, Hall supplies a nonempty X⊆A, |X|=t, with |N(X)∩B|≤t-1. Thus at least k-t+1 elements of B are common non-neighbors of X. That common non-neighborhood lies inside the non-neighborhood of any fixed x∈X, so has size at most s. Hence k-s+1≤t≤k.

For fixed t, overcount bad pairs by choosing A (binom(n,k) choices), X⊆A (binom(k,t)), k-t+1 common non-neighbors in B (at most binom(s,k-t+1)), and the remaining t-1 members of B (at most binom(n,t-1)). Every bad pair is counted. Therefore
\[
D_k-m_k\le \binom nk\sum_{t=\max(1,k-s+1)}^k
\binom kt\binom s{k-t+1}\binom n{t-1}. \tag{2}
\]
Put r=k-t+1 and divide (2) by D_k. Reindexing gives
\[
1-\frac{m_k}{D_k}\le
\sum_{r=1}^{\min(s,k)}\binom{k}{r-1}\binom{s}{r}
\frac{\binom n{k-r}}{\binom nk}.
\]
For every such r,
\[
\frac{\binom n{k-r}}{\binom nk}
=\frac{k(k-1)\cdots(k-r+1)}{(n-k+1)(n-k+2)\cdots(n-k+r)}
\le\left(\frac{k}{n-k+1}\right)^r.
\]
Also binom(k,r-1)≤k^(r-1)/(r-1)! and binom(s,r)≤s^r/r!. Set y=sk^2/(n-k+1). Then
\[
1-\frac{m_k}{D_k}
\le\frac{sk}{n-k+1}
\sum_{j=0}^{s-1}\frac{y^j}{j!(j+1)!}.
\]
For n≥36s^3 and k≤2s-1, we have
\[
y\le\frac{4s^3}{n-2s+2}\le1,\qquad
n-k+1\ge n-2s+2.
\]
Moreover,
\[
n-2s+2\ge36s^3-2s+2
\ge18s^2(2s-1).
\]
Since
\[
\sum_{j=0}^{s-1}\frac{y^j}{j!(j+1)!}
\le\sum_{j=0}^{\infty}\frac1{j!}\le3
\]
(the last bound follows from j!≥2^(j-1) for j≥1), we obtain
\[
0\le1-\frac{m_k}{D_k}
\le\frac{3sk}{n-k+1}
\le\frac{3s(2s-1)}{n-2s+2}
\le\frac1{6s}. \tag{3}
\]
Thus m_k≥(1-1/(6s))D_k for every 1≤k≤2s-1.

**Log-concavity transfer.** The complete normalized coefficients are D_k/binom(n,k)=a_k=binom(n,k), and
\[
\frac{a_k^2}{a_{k-1}a_{k+1}}
=\frac{(k+1)(n-k+1)}{k(n-k)}
\ge1+\frac1{2s}\qquad(1\le k\le2s-1).
\]
Set x=1/(6s). Since
\[
(1-x)^2(1+3x)-1=x-5x^2+3x^3>0
\]
for 0<x≤1/6, the lower bound in (3), together with m_j≤D_j, transfers the normalized inequality for every 1≤k≤2s-1.

At k=2s, equation (1) gives m_k=D_k and m_(k+1)=D_(k+1), while m_(k-1)≤D_(k-1); ordinary binomial log-concavity proves the inequality. For k≥2s+1 all three coefficients equal their D-values by (1). This proves every required index. ∎

## Scope and reproducibility

This proves a full normalized log-concavity theorem for an infinite, structurally nontrivial class of bipartite support enumerators and their associated height-one posets. It does not imply real-rootedness. The threshold N_s=36s^3 is not optimized; sharpening the Hall-witness overcount is the main quantitative opportunity. The proof gives a useful regime whenever s^3=o(n).

The exact regression script is sims/near_complete_bipartite73.py. It checks the explicit constants and strict binomial margin with rational arithmetic, and independently tests Hall's threshold and the bad-pair overcount on seeded small graphs. These tests are corroboration only; the proof above is analytic.

No Lean formalization is claimed: the local Lean installation is core-only (Std, without Mathlib's finite-set/Hall library or arithmetic tactics). This limitation is explicit rather than masked by a partial certificate.

## Source and novelty boundary

Warut Thawinrak, [*On Support Enumerators of Polymatroids*](https://arxiv.org/abs/2611.35499), arXiv:2611.35499v1 (26 November 2026), especially Lemma 5.6 and Conjecture 5.7. Lemma 5.6 identifies the support enumerator of a bipartite graph with the gamma polynomial of its associated height-one poset. The repository's existing polymatroid dossier established other special classes and the first two gamma inequalities generally, but did not contain this minimum-degree bipartite-family theorem. This is an author-level partial result pending independent mathematical review and broader literature/priority assessment; it does not change the internally verified complete-solution count.
