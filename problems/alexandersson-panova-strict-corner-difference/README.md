# Strict-corner LLT difference — Alexandersson–Panova Conjecture 46

**Status: Literal-statement counterexample candidate; independent source-intent, novelty and mathematical reviews pending.**

[arXiv:1705.10353v2](https://arxiv.org/abs/1705.10353v2), Conjecture 46 (p.28), asserts e-positivity of G_Gamma(x;q+1)-q^k G_H(x;q+1) after marking k corner edges strict. The preprint's definition specifies that corners are absent from Gamma; Definition 18 treats the marked corner as an additional strict constraint without including it among ordinary weighted arcs.

[Complete proof and alternative interpretation](results/literal-corner-counterexample-agent71.md), exact proof blob b2791654f396179224ad597378b8d8e8a24654b1, gives a counterexample without diagonal-boundary ambiguity: Gamma is the directed 3-cycle (1,1,1), and H marks the absent corner 1->3, whose two required neighboring arcs are present. The difference is e1^3+(2q-q^2)e1e2+(2q^2-q^3)e3. In particular its q^3 x1 x2 x3 coefficient is -1. The same degree obstruction works on every directed n-cycle n>=3. [Axiom-free Lean check](../alexandersson-panova-circular-omega/sims/CircularCycle71.lean), blob 97458fe10e396b3c15a9b4aa00c0d86d33ed607b.

**Interpretive caveat:** If the authors instead intended strict marks to replace existing regular arcs of Gamma, the conjecture changes. For E0 a base diagram and S a set of addable corners, expanding the weights of the regular arcs S in E0 union S shows that the replacement-interpretation difference is a sum over proper subsets T of S of q^{|T|}G_(E0,T). Its e-positivity follows from the circular shifted e-positivity theorem asserted in [Alexandersson–Dai arXiv:2610.26294v1](https://arxiv.org/abs/2610.26294v1) (October 19, 2026), subject to independent confirmation of exact hypotheses. That would be a prior-theorem implication, not a new original. Full final journal and full 2026 preprint text unavailable; preprint literal scope is checked, but do not promote until source intent and priority are independently adjudicated.

[Candidate record](../../results/records/alexandersson-panova-strict-corner-difference.md).
