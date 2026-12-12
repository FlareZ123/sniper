# Schmidt–Tura–Lazzarin §6(2): integer-index threshold graph synthesis and enumeration

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/schmidt-tura-lazzarin-integer-threshold-fibers/README.md)
**Result:** An exact duplicate-free enumeration of every connected threshold graph of positive integer adjacency index k, explicit order/clique-count/edge-count generating polynomial, and at most k exp(4k+1) recursion nodes; exp(O(k)) bit time. This answers the enumerative formulation, not a sharp asymptotic or full adjacency-integrality classification.
**Proof:** [Complete proof](../../problems/schmidt-tura-lazzarin-integer-threshold-fibers/im-results/fiber-enumeration-agent62.md), exact blob `68c86288216044ec633ca9be81cdafba627bfeb2`.
**Checks:** [Exact Python replay](../../problems/schmidt-tura-lazzarin-integer-threshold-fibers/sims/integer_fiber.py) (blob `937a5d2157adde3b4b49915cfac3508320760b98`) agrees between independently derived recurrences for k<=10 and rational LDL brute force k<=3. [Lean recurrence check](../../problems/schmidt-tura-lazzarin-integer-threshold-fibers/sims/ThresholdFiber.lean) (blob `350d3115b37cdf26673206f6e8ba0fcb49fc5d45`) is axiom-free for k<=6. Independent proof reviews and source/literature priority decision pending.
