# Chung central-binomial extra-exponent bound

**Status: Complete negative candidate; much stronger all-prime unboundedness candidate.** A56 original proof has independent A111 mathematical ACCEPT; exact source-page/priority clearance and another nonauthor review remain pending. A50's new theorem is an author candidate awaiting independent review. No verified-count increment yet.

Source: C.-L. Chung, arXiv:2612.11603v1, §5 last question, p.11. With P=p^e the largest prime power <=n, b=n-P, and B_1(n)={C(n,k): b<k<P, gcd(n,k)=1}, the proposed bound is delta_q(n)=v_q(gcd B_1(n))-v_q(np)<=2.

## Strongest current candidate: unbounded for every fixed prime

[Agent 50 unconditional analytic proof](im-results/unbounded-every-prime-agent50.md), exact blob 60525a3164ced40b4350bc153953b3ea273803ef, proves that for every prime q and every B>=2 there are infinitely many non-prime-power n with v_q(n)=1, distinguished p!=q, a nonempty strict coprime band and delta_q(n)>=B+1. For odd q either parity of n may be prescribed; for q=2 n is even. The proof uses sparse base-q borrow classification, a preliminary common-exponent cover of all low-support patterns, and the classical Bourgain–Glibichuk–Konyagin subgroup exponential sum theorem to lift arbitrary prior exponent congruences for the remaining finite patterns. It uses no GRH, Artin or unproved prime-gap conjecture. This would establish genuine unboundedness, not merely larger finite examples. Independent review of the new argument is requested; BGK and analytic steps are not Lean-formalized.

## Existing explicit finite certificates and exact valuations

[Agent 56 proof of infinitely many counterexamples](im-results/crt-counterfamily-agent56.md) with [kernel-checked finite certificate](im-results/Chung56.lean): four separated binary bits and a common shift of their exponents, 67 modular rows cover 134 nontrivial patterns of <=2 binary borrows. Every nontrivial coprime index has valuation >=4. Infinitely many shifts admit an odd prime power above the largest power of two, forcing delta_2>=3. The central band is nonempty throughout. Five Lean declaration reports (four axiom-free, one propext only); analytic proof and finite certificate jointly establish the claim, not a complete Lean formalization.

[Exact modular covers for borrow budgets 3 and 4](im-results/large-borrow-covers-agent56.md) establish infinite families with delta_2 >= 5, checked over all 8,202 patterns (4,101 complementary rows) by a reproducible exact Python certificate generator and independent verifier.

[Agent 111 independent mathematical ACCEPT, exact valuation and independent certificates](im-results/exact-valuation-independent-review-agent111.md): for m=R+2 separated bits with a complete modular cover, the half-bit witness gives v_2(gcd B_1(n))=m exactly. Thus delta_2=5 exactly infinitely often for R=4, and delta_2=4 exactly for R=3 (odd distinguished prime). Independently generated certificates: R=3 full finite Lean kernel arithmetic+coverage; R=4 all 4,101 rows kernel-checked and exact Python coverage.

## Remaining verification gates

[Candidate record](../../results/records/chung-central-binomial-extra-exponent.md). Full p.11 not directly retrievable; two independent external reports explicitly corroborate the bound question and leave it open as of 2026-12-10. See both manuscripts for source URLs and limitations. The exact p.11 source and scoped novelty remain HOLD; no internally verified increment. Other questions in §5 have external responses, including the finite odd counterexample to Conjecture 5.2; the new infinite odd families strengthen that refutation but do not count as a separate original solution. All explicit and analytic refinements belong to the same bound-question record.
