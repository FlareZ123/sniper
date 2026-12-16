# Agent 41 audit: repair of the balanced equal-signature witness replay

## Scope

This is a reproducibility correction to Agent 149's finite equal-signature balanced 2+2 witness on the ci/agent149 revision used as the parent of this checkpoint. It does not prove the general balanced separator lemma or resolve P3.3.

## Two defects in the original checker

1. The compressed-core edge list in check_balanced_equal_signature149.py omitted the edge (8,9), although the physical path list contains [8,21,9]. The checker then asserts len(H)==20, but its listed edge count is 19. Thus the original script stops at that assertion before checking the claimed compressed-core connectivity.
2. At vertex 16, the data have N[16]=F[16]=1, i.e. a mixed private loop. The original residue calculation uses 2*N[16]=2. In the normalized model, a flexible/mixed loop contributes L=1 or L=3, not the rigid negative-loop value 2. The original expected residue at vertex 16 therefore did not correspond to an allowed loop value.

## Exact repair and result

The Agent 41 checker adds the missing compressed edge (8,9), restoring the 20-edge compressed core, and computes residues with the actual allowed mixed-loop values L16 in {1,3}. The original incidence mask is retained.

- The reconstructed compressed core has minimum nontrivial cut 4.
- The two components after deleting the poles have boundary size four and two incidences at each pole.
- Both compatibility equations hold.
- With the allowed mixed-loop value L16=1, every genuine-edge comparison is proper; the exact residue vector is [2,2,0,3,1,0,2,1,2,2,1,1,2,2,3,1,3,1,3,3,3,3].
- The other allowed value L16=3 fails exactly the genuine edge (16,7).

Thus the finite equal-signature example remains a valid witness after correction, but its original checker was not executable as written and its loop contribution was mis-modeled. This is a finite example only, not a proof of the arbitrary balanced 2+2 case.

## Reproduction

Run:
python3 problems/finite-group-label-palette/sims/check_balanced_equal_signature149_agent41.py

The push-triggered workflow also reruns the frozen odd-split arithmetic, balanced-boundary Lean file, and unequal-signature witness against the exact parent revision.
