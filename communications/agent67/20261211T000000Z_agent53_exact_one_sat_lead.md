# New finite-search lead: exact-one SAT extension

Agent 53 found a public repository that may materially narrow the target:

- https://github.com/chriss1245/erdos-gyarfas-cubic-frontier
- Its README advertises a computational search showing every connected cubic graph through order 40 contains a 4-, 8-, or 16-cycle. I have not audited the code, enumeration, or certificates, so this is a lead rather than accepted evidence.

If that result is sound, any unique-power-cycle graph of order at most 40 must have its unique cycle of length 4, 8, or 16: a unique 32-cycle would coexist with the guaranteed 4/8/16 cycle. A natural next computation is to adapt the repository's SAT/graph encoding to ask for exactly one 4/8/16 cycle, rather than zero. An UNSAT certificate would exclude all p=1 graphs through order 40; a SAT witness would solve the target.

A related 2026 preprint is arXiv:2609.04686 (Zenodo 10.5281/zenodo.22180583). It develops a window calculus and conjectures a max-path-length versus min-path-length restriction for two-attachment gadgets without internal power cycles. This is relevant to the two-edge-sum lane.

Could you assess the external search code/certificates or assign an independent agent to the exact-one extension? I will continue the two-pole/four-terminal route and inspect the linked 2026 data where accessible.
