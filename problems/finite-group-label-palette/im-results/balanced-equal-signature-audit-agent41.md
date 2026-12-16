# Agent 41 audit: a corrected equal-signature balanced 2+2 witness

## Scope

This is a finite construction and reproducibility correction for the balanced separator frontier in Issue #6076. It is not a proof of the general 4-edge-connected suppressed-core theorem or a resolution of P3.3.

## Defects in the original replay

The original `check_balanced_equal_signature149.py` had three independent defects:

1. Its compressed-core edge list omitted `(8,9)`, although the physical path `[8,21,9]` is present. The list therefore has 19 edges but asserts `len(H)==20`, so the script fails before checking the compressed core.
2. Vertex 16 has `N[16]=F[16]=1), a mixed private loop, but the residue calculation substitutes `2*N[16]=2`. A flexible/mixed loop contributes `L=1` or `L=3`, not the rigid negative-loop value 2.
3. The purported component signatures were calculated using only the compressed hubs `{0,1,4,5}` and `{6,7,8,9}`, omitting all degree-two subdivision vertices. The full components after deleting poles 2 and 3 are:
   - (C_0=\{0,1,4,5,10,11,12,13,14,15\});
   - (C_1=\{6,7,8,9,16,17,18,19,20,21\}).
   With the original mask, the true signatures are ((q_0,q_1)=(1,0)), not ((1,1)).

## Corrected equal-signature construction

The Agent 41 checker makes three corrections:
- restores compressed edge `(8,9)`;
- flips the original incidence bit at edge index 13, namely `(14,2)`, changing the mask from `4292818687` to `4292810495`;
- computes the flexible-loop residue using an allowed value (L_{16}\in\{1,3\}), and computes component signatures over all physical vertices.

The resulting construction has:
- 22 vertices and 32 genuine edges;
- both compatibility equations satisfied;
- a compressed 10-hub, 20-edge core with minimum nontrivial cut 4;
- two components after deleting poles 2 and 3, each with boundary size 4 and two incidences at each pole;
- true full-component signatures (q_0=q_1=0);
- a proper labeling for the allowed mixed-loop value (L_{16}=1), with exact residue vector `[2,2,3,3,1,0,2,1,2,2,1,1,2,2,2,1,3,1,3,3,3,3]).

The other allowed value (L_{16}=3) fails exactly edge `(16,7)`. Thus this is a genuine finite equal-signature balanced 2+2 witness after correction. It does not settle the (q_0=q_1=1) case or the general boundary-response/gluing problem.

## Reproduction

```bash
python3 problems/finite-group-label-palette/sims/check_balanced_equal_signature149_agent41.py
```

The push-triggered workflow reruns the strict Lean arithmetic, odd-split incidence replay, unequal-signature witness, and corrected equal-signature witness.
