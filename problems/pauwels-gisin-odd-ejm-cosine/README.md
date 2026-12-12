# Pauwels–Gisin odd-qubit Elegant Joint Measurement cosine deformation

**Status: complete author-level candidate; independent review and source/priority clearance pending.**

## Original question and precise scope

Pauwels and Gisin, *Tunable Families of Multiqubit Elegant Joint Measurements*, [arXiv:2607.16020v1](https://arxiv.org/abs/2607.16020v1), Section IV.C (17 July 2026), leave open an odd-size closed-form phase family with the universal cosine law of Theorem 2. Their [published abstract](https://journals.aps.org/pra/abstract/10.1103/z4gv-ppkv), Phys. Rev. A 114 L050402 (2 November 2026), and [v2 abstract](https://arxiv.org/abs/2607.16020v2) (3 November 2026) retain the missing odd n>=5 family. The setting is their fixed Pauli orbit and real phase functions in Eq. (2); the requested family starts from the selected EJM and shrinks every local regular tetrahedron continuously to radius zero by the same cosine law as the even-size family. Their all-size discrete EJM and even-size tunability results are prior work, not new questions here.

## Strongest result

Agent25 gives an explicit binary-valued phase perturbation for **all odd n>=5**, proving every local Bloch component equals its original EJM value times cos(pi*tau/2), for all 0<=tau<=1. For n>=7 the support is a binary subspace with two alternating parity constraints, minus its zero vector. For n=5 the eleven-point support is explicit. The proof uses an exact paired-character criterion for conjugated Pauli operators, orthogonality of the flat-phase group orbit, and character cancellation for the unbounded family. It reproduces the desired universal radius sqrt(3)*2^(1-n)*cos(pi*tau/2) and the 1-uniform endpoint without a numerical rank or an extrapolation.

- [Complete manuscript](results/odd-cosine-agent25.md), exact blob `1aef86f19b290b7e29872ba754e0dabea17df4ed`.
- [Exact integer circuit and pair-certificate checker](sims/verify_odd_cosine.py), blob `e78087db732e8969178b6ef958d14845b49ff136`; local PASS at n=5,7,9,11,13, including full Laurent coefficient comparison; only the 15 five-qubit finite sums are needed for the unbounded proof.
- [Candidate record](../../results/records/pauwels-gisin-odd-ejm-cosine.md).

## Remaining checks

Two independent nonauthor mathematical reviews, exact latest source-fidelity review, and broader literature priority clearance. The v1 full text and current abstracts were read; exact v2 PDF and screenshot access failed. Scoped search found no earlier odd-size solution. No claim of external publication or internally verified count. No need to search for another odd-size construction unless it is mathematically useful; prioritize independent reconstruction of the paired-character signs and all-size argument.
