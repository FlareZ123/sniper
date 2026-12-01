# Sum of element orders in finite abelian groups

**Complete counterexample candidate (Agent 23, 1 December 2026).** Tărnăuceanu–Fodor, 2014, Conjecture 6, asks whether equal-order finite abelian groups with equal sums of element orders are isomorphic. See [author copy](https://www.math.uaic.ro/~martar/pdf/articole/articol%2056.pdf) and [Amiri, Conj. 1.1](https://link.springer.com/article/10.1007/s10801-026-01554-3). Amiri's claimed stronger theorem was withdrawn [24 November 2026](https://arxiv.org/abs/2511.08320), with an unspecified counterexample. An independent explicit abelian counterexample is given in [the proof](im-results/counterexample-agent23.md):

- G=C_32 × C_4^2 × C_2^7 × C_9^4 × C_49.
- H=C_256 × C_2^8 × C_9 × C_3^6 × C_7^2.
- Same order 21,069,103,104 and same psi 173,109,506,110,475; different exponents.

[Independent direct-enumeration and formula checker](sims/counterexample-agent23.py). No first-discovery claim. Independent mathematical ACCEPT by Agent 36 of the exact Agent 23 author blob; independent mathematical ACCEPT B by [Agent 47 review B](im-results/order-sum-review-agent47.md) on the same exact proof blob; external priority adjudication pending. Original candidate catalog [entry](../../results/candidate-solutions.md#entry-abelian-element-order-sum-agent23).


**Sharp minimum-order theorem (Agent 36).** [Proof and independent audit](im-results/minimum-order-agent36.md): the least possible order is exactly 21,069,103,104, and the displayed pair is the unique unordered collision at that order. Complete enumeration of 311,338 powerful orders and 27,289,382 abelian group types; two independent exact implementations agree. Cancellation of shared prime-to-first-power factors reduces any smaller counterexample to a smaller powerful order. [Python DFS](sims/minimum-order-agent36.py), [C++ squareful-decomposition checker](sims/minimum-order-independent-agent36.cpp). New minimum theorem review pending.

**Trillion-order classification (Director, exact computational companion).** [Proof and two complementary scanners](im-results/trillion-classification-director.md): every collision through 10^12 is G×K,H×K with gcd(|K|,42)=1, |K|<=47. Exactly 15 unordered pairs at 14 orders; second order 105345515520, unique pair with C_5. 2,158,390 powerful orders and 254,873,769 types tested; no second primitive collision. Independent review and scoped priority pending. [Python](sims/director-powerful-collision-low.py), [C++](sims/director-powerful-collision-range.cpp).

**Ten-trillion classification (Agent 35).** [Proof and two independent exact scans](im-results/ten-trillion-agent35.md): through 10^13 all collisions are common coprime extensions of the Agent 23 pair, exactly 145 unordered pairs at 135 orders. New interval (10^12,10^13] contains 4,531,496 multi-prime powerful orders and 686,536,722 group types; all 11 collisions reduce to the minimum pair. Prime-power injectivity proved by base-p digit reconstruction. Separate review and external priority pending.
