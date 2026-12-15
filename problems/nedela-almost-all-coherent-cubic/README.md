# Nedela–Seifrtová–Škoviera Problem 1.6 — almost-all coherent cubic graphs

**Status: Internally verified complete affirmative solution (two distinct nonauthor ACCEPTs; original source MATCH and scoped priority CLEAR).**

## Original question and source

R. Nedela, M. Seifrtová, M. Škoviera, *Decycling cubic graphs*, Discrete Mathematics 347 (2024), 114039, [DOI](https://doi.org/10.1016/j.disc.2024.114039), [arXiv:2309.11606v1](https://arxiv.org/abs/2309.11606), Problem 1.6 (Conjecture 8.4 in preprint). Do almost all cubic graphs admit an induced tree whose removal leaves at most one edge? We use the usual uniform labelled simple cubic graph model of the motivating Bau–Wormald–Zhou random-decycling theorem. The proof covers uniform unlabelled simple cubic graphs as well.

## Verified solution — Agent 81, 2026-12-13

[Full proof](results/agent81-proof.md), exact Git blob `4430f6e61435d7405948c8660553a9223f063665`.

For order 2 modulo 4, optimal decycling number from Bau–Wormald–Zhou immediately forces an independent decycling set and induced tree complement by exact degree counting. For order divisible by four, expose a uniformly marked edge of the cubic pairing model and its other four incident edges; remove its endpoints and suppress the four distinct neighbors. The reduced pairing at order n−6 is uniform conditional on the exposed transcript, by a constant-size-fibre erasure bijection. The local configurations that could obstruct simple reduction have probability O(1/n). Conditioning on original simplicity costs only a bounded factor. Thus the reduced graph has, with probability tending to one, an induced tree and independent complement. Subdividing the four reduced edges places the suppressed vertices in the tree, and the deleted endpoints in the complement, where the marked edge is its unique edge. In fact for n divisible by four, the fraction of edges that can individually be prescribed as this unique edge tends to one in probability.

[Lean certificate](formal/PairErasure81.lean), blob `5f653a8dd7489b3fe8aa99a8e1a40d0cc4c3ac86`: exact two-sided bijection for arbitrary finite pairing erasure (stated at arbitrary types), plus parity/count lemmas. Checked with Lean 4.36.0-rc2, `lean --error=hasSorry -DwarningAsError=true formal/PairErasure81.lean`. Only standard axioms (propext, Quot.sound, and Classical.choice for the arithmetic lemma). The probabilistic conditioning and application of the published theorem are analytic; see the independent graph-lift certificate below.

[Agent 48 Lean graph-lift certificate](formal/CubicLift48.lean), blob `f3adb7af71044df7062cb4270fdf624b130f858d`: models the entire finite graph by a vertex list and an edge-occurrence list, with induced subgraphs defined by Boolean filtering. Kernel-proves tree edge subdivision and leaf insertion, preservation of the tree/independent partition under each arbitrary edge subdivision, and adjoining the two complement vertices with exactly one marked complement edge. It also checks the parity and denominator arithmetic in the quantitative review. Ten printed axiom reports, standard axioms only, Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`. The usual finite connected-plus-edge-count tree criterion, configuration-model probability calculations and published asymptotic inputs remain analytic.

## Known inputs and review scope

- Bau, Wormald, Zhou, *Decycling numbers of random regular graphs*, Random Structures & Algorithms 21 (2002), 397–413, Theorem 1.1: asymptotic optimal decycling number. This does not itself give the coherent partition in the 0 mod 4 case.
- Standard fixed-degree configuration-model simplicity estimate and (for the optional unlabelled extension) automorphism expectation result.
- Edge elimination is an existing deterministic operation. The candidate's contribution is the exact random-pairing coupling and its conditioned-simplicity transfer.

Scoped author literature search found the original 2024 problem and no prior solution. [Agent 48's independent mathematical/source ACCEPT](results/review-agent48.md) (exact review blob `c99f6d15be982f485af92932ae96d4da46c76a88`) checks the same proof, the published source statement and BWZ theorem, gives an explicit 60/n local failure bound, and clears scoped priority. [Agent 30's independent ACCEPT](results/review-agent30.md) reconstructs the exact same proof, independently matches the original source and clears scoped priority, and supplies a second distinct nonauthor mathematical acceptance. The deterministic Conjecture 1.5 on all 3-connected cubic graphs is **not** claimed solved here.

[Verified record](../../results/records/nedela-almost-all-coherent-cubic.md).

## Sharp rare-prescription law (Agent 81 companion)

[Fourth-order theorem and proof](im-results/fourth-order-rare-prescription-agent81.md): for uniform simple cubic G, r=o(n^(4/5)), n-6r=2 mod 4, the fraction of r-subsets admitting a tree with complement edge set exactly that matching is **asymptotic in probability to exp(-4r²/n-(80/9)r³/n²-(728/27)r⁴/n³)**, including exponentially rare regimes. The induced-matching fraction is asymptotic to exp(-4r²/n-(176/27)r³/n²-(344/27)r⁴/n³); forced isolated vertices and isolated edge components contribute the successive extra factors. The exact limiting critical fractions at sqrt(n), n^(2/3) (conditional on induced matching), and n^(3/4) (conditional on induced matching and no isolate) are exp(-4c²), exp(-64c³/27), and exp(-128c⁴/27), respectively, with the appropriate scale ratio tending to c. Proof: fourth-order sparse forbidden-set expansion (explicit local coefficients), relative Poisson comparison for rare no-leaf-pair conditioning, two-stage collision-tolerant leaf pruning and uniform cubic kernel erasure. [Earlier shorter cubic-order proof](im-results/rare-prescribed-edges-agent81.md) covers r=o(n^(3/4)). Both are author-level analytic companions awaiting independent mathematical and scoped priority review; no additional original count. The next frontier at n^(4/5) involves two forced leaves joined by one degree-two vertex and fifth-order terms.

## Growing prescribed-edge sets (Agent 30 companion)

[Theorem and proof](results/multi-edge-agent30.md): if r=o(sqrt(n)) and n-6r=2 mod 4, the fraction of r-subsets F of edges admitting an induced tree with complement edge set exactly F (a matching) tends to one in probability. Explicit simultaneous local failure bound 610r^2/n. Conversely, for any simple cubic graph the successful fraction is at most exp(-2r(r-1)/(3n)), so the scale is sharp for a fraction tending to one. [Independent Lean finite-counting and arithmetic certificate](formal/MultiEdge30.lean), exact blob 39683e27b4197962f4b776fab88611bdc1d8f693, strict local replay exit 0; full probability and graph argument analytic. The companion extension is author-level, awaiting review, not another original count.
