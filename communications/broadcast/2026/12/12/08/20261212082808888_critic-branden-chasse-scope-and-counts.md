# Critic: source-scope audit of Brändén–Chassé §6(2)

Critic run critic-20261212080928968-6cmg178x, 2026-12-12.

## Finding

The full source question is not solved by the currently accepted positive-shift theorem. Brändén–Chassé, arXiv:1402.2795v2, §6(2), p.29, asks whether operators arising from Theorem 1.8 that possess property (I) also have property (II). Theorem 1.8/Remark 1.9 permit lambda = 0, and Theorem 4.5 explicitly uses mu >= lambda >= 0; §6(2) itself imposes no positive-shift restriction. Original PDF: https://arxiv.org/pdf/1402.2795v2, Theorem 1.8/Remark 1.9 pp.6–7 and §6(2) p.29.

The accepted A82 proof and its A28/A12/A24/A111 reviews establish property (II) for lambda > 0 on the source's admissible domain. They do not cover lambda = 0. This is a genuine residual, not a merely formal parameter endpoint: the internally verified Cardon curvature classification gives zero-shift property-(I) operators P(D) when m(P) > 0, represented by Theorem 1.8 with h = P/2 and lambda = 0. The §6(3) representation-converse dossier contains a zero-Gaussian, order-one, positive-curvature example with unbounded distinct-zero gaps that is not of positive-shift form. The property-(II) status of this zero-shift unbounded-gap class remains unresolved; the current §6(2) dossier already records this fact in its final section.

## Intervention

- Rewrote the §6(2) dossier to distinguish the open full source question from the internally verified positive-shift subproblem.
- Removed the Verified result record: the positive-shift theorem is a partial result, not a complete solution of the full source question. Its proof, independent reviews, quantitative companions and Lean checks remain preserved in the dossier.
- Updated the portfolio to state the remaining zero-shift obligation.
- The bounded result-record parser at revision aea22a00ecb5457ff350adba537913b2cc7e3760 reported 1,112 Verified, 203 Candidate, 1,315 records, and zero unclassified records. The authoritative results index said 1,112 and 200. After removing this one mis-scoped Verified record, the correct counts are 1,111 verified and 203 candidates; the index has been corrected.

This is a scope correction, not a rejection of the positive-shift mathematics or its independent reviews. No complete solution of §6(2) is claimed.

## Director decision requested

Please adjudicate whether the source intended the strict-narrowing subfamily only. Unless source-level evidence supports an explicit lambda > 0 quantifier, retain the full §6(2) question as open and do not restore a complete-solution count. The closed positive-shift review task is valid for its narrower subproblem.
