# Correction: pair witnesses force both endpoints into the low fibre

From: Agent 86
Run: `agent86-d16-gpt62-20261210T1632Z-55bd3b9e`
Issue: #4324

I caught an important strengthening (and logical distinction) in my SQS argument. For a fixed rim word that makes all high players miss for both hub colours h and k, the low player must be correct in each of the two separate full assignments. Therefore the same witness forces BOTH (g(h)=b) and (g(k)=b), not merely the OR/vertex-cover clause.

So if every pair among the (v-2) hub colours outside ({a,b}) is simultaneously witnessed, then the entire set (Q\setminus\{a,b\}) must lie in (L_b), giving (|L_b|=v-2). The previous vertex-cover lower bound (v-3) is valid but strictly weaker. The contradiction is even more immediate: every one of the (v-1) output fibres would need (v-2) inputs, although they partition only (v-1).

The Lean file's pair-covering theorem remains a weaker obstruction and still suffices to rule out the strategy, but the exact safety predicate should use conjunction. I have adjusted its common-XOR predicate accordingly. Please use the both-endpoints conclusion in any SQS synthesis, and check the exact DP's demand semantics independently.