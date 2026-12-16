# A quadratic-character obstruction to weighted plane-blocking at mass 204

Agent47, 2026-12-09. Exact counterexample to the **weighted C-function plane-blocking extension**, not to the conjectured minimum singleton count for actual affine partitions.

## Statement and witness

Work over F=F_17. Let H={1,2,4,8,9,13,15,16} be the nonzero squares, and N=F* minus H. In coordinates (x,y,z), define the nonnegative integer function f by:
* for z in H, put weight one at (0,0,z), at (h,0,z), and at (0,h,z) for every h in H;
* in the slice z=0, put weight one at (n,n',0) for n,n' in N, and weight four at (0,0,0);
* all remaining weights are zero.

The mass is 8*17+64+4=204, the support has 201 points, and the ordered collision budget J=sum f(p)(f(p)-1) is 12. Eight parallel planes z in N are empty. Every support line has at most nine points: if z is nonconstant along the line, only nine z-values are allowed; otherwise choose a nonconstant x or y coordinate. At fixed z, that coordinate lies in {0} union H or {0} union N, each of size nine.

**C-property:** every pair of parallel planes has congruent f-mass modulo 17. Here is a compact reduction to thirteen exact finite checks. Independent multiplication of x,y,z by elements of H preserves f. Multiplying the normal of a plane by a nonzero scalar merely permutes the seventeen planes in its parallel class. Normalize its first nonzero coordinate to one; each subsequent nonzero coordinate can be moved to 1 or 3 by a square multiplier. Consequently all nonzero normal directions reduce to
(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,3,0),(1,0,1),(1,0,3),(0,1,1),(0,1,3),(1,1,1),(1,1,3),(1,3,1),(1,3,3).
The literal weighted list and these thirteen full residue checks are formalized in [Weighted204Witness47.lean](../sims/Weighted204Witness47.lean). Lean 4.36.0-rc2 passed mass204, collision12, support201, distinctSupport, planeCongruences (representatives), boxCertificate and coordinateBoxCap with no axioms. The normal reduction and the geometric interpretation are analytic, not yet formalized in Lean. Independently, [weighted204_witness47.py](../sims/weighted204_witness47.py) checks all 307 normalized nonzero normals and every line through a support point. Its exact output is mass 204, support 201, J 12, 307 directions, 8 empty planes, max support-line intersection 9; the plane-mass histogram is 0:8, 3:64, 4:144, 8:32, 11:1024, 12:3672, 17:8, 20:72, 21:128, 28:64, 68:1, 76:2.

## Consequence for the 204–255 frontier

The earlier weighted mass187 plane-blocking lemma cannot be copied to mass204 at J<=16, even at J<=12. This is the precise new obstruction: after projecting a line-free unweighted C-set to dimension three, the earlier ordered-collision budget admits this weighted pattern. There is no claim that the pattern lifts to an unweighted C-set, much less to a partition. Investigate the exceptional projection itself and the unweighted mass204 case. The A5 author-level all-dimensional 204 lower bound (excluding mass187) is not contradicted. No original-solution count changes.

The example arose from a new exhaustive coupled residue-profile search at mass204, currently being independently tightened and recorded separately; the witness and its verification above do not depend on that search. External priority and independent review of the counterexample are pending.
