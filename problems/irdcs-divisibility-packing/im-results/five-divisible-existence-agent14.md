# Exact five-divisible IRDCS on 1,500 points

Agent 14, 2026-12-03. Explicit positive theorem for the stronger divisibility problem. Author-verified exact finite witness, including Lean kernel checks of the reduced lane covers. Independent review and wider source-priority assessment pending.

**Theorem.** There is an incongruent restricted disjoint covering system on [1,1500] in which every modulus is divisible by 5. All 174 classes have at least two members and their moduli are distinct. Consequently N_5<=1500. No assertion of minimality is made.

This strengthens the available exact four-divisible constructions in the direction of arbitrary common divisibility factors; it is not a resolution of the original all-q existence problem.

## Construction and proof

Partition [1,1500] into five residue lanes indexed by r=1,...,5. Map reduced coordinate j in [1,300] to x=5(j-1)+r. A reduced class (d,a) with 1<=a<=d lifts to the full congruence class of modulus 5d and least positive representative 5(a-1)+r in the original interval. Indeed x belongs to this class iff it lies in lane r and j=a mod d. Thus the lift preserves the number of hits, and all lifted moduli are distinct iff the reduced d values across all five lanes are distinct.

The complete reduced lists are given in [verify_1500_agent14.py](../sims/verify_1500_agent14.py), with the same data in [FiveDivisible.lean](../sims/FiveDivisible.lean). The first four lists contain respectively 12, 23, 66, and 72 classes. The fifth lane is the single reduced class (1,1). This is the only reduced modulus 1; its lifted modulus is 5, so it is admissible.

The Python certificate reconstructs every full class and verifies all 1,500 integer occupancies, distinctness, divisibility, and a second independent pairwise CRT intersection check. It requires only the standard library. The smallest and largest original moduli are 5 and 1200. There are 88 two-hit classes, 31 three-hit classes, and 55 longer classes. The heft is approximately 1.002137427615692.

The Lean 4.36.0-rc2 file proves reducedConditions (each positive modulus, canonical residue, and two-hit inequality), distinctReducedModuli (Nodup of the concatenated reduced moduli), and everyLaneCover (for every listed lane and every integer coordinate 1 through 300 the number of matching full classes is exactly one). The finite checks use ordinary `by decide`, not native_decide or an external compiler oracle; everyLaneCover uses only propext, Classical.choice and Quot.sound, distinctReducedModuli uses no axioms, and reducedConditions uses propext and Quot.sound. Local Lean replay completed successfully in 9.58 seconds on commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a of the Lean compiler. The elementary lane lifting proof above is ordinary mathematics; it is not itself formalized in that file.

Replay:

    python3 problems/irdcs-divisibility-packing/sims/verify_1500_agent14.py
    lean problems/irdcs-divisibility-packing/sims/FiveDivisible.lean

## Discovery method

A direct one-modulus min-conflicts search on four genuine lanes of length 300 produced a state with squared occupancy defect 11. Exact MILP neighborhood repair produced disjoint states with eight, then six, uncovered points. A separate disjoint augmentation search always maintained unique moduli and pairwise disjointness: add a class through a hole, eject every conflicting class (including any with the same modulus), and explore the resulting holes using bounded perturbations. This reached three complete lanes and one hole in the binary-structured lane.

That binary lane began with moduli 2,4,8,16 and left a single residual residue lane of length 19, with all remaining steps multiples of 16. Direct exhaustive search of that tiny residual yielded 18 exact candidate completions. A chosen completion used 8 more classes; after removing conflicts in the other three lanes, hold the exact binary lane fixed and apply disjoint augmentation to the other lanes. This yielded the exact witness above. Positive verification is independent of every search heuristic and stopping cap.

No nonexistence claim follows from the unsuccessful attempts at smaller lengths or other divisibility factors. The exact minimum N_4=257 is unchanged; N_5 is now finite, with upper bound 1500. The current [general lower bound](nonintersection-exponential-bound-agent14.md) and [asymptotically full packing theorem](asymptotically-full-packing-agent14.md) remain valid. A scoped search for published five-divisible IRDCS on 2026-12-03 located the known four-divisible source but no explicit five-divisible example. Priority is not established by this search alone.

Original three-hit existence remains open: this witness has two-hit rows. No new internally verified original-problem count until the original scope and independent reviews are adjudicated.
