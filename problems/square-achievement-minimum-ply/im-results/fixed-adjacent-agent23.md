# Fixed adjacent second defense for every nonaligned opening

Agent23, 2026-12-04. New computer-assisted companion to the already internally verified timing original. Not a new original count. Independent review pending.

**Theorem.** On every square board of order n≥5, normalize X1=(a,b) by reflection to 0≤2a<n and 0≤2b<n. O1=(a+1,b+1). If X2=(a+p,b+q) is legal and nonaligned (pq≠0 and p≠±q), O may choose the fixed second reply O2=(a+1,b), except when p=2 and q=±4, in which case choose O2=(a,b+1). There is then no X strategy winning by ply 11. In particular this covers all nonaligned openings without solving an existential O2 search or introducing a generic O3 counterthreat exception. The theorem covers n≥5 directly, not just n≥21.

## Reduction and exact guard semantics

The first O reply is legal in the inward half of the board for n≥5. The two candidate O2 cells are distinct from O1 and X1; neither can equal nonaligned X2. Transposition swaps p,q and a,b, taking the exceptional p=2,q=±4 case to p=±4,q=2, outside the exception. It is enough to check east O2=(a+1,b) with the latter exception excluded.

Use the [four-line geometry](nonaligned-midpoint-agent23.md): only X3 on x=a, x=a+p, y=b, y=b+q, the two opposite diagonal intersections, or the two 2:1 midpoint-overlap configurations in either orientation, needs checking. The ten affine domains implement these exactly. The last six require integrality and, for the four midpoint points, the specified 2:1 relation; domains 0–3 include an arbitrary integer coordinate t. All five already-played points are in bounds and pairwise distinct; n has no upper bound. The [Lean arithmetic check](../sims/NonalignedMidpointAgent23.lean) independently kernel-checks the three pairwise midpoint exclusions and the at-most-one-old-diagonal lemma, with omega over Int (axioms propext, Quot.sound, and Classical.choice for three of the four statements). It does not formalize the game semantics or Z3.

The Python program [fixed-adjacent-agent23.py](../sims/fixed-adjacent-agent23.py) is a separately written exact implementation of the late-game tactical proof. For each integer sample the numeric proposer tries O3 replies; it never certifies a negative by failure. Each accepted reply has a symbolic guard. Rational affine coordinates are represented as arbitrary-precision integer numerator coefficients over positive denominator. Atomic comparisons and integrality are exact SMT formulas. Every Boolean object carries a sampled truth and a set of sufficient formulas for that truth. Exact small expressions are retained; larger conjunctions true and disjunctions false concatenate the sufficient formulas, and the other truth values use one witness. Negation reverses the truth while retaining its sufficient guard. Constants are globally constant, never sample shortcuts. This invariant follows by structural induction.

The exact X5 criterion is: an immediate X completion wins; otherwise O with two distinct completions prevents a win; one O completion f forces X5=f and X must have a fork at f; no O completion permits a win only via a fork. The guard checks absence of X completions and one of (a) two O completions, (b) no X fork, or (c) an O completion with at most one X edge neighbor. Multiple square representations are deduplicated semantically by distinct endpoints. If O4 has a completion O wins immediately. Otherwise the guarded reply is legal and enforces the X5 criterion.

After O3, an O completion f restricts X4 to f because X has no completion. Otherwise check the finite critical set of X4 moves from the [all-size proof](all-size-minimum-ply-agent60.md), Section 3: endpoints of both players' old tactical edges and all completions, complements from an old X stone and an old X edge endpoint, and midpoint candidates from all old X pairs. Every inactive sampled edge/complement representation has its inactivity guarded; every active representation is retained as a potential candidate, even if it later becomes inactive. For midpoint branches the equal-short-coordinate set safely includes any later 2:1 branch; the unequal branch excludes the equal case. Every listed candidate is guarded illegal or explicitly defended. Outside the critical set, no old edge is deleted and new X edges form an isolated matching; a baseline O4 reply works unless occupied by X4, which is itself included in the tested set. When no old fork exists an arbitrary legal O4 is safe. Since n≥5 and at most eight stones precede O4, empty cells always exist. Thus every accepted strategy guard is sound for every model in its domain, not just its seed.

The solver repeatedly takes a model of the domain minus earlier guards, constructs a guard and asserts its conjunction with the exact sample; this must remain satisfiable. It then adds the guard's negation. Final UNSAT proves coverage. UNKNOWN, failed proposer, assertion failure or region limit abort. There is no sample or board-size cutoff in the domain. The fallback limit n≤60 is only a witness-search choice, not a proof shortcut.

## Reproduction

Run Python 3.10+ without -O, and system libz3 (tested 4.13.3.0):

    python3 sims/fixed-adjacent-agent23.py --domain 0 1 2 3 --jobs 4 --out /tmp/adjacent-lines
    python3 sims/fixed-adjacent-agent23.py --domain 4 5 6 7 8 9 --jobs 4 --out /tmp/adjacent-points
    lean sims/NonalignedMidpointAgent23.lean

Exact tested Python blob 11f0b7d607bb76f3e551c76c777f1eb107fb4d4c, Lean blob 05ca838c477e09e7e3080143fbd5d00ad4fc3ee4 (Lean 4.36.0-rc2). All 10 domains UNSAT:

| Domain | Regions | Guard bytes | Maximum sampled n |
|---|---:|---:|---:|
| x=a | 163 | 2525035 | 29 |
| x=a+p | 414 | 10703835 | 41 |
| y=b | 753 | 21332669 | 45 |
| y=b+q | 260 | 2998879 | 25 |
| opposite diag 1 | 7 | 31614 | 17 |
| opposite diag 2 | 20 | 88374 | 17 |
| p long, negative q | 7 | 22301 | 11 |
| p long, doubled q | 14 | 55168 | 21 |
| q long, negative p | 7 | 24123 | 9 |
| q long, doubled p | 9 | 33440 | 13 |
| Total | 1654 | 37815438 | 45 |

The maximum sampled n is diagnostic only. This is an exact integer-affine proof with a Z3 trust boundary, not a finite-board extrapolation or fully formalized theorem. The exception clause is sufficient; no assertion here that east O2 must fail at every exceptional position. The novel contribution is the fixed O2 choice and independent unbounded coverage of all nonaligned X2, rather than a second count of the minimum-ply original.
