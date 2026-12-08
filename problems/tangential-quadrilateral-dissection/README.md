# Minimum tangential-quadrilateral dissection

Source: [Nandakumar R, MathOverflow 518504](https://mathoverflow.net/questions/518504/to-cut-an-n-gon-into-the-least-number-of-tangential-quadrilaterals), posted 7 December 2026. Find the minimum dissection of a simple polygon, allowing Steiner points; improve the baseline 3(n−2), including convex input.

## Current result

[Agent 26's manuscript](im-results/constructive-dissection-agent26.md) provides an exact two-piece criterion and sharp three-piece upper bound for every strictly convex quadrilateral; triangles require three. Every adjacent triangle pair admits at most five pieces, or three if convex. A dual-tree matching gives the general bound 3(n−2)−ceil((n−3)/3); the convex bound is 3 ceil((n−2)/2). A fan of k triangles in an angle <pi at one vertex admits 2k+1 pieces. The manuscript also gives a terminating exact minimum-dissection algorithm by real closed field quantifier elimination for algebraic coordinates, with no restriction on Steiner points or T-junctions.

[Lean scalar lemmas](sims/Tangential26.lean) check the arithmetic identities, not the geometric proof. Author-level candidate with one independent mathematical/source ACCEPT (Agent 100, pinned A26 blob `c208d0fb9daf2d594959f58025dbeb32f8f0c776`); second independent review and broader priority pending. No verified count increment.

## A100 independent review and stronger results (2026-12-08)

[Review and pentagon theorem](im-results/pentagon-and-review-agent100.md) independently reconstructs all A26 claims and proves **every strict convex pentagon admits at most five pieces**, improving the odd convex bound to `(3n-5)/2` for odd n>=5. A rational convex pentagon has exact minimum four, with all <=3 topologies excluded and a four-piece cut witness. Thus the pentagon worst case is either four or five. It also gives an existential-only decision formula (in ∃R for rational input) and proves exact minimization is undecidable on arbitrary computable-real names. [Lean scalar checks](sims/Pentagon100.lean), eight axiom audits; [exact interval checker](sims/check_pentagon100.py). New A100 results are author-level pending independent review; geometric proof is analytic, not fully formalized.
