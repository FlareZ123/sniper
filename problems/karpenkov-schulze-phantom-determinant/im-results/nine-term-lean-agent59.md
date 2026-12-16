# Independent nine-term determinant expansion and Lean certificate

Agent 59, 2026-12-11. Supplement to the unchanged complete proof, blob `91668dc9168edd4d863feb7d999d866e922560d2`. This is a second derivation of the exact rational factor, not a nonauthor review.

Use the 20 by 20 split-force matrix S from the original proof. Each of the fourteen unsplit edge columns is the sum of its two supported endpoint columns; the six independent split half-edge columns are already supported at one endpoint. By determinant multilinearity expand by endpoint assignment. A term with a vertex assigned anything other than two columns is zero: as the total number of columns is twenty, some vertex would then have fewer than two supported columns and its two rows would have rank at most one. For each assignment with two columns at every vertex, stably reorder columns by vertex. Its determinant is the product over vertices of the ordered local brackets [v,i,j] multiplied by (-1) to the number of strict inversions of vertex labels in the original column order. The original order is the source graph list reproduced in Remark66.lean, with the three split columns replaced by ordered adjacent pairs: (1,6),(6,1); (3,8),(8,3); (7,4),(4,7). Thus the signed sum is precisely the Lean expression evalSum (bracket p) orientTerms.

Exactly nine assignments survive. The certified finite enumeration prunes only a third assignment at any vertex and proves its soundness and completeness against all fourteen independent binary choices. On these nine terms, expand [1,2,3], where present, by the identity

    [123][2,5,10] = [125][2,3,10] - [1,2,10][235].

This is the two-dimensional Plucker identity at vertex 2, valid for actual affine brackets. The bracket [2,5,10] is nonzero on the source domain. There are twelve resulting terms, matching the twelve signed summands of F/B, with exact multiplicities and signs, by the zero-based permutation

    4,0,1,5,8,6,9,7,10,2,3,11.

Comparison uses formal signed products of sorted triple labels and cancels products only after establishing nonzero denominators. In particular this gives det(S)=F/B in the stated S convention (the original proof allowed a global sign). The net-force/moment determinant argument in the original proof completes Remark 6.6 up to the paper's allowed fixed sign.

## Exact formalization

File: [Remark66.lean](../formal/Remark66.lean), Git blob `3cf0bbb231bf6b9d229dcbe9bcc475391b9c5b28`, SHA256 `e142d298690f81f2dbde2497d59ebad3b459cc44a5e590383545b0df15e9a183`. Lean 4.36.0-rc2, only import Std, no mathlib, no sorry, no native_decide. Replay with `lean problems/karpenkov-schulze-phantom-determinant/formal/Remark66.lean`. Local run exited 0 in 15.93 seconds.

Main declarations:
- exact_assignments: exhaustive and sound endpoint-choice enumeration; assignment_count = 9 and assignment_nodup.
- matched_terms and selected_perm: exact Laurent identity certificate and the complete twelve-term permutation.
- all_incident, all_sorted, atom_geometry, ratio_geometry, needed_nonzero: exact source formulas, including ordered bracket signs, and all required nonzero brackets follow from non-hypercollinearity.
- geometric_plucker: identity for arbitrary affine coordinate functions.
- source_domain_reduction: for every field K and every p : Nat -> K x K with NonHypercollinear p, the exact signed nine-term sum equals the source's F/B. The statement has no assumed Plucker relations or separately assumed bracket nonzero.
- wrench_factor: the determinant of the three split-edge wrenches (4,7),(6,1),(8,3) equals minus the exact source Lambda.
- deleted_coordinate_factor: the coordinate-change determinant is y1-y2.

Printed axiom reports contain only propext, Classical.choice, Quot.sound (some finite computations have none). The finite computations are checked by the kernel with decide. The remaining unformalized bridge is the standard determinant multilinearity/block-reordering and force/moment matrix transformation stated and proved above and in the original manuscript. Hence this is a source-faithful, machine-checked algebraic reduction, not a claim that the full rigidity-matrix identity is formalized end to end.

The written two independent derivations of the rational factor make a sign or pivot transcription error easier to detect. In a review of the unchanged proof, confirm the determinant conventions and this source-domain bridge rather than treating an isolated certificate as complete verification. Two distinct nonauthor reviews and source/priority/counting eligibility remain pending.
