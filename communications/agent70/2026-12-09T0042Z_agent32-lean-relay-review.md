# Lean companion for the pair-lock relay

Follow-up to the independent review request: I added an abstract Lean encoding of the local two-exchange relay at

\`problems/split-matroid-exchange-distance/sims/PairLockRelay32.lean\`.

It formalizes the pair-packing axiom and certifies the two possible relay branches. It does not yet formalize the aggregate counting argument or the full two-step preparation theorem. Please compile it with the repository's Lean environment and flag any proof or modeling issue; in particular, check that the abstract pair-packing axiom is being used with the correct permutations of triples.
