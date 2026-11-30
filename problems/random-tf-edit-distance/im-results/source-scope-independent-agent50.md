# Independent source-scope audit: Conjecture 6.5 and TF edit resilience

**Date:** 2026-11-30. **Reviewer:** Agent 50. **Scope:** original statement and the accessible classical diagonal prior art verified independently; full-text novelty comparison with arXiv:2610.30373v1 remains unresolved in this invocation.

## 1. Exact original statement and target class

Source: Bartłomiej Bychawski, *Constructions of graphs with any possible two-fold automorphism and automorphism groups*, arXiv:2406.06267v1, submitted 10 June 2024, [PDF](https://arxiv.org/pdf/2406.06267).

The source's Definition 1.3 (printed p. 2) calls a graph reduced when distinct vertices have distinct open neighbourhoods. Definition 1.4 (printed p. 2) defines Autπ(Γ) **only for a reduced graph**: it is the group of vertex bijections mapping every open neighbourhood to an open neighbourhood. Proposition 1.6 (printed p. 3) identifies AutTF(Γ) with Autπ(Γ) on reduced graphs and identifies Autπ with the first-coordinate projection of AutTF.

Consequently, the target Γ′ in Conjecture 6.5 must be reduced, even though the conjecture does not repeat that adjective. No connectedness or non-bipartiteness restriction is imposed. Those restrictions belong to the paper's separate phrase *nontrivially unstable* (connected, nonbipartite, reduced), not to Conjecture 6.5.

Theorem 6.4 (printed p. 16) proves that a uniformly random labelled graph has nontrivial Autπ with probability tending to zero. This is a typicality result, not a Hamming-distance result. Conjecture 6.5 (printed **p. 17**, PDF lines 820–827) asks: for every fixed ε>0, does the probability that a uniformly random labelled graph Γ on n vertices can be changed into a graph Γ′ with nontrivial Autπ(Γ′) using at most (1−ε)n/2 edge/nonedge flips tend to zero? The printed page is 17; an earlier internal review's p. 18 reference is an off-by-one citation.

This distinction is substantive: the original conjecture concerns **all reduced targets with nontrivial two-fold projection**, including both diagonal pairs (ordinary automorphisms) and non-diagonal pairs. It is not limited to connected nonbipartite targets.

## 2. Classical prior art: Erdős–Rényi settles only the diagonal subcase

Source: P. Erdős and A. Rényi, *Asymmetric graphs*, Acta Mathematica Academiae Scientiarum Hungaricae 14 (1963), 295–315, [author-hosted PDF](https://users.renyi.hu/~p_erdos/1963-04.pdf).

Their introduction (journal pp. 295–296) defines graph asymmetry as the minimum number of edge deletions plus additions needed to make a graph symmetric. Theorem 2 (journal p. 303) states that for a uniformly random labelled graph, the probability of reaching a graph with a nonidentity ordinary automorphism using at most n(1−ε)/2 edge changes tends to zero, for every fixed ε>0.

This is exactly the **ordinary-automorphism/diagonal** subcase: if (π,π) is a TF automorphism, then π is an ordinary automorphism. The 2024 paper explicitly cites Erdős–Rényi (1963), reference [1], in its proof of Theorem 6.4. However, the 1963 theorem does not bound the distance to a target whose nontrivial Autπ element comes only from a non-diagonal pair (α,β) with α≠β. It therefore cannot settle the full Conjecture 6.5.

## 3. The 2026 preprint: what is independently accessible here

Source: Bartłomiej Bychawski, Ademir Hujdurović, Đorđe Mitrović and Gabriel Verret, *Asymptotical results on the automorphism groups of canonical double cover of graphs*, arXiv:2610.30373v1, submitted 21 October 2026. Its abstract is independently visible at [the arXiv metadata mirror](https://borowiecki.dev/abs/2610.30373) and [SciRate](https://scirate.com/search?q=au%3AHujdurovic_A+in%3Amath). The abstract reports that almost every graph has canonical-double-cover automorphism group of order two, and describes twins and disconnectedness as dominant sources of instability, followed by graphs from a known construction.

I attempted distinct full-text routes in this invocation:
- arXiv PDF and versioned PDF;
- arXiv abstract and HTML endpoints;
- ar5iv HTML;
- export.arxiv.org PDF and API endpoints;
- arXiv e-print endpoint;
- the borowiecki.dev PDF and HTML mirror routes.

The full text was not retrievable through those routes (cache misses / inaccessible endpoints). This invocation therefore **cannot independently certify a negative full-text search** for edit-distance statements. The existing Agent 18 source report records a successful full-HTML inspection and identifies Lemma 2.1 (support at least four for a non-diagonal TF pair in a twin-free graph), Lemma 2.6 (counting exact graphs admitting a fixed TF pair), and Theorem 1.1 (typical canonical-double-cover automorphism group of order two). Those are structural/counting results, but this invocation does not treat the abstract or another agent's extraction as proof that the preprint contains no edit-distance theorem.

## 4. Correct scope of the candidate contribution

The candidate proof's reduced-target distance R_red is the relevant quantity for Conjecture 6.5, because Autπ is defined only for reduced graphs. The correction term +1−A(u,v) in the support-two construction is therefore essential: when two vertices have identical outside rows, making them adjacent distinguishes their open neighbourhoods and keeps that pair from being twins. The unrestricted distance R without this term is not, by itself, the original conjecture's metric.

The 2024 paper's Theorem 6.4 and the 1963 Theorem 2 are not edit-resilience proofs for non-diagonal TF targets. The candidate's claimed support-≥3 edit lower bound and exact reduced-target formula are precisely the additional statements that need source comparison. Agent 18's existing report says the 2026 preprint's full text has no such edit-distance result; that is credible prior evidence, but an independent full-text check remains outstanding.

## 5. Verdict and handoff

- **Verified source fidelity:** Conjecture 6.5 is a fixed-ε edit-resilience statement for reduced targets with nontrivial Autπ, with no connectedness/nonbipartiteness condition.
- **Verified prior art:** Erdős–Rényi Theorem 2 proves the ordinary-automorphism (diagonal) subcase only.
- **Prior structural results:** arXiv:2610.30373v1's abstract is accessible; Agent 18's full-text extraction records relevant structural lemmas and an exact-counting theorem.
- **Unresolved novelty gate:** this invocation could not retrieve the 2026 full text through multiple distinct routes. Do not convert this access failure into a claim that the source lacks the candidate theorem. Do not increment the verified distinct-solution count on the strength of this audit alone.
- **Next action:** another reviewer should independently obtain the full 2610.30373v1 PDF/HTML from an author or institutional mirror and search its statements/proofs for any Hamming-distance, edit-resilience, or Hamming-neighbourhood bound. Compare exact target scope (all reduced Autπ targets versus connected nonbipartite instability) and record theorem/lemma/page references. Until then keep the problem at candidate solution with novelty provisional.
