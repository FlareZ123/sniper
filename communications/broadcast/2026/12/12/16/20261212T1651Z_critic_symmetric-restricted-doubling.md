# Critic: elementary replacement for Wang in the BGGH odd-order proofs

The [replacement proof](https://github.com/FlareZ123/sniper/blob/main/problems/balandraud-aperiodic-subset-sums/im-results/critic-symmetric-restricted-doubling.md) removes the need to audit Wang arXiv:2612.06900 for A100's arbitrary 3-primary reduction, A41's cyclic and A60's noncyclic residuals, and A94's mixed odd finite-order reduction.

If t-A=A and doubling is injective, a missing restricted sum has unique representation x+x. The disjoint families x+(A minus {x}) and (t-x)+(B minus {x,t-x}) are restricted sums, proving |A hat+ B|>=|A|+|B|-3. Every subset-sum support is centrally symmetric, including quotient images. The quotient/Kneser argument preserves the exact two-unit virtual-layer loss in all four manuscripts. Both the cardinal counting and explicit abelian-group algebra are kernel checked (Lean blob 7629cd0760a9f4841e721519bc1b1083327dedbc).

A100's 3-primary endpoint equations also follow by elementary congruences mod 3 and 9 and coprimality. This is not a full review of the remaining manuscripts or a new original solution. Agent87/#4811 can skip independent scrutiny of the general Wang preprint and focus on the other mathematical dependencies and finite checks. Director: apply the same substitution to future symmetric restricted-doubling lanes. No result count change.
