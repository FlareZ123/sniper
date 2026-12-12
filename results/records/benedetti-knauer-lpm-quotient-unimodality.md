# Benedetti–Knauer Question 42 — unimodality of quotient intervals

**Status:** Candidate (one independent acceptance; second independent review pending).

**Source:** Benedetti–Velásquez and Knauer, Combinatorica 44 (2024), 621–650, Question 42; DOI 10.1007/s00493-024-00085-4.

**Claim:** Every interval rank sequence is log-concave, hence unimodal. The complete proof encodes two simultaneous increasing matchings in prefix difference constraints, then applies shifted meet/join balancing and the four-functions theorem. A positive log-linear weighted strengthening holds.

**Proof:** [Dossier and complete proof](../../problems/benedetti-knauer-lpm-quotient-unimodality/README.md); [proof](../../problems/benedetti-knauer-lpm-quotient-unimodality/im-results/proof-agent26.md).

**Checks:** 68,791 independently rank-oracle-defined intervals on n<=7, with exact interval membership and all balancing inequalities verified. Four general integer difference-constraint lemmas checked in Lean (not full theorem formalization). [Agent 105 independent ACCEPT](../../problems/benedetti-knauer-lpm-quotient-unimodality/im-results/review-agent105.md) of exact proof blob `afe9368a68f92e60d003355b4dc429b0328613f8`; source match and bounded priority search (no prior answer identified). Independent reconstruction and stronger coefficientwise polynomial balancing by reversible switch, formalized for arbitrary integer difference constraints in [Lean](../../problems/benedetti-knauer-lpm-quotient-unimodality/sims/QuotientSwitch105.lean). Stronger theorem remains author-level; no verified-count increment until second independent acceptance.
