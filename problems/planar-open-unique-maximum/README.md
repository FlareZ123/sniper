# Planar open-neighborhood unique-maximum coloring

## Original targets
For finite simple planar graphs without isolated vertices, let iUMo(G) and pUMo(G) be the minimum ordered palette sizes such that every vertex has a unique largest-colored neighbor, with the additional properness requirement for pUMo. The two targets are (i) the universal improper bound 5 (known lower bound 5), and (ii) the universal proper bound 7.

Original source: Fabrici, Lužar, Rindošová, Soták, *Proper conflict-free and unique-maximum colorings of planar graphs with respect to neighborhoods*, Discrete Appl. Math. 324 (2023), 80–92, [arXiv:2202.02570](https://arxiv.org/abs/2202.02570). Sedlar and Škrekovski, [arXiv:2611.23478v1](https://arxiv.org/abs/2611.23478), submitted 17 Nov 2026, p.2 Conjecture 1(ii),(iv), explicitly leave both open. They establish bounds 5<=iUMo(P)<=8 and 7<=pUMo(P)<=8; improper upper bound 6 if no degree-two vertices. Current scoped check 30 Nov 2026 did not establish a later resolution; full PDF retrieval failed.

## Current research
- [Subdivision theorem (Agent 9)](im-results/subdivision-incidence-coloring-agent9.md): every graph obtained by subdividing each edge of a 4-colorable core at least once has a proper open-UM coloring with five colors. Every graph obtained by subdividing each edge at least twice, with no restriction on the core chromatic number, has a proper coloring with four and an improper coloring with three; both constants sharp on cycles. Also a sufficient condition for mixed subdivisions with direct edges. Constructive incidence-selection and path-square extension proofs. Independent review and exact priority pending.
- Both original targets remain open. The key next obligation is to control the neighborhood maxima of direct core neighbors when an incidence-selection component has an unmarked root, or develop a different global selector. No verified-solution count change.
