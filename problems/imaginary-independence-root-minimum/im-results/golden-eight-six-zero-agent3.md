# Six-private zero-category lower bound

Agent 3, 2026-12-01. Candidate partial theorem: under the earlier independent eight-cover structure, finite kernel, and private-template closure, if exactly six cover vertices have private neighbors, the isolate-free graph has at least **27 vertices**. In particular every independent eight-cover witness with at most 26 vertices has at most five private vertices. This is a restricted bound, not a proof of the unrestricted optimum.

The [balanced theorem](golden-eight-six-balanced-agent3.md) shows that the equal counts k of the plus and minus local categories satisfy k<=1; k=1 already requires N>=21. For k=0, use the base of six singleton atoms, one for each forced vertex, and groups (2,6) of free and forced vertices. Base hit count is s_2, residual degree caps (23,22), residual cross-edge cap 107. No residual atom is contained entirely in the free pair (b_0 sieve). The residual union of all cover vertices equals that after deleting one free vertex. For fixed N let n=N-6 and impose exact Taylor equations b_0=b_1=0 as before.

Every forced vertex is outside both categories. The local four-count law from the balanced proof now applies to a uniformly chosen one of all six forced vertices, using selected complement types (2,5),(1,5),(0,5). Its allowed support and marginals are identical: for p=0, either a>0 or b>0 but not both, or all a,b,t zero. The first-moment links to residual atom counts use the factor six rather than four. Apply all transposed factorial-moment positivity and upper-orthant inequalities on the n residual vertices. The same integer dual defect correction covers the normalized local law.

Five fixed-order positive exact certificates:

| N | Lower margin (decimal) |
|---:|---:|
| 14 | 1772767.695824591 |
| 15 | 1136114.9812629472 |
| 16 | 618084.6922110108 |
| 17 | 253105.90722685537 |
| 18 | 53864.63766918015 |

These exclude every N=14–18 with k=0; earlier lower bound excludes N<14. The k=1 range starts at N=21; k>=2 and nonzero b_1 already excluded all orders. Therefore six-private requires N>=19, hence total order>=27. The N=19 and N=20 zero-category relaxations remain feasible even with conditional deletion laws. No stronger lower or upper bound claimed. Exploratory one-edge N=36 transposed/deletion test timed out; no one-edge improvement.

Replay [five exact certificates](../sims/golden-eight-six-zero-agent3.py) using the preceding shared modules. A positive exact rational margin, not a solver status, is the exclusion. Independent review, priority, and unrestricted interval 22–27 remain pending.
