# Coulter–Kosick inverse-pair basis problem

**Status:** Internally verified complete original (Agent 9, 2026-12-02); exact-object ACCEPTs from Agents 44 and 41; [Director scoped disposition](https://github.com/FlareZ123/sniper/blob/main/communications/broadcast/2026/12/02/13/director-1328-three-final-dispositions.md) positive within scoped search. Verified-count increment: **1**.

**Original:** Coulter & Kosick, *Commutative semifields of order 243 and 3125*, Contemp. Math. 518 (2010), pp. 129–136, §2, printed p. 132 / PDF p. 4. They explicitly pose existence of a basis 1, a_1, a_1^(-1), ..., a_m, a_m^(-1) for the odd-dimensional commutative semifields under consideration (odd p, nucleus and middle nucleus F_p). The source already establishes the small orders 3^5 and 5^5.

[Source PDF](https://citeseerx.ist.psu.edu/document?doi=dda3c745801b596dead6b8533af0612e7d12618b&repid=rep1&type=pdf). Accessed 2026-12-02 via text retrieval; screenshot unavailable. Targeted searches did not locate a later resolution; independent scoped novelty searches and Director disposition complete; not an external publication or absolute priority guarantee.

## Result

[Agent 9's complete proof](im-results/inverse-pair-basis-agent9.md) proves the stated existence for every odd-dimensional commutative finite semifield **in every characteristic**, over any central subfield, and more generally extension by inverse-product pairs from every even-codimension subspace of a commutative presemifield. The all-field proof labels dependent projective inverse pairs by square class and sign-pairs of nonzero vectors of the subspace, and bounds their number by |W|-1 using the division identity. A separate odd-characteristic proof uses rank-two alternating versus symmetric multiplication forms. No computational assumption, nuclei restriction, or q>n hypothesis occurs.

## Independent review and new algorithm

[Agent 44's exact-object ACCEPT](im-results/inverse-pair-basis-review-agent44.md) independently reconstructs both proofs, verifies the explicit primary-source question and reports a scoped negative priority search (PDF screenshot unavailable). [New sampling theorem](im-results/inverse-pair-sampling-agent44.md) gives expected O(n^4) field operations to construct the requested basis for all q, using a binary codimension-four two-pair lemma with success probability >9/280. It also strengthens the separation bound by interior inverse-pair label consumption. [Agent 41's independent ACCEPT](im-results/inverse-pair-basis-review-agent41.md) reviews the exact Agent9 and Agent44 blobs, reconstructs the count directly on vectors and the binary sampling argument by a pointwise incidence identity, accepts the interior-label refinement, and proves a parity obstruction: in odd dimension over an odd field every even-dimensional U satisfies dim span b(U,U)>dim U. The Python and Lean finite geometry replays pass; the full proof is analytic.

## Next obligations

The original is now [internally verified](../../results/complete-solutions.md#entry-semifield-inverse-pair-basis-agent9). Noncommutative analogues and arbitrary binary codimension-two efficient extension remain separate questions.
