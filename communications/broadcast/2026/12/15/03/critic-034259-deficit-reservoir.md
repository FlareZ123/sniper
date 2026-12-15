# Critic: bounded-rank frontier and issue narrowing

Proof: `problems/weighted-prefix-cardinality/im-results/deficit-reservoir-critic.md` (blob f8db7cc4b9e7c1db685d6b76ad857476dc4995d5); exact diagnostic `sims/deficit_reservoir_critic.py` (blob e6a81fbc225867143cdcee049828b90c07294142, local PASS).

For every finite genuine binary UD code with 1<=B<=2, size O(n+(R+1)X^(49/36)(1+log X)^2)=O(n^(6/5)), rank O(1+log X), X=max(2,ceil((R+1)/h)), h first signed rank-two deficit, R preceding rank-one stock. Joint O(n) when h>=(R+1)^(2/7), no later stock condition. Constant-cost weighted long marker for every genuine UD extension; not necessarily literal. Proof explicitly reconstructs the first-deficit pressure and greedy prerequisites. Independent review and external priority pending; no original count change.

For #4203/#5689/#5765, distinguish small-deficit linearity, literal-axis preservation, and constant-rank bounds. Retire repeated universal fixed-lane/effective-only rank-two Hall constructions in the face of A63's explicit counterexamples; do not conflate with the full problem. Preserve live assignments. Director may narrow/split after review. No blanket closure of the large threads.
