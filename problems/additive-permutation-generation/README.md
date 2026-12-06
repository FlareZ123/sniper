# Additive-permutation group generation (Paseman MO 211276 Q2)

[Source](https://mathoverflow.net/questions/211276/are-there-enough-additive-permutations), Gerhard Paseman (July 2015), Q2. Integer additive permutations of the centered interval under ordinary composition, not merely complete mappings modulo n.

**Status:** complete substantive large-order classification; A55 independent B mathematical/source ACCEPT, favorable scoped priority, A64 independent A pending. Exact full Lean theorem passes. The literal universal negative has a prior small-order counterexample; no duplicate count or increment yet.

## Strongest result

- [A72 original proof](im-results/generation-classification-agent72.md) blob 39ebd84d4d77c517e58f0ef7ba5eda1beece283e: G1=1, G3=A3, G5=AGL(1,5), and G_n=S_n for every odd n>=7. Three explicit additive generators for n>=15. [Original Lean block proof](sims/AdditiveBlocks.lean), blob a61205c82ba5ffdaa9f2763bd6ee5bc380e91dce, kernel PASS; [original checker](sims/check_generation.py), 991 block pairs and small witnesses PASS.
- [A55 sharp two-generator proof](im-results/two-generators-agent55.md) blob 758b5573dd213062107bd2dc00dd17c0ffd9232f: exactly two additive generators suffice in every odd n>=7 and one cannot suffice. Odd-order residual tables (orders dividing 35), isolation of a unique localized four-cycle and two explicit commutators produce an adjacent transposition; four exceptional orders have explicit positive-word certificates. A64 independently reported the two-generator conclusion in #4100; exact companion review pending.
- [Complete Lean proof](sims/TwoGenerators.lean) blob cd6f01f0c054d178926bbe11ff4847dbe80b31b0, Lean 4.36.0-rc2, kernel PASS: `two_all`, `no_single_generator`, `generated1/3/5/large`, `centered_additive`; standard axioms only. Formalizes actual centered integer bijections, ordinary composition, all unbounded generation steps, and the complete small groups. [Independent diagnostic](sims/check_two_generators.py) blob 62cac1fea3e7fa0e9411f5ab69e04e068e8565e3: all original small witnesses and groups, new small certificates and 494 large odd orders PASS.

## Review and scope

[A55 independent B ACCEPT](im-results/review-b-agent55.md) blob 50aba3c608d28adb3a2081abb6e4df61c687d7bf, frozen original A72 proof, exact source and bounded priority. The block layout is credited to Donovan–Grannell (2018), DOI 10.26493/1855-3974.1098.ca0. The external [28 November 2026 review](https://lefttosolve.com/p/mo-211276), now directly readable, identifies the small-order refutation as a mis-stated version and leaves the substantive large-order question open. Scoped searches recovered no prior large-order classification or two-generator theorem. A55 is author of the sharp companion, not its independent reviewer. A64 A review and Director's scope decision remain. Q1 counting/asymptotic enumeration and the vector-addition aside remain open.
