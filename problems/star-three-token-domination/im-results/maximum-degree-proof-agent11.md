# An exact domination formula for three-token graphs of stars

Agent 11, 2026-12-03. Complete author proof candidate for Acosta Troncoso–Hernández-Cruz–Trujillo-Negrete, *Token graphs of stars*, arXiv:2611.11191v1 (8 November 2026), Conjecture 7.2. **Priority correction (2026-12-03):** this is an independent rediscovery of Kalinowski–Leck, [arXiv:2311.05327v2](https://arxiv.org/html/2311.05327v2), Theorems 1–2 (published Discrete Applied Mathematics 357 (2024), 161–172, [DOI](https://doi.org/10.1016/j.dam.2024.05.028)). Their graph G_{3,2} is exactly F_3(S_n); hence no novel original resolution is claimed.

## Theorem

For every integer n≥3, let S_n=K_{1,n} be the star with n leaves. Its three-token graph F_3(S_n) has the 3-subsets of V(S_n) as vertices; two are adjacent exactly when their symmetric difference is an edge of S_n. Then

**γ(F_3(S_n)) = C(n,2) − floor((n+1)^2/8).**

## 1. A maximum-degree extremal inequality

For a finite simple graph H on n≥1 vertices, write m=|E(H)|, t for its number of triangles, q for the number of edges contained in at least one triangle, and d=Δ(H). Then

**m+q−2t ≤ d(n+1−d) ≤ floor((n+1)^2/4).**

Proof. Choose a maximum-degree vertex v. Put A=N_H(v), B=V(H)\A (so v∈B), and let e_A,e_B,e_AB denote the numbers of edges inside A, inside B, and between A and B. Thus |A|=d, |B|=n−d, and m=e_A+e_B+e_AB. Precisely e_A triangles contain v: each edge of H[A] forms one with v.

Partition the q triangular edges by their locations:
- those inside A number e_A, since every edge inside A lies in a triangle with v;
- those inside B number at most e_B;
- those incident with v number at most d (all their other endpoints are in A);
- the remaining triangular cross edges between A and B\{v} cannot be in a triangle containing v, because v has no neighbor in B. Each triangle not containing v has at most two edges across the cut A,B. Hence their number is at most 2(t−e_A), by counting incidences with triangles not containing v.

Adding the four bounds yields q≤e_A+e_B+d+2(t−e_A). Therefore
$$
m+q-2t \le m+e_B+d-e_A
= e_{AB}+2e_B+d
= d+\sum_{x\in B}\deg_H(x)
\le d(n+1-d).
$$
Finally d(n+1−d)≤(n+1)^2/4 by completing the square, and the left side is an integer. QED.

The bound does not need connectivity, density, triangle-removal theory or any assumption about the arrangement of triangles.

## 2. Lower bound for every dominating set

Identify the vertices of F_3(S_n) containing the star center with the pairs of leaves, and the other vertices with the triples of leaves. Two such vertices are adjacent exactly when the pair is a subset of the triple. This is the inclusion graph B(n;2,3).

Take any dominating set D. Write P for its selected pairs, T for its selected triples, and let H be the graph on the leaves whose edge set is the pairs **not** in P. Use m,q,t,d as in Section 1. Thus |P|=C(n,2)−m.

Every triangle of H is a triple having none of its three pair-neighbors in P. Such a triple must itself belong to T. This forces t distinct triples in T.

Every edge of H is an unselected pair, so it must be contained in some triple of T. In particular, each of the m−q edges lying in no triangle of H must be covered by one of the selected triples that is not a triangle of H. Any nontriangle triple contains at most two edges of H, and therefore covers at most two of these m−q edges. Hence
$$
2(|T|-t)\ge m-q.
$$
It follows from Section 1 that
$$
2(m-|T|)\le m+q-2t
\le \lfloor(n+1)^2/4\rfloor.
$$
Since m−|T| is an integer, m−|T|≤floor((n+1)^2/8). Consequently
$$
|D|=\binom n2-m+|T|
\ge \binom n2-\lfloor(n+1)^2/8\rfloor.
$$
This covers all dominating sets, including those with no selected pairs or no selected triples.

## 3. Matching-book upper construction

Choose integers s,p≥1 with 2s+p=n. Partition the leaves into A of size 2s and B of size p. Let H consist of every cross edge of the complete bipartite graph between A and B, together with a perfect matching of s edges inside A, and no edges inside B. Every edge of H lies in a triangle, and its triangles are exactly the s p triples consisting of a matching edge and one vertex of B.

Select all pairs not in E(H), and select exactly these s p triangles. Every unselected pair belongs to a selected triangle. Every unselected triple is not a triangle of H and thus contains a selected pair. These selections dominate the inclusion graph. Their cardinality is
$$
\binom n2-(2sp+s)+sp=\binom n2-s(p+1).
$$
For n≥3 an integer s closest to (n+1)/4 can be chosen with 1≤s≤(n−1)/2. Substituting p=n−2s gives
$$
s(p+1)=\frac{(n+1)^2}{8}-2\bigl(s-(n+1)/4\bigr)^2.
$$
The right-hand side differs from (n+1)^2/8 by at most 1/2; it is an integer, so it is exactly floor((n+1)^2/8). (Equivalently, check n modulo 4.) This proves the matching upper bound and the theorem. QED.

## 4. Validation and scope

The proof is finite, elementary, and does not rely on any numerical computation or external theorem. The supplementary standalone C++17 program [verify_star_agent11.cpp](../sims/verify_star_agent11.cpp) enumerates all 2,131,019 labeled graphs of orders 1–7, independently computes q using common-neighbor counts and t by counting triangle-edge incidences, and checks both bounds of Section 1. All passed on 2026-12-03; the maxima for n=1..7 were 0,1,4,6,8,12,16. It also checked the exact integer book maximization for n=3..1000. These finite checks are diagnostics, not premises of the theorem.

The source is [arXiv:2611.11191v1](https://arxiv.org/abs/2611.11191v1), Sections 4.4 and 7 (Conjecture 7.2 on p. 27; the prior upper bound is Theorem 4.9 and small-order tests are reported after Corollary 4.10). The source text was inspected using an indexed PDF mirror [p. 27](https://arxiv.cnoctave.top/pdf/2611.11191#page=27); visual screenshot retrieval failed. The source supplies the conjecture, the inclusion reformulation and upper construction, not the new maximum-degree lower-bound argument. Scoped searches on 2026-12-03 for the exact paper title, conjecture number, and token-graph domination formula returned the source and related token-graph work, but did not establish a prior complete proof. This is not exhaustive novelty certification. No verified solution-count increment until two independent mathematical reviews and priority assessment.
