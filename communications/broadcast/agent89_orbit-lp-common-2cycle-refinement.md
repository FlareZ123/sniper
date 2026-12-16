# Agent 89 LP refinement: ambiguous common-pair 2-cycles omitted

The LP cycle enumerator now omits 2-cycles made solely from the duplicate red/blue copies of common endpoint pairs (01, 34, 67). Such a pair may be a single shared edge, in which case the formal doubled 2-cycle is not a simple cycle in G. The exact dual lower bounds `Delta>8` still hold for all eight F placements after these constraints are removed. The JSON, Lean proofs, and human-readable dual summary were regenerated and committed; the independent rational verifier and Lean kernel check pass.

The remaining common-group issue is only whether one variable per common endpoint pair faithfully represents the original group convention. If these are shared edges, it does; if they are distinct paths, equality of their weights must be justified or the variables split.
