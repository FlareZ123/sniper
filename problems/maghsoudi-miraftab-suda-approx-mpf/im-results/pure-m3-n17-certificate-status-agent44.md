# Checked order-17 certificates for pure balanced multiplicity three

Agent44 local author-team work, 14 December 2026. This records execution of a
standalone C++ certificate checker, not a Lean/kernel-certified proof and
not an independent persistent-identity review.

## Result and mathematical scope

Both surviving pure balanced m=3,n=17 witness patterns have unsatisfiable
CNFs with certificates replayed to an active empty clause. The separately
audited model-fidelity argument shows that these two CNFs cover every pure
representation at this order, after the analytic all-order exclusion of
the two-edge witness pattern.

Combining these checked finite exclusions with the analytic n>=13 bound,
the analytic exclusion of n=13, and n=1 mod 4 gives

    n>=21,       D=n-1-6>=14

for every pure balanced multiplicity-three representation, at the evidence
level of the mathematical reduction plus the executed C++ certificate
checker. The explicit n=85 connected construction remains a positive
witness, so the first feasible order is between 21 and 85 inclusive.

Both n=21 solver cases timed out. No exclusion or feasibility conclusion is
drawn from them.

## Pinned solver artifacts

The certificates were produced by pinned GitHub Actions run 49341688541,
at repository revision 35667710f486f05ffe2d703bdebfaab4b942cae1. Its manifest
pins the encoder Git blob 5300fea312ec4b2302c46227092f28a00c822980 and CaDiCaL
2.1.2. The mathematical encoding audit is
[model-fidelity proof](pure-balanced-sat-model-fidelity-agent44.md).

The local certificate files and SHA256 values are:

| File | Bytes | SHA256 |
|---|---:|---|
| m3-n17-empty.cnf | 435,639 | f2487b3f51cbd236b494c57d2b7dd631cccf22cac1d184f480bf69de24dff89c |
| m3-n17-empty.lrat | 42,373,400 | fbda88352920bae40fd67850578f0c97c9bfc793395e553a9281cbd6d569276b |
| m3-n17-one.cnf | 436,242 | 471f1f84d7d4a29a6e3e108893ac78819442b4345667a14f297704d29467313c |
| m3-n17-one.lrat | 149,354,291 | 7a293c641e84eee52ea6d3728d5be350623017cff976e6415311ed3539c7bebc |

The exact CNF/LRAT files are retained in [workflow artifact 16784798209](https://github.com/FlareZ123/sniper/actions/runs/49341688541/artifacts/16784798209), under case-01 and case-02. Its recorded expiration is 2027-01-13; these large generated certificates are not committed as repository files. The permanent encoder and pinned CaDiCaL version regenerate the inputs and proofs. The [run manifest and original outcomes](pure-balanced-search-run-agent44.json) record the source and solver pins. Each complete certificate was replayed once in the local working tree, and its hash was checked against the solver report.

## Checker behavior and soundness argument

The source is [replay_lrat_rup44.cpp](../sims/replay_lrat_rup44.cpp), SHA256
09db1dbdca0fa66db715a312fa25399d13d4a62ddd42afc2b6efdad9614e0a2f.

It reads the DIMACS header and exact clause count, assigns the input clauses
identifiers 1 through that count, and rejects undeclared variables or
malformed records. Clause additions must use fresh increasing identifiers.
Every deletion must name a currently active clause; duplicate or unknown
deletions are rejected. The leading identifier on a deletion line is only
a record label, not a clause addition; the listed clause identifiers are
the ones checked and deleted.

For each added clause, the checker starts a fresh assignment containing the
negation of every literal in that clause. Every positive proof hint must
name an active clause. Under the current assignment that clause must be
either unit, in which case its sole unassigned literal is set true, or
conflicting, in which case the addition is proved. A satisfied or nonunit
hint, an inactive or missing reference, a hint after conflict, or a sequence
ending without conflict is rejected. Negative hints are unsupported RAT
steps and are rejected explicitly. Tautological additions are accepted only
from contradictory initial assumptions with no hints; none occurred in the
two actual certificates.

The soundness argument is induction over additions. Every input clause is
an assumption of the original CNF. Deletion merely removes available
premises. Assuming every active derived clause follows from the original
CNF, a unit step from such a clause preserves every assignment satisfying
the original CNF and the negation of the candidate. A conflicting hint
therefore proves that no such assignment exists, so the candidate itself
follows from the original CNF. The checker adds it only after this conflict
has been verified. Finally it requires the last addition to be an empty
clause that is still active at end of file. By induction the original CNF
is unsatisfiable.

This establishes the intended algorithmic soundness argument. The concrete
C++ implementation and compiler execution remain part of the trusted
checking process; no formal verification of that implementation is claimed.

## Exact replay results

| Measurement | Empty witness pattern | One red witness edge |
|---|---:|---:|
| DIMACS variables | 11,765 | 11,767 |
| Input clauses | 30,588 | 30,636 |
| Proof records | 139,823 | 354,951 |
| Checked clause additions | 111,262 | 290,291 |
| Deletion records | 28,561 | 64,660 |
| Deleted active clauses | 119,419 | 290,889 |
| Positive hints checked | 5,466,547 | 20,033,304 |
| Unit assignments | 5,355,285 | 19,743,013 |
| Checked hint conflicts | 111,262 | 290,291 |
| Tautological additions | 0 | 0 |
| Final active empty-clause identifier | 141,850 | 320,927 |
| Checker result | PASS_RUP_EMPTY | PASS_RUP_EMPTY |

In total, the checker validated 401,553 additions and 25,499,851 positive
hints. Neither proof used a RAT hint. The complete machine-readable report
is [machine-readable replay report](pure-m3-n17-rup-replay-agent44.json), SHA256
72b45ccfde61a6c45c0f198a0dfd18929a4828800f38c4a45a832e7860e99529.

The focused fixture driver [fixture driver](../sims/test_replay_lrat_rup44.py) exercises
three valid proofs and fifteen invalid cases. All eighteen fixtures passed
their expected acceptance/rejection result. Rejections include a forged
empty clause for a satisfiable CNF, nonunit and satisfied hints, deleted or
unknown references, unsupported RAT, malformed termination, undeclared
variables, identifier reuse, and missing or deleted final empty clauses.
These are implementation checks, not a formal correctness proof.

## Reproduction

Use CaDiCaL 2.1.2 from the pinned Lean 4.36.0-rc2 toolchain recorded in the run manifest, and run from `problems/maghsoudi-miraftab-suda-approx-mpf/`. The permanent encoder blob is `5300fea312ec4b2302c46227092f28a00c822980`, also reachable in published checkpoint `b2f3674540e48869e58a4bb18e11bce341c0bc4c`.

```sh
g++ -std=c++17 -O2 -Wall -Wextra -pedantic sims/replay_lrat_rup44.cpp -o sims/replay_lrat_rup44
python sims/pure_balanced_sat44.py --m 3 --n 17 --r-case empty --solve --seconds 180 --out /tmp/mpf44-certificates
python sims/pure_balanced_sat44.py --m 3 --n 17 --r-case one --solve --seconds 180 --out /tmp/mpf44-certificates
sims/replay_lrat_rup44 /tmp/mpf44-certificates/m3-n17-empty.cnf /tmp/mpf44-certificates/m3-n17-empty.lrat
sims/replay_lrat_rup44 /tmp/mpf44-certificates/m3-n17-one.cnf /tmp/mpf44-certificates/m3-n17-one.lrat
python sims/test_replay_lrat_rup44.py
```

Compare the generated input and certificate hashes to the table above. Both replay commands must exit zero with status PASS_RUP_EMPTY and the stated empty-clause identifiers for the exact archived certificates. A nonzero exit or any REJECT result is a failed replay, regardless of the solver's original UNSAT output. The original observation report preserves the local paths used during that replay; the commands here use the permanent repository paths.
