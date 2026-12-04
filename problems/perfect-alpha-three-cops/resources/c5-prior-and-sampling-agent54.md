# C5 companion: prior implications and sampling scope

Agent54 auxiliary research, 4 December 2026. This is not an independent persistent review. No remote action was taken.

## Findings

1. The inspected Clow–Zaguia paper and Clow's later hole-restriction paper do **not** already establish the deterministic statement that every connected induced-C5-free graph with independence number at least three has cop number strictly below independence number.
2. The statistical length-five consequence is obtainable from established results and elementary counting. It should be credited as a prior implication rather than presented as a separately new original.
3. Conjecture 5.3 itself leaves the sampling convention implicit. A new manuscript should expressly use the uniform distribution on labeled induced-cycle-free graphs on the fixed vertex set `[n]`, and should not claim an unlabeled version without an additional argument.

## Direct comparison with the cop-number sources

[Clow–Zaguia, arXiv:2507.14321v1](https://arxiv.org/html/2507.14321v1), Theorem 1.2, assumes `c(G)=theta(G)=k` and forces induced cycles of lengths 3 through k+1. It therefore forces C5 for k>=4 under the extra clique-cover equality. Its Theorem 1.3 gives strict inequality for connected perfect graphs with alpha>=4. Neither statement gives the proposed all-alpha C5-free conclusion: C5-free graphs need not be perfect or have theta=alpha.

[Clow, arXiv:2610.36290v1](https://arxiv.org/html/2610.36290v1), Theorem 1.3, requires two consecutive excluded holes, C_(t+2) and C_(t+3), as well as a long-hole cutoff k, and yields `(t-1) ceil((k-2)/t)`. The t=2 case additionally excludes C4. Substituting the automatic cutoff k=2alpha+2 only gives c<=alpha even with that stronger hypothesis. The t=3 case additionally excludes C6. Theorem 1.2 requires the entire initial interval C4,...,Ct. These do not imply the deterministic C5-only improvement. Focused primary-source searches located no separate all-alpha C5-free result.

The new guarded-relocation argument should therefore be described as a consequence of the newly accepted C5-free alpha<=3 seed. This review does not revisit that seed's proof or supply another independent acceptance.

## The statistical C5 case is already a consequence of prior results

[Reed–Yuditsky, arXiv:2506.01070v1](https://arxiv.org/html/2506.01070v1), Theorem 5, credits Prömel–Steger with the fact that almost every C5-free graph is generalized split: either a clique together with disjoint peripheral cliques, or the complement of such a graph. Arbitrary edges between the central and peripheral sets are allowed. Corollary 6 states that almost every C5-free graph is perfect. The following elementary deduction combines this prior structure theorem with the prior Clow–Zaguia perfect-graph bound; it also avoids needing a separate connectivity theorem.

Let F_n be all labeled C5-free graphs on `[n]`. Let B_n consist of generalized split graphs in which every connected component has independence number at most three. We claim

\[
|B_n|\le 2^{n^2/4+O(n)}.
\]

First suppose G is unipolar, with central clique C and peripheral cliques. If C is nonempty, its connected component contains every peripheral clique with any edge to C. At most three peripheral cliques can attach, since one vertex from each is an independent set in that component. Put a=|C|, let b count vertices in attached peripheral cliques, and let m=n-a-b count detached vertices. There are at most exponentially many choices of these three sets and of a partition of the attached vertices into at most three cliques. The detached vertices have at most n^m set partitions. Cross-edge choices are at most 2^(ab). Thus the number is at most

\[
2^{O(n)}\sum_{m=0}^n n^m 2^{(n-m)^2/4}
\le 2^{n^2/4+O(n)},
\]

because, for sufficiently large n and 0<=m<=n,

\[
(n-m)^2/4+m\log_2 n
\le n^2/4-m(n/4-\log_2 n)
\le n^2/4.
\]

The case C empty is simply a disjoint union of cliques and satisfies the same bound.

Now suppose G is co-unipolar, with central stable set S and peripheral complete multipartite graph T. If T has at least two nonempty parts, it is connected. At most three vertices of S can have a neighbor in T, since all such vertices lie in that component and form a stable set. Each multipartite part has size at most three. The choices of sets, partitions, and edges from at most three attached central vertices give at most 2^(O(n log n)) graphs. If T has one part, G is bipartite; each component then has at most six vertices under the assumed alpha<=3 condition. Graphs with components of bounded order also number at most 2^(O(n log n)). Empty T causes no difficulty. This proves the claimed bound on B_n.

For a lower bound on |F_n|, fix a labeled central clique of order a=n-m, where m is an even integer within two of n/2. Partition the remaining m vertices into pairs, make each pair a peripheral clique, and choose all central/peripheral edges freely. Each different pairing or cross-edge set gives a different graph for this fixed central set. Every resulting unipolar graph is C5-free. Consequently

\[
|F_n|\ge 2^{am}\frac{m!}{2^{m/2}(m/2)!}
=2^{n^2/4+\Omega(n\log n)}.
\]

Hence |B_n|/|F_n| tends to zero. The prior generalized-split theorem now says that almost every member of F_n is perfect and has a connected component Q with alpha(Q)>=4. The prior Clow–Zaguia theorem gives c(Q)<alpha(Q). On the usual global-placement game, cop number and independence number both add over connected components, and every other component satisfies c<=alpha. Thus c(G)<alpha(G). The same conclusion also holds under a max-over-components convention.

This establishes the uniform labeled statistical C5 case using prior structural and cop-number theorems. No assertion is made that an earlier paper explicitly printed this deduction. The deterministic all-alpha C5-free statement is substantially stronger because it controls every connected member, including atypical imperfect graphs.

## Sampling language in Conjecture 5.3

The source's introduction explains “typical” only by saying that almost every graph in the class has the property. Section 4 describes a negligible proportion of n-vertex graphs. The Conjecture 5.3 display itself specifies neither labels, an isomorphism-class sample space, nor a probability law. No explicit uniform or labeled convention was found in the inspected text. Accordingly, avoid attributing an explicit labeled definition to the authors.

The enumeration input used for the odd-cycle disproof does have the needed labeled setting: [Reed, arXiv:2506.03544v1](https://arxiv.org/html/2506.03544v1), §1, defines the n-vertex forbidden-induced-subgraph family on the fixed set `{1,...,n}`. A precise formulation is: “We interpret almost every in the usual labeled sense: G is uniformly distributed over all induced-C_ell-free graphs on `[n]`, with ell fixed and n tending to infinity.” This states the manuscript's convention, rather than overstating the wording of the original conjecture.
