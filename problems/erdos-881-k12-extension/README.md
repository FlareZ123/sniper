# Erdős Problem #881: the order-12 case

**Status: active research target. No complete proof or counterexample established.**

## Exact target

Determine whether there exists a set A of nonnegative integers such that:

1. A is an asymptotic additive basis of order 12: every sufficiently large integer is a sum of exactly 12 (not necessarily distinct) elements of A.
2. A is minimal at order 12: for every infinite subset B of A, the complement A \ B is not an asymptotic basis of order 12.
3. No infinite subset can be deleted while leaving an order-13 basis: for every infinite B subset A, A \ B is not an asymptotic basis of order 13.

This is the order-12 counterexample instance of Erdős Problem #881. It is a follow-on target, not a claim that the universal problem remains open: the universal assertion has already been disproved at order 17.

## Literature and open-status evidence

- Guillabert and Camelo, [arXiv:2612.07791](https://arxiv.org/abs/2612.07791) (4 December 2026), construct a counterexample at order 17 and provide a Lean formalization: [their Lean repository](https://github.com/max-otc/crx-erdos-881).
- Their Section 8 discusses extending the residue-trap construction to orders k at least 13 and identifies k=12 as the boundary case not settled by their displayed exponent choice.
- The [Erdős Problem #881 page](https://www.erdosproblems.com/881) is useful historical context; its status predates the 4 December 2026 order-17 disproof.
- A search of this repository's problem portfolio and Issues found no existing #881 / minimal-asymptotic-basis investigation. This is a repository-overlap check, not an exhaustive external novelty claim.

## Strongest current route

Write w = k - 1 = 11 and use planted groups of size g = w - 2 = 9.

1. **Planting interval.** For a target group sum κ satisfying 127L/2 ≤ κ ≤ 129L/2, choose the eight free labels in J = (13L/2, 7L] and define the ninth as κ minus their sum. The eight free labels sum to (52L, 56L]; hence the last label lies in [15L/2, 25L/2). All nine labels therefore lie in (4L, 13L], the same admissible range used by the order-17 construction. For even L, |J| = L/2.
2. **B5 collision avoidance (P2).** Each of the two words has five slots. If the signed multiplicity difference were a nonzero constant on all nine labels of one group, one word would have to contain all nine labels, impossible with five slots. Thus some free coordinate has nonzero coefficient in the planted-sum equation. The resulting bad-event probability is at most 1/|J|. This sharpens the published coarse 14 > 10 count and is kernel-checked in the accompanying Lean file.
3. **No 13-sum (P3).** The residue argument gives at least two old slots, so at most eleven of the thirteen slots are planted. If planted multiplicities are constant within every nine-label group, a nonzero group uses nine slots; since 18 > 11, at most one group can occur, with multiplicity one. Exactly four slots remain, and the R4 obstruction rules out that representation. The arithmetic core is kernel-checked.
4. **Exponent choice.** A candidate choice is beta = 14, theta = 15, gamma = 151, with K = nu^beta, old-set bound nu^theta, and E = nu^gamma / 128. It satisfies the six exponent inequalities obtained by specializing the displayed N1, N2, N4, N5/N6, N7 and N8 counting bounds to w = 11:
   - theta >= beta + 1;
   - gamma >= 10 theta + 1;
   - beta w >= gamma + 2;
   - gamma >= beta (w - 1) + 2;
   - 2 gamma >= beta (2w - 1) + 2;
   - gamma >= 10 beta + 1.
   Lean checks this integer certificate. This is evidence that the exponent bottleneck can be closed; it is not by itself a proof that every finite-counting and stage constant in the full construction works.

## Remaining proof obligations

- Generalize the BEL/LEV/LOW coverage argument from 15 small rows and 16 labels to 10 small rows and 11 labels, including all collision, congruence, and missed-target estimates.
- Complete the P1/P2/P3 finite counting with the nine-label planting group, the new interval J, and explicit constants.
- Generalize the start-state and stage induction with D = 2^15, Lambda = 2^151, and 152 phases per level; check every threshold and every use of the order parameter.
- Produce one self-contained proof of the order-12 statement, formalize the construction end-to-end where practical, and obtain two independent persistent-identity reviews before calling it internally verified.

The accompanying Lean files formalize the exact order-12 statement and the finite counting sublemmas only. They do **not** formalize the residue-trap construction or establish an order-12 counterexample.
