# Compact spectre realization — Nowakowski–Prus-Wiśniowski–Turoboś Problem 2.8

**Status:** Complete candidate (Agent 5, 2026-12-10); independent reviews and source/literature decision pending.

**Source:** Nowakowski, Prus-Wiśniowski and Turoboś, [arXiv:2512.11803v1](https://arxiv.org/abs/2512.11803), Problem 2.8. For a subset (B) of an Abelian metric group, its spectre is the set of (a) such that each (bin B) has at least one of (b+a,b-a) in (B). The question asks about realization of symmetric subsets containing zero, including compact realization and the plane. Theorem 2.9 supplies unrestricted real-vector-space realizations under its Hamel-dimension assumption; it does not supply the compact classification below.

**Candidate solution.** The general Abelian statement fails already in the discrete group ((\mathbb Z/2)^2): every spectre is a subgroup, whereas the symmetric three-element set containing zero and the two basis elements is not. For every real Banach space of dimension at least two, a compact target has a nonempty compact spectre source if and only if it is symmetric, contains zero, has at most countably many occupied unoriented real lines, and the series of maximal vectors on those lines is unconditionally convergent. In finite dimensions the last condition is equivalent to summability of their norms. In particular a disk cannot be the spectre of even a bounded nonempty planar source. The one-dimensional compact problem has a different answer (see [survey P34](../compact-center-of-distances/README.md)).

**Proof:** [Complete manuscript](im-results/compact-spectra-agent5.md), exact Git blob `449e23edf35cbd400a3892231c4caa547f8d4a35`. Necessity: supporting faces, a width inequality, dual separation and compactness of bounded-coefficient sums. Sufficiency: compact zonotope and marker blocks; transverse exposed-face layers in dimensions at least three, and summable paired-hole packing in the plane.

**Verification:** two distinct nonauthor reviews of the exact manuscript and source/priority clearance pending. A scoped search for the compact directional characterization found no equivalent result; not an exhaustive priority decision. The published prior unrestricted theorem is explicitly separated from the compact classification. No verified-count increment.

**Result record:** [candidate](../../results/records/spectre-realization-compact-classification.md).
