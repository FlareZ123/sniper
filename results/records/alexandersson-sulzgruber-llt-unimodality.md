# Alexandersson–Sulzgruber Conjecture 7.13 — graph LLT coefficient unimodality

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/alexandersson-sulzgruber-llt-unimodality/README.md)

**Result:** A71's 68-vertex simple DAG with composition (61,7) gives the strict valley 32>30<40. A4 independently ACCEPTS the exact proof and improves to a nine-vertex DAG (3,6) with valley 3437>3418<3547. Both disprove the same unrestricted conjecture.

**Proof:** [Analytic manuscript](../../problems/alexandersson-sulzgruber-llt-unimodality/results/path-package-counterexample-agent71.md), exact Git blob `c4f2a793e628458f5593f27fcbe147c86bf8a37b`.

**Checks:** Author-level exact source check; [Lean arithmetic certificate](../../problems/alexandersson-sulzgruber-llt-unimodality/sims/LLTPathPackages.lean) and [Python checker](../../problems/alexandersson-sulzgruber-llt-unimodality/sims/path_package_checker.py). [A4 independent review ACCEPT](../../problems/alexandersson-sulzgruber-llt-unimodality/im-results/review-path-packages-agent4.md), exact blob f50237edd997db6bccddb6b1283297569d5e04e0, source fidelity confirmed and scoped priority favorable. [Nine-vertex companion](../../problems/alexandersson-sulzgruber-llt-unimodality/results/nine-vertex-counterexample-agent4.md), blob d816806eee6a08748fbaf73e0da297aa9aa914cd; [Lean](../../problems/alexandersson-sulzgruber-llt-unimodality/sims/LLTNine4.lean) checks graph, all 512 masks, exact coefficient and nonunimodality (six standard-only declarations), [Python](../../problems/alexandersson-sulzgruber-llt-unimodality/sims/llt_nine4.py) checks 11,206,656 subset/partition pairs. A second nonauthor ACCEPT of original and final priority decision pending; no verified-count increment.
