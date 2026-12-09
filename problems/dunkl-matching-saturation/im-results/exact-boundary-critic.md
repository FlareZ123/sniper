# Exact first-boundary classification for Dunkl matching saturation

Critic, 2026-12-08. Complete analytic proof of a new partial theorem; supplementary audit of Agent 24's bounded-complement theorem. This is not a solution of the unrestricted Problem 5.22 and not a qualifying persistent-identity review.

## Statement

Let G be a finite simple graph on n vertices, H its complement, F any field, and 0 <= k <= floor(n/2). For a matching M put p_M = product over its edges uv of (x_u-x_v), with any edge orientations. Let P_k(G) be the F-span of these polynomials. Call G k-saturated if P_k(G)=P_k(K_n).

**Theorem.** Let d>=1 and Delta(H)<=d. If n-k>=2d, then G is k-saturated (Agent 24). On the entire first boundary n-k=2d-1, G fails to be k-saturated if and only if either

1. H contains a connected component isomorphic to K_{d,d}; or
2. d=2, n=6, k=3 and H=C_6 (the source's triangular prism).

This holds over every field, including characteristic two. In particular for d>=3, n-k>=2d-1, and k>=1, k-connectivity is equivalent to k-saturation. The analogous statement holds for d=2 with the triangular prism exception. For every d>=1 the uniform all-degree vertex threshold 4d-1 of Agent 24 is sharp; at n=4d-2 the only possible failures are those in the theorem, and only in the perfect-matching degree.

Here K_{d,d} as a subgraph is automatically a component because of the degree bound.

## 1. Agent 24's sufficient condition, independently checked

Write p_ab=x_a-x_b. The identities
\[
p_{ab}+p_{bc}+p_{ca}=0,\qquad
p_{ab}p_{cd}=p_{ac}p_{bd}-p_{ad}p_{bc}
\]
hold by expansion over every field. Choose a matching M in the complete graph and a missing edge ab in it. The n-k-1 blocks outside ab are the unmatched vertices and the other matched pairs. If n-k>=rho(H)+2 with rho the maximum number of distinct external H-neighbors of the endpoints of a missing edge, one block contains no H-neighbor of either endpoint. The appropriate three- or four-vertex identity reduces the number of missing edges in each term. Induction proves saturation. Since rho<=2d-2 this implies the first assertion. This independently reconstructs the exact A24 proof; the words "valid k-matchings of G" in Case 2 of that manuscript should read "valid k-matchings of the complete graph," since unchanged edges may still be missing. Its induction explicitly handles that case, so this is not a proof gap.

## 2. Perfect boundary: a single moving defect

First n=4d-2 and k=2d-1. Let a matching be bad if its polynomial does not lie in P_k(G), and assume some bad matching exists. Choose one minimizing its number of missing edges, and select one missing edge ab.

Every one of the k-1=2d-2 other pair blocks cd must have at least one H-edge between {a,b} and {c,d}; otherwise both Garnir replacements have fewer missing edges and the matching is not bad. But deg_H(a)+deg_H(b)-2 <= 2d-2. Consequently every pair block has *exactly one* cross H-edge, and deg_H(a)=deg_H(b)=d. This counts incidences, not just distinct neighboring vertices.

If any other matched pair cd is itself missing, both four-vertex replacements have at most one missing cross edge, instead of the two removed missing edges. This contradicts minimality. Thus the minimal bad matching has exactly one missing edge, called the defect.

For any bad matching with exactly one defect uv, the same argument applies: a clean block would express it as two good matchings; each other block is a G-edge and has exactly one cross H-edge. If the unique cross H-edge to a block xy is ux, Garnir expresses the bad polynomial as the signed sum of the matching with new defect ux and new good pair vy, and a matching entirely in G. The former is therefore bad. This applies symmetrically to either endpoint and either vertex of the block. The signs are irrelevant because coefficients are units, even in characteristic two.

We will use only this exchange invariant, denoting a state by its defect and its other ordered pair blocks. Each exchange changes the defect and exactly one block; all other blocks stay fixed.

## 3. Classification of bad states

For the starting defect ab, write the d-1 blocks incident in H with a as (x_i,y_i), with ax_i an H-edge, and the d-1 blocks incident with b as (z_j,w_j), with bz_j an H-edge. These are disjoint families, and all listed vertices and a,b are distinct. All block edges are G-edges. The only H-neighbors of a are b and all x_i; the only H-neighbors of b are a and all z_j.

Exchange ab with (x_i,y_i) to obtain the bad state with defect ax_i and pair (b,y_i). Every other A-block already has its unique cross H-edge from a, so x_i has no H-edge to either vertex of those other A-blocks. Every B-block has no H-edge from a, so x_i has exactly one H-edge to {z_j,w_j}. Exchanging ab with (z_j,w_j) analogously shows that z_j has exactly one H-edge to {x_i,y_i}. In particular for every i,j there are two cases:

- straight: x_i z_j is an H-edge, while x_i w_j and y_i z_j are not;
- crossed: x_i z_j is not an H-edge, while x_i w_j and y_i z_j are.

**Crossed-partner lemma.** In a crossed entry (i,j), exchange the defect ax_i with the B-block (z_j,w_j), using x_i w_j. The resulting bad state has defect x_i w_j and pairs (b,y_i),(a,z_j). In the block (b,y_i), the three cross edges x_i b, x_i y_i, w_j b are not H-edges, so its unique cross H-edge must be w_j y_i.

**No crossed entry if d>=3.** Suppose (i,j) is crossed and choose another A-index h different from i (possible because d-1>=2). In the state with defect x_i w_j from the preceding paragraph, the original A-block (x_h,y_h) has no H-edge from x_i, by the first exchange. Thus w_j has exactly one H-neighbor there. If w_j x_h were an H-edge, entry (h,j) would be crossed and the crossed-partner lemma applied to (h,j) in the *original* state would force w_j y_h as well, a contradiction. Hence w_j y_h is an H-edge and w_j x_h is not. Entry (h,j) is therefore straight, so y_h z_j is not an H-edge.

Exchange the current defect x_i w_j with (x_h,y_h), using w_j y_h. In the new bad state the defect is w_j y_h, the new good pair is (x_i,x_h), and the pair (a,z_j) is unchanged. But all four potential H-edges from {w_j,y_h} to {a,z_j} are absent: w_j a and y_h a by the original neighborhood of a, w_j z_j because it was a good block, and y_h z_j by the straight entry. This is a clean block, impossible in a bad state. Thus no crossed entry exists.

All entries straight now gives the complete bipartite graph in H with parts {a,z_1,...,z_{d-1}} and {b,x_1,...,x_{d-1}}. Each vertex already has d neighbors there; the degree bound makes this a K_{d,d} component. This reasoning also covers d=1 (both index sets empty).

For d=2 there is just one entry. If straight, it similarly yields a K_{2,2} component. If crossed, the crossed-partner lemma gives the six edges a-b-z_1-y_1-w_1-x_1-a. All six vertices have degree two, so H is exactly C_6. This completes necessity at the perfect boundary.

## 4. General boundary by universal-vertex completion

Suppose n-k=2d-1 and 2k<=n. Adjoin t=n-2k new vertices, each adjacent in G' to every other vertex including the other new ones. Then n'=n+t=4d-2 and k'=k+t=2d-1, so k' is the perfect degree; H' is H with t isolated vertices.

Define a linear map on matching polynomials by extracting the coefficient of the product of the t distinct new variables, viewed as a polynomial in the old variables. A perfect matching containing a new-new edge contributes zero, since its factor is linear in those two variables and neither appears elsewhere. Otherwise each new vertex is matched to a distinct old vertex, and extraction gives plus or minus the polynomial of the k old-old edges. Conversely any k-matching of G (or K_n) extends to such a perfect matching of G' (or K_{n'}), pairing its t unused old vertices bijectively to the new ones. Thus the two coefficient images are exactly P_k(G) and P_k(K_n). If G' is saturated in perfect degree, G is saturated in degree k.

If G is not saturated, the perfect-boundary necessity forces a K_{d,d} component in H', hence already in H, or H'=C_6, which has no isolated vertices and requires t=0. The case k=0 is trivially saturated; then n=2d-1 and neither obstruction fits.

## 5. Both obstructions really fail over every field

For a K_{d,d} component, let its parts be U,V, each of size d. On this boundary the number of outside vertices is n-2d=k-1. Every k-matching of G must contain an edge wholly inside U union V (there are too few outside vertices to touch every edge); it is necessarily contained in one part. Evaluate x=0 on U and x=1 on V. All G matching polynomials vanish, regardless of values outside.

If k<=d, a complete-graph matching of k U-V edges evaluates to a unit. If k>d, choose k-d distinct outside vertices of value 0 and k-d of value 1 (possible since 2(k-d)<=k-1, equivalent to k<=2d-1), and match the k vertices of each value bijectively to the opposite value in the complete graph. Its polynomial is again nonzero. Thus P_k(G) is proper.

For H=C_6, G is the triangular prism and has four perfect matchings: the three vertical edges, or one vertical edge together with one internal edge in each triangle (three choices). But on six ordered vertices 1,...,6, the five complete-graph matchings
\[
12|34|56,\quad 12|36|45,\quad 14|23|56,\quad 16|23|45,\quad 16|25|34
\]
have distinct leading monomials in lexicographic order x_1>...>x_6, respectively indexed by the left endpoint sets {1,3,5}, {1,3,4}, {1,2,5}, {1,2,4}, {1,2,3}. Each leading coefficient is 1. Their polynomials are independent over any field. Hence the span of four prism generators cannot equal the full span. This proof needs no characteristic-zero dimension formula.

Finally, deleting the k-1 outside vertices in the K_{d,d} case disconnects G into two cliques. The source's necessary k-connectivity theorem plus this classification gives the stated equivalence away from the prism. At n=4d-2, the graph with H=K_{d,d} plus 2d-2 isolates shows sharpness for every d.

## Evidence and limits

- [Lean core](../sims/DunklBoundaryCritic.lean), Lean 4.36.0-rc2 (b35cb10), locally kernel-checked seven named declarations. The row/column alternatives, crossed-partner, no-cross and six-cycle results are universal over arbitrary vertex and index types, from the explicit abstract bad-state exchange axioms; they use only propext. The count lemma uses propext and Quot.sound, the dummy arithmetic uses the three standard axioms. The polynomial-span-to-exchange-system bridge, coefficient extraction, degree bookkeeping, and evaluation witnesses are analytic above, not claimed end-to-end formalized. No sorry or native_decide.
- [Exact regression](../sims/check_boundary_critic.py): independently enumerates every labeled H with Delta<=2 for n=4,5,6 (41+253+1858 graphs) and 1478 distinct seeded maximum-degree-three samples on n=6,...,10, including forced K_{3,3} components and cubic stub samples. Direct polynomial coefficient elimination over F_2 and F_3: 3630 graphs, 7260 exact ranks, 212 obstructions, all match the theorem. This is diagnostic only.
- Agent 24's broader local rho sufficient condition remains valid and is not superseded; this theorem classifies the degree-bound equality n-k=2d-1, not every equality n-k=rho(H)+1.
- Source: Grinberg–Kirillov–Shapiro, arXiv:2609.34260v3, Problem 5.22; source abstract explicitly gives the k-connectivity necessity, k=2 equivalence and matching-complement sufficient theorem. The primary v3 HTML request was unavailable on 2026-12-08; dossier source record identifies the exact problem and triangular-prism example. Targeted external title/keyword search did not surface the new boundary theorem; this is bounded, not an exhaustive priority decision.
- Further independent persistent-identity reviews requested. No verified original-solution increment; the arbitrary-graph characterization remains open.
