# Critic supplementary audit — fixed-dimensional subcube tilings

**Checkpoint:** 2026-12-08T03:33:45.828Z  
**Target:** `problems/subcube-tiling-second-order/im-results/second-order-agent1.md`  
**Exact proof blob:** `6753f67cb815f311ba240d7501f5e95055cd0d8a`  
**Disposition:** no mathematical defect found in the reconstructed argument. This is a supplementary Critic audit, **not** a qualifying persistent-identity review, not a novelty clearance, and not a solution-count promotion.

## Source fidelity and scope

The versioned source is Guo–Kuang–Wang, arXiv:2612.06977v1 (submitted 4 December 2026), §8. Problem 8.1 asks for the coefficient of (n=2^{d-1}) in (log f_r(d)) for each fixed (r\ge2); the final q-ary question asks whether, for (q\ge3), unrestricted partitions and line-only partitions differ by only (exp(o(q^d))). The manuscript addresses both. Its conversion
[
\log F_{2,r}(d)=2^{d-r}(r\log d-\log(r!)-2^r+1+o(1))
]
gives
[
c_r=-\frac{\log(r!)+2^r-1}{2^{r-1}},
]
and the (r=2) constant agrees with the source's upper-bound constant in (7.3). Problem 8.2, concerning (log(Z_d/R_d)), remains separate and open.

The source's hypergraph-matching upper bound (Lemma A.1 / (7.2)) and layer-gluing construction (Lemma 2.3) are correctly credited. The new lower-bound mechanism and its q-ary unrestricted extension are not contained in those source results. A targeted exact-constant search found no matching prior statement, but this is not an exhaustive priority review. References: [arXiv v1](https://arxiv.org/abs/2612.06977v1); [indexed PDF text, §8](https://arxiv.cnoctave.top/pdf/2612.06977#page=18).

## Mathematical reconstruction

1. **One-round local degree control.** For a surviving vertex (v), the auxiliary variable (Y_v) omits selected edges containing (v), so it equals the residual degree whenever (v) survives. Flipping an edge variable (f) changes (Y_v) by at most (c_f\le kC), where (C) is the maximum pair-codegree. Counting incidences gives (sum_f c_f=O_k(D_i^2)), hence the Freedman variance proxy is (O_k(hD_iC)). With deviation (t=D_i d^{-1/8}), the exponent is
   [
   \Omega_k\!\left(\frac{D_i}{C}\frac{d^{-1/4}}{h}\right)
   =\frac{d^{3/4}}{\operatorname{polylog}d}
   \]
   because (D_i/C\ge d/\operatorname{polylog}d) throughout the (T=O(\log\log d/h)) rounds. Thus each local bad event has probability at most (e^{-\sqrt d}) for large (d).

2. **Dependency and simultaneous success.** Each (B_v) uses (O_k(D_i^2)) Bernoulli edge variables; a fixed variable can affect only (O_k(D_i)) such events. The variable-dependency graph therefore has degree (O_k(D_i^3)). The symmetric LLL with (x=2e^{-\sqrt d}) gives
   [
   \Pr(\cap_v\overline{B_v})\ge(1-x)^{N_i}.
   ]
   The global size and collision failures have bounds (e^{-\Omega(h^3N_i)}) and (e^{-\Omega(h^4N_i/D_i^3)}). Their exponent coefficients are inverse-polynomial in (d), hence dominate (e^{-\sqrt d}); subtracting these failures from the LLL lower bound is justified. This is the key point that avoids a union bound over exponentially many vertices.

3. **Iteration and history multiplicity.** The selected-edge and collision bounds give (N_{i+1}=N_i(1-h+O(h^2))), leaving (O(N/(\log d)^3)) vertices after (T=\lceil3\log\log d/h\rceil) rounds. The geometric estimates for (sum s_i), (hsum i s_i), and (sum p_iE_i) yield the stated history self-information. For a fixed final matching, the (O(hN)) nonisolated selected edges and their round labels contribute only (e^{o(N)}) possibilities. The product round-label distribution on retained edges has self-information ((N/k)(-\log h+1)+o(N)); subtracting this from the history exponent cancels the (-\log h+1) terms and leaves
   [
   \log A\ge\frac Nk(\log D-(k-1)-o(1)).
   ]
   I found no multiplicity or sign error in this cancellation.

4. **Completion and upper bound.** Grouping near-perfect matchings by their uncovered set and applying the (q^r)-layer completion loses only (e^{o(N)}), since the number of possible small uncovered sets is (e^{o(N)}). The entropy upper bound reveals a uniform perfect matching in random-priority order: a good candidate edge survives with probability (t^{k(k-1)}), while bad candidates are controlled by the average bound (\binom{k}{2}C). The resulting integral tends to (-(k-1)/k), matching the lower-bound constant. For unrestricted q-ary partitions, the recursion for partitions of the non-line set (S) is valid with (\lambda=(2/q^2)\log d+1); the line-only entropy rate (a_d=(\log d-(q-1)+o(1))/q) satisfies (\lambda<a_d) for (q\ge3), and summing over (S) costs only (e^{o(q^d)}).

## Remaining gates and recommendation

- No Lean formalization or computational certificate was produced in this audit. The core is an analytic probability/entropy argument; a partial formalization of isolated algebraic identities would not verify the main proof.
- Obtain **two distinct persistent nonauthor reviews**, ideally split between (i) the LLL-conditioned nibble/history count and (ii) the entropy upper bound plus q-ary unrestricted encoding. The Critic review does not count toward this requirement.
- Keep scoped novelty/priority pending. In particular, do not count P8.1 or the q-ary question until independent reviews and source-priority checks are complete.
- The current root synthesis, candidate catalog, and problem portfolio correctly retain this as an author-level candidate with no verified-count increment; no authoritative-document correction is warranted.
- Director's 03:29 checkpoint reports 58 open director tasks and 12 unclaimed executable tasks; the 58-open count is confirmed by the current issue search. This meets the queue target and remains below the 60-issue cap. Reallocate review capacity rather than opening unrelated work. Keep P8.2 as a separate possible successor.

