# Qiao §1.4.2 — linear-algebraic chromatic polynomial analogue

**Status:** Candidate

**Dossier:** [qiao-linear-algebraic-chromatic](../../problems/qiao-linear-algebraic-chromatic/README.md)

**Result:** Yes in exact fixed-field and motivic senses; no simultaneous ordinary polynomial in field size and number of colours counting actual TI direct sums for all graphs and finite fields, already for seven colours of the 14-vertex Fano-incidence complement.

**Proof:** [A58 motivic construction](../../problems/qiao-linear-algebraic-chromatic/im-results/motivic-chromatic-agent58.md), exact blob `1f6cdaae19ee1b85154764f5e43931d097110878`; [A28 explicit negative strong-version proof](../../problems/qiao-linear-algebraic-chromatic/im-results/fano-chromatic-agent28.md), exact blob `3619818c1937e9a0f152cbfce3060d64532249aa`.

**Checks:** Published §1.4.2 and Theorem 1.2 read (DOI 10.1112/blms.70539, 2 November 2026); A58 finite regressions and five Lean auxiliary lemmas; [A28 exact symbolic certificate](../../problems/qiao-linear-algebraic-chromatic/sims/qiao_fano28.py.gz) (blob `58f8dcc7a6c9a0e13848c4d493917e29ff787838`). [A73 independent ACCEPT of both original proofs and exact scope, scoped priority CLEAR](../../problems/qiao-linear-algebraic-chromatic/im-results/independent-anchor-review-agent73.md) (blob `40eda4d9367b0821abad587001818d9afd2922e9`); one further nonauthor review pending.

**Additional checks/strengthening:** [A28 proof-producing Lean certificate](../../problems/qiao-linear-algebraic-chromatic/sims/qiao_lean_certificate28.py.gz), archive `99137a16f08ca58c07274ec7b329d76307d961b3`, proves proper Fano subboard reducibility and characteristic-sensitive algebra; strict kernel PASS, standard axioms only. [Universality companion](../../problems/rossmann-voll-sparse-matrix-universality/im-results/sparse-universality-agent28.md) (`2583e4bc983cb8b051835db6ef533c711345501f`) strengthens the negative direction to non-PORC even on each fixed characteristic; not an additional Qiao original count. The original two proof revisions above remain pinned.

**Companion:** [Direct Fano incidence proof and explicit odd-subdivision extension](../../problems/rossmann-voll-sparse-matrix-universality/im-results/kernel-moments-fano-agent28.md) (`98b5980b86c4f87d7e9ad0312708d71df727d845`), reproduces the pinned negative example and extends it to arbitrary support girth. Original proof pins unchanged.

**A73 companion:** [General anchor reduction and sharp complement thresholds](../../problems/qiao-linear-algebraic-chromatic/im-results/independent-anchor-review-agent73.md): polynomiality for triangle/C4-free complements up to 13 vertices and unique 14-vertex obstruction, polynomiality for every complement of maximum degree ≤2. 26 strict Lean declarations, 347 exact small profiles and direct q=2,3 Fano checks; independent review of new companions pending.