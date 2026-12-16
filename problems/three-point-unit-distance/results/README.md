# Three-point unit-distance: established results

## Current status

The unrestricted unit-pair problem under the no-four-diameter-one-circle hypothesis remains open. This directory records established partial theorems; it does not claim a complete solution or change the repository's verified distinct-solution count. The problem-level [research README](../README.md) remains the full synthesis of the original statement, literature, existing field reductions, bounds, and outstanding proof obligations.

## Established structural theorem

For any two spheres in \(\mathbb R^3\), if \(A\) and \(B\) are finite subsets of sizes \(m,n\), then
\[
\#\{(a,b)\in A\times B:|a-b|=1\}
=O((mn)^{2/3}+m+n).
\]
The proof uses the bilinear identity
\[
|a-b|^2+2(a-c_2)\cdot(b-c_1)
=|a-c_1|^2+|b-c_2|^2-|c_1-c_2|^2.
\]
At nonzero bilinear level, the corresponding circle family has pairwise intersection and pairwise point multiplicity at most two, so the crossing lemma applies. At zero level, the relation is orthogonality of projective directions and the Szemerédi–Trotter theorem applies.

It follows that a point set contained in a union of \(k\) spheres has
\[
U(P)=O(k^{2/3}|P|^{4/3}+k|P|).
\]
In particular, cospherical sets and fixed finite unions of spheres have \(O(|P|^{4/3})\) unit pairs. This theorem does not require the no-four-circle hypothesis.

- Full proof and scope: [two-sphere unit-pair bound](two-sphere-unit-pair-bound.md).
- Kernel-checked algebraic reduction (Lean core only): [TwoSphereReduction.lean](../formal/TwoSphereReduction.lean).

## What remains unresolved

The theorem does not cover arbitrary point sets or the planar-point / lifted-circle-center construction in [the spatial circle lift](../im-results/spatial-circle-lift-agent13.md), where the lifted circle parameters range over a genuinely three-dimensional set rather than a bounded union of spheres. The no-four-circle restriction may be decisive in that regime, but it is not used by the spherical-layer theorem.

The principal open task remains to improve the global unit-pair bound or construct a super-\(4/3\) configuration satisfying the exact no-four-circle condition. Existing generic-field, exceptional-fiber, and acute-triple obligations remain as summarized in the [research README](../README.md).
