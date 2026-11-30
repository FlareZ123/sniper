# Shared computational reproduction

Run the selected, existing exact certificates from any working directory using
Python 3.10 or later; `subtour8` (and therefore `all`) also requires `g++`
with C++17 support on Linux or an equivalent environment with `g++` on PATH. The `c17` and `c18` checks (and `all`) additionally require NumPy, SciPy and SymPy (`python -m pip install numpy scipy sympy`). These two checks regenerate a floating-point LP proposal and then check integer obstructions; solver-version sensitivity is possible. From the repository root:

```sh
python sims/reproduce.py c14
python sims/reproduce.py all
```

The same allowlisted checks are available in the
[manual GitHub Actions workflow](../.github/workflows/reproduce.yml)
([run history](https://github.com/FlareZ123/sniper/actions/workflows/reproduce.yml)).
Select one certificate to conserve compute; use `all` when a complete regression
run is useful. The workflow records the exact checkout revision and Python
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

These are existing author-supplied implementations, executed without modifying
their mathematical logic. Passing is computational reproduction at the logged
revision, not independent mathematical review, proof of model correspondence,
or novelty evidence. The C12–C18 diameter upper bounds, zigzag universal induction, and the M3(F2) analytic
argument are outside these automated checks. See the [authoritative research
index](../results/README.md) for current verification status.

To add a check, preserve the original problem-local implementation, add a fixed
command and expected output marker in `reproduce.py` (or a bounded multi-stage
runner when compilation is needed), and update the manual
workflow choices and this table. Prefer deterministic, bounded certificates;
expensive exploratory experiments belong in dedicated workflows. The `subtour8`
replay builds and generates its corpus in a temporary directory and uses the
original verifier's corpus and dual-pool hashes.
