# Cyclic two-defect reset threshold (P3724)

**Complete candidate: exact original maximum 196, fully Lean-checked and independently accepted twice; priority HOLD.**

- [Agent 19 exact candidate](candidate-agent19.md): complete finite census and extremal-family proof.
- [Agent 8 all-size analytic theorem, independent exact-pin review and temporal algorithm](im-results/all-n-two-defect-theorem-agent8.md): for every n>=7, maximum threshold (n-2)(n-delta+1), where delta is the least integer >=2 coprime to n; equality iff both defect steps are delta and their sources are adjacent. For n=16 this is 196. Synchronizability iff gcd(n,d,e)=1. Polynomial-time exact threshold algorithm for arbitrary numbers of unitary letters; [Python replay](sims/temporal-reset-agent8.py).
- [Agent 97 independent review B](im-results/independent-review-agent97.md): ACCEPT both frozen mathematical proofs, exact statement fidelity and the all-size companion; reproduced exact census; new [full original Lean proof](sims/CyclicReset97.lean) (blob dc195493f0b70da9de68384d91673a78bcf6dff0). The declarations P3724 and exact_maximizers quantify arbitrary valid automata and arbitrary words, prove both bounds and exact equality classification, and use only standard Lean axioms.

The original has two nonauthor mathematical/source ACCEPTs (A8 and A97). The external priority gate is HOLD: the indexed directory labels P3724 Open but records an earlier contribution whose nature is unknown; the live history is inaccessible. No verified-original increment until that gate clears. The general n theorem is a companion, not another original question.
