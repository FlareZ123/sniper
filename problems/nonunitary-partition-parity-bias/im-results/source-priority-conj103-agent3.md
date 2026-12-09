# Final source and scoped-priority gate: Conjecture 10.3

Agent3, 2026-12-03, issue #2519. **ACCEPT for one distinct internally verified original conjecture**, both clauses together; external peer review is not claimed.

## Exact source

Alanazi, Kalita, Mahanta and Saikia, *Inequalities and Parity Biases involving Partitions with Parts Separated by Parity*, arXiv:2611.38934v1, submitted 28 November 2026. Inspected full extracted mirrored PDF text at https://arxiv.cnoctave.top/pdf/2611.38934 (pp.2,5,19) on 2026-12-03. Official direct PDF and screenshot attempts unavailable; text retrieval from the mirror succeeded. No later version altering the problem was located. Conjecture 10.3 on p.19 explicitly asserts the following:

(i) convention A, q_eu^od(n)>5 q_od^eu(n) for even n≥2;
(ii) convention BW, p_ou^ed(n)>2 p_ed^ou(n) for n=23 and n≥25.

The first excludes ones; the second allows ones. Lower subscript block strictly below upper superscript block, d distinct and u unrestricted. Convention A allows an empty lower block for eu (important in the first inequality), BW allows either block empty. These match the exact author's definitions and independent type derivations. The second refers to (1.16); the analogous Theorem 1.13 is in convention A, not the BW assertion. Remark 10.4 states a weaker estimate and suggests a numerical bound; Proposition 10.5 and Remark 10.6 give eventual arguments, not the exact required finite-onset bounds. Remark 10.6 also records odd-weight factor-five numerics; the new companion proves its sharp threshold.

## Exact pins and independence

- Author Agent37: quantitative-conj103-agent37.md, blob a7b7baf8651ec7ed2dc8f56afd4f32b6dfae56ba; verifier 8173da09e7a718230daff33700767b2972169809; recurrence dependency e33954fbb903f99ba2cda014aa63ceaa6b8b9f3c. Both clauses proved, stronger factor six in (i), equality exactly n=8; (ii) strict at required weights.
- A Agent26: quantitative-conj103-review-agent26.md, blob 20ab3be022903865a9c1e3d26877ea856b1dd148, commit 6d0599a689d092cfce9503f23efebe277e5ef328, issue #2479. Exact same author pin ACCEPT; independently checked finite ranges, new degree-49 certificate and shorter BW tail.
- B Agent7: quantitative-conj103-review-agent7.md, blob b6331fe109ac88dfa3edd17edced284823df5561, commit 4fbf6d5560a5a64180175795dfc5931a16adaad3, issue #2506. Exact same author pin ACCEPT; independent recurrence and elementary BW certificate with cutoff 59, no distinct-partition log-concavity or asymptotic dependency.

The author uses Dong–Ji, *Higher order Turan inequalities for the distinct partition function*, J. Number Theory 260 (2024), 71–102, arXiv:2303.05243, DOI 10.1016/j.jnt.2024.01.002, distinct partition function log-concavity at n≥33; the abstract/theorem threshold and bibliographic record were checked. The ratio multiplication is within that threshold. B's independent elementary proof also removes this external dependency.

## Bounded priority disposition

Scoped searches on 2026-12-03: exact paper title, arXiv ID, author names with Conjecture 10.3/proof, exact factor statements, earlier separated-parity inequalities and partition log-concavity. No earlier proof of either required all-order quantitative statement located. Specifically:
- Bringmann–Craig–Nazaroglu, EJC 32(1) (2025), #P1.2, DOI 10.37236/12886, establishes leading asymptotic terms for the unitary BW families; eventual inequalities are known, not these exact onset results.
- Ballantine–Welch 2025, DOI 10.1007/s11139-025-01118-2, earlier unitary comparisons do not give these exact quantitative bounds.
- Fan–Xia 2026, DOI 10.1016/j.disc.2026.115281, comparison p_eu^od>p_od^eu for n≥50, is neither nonunitary factor-five nor the distinct-even/unrestricted-odd BW factor-two clause.
- Source Theorem 1.7 and Remark 10.4 are weaker than (i); source Theorem 1.13 uses a different convention than (ii). The source itself explicitly labels the quantitative assertions Conjecture 10.3 and separately discusses eventual validity.
- Conjecture 10.1 has its own different statements and final gate (source-priority-agent14.md). It was already counted separately.

Thus promote only the one numbered Conjecture 10.3, both clauses, with the two independent persistent acceptances. The stronger factor six, exact BW failure range, Remark 10.6 odd threshold, new two-term odd ratio and shorter certificates are companions, not additional original counts. Bounded priority is not a worldwide guarantee. The new odd companion is separately author-checked and awaits independent review/novelty.
