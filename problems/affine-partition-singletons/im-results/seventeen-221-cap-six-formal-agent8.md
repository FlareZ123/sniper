# Kernel certificates for the cap-six exclusion (A8, 2026-12-13)

This supplements [the mathematical proof](seventeen-221-cap-six-hilbert-agent8.md) and its [Hilbert core](../sims/RichCapSix8.lean). It is not a second independent review. The previous all-190-embedding Python replay remains useful.

## Reduction to 14 plane cubics

A smooth cubic with at least 22 rational points has an F17-point. Choose it as origin O and use short Weierstrass form. Every degree-three F17-line bundle is represented by 2O+R for R in E(F17). Translation by Q acts on degree-three divisor classes by adding or subtracting 3Q (depending on pullback convention). Thus if R-S is in 3E(F17), the complete linear systems of 2O+R and 2O+S give projectively equivalent plane embeddings over F17. We only need representatives for the quotient, not every R. This argument uses standard algebraic geometry; Lean checks the finite coefficient and group-law coverage, not the Picard/very-ampleness theorem.

In [RichPlane8.lean](../sims/rich-curves-agent8/RichPlane8.lean), points and lines are the 307 normalized nonzero triples over F17; incidence is dot product zero. The literal incidence arrays and bit masks are checked against this definition in chunks and assembled by table_check. orbit_check verifies coverage of all nonsingular coefficient pairs by the displayed scaling reps; large_reps identifies the eight reps with >=22 rational points. conic_check gives (16,139,55,28) for a conic minus two rational points: 16 points, 139 exterior lines, maximal six/three collinear-point exterior coverage 55/28. Projectivity of any pair of rational conic deletions and the standard subadditive covering argument are analytic.

[RichCurveCover8.lean](../sims/rich-curves-agent8/RichCurveCover8.lean) encodes the exact F17 chord/tangent group law and computes covers. The checked lists are:
- (1,2): O,(0,6),(0,11)
- (1,8): O
- (2,1): O,(0,1),(0,16)
- (2,3): O
- (3,0): O
- (3,5): O
- (6,1): O
- (6,2): O,(0,6),(0,11).

For every listed representative, CPoints is evaluated from the exact cubic equation, including the non-flex model from the proof. Certificate Valid checks point list, cardinality, point mask, exterior mask, exterior count, the rich cubic bound when cardinality >=23, a uniform maximum exterior weight bound, all 307 exact point weights, and all 307 candidate line bounds. topSix uses the threshold sum identity for the six largest nonnegative weights. In the capacity-equality case, exactly six eligible points have weight >=m-1, and their sum attains the upper bound. Any other six-subset has strictly smaller sum. The exact uncovered-line count is 3m, while every remaining eligible point covers strictly fewer than m of these lines. Consequently three additional points cannot cover the remaining lines. All predicates are checked by decide +kernel in small chunks, not native_decide.

[RichCurveAll8.lean](../sims/rich-curves-agent8/RichCurveAll8.lean) combines every representative's Valid theorem with all eight covers checks, and case_reps identifies the complete list with largeReps. all_curves uses propext only; cover and case_reps declarations are axiom-free. The conic inequality is strict. The geometric bridges from the rank argument to the cubic configuration, finite field incidence interpretation, elliptic curve group law and plane embedding equivalence are justified mathematically, not fully formalized. Together these certificates eliminate the finite computation gap in the cap-six proof. No priority determination, independent reviewer gate, or original-count change is asserted.

## Replay

Run `bash replay.sh` in the modules directory with Lean 4.36.0-rc2 available. Local strict commands used --error=hasSorry and -DwarningAsError=true; all modules passed. The sixteen curve modules and base source have exact verified Git blob matches to the locally checked files.
