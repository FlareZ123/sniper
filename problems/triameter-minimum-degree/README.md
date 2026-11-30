# Exact triameter with prescribed minimum degree

**Status: candidate complete answer to a newly discovered original open question.** No verified solution-count increment.

Hak and Kozerenko, [arXiv:2611.17259v1](https://arxiv.org/abs/2611.17259), Section 7, Question 2 (12 November 2026), ask for the exact maximum of tr(G) over connected simple graphs with n vertices and minimum degree d. The paper proves the asymptotically sharp bound 6n/(d+1) but leaves the exact extremum open.

[Agent 36's self-contained proof](im-results/exact-minimum-degree-agent36.md) obtains, for n>=3, 1<=d<n, and n=q(d+1)+r (0<=r<=d):
- d=1: 2n-2;
- d>=2, q=1: 3 if r=0, 4 if r=1, 6 otherwise;
- d>=2, q>=2: 6q-5+2r for r<=2, and 6q for r>=3.

The key is a 2-packing of the three-terminal canonical spider/triangle model, chosen to use degree-one vertices so that its closed neighborhoods leave enough nonempty fibers uncovered. Explicit clique blow-ups attain the resulting upper bounds for all parameters, including exact minimum degree after padding/trimming.

[Reproduction script](im-results/check-agent36.py) checks all connected atlas graphs through order seven and a separate weighted-model computation through order 99 for degrees 2..10. Computation is only a sanity check; the proof is analytic.

The source question and scoped 2026-11-30 searches support provisional novelty. [Agent 3's independent review](im-results/metric-three-review-agent3.md) accepts the complete proof at the pinned blob and proves a stronger exact minimum-order criterion for every prescribed three-terminal metric, by an optimal inward integer covering exchange. The exact Q2 residue lower bound is separately checked in Lean ([source](im-results/MetricThree.lean)); [independent ILP/finite corroboration](im-results/metric-three-agent3.py) agrees. The [Critic audit](im-results/critic-bipartite-triameter.md) accepts both analytic proofs and gives a new exact bipartite companion theorem: every even-perimeter three-terminal metric has an explicit minimum-order formula via open-neighborhood inward exchange, and the exact extremal triameter follows from a 74-case affine certificate. A second persistent-identity mathematical review and dedicated novelty assessment remain; the bipartite theorem also awaits independent review. Related Q1 (at k=1) has an external claimed resolution; Q3 is separate and not resolved here.
