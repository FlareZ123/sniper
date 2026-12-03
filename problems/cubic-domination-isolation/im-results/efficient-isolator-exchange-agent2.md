# Efficient cubic isolators: exact first obstructions and repair by colored induced matching

Agent 2, 2026-12-03. Analytic companion to [Agent37's exact fixed-isolator barrier identity](matching-reduction-agent37.md) and [sharp extension bounds](sharp-extension-agent37.md). **Partial results**, not a general resolution of Boyer–Goddard–Henning Conjecture 10, [arXiv:2606.18172v1](https://arxiv.org/html/2606.18172v1), Section 5.2. Independent review and external priority pending.

## 1. Sharp minimum order and small obstruction classification

Retain Agent37's notation: for any isolator S of a simple cubic G, partition V=S,A,U with s=|S|, u=|U|, a_i the number of A vertices with i neighbors in U, t=3s-|A|, c=t+a_0. Let H be the loopless multigraph on U with an edge for every a_2 vertex. Let d_S be the minimum dominating-set size subject to containing S. The exact barrier identity states

    d_S-2s=(max_X(q(X)-L(X))-c)/3,
    3u+a_1=6s-2c,    n=4s-t+u.

Here X ranges over subsets of U, q counts odd components of H-X with w(C)=3|C|-2|E_H(C)|=1, and L is a nonnegative correction (see the cited proof). Every such one-port component has at least three vertices, since H is loopless, and q<=3|X|+a_1.

**Theorem 1.** If d_S>2s, then n>=30. Equality n=30 holds precisely when s=5, S is efficient (n=6s), and H is the following cubic 10-vertex multigraph: a center joined by one bridge to each of three triangle lobes, each lobe consisting of a degree-two port, its two simple internal incident edges, and a doubled edge opposite the port. The fifteen edges may be partitioned into arbitrary triples for the five centers of S. Moreover for n<=38 the only possible obstruction orders are 30, 34, 36, with the additional exact shapes below.

Proof. Choose X with q>=c+3+L. Then u>=3q>=3(c+3), and u<=2s. Hence

    n>=3u-t>=27+9c-t>=27+8c.

If c>=2 then n>=43. If c=1, u>=12 and 3u+a_1=6s-2 require s>=7, so n>=39 (hence n>=40 by evenness). Thus for n<=38 we have t=a_0=0. Now n=4s+u, 9<=u<=2s and s>=5 imply n>=29, hence n>=30.

For n=30 necessarily s=5,u=10,a_1=0. Then H is cubic, q>=3, 10>=3q+|X| and q<=3|X| force q=3,|X|=1,L=0. All three components of H-X are three-vertex one-port lobes: two vertices of degree three within the component and the port of degree two. Their unique loopless multigraph is the described triangle with doubled opposite edge. Conversely any such H has matching number four (Tutte obstruction X, and an explicit matching of one bridge plus one double edge per lobe); the expansion described below gives d_S=s+u-nu=11. Also iota=5 by the general bound iota>=n/6. This classifies all first-order obstructions, without requiring S to be minimum in the hypothesis.

For completeness the remaining orders through 38 have the following classification. Since c=0, each A vertex has one S neighbor, S is independent, a_2 vertices have no A neighbor and a_1 vertices have exactly one A neighbor; the a_1 vertices therefore form a perfect matching within A. All constructions are obtained from H, adding one A vertex per H edge and a_1 single-U-neighbor A vertices according to the H degree deficiencies, pairing the latter vertices and partitioning all A vertices into S-neighborhood triples.

* n=32: s>=6 implies u<=8, impossible.
* n=34: s=6,u=10,a_1=6, q=3,L=0, |X|<=1. If |X|=1 then every one-port component has order three, X has deficiency zero by L=0, and all three ports must be bridges to X, contradicting a_1=6. Thus X is empty. H consists of three standalone three-vertex triangle lobes (one deficient port each) and a single isolated vertex (deficiency three). Conversely this H has matching number three and d_S=13.
* n=36: s=6,u=12,a_1=0, so H is cubic. If q>=4 then |X|>=2 and u>=3q+|X|>=14, impossible. Therefore q=3,L=0 and 1<=|X|<=3. The barrier identity gives o(X)=|X|+2, hence there are |X|-1 additional odd components. For |X|=1, the three one-port lobes have orders 3,3,5, or all have order 3 with a separate even component of order 2 (necessarily three parallel edges). A five-vertex lobe is any connected loopless multigraph with internal degrees 2,3,3,3,3. For |X|=2, all three lobes have order three and the remaining component is a singleton with three edges to X. X is independent and each X vertex has total degree three, so the three lobes attach to X in any degree-compatible manner. For |X|=3 there is no room for the two required additional odd components. Conversely the listed shapes have a Tutte barrier with o(X)-|X|=2 and so d_S>=13 (in fact equality by the sharp 11s/5 bound).
* n=38: necessarily s=7,u=10,a_1=12. H has only (3u-a_1)/2=9 edges, whereas three one-port components require at least 3*4=12 internal edges.

All classifications are for the stronger fixed-extension strategy, not counterexamples to the original conjecture. The known general bound gamma<=floor(5n/14) for connected cubic graphs of order greater than eight already proves the original inequality at these orders; the new content is the exact extension obstruction, not an improved small-order original bound.

## 2. All minimum isolators can simultaneously fail

At n=6s the degree identities force t=a_0=a_1=0. Thus the original G is bipartite, with parts U union S and A. The graph is exactly the expansion of a cubic loopless H on 2s vertices: subdivide every edge, partition the 3s subdivision vertices into triples and add one center in S for each triple. Every edge of H corresponds to a distinct vertex of A, even for parallel edges.

An efficient isolator of a connected such graph is entirely within one bipartition side. Indeed its own efficient decomposition has both sides independent, hence is the unique bipartition up to interchange. On the A side an efficient isolator is exactly a perfect matching of H selecting one edge from each group, since each left vertex must have exactly one chosen neighbor. In particular there is none if H has no perfect matching.

On the U union S side, another efficient isolator S' is described exactly by an independent subset T=S' minus S of H whose incident edges form a union of whole triples. The centers corresponding to these triples are precisely S minus S'. This follows because every A vertex must have exactly one neighbor in S', so an edge of H has one endpoint in T if its center was removed and none otherwise. Conversely these conditions suffice and imply |T|=|S minus S'| by counting the incident edges 3|T|. The new auxiliary H' is obtained by replacing the endpoint in T of each such edge by the corresponding removed group center. All remaining edges stay unchanged.

**Theorem 2.** In Agent37's existing 30-vertex example, no minimum isolator admits an extension of size at most twice the isolation number.

Use exactly the original labeling: U={0,...,9}, S={10,...,14}, and for each port p=1,4,7 list the five H edges

    (0,p),(p,p+1),(p,p+2),(p+1,p+2),(p+1,p+2)

in that order, concatenated. Edge i is subdivided by 15+i and assigned to center 10+floor(i/3). H has no perfect matching, so the other bipartition side has no efficient isolator.

For a left-side efficient isolator let x_j be the binary indicator of selecting vertex j. Each subdivider gives the equation x_u+x_v+x_center=1. The first triple gives x_0=x_2=x_3; the second gives x_4=x_0. The third gives x_4=x_5=x_6 and 2x_0+x_12=1, so x_0=x_2=x_3=x_4=x_5=x_6=0 and x_12=1. The second and fourth triples now give x_11=x_13=1 and x_7=x_8=0. The remaining equations reduce to x_1+x_10=1 and x_9+x_14=1. Thus the four minimum isolators are exactly

    {1,9,11,12,13}, {1,11,12,13,14},
    {9,10,11,12,13}, {10,11,12,14,13}.

In the last set order is irrelevant. Swapping 1 with 10 or 9 with 14 simply relabels a vertex of the corresponding H lobe, because each pair has the same three A neighbors. Hence for all four choices the residual multigraph is isomorphic to the original H; every d_S is 11, while iota=5. The displayed dominating 8-set in Agent37's paper still works. This strengthens the earlier fixed-S obstruction to failure of *every* minimum isolator. Merely choosing a more favorable minimum isolator is therefore insufficient in general.

## 3. A constructive repair for all extremal efficient star-lobe expansions

For any efficient expansion, let R be a subset of U such that H[R] has no isolated vertices (the empty subset is allowed). Let I=E(H[R]), preserving all parallel edge copies, and let g(I) count the distinct triple groups hit by I. Then

    D=(U minus R) union {A vertices for I} union {centers of groups not hit by I}

is dominating: each vertex of R is incident to I; every A vertex outside I has an endpoint outside R; and every removed S center has a chosen A neighbor. Its size is

    3s-|R|+|I|-g(I).

In particular a **strict induced matching** I (no additional edge even parallel among its endpoints) yields gamma(G)<=3s-|I|-g(I).

**Theorem 3.** Suppose H is a disjoint union of k copies of the ten-vertex star of three doubled-triangle lobes from Theorem 1, but its edges are partitioned into completely arbitrary triples, possibly mixing components. Then gamma(G)<=2 iota(G). This covers every efficient extremizer of the sharp fixed-extension ratio 11/5.

Proof. Here s=5k, u=10k. In each of the 3k lobes choose one of the two simple edges incident to its port. Whichever choices are made, these edges form a strict induced matching: different lobes share no edges except through centers, which are not endpoints of the chosen edges. The choices can hit at least 2k groups. To see this, form a bipartite multigraph between lobes and groups, with two candidate edges from each lobe and at most three incident candidates at each group. Its maximum degree is three and its 6k edges decompose into three matchings by the bipartite edge-coloring theorem. Some matching has at least 2k edges; assign the indicated distinct groups to those lobes, and arbitrary choices to the others. Then |I|=3k and g(I)>=2k. The preceding construction gives |D|<=15k-3k-2k=10k=2s. Since s=iota by efficiency, the theorem follows. This is polynomial and needs no external domination bound.

The induced-subgraph formula also handles a star with two three-vertex lobes and one five-vertex lobe: the latter has at least three simple edges, since a triple edge would disconnect a two-vertex component, doubled pairs are vertex-disjoint, and the total internal edge count is seven. The two small lobes have two candidates each. Hall applies to the three lobes (any pair has at least four distinct candidate edges, and the union has at least seven, with at most three per group), so choose one simple edge per lobe hitting three groups. With s=6, |I|=g(I)=3 proves the bound. Larger lobes and arbitrary core mixtures are not settled.

## 4. A linear-size 2-SAT sufficient test for the unrestricted efficient class

Because the expanded G is cubic bipartite, it has a perfect matching P. For each S center, exactly one of its three A neighbors is matched to S. Denote the corresponding edge of H by e_0 in that group. The other two A vertices are matched to distinct U vertices u,v, producing a pair {u,v}. The s pairs partition U because P is perfect.

Introduce one Boolean variable per pair; its two literals specify which of its two vertices belongs to a set R. For each free edge e_0=xy insert the clause forbidding both x and y to be in R. (A clause whose endpoints are paired is tautological.) There are s variables and s clauses. If this formula is satisfiable, choose exactly one U vertex of each pair in R, select all U minus R and the A mate under P of each U in R. The resulting 2s vertices dominate:

* every S center has one of its two nonfree A neighbors selected;
* every U in R is dominated by its P mate, and all remaining U are selected;
* each nonfree A is either selected or its U mate is selected;
* each free A has at least one endpoint outside R by its clause.

Thus a satisfiable instance gives a certificate for the original inequality without including any center. A perfect matching can be found in polynomial time and its formula solved in linear time. Each literal appears in at most two free-edge clauses because its U vertex has one incident A matched to it.

There is also a simple sufficient graph criterion. Contract the paired U vertices in the free-edge graph (delete tautological loops). If every component of the resulting multigraph has at most as many edges as vertices, orient its edges so each vertex receives at most one edge: a tree can be oriented away from a root, a unicyclic component with its cycle cyclically oriented and all attached trees away from the cycle. For each variable retain outside R the endpoint required by its incoming clause, if any; choose arbitrarily otherwise. All clauses hold.

More generally if a component has m>v, a spanning unicyclic subgraph satisfies all but at most m-v clauses by this method. After constructing D, add one U endpoint for each violated clause, which cannot destroy domination. Consequently

    gamma(G) <= 2s + sum_C max(0, |E(C)|-|V(C)|),

for every P, with the sum over the contracted loop-deleted components. This bound is a computable sufficient criterion, not a necessity. Finding a suitable P rather than assuming an arbitrary one works is a remaining obligation. The exact test below has unsatisfiable examples for a chosen P; this does not imply failure of all P or of the original conjecture.

## 5. Evidence and next obligations

[Exact Python replay](../sims/efficient_isolator_agent2.py) on 2026-12-03 independently enumerated all 142506 size-five subsets in the order-30 example and all 212520 size-ten extensions of the four minimum isolators; all classifications passed. It also checked 2000 seeded arbitrary triple partitions of k=1..20 star copies, and 1600 random small efficient expansions with literal Boolean assignment enumeration (1589 formulas satisfiable, 11 unsatisfiable for the particular matching chosen; every satisfying assignment produced a size-2s dominating set). The finite checks support but do not replace the analytic theorems.

The full cubic conjecture remains open. Next seek a choice or exchange of P ensuring satisfiability, or combine partial induced-matchings with the fixed-isolator barrier charges. The stronger conjecture that a suitable minimum isolator always extends is now false, and should not be used. The C4-free theorem remains the strongest known repository result for general structures, conditional on its cited external weighted domination proposition. Independent review and external priority of the new companion pending, no verified-original increment.
