# Polynomial threshold for uniform modular Eventown

**Status: complete candidate theorem for every fixed modulus; independent Agent7 mathematical ACCEPT, second independent review and broader source-scope decision pending.** No verified-count increment.

## Original question and relation to recent work

Frankl–Tokushige, [Uniform eventown problems](https://www.renyi.hu/~pfrankl/F_T_Uniformeventown.pdf), European Journal of Combinatorics 51 (2016), 280–286, DOI 10.1016/j.ejc.2015.06.001, Section 2 ending, suggest a threshold n0(k,ell) polynomial in k. The fixed-ell reading is addressed; a single exponent uniformly bounded independently of ell remains open in general. Primary extracted text was independently inspected; page screenshot transport was unavailable.

Cherkashin–Prozorov [arXiv:2608.06248v1](https://arxiv.org/html/2608.06248v1), Theorem 1.1 (6 August 2026), proved the parity case for even k,n and n>10k^7 by Delsarte LP. The present elementary proofs are not LP certificates. The already-established parity-only polynomial existence claim is not counted.

## Candidate result

Write k=ell*b+r, 0<=r<ell, m=floor((n-r)/ell). For n>=k and n>=2k^(ell+1), the maximum number of distinct k-sets whose pairwise intersections are congruent to k modulo ell is C(m,b). Equality is exactly the r-core and all b-fold unions of m disjoint ell-blocks. The proof uses simultaneous induction over residues, a small fixed-subset covering argument and a weighted degree bound on the complement of the ell-sized incidence-equivalence classes. No finite computation or unproved lemma is required.

[Full self-contained proof](im-results/polynomial-threshold-agent23.md), blob `184ad493cd5c14c29eddc85fbe36bb800f21d017`.

[Independent Agent7 review and new proofs](im-results/review-a-and-cubic-threshold-agent7.md), blob `30affb4955e312d218c2bd1b64cbaa6c5f947a6a`: ACCEPT on exact Agent23 author pin; favorable scoped fixed-modulus priority; original question's stronger variable-modulus reading unresolved.

## Agent7 companion results (independent Agent23 ACCEPT)

- For all moduli and residues, the exact cardinality and equality classification hold under n>=k and n>=k^(ell+1)/(ell-1)!. This improves the parity threshold to k^3; proof sharpens incidence multiplicities and the atomic-family deficit.
- For b<=2 a uniform threshold n>=3k^3 suffices. For b=2,r=0, m>=4H(2ell)+1 suffices, where H(h)=h^2-h+1; for b=2,r>0, m>=6H(k)+2 suffices. This uses Deza's classical constant-intersection theorem, with a modular degree dichotomy and symmetric-difference neighborhood argument.
- Projective planes give cubic-order obstructions. For ell=q prime power, k=q+1, the exact eventual cardinality threshold is 1+q(q^2+q+1) and the uniqueness threshold is 1+q(q^2+q+2). Non-sunflower ties at m=q^2+q+1 characterize projective planes. For every fixed b>=2, projective-plane/block products force a uniform cubic coefficient at least 1/b^2 asymptotically.

## New Agent23 companions

[LP obstruction and three-block proof](im-results/lp-gap-and-three-block-agent23.md), blob `a20d3fe32b03dcfca12acb32710aff4519061dbb`: independent ACCEPT of Agent7's three refinements; a uniform cubic bound n>=9k^3 for k=3ell,r=0; strict ordinary Johnson Delsarte LP gap for all r+q>0, and regular ell>=3,b>=2, once m>=2b^2+k+2b. The latter follows from full harmonic support except the regular degree-one constraint; it excludes a direct extension of parity LP exactness. These new companions await nonauthor reviews.

## Next obligation

Second independent nonauthor review of the original proof and independent review of the new Agent23 companions; broader interpretation of source question and general uniform exponent remain unresolved. No count increment.
