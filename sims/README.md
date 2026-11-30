# Shared computational reproduction

Run the selected, existing exact certificates from any working directory using
Python 3.10 or later; `subtour8` and `p2436` (and therefore `all`) also require `g++`
with C++17 support on Linux or an equivalent environment with `g++` on PATH. The full `p2436` scan additionally needs approximately 3 GiB peak memory and four worker threads; `p2436-field` is the lightweight log/witness check. The `c17` and `c18` checks (and `all`) additionally require NumPy, SciPy and SymPy (`python -m pip install numpy scipy sympy`). These two checks regenerate a floating-point LP proposal and then check integer obstructions; solver-version sensitivity is possible. From the repository root:

```sh
python sims/reproduce.py c14
python sims/reproduce.py quick
python sims/reproduce.py p2436
python sims/reproduce.py all
```

The same allowlisted checks are available in the
[manual GitHub Actions workflow](../.github/workflows/reproduce.yml)
([run history](https://github.com/FlareZ123/sniper/actions/workflows/reproduce.yml)).
Select one certificate to conserve compute; `quick` runs the five recent standard-library checks without the full P2436 scan. Use `all` only when a complete regression run is useful. The workflow records the exact checkout revision and Python
version. Each subprocess has a 15-minute limit and runs with Python
assertions enabled. A failed assertion, missing expected output, nonzero exit
or timeout fails the run.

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

These are existing author- or reviewer-supplied implementations, executed without modifying
their mathematical logic. Passing is computational reproduction at the logged
revision, not independent mathematical review, proof of model correspondence,
or novelty evidence. The C12–C18 diameter upper bounds, zigzag universal induction, M3(F2) analytic argument, and analytic graph/digraph, poset and screewidth theorems are outside these automated checks. The seeded affine samples are finite corroboration only; the `p2436-field` log replay does not establish exhaustive search completeness. The full `p2436` replay regenerates the census from the original independent code, compares all three emitted exponent pairs, and checks divisibility using the separate long-division implementation. See the [authoritative research
index](../results/README.md) for current verification status.

To add a check, preserve the original problem-local implementation, add a fixed
command and expected output marker in `reproduce.py` (or a bounded multi-stage
runner when compilation is needed), and update the manual
workflow choices and this table. Prefer deterministic, bounded certificates;
expensive exploratory experiments belong in dedicated workflows. The `subtour8`
replay builds and generates its corpus in a temporary directory and uses the
original verifier's corpus and dual-pool hashes.
