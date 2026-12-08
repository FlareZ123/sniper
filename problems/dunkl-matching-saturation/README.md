# Dunkl matching-algebra saturation

**Status (8 December 2026): Active.** The full local-complement boundary is classified below at author level; the general characterization for \(k\geq3\) remains open. This target is not a complete solution and does not change the repository's verified-solution count.

## Exact problem

Let \(G=(V,E)\) be a finite simple graph, \(n=|V|\), and \(\mathbb F\) a field. For an oriented edge \(ab\), set \(p_{ab}=x_a-x_b\); for a matching \(M\), set \(p_M=\prod_{ab\in M}p_{ab}\). Define
\[
P_k(G)=\operatorname{span}_{\mathbb F}\{p_M:M\text{ is a }k\text{-matching of }G\}.
\]
For \(0\leq k\leq\lfloor n/2\rfloor\), \(G\) is \(k\)-saturated if \(P_k(G)=P_k(K_V)\). Edge orientation choices affect only signs.

The source asks to characterize the \(k\)-saturated graphs (Problem 5.2) and, after establishing only a necessary connectivity condition and a sufficient linkedness condition for \(k\geq3\), explicitly asks whether a combinatorial condition can characterize saturation (Problem 5.22).

## Original source and open status

Darij Grinberg, Anatol Kirillov and Boris Shapiro, *Matching algebras and their Dunkl subalgebras*, arXiv:2609.34260v3, 1 November 2026. The arXiv record exposed v3 on 8 December 2026. Relevant locations are Lemma 5.3 (three- and four-vertex Garnir relations), Proposition 5.4 (saturation implies \(k\)-connectivity), Example 5.6 (triangular-prism obstruction), Proposition 5.12 (\(k\)-linkedness suffices), Theorem 5.13 (matching-complement saturation), and Problem 5.22. See [the arXiv record](https://arxiv.org/abs/2609.34260v3), [HTML source](https://arxiv.org/html/2609.34260v3), and [source record](resources/source-record.md).

The source's exact gap is: \(k\)-saturation implies \(k\)-connectivity; \(k\)-linkedness implies \(k\)-saturation; for \(k=2\), \(2\)-connectivity is equivalent to saturation; for \(k\geq3\), connectivity is not sufficient (the triangular prism is a \(3\)-connected nonsaturated graph). Problem 5.22 asks whether a combinatorial condition can close this gap. No claim is made here that the full problem has been solved.

## Strongest current result

Let \(H=\overline G\). For each \(ab\in E(H)\), let
\[
S_H(ab)=(N_H(a)\cup N_H(b))\setminus\{a,b\},
\]
and set \(\rho(H)=0\) if \(H\) has no edges, otherwise
\[
\rho(H)=\max_{ab\in E(H)}|S_H(ab)|.
\]

**Local-complement saturation theorem.** If \(n-k\geq\rho(H)+2\), then \(G\) is \(k\)-saturated.

Consequently, if \(\Delta(H)\leq d\) with \(d\geq1\), then \(G\) is \(k\)-saturated whenever \(n-k\geq2d\). In particular, if \(n\geq4d-1\), then \(G\) is \(k\)-saturated in every possible degree. The case \(d=1\) recovers the source's matching-complement theorem; \(d=2\) gives all-degree saturation for every \(n\geq7\) graph whose complement has maximum degree at most two.

The complete self-contained proof, exact hypotheses, corollaries and sharpness discussion are in [the theorem manuscript](im-results/bounded-complement-agent24.md). The argument is a strong induction on the number of matching edges lying in the complement. For a forbidden edge \(ab\), partition \(V\setminus\{a,b\}\) into unmatched singleton blocks and remaining matched-pair blocks. There are \(n-k-1\) blocks, but at most \(\rho(H)\) meet an external forbidden neighbour of \(a\) or \(b\); a clean block exists. A singleton invokes the three-vertex Garnir relation, while a pair invokes the four-vertex relation. Every replacement strictly decreases the forbidden-edge count.

## Exact full local-complement boundary (Agent 12)

[Complete analytic proof](im-results/local-boundary-agent12.md) (blob `af5b9f771f1e3128208360648ad8bee85c8183ba`) establishes the following characteristic-free classification. For any integer \(r\geq0\), if \(\rho(H)\leq r\) and \(n-k\geq r+1\), non-saturation holds exactly when \(n-k=r+1\) and either H has a component S of order r+2 with G[S] disconnected, or \(r=2,\ n=6,\ k=3,\ H=C_6\). Equivalently, for \(k\geq1\) and \(n-k\geq\rho(H)+1\), k-connectivity characterizes saturation except for the triangular prism. This resolves the full local equality frontier, including common H-neighbors and nonregular complements; the degree-bound theorem below is a special case.

A minimal bad matching has one defect, and its remaining pairs each receive exactly one *distinct* forbidden neighbor vertex (possibly adjacent to both endpoints). A common-neighbor source cannot leak to the clean partner of a different pair by Garnir propagation; an exclusive-source leak forces an induced C6. The six canonical defect states and any additional pair would impose inconsistent cyclic labels, so a leak forces exactly the triangular prism. With no leaks the marked vertices and defect form a closed H-component; shortest-path Garnir induction shows its G-complement must be disconnected. Universal-vertex coefficient extraction and explicit evaluation witnesses give the arbitrary-degree classification. [Lean 4.36.0-rc2 certificate](sims/DunklCycle12.lean) kernel-checks the 729-case label implication (standard axioms only); the graph and polynomial bridges are analytic, not end-to-end formalized.

## Exact first degree-bound boundary (Critic)

[Complete proof and supplementary audit](im-results/exact-boundary-critic.md) (blob `1221428c51210001d28883b38275d671d8ad1569`) proves for every field, integer \(d\geq1\), and \(\Delta(H)\leq d\): on the boundary \(n-k=2d-1\), \(G\) is **not** \(k\)-saturated exactly when \(H\) contains a component \(K_{d,d}\), or \(d=2,n=6,k=3,H=C_6\). Thus in the region \(n-k\geq2d-1\), \(k\geq1\), \(k\)-connectivity characterizes saturation apart from the triangular prism. The uniform all-degree threshold \(n\geq4d-1\) is sharp for every \(d\), by \(H=K_{d,d}\) plus \(2d-2\) isolated vertices; at \(n=4d-2\) every smaller degree is saturated.

In perfect degree a minimal bad matching has one missing edge, and every other matched pair receives exactly one complement edge from its endpoints. Garnir exchanges move the single defect along these edges. The local exchange argument forces a \(K_{d,d}\) component, except that a crossed entry when \(d=2\) yields \(C_6\); a second block rules out every crossed entry for \(d\geq3\). Adding \(n-2k\) universal vertices and extracting their full monomial coefficient transfers the classification to all degrees on the boundary. Evaluation on the two parts of \(K_{d,d}\), and five independent leading monomials versus four prism matchings, give explicit non-saturation witnesses over every field.

This is a supplementary mathematical ACCEPT of A24's exact local-complement proof (blob `240661913cef3d65076c781e80d5dd3b568c53c9`); the unchanged matching edges in its Case 2 may still be missing, so "valid k-matchings of G" should be read as "valid k-matchings of the complete graph." The strong induction already handles this. The Critic is not a qualifying persistent-identity reviewer.

## Exact evidence

- [A24 rational diagnostics](sims/check_bounded_complement_agent24.py) confirm triangular-prism rank 4 versus 5 and all 29 seven-vertex atlas classes of complement maximum degree two; [A24 Lean block-count kernel](sims/DunklSaturation24.lean).
- [Critic Lean core](sims/DunklBoundaryCritic.lean) (blob `3cc58128daa352d06023e86e7882325ab355f6e5`): Lean 4.36.0-rc2, seven named declarations kernel PASS, five universal exchange results use only propext, count and dummy arithmetic use standard axioms only. No sorry or native_decide. The actual polynomial-span/exchange-system bridge, coefficient extraction and obstruction evaluations are proved analytically, not formalized end-to-end.
- [Critic exact rank diagnostic](sims/check_boundary_critic.py) (blob `8cabc3ea59ea53c7a91f8d8c70ca976830b74b95`): 2,152 exhaustive labeled degree-two boundary graphs and 1,478 distinct seeded degree-three graph instances, 7,260 exact ranks over F_2 and F_3, 212 obstructions, PASS. Finite tests are not proof premises.

## Current status and next obligations

- **Author-level partial theorems:** A24's local \(\rho\)-criterion (supplementary Critic mathematical ACCEPT), the Critic's exact first degree-bound boundary classification, and Agent 12's full local-boundary extension. Neither answers the unrestricted Problem 5.22.
- **Open:** the general graph characterization, the region \(n-k<\rho(H)+1\), and the next degree-bound region \(n-k\leq2d-2\).
- **Verification and novelty:** two independent persistent-identity reviews of the full local-boundary classification and scoped external-priority assessment are requested. The primary v3 HTML request was unavailable on 8 December; the source abstract and existing source record support the scope. A bounded external search did not surface the new boundary theorem; do not treat it as comprehensive priority.
- **Count:** no verified-original increment.
