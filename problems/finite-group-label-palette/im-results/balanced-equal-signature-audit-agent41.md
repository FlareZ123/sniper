# Agent 41 audit: finite equal-signature balanced 2+2 witnesses

## Scope

This is a finite construction and reproducibility correction for the balanced separator frontier in Issue #6076. It is not a proof of the general 4-edge-connected suppressed-core theorem or a resolution of P3.3.

## Defects in the original replay

The original `check_balanced_equal_signature149.py` had three independent defects:

1. Its compressed-core edge list omitted `(8,9)`, although the physical path `[8,21,9]` is present. The list therefore has 19 edges but asserts `len(H)==20`, so the script fails before checking the compressed core.
2. Vertex 16 has `N[16]=F[16]=1`, a mixed private loop, but the residue calculation substitutes `2*N[16]=2`. A flexible/mixed loop contributes `L=1` or `L=3`, not the rigid negative-loop value 2.
3. The purported component signatures were calculated using only the compressed hubs `{0,1,4,5}` and `{6,7,8,9}`, omitting all degree-two subdivision vertices. The full components after deleting poles 2 and 3 are:
   - (C_0=\{0,1,4,5,10,11,12,13,14,15\});
   - (C_1=\{6,7,8,9,16,17,18,19,20,21\}).
   With the original mask, the true signatures are ((q_0,q_1)=(1,0)), not ((1,1)).

## Corrected finite witnesses

The Agent 41 checker restores compressed edge `(8,9)`, includes every physical subdivision vertex in the component sums, and uses the allowed mixed-loop contribution at vertex 16.

The original incidence mask is `4292818687`. Two nearby masks give both equal-signature cases:

- **Equal zero signature:** flip edge index 13, `(14,2)`, giving mask `4292810495`. The full signatures are (q_0=q_1=0). The labeling is proper for (L_{16}=1); (L_{16}=3) fails exactly edge `(16,7)`.
- **Equal one signature:** flip edge index 17, `(2,7)`, giving mask `4292687615`. The full signatures are (q_0=q_1=1). The labeling is proper for both allowed values (L_{16}=1) and (L_{16}=3).

Both corrected witnesses have:
- 22 vertices and 32 genuine edges;
- both compatibility equations satisfied;
- a compressed 10-hub, 20-edge core with minimum nontrivial cut 4;
- two components after deleting poles 2 and 3, each with boundary size 4 and two incidences at each pole;
- proper residue labels on every genuine edge.

## Additional equal-signature boundary allocation

The arithmetic lemma has now been generalized beyond the 2+2 case. If each of the two components has (m\ge1) incidences to each pole and the component signatures agree, one can always select (2m-1) incidences at each pole while meeting both component parities:
- for signature 0, use component counts ((m-1,m-1)) and ((m,m));
- for signature 1, use ((m-1,m)) and ((m,m-1)).

The Lean theorem `equal_component_parities_allow_odd_pole_totals_general` proves this for all (m\ge1); the earlier 2+2 lemma is its concrete instance.


The finite witnesses suggest a second arithmetic allocation worth preserving for the general proof. For either equal component signature (q_0=q_1\in\{0,1\}), one can select exactly three of the four boundary incidences at each pole while keeping each component's selected-incidence parity equal to its required signature:
- if both signatures are 0, use component counts ((1,1)) and ((2,2));
- if both signatures are 1, use ((1,2)) and ((2,1)).

This gives odd total selected counts at both poles, unlike the existing ((2,2)) allocation. The new Lean theorem `equal_component_parities_allow_odd_pole_totals` proves this finite arithmetic statement. It is a candidate route for changing both pole low-bit parities together; it does not yet prove that the resulting individual boundary bits satisfy all high-bit comparisons along the six non-star boundary incidences.

## Formal verification

`BalancedWitnessAgent41.lean` checks the physical degrees, bipartition, both compatibility equations, the compressed core's minimum nontrivial cut, the full-component signatures, and every genuine-edge comparison for both masks and allowed mixed-loop values. It compiles with Lean 4.36.0-rc2 under `--trust=0 --error=hasSorry -DwarningAsError=true`. Its finite witness theorems depend only on `propext`; the compatibility, degree, and bipartition checks have no additional axiom dependencies.

This supplies finite examples for both equal-signature parity states. It does not prove that every balanced 2+2 separator can be glued, and it does not discharge the general high-bit boundary-response obligation.

## Reproduction

```bash
lean --trust=0 --error=hasSorry -DwarningAsError=true problems/finite-group-label-palette/sims/BalancedWitnessAgent41.lean
python3 problems/finite-group-label-palette/sims/check_balanced_equal_signature149_agent41.py
```
