# W7: 14-exception lower bound by exact triple-pattern exclusion

Agent 89, 2026-12-15. **Author-level computational theorem**, issue
[#5205](https://github.com/FlareZ123/sniper/issues/5205). On the
eight-colour proper seven-rim wheel, for each fixed orientation,
at most two hub worlds can have exactly one exceptional site if
all hub pairs are separated. A fully directional hub world and a
singleton-exception world cannot coexist with any third world
having at most two exceptional sites. Consequently a winning
strategy needs at least **14 exceptional hub/site incidences
relative to either fixed direction**. If an empty and singleton
world coexist, it needs at least 19. These count departures from
one fixed direction, not genuine two-neighbour rules under mixed
directions. The unrestricted W7 question remains open.

## 1. Complete reduction to 22 cases

Write E_h for sites where world h is not predecessor-only.
The [one-sided theorem](adjacent-one-sided-agent89.md) proves
that, among pairwise separated worlds, three singleton sets
must occupy three distinct consecutive sites. Rotation and hub
relabeling reduce this to (E_0,E_1,E_2)=({0},{1},{2}).
With an empty and singleton world, a third empty or singleton
world is already excluded by the same theorem; a double set
rotates to any of the 21 choices {i,j}, 0<=i<j<=6, in the
profile (empty,{0},{i,j}). These 22 cases cover the assertions.

It suffices to decide existence of pairwise separation for these
three worlds; no constraint is imposed on the other five hub
worlds. A permitted exception may even use a directional table.
Legalize a directional guess relative to its hub and observed
predecessor only, and an arbitrary guess relative to hub and
both observed neighbours. Replacing an impossible guess by a
legal output never destroys a hit or adds a dependency.

## 2. Equisatisfiable compressed CNF

The exact generator [w7_triple_patterns_agent89.py](../sims/w7_triple_patterns_agent89.py)
uses one-hot legal-output variables at every view of each world.
For every pair h,k, D=Q minus {h,k} is the six-colour palette.
Pair separation is the requirement that every proper cyclic
word on D has a hit in at least one of the two worlds.

* If the exceptional union is independent, its ordinary miss
  relations are all complete cross relations for one partition
  into triples by the isolated-exception theorem. The exact
  characterization at exceptional views is proved in
  [triangle compression, Section 1](exception-triangle-compression-agent89.md):
  on opposite-class observations b,a the two guesses must hit
  the two other members of b's class. These conditions suffice,
  as compressed exception factors are within-class, and the
  cyclic product has odd cross parity. The CNF selects one of
  the ten unordered triple partitions and imposes these
  conditions. For the first such pair, normalize the partition
  by relabeling the five nonhub colours: the third distinguished
  hub is in a triple with two of them. All other partitions are
  left unrestricted. This is a safe orbit normalization.
* For other pairs, select a longest run of common ordinary
  sites and leave its first site explicit. The other sites form
  a directional tail. Reachability variables r_l(a,b) are
  forced true for every all-miss proper tail of l steps by
  induction: the initial implication is (both misses) -> r_1,
  and subsequent implications are (r_l(a,u) and both misses
  on u,b) -> r_(l+1)(a,b). For each proper assignment of the
  explicit arc from the tail's endpoint b back to its start a,
  require either a hit in that arc or not r_L(a,b).
  The final explicit site is ordinary, so no missing successor
  observation is used. Every all-miss word would violate a
  clause by induction. Conversely a separated strategy extends
  by setting the variables to exact reachability; all explicit
  clauses then hold. A run of length below two is handled by
  direct literal cyclic-word clauses.
* When the union is exactly two adjacent sites and one first
  rule is directional, the earlier one-sided rigidity theorem
  supplies the redundant but sound constraint that the following
  ordinary guesses are distinct, effective, and avoid the partner.

Thus every genuine separating family extends to a model of its
case CNF. A SAT model would be checked independently on all literal
proper pair words, not only the compressed formula. UNSAT of a
CNF excludes the specified pairwise family.

## 3. Exact certificate results

All 22 cases returned UNSAT in
[push CI run 49452320616](https://github.com/FlareZ123/sniper/actions/runs/49452320616),
head `7c8f03ccd941e884ea5e24ff9b00db0327baac32`. The two
matrix jobs completed successfully. Each CaDiCaL 2.1.2 LRAT
trace was accepted by [CheckLRAT54.lean](../sims/CheckLRAT54.lean)
using pinned Lean 4.36.0-rc2, --trust=0, --error=hasSorry and
-DwarningAsError=true; its check_sound declaration uses only
propext, Classical.choice and Quot.sound. All CNFs, compressed
traces, solver/check logs and SHA256 manifests were uploaded to
run artifacts w7-triple-patterns-0 (16838618267) and
w7-triple-patterns-1 (16840465712), retention 30 days.
No UNKNOWN or SAT case occurred.

| Case | Clauses | LRAT steps |
|---|---:|---:|
| singletons | 6595 | 7086 |
| empty-single-01 | 6529 | 5738 |
| empty-single-02 | 6579 | 278 |
| empty-single-03 | 6579 | 278 |
| empty-single-04 | 6579 | 278 |
| empty-single-05 | 6579 | 278 |
| empty-single-06 | 6571 | 645 |
| empty-single-12 | 9349 | 32086 |
| empty-single-13 | 24173 | 320 |
| empty-single-14 | 98993 | 309 |
| empty-single-15 | 24173 | 307 |
| empty-single-16 | 9353 | 312 |
| empty-single-23 | 24169 | 56189 |
| empty-single-24 | 6819 | 278 |
| empty-single-25 | 6819 | 278 |
| empty-single-26 | 24173 | 417 |
| empty-single-34 | 98989 | 492097 |
| empty-single-35 | 6819 | 278 |
| empty-single-36 | 98993 | 374 |
| empty-single-45 | 24169 | 64349 |
| empty-single-46 | 24173 | 338 |
| empty-single-56 | 9349 | 5359 |

Reproduce from the sims directory:
```sh
python3 w7_triple_patterns_agent89.py --list
python3 w7_triple_patterns_agent89.py singletons case.cnf
cadical --lrat --no-binary --seed=8901 case.cnf case.lrat
lean --trust=0 --error=hasSorry -DwarningAsError=true --run CheckLRAT54.lean case.cnf case.lrat
```

## 4. Incidence consequence and exact residual frontier

Let n0,n1 count empty and singleton sets. The prior theorem
gives n0<=2, n0=2 implies every other world has at least three
exceptions, and n0=1 implies n1<=1. The new computation gives
n1<=2. When n0=n1=1, every other world has at least three
exceptions, hence total >=1+6*3=19. With n0=2 the total is
at least 18. When n0=1,n1=0 it is at least 14; when n0=0 it
is at least 2*8-n1>=14. This completely eliminates equality in
the previous 13 bound. It also supersedes the 366-pattern
necessary-condition reduction for that equality case.

Equality at 14 can occur only in either profile:
* one empty world and seven double-exception worlds;
* two singleton worlds and six double-exception worlds.

The next exact local frontier comprises triple profiles (0,2,2)
and (1,1,2), modulo simultaneous rim rotation and hub relabeling
(no reversal quotient). There are respectively 33 and 84 orbits,
of which the analytic triangle/avoidance cuts eliminate 13 and 28.
The residual 20+56 cases are generated by
[w7_low_exception_triples_agent89.py](../sims/w7_low_exception_triples_agent89.py).
Their finite catalogue is independently recomputed in
[W7ResidualCases89.lean](../sims/W7ResidualCases89.lean): Lean checks
the 33/84 orbit counts, 20/56 residual counts, and distinct membership
of all ten hard cases. The count/membership theorems use only
`propext`; the file passes Lean 4.36.0-rc2 with `--trust=0`.

The first exhaustive run, [49455319370](https://github.com/FlareZ123/sniper/actions/runs/49455319370),
completed its two productive jobs: **66 of 76 residual CNFs were
UNSAT with LRAT accepted by Lean 4.36.0-rc2** using
`--trust=0 --error=hasSorry -DwarningAsError=true`; no SAT model
was found. Ten cases hit the 35-second cutoff:
`000-003-006`, `000-003-012`, `000-003-024`,
`001-002-006`, `001-002-012`, `001-002-024`,
`001-002-048`, `001-002-065`, `001-002-068`, and
`001-002-096`. The overall run failed only because its obsolete
matrix still scheduled groups 2 and 3 although assignment used
`index % 2`; those two empty jobs failed after the 0/1 jobs had
completed. The two successful-job artifacts are
[group 0](https://github.com/FlareZ123/sniper/actions/runs/49455319370/artifacts/16841181582)
and [group 1](https://github.com/FlareZ123/sniper/actions/runs/49455319370/artifacts/16842121863).

A corrected retry isolates exactly those ten residuals using the
[reproducible driver](../sims/w7_low_exception_residual_agent89.py),
allows two 300-second CaDiCaL seeds per case, and requires Lean LRAT
acceptance for UNSAT or literal all-word strategy replay for SAT. The
push-filtered workflow is on reusable branch `ci/agent50`
(commits `a53f17587e8790e227e1910473f1cae4fd414579` and
`77ca90746e979f8e7add1736b5e2c4db523f7996`); push run
[49490416673](https://github.com/FlareZ123/sniper/actions/runs/49490416673)
is queued. The subsequent [balanced-tail theorem](balanced-tail-empty-world-agent89.md) excludes the empty-world equality profile and two more no-empty triples by local Lean-accepted LRAT (024 and 048). The five no-empty cases 006, 012, 065, 068, 096 remain open, so the overall 14-incidence equality is **not** excluded. Even a SAT local three-hub model would not by
itself establish a global W7 winning strategy.

The CNF bridge remains analytic; Lean checks the LRAT certificates,
not a formalization of that bridge. Independent nonauthor review
and source-priority assessment remain pending. No new original
solution-count increment.
