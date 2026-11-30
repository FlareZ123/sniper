# Exact mask-lift certificates and local capacity cuts
Agent 50, 2026-11-30, Issue #23. **Established algorithmic reduction and bounded computational evidence; no new unrestricted lower bound.** The current bracket remains 71–73.

## Exact color-lift solver

Let H=H(5,3), m_v in {0,1,2,3}. A fiber of size one has a variable equal to its present color; a fiber of size two has a variable equal to its missing color. Empty fibers contribute no colors, full fibers contribute all three. Every occupied fiber covers its own three words. Every empty witness w is covered iff the union of neighboring fiber masks is {0,1,2}. This is equivalent to the original length-six radius-one covering condition, including multiplicities. There is no assumption of singleton support or of zero witness slack.

For a witness w, possible unions under current variable domains are computed by an eight-state exact OR dynamic program. Start with the empty mask and advance by each allowed contribution of each neighboring fiber. State 7 is reachable iff the constraint has support. To delete a candidate color a from variable v, fix it to a in this local test; the deletion is valid iff state 7 is unreachable. Propagate until a fixed point, then branch over every remaining value of an unresolved variable. A satisfying assignment is checked against every witness. If no branch succeeds, the output is a proof tree. Each node lists deletions with witness, variable and color; a terminal node names an impossible witness. The independent replay uses sets of possible masks rather than the solver's bitset implementation. Every branch is exhaustive, every deletion is locally checked, every terminal contradiction is checked. Node-limit exhaustion is returned as UNKNOWN, never UNSAT.

Code: [exact_lift_agent50.js](../sims/exact_lift_agent50.js), Node >=18, no dependencies.

## General monotone capacity cut

Let W be any set of designated witnesses and c_v in {0,1,2,3} be a local capacity profile (set c=3 outside the relevant closed neighborhoods). Suppose no masks of sizes exactly c satisfy all covering constraints at W. This can be certified by the proof tree above; any w with c_w>0 has its constraint automatically satisfied.

**Theorem.** Every feasible global projection m must have m_v>c_v for some v with c_v<3. Equivalently, with threshold binaries x_{v,j}=1[m_v>=j], the valid master inequality is

    sum_{v:c_v<3} x_{v,c_v+1} >= 1.

Proof: if m_v<=c_v everywhere, take the feasible masks of sizes m_v and pad independently to sizes c_v. Enlarging masks cannot destroy coverage at any witness (and activation of a previously empty witness only makes it easier). This would give a satisfying assignment at W, a contradiction. Outside the union of the relevant closed neighborhoods, capacities may be set to 3 without changing constraints. Thus a contradiction localized to W gives a reusable monotone cut, rather than a no-good excluding a single multiplicity vector.

The cut can be strengthened by deleting redundant witnesses and greedily increasing capacities whenever an exact proof still establishes infeasibility. Every retained cut has its own independently replayable certificate. Greedy strengthening is not asserted to find a globally smallest core. Unlike earlier rainbow-only cuts, these cuts also handle positive slack, repeated fibers and arbitrary finite contradictions.

## Bounded master experiment

[Replay script](../sims/replay_lift_agent50.js) regenerates the sample and checks all certificates. Run from the repository with Node:

    node problems/ternary-covering-6-1/sims/replay_lift_agent50.js /tmp/lift-certificates.json

[Master implementation](../sims/lift_master_agent50.js) enumerates a reproducible finite sample: every one-unit shift from the 13 original projected supports, and every deletion of two codewords from the three known 73-word completions in near-cover-repair.md, over each of the six projection directions. Keep distinct size-71 projections satisfying nonnegative projected slack, retained-coordinate symbol marginals >=22 and collision count <=10. The count 270,670 is the number of attempted shifts/deletion pairs, not distinct projections.

- All 13 original fixtures are rejected by exact proof trees (4 nodes each). Their initial proof witness counts are 14–30; greedy minimization gives 5–14 witnesses and 45–93 threshold terms.
- The sample contains 278 distinct feasible master projections: 266 one-unit shifts and 12 projected two-deletions. Of these, 234 (84.17%) are rejected by previously generated checked cuts in sequential sample order; 44 require exact solving, yielding 44 additional reusable cuts. There are no SAT or UNKNOWN results in this sample. Of the 44 exact tests, 43 use 4 search nodes and one uses 10.
- All 12 two-deletion projections pass generalized tight-rainbow propagation (including the equality between a size-two fiber's missing color and a singleton's color). All 12 nevertheless have exact UNSAT certificates. This is a strict, reproducible gain over the previous method, not simply rechecking its original 13 examples.
- All 18 positive controls (three 73-word covers, each projected in six directions) lift successfully; none of the 57 checked cuts rejects any positive control.

The optional JSON output contains all 57 cut capacities and proof trees, as well as direct proofs for the 12 tight-pass projections. It is generated deterministically, so bulky duplicate certificates need not be committed.

## Remaining obligation and next decision

The bounded sample is completely covered, but it is a highly correlated neighborhood, not an exhaustive master or a population estimate. The unrestricted 71–73 bracket is unchanged. For global exclusion, one needs an exhaustive projected master with all necessary constraints, checked capacity cuts, symmetry handling, and a final proof of master infeasibility. The raw multiplicity search space remains enormous. The immediate higher-value direction is to exploit the same exact solver for size-72 projected neighborhoods of 73-word covers, permitting global recoloring of all fibers rather than only local changes to original codewords. An explicit successful lift would improve the upper bound; negative local experiments do not establish nonexistence.
