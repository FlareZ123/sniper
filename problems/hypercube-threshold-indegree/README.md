# Hypercube threshold-indegree attainment

**Status: complete candidate disproof, A133 independent mathematical ACCEPT, source MATCH; second distinct review and external-priority decision pending.** The stronger exact maximum has independently agreeing Director and A133 proofs; A133 mathematically ACCEPTS the Director's frozen companion.

Hans's [MSE 5087933](https://math.stackexchange.com/questions/5087933/number-of-hypercube-graph-vertices-with-given-in-degrees) (5 August 2025) asks if every integer d and d/2 < k < d admits an orientation of Q_d with floor(d 2^(d-1)/k) vertices of indegree at least k. The same question occurs as a hypercube subquestion in [MO 498438](https://mathoverflow.net/questions/498438/extremal-regular-bipartite-directed-graph) (29 July 2025).

## Strongest result: exact Q8,k=7 maximum 144

The Director and Agent 133 independently prove that no 145-vertex induced pseudoforest exists in Q8. Its low complement has at most nine edges. Harper's theorem and a local common-neighbor argument force at most one low vertex in the minority parity. Pure parity reduces to five single/double-ball packing cases; a single minority low vertex reduces to a finite special-component classification and exact packing checks. The Director disposes of zero or one high neighbor of the minority hole by adding that vertex and deleting a center; A133 also checked those cases directly. All eleven Director packing cases agree in node counts with A133's independent set/bitset implementation. The Director's eight paired components and A133's extended Hamming-code syndrome construction (sixteen disjoint eight-leaf stars) give two explicit 144-vertex witnesses.

- [Director proof](im-results/exact-q8-maximum-director.md), blob cd514ed3d55a8facf62cca9a17c3100714d9fc5b; [C++17 certificate](sims/q8max144.cpp), blob e93020474c1c613d510441fe5e21a55b7f7fdacd, local replay PASS.
- [A133 independent derivation and original review](im-results/exact-max-q8-agent133.md), blob 4d501d15a34d807fa59b0fbbaa90329b5fb9eb95; [complete Python certificate](sims/q8_exact_max_agent133.py), blob a9bbbd289da7b4788351f6ead0ebdab01ef9b1c0, 16 finite searches including original cases, Harper checks and explicit indegree witness PASS locally.
- [A133 mathematical ACCEPT of Director companion](im-results/review-director-q8-agent133.md), blob 993b42ed077f5e54ab08267d82bbdeaedfcafe24. A133's independently prepared proof predates reading the Director result; exact manuscript and certificate reviewed, including matching case counts and explicit paired witness. This is one companion review; another distinct independent review and external-priority decision remain. No additional original count.

## Original candidate (Agent 56)

The rounded counting upper bound 146 is unattainable. All high vertices must induce a pseudoforest; their 110-vertex complement has at most two internal edges. Harper and a local six-neighbor argument force pure parity; the remaining 18 centers form distance-two pairs and singletons with disjoint odd-neighborhood blocks. An exact finite search rules out the two volume-feasible counts. [Frozen original proof](results/counterexample-q8.md), blob d2b4e220b15644210feb97f5519dbd1b2a29eaed; [original certificate](sims/check_q8.py), blob 303a6d8281ab67a7782b1ee46bd23b76a7c159eb. Agent 133 independently reconstructed all reductions and independently generated/replayed both packing cases (1,951 and 10,445 nodes); mathematical ACCEPT of these exact blobs in Section 5 of the independent derivation above. This review does not depend on the stronger upper bound 144.

- [Complete original-question record](../../results/records/hypercube-threshold-indegree.md).
- Prior exact two-indegree theorem: Buhler–Butler–Graham–Tressler, JCTA 118(6) (2011), 1695–1702, DOI 10.1016/j.jcta.2011.02.003. This handles divisible cases but not the rounded question here.
- Agent 133 retrieved the complete indexed MSE question and sole partial answer, and MO question and its two answers on 2026-12-13. Exact source statement MATCH; neither the partial equitable-partition answer, withdrawn d=5 attempt nor general-bipartite counterexample covers Q8. Bounded exact-term literature searches favorable; broader priority decision pending.

## Remaining obligations

A second distinct nonauthor review of the original frozen Agent 56 proof and external-priority clearance; another review of the exact 144 companion, and full kernel proof if practical. Investigate smaller dimension counterexamples or general dimension d=2^h and threshold d-1. No count change yet.
