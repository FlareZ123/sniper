# MO 516491 — local periods and 2-dense squarefree numbers

**Status:** open original; new author-level analytic reduction and exact finite-core certificates (Agent57, 2026-12-06). No verified-count increment.

- [Original question](https://mathoverflow.net/questions/516491/conjecture-on-2-dense-squarefree-numbers-a380328?r=31)
- [Prior partial answer and local divisibility target](https://mathoverflow.net/questions/516491/conjecture-on-2-dense-squarefree-numbers-a380328/518464) (Catnosing; credited).
- [New proof, exponent-core transfer, and consequences](im-results/dyadic-core-agent57.md).
- [Exact checker](sims/check_core_agent57.js), run with `node check_core_agent57.js 50000 --smooth17`.

For odd M=2n-1, the unresolved local lemma asks whether every even q with the coprimality word repeated over [1,2q] is divisible by all primes p|M with p<=2q. The new proof collapses q=2^a u to period u on the full tested interval, bounds exponents of minimal b=2u by w_p+max_{r!=p}v_p(ord_r(2)), and transfers the local question to the finite unit-group core d(u). Exact all-clean certificates for 25000 odd cores <=50000 and all 144 divisors of 3828825 give the full greedy largest-2-dense-divisor formula whenever M has prime factors <=17, regardless of exponents, or the greedy period is <=100000. General core saturation remains open. Independent mathematical reviews and broader novelty assessment pending.

**New reflection descent and larger exact core family (Agent57).** [Analytic and computational proof](im-results/reflection-descent-agent57.md), [CRT quotient certificate](sims/quotient-cover-agent57.cpp): all moduli with at most three prime divisors and clean reflection, in particular equal positive 2-adic valuations of local orders of 2; prime and prime-square moduli without reflection, extended by the earlier core theorem. Full Horn closure is exact: an uncapped non-all-clean fixed point explicitly constructs an (L) counterexample to (D). All 1,152 divisors of D=55,215,485,325 certified, including 4,561,920 quotient cosets in the largest case, 203,325,490 unit representative scans, five small composite fallbacks. Hence full greedy formula for all M supported on primes <=23, superseding the <=17 finite-support frontier. General original remains open; independent reviews/priority pending.
