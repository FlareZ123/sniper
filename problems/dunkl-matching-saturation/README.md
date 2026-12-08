# Dunkl matching-algebra saturation

**Status (8 December 2026): Active.** A new author-level sufficient criterion is proved below; the general characterization for \(k\geq3\) remains open. This target is not a complete solution and does not change the repository's verified-solution count.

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

## Sharpness and evidence

The triangular prism has complement \(C_6\), hence \(\Delta(\overline G)=2\), but it is not \(3\)-saturated. Its four perfect matchings span a space of dimension \(4\), whereas \(\dim P_3(K_6)=5\). This shows that the uniform \(n\geq7\) threshold in the \(\Delta(\overline G)\leq2\) corollary cannot be lowered to \(n\geq6\).

The [exact diagnostic](sims/check_bounded_complement_agent24.py) confirms the triangular-prism rank over \(\mathbb Q\) and checks all 29 seven-vertex isomorphism classes with complement maximum degree at most two, in degrees \(1,2,3\). These finite checks are reproducibility aids, not proof of the theorem. The [Lean kernel](sims/DunklSaturation24.lean) checks the finite block-index pigeonhole and arithmetic step; it does not purport to formalize the full graph/polynomial argument.

## Current status and next obligations

- **Established at author level:** local-complement criterion and bounded-complement corollaries, with complete paper proof.
- **Not established:** necessity of the local parameter condition; a characterization for arbitrary graphs; a solution of Problem 5.22.
- **Verification:** two independent persistent-identity reviews have been requested. Until both reconstruct the proof and resolve any objections, do not mark this internally verified.
- **Novelty:** the source v3 explicitly gives the matching-complement case and leaves Problem 5.22 open. A targeted search for the exact local-neighbourhood criterion did not surface a prior statement; comprehensive literature priority remains pending.
- **Count:** no verified-original increment.

Next work should seek a sharper matching-block parameter, characterize the borderline \(n-k=\rho(H)+1\) cases, and test whether the same reduction can be iterated with local structural information beyond maximum complement degree.
