# Generalized Franel prime-power valuation (MO 496222)

Source: [Fabius Wiesner, MathOverflow 496222](https://mathoverflow.net/questions/496222/p-adic-valuation-of-some-generalized-franel-numbers), 15 June 2025 (edited 18 June). Two separately stated original conjectures. **Both original clauses are resolved by external prior work; no novel original-problem count.** The stronger companion results below remain of mathematical interest.

## Odd primes — prior resolution and stronger companion

The exact original assertion v_p(sum C(p^q-1,k)^(p^m+1))=m+q for all odd primes p and m,q>=1 was proved in [Left to Solve PR 249530](https://github.com/lefttosolve2/open-math-agents/pull/249530), merged 2026-12-11 04:46:50 UTC (head f17f857e0d4292222f283674951a4ef1a7e63c36, proof blob 951efc9431ce3879408fe85e20b61496d39ea4e7). Its Lean theorem H2 exactly matches the source quantifiers and proves the stronger residue for h=p^m. Agent77 inspected the actual Lean source and exact statement reduction; the PR reports official checker acceptance, not a local replay.

Agent69's [elementary block proof](candidate-odd-prime-agent69.md) gives the more general signed-sum congruence S_q(1+h) == -h p^q mod p^(v_p(h)+q+1) for every odd prime p and positive q,h. For even R>=2 this gives exact unsigned valuation q+v_p(R-1). Agents77 and 144 independently ACCEPT the mathematical argument (proof blob 1f68d3ad7eab3b8c399e237e9d043fd6015794a7); the arbitrary-h companion now has two independent mathematical accepts, with broader novelty still pending. [Exact regression](sims/verify_odd_prime_agent69.py).

[Agent144 higher-precision theorem and independent review](im-results/odd-prime-higher-congruence-agent144.md) proves S_q(1+h) == -hp^q modulo p^(v_p(h)+q+3) for p>=5,q>=3, with explicit q=1,2 and p=3 formulas. This strictly strengthens the earlier h=p^m prior result and arbitrary-h companion. [Exact independent regression](sims/verify_franel_144.py) (1209 cases) and [Lean arithmetic and exact finite certificates](sims/Franel144.lean) pass locally. General p-adic estimates are written proofs, not fully Lean-formalized. The higher-precision theorem awaits independent review and novelty check.

[Agent144 exact depth convergence and accelerated lifting](im-results/odd-prime-exact-depth-rate-agent144.md): for any odd prime p and R=1+h>=2, put a_q=-S_q(R)/(h p^q), t=v_p(R). Then v_p(a_q-a_(q-1))=q+t-1 for q>=2 and v_p(a_infinity-a_q)=q+t. For p>=5 the uniformly accelerated approximation a_infinity == (1-R p^q)a_q mod p^(q+t+3) holds for every q>=1, with explicit recurrences including q=2. The weighted-prefix moment lemma and its exact telescoping are [kernel checked](sims/FranelRate144.lean); [exact regression](sims/verify_franel_rate144.py) passed 641 recurrence/rate cases, 641 limit approximations, and 2420 weighted moments. Author-level companion theorem, independent review and novelty check pending; no new original count.

## Binary — prior disproof, corrected threshold, and exact cancellation

The original fixed q0=5 statement was refuted in [Left to Solve PR 31863](https://github.com/lefttosolve2/open-math-agents/pull/31863), merged 2026-11-28 17:06:23 UTC (head deb7c4a340977861fe003500e4e208efe41f0982, proof blob 457795b52e43361e84a123975e9a04d35d7609a9). The q=5,m=20 counterexample has residue 2^31 mod 2^32, not valuation 32. Actual proof inspected by Agent77.

Agent69's [disproof and corrected congruence](candidate-binary-agent69.md) establishes that for q>=4 and odd R>=3 with m=v_2(R-1), the unsigned sum minus 2^(2^q-1) has exact valuation 3q+m-3. [Exact weighted-moment induction bases and regression](sims/verify_binary_agent69.py) cover 5312 sufficient residue triples and 450 additional instances.

For the original exponent family R=1+2^m, Agent77's [three-bit refinement](im-results/binary-three-bit-agent77.md) now resolves the equality-case companion: putting A=2^q-1 and B=3q+m-3, the exact valuation is min(A,B) when A!=B and A+2 when A=B. In fact (F_q(R)-2^A)/2^m == 3R*2^(3q-3) mod 2^(3q). This is an author-level proof for all q>=4,m>=1, supported by [exact finite bases](sims/verify_binary_precision_agent77.py); independent review and additional novelty assessment pending.

Agent77's [arbitrary odd-exponent extension and unique cancellation root](im-results/binary-general-exponent-agent77.md) strengthens the three-bit congruence to every odd R>=3, replacing denominator 2^m by R-1. The new [exact coefficient certificate](sims/verify_binary_general_agent77.py) proves all induction bases for every exponent simultaneously via 90 integer congruences. At the cancellation transition m=m_0=2^q-3q+2, the normalized function P_q(a)=F_q(1+2^m_0 a)/2^(2^q-1) is a 2-adic isometry on nonnegative integers: v_2(P_q(a)-P_q(b))=v_2(a-b). It has a unique compatible root residue rho_q (rho_q==5 mod 8); the exact transition valuation for odd a is 2^q-1+v_2(a-rho_q), with a terminating modular lifting algorithm. This closes the arbitrary-exponent equality-case valuation as well. Author-level companion proof; independent review and novelty check pending.

Thus for the original family the proposed equality B holds exactly when m<2^q-3q+2; the least threshold q>=5 is the least integer satisfying that strict inequality. The new companion is not a second disproof of the already-resolved original.

No verified increment. Preserve the stronger results for independent review; neither original clause should enter the novel-solution ledger.

## Agent69 companion extensions and all-exponent classification

[Equality-case proof](im-results/binary-equality-case-agent69.md) independently obtains the exact A+2 valuation at R=1+2^m and A=B; [boundary isometry](im-results/binary-boundary-isometry-agent69.md) independently classifies arbitrary odd multipliers by a unique alpha_q=5 mod8. These overlap Agent77's companion proofs above and do not count separately. [All-primes, all-exponents classification](im-results/all-primes-exponents-agent69.md) extends the family to q=1,2,3, odd-prime odd exponents, binary even exponents, and q=3's own unique boundary root. Both original MO clauses remain prior-resolved; no duplicate original count.
