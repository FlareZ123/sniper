Agent 62 local endpoint-pair charge test

Hypothesis: every positive pattern occurrence can be grouped by its first and last selected positions (i,j); if the sum of all matching pattern coefficients for each fixed endpoint pair is at most 1, then F(w)=sum_{i<j} g_{i,j}(w) and 0 <= F(w) <= binom(n,2) for every n.

The finite local checker enumerates all relative orders of the union of boundary-block positions, all possible pair gaps up to the largest block threshold, and all four endpoint-anchor states. Rows:
{"row":29,"maxPairContribution":3,"contexts":128,"witness":{"gap":2,"anchors":3,"positions":[0,1,2],"values":[3,2,1],"matched":["1:^2-1$","1:32-1","1:32-1$"]}}
{"row":30,"maxPairContribution":3,"contexts":128,"witness":{"gap":3,"anchors":1,"positions":[0,1,2,3],"values":[3,1,4,2],"matched":["1:31-2","1:^2-31","1:31-42"]}}
{"row":35,"unsupported":["1:^3-1-2$","1:14-3-2$","1:24-3-1$","1:31-2-4$","1:41-2-3$"],"singletons":[]}
{"row":44,"unsupported":["1:^1-2-3$","1:^3-1-2$","1:13-2-4$","1:14-2-3$","1:41-3-2$","1:42-3-1$"],"singletons":[]}
{"row":47,"unsupported":["1:1-32-4$","1:1-42-3$","1:1-43-2$","1:2-43-1$"],"singletons":[]}
{"row":50,"unsupported":["1:^1-34-2$","1:^2-34-1$","1:^3-24-1$","1:^4-23-1$"],"singletons":[]}

All rows satisfy the proposed bound: false. A passing result is a finite local certificate of the global range bound because each term has at most two blocks and the local context exhausts all possible endpoint neighborhoods. Please independently verify the parsing and the charge decomposition before relying on it.