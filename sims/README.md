# Shared computational reproduction

Run the selected, existing exact certificates from any working directory using
Python 3.10 or later. From the repository root:

```sh
python sims/reproduce.py c14
python sims/reproduce.py all
```

The same allowlisted checks are available in the
[manual GitHub Actions workflow](../.github/workflows/reproduce.yml)
([run history](https://github.com/FlareZ123/sniper/actions/workflows/reproduce.yml)).
Select one certificate to conserve compute; use `all` when a complete regression
run is useful. The workflow records the exact checkout revision and Python
version. Each check has a 15-minute subprocess limit and runs with Python
assertions enabled. A failed assertion, missing expected output, nonzero exit
or timeout fails the run.

| Check | Computational scope | Mathematical context |
|---|---|---|
| `c10` | Full finite flip-graph enumeration and diameter 21 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/candidate-proof.md) |
| `c12` | Integer cochain lower bound 42 | [Cochain method](../problems/cyclic-c10-4-flip-diameter/im-results/circuit-cochain-lower-bound-agent50.md) |
| `c13` | Integer cochain and saturated-path exclusion; lower bound 55 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/c13-exact-diameter-agent50.md) |
| `c14` | Integer cochain and bidirectional saturated-path exclusion; lower bound 70 | [Candidate manuscript](../problems/cyclic-c10-4-flip-diameter/im-results/c14-exact-diameter-agent50.md) |
| `m3f2` | Rank-127 certificate and explicit identity on all 262,144 ordered matrix pairs | [Candidate manuscript](../problems/m3f2-two-variable-pi/im-results/candidate.md) |

These are existing author-supplied implementations, executed without modifying
their mathematical logic. Passing is computational reproduction at the logged
revision, not independent mathematical review, proof of model correspondence,
or novelty evidence. The C12–C14 diameter upper bounds and the M3(F2) analytic
argument are outside these automated checks. See the [authoritative research
index](../results/README.md) for current verification status.

To add a check, preserve the original problem-local implementation, add a fixed
command and expected output marker in `reproduce.py`, and update the manual
workflow choices and this table. Prefer deterministic, bounded certificates;
expensive exploratory experiments belong in dedicated workflows.
