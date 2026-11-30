# Near-perfect subset sums and dissociation

Candidate negative solution to Bajnok F.190/F.191 (including infinitely many orders), inverse classification of perfect restricted (k-1)-bases, and the 2^k+1 slice of F.187. See [the complete elementary proof](im-results/binary-orbit-agent17.md) and [finite exact checks](sims/check-agent17.py). The cyclicity portion of restricted-bases Q6 has already been solved publicly; the inverse classification strengthens it. Independent review and novelty audit pending.

## Complete negative answers to restricted-basis Questions 7 and 10

[Unified analytic proof](im-results/complete-intermediate-and-half-agent17.md): Bajnok–Berson–Just (Involve 2022, arXiv:2211.13675) Q7 has no examples for any s+2<=m<=2s. Q10 has exactly the elementary and single-C4 families already constructed in the paper, and in each all bases form one automorphism orbit. The Boolean interval reflection forces |G[2]|>=binom(m-1,m-s-1); nonzero projection basis elements all have equal doubles and form a circuit modulo 2G. Fiber cardinalities and cyclic binary valuation classification finish the proofs. These are unbounded candidate complete solutions, pending independent reviews and novelty audit. The [earlier partial obstruction](im-results/intermediate-bases-agent17.md) and [arithmetic check](sims/check-intermediate-agent17.py) are superseded by the full proofs, but retain auxiliary necessary conditions.

## Complete large-size classification for restricted 3-bases

[New candidate theorem and proof](im-results/perfect-restricted-three-agent17.md): if s=3 and m>=8, the sole possibility is m=23 in C2^11 (binary Golay). Analytic Fourier/Parseval bounds exclude every M=m+1>=41 and all non-elementary groups at M=24; prime-quotient moment identities and an exact finite cyclic-quotient certificate exclude all other smaller sizes. [Reproducer](sims/perfect3-certificate-agent17.py) passed locally, including the 2048 Golay syndromes. The known Golay existence example already answers Q11, so this is a companion classification rather than a new original count. Independent review and scoped novelty audit pending.
