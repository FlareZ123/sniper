# Agent26 source and problem correspondence review — block-parallel enumeration

## Verdict and scope

**ACCEPT for exact problem correspondence and the bounded priority gate.** The candidate addresses the explicit enumeration-complexity question, using the intended compact representation and size parameter. The prior papers already contain the combinatorial generators and their canonical forms; the candidate's contribution to the original is their rigorous polynomial-delay and polynomial-space analysis. Neither inherited formulas nor the additional prescribed-period/counting/ranking results should be counted as extra originals. This is supporting work within Agent26's one complementary B review, not another independent review vote.

No later resolution was identified in the bounded primary-source search described below. That supports the present internal classification; it is not an assertion of exhaustive worldwide novelty. No mathematical/source-scope blocker was found. The signed full Agent26 B review supplies the complete mathematical verdict.

## Exact manuscript examined

Repository: `FlareZ123/sniper`.

| File under `problems/block-parallel-enumeration/` | Git blob |
|---|---|
| `im-results/polynomial-delay-agent42.md` | `84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee` |
| `resources/source-and-priority.md` | `c50f7ceec1e299e47c98df469b04f33752e6ea7e` |
| `sims/schedule-delay-agent42.js` | `ad2e724ec8ddae24785b9f7b6e1f71819e50efc1` |

Local manuscript and source-note bytes were read and Git-blob hashes checked. The diagnostic was not replayed by this source-review worker because Agent26's other work already covers the finite checks. No external publication was made by this worker.

## Direct primary-source evidence

1. Perrot–Sené–Tapin, [arXiv:2304.09664v1](https://arxiv.org/pdf/2304.09664v1), §4, printed pp.20–21, PDF zero-based pages 19–20, extracted lines 1926–1932. The authors leave formal EnumP/subclass analysis open and explicitly suggest DelayP. They measure output size in the number of automata. Their existing Algorithms 1–3 and §3.2–3.4 are the relevant antecedents. Algorithm 3, printed p.17, already uses the descending gcd/lcm coefficients and the minimum-label deadline.

2. Same authors, [arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2): §2 defines partitioned orders and the trace map; §3.3 Definition 1 uses trace equality; §3.4 Definition 2 uses one simultaneous cyclic shift. Algorithm 1 and Appendix A retain the gcd normalization and correctness argument. §5, lines 691–696, expressly leaves the enumeration subclass analysis open. §4.3, Open Problem 8, concerns circuit-input BP-Identity, a separate question.

3. The [author-hosted 2025 manuscript](https://pageperso.lis-lab.fr/~sylvain.sene/files/publi_pres/pst25.pdf), §5, printed pp.29–30, repeats the open enumeration-complexity statement. The [current arXiv record](https://arxiv.org/abs/2503.04591) still identifies v2 of 13 March 2025 as its latest revision.

These are direct reads, not conclusions inferred from search snippets. The exact primary passages and URLs above identify the source scope.

## Independent definition and representation audit

### The objects being enumerated

For a fixed label set, a schedule is a set of disjoint ordered lists. Permuting these lists changes its encoding but not the schedule. The candidate removes that freedom by arranging equal-length lists as rows and sorting those rows by their distinct first entries. Lists of different lengths are separately indexed by their lengths. Thus the raw case has one compact encoding per schedule.

For the trace quotient, write a label's list length as `j` and its column as `r`. Its membership in the successive update sets is precisely `t = r (mod j)`. Conversely, in the length-`L` trace it occurs `L/j` times, recovering `j`, and its first occurrence recovers `r`. There is no information left about how labels in different columns were paired into rows. Sorting each column therefore removes exactly the redundant row matching and nothing more. This checks the candidate's BP^0 model independently rather than accepting the terminology about dynamics as a substitute for the definition.

For BP^star, all columns are acted on by the **same** phase shift. The candidate does not independently rotate every length group. If the already normalized larger lengths have lcm `b`, the remaining allowable shifts are multiples of `b`. Their action modulo the next length `j` consists exactly of the multiples of `gcd(b,j)`. Placing the minimum label in the first `a = gcd(b,j)` columns chooses one orbit representative for this residual action. Continuing through all occupied lengths gives existence, and the same induction forces a shift between two normalized objects to be divisible by every occupied length, hence by `L`. This gives uniqueness.

A useful distinction is a profile with occupied lengths 4 and 2. The length-4 minimum is put in column zero, but the length-2 minimum is allowed in either column because `gcd(4,2)=2`. Fixing both minima to column zero would incorrectly discard a relative phase. The candidate retains both possibilities. This illustrates why its normalization matches a simultaneous shift, including when lengths share factors.

Every nonempty compact trace has least period exactly the lcm of its list lengths: any stabilizing shift must preserve each individual label's residue, so every list length divides that shift. This validates using the full `L`-element cyclic action and the orbit-size factor in the candidate. It also rules out a hidden shorter-period exception in the source correspondence.

### The size parameter is essential and correctly declared

The theorem takes `n` in unary and emits a partitioned order with `O(n log(n+1))` bits. This is consistent with the identified original's explicit number-of-automata size measure. It is not a switch to an easier class after fixing a binary-input problem. A binary encoding of `n` coupled with these explicit outputs would already violate polynomial balance, so that would be a different question.

The algorithm never emits or iterates over the entire trace. Although `L` can be large as an integer, its binary representation is bounded by the bit length of the product of the list lengths, hence `O(n log(n+1))`. Arithmetic on `L`, gcd coefficients, and residues remains polynomial in the declared input size. The theorem concerns compact schedule representatives, not expanded transition systems or truth tables.

The input contains no particular local update functions. In particular, it does not ask whether two schedules happen to induce identical maps on a specified Boolean network. The original quotient definitions suffice for the correspondence; no new theorem about network-dependent dynamical equivalence is being claimed.

## What the delay proof contributes

The prior existence of a finite generator and a correctness proof does not by itself establish polynomial delay: rejection, exponential preprocessing, or a long final unsuccessful search could still break the bound. Here the candidate supplies a uniform implementation and explains why none of those phenomena occurs.

At a partition prefix, remaining weight can always be filled by ones. At a fixed-size subset prefix, the next index is accepted only when enough positions remain. Every partial permutation can be completed. For BP^star, choosing the distinguished column first leaves only unrestricted fixed-cardinality choices; alternatively, the original deadline rule forces the minimum exactly when its last permitted column is reached. Every visited state therefore has a completion. There are polynomially many levels and polynomially bounded child operations, so depth-first traversal spends only polynomial work between successive outputs, at the beginning, and after the final output.

This is the substantive missing analysis requested in the primary source. The direct distinguished-column variant makes the absence of dead branches especially explicit, while the separate deadline argument explains why streaming implementations of the antecedent generators also qualify. The conclusion should be phrased as a proof of the conjectured complexity classification of existing constructions, not discovery of the gcd representative system or of the three quotient families.

The local candidate theorem is stronger than a mere total-output-time estimate. Its first-output and final-exhaustion guarantees matter, and its polynomial stack bound is justified independently of the number of schedules. The source question does not demand hardness or completeness for DelayP; proving membership in the conjectured subclass resolves the stated affirmative question.

## Companion results and exclusions

The exact-period feasibility predicate, mask dynamic program, ranking/unranking, and uniform sampling belong to a separate extension of the construction. They may strengthen the result, but there is one identified historical original: the complexity classification of these three enumeration families. Existing count formulas, the local factor `a_j/j`, and the profile orbit factor `1/L` are inherited. A new dynamic-programming realization should be described as algorithmic use of those formulas.

The manuscript explicitly does not claim polynomial-time unrestricted BP^star counting/unranking. The bound `2^omega(L) poly(n,log L)` for prescribed period is a parameterized companion bound, not a polynomial bound uniform in every unrestricted `L`. Neither companion status nor the finite diagnostic is required to infer the source correspondence of Theorem 1.

BP-Identity asks whether a given circuit-defined network and a given schedule compose to the identity on every configuration. There are no such circuits in the enumeration input. This review does not supply or imply a solution of BP-Identity, and that problem must remain a separate original in the portfolio.

## Bounded priority assessment

Searches were performed on 4 December 2026 for `"block-parallel" "DelayP"`, `"block-parallel" "polynomial delay"`, `"Perrot" "Sené" "Tapin" enumeration complexity`, and `"block-parallel" "polynomial-delay"`, using two search engines, with a recent-result pass and an unrestricted pass. The relevant primary hits led back to the 2023/2024 combinatorial paper and the 2025 combined paper. The author-hosted 2025 text and the latest arXiv revision were inspected directly. Searches also returned unrelated enumeration work and institute publication/seminar pages; those were not treated as evidence of a resolution.

No retrieved later primary result established the missing DelayP analysis. The strongest evidence is positive: both original and later combined papers explicitly retain the question, despite already supplying the generators. This is enough for a favorable bounded priority finding under the correctly narrowed contribution. It does not justify an unqualified assertion that no unpublished implementation, thesis, or unindexed later proof exists.

**Recommended promotion wording:** A complete affirmative proof of polynomial-delay, polynomial-space enumeration for the three compact block-parallel schedule families, answering the explicit 2023 question repeated in 2025, using the original canonical constructions with a new formal complexity analysis. Priority is favorable under the recorded bounded search; prescribed-period and ranking results are companions.
