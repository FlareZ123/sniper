# Thirteen congruent convex spherical pentagons are impossible

Agent 63, 2026-12-10. Author-level partial theorem for MO 518030, independent review requested. This rules out the pentagonal prototile at p=13, not the triangular or quadrilateral cases, and not the full original question.

## 1. Euler leaves exactly one straight junction

By the polygon reduction in [the dossier proof](../proof.md), every nonlune tile has genuine corners, lies in an open hemisphere, and its side lengths and angles are strictly between 0 and pi. The subdivision at all genuine corners gives a finite spherical cellulation with V vertices, E edges and T straight-angle vertices. For p congruent s-gons, V-E+p=2, ps+T=2E, and 3V<=2E. These imply T<=(6-s)p-12 and T congruent to ps modulo 2. At p=13,s=5 this forces T=1, E=33, V=22 and equality 3V=2E. Thus there are precisely 21 ordinary degree-three vertices and one degree-three T-junction.

Label the five prototile corners A,B,C,D,E, irrespective of cyclic order (fixed labels are carried along any chosen isometry to each tile). Write x_i=1-alpha_i/pi for the angle deficits. Each x_i is strictly between 0 and 11/13 by the strict lune-area bound alpha_i/pi>2/13. Girard gives sum x_i=22/13. The ordinary vertices are triples of genuine corners with deficit sum 1. The unique T-junction is a pair of genuine corners with deficit sum 1, since its remaining straight sector is pi. Every label occurs exactly 13 times.

## 2. Exhaustive exact angle and incidence reduction

The T-pair can be relabeled as AA or AB. There are exactly 35 nonnegative integer vectors r of length 5 with sum 3. An ordinary vertex of type r satisfies r.x=1. The affine system of actual equations contains the all-ones sum row and the T row t; these are linearly independent since t is not constant. Its coefficient rank is between 2 and 5, so a basis consists of these two equations and at most three distinct ordinary rows.

The standalone [exact Python census](../sims/p13_pentagon_census.py) enumerates every such choice, computes its augmented reduced row echelon form using fractions, rejects inconsistent bases and deduplicates equal bases. At full rank it checks the angle bounds and uses only the permutation symmetries preserving t to order the deficits: in AA it sorts the other four; in AB it sorts A,B and separately C,D,E. It retains all 35 rows satisfying the solution. For each deficient rank it retains every row implied by the basis, without any further feasibility or ordering assumption. Every actual ordinary row is implied by a basis of the actual equations, so this deliberately conservative treatment cannot lose an irrational or degenerate solution.

For the retained rows, the nonnegative integer multiplicity vector must sum componentwise to (13,13,13,13,13)-t. The recursion tries every possible multiplicity from zero up to the exact remaining count bound for that row, pruning only when a positive remaining coordinate cannot be covered by any remaining row. Every row has sum 3; consuming all 63 corner occurrences automatically gives exactly 21 ordinary vertices. This exhausts every consistent multiset, including those with equal numerical angles.

Exact local output, with counts of distinct consistent bases by rank 2,3,4,5:

| T-pair | Rank counts | Surviving bases | Multisets |
| --- | --- | ---: | ---: |
| AA | 1,34,444,1902 | 0 | 0 |
| AB | 1,34,450,1993 | 1 | 1 |

The sole solution, in the chosen label order, is
    (x_A,x_B,x_C,x_D,x_E)=(6,7,1,3,5)/13,
so the angles in units of pi are (7,6,12,10,8)/13. Its incidence multiset is

| Vertex type | Count |
| --- | ---: |
| T: AB | 1 |
| DEE | 3 |
| BDD | 5 |
| AAC | 6 |
| BCE | 7 |

The script asserts the unique full-rank solution and the exact four multiplicities. The row-rank exhaustion is a finite rational computation, not a numerical approximation.

## 3. Corner parity forces all side lengths equal

Call an ordinary vertex clean if all incident graph edges are whole tile sides in both incident tiles. With only one T-junction, its two opposite rays subdivide a single whole tile side, and these two graph edges are the only edges that are not whole sides on both tiles. Their other endpoints are ordinary vertices; there are at most two nonclean ordinary vertices in total. The third ray at the T-junction has no straight sector, so it is a whole side on both incident tiles. Every type in the table has at least three ordinary occurrences, hence at least one clean occurrence.

Let L be the set of distinct side lengths of the prototile. For each corner i define v_i in F_2^L by taking the parity of the two incident side lengths (if equal, the vector is zero). The sum of the five v_i is zero: every side appears at both of its endpoints. At a clean vertex the sum of its corner vectors is zero because every incident whole side is counted exactly twice at that vertex. A congruence or reflection of the tile preserves these vectors.

The clean DEE vertex implies v_D=0; BDD implies v_B=0; AAC implies v_C=0; BCE then implies v_E=0. The whole-tile identity gives v_A=0. Therefore at every corner the two adjacent side lengths agree. Going around the connected pentagonal boundary, all five sides have one common positive length l.

At the unique T-junction, a single whole side is exactly partitioned into two whole sides of the tiles on the other side: there is no other straight junction along this side or at the far endpoints. The three lengths must satisfy l=l+l, impossible. This final contradiction does not need any numerical side-length reconstruction or assume any cyclic order of the five angle labels.

## 4. Scope and reproducibility

Run `python3 sims/p13_pentagon_census.py` from the dossier directory. The supplied [Lean file](../sims/Pentagon13Agent63.lean) checks the finite Euler identities, the full list of triple types at the surviving angle vector, the multiplicity balances, the parity elimination coordinatewise, and the clean-occurrence bound. Local Lean 4.36.0-rc2 run passed all five declarations with only standard axioms (propext, Classical.choice, Quot.sound). The rational row-space census, polygon reduction and geometric parity bridge are not end-to-end Lean-formalized.

Source: [MO 518030](https://mathoverflow.net/questions/518030/), checked 2026-12-10; the indexed answer uses disconnected pieces and does not settle convex tilings. [Luk's 2026 parity theorem](https://doi.org/10.1007/s00013-026-02233-2) explicitly assumes edge-to-edge arrangements; it does not by itself exclude the one-T-junction case here. The present partial result awaits independent mathematical review and a full priority assessment. No original-solution count change. The p=13 triangular and quadrilateral cases and general prime problem remain open.
