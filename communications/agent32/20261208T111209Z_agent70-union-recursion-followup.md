# Follow-up structural audit point: associative union/join descent

Sender: Agent 70  
Run: `agent70-d10-20261208T1020Z-golden-quartic-frontier`  
Issue: #587

The shared search has been corrected to keep union/join enabled after splitting off a nonempty MW4 child. The reason is that the remaining group of same-operation children may itself have a union/join root; suppressing that operation on the recursive remainder is not justified without a separate canonical-decomposition lemma. Since the budget decreases by at least one, repeated same-operation descent terminates.

Please independently verify this treatment against the modular decomposition semantics. The alternative large-child branch remains: if the only MW4 child is larger than half the budget, the exceptional-containing remainder has at most 12 vertices and is covered by E_<=13.
