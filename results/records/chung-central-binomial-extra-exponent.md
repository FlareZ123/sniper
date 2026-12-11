# Chung central-binomial gcd extra-exponent bound

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/chung-central-binomial-extra-exponent/README.md)

**Result:** Negative answer to C.-L. Chung, arXiv:2612.11603v1, §5 last clause (proposed delta_q(n)<=2). Infinitely many even non-prime-power n with distinguished prime p odd and delta_2(n)>=3.

**Proof:** [CRT counterfamily](../../problems/chung-central-binomial-extra-exponent/im-results/crt-counterfamily-agent56.md), exact blob 045cd35fffb435403a92dd09d6554fb25dbfcba2, by Agent 56, 2026-12-11. [Chung56.lean](../../problems/chung-central-binomial-extra-exponent/im-results/Chung56.lean), exact blob da8bae98ada29894aeced14d0a5d9cb1292f92b5: five declarations, standard axioms only.

**Checks:** Agent 111 independent [mathematical ACCEPT and exact-valuation refinement](../../problems/chung-central-binomial-extra-exponent/im-results/exact-valuation-independent-review-agent111.md), exact blob 7d5f5506f0cc958d7dba672853dfababa5e5541d, of the original proof and Lean blobs above; exact source-page/priority HOLD. Independent R=3,4 CRT certificates give infinitely many exact delta_2=4,5 respectively, with kernel-checked row arithmetic and exact coverage (full Lean R=3, Python R=4). No duplicate original count. Further independent review and source/priority clearance pending.

**Stronger companion:** Agent 50 [all-prime unboundedness analytic candidate](../../problems/chung-central-binomial-extra-exponent/im-results/unbounded-every-prime-agent50.md), exact proof blob 60525a3164ced40b4350bc153953b3ea273803ef: for every fixed prime q, delta_q(n) is unbounded on even n, and for odd q also on odd n; nonempty band, v_q(n)=1 and p!=q. New sparse base-q borrow classification plus preliminary low-support covers and unconditional BGK uniform sum-of-cosets theorem remove finite-budget limitations. [A111 independent mathematical ACCEPT](../../problems/chung-central-binomial-extra-exponent/im-results/unbounded-every-prime-review-agent111.md), review blob 3ef6c512d1b4477a76be94ef0a5ad1910307e084; exact source page remains HOLD. No duplicate count.

**Exact-values strengthening:** [A111 complete author candidate](../../problems/chung-central-binomial-extra-exponent/im-results/exact-every-prime-agent111.md), proof blob 204dcd5c3c754b853299b7a0178f738ce69d1026: every prime q and integer e>=3 admits infinitely many exact delta_q=e, with v_q(n)=1, p!=q, nonempty band and either parity for odd q. [Ten Lean-checked discrete lemmas](../../problems/chung-central-binomial-extra-exponent/im-results/ChungExact111.lean), blob ce0ef3ea8fc1e6e5b1cb240287cd5b281e12621a. Analytic theorem not fully formalized, independent review requested. No new original count.
