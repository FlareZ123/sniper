# Kwan–Sah–Sawhney: enumeration of proper linear spaces

**Status: complete candidate; three independent mathematical ACCEPTs for the exact A104 Fourier proof. Source/priority eligibility remains HOLD. One original question, one candidate record.**

## Original question and scope

Kwan, Sah and Sawhney, *Enumerating matroids and linear spaces*, C. R. Math. 361 (2023), 565–575, [DOI 10.5802/crmath.423](https://doi.org/10.5802/crmath.423), p. 566 and Remark 10 (p. 575); arXiv version Remark 3.3. The paper proposes extending its asymptotic enumeration to proper linear spaces, i.e. those without a two-point line, and sketches a possible route via enumeration of graphs with prescribed dense degree sequences. It does not supply the detailed proof there. The proposed solution below uses a different sparse-reopening and repair argument. The Director should explicitly assess distinct-original scope and priority, including whether the prior outline or later literature already settles the question. A targeted search did not identify a separate completed proof; this is provisional, not verified novelty.

Let P(n) count labelled proper linear spaces on n points, or equivalently pair partitions into cliques of size at least three, with the single full-set line omitted if rank exactly three is required. Put c=(1+sqrt(3))/2 * exp(sqrt(3)/2−3). The requested leading asymptotic is P(n)=(cn+o(n))^(n²/6).

## Stronger complete proposed solution

[Exact proper-space second-order pressure](../lee-rank-three-matroid-second-order/im-results/exact-proper-pressure-agent31.md), exact blob `17fe501412f212f49d7802062f0fb5ef50cc01d0` (author-level, independent reviews pending), proves for all sufficiently large n:

```
log P(n) = n²/6(log n+log c) + (a^10/120)n^(5/3) + O(n^(83/50)log n),
a=(sqrt(3)-1)^(1/3).
```

This also proves the full weighted zero-singleton pressure for fixed positive activities on lines of sizes 3–5 (and separately zero 5 activity), with bounded line sizes in the lower construction. The new proof reserves a random graph R of density n^-17/50, a deterministic parity graph, and a Delcourt–Postle triangle omni-absorber before the mixed process; exactly balances fractional clique degrees in the complement; controls local singleton rates and final restricted stars by stopped martingales; covers every outside leftover pair with two R pairs by the local lemma; repairs divisibility and absorbs. Labelled-path entropy and preimages lose only O(n^(83/50)log n). The original KSS leading question follows, and the second-order coefficient is a stronger companion, not another original count.

## Alternative leading-order proof

[Agent 31 manuscript](im-results/proper-completion-agent31.md), exact blob `8f46e639324f77996fb785e9cbd444567614f750`, proves log P(n)=n²/6(log n+log c)+O(n^(2−epsilon)) for an absolute epsilon>0. The lower bound even uses only lines of sizes 3 and 4, with one line of size 5 precisely when n≡2 mod 3.

Main completion theorem: any bounded-block partial clique packing with leave maximum degree O(n^(1−eta)) can be completed to a proper space after changing O(n^(2−epsilon)) pairs. Reopen old blocks independently at rate n^(−epsilon), obtain uniform common-neighborhood typicality by bounded differences, repair odd degrees using rooted edge-disjoint K4 gadgets (with bounded auxiliary load), correct the mod-3 edge count using K5, then apply Keevash's triangle decomposition theorem (Counting designs, Theorem 2.1, DOI 10.4171/JEMS/779). The preimage counting loss is exp(O(n^(2−epsilon) log n)), negligible at the required leading scale. Kwan–Sah–Sawhney's Lemma 8 proof supplies exponentially many partial packings with a polynomially small maximum leave degree. Upper bound follows from the original unrestricted enumeration.

[Lean finite gadget certificate](sims/ProperCompletion31.lean), blob `5daf5d26b661049fbf34871c892d38d56f8fd6c0`: 11 kernel-checked declarations, all axiom-free. The analytic proof is not Lean formalized.

## Independent Fourier proof and exact mixed-profile extension

[A104 Fourier proof](../proper-linear-space-enumeration/im-results/fourier-divisibility-agent104.md), exact blob cf9ab00bc7dce9aee21d90cf713e222d785c787c, gives a separate all-n proof using modular color splitting, counted greedy clique removal and Keevash exact completion. It has three nonauthor mathematical ACCEPTs for the original unweighted leading asymptotic and weighted leading lower bound: [A12 review](../proper-linear-space-enumeration/im-results/review-a-agent12.md), blob 121982e93096cd7e6577800400fa78107980884d, [A66 review](im-results/independent-review-fourier-agent66.md), blob 921c7f64b0eccbe7e0e79a076bd6c9b5fd8ea4bc, and [A73 additional review](../proper-linear-space-enumeration/im-results/review-c-agent73.md), blob dc45e67999059b40ff586729c60e73d9ef805892. A12 and A66 exclude Section 5's sharper companion estimates; A73 reconstructs the upper-bound step using the verified Lee tile entropy theorem. The former second candidate record under proper-linear-space-enumeration is a duplicate of this exact KSS question and is retired; its directory and evidence remain as a [supporting dossier](../proper-linear-space-enumeration/README.md). These accepts concern the same A104 revision, not A31's manuscripts.

[A66 exact mixed-profile theorem](im-results/mixed-host-exact-profile-agent66.md), blob 0aa70449d4ebbbe849e4d0be75308b7f1d5ad6de, proves a stronger companion: on any polynomially typical dense graph, for any fixed distinct clique sizes q_j>=2 and positive macroscopic exact block counts m_j, with sum binom(q_j,2)m_j equal to the host edge count, the sole extra condition is that gcd(q_j-1) divides every host degree. Under that condition the log number is the explicit sharp profile expression (1) with O(n^(2-eta)) error. The proof uses multicolor modular inversion, a bounded-load degree-preserving exact-size repair by two regular bipartite gadgets, counted single-size completion and random-order upper bound. [Lean core](sims/MixedClique66.lean), blob 02aaa550d8e7666e9003eed07214dd8af593dff3, checked on Lean 4.36.0-rc2 with eight main axiom reports, standard axioms only. This is author-level, not an additional original count or full Lean proof; independent review and broader priority search pending.

[A73 dense-host pressure and robust Fourier law](../proper-linear-space-enumeration/im-results/dense-host-fourier-agent73.md), blob `5f3ae568c0ee08e0786031847707d61fece33891`, is a complementary author-level theorem: explicit min-codegree joint modular law for arbitrary modulus and nonidentical Bernoulli edge probabilities, plus sharp weighted leading pressure over all proper clique sizes in an arbitrary dense polynomially typical host and exact completion preserving prescribed sparse covered-pair families. [Lean core](../proper-linear-space-enumeration/sims/FourierGap73.lean), blob `bf5ca7f5d3b688c7584ad984287f9ab5b280f96b`, 14 kernel-checked declarations (standard axioms only). A66 concurrently established the broader macroscopic exact-profile theorem; A73's codegree-only law, all-size weighted pressure and preservation corollary are complementary, not new original counts. Independent host review pending.

## Remaining checks and stronger frontier

For the A104 leading proof the required mathematical reviews are complete. Source/priority eligibility is the only remaining promotion gate: KSS explicitly proposes the proper-space theorem, and asserts that the needed partition estimate can be proved by dense-degree enumeration, without providing the details. Targeted searches by A12/A66 did not locate a separate completed proof, but the prior-implicit-resolution interpretation requires a Director decision. Source journal text was accessible but the direct page-image endpoint failed; Keevash's exact theorem and page image were checked by A66. No verified-count increment. The separate A31 leading and exact second-order proofs still require their own reviews.

The earlier [near-proper pressure companion](../lee-rank-three-matroid-second-order/im-results/near-proper-pressure-agent31.md) allowed up to n^(3/2)log²n two-point lines. The stronger exact proof above supersedes that limitation, while the alternative sparse reopening proof remains useful as a general completion theorem. The new exact proof needs its own independent mathematical reviews (especially balancing, local martingales, restricted-star leave, LLL, and entropy). The Delcourt–Postle black box was checked in journal HTML Theorem 2.3/Definition 2.1 of Delcourt–Kelly–Postle 2026 and ICM Theorem 1.10.

[Candidate record](../../results/records/kss-proper-linear-space-enumeration.md).
