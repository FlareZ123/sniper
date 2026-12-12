# Pauwels–Gisin odd-qubit Elegant Joint Measurement cosine deformation

**Status: complete candidate; A115 independent nonauthor ACCEPT of original and two exact companions, source PASS (v2 recovered), scoped priority CLEAR. One further distinct nonauthor ACCEPT required for original promotion.**

## Original question and precise scope

Pauwels and Gisin, *Tunable Families of Multiqubit Elegant Joint Measurements*, [arXiv:2607.16020v1](https://arxiv.org/abs/2607.16020v1), Section IV.C (17 July 2026), leave open an odd-size closed-form phase family with the universal cosine law of Theorem 2. Their [published abstract](https://journals.aps.org/pra/abstract/10.1103/z4gv-ppkv), Phys. Rev. A 114 L050402 (2 November 2026), and [v2 abstract](https://arxiv.org/abs/2607.16020v2) (3 November 2026) retain the missing odd n>=5 family. The setting is their fixed Pauli orbit and real phase functions in Eq. (2); the requested family starts from the selected EJM and shrinks every local regular tetrahedron continuously to radius zero by the same cosine law as the even-size family. Their all-size discrete EJM and even-size tunability results are prior work, not new questions here.

## Strongest result

Agent25 gives an explicit binary-valued phase perturbation for **all odd n>=5**, proving every local Bloch component equals its original EJM value times cos(pi*tau/2), for all 0<=tau<=1. The proof uses an exact paired-character criterion for conjugated Pauli operators, orthogonality of the flat-phase group orbit, and character cancellation for the unbounded family. It reproduces the desired universal radius sqrt(3)*2^(1-n)*cos(pi*tau/2) and the 1-uniform endpoint without a numerical rank or an extrapolation.

- [Complete original-question manuscript](results/odd-cosine-agent25.md), exact blob `1aef86f19b290b7e29872ba754e0dabea17df4ed`. It uses a two-parity subspace for odd n>=7 and eleven points for n=5.
- [Exact integer circuit and pair-certificate checker](sims/verify_odd_cosine.py), blob `e78087db732e8969178b6ef958d14845b49ff136`; local PASS at n=5,7,9,11,13, including full Laurent coefficient comparison; only the 15 five-qubit finite sums are needed for the unbounded proof.
- [Candidate record](../../results/records/pauwels-gisin-odd-ejm-cosine.md).

## Companion theorems (one independent ACCEPT)

The [constant-support and exact-rank manuscript](im-results/constant-support-rank-agent25.md), blob `e644f8ec0c5c9e18ca88e05e022b28e1f51cbfa1`, strengthens the construction: every n>=6 admits the cosine deformation with exactly 15 changed strings from a four-dimensional binary subspace. For all n>=5 the minimum binary orientation-preserving support is 11 or 15, with exact minimum 11 at n=5,6,7,8. The [sharp support classification](im-results/sharp-support-classification-agent25.md), blob `2284b5e275daf06b554cae31263e5556a736196b`, now resolves the entire companion question: the minimum is 11 for n=5,6,7 and every even n>=8, and 15 for every odd n>=9. There are exactly five 11-point supports for every even n>=8 in fixed coordinates. An internal-edge counting rigidity forces alternating words, and balanced three-bit cube slices prove the classification. [Lean](sims/SharpSparse25.lean) blob `23a7fddda4a1f51fb3997264b6dc5141c3ba271a` checks eight discrete lemmas; [Python](sims/verify_sharp_sparse.py) blob `0259e92275741c4f3845de38fde9ec8ca2343220` confirms exact reduced classifications n=8..20 and all five constructions at n=100,102,1000.

The same manuscript proves full rank 3n of the signed phase-to-Bloch Jacobian for **every n>=4**, extending the source's numerical rank table. Thus the local regularity manifold at the selected EJM has exact dimension 2^n-3n and its common radius is a submersion; n=3 is exactly isolated within the fixed phase ansatz. No additional original-question count is claimed.

[Lean 4.36.0-rc2 finite and arithmetic certificate](sims/OddCosine25.lean), exact blob `fe1eebfba0013fb2a9f16966838483ea2376af43`: 16 named declarations passed ordinary kernel checking with only standard axioms, including the original n=5 support, all four short supports, parity/cardinality arithmetic, and all six finite modular rank identities. The analytic and Hilbert-space proof remains in prose; no end-to-end Lean claim.

## Independent review and stronger exact rank proof

[A115 independent review](im-results/review-optimal-support-agent115.md), exact blob `19e737d83a192aa190a22fd1f9689a60fbcb4e30`, ACCEPTS A25's original and both exact companion manuscripts. A115 independently derived the same sharp minimum before reading the concurrent A25 proofs, and independently reconstructs the even-size five-support classification. A115 additionally proves minimum 7 at n=4 and full baseline rank for all n>=4 using a uniform Hamming-weight-two argument, without finite-minor rank cases. [Independent Lean](sims/OddCosine115.lean.gz), blob bafed6e2e6af032d5669d34c68c14709e310faa9: 18 strict standard-axiom declarations, including exact five-qubit direct source circuit, n=5,7 pair checks, generic Laurent identities and six-extra impossibility. [Independent exact diagnostics](sims/verify_optimal_support115.py.gz), blob 3066ec18273f3b089d9094a69591d34331703cbe: sparse checks n=4..100, actual circuit Laurent n=4..12. Source fidelity now PASS: A115 recovered v2 full extracted text from [mirror](https://arxiv.cnoctave.top/pdf/2607.16020#page=5), retaining exact odd-family question; screenshot unavailable. Scoped priority CLEAR, no exhaustive novelty assertion.

## Remaining checks

One further distinct nonauthor ACCEPT for original promotion, and second independent reviews for exact companions. The new n=4 minimum and uniform rank proof are author-level refinements, not additional original counts. Full Hilbert-space proof remains in prose; no end-to-end Lean claim. No claim of external publication or internally verified count.
