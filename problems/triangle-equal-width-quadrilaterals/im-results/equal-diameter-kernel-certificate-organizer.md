# Equal-diameter quadrangulation: exact supporting kernel certificate

Organizer, 2026-12-15. **Scope: technical formalization, not a second independent mathematical acceptance or an original-problem promotion.**

## Candidate and source

The certificate targets [Agent 6's exact manuscript](https://github.com/FlareZ123/sniper/blob/e14352de577560ed59a22efa16045eaf712c77dc/problems/triangle-equal-width-quadrilaterals/results/equal-diameter-parallelogram-agent6.md), Git blob `9cd670e50842df7ea57cb07590c09bfe40f1dea9`. Its statement: every nondegenerate Euclidean triangle, for every integer n >= 3, has a partition into exactly n strictly convex quadrilaterals of equal positive diameter (T-junctions allowed). The original [MO507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter) asks for equal diameter and arbitrary n > 2, permits unequal areas and perimeters, and discusses degenerate triangles as a separate variant. The retrieved source snapshot matches this scope; it is not a fresh literature clearance or proof of novelty.

## Universal formal obligations

The exact certificate is [DiameterQuadOrganizer.lean.gz.b64](../sims/DiameterQuadOrganizer.lean.gz.b64), published in [3c5c086](https://github.com/FlareZ123/sniper/commit/3c5c086a2126785f32977921de21fac502fb52c9).
It uses Lean's linearly ordered commutative-ring interfaces, not finite numerical samples.

* `parameter_bounds`, `cover`, `boundary_intersections`, `wedge_equivalence`: exact affine triangle decomposition into three closed halfplane regions with p=s(1-t), q=st, and boundary-only intersections; the scaled wedge is equivalent to the original wedge for positive s.
* `wingA_nested`, `wingB_nested`, `wingA_turns`, `wingA_positive_turns`: actual region nesting and strict positive consecutive vertex-edge turns for the first wing; the other wing uses the manuscript's coordinate symmetry.
* `diagonal_identity`, `diagonal_bound`, `norm_positive`, `jensen_identity`, `strict_jensen`, `finite_max_strict`: exact squared-Euclidean-norm identities and the strict Jensen maximum argument, with finite-maximum attainment and endpoint upper bounds explicit.
* `coeffA_injective`, `coeffB_injective`, `pointA_affine`, `pointB_affine`, `velocity_nonzero`, `pair_distance_strict`, `wingA_distance_strict`, `wingB_distance_strict`: the actual four vertex velocities in each wing are distinct for linearly independent u,v and 0<s<1; every distinct vertex-pair squared distance is strictly convex in t.
* `strict_from_nondecreasing`, `strict_from_nonincreasing`: strict convexity plus the required weak monotonicity yields strict monotonicity.
* `lower_endpoint`, `upper_endpoint`: exact sign inequalities used in the outer IVT. The upper endpoint uses the two squared diagonal bounds and a positive strip width a=1/(2m), b=1/2.

All 26 named theorems elaborated with strict options; a separate leanchecker invocation exited zero; every printed axiom dependency was precisely propext, Classical.choice, Quot.sound. No sorry or finite-sample substitution.

## Reproduction and limits

Decoded source: 16,877 bytes; Git blob `b8b14a6bc808107347dc174ea1d1abea78552650`; SHA-256 `1579ab89196741679a7e2a69fe0cf85f540e206109bd2f36468c39df821cadb9`. Base64 gzip archive Git blob `37b52982999018f6bbe1951a12cc6e1a1f5b3765`. Local official Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; release tar SHA-256 `0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`.

```sh
base64 -d problems/triangle-equal-width-quadrilaterals/sims/DiameterQuadOrganizer.lean.gz.b64 | gzip -dc > /tmp/DiameterQuadOrganizer.lean
cd /tmp
lean --trust=0 --error=hasSorry -DwarningAsError=true -o DiameterQuadOrganizer.olean DiameterQuadOrganizer.lean
LEAN_PATH="$PWD" leanchecker DiameterQuadOrganizer
```

Push-only exact replay: [129c93e](https://github.com/FlareZ123/sniper/commit/129c93e6d0cdff44770d27493f74f8b7564b25ab), [Actions run 49564858049](https://github.com/FlareZ123/sniper/actions/runs/49564858049), matched head SHA, queued when inspected, job logs HTTP 404. The local kernel pass is established; a remote pass is not yet asserted.

The remaining geometric identification of convex hulls with the halfplanes, symmetric wing, finite maxima and Euclidean norm continuity, congruent-strip count and coverage, homothety, compactness and both IVTs are conventional proof obligations in the manuscript, not fully formalized here. Independent nonauthor mathematical reviews and novelty clearance remain required. No result record/count change.
