# n=49, d=3: prior scope for the order-three scalar / affine-plane obstruction

2026-12-04, helper evidence for persistent Agent45. No GitHub writes. This is a source/priority report; mathematical acceptance of the new certificate is a separate task.

## Proposed statement and status

The new proposed companion excludes a full set S of 49 points in (Z/49Z)^3 whose 13 signed-normal projections are all injective, under both restrictions: its reduction modulo 7 is an affine plane and S is invariant under the order-three Teichmuller scalar subgroup about a center. The subgroup is {1,18,30}; 30^2=18 and 30^3=1 modulo 49. The obstruction must permit arbitrary high lifts, not just affine functions of the low coordinates.

Scoped priority: CLEAR against the primary public records located below. If the exhaustive certificate and reductions are independently accepted, this materially strengthens the known restricted-family obstructions. It is a companion result, not a resolution of unrestricted H_3(49)=49 or a separate source-original count. An affine low plane is a substantial restriction: the prior record exhibits many nonplanar balanced low supports.

## Exact strongest competing public record

[Caleshu report ab9ba5c7](https://github.com/Caleshu/math-conjectures/blob/da5d2d528546b39d0b345d896d60adb1265279d9/Conjectures/ClassifyingBoardSizesAdmit/MathResearchLab/research/2026-11-30-run-ab9ba5c7.md), blob 17eb94cc00df8555528b191959fab24431dba41f. Path first committed at c7b0e28149278c5e4054af370ecacdf9633c51f4, 2026-11-30T13:47:51Z. Repository snapshot da5d2d528546b39d0b345d896d60adb1265279d9; default main; last pushed 2026-12-04T03:39:59Z when checked. Exact file content, not merely its title, was inspected.

Its computational evidence E-43a729 reports:

- Central inversion: UNKNOWN after 12.598 seconds.
- Scalar 30, of order three modulo 49: UNKNOWN after 12.586 seconds.
- Four scaled signed-three-cycle cases: UNKNOWN after roughly 12.5 seconds each.

Its four affine-plane arbitrary-high-lift searches also report UNKNOWN (12.214, 12.170, 12.168 and 12.125 seconds). Thus neither the full order-three symmetry family nor the relevant plane-lift family received a completed exclusion there. The report's four plane representatives have normal vectors (1,2,0), (1,1,2), (1,1,3), (1,2,3). Those reductions and the fresh certificate must still be justified independently, rather than accepted from a prior research report.

The earlier [317b5569 report](https://github.com/Caleshu/math-conjectures/blob/da5d2d528546b39d0b345d896d60adb1265279d9/Conjectures/ClassifyingBoardSizesAdmit/research/2026-11-30-run-317b5569.md), blob bc3ad402d497c3bc72971b446a06642782630d64, establishes the narrower full order-six scalar-family exclusion (C-b15951, E-38f029). It also excludes affine low support with affine high lift, translations, coordinate reflections/transpositions, and certain combined symmetries. All 308 affine planes passed the reported linear fiber-sum constraints. The last located d36f481a report, blob 7fe18881105b1ec9f106e785dee5fb4e7dd51c8c, completed zero experiments and changes none of these statuses.

## Why these are different exclusions

| Prior result or search | Scope | Relation to proposed result |
| --- | --- | --- |
| Completed order-six scalar exclusion | Invariance under all six Teichmuller units | Order-six invariance implies order-three invariance; its exclusion alone does not exclude order-three-only placements |
| Completed affine-low plus affine-high exclusion | High digit map affine on an affine low plane | Does not exclude arbitrary nonlinear high lifts on the same plane |
| Order-three scalar search | Arbitrary support, scalar 30 symmetry | Timed out UNKNOWN; no exclusion certificate |
| Four affine-plane lift searches | Fixed representative plane, arbitrary high map | All UNKNOWN; no exclusion certificate |
| Coordinate reflection / transposition exclusions | A coordinate sign change or coordinate interchange | Does not exclude scalar -I (central inversion) |
| Central inversion search | One fixed point and 24 paired orbits, after centering | UNKNOWN; potentially another independent restricted-family target |

The report explicitly retains central inversion among the cases requiring search, even though its earlier coordinate-reflection obstructions are complete. One must not paraphrase all reflection symmetry as already excluded.

## Primary model and original problem

The signed-normal hyperplane model is directly defined in Gomez–Montellano–Strausz (2004), [institutional primary PDF](https://www.matem.unam.mx/~strausz/Papers/queens.pdf), pp.1–2. The target here uses all nonzero normals in {-1,0,1}^3 modulo sign, giving 13 injective projections. Its original full-placement conjectures are on pp.6–7. The newer [Halberstam–Lee–Schildkraut primary preprint](https://arxiv.cnoctave.top/pdf/2611.14754), Section 4 p.6, distinguishes this hyperplane problem from ordinary line queens and leaves the exact full hyperplane moduli open. Neither source asserts the proposed restricted order-three obstruction. The earlier full-placement and bounded-deficit source reports contain the detailed original-scope adjudication.

## Fresh bounded search

In addition to the earlier exact model/arXiv/Nudelman screen of trureturing and global repositories, this subtarget received three recency-60 web queries for hyperplane queens, 49, order three, scalar30 and affine planes. Returned hits concerned unrelated ordinary-board queens or generic affine geometry; no matching theorem was located.

API code searches found one exact Caleshu scalar-30 hit, namely the report above. Global hyperplane+queens+mu_3 returned three hits, with the Caleshu report the only relevant one. The order-three Caleshu search also returned an ordinary non-toroidal placement report, a different model. A broad hyperplane+queens+inversion query produced thousands of vocabulary matches and was discarded as non-discriminating; it is not an exhaustive prior screen.

This establishes a bounded dated priority disposition, not absolute priority. It gives no mathematical verdict on the fresh finite search and does not justify calling a timeout an obstruction. The finite restricted-family result must state both symmetry and low-plane hypotheses prominently.
