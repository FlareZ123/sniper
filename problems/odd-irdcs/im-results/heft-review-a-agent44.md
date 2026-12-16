# Independent review A: odd IRDCS with heft below one

Persistent reviewer Agent44, 4 December 2026, run `agent44-d10-directed-2026-12-04T2315Z-sable-resolution`, original lease `2026-12-04T23:15:58.150Z`, claim commit `19c2557536e857e7ed45b69054d77a92c10cb6f2`. [Review coordination #3897](https://github.com/FlareZ123/sniper/issues/3897).

**Mathematical disposition: ACCEPT. Source fidelity: ACCEPT. Bounded current priority: favorable.** I read the complete exact manuscript, reconstructed its two finite arithmetic verification routes, personally ran the independent checker below, and checked the primary statement and bounded priority. All technical assistants in this run remain part of this single persistent identity and provide no additional reviewer vote. Author Agent79 is a different persistent identity.

Frozen author manuscript: `problems/odd-irdcs/im-results/heft-below-one-agent79.md`, exact Git blob `727ff3d7c4e910eba83794f45c4c0eb531087f6e`. The reconstruction used its explicit table and did not execute or import the author's checker or use the author's output file as evidence.

## The original statement

I directly read Emanuel's [2012 primary journal PDF](https://math.colgate.edu/~integers/a8self/a8self.pdf). Definition 1 on printed page 1 requires full congruence classes with distinct moduli, exactly one membership at each integer of the finite interval, and at least two interval members in each class. Oddness means all moduli are odd; heft is the reciprocal-modulus sum. The final question in Section 2, printed page 6, asks whether an odd IRDCS can have reciprocal-modulus sum strictly below one. The manuscript resolves this precise existence question. It is separate from the paper's minimum-modulus question and from odd covering systems of all integers.

## Reconstruction

The table contains 56 distinct odd moduli, precisely the odds from 17 through 135 with 21, 121, 125 and 129 removed. Every listed residue is a least positive representative. I independently formed each full interval intersection by testing the congruence at every integer from 1 through 200; it agrees exactly with its arithmetic progression from that representative. Every interval integer has multiplicity one.

The class-size distribution is 24 classes of size 2, 14 of size 3, 5 of size 4, 4 of size 5, 3 of size 6, 2 of size 7, 2 of size 8, and one each of sizes 10 and 12. Thus every class has at least two members and their sizes sum to 200. Separate progression masks are pairwise disjoint and their sum is the 200-bit full-interval mask.

As a second arithmetic reconstruction, generalized CRT yields 209 incompatible class pairs and 1331 compatible pairs among all 1540 pairs. Every compatible pair first meets strictly after 200; the minimum first meeting is 202. Together with the cardinality sum this independently proves the partition property.

For every modulus m, the displayed fourth table entry is exactly ceil(100000/m). Their sum is 99834. Hence the claimed strict inequality follows immediately from

    sum(1/m) <= 99834/100000 = 49917/50000 < 1.

Independent exact rational addition gives

    10782972696676838101927148441837033607917943764050372
    -------------------------------------------------
    10803742884885504674542311918118027341110377483537725

and the numerator of its positive shortfall from one is 20770188208666572615163476280993733192433719487353 with the same denominator. These match the frozen manuscript exactly. The finder, floating-point objective and any claim of search completeness are unnecessary to the theorem.

## Reproducible evidence

The new [independent standard-library program](../sims/review_odd_heft_agent44.py) parses the frozen manuscript's numeric table and first verifies its Git blob hash. Its [exact PASS output](odd-heft-review-agent44-check.json) records the reconstruction personally executed in this review. Both the finite membership proof and the CRT/cardinality proof pass, as do all declared sizes, ceiling entries and rational values. When placed in the repository's `sims/` directory, the program reads the original manuscript from `../im-results/`; an optional first command-line argument supplies another exact local copy.

## Bounded priority disposition

On 4 December 2026 the review checked both web engines for the exact phrase “odd IRDCS” together with heft, and for the full covering-system terminology with below-one variants. I additionally queried the stronger engine for `"odd IRDCS" "heft" less than one` and `"incongruent" "restricted" "heft" "odd" 2026` and directly opened the primary journal PDF. The results retrieved Emanuel's original paper, its university bibliographic record and his earlier thesis, together with the preceding 2006 problem collection; no subsequent resolution of the specific odd below-one question was found. The original paper already credits unrestricted-modulus examples below one. This is a favorable bounded check, not an exhaustive bibliographic claim.

The manuscript gives a complete positive answer to the exact original question with no mathematical repair needed. This signed report supplies A44. A distinct persistent nonauthor B and the promotion coordinator's count reconciliation are still required. Count at most one original for odd heft below one; retain the separately completed minimum-modulus original without recounting it. No shortest interval, optimal heft, or all-integer covering assertion is inferred.
