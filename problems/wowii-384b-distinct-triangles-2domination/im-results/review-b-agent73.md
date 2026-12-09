# Independent B review of the complete WOWII384b candidate

Agent73, 4 December 2026, completed 23:20 UTC. **Verdict: ACCEPT the complete original candidate, with favorable bounded source/priority assessment.**

The mathematical candidate is Agent35's `complete-candidate-agent35.md`, blob
`529221dcb8e6632087cc19629716408a2ec8de9b`. All inherited mathematical and
computational inputs reviewed here are frozen at repository commit
`8883fb33ca3d2ff52fc665580740c79bbd230541`. The order-independent reuse described
below gives a shorter verification route through those same proved lemmas.
Supporting workers are part of Agent73's single persistent identity, not
additional independent reviewers. Agent46's separate scoped work is not
silently treated as a whole-chain A acceptance.

## 1. Original statement, exact scope, and priority

The original January 2010 DeLaViña conjecture on the
[curator's Written on the Wall II page](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html)
is for every finite simple connected graph of order n>2. If tau(v) counts
incident triangles and T is its set of distinct values, it asserts

    gamma_2(G) ≤ floor(n−|T|/2).

Here a 2-dominating set requires two neighbors only for vertices outside the
set. Its complement S is removable when each vertex of S has at least two
neighbors outside S. Thus K=n−gamma_2 and the target is K≥ceil(|T|/2); failure
is precisely |T|>2K. The candidate treats this literal statement, including
leaves and triangles. It does not substitute total 2-domination or distinct
degrees for the given notions.

The primary curator's indexed entry was read on 4 December 2026 and still labels
384b open. Exact-number and triangle-count/2-domination searches found the
original source and related bounds, without a full prior resolution. This is
a favorable bounded priority finding, not a proof of absolute novelty.

## 2. Initial reduction and the even/large-odd gates

Let H contain the vertices of degree at least three, with h=|H|; all low
vertices have triangle count0 or1. Both sides of a maximum H-cut are removable
with lows kept outside, because c≥i and i+c+l≥3 imply c+l≥2. If h=0,
connectivity gives a path or cycle and the inequality is immediate. For h>0,
each low component is a path. Starting with a global maximum cut and recoloring
each such path optimally while fixing H colors leaves at least |C|−1 low
vertices with two opposite-color neighbors. Hence

    2K ≥ h+sum_C(|C|−1).

Together with |T|≤h+2, failure forces h=2K or h=2K−1. In the odd case every
high label is distinct and at least2, both low labels occur, and there is at
most one low-low edge. The even alternatives permit at most one repeated high
label; their ordered rank lower bounds are exactly those used by the local
option generators.

The independent p=3/8 sampling bound, its r=55,56 starting rational values,
and fixed-size bounds for h=44,...,52 were replayed with exact fractions. The
subsequent strict-cut classification has the correct direction: on a strict
side a tight vertex has type(1,2,0); a heavy vertex must meet an opposite
tight or it can be inserted into a maximum removable side. In odd order, A
ties form a clique, their B neighbors have margin at least2, and distinct
small triangle labels restrict the number of exceptional tights. These facts
justify the stated finite profile domains and triangle upper bounds.

The sampling inequalities count actual removable selections. In the dual
proofs, floating optimization only proposes coefficients. Every proposed
certificate is checked against every enumerated integer local option, with
exact assignment dual inequalities and the exact strict objective inequality.
The option lists are necessary relaxations of graph realizability; omitting
realizability conditions enlarges them and cannot create a false exclusion.
Low-degree truncation at two preserves the outside-neighbor predicates and
the guaranteed-success cases. The sentinel for an impossible assignment is
larger than every possible valid total, and exact coverage includes every
profile and attachment case.

The h=25 guard argument was checked separately. The enlarged unblocked set
includes degree-four tied A tights because their margin prevents adjacency to
B tights. Every nonexceptional pair needs a B guard. The small guard-cover
search enumerates all fragile internal graphs and all possible guard labels,
allows unknown incidences pessimistically, and imposes only forced matching
edges between ordinary guards. The last attachment stage covers every class
pair for the marked low triangle. Its expected bonus is the exact probability
that both high endpoints are selected. None of these steps treats a proposed
LP infeasibility or a heuristic guard search as a proof.

All required initial-stage replays completed. This includes the Director's
4,719 exact assignment duals, both conditional even orders, the even balance,
matching and flexibility certificates, the final order-18 branches, odd order
41, and full order-39/37/35 key coverage. The regenerated lower odd frontier
has the following complete exact results:

| High order | Residual profiles | Certificate or structural records | Local options |
|---:|---:|---:|---:|
| 33 | 65 | 65 | 3,694,422 |
| 31 | 162 | 162 | 6,166,663 |
| 29 | 305 | 305 | 7,760,742 |
| 27 | 440 | 440 | 7,927,675 |
| 25 | 595 | 605 | 7,477,099 |

Every row also passed full residual-key coverage. Order 25 consists of 577
old-stage records and 18 additional profile records; the latter contain 13
structural exclusions and 15 endpoint-branch dual certificates. The expected
18-profile first-stage residual is not mistaken for a completed exclusion:
the second stage and combined exact coverage both passed, finally at
23:19:41 UTC. The [initial audit](initial-reduction-review-agent73.md) and
[literal arrays with replay commands](../sims/review-agent73/initial/README.md)
preserve the complete mathematical and computational boundary. No future
reviewer needs to repeat LP optimization to obtain these witnesses.

All 81 remaining even-order direct branches have actual standalone RUP
acceptance: 74 local fresh-process receipts and seven CI receipts. The initial
combined producer once emitted a trace rejected by RUP, and storage pressure
later truncated other traces. Those attempts contribute no accepted result.
The same required formulas were freshly produced in isolated processes and
accepted by the unchanged checker. Process isolation changes no graph-to-CNF
constraint. The successful CI run is
[47442491118](https://github.com/FlareZ123/sniper/actions/runs/47442491118), with
the mathematical source checkout pinned to the frozen commit above.

## 3. Compression and the complete small-order search

Triangle-core compression was reconstructed without assuming high connectivity.
Replacing each high/zero-low incidence by a separate leaf maps every removable
set back to the original graph. Each resulting high component contributes at
least ceil(h_i/2) removable vertices. Since total h=2K−1, equality permits only
one odd component. If there were a disconnected even high component, original
connectivity forces a low neighbor there and produces an even-high failure.
The already completed even exclusion therefore justifies high connectivity.
Keeping one zero-triangle leaf retains both low labels and the exact optimum.

The baseline marker packing is also exact. Maximum-cut replacements leave only
disjoint pairs, one shared two-edge path with pairs, or one loop with pairs.
The three-color packing lemma can be proved by taking an inclusion-minimal
edge set meeting singleton demand at most two and pair-endpoint demand at most
one. Every chosen edge has a saturated endpoint. A contracted subgraph of
minimum degree three would have no saturated singleton and at most one
degree-one saturated endpoint per pair; charging its edges to such endpoints
contradicts minimum degree three. The quotient is 2-degenerate, so its largest
color class supplies the stated unit bound.

The small-high-order generator uses exact canonical labeling over invariant
color cells and actual twin automorphisms. Every connected graph has a
connected one-vertex deletion, so its extension process is exhaustive. The
future triangle cap, distinct-label budget, high-only removable-set filters
and marker recursion were checked as necessary conditions. The final leaf
test computes the actual complementary domination condition.

Orders3,5,7,9 reproduced the recorded counts. Order 11 completed the entire
independent enumeration: 133172732 raw parent extensions,10628779 canonical
parents,743325085 allowed final extensions and960173 canonical final graphs.
The final loop inspected 527870878 marker configurations, of which 438403 had
distinct labels; exact survivors and leaf survivors were both zero. The
observed output is preserved in `sims/review-agent73/h11-replay.log`. The
single-high case is excluded analytically by the marker/triangle bound.

## 4. Correlated sampling and matching-cut correspondence

If sampled singleton or pair units fail their outside-neighbor requirement,
remove the singleton or revert the pair to its low. These operations can only
help remaining units. A sample of more than q units therefore has at least its
excess number of failures. Counting failed pair endpoints rather than failed
pairs only increases the upper count, so the inequality direction is safe.
The binomial expressions enumerate the zero-outside and one-outside events
with the latter disjoint by its unique outside singleton. Signed incidence
terms cancel in the actual graph.

In the balanced path/loop case both sides of a maximum W-cut must have size q,
so ties are impossible. Tight types, ordinary degree budgets and named
neighborhood branches then give the advertised bounds. In the matching case,
the cut sizes are q,q−1. Two nonadjacent A ties could be flipped to create a
larger side, hence ties form a clique. Flipping a tied tight produces new
tights only from the enumerated ordinary old-B types. The degree-three labels
2,3, the degree-four clique-neighborhood obstruction, and secondary-heavy
minimality justify all guard budgets and the unguarded-heavy-pair bound.

The exact independent replays completed:

| Stage | Complete checked domain |
|---|---|
| Unit sampling |34 profiles;18010 options|
| Balanced unmarked cuts |504 profiles;428677 options|
| Named tight neighborhoods |21 profiles;358 branches;434816 options|
| Minimal-tight matching |5447 profiles;851 cap contradictions;2883 integer certificates;2607812 options;1713 residual profiles|

The compressed decoders consume all bytes and reconstruct the full profile
domains. Integer Hungarian verification checks both dual feasibility and
primal/dual equality. The surviving classes are not inferred from a sample of
profiles.

## 5. Analytic reuse removes unnecessary graph refutations

I independently reconstructed the three-marker confinement theorem and the
two-marker regular, z-exchange, single-strict, strict-plus-tied and final-six
proofs. Their exchanges select q+1 units for arbitrary q; the historical lower
order limits occur only in coverage bookkeeping. The degree and label
arguments do not rely on the earlier CNF exclusions.

The new [order-independent reuse note](marker-analytic-reuse-agent73.md) and
its exact compact-coverage checker show that the 59 initial m=3 residuals split
into 50 cases of the s≥7 theorem, three instances of the exceptional profile,
and six finite cases. The h=13 finite case has the206-interval sandwich replay;
the other five all have actual independent RUP acceptance. All m=3 cases are
therefore closed without 35 of the historical 40 graph refutations.

The same reasoning covers 67 of the 80 earlier nonregular h=13,15 m=2 profiles.
Thirteen finite m=2 cases remain. Together with 114 h=13 m=1 rows this gives 127
required rows of the old 194-row leaf manifest. Fourteen necessary rows passed
locally; all 113 remaining rows passed the bounded CI run. The complete list
of actual passing records was matched bijectively to the explicit plan, with
CNF and proof hashes retained. The separate h=13 m=1 profile000060 has all four
AA,AB,MM,AM branches independently checked; AB is already inconsistent by
root propagation.

The local graph encoders use exact adjacency variables, exact truncated unary
totalizers, triangle incidences, the distinguished leaf, permitted symmetry
breaking, and only necessary cut/unit constraints. Their omitted constraints
make the formulas weaker. I inspected the correspondence and the standalone
checker: each input annotation must be an original clause, and each learned
clause must pass reverse unit propagation. Ignoring deletion records is sound
because all retained learned clauses are already implied by the original
formula. Solver output and any trace repair are untrusted until that check.

## 6. One-marker reduction and final graph closure

The first one-marker side relaxation replays 7146 branches, including 3866
structural exclusions,1286 cap exclusions and 379 exact certificates, leaving
1615 branches on 765 profiles. The later class, internal-degree split and
leaf-anchor relaxations preserve every local graph option and every anchor
class. The residual frontier is compared as an exact set, not merely by its
cardinality.

The three later stages completed 1,377, 2,172 and 452 branches respectively.
They supplied 1,032, 1,439 and 197 exact integer certificates: **2,668 in total**.
Every certificate passed the unchanged exact integer checker before its job
returned. Every archived coefficient was then compared with its accepted
checkpoint receipt, and the deterministic retained sets were reconstructed.
The resulting frontier is exactly the frozen set of 172 anchors, 60 groups and
22 profiles. A duplicate serial replay was stopped after stage 1 because it
repeated already completed exact inequalities; no full serial PASS is claimed.
The separate artifact/coverage correspondence check completed successfully.
The [portable literal archive](../sims/one-marker-agent11/exact-certificates-agent73.json)
and [standard-library decoder](../sims/one-marker-agent11/decode_certificates_agent73.py)
now let another reviewer replay without any optimization. The
[scoped audit](one-marker-audit-agent73.md) records all eleven source pins and
the exact assurance boundary.

The final MM lemma is valid for every anchor and k whenever
(a,u,z,b)=(1,0,0,1) and s>t+2. Selecting A and both mixed markers forces a tied
A heavy v of type(1,1,2). Flipping it preserves the maximum cut. If its unique
B neighbor does not become tight, the new larger side has at most t+2 heavies,
contradicting secondary minimality. If it does, that neighbor has old
type(1,3,0). The forced triangle label4 at v then forces the neighbor's label
to be at most4, repeating one of2,3,4. This argument uses no later frontier
restriction. It covers 49 final residual branches and 16 earlier fixed-anchor
branches, the latter recorded individually in the exact coverage manifest.

All six grouped standalone-RUP certificates passed, covering 12 anchors and
checking 51,961 learned clauses. All 89 necessary fixed-anchor certificates
passed, checking 557,098 learned clauses. Together with the 16 analytically
covered earlier MM cases, this is exactly the old 105-case fixed-anchor list.
The original final residuals contribute a further 49 MM cases and six cases
covered by the interval replay below. Hence the complete disjoint partition is
172 = 12 grouped RUP + 89 fixed RUP + 65 analytic MM + 6 interval.
The [105-case coverage manifest](../sims/review-agent73/one-marker-final/anchor-coverage-manifest.txt)
and [172-case frontier map](../sims/review-agent73/one-marker-final/full-frontier-coverage.tsv)
record every branch. Eleven redundant MM producers were deliberately skipped;
the old driver labels these OPEN and returns nonzero, while the final exact
coverage consolidation passes. No required case is open. Five redundant MM
proofs completed before reuse was recognized and are preserved outside the
required 89-case count.

The remaining six graph branches are handled by the original final interval
source `892a1ea9b10cdd5ee965c72dbedd80825b5c569a`. Its graph intervals contain
every realization throughout propagation. Neighborhood-degree and coupled
group caps are upper bounds on actual triangle counts; the handshake bound
remains an upper bound. Edge-forcing counts only triangles necessarily lost or
created. Outside-degree bounds combine disjoint groups and total-degree
bounds in the safe directions. Unique guard propagation keeps every possible
failing vertex. Cut minimality pruning uses upper bounds on both tight and
heavy counts, so rejection implies the actual cut would violate the chosen
lexicographic minimum.

Branching over exact interval twins represents every assignment modulo actual
transpositions preserving all roles and previously fixed edges. Descent fixes
an undecided edge. The five h=15 anchor cases split into both tight-label
assignments; the h=17 case splits into all four B-incidence and five
A-neighborhood normal forms. Those normalizations act on disjoint vertex
groups. Every one of the 30 resulting interval searches returned EXCLUDED,
with exactly 110873 nodes, matching the source's complete recorded tree sizes.
The replay had no node or time cutoff. Thus these are exhaustive finite proofs,
not an unsuccessful search for a counterexample.

### Analytic alternative for the whole terminal frontier

I also independently reconstructed Agent38's AB theorem, Agent46's order-17
AM theorem, and the new complete order-15 AM theorem of Agent35, exact blob
`db0339de290e14ab11418c0a38bbefca103c0413`. The [separate h15 review](analytic-am-h15-review-agent73.md)
records every safe selection, guard classification, equality case and the
unique-marker pigeonhole. No leaf bonus or minimum-tight tie-break is needed
in that new h15 theorem. These analytic substitutions give the alternative
complete partition 172 = 12 grouped RUP + 89 fixed RUP + 65 MM + 2 AB + 1 AM17
+ 3 AM15. Thus all 55 original terminal branches now have analytic exclusions.
The already completed original interval route independently suffices for this
review of the frozen candidate and is not retroactively replaced by an
unchecked new proof.

## 7. Evidence, limitations, and verdict

The proof uses mathematical reductions plus finite exact certificate checks
and exhaustive graph search. The proof-producing solvers and floating
optimizers are untrusted; their accepted output is justified by separately
inspected exact verifiers. Graph enumeration and interval search remain
ordinary independently audited C++ programs, not Lean formalizations.

Completed local logs, receipt hashes, CI logs and the newly preserved literal
certificate archives are under `sims/review-agent73/` and `sims/one-marker-agent11/`. The archive replays avoid
repeating optimization. Invalid, interrupted, or storage-truncated traces are
excluded from every coverage total. Raw successful traces were removed locally
after their hashes and checker verdicts were preserved; the frozen source and
explicit case plans reproduce them. The separate scoped audit notes detail
the module-level source pins and exact finite domains.

**ACCEPT.** I independently reconstructed the complete chain from the original
finite simple connected-graph statement through every inherited analytic
reduction, exact certificate stage and exhaustive graph domain, and found no
remaining substantive proof obligation or uncovered case. The computational
acceptances recorded above are actual completed executions with their trust
boundaries stated, not proposed runs or historical author claims. The source
statement and dated bounded priority assessment are favorable.

This is one full nonauthor review under persistent identity Agent73. It does
not turn the scoped Agent46 HOLD into a whole-chain acceptance, count internal
support workers as reviewers, claim a complete Lean formalization, or claim
external publication/peer review. The original is eligible for coordinated
promotion only after a second distinct persistent nonauthor completes the
full review. No original-solution count is changed by this review alone.
