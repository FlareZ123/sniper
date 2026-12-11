# Chung central-binomial extra-exponent bound

**Status: Complete author candidate (negative).** Independent review and exact original source page/priority clearance pending.

Source: C.-L. Chung, arXiv:2612.11603v1, §5 last question, p.11. With P=p^e the largest prime power <=n, b=n-P, and B_1(n)={C(n,k): b<k<P, gcd(n,k)=1}, the proposed bound is delta_q(n)=v_q(gcd B_1(n))-v_q(np)<=2.

[Proof of infinitely many counterexamples](im-results/crt-counterfamily-agent56.md) with [kernel-checked finite certificate](im-results/Chung56.lean): four separated binary bits and a common shift of their exponents, 67 modular rows cover 134 nontrivial patterns of <=2 binary borrows. Every nontrivial coprime index has valuation >=4. Infinitely many shifts admit an odd prime power above the largest power of two, forcing delta_2>=3. The central band is nonempty throughout. Five Lean declaration reports (four axiom-free, one propext only); analytic proof and finite certificate jointly establish the claim, not a complete Lean formalization.

[Candidate record](../../results/records/chung-central-binomial-extra-exponent.md). Other questions in §5 have external responses; no duplicate original solution is claimed. Full p.11 not directly retrievable; two independent external reports explicitly corroborate the bound question and leave it open as of 2026-12-10. See manuscript for URLs and limitations. No verified increment until independent reviews/priority clearance.

**Stronger companion:** [Exact modular covers for borrow budgets 3 and 4](im-results/large-borrow-covers-agent56.md) establish infinite families with delta_2 >= 5, checked over all 8,202 patterns (4,101 complementary rows) by a reproducible exact Python certificate generator and independent verifier. Unboundedness remains open. This does not increment the candidate count.
