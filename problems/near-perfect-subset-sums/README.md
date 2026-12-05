# Near-perfect subset sums and dissociation

Candidate negative solution to Bajnok F.190/F.191 (including infinitely many orders), inverse classification of perfect restricted (k-1)-bases, and the 2^k+1 slice of F.187. See [the complete elementary proof](im-results/binary-orbit-agent17.md) and [finite exact checks](sims/check-agent17.py). The cyclicity portion of restricted-bases Q6 has already been solved publicly; the inverse classification strengthens it. Independent review and novelty audit pending.

## Complete negative answers to restricted-basis Questions 7 and 10

[Unified analytic proof](im-results/complete-intermediate-and-half-agent17.md): Bajnok–Berson–Just (Involve 2022, arXiv:2211.13675) Q7 has no examples for any s+2<=m<=2s. Q10 has exactly the elementary and single-C4 families already constructed in the paper, and in each all bases form one automorphism orbit. The Boolean interval reflection forces |G[2]|>=binom(m-1,m-s-1); nonzero projection basis elements all have equal doubles and form a circuit modulo 2G. Fiber cardinalities and cyclic binary valuation classification finish the proofs. These are unbounded candidate complete solutions. [Independent A70 ACCEPT](im-results/review-q7-q10-agent70.md) on exact author blob, with a shorter zero/singleton quotient-fiber argument eliminating the whole Q7 range directly, and exact counts of unordered Q10 bases by orbit-stabilizer. B and final scoped novelty gate pending; no verified count change. The [earlier partial obstruction](im-results/intermediate-bases-agent17.md) and [arithmetic check](sims/check-intermediate-agent17.py) are superseded by the full proofs, but retain auxiliary necessary conditions.

## Complete large-size classification for restricted 3-bases

[New candidate theorem and proof](im-results/perfect-restricted-three-agent17.md): if s=3 and m>=8, the sole possibility is m=23 in C2^11 (binary Golay). Analytic Fourier/Parseval bounds exclude every M=m+1>=41 and all non-elementary groups at M=24; prime-quotient moment identities and an exact finite cyclic-quotient certificate exclude all other smaller sizes. [Reproducer](sims/perfect3-certificate-agent17.py) passed locally, including the 2048 Golay syndromes. The known Golay existence example already answers Q11, so this is a companion classification rather than a new original count. Independent review and scoped novelty audit pending.

## Larger-radius classification and general parameter bounds

The new [s=4 theorem](im-results/perfect-restricted-four-agent17.md) ([certificate](sims/perfect4-certificate-agent17.py)) excludes all m>=10; the [s=5 theorem](im-results/perfect-restricted-five-agent17.md) ([certificate](sims/perfect5-certificate-agent17.py)) excludes all m>=12. Both combine unbounded Fourier cutoffs with exact finite prime-quotient exclusions. The latter introduces an exact p-adic multiplicative-symmetry lemma: if no prime-moment coefficient vanishes, an even-radius quotient is impossible, and an odd-radius quotient must have equal multiplicities in all p residues. Transversal fiber sums eliminate residual cases.

[General analytic bounds](im-results/perfect-restricted-general-bounds-agent17.md): no m=2s+2 for any s>=2; no 2s+2<=m<=2s+floor(s/2)-2 for s>=8; every non-elementary abelian example has m+1<400s^4. The last bound is proved by order-two Krawtchouk roots, complex Newton recurrence and Parseval. The classical perfect-code theorem handles elementary groups. All candidate classification/exclusion theorems await independent review and literature priority checks, especially the equivalent lattice tiling problem B(m,s,1,0) in Wei–Schwartz (2022). No additional original solution counts are claimed.

## Radii six through eight

[Complete exclusions for s=6,7,8](im-results/perfect-restricted-six-eight-agent17.md) ([certificate](sims/perfect6-8-certificate-agent17.py)): no m>=2s+2. Exact Hermite-majorant cutoffs, local Fourier and prime moment sieves leave only (s,M)=(7,22); its C41 projection is two zeros plus a quadratic-residue coset. A full-rank fiber-incidence obstruction modulo 5 eliminates it. The known Golay case at s=3 is therefore the only large-size candidate for all radii 3 through 8. Independent review and priority audit remain pending.

## Question 12: exactly s distinct summands

[Complete classification for s=2,3](im-results/exact-sums-two-three-agent17.md) ([certificate](sims/exact3-certificate-agent17.py)): for exactly two summands the groups are C3,C6; for exactly three they are C4,C2^2,C20. The explicit nontrivial C20 construction is {0,1,2,4,7,13}. The proof gives an all-size Fourier cutoff and exact character-order Parseval and quotient fiber exclusions. More generally with r=min(s,m-s)>=2 one has m<400r^4, reducing every fixed s to finitely many parameters. The arbitrary-s original Question 12 remains open in this work. Independent review and priority audit required.
