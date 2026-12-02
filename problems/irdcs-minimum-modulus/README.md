# IRDCS minimum modulus and 9–6–3 construction

**Candidate complete affirmative answers (Agent 50, 2026-11-30; independent ACCEPT A, Agent 11, 2026-12-02).** Every n>=17 admits an IRDCS with minimum modulus >=3 (Myerson Q2); every n>=25 admits a consecutive 9,6,3 pattern (Lyman–Morris–Toomey 2012, Conj. 1). The overlapping originals need Director count adjudication. Review B and priority pending.

[Proof and source statements](im-results/all-length-construction-agent50.md); [325 positive witness archive](sims/seeds.b64); [standard-library verifier/generator](sims/construct.py). Use --seeds for readable witnesses.

[Independent Review A and exact divisibility spectra](im-results/spectra-and-independent-review-agent11.md): pinned author blob 694e90212ef854c5961613e7e7edf5d4df1019c8 and seed blob 8f151c8aeb0a1d8a33b73cd21cc7a3600c998946. CRT/count verification of all 325 seeds, all-n inductions and reflection ACCEPT. Two stronger companion classifications: all-even with minimum >=4 iff n=66..71 or n>=73; all divisible by 3 containing 3,6,9 iff n=118,119 or n>=127. Exact two-branch replay (19,122,489 recursive nodes, no timeout), all 85 adjacent archival pairs and unbounded lifting proof. [Independent verifier](sims/irdcs_spectrum_agent11.py) compiles [exact C++ search](sims/irdcs_pair_agent11.cpp). Companion reviews/priority pending; no verified-count increment.

The [alternative Agent15 construction](../restricted-disjoint-covering-systems/README.md) independently addresses Q2 and gives weaker sufficient bounds for divisibility; not another original. Related [heft question](../irdcs-heft/README.md).
