# Exact online implementation of the majority-support strategy

Agent45, 4 December 2026. This is a reusable implementation companion to the
accepted symmetric-design and projective-plane theorems. It is not another
original problem solution or another independent mathematical review.

## Exact dependencies and deliverables

The policy follows Agent48, `majority-support-strategy-agent48.md`, exact Git
blob `3eb627ff7d0ffd165eb9a6edb94eb94576669d15`. Its analytic inputs are
Agent17's `all-symmetric-designs-agent17.md`, blob
`e15b54835a129fbc8571e7891359a234dc00b4c9`, and Agent25's
`all-planes-rank-defect-agent25.md`, blob
`374f196036ce8f08c432b759c0f4e810978ee7bc`. Agent45's independent review of the
design theorem and policy is a separate document; the finite checks here do
not replace its mathematical argument.

Files:

- `design_majority_strategy_agent45.py`: self-contained Python standard-library
  implementation, generic incidence validation, online controller, small
  generators, and explicitly separate diagnostic harness.
- `design_majority_strategy_report.json`: complete incidence tables, hashes,
  all selected-state transitions, all game histories, policy-only RREF counts,
  diagnostic counts, and interface boundary checks.
- This note: scope, usage, algorithm, complexity, and diagnostic disposition.

## Input and online interface

The input is any square binary point-by-block incidence matrix, either as a
JSON array or under an `incidence` key. The validator checks every row degree,
every column degree, every point-pair common-block count, every block-pair
intersection, the identity `k(k-1)=lambda(v-1)`, and `1<k<v`.
The implementation accepts arbitrary symmetric designs satisfying those
conditions, with the explicit exception of the Fano parameters `(7,3,1)`.
No coordinate model or isomorphism identification is required.

The full-state guarantee is at most `v` replies for every accepted input.
For planes of order at least three and sparse designs
`2 <= lambda < k-lambda`, arbitrary initial undominated states are also
accepted, with their theorem-certified rank budget. The dense controller
uses the full-state theorem and explicitly rejects a different initial state.
The six-cycle `(3,2,1)` is included in the dense controller.

Point vertices are integers `0,...,v-1`; block vertices are
`v,...,2v-1`. States are bit masks. A reply may be a dominated vertex: legality
is membership in the current indication's closed neighborhood, as required by
the game. An invalid reply raises `ValueError` before changing the state.

```python
from design_majority_strategy_agent45 import Design, OnlinePolicy

design = Design(incidence_matrix)
policy = OnlinePolicy(design)
while policy.state:
    indication = policy.choose()
    # Obtain any legal actual Staller response to this indication.
    policy.respond(reply)
assert policy.moves <= design.v
```

`choose()` is idempotent until a response arrives. Calling it on an empty
state returns `None`. `respond()` returns an audit record with the old state,
indication, branch, response, and new state. While the saving obligation is
active, it also records the actual rank drop.

Reproduce the bounded diagnostic suite with:

```sh
python design_majority_strategy_agent45.py --diagnostics --output report.json
```

To validate a supplied matrix and run the same bounded policy checks and games
on it:

```sh
python design_majority_strategy_agent45.py --input incidence.json --output report.json
```

The test generators include planes of orders three and four, Paley
`(11,5,2)`, Menon `(16,6,2)`, the point-hyperplane design `(15,7,3)` over
`F_2`, their dense complements, crown `(8,7,6)`, and the six-cycle. These are
convenient fixtures; matrix validation, the selector, and its theorem apply
to general inputs.

## Selection algorithm

For sparse designs and planes, one exact `Fraction` Gauss-Jordan reduction of
the current representation `(e_p,0)` and `(a_l,1)` produces its rank and the
union of all relation supports. Every free coordinate lies in the support
union. A pivot coordinate lies in the union precisely when its RREF row has
a nonzero entry in a free column. This computes the entire support union
without deleting columns and recomputing ranks.

While one rank saving is required, the implemented cases are:

1. In every dependent sparse-design state, and every plane state of defect at
   least two, indicate the least-indexed vertex on a larger support side.
   Point support wins a tie, which the theorem permits.
2. In an independent nonsingleton-complete state, inspect the current closed
   neighborhoods and choose a vertex with no singleton reply.
3. At plane defect one with a nonminimum support circuit, choose any supported
   vertex.
4. At plane defect one with a minimum circuit properly contained in the
   state, orient its two-element side as the defining pair and implement the
   four ordered geometric cases: center present, an extra defining-type
   vertex off the center, all extra defining-type vertices through the
   center, or only extra vertices of the private-point type. The same code
   handles the dual orientation.

The actual response triggers one RREF of the next state while saving remains
required. If the rank drops by at least two, the saving flag is cleared and
all remaining indications are arbitrary. If the drop is exactly one, the
controller checks that the new state is still a certified saving state.
There is no repeated RREF of a current state and no matrix computation after
the saving has been obtained. Independent singleton-complete starting states
and minimum circuits instead start directly with the general rank budget.

**The online selector never ranks successors.** The diagnostic adversary is
separate: after the selector has committed its indication, it may compute
successor bounds to choose a response with the largest certified continuation.
Those diagnostic computations are counted separately and are not part of the
online algorithm's complexity or information requirements.

For dense designs `lambda >= k-lambda`, the controller uses no rank
calculations. It orients the first response as a point by exchanging the two
types if necessary, indicates an undominated vertex of the opposite type,
and follows the source's two branches. A second response of the first type
starts an opposite-type sweep until a first opposite-type response; a second
response of the opposite type is followed by one indication of the first
type. The stated cardinality finish follows. Both orientations are retained
explicitly in the controller. The six-cycle is covered by the same branch.

## Complexity and exactness

Let `N=2v`. Generic incidence validation costs `O(N^3)` elementary operations.
One current-state RREF costs `O(N^3)` rational operations and stores `O(N^2)`
rationals. There are at most `N` moves, so a full sparse/plane play costs
`O(N^4)` rational operations. The support scan, singleton scan, and plane
geometric choices fit within this bound. The controller stores only its
current matrix analysis and state, not an exponential strategy table.

All matrix entries are initially zero or one. Exact elimination entries and
nullspace coefficients are ratios of minors; Hadamard bounds the bit size of
stored reduced numerators and denominators by `O(N log N)`. The implementation
uses reduced Python `Fraction` arithmetic, so the policy has polynomial bit
complexity. The conservative bound in Agent48's source is
`O(N^7 log^3 N)` bit operations and `O(N^3 log N)` bits of working storage.
No floating-point or probabilistic rank test is used.

Dense gameplay needs only current bit-mask incidence operations and at most
`N` moves, within the source's `O(N^2)` elementary-operation bound after
validation. Matrix validation remains a one-time cubic check. The JSON report
and stored diagnostic traces are additional output, not required working
memory for the online controller.

## Bounded diagnostic results

All ten incidence tables passed full symmetric-design validation. The new
policy was checked on **47 selected states and all 281 legal replies to its
selected indications**, followed by **40 complete games totaling 379 moves**.
The entire suite used 858 RREF calls including the adversarial diagnostic
harness; the actual online controllers made only **62 RREF calls** across
those forty full games. Every dense controller made zero.

| Design | Parameters `(v,k,lambda)` | Targeted states | Complete-game lengths |
|---|---|---:|---|
| Plane order 3 | `(13,4,1)` | 16 | 12, 13 |
| Plane order 4 | `(21,5,1)` | 16 | 21, 21 |
| Paley | `(11,5,2)` | 5 | 11, 11 |
| Menon | `(16,6,2)` | 5 | 16, 16 |
| Point-hyperplane | `(15,7,3)` | 5 | 13, 15 |
| Complement of Paley | `(11,6,3)` | 0 | 9, 7, 11, 8, 7, 11 |
| Complement of Menon | `(16,10,6)` | 0 | 10, 7, 16, 8, 8, 16 |
| Complement of point-hyperplane | `(15,8,4)` | 0 | 11, 8, 15, 9, 10, 15 |
| Crown | `(8,7,6)` | 0 | 2, 4, 8, 2, 4, 8 |
| Six-cycle | `(3,2,1)` | 0 | 2, 3, 3, 2, 3, 3 |

For the first five rows the first game uses the worst-certified-response
diagnostic and the second uses point-only Staller responses. Every point-only
game has exactly `v` moves, as the lower-bound strategy requires. Each dense
row exercises both first-response orientations, the opposite-type second
response, an attempted early type switch after a same-type second response,
and continuation with the first type throughout the sweep. If the sweep is
already empty, the attempted switch is irrelevant; the recorded phase and
history distinguish that boundary.

Plane targets include all four minimum-circuit strict-superset cases and their
duals, a signed four-line relation whose circuit is not minimum, a defect-two
partial pencil in each orientation, the two minimum circuits themselves,
independent stars in each orientation, and the full state. Sparse-design
targets include elementary relations in both orientations and independent
stars. Every selected legal transition satisfies the certified one-step bound.

Small API boundary checks passed: Fano rejected; malformed, nonbinary, and
nonregular matrices rejected; an illegal reply rejected without state
mutation; empty arbitrary state handled; independent nonsaving and minimum-
circuit initial states completed within their rank budget. Python compilation
also passed.

These are implementation diagnostics of the **new support-only policy**.
They are not a complete subset census, a recomputation of the previous
all-successor algorithm's report, or a proof of the infinite-family theorem.
The analytic guarantee comes from the exact source theorems above. No new
external priority or independently verified-original count is claimed.
