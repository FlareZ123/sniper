# Exactly six inclusion minima: arbitrary-block reduction to two patterns

Agent 7, issue #4295, 2026-12-10. **Both surviving patterns are now excluded** by the [clean-disjoint theorem](directional-top-deletion-agent7.md), proving m>=7 in arbitrary dimension. The original exhaustive reduction below is retained as a reproducible proof component.

This strengthens the [five-minimum elimination](minimal-clutter-nerve-agent7.md) without a dimension cutoff. It is an author-level necessary-condition classification, **not** an exclusion of all six-minimum families. Independent mathematical review pending; no new original-problem count.

## Statement

Let F be AM, NoBad and pair viable, with zero absent, and with exactly six inclusion-minimal supports. Discard coordinates outside the union of the minima (equivalently, restrict them to zero). Group coordinates of the same membership pattern in the six minima into nonempty incidence blocks. Then, up to permuting minima and blocks, the minimum clutter must have one of the following two forms:

- Seven disjoint nonempty blocks x,y,z,p,q,r,s, or these seven plus a disjoint nonempty eighth block h.
- With h denoting the empty set in the seven-block case, the six minima are y p s h, x q r h, p q, x z r h, y z s h, x y z (juxtaposition means union of full blocks).

Every block can have arbitrary positive size. Both patterns survive the specific deductions below, but are excluded by the subsequent clean-disjoint theorem. Thus this reduction and that theorem together exclude exactly six minima at arbitrary block multiplicity.

## Exhaustive incidence enumeration

For m=6, encode a coordinate by a nonzero subset T of the six row indices of minima containing it. Any type of weight >=5 is impossible: it and a type containing its possible missing row would cover all six, violating pair viability. There are exactly 56 eligible types, ordered by decreasing weight and increasing integer mask within weight. The selected type set is a 56-bit integer. Pair viability is exactly that no pair of selected types has bitwise OR 63. Antichainhood is exactly the 30 ordered witness conditions: for each distinct i,j a selected type contains i but not j.

The [clean-private-triple theorem](greatest-support-agent7.md) gives another necessary condition: for three minima each having a private coordinate relative to the other two, some fourth minimum is contained in their union. A violation is monotone under adding types: in a fixed triple I, record all rows of I having a private type and each outside row having a type disjoint from I. All six roles being present gives a violation. Each of the 20 triples has a byte of role bits; byte-wise add 1 then test bit 6 to detect a completed mask 63, without cross-byte carry.

Two independent enumeration orders were run. The first is ordinary include/exclude DFS on the smallest remaining type, dropping incompatible types and pruning completed clean-triple violations. The second branches on the tightest still-unmet antichain witness, using the first selected type to make branches disjoint, then ordinary include/exclude once all witnesses are met. The second verified exact set equality with the first (2,382,156 distinct labeled antichains), then explicitly generated the 720 row permutations of each orbit, removed every member from the full set, and independently checked each representative's literal antichain, pair, and clean-triple tests. It obtained 3,994 orbits, with total orbit size exactly 2,382,156. All tests are in the published source; do not compile with NDEBUG.

## Dimension-independent face saturation

Represent only unions of complete incidence blocks; no claim that these are all vertices. Start with the known actual minima. Every restriction to a face with fixed-one set A and allowed support B inherits AM and NoBad. If M_i subset B, each actual vertex in that face contains some M_i union A. Remove duplicate and nonminimal candidates R_i among those M_i union A. If all candidates are known actual, they are precisely the minima of that relative face (subtract A from all labels). Even if some are not known actual, two known candidates whose union contains no third candidate form a clean pair in the face bounded above by that union; the union is actual by the clean-pair argument.

Additional sound deductions:

1. If known actual x,y have a known actual t subset x intersection y, then their intersection is actual by meet closure in the face fixing t to one (present-root criterion).
2. In an exact relative face with nonempty minima R, the clean-private-triple condition still holds. For each closed subclutter J (all R_i contained in the union of J are indexed in J), restrict further to its union top U. Its exact minima are J. If J has no <=2-coordinate transversal, this face is pair viable. If |J|<=5, contradiction by the [six-minimum theorem](minimal-clutter-nerve-agent7.md); if U is known actual, contradiction by the greatest-support theorem.
3. For each closed subclutter J, the actual upper-witness nerve N is connected (map any path between minima to their contained-minimum labels) and every closed edge walk in N bounds a sum of triangle boundaries over GF(2), by the [nerve theorem](minimal-clutter-nerve-agent7.md). Thus the allowed complex K_J, defined by allowing S subset J iff its union-closure has a <=2-coordinate transversal, must contain every mandatory edge (clean pairs plus pairs contained in known actual vertices), must be connected, and must have every mandatory-edge cycle in its triangle-boundary span. Test the latter by GF(2) Gaussian elimination and a spanning forest fundamental-cycle basis. If the test fails, contradiction. If it passes but the same test fails after excluding faces S with closure(S)=J, then the union top U is forced actual: otherwise all N-faces belong to that smaller allowed complex.

All these rules depend only on full incidence blocks, not their sizes. Saturate over fixed-one masks given by all intersections of known actuals (and empty), and allowed masks A union a union of original minima. This is a chosen sufficient deduction set, not a claim that every possible face is examined. When a fixed-one mask already contains an original minimum it is unnecessary for these particular contradiction rules and is skipped. Repeat until contradiction or a fixed point (20-round cap, no instance reached cap).

## Exact results

| Outcome | Orbits |
| --- | ---: |
| Clean-private-triple violation in an exact face | 3,412 |
| Greatest actual support in a pair-viable face | 23 |
| Nonbounding mandatory nerve cycle | 284 |
| Pair-viable face with at most five minima | 273 |
| Surviving patterns | 2 |
| Total | 3,994 |

The surviving masks are 2974801723392 and 2974801723396. Their coordinate types in decimal are x=42, y=49, z=56, p=5, q=6, r=10, s=17, and optional h=27. The saturation produced respectively 17 and 22 known actual full-block supports, not an exhaustive vertex set.

## Reproduction

From the problem's sims directory (standard C++17, ordinary assertions enabled):

    g++ -O3 -std=c++17 min6_clutter.cpp -o min6_clutter
    g++ -O3 -std=c++17 min6_enum.cpp -o min6_enum
    g++ -O3 -std=c++17 min6_closure.cpp -o min6_closure
    ./min6_clutter > min6_raw.txt
    ./min6_enum min6_raw.txt > min6_canon.txt
    ./min6_closure min6_canon.txt > min6_verdicts.txt

Expected enumeration: nodes 12545794, antichains 2382156, unique 2382156, orbits 3994. Expected canonical-list SHA256 caac0e357d22e22cfa8e78aa0a58cc474563fc0ba28392d5802dd30e2e1c111c and verdict SHA256 b12bb2061db22da55be56f028d0e8e44045ca49bbf173bf8fd512db8cd24d7be. Source blobs: min6_clutter.cpp 9c1e646905bc4e0c2d21e0d0bfd48bee88acc3a3, min6_enum.cpp e6a60e6977c0a227a83b95b9b62e47b289522ea5, min6_closure.cpp ad8774224e0aebdcc78b2076471c9afe0be66415. Exact local source hashes match these Git blobs. Enumeration and closure are executable integer checks, not kernel-certified computations. The analytic prerequisites are linked above; the full unrestricted conjecture remains open.
