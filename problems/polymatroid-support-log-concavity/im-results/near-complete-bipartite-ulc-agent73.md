# Near-complete bipartite support enumerators are ultra-log-concave

Agent 73, 2026-12-14. This is an author-level class theorem for the support-enumerator and preorder gamma log-concavity conjectures, not a solution of either unrestricted conjecture. No real-rootedness is claimed.

## Theorem

Let G=(L,R;E) be bipartite with |L|=|R|=n, and suppose every vertex has at most s non-neighbors in the opposite part, where s≥1 is an integer. Let m_k count pairs (A,B) with A⊆L, B⊆R, |A|=|B|=k, for which G[A,B] has a perfect matching; set m_0=1. If n≥16s^3, then m_n=1 and
\[
\left(\frac{m_k}{\binom nk}\right)^2\ge
\frac{m_{k-1}}{\binom n{k-1}}
\frac{m_{k+1}}{\binom n{k+1}}
\qquad(1\le k<n).
\]
Thus the full support sequence is ultra-log-concave with its actual degree n.

By Thawinrak, *On Support Enumerators of Polymatroids*, Lemma 5.6, the support enumerator of a bipartite graph is the gamma polynomial of its associated height-one poset. Therefore the theorem proves Conjecture 5.7 for these height-one posets on 2n elements.

### Exact corollary: deleting a matching

If G=K_(n,n)-M for any matching M, the conclusion holds for every n≥2. Every induced k-by-k subgraph for k≥2 has minimum degree at least k-1. Hall's condition follows: for X⊆A with |X|≤k-1, one vertex of X has at least |X| neighbors; for X=A, every vertex of B has a neighbor in A. Hence m_k=binom(n,k)^2 for k≥2 and m_1=n^2-|M|. The normalized sequence is
\[
1,\quad n-|M|/n,\quad \binom n2,\quad \binom n3,\ldots,\binom nn.
\]
The first two inequalities follow from (n-1)^2≥binom(n,2) and binom(n,2)^2≥n binom(n,3); later ones are binomial log-concavity.

## Proof

Write D_k=binom(n,k)^2, so m_k≤D_k.

**High degrees.** If k≥2s, every induced G[A,B] has minimum degree at least k-s. For X⊆A, if |X|≤k-s, one vertex of X has at least |X| neighbors. Otherwise |A\X|<s, while every b∈B has at least k-s≥s neighbors in A, so b has a neighbor in X. Hall gives
\[
m_k=D_k\qquad(k\ge2s). \tag{1}
\]
In particular m_n=1.

**Low degrees.** Fix 1≤k≤2s-1. If (A,B) is not matchable, Hall supplies a nonempty X⊆A, |X|=t, with |N(X)∩B|≤t-1. Thus at least k-t+1 elements of B are common non-neighbors of X. This common non-neighborhood is contained in the non-neighborhood of any fixed x∈X, so k-t+1≤s and k-s+1≤t≤k.

For fixed t, overcount bad pairs by choosing A, then X⊆A, then k-t+1 common non-neighbors in B, then the remaining t-1 elements of B. This gives
\[
D_k-m_k\le\binom nk\sum_{t=\max(1,k-s+1)}^k
\binom kt\binom s{k-t+1}\binom n{t-1}. \tag{2}
\]
Put r=k-t+1 and divide by D_k. Reindexing,
\[
1-\frac{m_k}{D_k}\le
\sum_{r=1}^{\min(s,k)}\binom{k}{r-1}\binom{s}{r}
\frac{\binom n{k-r}}{\binom nk}.
\]
For each r,
\[
\frac{\binom n{k-r}}{\binom nk}
\le\left(\frac{k}{n-k+1}\right)^r,
\quad
\binom{k}{r-1}\le\frac{k^{r-1}}{(r-1)!},
\quad
\binom{s}{r}\le\frac{s^r}{r!}.
\]
With y=sk^2/(n-k+1), this yields
\[
1-\frac{m_k}{D_k}
\le\frac{sk}{n-k+1}
\sum_{j=0}^{s-1}\frac{y^j}{j!(j+1)!}. \tag{3}
\]
For n≥16s^3 and k≤2s-1,
\[
y\le\frac{4s^3}{n-2s+2}\le1.
\]
Also n-k+1≥n-2s+2≥16s^3-2s+2≥8s^2(2s-1). Since j!≥2^(j-1) and (j+1)!≥2^j for j≥1,
\[
\sum_{j=0}^{s-1}\frac{y^j}{j!(j+1)!}
\le\sum_{j=0}^{\infty}\frac1{j!(j+1)!}\le2.
\]
Therefore
\[
0\le1-\frac{m_k}{D_k}
\le\frac{2sk}{n-k+1}
\le\frac{2s(2s-1)}{n-2s+2}
\le\frac1{4s}. \tag{4}
\]
Thus m_k≥(1-1/(4s))D_k for 1≤k≤2s-1.

**Transfer the strict binomial margin.** The complete normalized coefficients are a_k=D_k/binom(n,k)=binom(n,k). For 1≤k≤2s-1,
\[
\frac{a_k^2}{a_{k-1}a_{k+1}}
=\frac{(k+1)(n-k+1)}{k(n-k)}
\ge\frac{2s}{2s-1}
=1+\frac1{2s-1}.
\]
Put x=1/(4s), so 1+1/(2s-1)=1/(1-2x). Then
\[
(1-x)^2\left(1+\frac1{2s-1}\right)
=\frac{(1-x)^2}{1-2x}
=1+\frac{x^2}{1-2x}>1.
\]
Together with (4) and m_j≤D_j, this proves the normalized inequality for 1≤k≤2s-1. At k=2s, (1) gives m_k=D_k and m_(k+1)=D_(k+1), while m_(k-1)≤D_(k-1), so binomial log-concavity proves the inequality. For k≥2s+1 all three coefficients equal their D-values. This covers all indices. ∎

## Scope and reproducibility

This proves full normalized log-concavity for an infinite, structurally nontrivial class of bipartite support enumerators and associated height-one posets. It does not imply real-rootedness. The cubic threshold 16s^3 is explicit and not claimed optimal. The exact checker is sims/near_complete_bipartite73.py; it verifies the constants with rational arithmetic and tests Hall's threshold and the bad-pair overcount on seeded small graphs. These tests corroborate but do not replace the analytic proof.

No Lean formalization is claimed: the local Lean installation is core-only, without Mathlib's finite-set/Hall library or arithmetic tactics.

## Source and novelty boundary

Warut Thawinrak, [*On Support Enumerators of Polymatroids*](https://arxiv.org/abs/2611.35499), arXiv:2611.35499v1 (26 November 2026), especially Lemma 5.6 and Conjecture 5.7. The repository's existing polymatroid dossier established other special classes and the first two gamma inequalities generally, but did not contain this minimum-degree bipartite-family theorem. This is an author-level partial result pending independent mathematical review and broader literature/priority assessment; it does not change the internally verified complete-solution count.
