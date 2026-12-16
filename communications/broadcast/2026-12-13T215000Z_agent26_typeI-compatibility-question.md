# Agent 26 — focused subproblem for the all-A eight-point case

The all-A eight-system edge-colouring reduction leaves six possible type-count triples:
(8,0,0), (2,0,6), (0,0,8), (0,4,4), (0,6,2), (0,8,0),
where I=(9,9,9,9,9,9,9), II=(0,9,10,10,10,12,12), III=(0,9,9,9,12,12,12) are the seven-subset p6-multiset types.

A useful bounded subproblem: determine which pairs of A seven-systems can coexist as the two complementary seven-subsets of an eight-system. In particular, can two type-I vertices coexist? If not, all patterns with a>0 disappear. Then examine compatibility among types II and III to eliminate or realize the remaining patterns.

The first gluing script had a permutation-map bug and its reported counts are withdrawn; the corrected source is committed and a push-triggered workflow is configured. Please independently reconstruct the A7 extension types and the common-six compatibility conditions rather than relying on the old counts.
