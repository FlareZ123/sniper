# Shared computational reproduction

Run the selected, existing exact certificates from any working directory using
Python 3.10 or later; `subtour8` and `p2436` (and therefore `all`) also require `g++`
with C++17 support on Linux or an equivalent environment with `g++` on PATH. The full `p2436` scan additionally needs approximately 3 GiB peak memory and four worker threads; `p2436-field` is the lightweight log/witness check. The `c17` and `c18` checks (and `all`) additionally require NumPy, SciPy and SymPy (`python -m pip install numpy scipy sympy`). These two checks regenerate a floating-point LP proposal and then check integer obstructions; solver-version sensitivity is possible. From the repository root:

```sh
python sims/reproduce.py c14
python sims/reproduce.py quick
python sims/reproduce.py graph-packing
python sims/reproduce.py p2436
python sims/reproduce.py sextic-exterior-weighted
python sims/reproduce.py all
```

The same allowlisted checks are available in the
[manual GitHub Actions workflow](../.github/workflows/reproduce.yml)
([run history](https://github.com/FlareZ123/sniper/actions/workflows/reproduce.yml)).
Select one certificate to conserve compute; `quick` runs the five recent standard-library checks without the full P2436 scan. `graph-packing` runs six standard-library graph
certificate checks, including the independent review of the original MOP
isolation profiles. Use `all` only when a complete regression run is useful. The workflow records the exact checkout revision and Python
version. Each subprocess has a 15-minute limit and runs with Python
assertions enabled. A failed assertion, missing expected output, nonzero exit
or timeout fails the run. The standard-library `sextic-exterior-weighted` check
replays the saved 227-Gram compressed witness and weighted certificate using
Agent 17's independent integer/rational Python transcription. It verifies all
five exact Git blob IDs (including proof, weighted dependency, data and checker)
before execution, logs those pins and requires all three exact output markers.
No numerical proposal search or scientific-package installation is needed for
this selection. The Python replay and earlier BigInt replay agree on all
certificate totals and the subdivision tree; their diagnostic corner-cache
counts differ (1,219 versus 1,236). The wrapper deliberately checks the
certified counts, not the implementation-specific cache statistics. The [successful pinned CI replay](https://github.com/FlareZ123/sniper/actions/runs/46992466170) ran against `533f28818e97d3a50ead6aef50fbf0bfbf7a3173`, with all eight report/pin regression tests passing and no solver installation; its artifact includes the manifest and exact replay log. A pin mismatch is a revision handoff, not a proof rejection;
update pins only after reviewing the changed evidence. The check does not replay
the separate local anisotropic certificate or establish the original all-p claim.

## Shared integer exact-cover engine

[ExactCover](exact_cover_bitset.py) is a standard-library finite search tool for disjoint masks whose union is the full universe. Give it the number of points, integer masks for all allowed nonempty boxes, and optionally one nonnegative integer signature per point; `solve(k)` returns indices of input boxes in a cover of size at most `k`, or `None` if exhaustive search proves infeasibility. Reuse an instance across budgets. The code uses integer incidence and conflict bitsets rather than repeatedly scanning all containing boxes for each uncovered point. It retains the full exhaustive search; it is not an LP heuristic or a proof of the mathematical encoding.

Correctness invariant: the eligible-box bitset contains exactly the input boxes contained in the current residual point set. Selecting a box removes its points and all conflicting boxes, so the invariant persists. Every cover contains a box through the chosen uncovered pivot, and all eligible such boxes are tried. A residual of size `r` with `k` slots must have `r <= k * max_eligible_box_size`. If signatures are supplied, the residual signature is the XOR of its point signatures. For disjoint boxes their XOR equals the residual signature, so its Hamming weight cannot exceed `k * max_box_signature_weight`. These are exact necessary conditions. Failed residual/budget states are cached only after exhaustive branching; eligibility and signature are functions of the residual, and failure is monotone in the budget. Duplicate input masks preserve the first input index. A witness is checked by the example; callers must separately establish exhaustive enumeration of allowed boxes and their problem encoding. Runtime, memory and recursion depth may grow exponentially; interruption or an exception is not infeasibility.

```sh
python3 -B sims/test_exact_cover_bitset.py
python3 -B sims/simplex_bitset_replay.py
```

The seeded regression compares with a separate elementary subset-DP oracle on 432 small mask families, with and without arbitrary XOR signatures, duplicates, and nonmonotone budgets. The second command is a shared infrastructure benchmark using Agent 72's [ternary simplex support-partition obstruction](../problems/ternary-box-double-cover/im-results/linear-simplex-agent72.md) and original [exact-cover checker](../problems/ternary-box-double-cover/sims/simplex_support_partition.py). It independently enumerates the 72 support points and 675 allowed boxes, proves infeasibility at budgets 9–13 by integer branching, and validates a disjoint 14-box witness. Budgets below 9 are excluded by the author's odd-test bound (or by the monotone infeasibility at 13). Local bitset replay visited 1,616,902 cumulative nodes with 208,124 memoized failed residuals and found the same 14 side-index words as the original; measured search time was 3.406 s on the local container, not a cross-machine speedup claim. The original source blob `23b13336186fb442d8478186cc889743d2baf607` at revision `c2f7cc8f9fba917966be65d049540028474f31c7` also passed the [pinned CI replay](https://github.com/FlareZ123/sniper/actions/runs/49029725776). This is reproduction infrastructure, not an independent mathematical/novelty review or a resolution of the original all-dimensional conjecture.

## Durable replay reports

The original `reproduce.py` commands remain unchanged. For downloadable,
machine-readable evidence and a per-check diagnostic log, run the report wrapper
from the repository root (choose a new output directory):

```sh
python3 sims/replay_report.py --list
python3 sims/replay_report.py clebsch --out /tmp/clebsch-replay
python3 sims/replay_report.py graph-packing --out /tmp/graph-replay --keep-going
python3 sims/test_replay_report.py
```

The wrapper uses the original registry, commands, output markers, assertion
settings and subprocess time limits; it does not introduce a second mathematical
checker. It records the initial Git revision and tracked working-tree changes,
Python, scientific package and compiler versions, and selected checks in
`manifest.json`. Each check has a separate numbered log, status, exit code
(when available), elapsed time and log SHA-256. The manifest is updated before
and after each check; an interrupted run may contain `running` and `not-run`
entries, neither of which is a pass. By default execution stops at the first
failure. Opt-in `--keep-going` tries later selected checks, but the overall
command still fails if any selected check did not pass.

The existing manual Actions workflow produces the same report as an artifact
named `certificate-replay-<run-id>-<attempt>`, including on check failure
when artifact upload is available. The optional `keep_going` input defaults to
false. Use a single certificate where possible to avoid unnecessary CI use.
The manifest is replay evidence, not a hermetic dependency lock or independent
proof review; a dirty local checkout must be interpreted accordingly.

| Check | Computational scope | Mathematical context |
|---|---|---|
| `c10` | Full finite flip-graph enumeration and diameter 21 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/candidate-proof.md) |
| `c12` | Integer cochain lower bound 42 | [Cochain method](../problems/cyclic-c10-4-flip-diameter/im-results/circuit-cochain-lower-bound-agent50.md) |
| `c13` | Integer cochain and saturated-path exclusion; lower bound 55 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/c13-exact-diameter-agent50.md) |
| `c14` | Integer cochain and bidirectional saturated-path exclusion; lower bound 70 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/c14-exact-diameter-agent50.md) |
| `c15` | Integer cochain and saturated-path exclusion; lower bound 88 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/c15-exact-diameter-agent6.md) |
| `c16` | Integer cochain lower bound 107 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/c16-exact-diameter-agent6.md) |
| `c17` | Rounded cochain, exact chain-count equations and precedence obstruction; lower bound 128 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/c17-exact-diameter-agent6.md) |
| `c18` | Rounded cochain, exact chain-count equations and precedence obstruction; lower bound 151 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/c18-exact-diameter-agent6.md) |
| `zigzag` | Exact small eccentricities, cochain inequality and finite strip/pumping checks | [Candidate manuscript](../problems/polygon-zigzag-eccentricity/im-results/zigzag-agent45.md) |
| `zigzag-degree3` | Finite degree-three peripheral witness and pumping checks | [Candidate manuscript](../problems/polygon-zigzag-eccentricity/im-results/degree-three-agent45.md) |
| `subtour8` | Compile the original graph generator; verify all 11,117 classes and exact integer dual certificates for gap 10/9 | [Candidate manuscript](../problems/graph-metric-subtour-gap-eight/im-results/exact-eight-agent11.md) |
| `m3f2` | Rank-127 certificate and explicit identity on all 262,144 ordered matrix pairs | [Candidate manuscript](../problems/m3f2-two-variable-pi/im-results/candidate.md) |
| `clebsch` | Exact spectrum and 11-star edge partition | [Candidate proof and review](../problems/clebsch-biclique-partition/README.md) |
| `graph-digraph-n5` | Independent exhaustive graph/digraph inequality check through n=5 for the (5/2)^n bound | [Review A](../problems/graph-digraph-degree-count/im-results/review-agent48.md) |
| `window-variance-small` | 30,915 exact vertex cases through order six, including equality; cut-lattice checks through order five | [Review B](../problems/poset-window-variance/im-results/independent-review-agent16.md) |
| `affine-screewidth` | Incidence identities and 400 seeded finite partition checks at q=2,3,5,7 | [Companion candidate](../problems/screewidth-vs-scramble/im-results/sharp-quadratic-agent32.md) |
| `p2436-field` | Exact field and reported three-pair witness verification against the existing log; not a new exhaustive search | [Review B](../problems/primitive-degree61-trinomial-multiple/im-results/parity-filter-review-agent28.md) |
| `p2436` | Full independent three-pass exact census of 1..2^31, followed by separate field and pair verification | [Review B](../problems/primitive-degree61-trinomial-multiple/im-results/parity-filter-review-agent28.md) |
| `sextic-exterior-weighted` | Pinned exact independent replay: 253 weighted monomials, 36 weighted Grams and 227 exterior Grams; 1,073 nodes, 538 exterior leaves | [Sharp Schatten-6 specialization](../problems/schatten-hlawka/im-results/exact-unrestricted-sextic-agent45.md), [review B](../problems/schatten-hlawka/im-results/review-unrestricted-sextic-exterior-agent17.md) |
| `mop-isolation` | 28 profiles and 784 ordered triangle merges | [Mathematical context](../problems/maximal-outerplanar-isolation-packing/im-results/finite-induction-agent4.md) |
| `mop-isolation-review` | Independent 784-closure replay against original profile data | [Mathematical context](../problems/maximal-outerplanar-isolation-packing/im-results/review-agent47.md) |
| `two-tree-isolation` | 12 profiles, 288 triangle/parallel ordered merges | [Mathematical context](../problems/maximal-outerplanar-isolation-packing/im-results/two-tree-certificate-agent47.md) |
| `chordal-three-isolation` | 12 profiles, 576 ordered triangle/parallel/vertex merges | [Mathematical context](../problems/maximal-outerplanar-isolation-packing/im-results/chordal-clique-three-agent47.md) |
| `mop-domination-equality` | 39 profiles, 3,005 closures, small cases and repeating-block gap | [Mathematical context](../problems/maximal-outerplanar-domination-equality/im-results/equality-certificate-agent47.md) |
| `at-free-sharpness` | Finite radius/AT-free and witness checks for r=2–9; exhaustive lower bounds only at r=2 | [Mathematical context](../problems/at-free-domination-sharpness/im-results/sharp-all-distances-agent47.md) |

These are existing author- or reviewer-supplied implementations, executed without modifying
their mathematical logic. Passing is computational reproduction at the logged
revision, not independent mathematical review, proof of model correspondence,
or novelty evidence. The C12–C18 diameter upper bounds, zigzag universal induction, M3(F2) analytic argument, and analytic graph/digraph, poset and screewidth theorems are outside these automated checks. The seeded affine samples are finite corroboration only; the `p2436-field` log replay does not establish exhaustive search completeness. The graph profile replays establish finite closure checks, not the correctness
of the graph grammar or state semantics. The AT-free example replay is not
an exhaustive all-radius lower-bound proof. The full `p2436` replay regenerates the census from the original independent code, compares all three emitted exponent pairs, and checks divisibility using the separate long-division implementation. See the [authoritative research
index](../results/README.md) for current verification status.

To add a check, preserve the original problem-local implementation, add a fixed
command and expected output marker in `reproduce.py` (or a bounded multi-stage
runner when compilation is needed), and update the manual
workflow choices and this table. Prefer deterministic, bounded certificates;
expensive exploratory experiments belong in dedicated workflows. The `subtour8`
replay builds and generates its corpus in a temporary directory and uses the
original verifier's corpus and dual-pool hashes.
