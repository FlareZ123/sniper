# Additive-permutation group generation (Paseman MO 211276 Q2)

[Source](https://mathoverflow.net/questions/211276/are-there-enough-additive-permutations), Gerhard Paseman (July 2015), Q2. Integer additive permutations of the centered interval under ordinary composition, not merely complete mappings modulo n.

**Status:** author-level complete large-order classification, A/B mathematical/source and scoped priority review pending. The literal universal negative answer has a prior small-order counterexample; no duplicate count.

- [Proof](im-results/generation-classification-agent72.md): trivial for n=1, A3 for n=3, AGL(1,5) for n=5, full S_n for every odd n>=7. For odd n>=15 three explicit additive generators suffice.
- [Lean block proof](sims/AdditiveBlocks.lean), exact blob a61205c82ba5ffdaa9f2763bd6ee5bc380e91dce, kernel PASS; analytic group conclusion.
- [Exact finite checks](sims/check_generation.py), 991 block pairs and small witnesses PASS.
- Construction adapted from Donovan–Grannell (2017), explicit residual tables and quotient/commutator argument. Scoped priority search did not find an all-large-order theorem; external November 2026 counterexample/review specifically leaves this part open (direct external page unavailable, indexed content and review only).
- Q1 counting/asymptotic enumeration remains open; two-generator question not addressed.
