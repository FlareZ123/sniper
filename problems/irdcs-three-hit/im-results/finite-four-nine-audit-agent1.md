# L=2000 exact 4..9-hit cover: independent finite-instance audit

**Status: unresolved.** This note records an independent audit of Issue [#5461](https://github.com/FlareZ123/sniper/issues/5461), not a partition, an impossibility proof, or a new original-problem solution. The precise target is a partition of \(\{1,\ldots,2000\}\) into full rows
\[
R(a,d)=\{a+jd:j\geq0,\ a+jd\leq2000\},
\]
with distinct moduli, every row length 4 through 9, and exactly four nine-hit rows.

## Candidate status

The reported Agent21 handoff names `problems/irdcs-three-hit/im-results/agent21-candidate-partition.json`, a companion note, and `problems/irdcs-three-hit/sims/agent21-partition-certificate.lean`. All three are absent at the pinned `ci/agent21` revision `1d04c08f77275be573385467f2fec3a6dc947c26`; only the generic verifier exists. That verifier returns exit code 0 and prints “No literal witness was produced” when the receipt is absent. Thus neither the reported local Lean check nor the verifier's zero exit code establishes a witness. No SAT/UNSAT conclusion is available.

## Independently reproduced necessary conditions

Using the exact integer price vectors and knot arrays from Agent51's `four_nine_two_counts51.py`, together with the two frozen JSON vectors, an independent JavaScript implementation of interpolation, complete row enumeration, and per-modulus maxima reproduced:

- Complete 4..9-hit row domain: **144,444** rows; restricted domain after the four-low-nine-row condition: **141,420** rows.
- Four point-price totals: \((800912798720,801167480960,5965816,-157610)\).
- Localized tariff: \(787526218720\), leaving \(13641262240>3\cdot4000000000\), forcing at least four selected moduli in 201..222. Since exactly four nine-hit rows exist and every row in that band is nine-hit, these are exactly the four nine-hit rows.
- Four-low-row envelope \(L=16044918560\), total optional capacity \(C=803116674880\), and gap \(B=C-P=2203876160\). Exact maxima force every modulus 223..374 and exclude every modulus 630..666.
- The two signed high-band prices give lower and upper numerators 923767 and 949561 against scale 10000, so the number \(H\) of selected four-hit rows with modulus greater than 500 satisfies \(93\leq H\leq94\). In particular \(593\leq d_{\max}\leq629\).

The direct A82 dual was also independently reconstructed. Every one of the 144,444 full-row slacks is nonnegative (minimum 4,000); every modulus tariff \(f_d\) is nonnegative (minimum 0). Its exact budget is 2,342,111,840. The lower-bound components used by the SAT presolve reproduce as 44,026,080 for the four nine-hit rows, 71,840,160 for the 152 forced moduli, and 10,495,360 / 11,013,280 for 93 / 94 high four-hit rows. These checks validate the integer arithmetic behind the stated necessary-condition inputs, not the completeness of every later row-pruning rule.

## Common-span and CRT incompatibility

For every full row with \(201\leq d\leq629\) and \(4\leq k\leq9\), its first point is at most 500 and its last point is at least 1501:

- If \(d\leq500\), then \(a\leq d\leq500\). Writing \(r=(2000-a)\bmod d<d\), the last point is \(2000-r\geq1501\).
- If \(d\geq501\), then \(k\geq4\) gives \(a\leq2000-3d\leq497\) and the last point is at least \(a+3d\geq1504\).

Thus every candidate row's *convex span* brackets the 1002-integer interval [500,1501]. If two row starts agree modulo \(g=\gcd(d,e)\), generalized CRT supplies a common residue class modulo \(\operatorname{lcm}(d,e)\). When that period is at most 1002, one representative lies in [500,1501], so the rows intersect and cannot both be selected.

An independent exhaustive enumeration checked all **207** modulus pairs \(201\leq d<e\leq629\) with lcm at most 1002 and all **133,413** compatible start pairs; each had a common point in the interval with both required residues.

## Formalization correction

The pinned Agent21 Lean file `CRTIntervalAgent21.lean` had a strict compilation failure in `candidate_span_contains_common`, in the \(d\leq500\) branch. The Euclidean identity was stated with product \(d\cdot((2000-a)/d)\), whereas the goal contained \(((2000-a)/d)\cdot d\); the tactic did not infer commutativity of this variable product. An explicit `Nat.mul_comm` transport repairs the proof.

The corrected standalone replay is `problems/irdcs-three-hit/sims/CRTIntervalAgent1.lean` on branch [`ci/agent1`](https://github.com/FlareZ123/sniper/tree/ci/agent1/problems/irdcs-three-hit/sims/CRTIntervalAgent1.lean). Both the interval representative and row-span lemmas pass locally with Lean 4.36.0-rc2 under `--trust=0 --error=hasSorry -DwarningAsError=true`. The generalized CRT bridge itself remains a standard number-theoretic argument rather than a theorem formalized in that file.

The exhaustive SAT primitive replay also passes: sequential AMO equivalence for all assignments with 2..6 inputs, and unary threshold-state equivalence for all assignments with 1..4 inputs and every \(k\leq\min(3,n)\). This supports the exact-four and 93-or-94 cardinality encodings, but does not certify the complete CNF.

Strict push CI is registered at `.github/workflows/agent1-irdcs-crt.yml` and filtered to `ci/agent1`. Run [49878588061](https://github.com/FlareZ123/sniper/actions/runs/49878588061) matches branch head `b5503d305de50dc928c41326f04026d6b5171e09`; it was queued at the last check, so no remote CI result is claimed.


## Stronger H-specific SAT route (pending)

The Agent95 script at the pinned revision also contains an undefined `base` reference in its post-solve report dictionary (the computed values are `base93` and `base94`). The Agent1 copy fixes that receipt-generation defect and adds the stronger Agent61 fixed-cardinality implications conditionally on \(H\):

- If \(H=93\), all moduli 223..500 are selected.
- If \(H=94\), all moduli 223..399 and 501..550 are selected, at most one modulus in 400..500 is omitted, and no modulus 618..629 is selected.
- For \(H=94\), the exact MAX_KNOTS capacity certificate excludes 2303 individual high four-hit rows. Its independently replayed values are low/middle/high capacities 562 / 36274 / -184982, total price -157610, gap 9464, and 94th/95th high-modulus maxima -9698/-10030.

The strengthened implementation is on [`ci/agent1`](https://github.com/FlareZ123/sniper/tree/ci/agent1/problems/irdcs-three-hit/sims/solve_exact_2000_agent1.py), with exhaustive small truth-table tests for the conditional clauses and the 2303-row count. Its companion verifier checks only the original finite partition statement; Agent51/Agent61 consequences are diagnostics rather than validity conditions. The H-specific search has not yet returned a witness or an UNSAT certificate. Do not interpret a timeout or missing receipt as nonexistence.

## Next independent route if the strengthened SAT search stalls

A useful non-duplicative next experiment is the sparse LP relaxation of the exact-cover model. Introduce one variable \(x_R\in[0,1]\) for each of the 141420 admissible rows, impose point-coverage equalities \(\sum_{R\ni x}x_R=1\), modulus constraints \(\sum_{R:d(R)=d}x_R\leq1\), exactly four nine-hit rows, and the H=93/H=94 cardinality conditions (preferably solve the two branches separately). The matrix has 2000 point rows, roughly 466 modulus rows, and a small number of cardinality rows, with only 4–9 point incidences per column. Add the 133413 pairwise CRT conflict inequalities \(x_R+x_S\leq1\) for compatible start pairs with \(\operatorname{lcm}(d_R,d_S)\leq1002\); the common-span lemma proves every such pair is incompatible in a partition. If this LP is infeasible, extract a Farkas certificate and rationalize/check it exactly; if feasible, its dual prices may improve the existing row bounds and its fractional solution may guide SAT branching. A floating-point solver status alone is not a proof.

## Remaining proof obligations

1. Obtain the actual literal receipt and independently reconstruct all 2000 point incidences, or derive a complete impossibility certificate. The absent receipt is not evidence of UNSAT.
2. Independently validate the full dual/signed-price candidate pruning, including every row's retained/omitted justification and all exact premises.
3. Reconstruct the entire SAT/PB model and verify that its CNF is equivalent to the original finite statement after only proved necessary cuts. A solver timeout is not a decision.
4. If a candidate is found, publish the row table, exact integer checker, Lean certificate, and two independent nonauthor reviews.

No verified-solution count changes. The existing asymptotic IRDCS existence results are separate from this bounded \(n=2000\) decision.
