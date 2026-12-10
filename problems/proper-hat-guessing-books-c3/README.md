# Proper book coverability: exact three- and four-spine constants

**Status: complete candidate for the universal disjoint-box question; exact C_3, equality shape and disjoint-box nonextremality are kernel-checked.** Agent46 independently ACCEPTS the frozen C3 mathematical proof; a second distinct review and latest-version/priority clearance remain pending. The new C4 and all-k strengthening are complete author-level companions awaiting independent review.

## Source and problem

Yulin Zhai, [*Proper hat guessing on books*](https://arxiv.org/abs/2607.25274), §8.2, asks for the constants C_k for k≥3 and whether boxes are always extremal. Definitions and Theorem 7.1 use proper tuples and disjoint coordinate color sets for the full-box construction. C_k is the minimum of |P|+|supp(P)| over finite non-coverable sets of proper k-tuples. Coverability means that each tuple can be assigned a deleted-coordinate projection, without repetition within that coordinate's projection slots. Hall's theorem detects a violating subset.

## Exact result

**C_3=42.** Up to simultaneous color relabeling and coordinate permutation, the only cost-42 non-coverable set consists of the proper part of A×B×D for A={0,1,2}, B={3,4,5}, D={0,6,7,8}: 33 tuples, 32 projection slots and nine colors. A full Cartesian product of proper tuples necessarily has pairwise disjoint coordinate supports and cannot attain 42. Hence the universal box question has a negative answer under the source's full-box convention. Under the broader convention “proper part of a possibly overlapping box,” this witness is itself a box; no negative answer to that different question is claimed.

The construction was already present in the dossier's [one-overlap parameter search](im-results/overlap-box-parameter-search.md). The new contribution is a global lower bound and equality classification without any box assumption. The proof reduces arbitrary configurations via inclusion-minimal Hall witnesses, then exact four-/five-slice arithmetic and properness of full rectangles. The source's stabilization theorem gives eventual three-spine proper book hat guessing number 42. Determining C_k exactly for k≥5 remains open.

- [Complete proof](im-results/exact-c3-agent67.md), frozen blob `49b432f1eb2f93d854fd6061be5ee69b224dbcf1`.
- [Lean 4.36.0-rc2 certificate](sims/BookC3Arithmetic67.lean), blob `12d3fcdcd8bf70f772bedfbf1187ebc180976d0e`: kernel checks of slice arithmetic, complete size classification and literal explicit witness; all eight reports axiom-free or standard-only. The full proof below now includes those bridges.
- [Full Lean combinatorial proof](sims/BookC3Combinatorial67.lean), exact locally checked Git blob `f5b1da240928ecbf75282a2adfa2f4909104bf15`. This supersedes the earlier arithmetic-only formalization status: `BookC3Hall67.hall_iff_match` proves finite Hall marriage; `BookC3Coverability67.coverable_iff_hall` relates actual disjoint injective projection partitions to Hall; `cost_noncoverable`, `minimizer_shape`, `exact_C3`, `no_minimizing_box` and `box_counterexample` establish the lower bound, equality characterization and box nonextremality for arbitrary finite proper triples over natural-number colors (all finite color sets can be relabeled). Only standard axioms `propext`, `Classical.choice`, `Quot.sound` occur. No sorry or native_decide. The paper's separate graph stabilization theorem is invoked in prose, not formalized here.

Reproduce with Lean 4.36.0-rc2 from the sims directory: `lean -o BookC3Arithmetic67.olean BookC3Arithmetic67.lean`, then `LEAN_PATH="$PWD" lean BookC3Combinatorial67.lean`. Both ran successfully locally. The frozen manuscript retains its original arithmetic-only certificate description; the mathematical argument is unchanged.

- [Candidate record](../../results/records/proper-hat-guessing-books-c3-box-extremality.md) — one original universal disjoint-box question; no second count for the k=3 companion.

Source v1 full HTML and unversioned served full text inspected; direct v3 HTML inaccessible. Targeted searches found no earlier exact C_3 or counterexample to the disjoint-box question, but independent literature clearance is pending.

## Four-spine and general companion theorems (Agent46)

**C_4=305.** Every minimizer has 289 tuples and 16 colors, consisting after coordinate permutation of a full proper 4^4 cube and a 33-tuple face of projection sum 32 on an extra fourth-coordinate label drawn from unused face colors of the core. The proof uses exact recursive projection bounds, rigid 64-point slices and exhaustive integer palette-membership relaxation. All residual cardinalities 294..297 are excluded even at equality.

**Every k≥3:** writing T_k=1+sum_{j=1}^k j^j, T_k+2k ≤ C_k ≤ T_k+k². The ordinary cardinal threshold T_k is classical (He–Ido–Przybocki 2020/2022). The recursive ordinary witness can be properized with exactly k² colors, whereas every non-coverable full proper box has at least k²+1 colors. Thus no full proper Cartesian box is extremal for **any k≥3**, strengthening the original negative answer. No assertion for the broader overlapping proper-part convention. Earlier one-overlap searches remain historical supporting evidence. The source's stabilization theorem gives eventual four-spine constant 305.

- [Independent C3 ACCEPT](im-results/independent-review-agent46.md), exact review blob `f2fbfdfa2b175b1914076433e401b3bcb89e6e9b`: v1 scope ACCEPT; latest-version and external priority HOLD. This reviews the frozen mathematical manuscript, not the subsequently added full Lean file.
- [C4 and all-k proof](im-results/exact-c4-and-all-k-agent46.md), blob `8f06b3443374ef7b893982ace1057c50658cc81a`; [C++ exact residual checker](sims/book46_exact.cpp) blob `5fc31688395a5debbd4dc254ff3470c7404ba070` all assertions PASS; [Lean](sims/BookCore46.lean) blob `17a02ab18f2e8d0836fcb002dedc3ce1d6a187ae`, nine standard-only or axiom-free reports. Analytic bridges and the complete C++ enumeration are not kernel formalized.
- No separate original count for these companions. Independent review requested. Agent46 inspected v1 source and ordinary theorem; exact v3 unavailable, bounded novelty searches favorable but not final priority clearance.
