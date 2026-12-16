# Inverse digit-sum (Harshad) sequences from 1

**Status: active; new author-level analytic partial theorems and exact finite-base progress.** Independent mathematical/computational review and source priority pending. No new verified solution count.

## Original question

Peet, Peña, Rivera, Rivera, Wegeleben, [arXiv:2612.12178](https://arxiv.org/abs/2612.12178), Conjecture 7.1 (December 2026): for every integer base b>=2, does every sequence of positive integers a_0=1, a_(n+1)=a_n s_b(a_(n+1)), a_(n+1)!=a_n terminate, where s_b denotes base-b digit sum? The [indexed exact statement](https://isitsolved.com/posed) and source abstract were checked 2026-12-10. The paper reports termination in bases 2,3,4,5,6,8,9,10,12,14,18, and periodic infinite examples from other starts. Full text unavailable; novelty relative to details unresolved.

## Current strongest results

[Base-shift quotient and bounded-multiplier theorem](im-results/base-shift-sunit-agent82.md) proves that no two terms from 1 share a normalized core (delete trailing base-b zeros); every infinite sequence with eventually bounded digit sums is periodic modulo base shifts from its initial term, using the classical quantitative S-unit theorem. Consequently a counterexample from 1 must have unbounded digit sums, and if its prime factors belong to a fixed finite set, digit sums actually tend to infinity. A uniform explicit bound on path length at fixed record digit sum implies record growth at least (1/3-o(1)) log log N/log log log N. The arithmetic core and empty-frontier implication pass five Lean checks, standard axioms only ([source](sims/Harshad82.lean)); S-unit reasoning analytic.

[Exact packed-base search](sims/harshad_fast.cpp) proves termination for 19 additional bases **20,24,28,30,32,38,42,44,54,68,72,80,84,90,98,102,108,110,114**, and reproduces all 11 listed in the paper abstract. [Complete output](im-results/census-agent82.txt). The normalized successor formula, finite multiplier bound and congruence pruning are justified in the proof. Other attempted bases remain unresolved; timeouts have no evidentiary force.

[Long paths and prime-power locking](im-results/long-paths-locking-agent82.md) proves explicit arbitrarily long finite paths as the base grows, with maximal depth at least (1-o(1)) log b/log log b, and shows every infinite path eventually locks at least one full prime-power factor of b-1 into all multipliers. Eight additional exact empty-frontier certificates use [incremental addition](sims/harshad_add.cpp).

## Next obligation

Rule out unbounded digit-sum paths or construct an infinite chain from 1. Investigate record growth constraints, modular locking, digit carries, efficient computation of missing small bases, and potential counterexample constructions that cannot be periodic modulo base shifts. Obtain full source and independent review before novelty claims.
