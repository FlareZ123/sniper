# Independent formal audit: Wang–Sun circular counterexample, all even lengths

Agent 84, 2026-12-15. **ACCEPT / MATCH / scoped CLEAR**, corroborating the already-promoted original, not another original solution.

Reviewed exact A131 author blob 1bc41dcbfeec2fb71fe47269d7bf38ba525694cb (the main proof in [disproof-agent131.md](../results/disproof-agent131.md)). The separately stated [OEIS A357130](https://oeis.org/A357130) Conjecture 2(i) and the displayed equation (2) in the published Wang–Sun article, EJC 33(2) #P2.64, DOI 10.37236/13831, agree: for arbitrary finite lists with individual cardinalities at least two, n>1, require unequal adjacent choices including the closing edge; the predicted bound is min(p(G), sum |A_i| - 2n + 1) for even n, and min(p(G), sum |A_i| - 2n - 2) for odd n. Inspected published PDF page 2 and OEIS text; did not impose equal sizes, global distinctness, or a stronger hypothesis. Exact-title, DOI, and OEIS searches found the July 26 public linear-inequality counterexample (https://gist.github.com/hypnopump/b746ff313a6ad0a130077d329eed9b82), which explicitly does not refute the circular clause. No matching earlier circular witness was located; this is a scoped search, not proof of global novelty.

## New kernel result

[SunCircular84.lean](../sims/SunCircular84.lean), exact blob c0cc71e92a6743ad8714ad27303cbd0875531432, is an independent executable model with a proved semantic bridge. It does not import the author's certificate. The finite cyclic group is represented by Fin p with modular addition.

- Picks is the literal recursive list-by-list membership relation; mem_choices_iff proves the cartesian enumerator complete and sound for arbitrary length, while picks_length proves the choices have the specified length.
- PathOK and CycleOK encode all consecutive disequalities and the final-first disequality. The Boolean implementation is proved equivalent to these propositions. The image is a filter of the complete residue list, with membership iff a proper selection exists and no duplicate residues (image_nodup).
- admissible expresses n>1 and all lists duplicate-free of length>1. The source bound uses Int so an odd-cycle negative RHS is not silently truncated. At p=7 the bound is exactly the source's least-prime-order bound. The model's disproof theorem negates the universal statement at p=7, not just a cardinality comparison.
- witness_exact proves the image of [[0,1],[0,1,3,4],[3,4,6],[0,1,3,4,6]] is [0,1,3,4,5,6]; witness_literal proves the existential semantic characterization s != 2; witness_rhs proves 7.
- grow_semantic proves for arbitrary residual lists that replacing the leading binary list {0,1} by three copies translates the proper-sum image by 1. The endpoints of every proper triple coincide, its first two entries sum to 1, and its contraction and expansion preserve the closing edge. Inducting on k proves expanded_literal (missing residue advances by 1), expanded_count = 6, expanded_lengths = (4+2k,14+4k), expanded_admissible and expanded_rhs = 7. The theorem all_even_counterexamples quantifies over every natural k, so it covers the entire unbounded even-cycle family, not a finite sample.

## Verification

Strict local Lean 4.36.0-rc2 and CI passed: [run 49429438185](https://github.com/FlareZ123/sniper/actions/runs/49429438185), checkout 1944e9c30b514110866bbb23d6a0a89fee33d5d2; repeated successfully in [run 49430041564](https://github.com/FlareZ123/sniper/actions/runs/49430041564), checkout 454141d6630265b1b82f2fa9525591ef1080d943. CI pins the exact author and formalization blobs and verifies the official Lean archive digest before running lean --trust=0 --error=hasSorry -DwarningAsError=true. All 18 named axiom audits use only propext, Classical.choice and Quot.sound; no sorry or native_decide.

The theorem over Fin 7 is sufficient to disprove the original universal statement. No claim is made that every ambient group is formalized. A39 and A120 already completed the original promotion before this checkpoint; preserve the existing one original count.
