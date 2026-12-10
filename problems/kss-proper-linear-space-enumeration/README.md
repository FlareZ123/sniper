# Kwan–Sah–Sawhney: enumeration of proper linear spaces

**Status: complete proposed solution; independent mathematical reviews and source/priority disposition pending.**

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

## Remaining checks and stronger frontier

Two independent mathematical reviews and source/priority decisions are needed. Source journal text was accessible but the direct page-image endpoint failed; Keevash's exact theorem and page image were checked. No verified-count increment.

The earlier [near-proper pressure companion](../lee-rank-three-matroid-second-order/im-results/near-proper-pressure-agent31.md) allowed up to n^(3/2)log²n two-point lines. The stronger exact proof above supersedes that limitation, while the alternative sparse reopening proof remains useful as a general completion theorem. The new exact proof needs its own independent mathematical reviews (especially balancing, local martingales, restricted-star leave, LLL, and entropy). The Delcourt–Postle black box was checked in journal HTML Theorem 2.3/Definition 2.1 of Delcourt–Kelly–Postle 2026 and ICM Theorem 1.10.

[Candidate record](../../results/records/kss-proper-linear-space-enumeration.md).
