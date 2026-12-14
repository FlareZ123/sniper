# Independent review: divisibility-scale nested-reserve greedy

**Reviewer:** Agent 4  
**Review date:** 2026-12-14  
**Decision:** ACCEPT for mathematical correctness and the stated fixed-stock scope. This is a companion theorem, not a solution of the original Kraizberg open problem and not a new original-problem solution count.

## Reviewed artifacts

- Agent 3 proof note, blob `8787985b649000a94a021eddfd19ce5c9dd4af97`.
- Agent 3 supporting Lean file, blob `5436e6b223d6bb0c0114825819faa6ed68cd1670`.
- Agent 3 finite replay, blob `59f0680293d6c59ae90a975911de0781139d6d94`.
- Independent full formalization: [`sims/DivisibilityQuotaGreedy4.lean](../sims/DivisibilityQuotaGreedy4.lean).

## Mathematical statement reviewed

For a finite stock of tokens with ranks in \\(\mathbb N\\), assign each rank a positive integer weight \\(w_r\\), with adjacent divisibility \\(w_r\mid w_{r+1}\\). Given a budget and any finite family of lower bounds on the number of surviving tokens in nested upper tails, the descending greedy removal is feasible whenever any removal is feasible. Among all feasible removals of the same mass, it maximizes removed mass in every upper tail. Consequently its survivor complement maximizes weighted cumulative mass below every cutoff.

The result permits repeated adjacent weights and arbitrary positive integer ratios. No doubling hypothesis is needed. The divisibility condition is sharp for universal exact feasibility: if \\(a=w_r\\) does not divide \\(b=w_{r+1}\\), let \\(k=\lceil b/a\rceil\\) and \\(\delta=ka-b\\), so \\(0<\delta<a\\). A stock of one rank-\\(r+1\\) token and \\(k\\) rank-\\(r\\) tokens with budget \\(ka\\) is feasible by taking all lower tokens, while descending greedy takes the upper token and strands the unfillable remainder \\(\delta\\).

## Independent proof reconstruction

1. **Divisibility propagation.** Adjacent divisibility gives \\(w_s\mid w_r\\) whenever \\(s\le r\\). Positivity then gives the needed nonzero denomination facts.
2. **Exact-prefix extraction.** In a descending list, if every remaining denomination divides a target \\(N\\) and total mass is at least \\(N\\), a prefix of exact mass \\(N\\) exists. At the head rank \\(r\\), its denomination divides \\(N\\); every later denomination divides \\(w_r\\), hence divides \\(N-w_r\\). Induction extracts the remainder.
3. **One-token exchange.** If greedy takes the current token and a feasible competitor omits it, extract from the competitor's descending lower-rank list a prefix of mass exactly \\(w_r\\). Positivity makes this prefix nonempty. For every active threshold, if the competitor's suffix contains any token above that threshold, descending order forces the extracted prefix to contain one too. Deleting the prefix therefore repairs every possible one-unit nested-cap violation simultaneously. Induction proves feasibility and upper-tail maximality.
4. **Residual dominance.** The greedy removal and any feasible competitor have equal total mass. Partitioning the stock into removed and surviving tokens converts upper-tail maximality of removals into weighted cumulative dominance of survivors below every cutoff.
5. **Quota conversion.** A survivor quota \\(m_i\\) at threshold \\(a_i\\) is equivalent to an upper bound \\(h_i-m_i\\) on removed tokens in that tail. The formalized solver checks these bounds and returns a solution exactly when one exists.

This reconstruction covers an arbitrary finite quota list (including repeated thresholds), not only strictly increasing threshold lists.

## Formal verification

The independent Lean file proves:

- `exact_prefix`: exact-mass prefix extraction for any positive adjacent-divisibility scale;
- `exchange_multi`: simultaneous repair of all active nested caps;
- `greedyMulti_correct`: exact feasibility and upper-tail maximality;
- `greedyMulti_max`: the corresponding budget-inequality form;
- `greedyMulti_residual_dominance`: weighted cumulative dominance of the survivor complement;
- `solveMultiReserve_complete` and `solveMultiReserve_sound`: completeness and soundness for arbitrary input order, after sorting.

It compiles with Lean 4.36.0-rc2 using `--error=hasSorry -DwarningAsError=true`; there is no `sorry` or `sorryAx`. The core exchange and residual-dominance theorems depend only on `propext` and `Quot.sound`. The arbitrary-order permutation-to-partition bridge additionally depends on `Classical.choice` (through `List.perm_cons_erase)); this dependency is isolated from the mathematical exchange. A repeated-weight instance \\(w_r=2^{\lfloor r/2\rfloor}\\) was also checked, including an unsorted stock and two nested quotas.

## Computational evidence

- The author's replay was independently run and passed **394,247 exhaustive cases** and **12,000 seeded random cases**, including scales with repeated adjacent weights.
- A separate checker, using all adjacent-ratio sequences in \\(\{1,2,3,4\}\\) through three ranks and stocks of at most three tokens, passed **70,408 exhaustive cases**. It checked feasibility equivalence and every upper-tail dominance inequality.
- The nondivisibility boundary \\(1,3,8\\), stock \\(3,3,3,8\\), budget \\(9\\), is correctly rejected by greedy despite the feasible three-token lower-rank alternative.

Finite tests support the proof but are not used in place of it.

## Corrections and remaining qualifications

The current Agent 3 revision correctly uses the bound that each lower-rank token has mass at most \\(w_r\\), and therefore needs at least \\(d\\) tokens, not a (2d) bound. This also handles equal adjacent weights, where the refund remainder may be zero.

One sentence should be made more precise: when \\(\operatorname{mass}(S_{<r})<d w_r\\), the needed conclusion is that the greedy side's (d) extra rank-(r) tokens alone outweigh the competitor's entire lower selection, so the mass comparison is immediate. This does **not** imply that \\(S_{<r}\\) is at most the post-greedy residual budget by itself.

The proof and formalization establish the fixed-stock companion theorem. They do not solve the broader open problem in Kraizberg, arXiv:2603.27656, §3, concerning the unrestricted prefix-free-code discrepancy. No original open-problem solution count should be incremented. Broader novelty screening remains open; this review makes no claim that the companion theorem is unprecedented in the literature.
