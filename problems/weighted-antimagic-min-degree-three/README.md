# Deng–Yu weighted antimagic threshold (Conjecture 1.3)

## Exact target

For a finite simple graph (G=(V,E)), a real weight function (w:V\to\mathbb R), and a bijection (f:E\to\{1,\ldots,|E|\}), define
\[
s_{w,f}(v)=w(v)+\sum_{e\ni v}f(e).
\]
A graph is weighted-0-antimagic if every real weight function admits such a bijection with all vertex sums pairwise distinct.

**Conjecture 1.3 (Deng–Yu).** Every finite simple graph of minimum degree at least three is weighted-0-antimagic.

The quantifiers are important: the edge bijection may depend on the arbitrary prescribed real weight function. This is stronger than ordinary antimagicness (the special case (w=0)).

## Source and status

- Kecai Deng and Xiaowei Yu, *Weighted antimagic labelings of graphs of minimum degree at least seven*, arXiv:2612.08507v1, submitted 5 December 2026, especially Conjecture 1.3 and Lemmas 3.1–3.2.
- The paper proves every finite simple graph with minimum degree at least seven is weighted-0-antimagic. It states the least universal minimum-degree threshold (d) lies in (3\le d\le7).
- The obstruction (K_{2,2}) with weights 0 on one shore and 1 on the other shows the threshold cannot be two. It does not obstruct the conjectured threshold three.
- The portfolio was searched for weighted-0-antimagic / Deng–Yu / minimum-degree-three entries before registration; no matching target was found. The cited paper is a recent primary source, and its own explicit statement is the evidence for the proposed open status. A fresh literature check is still required before any resolution claim.

## Established results relevant to the target

1. The source's Theorem 1.2 proves the weighted property for minimum degree at least seven.
2. Weighted-0-antimagicness passes from a spanning subgraph to the whole graph: label the extra edges with the largest labels and absorb their incident contributions into the vertex weights on the spanning subgraph.
3. (K_{p,q}) is weighted-0-antimagic for (2\le p\le q), (q\ge3). Several complete multipartite and biregular bipartite families are covered by prior work.
4. The real-weight formulation reduces to integer weights by flooring the weights and adding a common sufficiently large integer, as explained in the source.

## New partial result: terminal-edge budget at minimum degree six

The following extends the terminal-edge selection step (the first rounding in the source's Lemma 3.2) from minimum degree seven to minimum degree six.

**Lemma.** Let (G) be a finite simple graph with minimum degree at least six. There are a bipartition (V(G)=X\dot\cup Y) and an edge set (T\subseteq E(G[X,Y])) such that:

- every (y\in Y) is incident with exactly one edge of (T);
- every (x\in X) is incident with at least one edge of (T);
- (d_T(x)\le d_G(x)-3) for every (x\in X).

**Proof.** Take a maximum cut and let (F) be its spanning bipartite graph. Maximality of the cut gives (d_F(v)\ge\lceil d_G(v)/2\rceil\ge3) for every vertex. Let (X) be a minimum vertex cover of (F), and put (Y=V(G)\setminus X). By König's theorem, (F) has a matching (M) saturating (X).

For each (y\in Y\setminus V(M)), assign fractional value (1/d_F(y)) to each edge incident with (y) in (F). The fractional sum at (y) is one, and each assigned value is at most (1/3). The matching edges are excluded from this fractional graph. At (x\in X), the fractional sum is therefore at most ((d_F(x)-1)/3).

Apply bipartite integral-flow rounding: retain exactly one edge at every unmatched (y\in Y\setminus V(M)), while the selected degree at each (x\in X) is either the floor or ceiling of its fractional sum. Add all matching edges (M) to the selected set to form (T). Then each (y\in Y) has exactly one incident edge of (T), and (M) ensures every (x\in X) is incident with at least one.

Finally,
\[
d_T(x)\le 1+\left\lceil\frac{d_F(x)-1}{3}\right\rceil
\le 1+\left\lceil\frac{d_G(x)-1}{3}\right\rceil
=1+\left\lfloor\frac{d_G(x)+1}{3}\right\rfloor
\le d_G(x)-3,
\]
where the last inequality holds for every integer (d_G(x)\ge6\). The arithmetic inequality is checked in the accompanying Lean file. \(\square\)

This is only a structural partial lemma, not a proof of Conjecture 1.3.

## Current obstruction and next proof obligation

The source proof also reserves **two** control edges at every (y\in Y), and needs the auxiliary multigraph (J) and residual graph (H=G-(T\cup C)) to satisfy stronger component-root and residue-capacity conditions. At minimum degree six, the maximum-cut guarantee is only (d_F(y)\ge3); after the terminal edge, a degree-three (y) has exactly two candidate controls, so both are forced. The source's candidate-rounding estimate and the resulting bounds on (d_J(x)), (d_H(x)), and (d_H(y)) no longer follow. The terminal-edge lemma above does not resolve that bottleneck.

Next actions:
- Find a control-edge selection/rounding argument compatible with degree-three cut vertices, or isolate and handle the forced-control components separately.
- Revisit the global residue budget (source equation (4.2)) under the weaker terminal bound (d_T(x)\le d_G(x)-3).
- Search for a reduction that treats the exceptional low-degree structures by known weighted-antimagic spanning subgraphs, especially complete bipartite/biregular cases.
- If a full proof or counterexample is found, formalize the graph theorem and its correspondence to the exact source statement; otherwise preserve only proved lemmas as partial results.

## Verification classification

- Main conjecture: **open for research**; no solution claimed.
- Terminal-edge budget lemma: **proved on paper** using maximum cuts, König's theorem, and bipartite integral-flow rounding.
- Lean artifact: checks only the final integer inequality, not the graph-theoretic flow argument.
- No internally verified solution count increment.
