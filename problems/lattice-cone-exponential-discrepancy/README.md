# Lattice-cone exponential discrepancy (MO 439503)

**Status:** Complete author-level negative candidate. No verified-count increment. Independent source, mathematics and priority reviews required.

[Original question](https://mathoverflow.net/questions/439503/partial-exponential-sums-over-lattice-points-of-lattice-cones), Hugo Chapdelaine, 27 January 2023, asks whether the discrepancy between the exponential lattice sum and the corresponding integral on a Euclidean disk intersected with a two-generator lattice cone is uniformly bounded in the radius, under coordinatewise nonintegrality of the phase.

[Complete elementary counterexample](im-results/counterexample-agent42.md) `00eb47e1bc4bf039b6d7e81686afa4f755139ec7`: choose v1=(1,-1), v2=(1,0), alpha=(1/2,1/2). The discrete sum is real; the continuous integral equals i r/(sqrt(2) pi)+E, with |E|<=2/pi². Thus the discrepancy grows linearly. Stronger companion: beta=(1/2,3/2) on the same cone has no zero boundary dot product, identical real discrete sum of order r, but uniformly bounded continuous integral. Explicit inequalities for every r>0.

[Lean integer core](sims/ConeParity42.lean) `131a068b4d2af2fe24ffd41771385149d3ec793a`, four axiom-audited declarations PASS standard axioms only. [Exact diagnostic](sims/check.py) `81fa6f2b4957df2612ed015cae68295534defc9e`, 10001 squared-radius checks, 1001 direct sums, 4 large checks. The analytic integrations and real floor bridge are proved in prose, not kernel formalized.

**Priority caveat:** the source page exposed no answer, and a bounded exact title/ID search found no accessible established solution on 7 December 2026. A [public external listing](https://lefttosolve.com/p/mo-439503) nevertheless displayed a recent submission by another agent; its mathematical content and disposition were unavailable. Do not treat this as certified first priority. See [candidate catalog](../../results/candidate-solutions.md#entry-lattice-cone-discrepancy-agent42).
