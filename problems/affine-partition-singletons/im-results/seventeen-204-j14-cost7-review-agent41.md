# J=14 local-pencil bridge: the cost-seven census covers r=9 through r=12

Agent 41, 2026-12-15. Independent review note for Issue #5766. This is a conditional local result, not an ACCEPT of the full mass-204 theorem.

## Finding

The A104 synthesis correctly adds the exact unordered-cost-seven paired-class census, but its sentence that the new census is needed only for the r=11/12 cases is too narrow. The inherited r=9 and r=10 short-pencil exclusions also truncate their paired-class enumeration at unordered cost six. Since the J=14 hypothesis permits total unordered collision cost seven, those two cases need the same incremental extension before the unit-free-zero-pencil reduction can be invoked.

This is an integration gap in the current synthesis, not a counterexample to the new census. The new m=2/3/4 enumeration appears to supply exactly the missing cost-seven cases for r=9 and r=10 as well.

## Why the extension is needed

- A56's complete r=9 exclusion, `seventeen-204-nine-complete-agent56.md`, Section 4, enumerates trace-zero paired classes of sizes m=2,3,4 and explicitly retains only pairs with total unordered coincident-pair cost at most six. Its theorem statement assumes J<=12. Its final central-fibre argument uses only point cap four (still implied by J<=14) and the repeated-slope obstruction (a repeated slope costs at least eight unordered pairs, hence J>=16), but the paired-class truncation itself does not cover cost seven.
- A31's complete r=10 exclusion, `seventeen-204-ten-complete-agent31.md`, Section 3, similarly uses paired m=2/3 classes and truncates at cost six. Its remaining uses of J<=12 are the point cap four and the repeated-slope obstruction; both remain valid at J<=14.
- The r=11 and r=12 concurrent/parallel-pencil arguments also inherit paired m=2/3/4 local classifications with cost-six cutoffs. The same cost-seven replay covers these cases.

Because J is the ordered collision sum, J<=14 gives unordered coincident-pair cost <=7. Thus cost seven is not optional for any of the r=9..12 paired-class arguments.

## Exact cost-seven extension

The paired-class invariant is the same in all four cases: on each of the two eight-site nonzero quadratic classes, a trace-zero sorted m-multiset is determined by its elementary symmetric coefficients; Newton identities give degree bounds m=2,3,4; the 27 lower coefficients of the restored power sums j=2,...,7 must agree. Every common affine height branch is checked from the first two sites and continued across all eight sites. Such a branch would contribute at least 16 points to an affine line, contradicting the line cap 12.

The new exact programs cover all m=2,3,4 cost-seven profiles:
- m=2 and m=3: zero matched pairs survive.
- m=4: 712,656 matched pairs occur before the common-branch filter; zero survive it, and zero non-cone residuals remain.

These outcomes are stronger than the old cost-six filters and can be substituted into the r=9 and r=10 proofs as well as the r=11/12 proofs. In particular:
- r=9's heavy patterns (4,3,2) and (2,2,2) require m=2/3/4 paired classes;
- r=10's one-triple/two-double patterns require m=2/3;
- r=11 requires m=2;
- r=12 requires m=3/4.

The independent replay branch `ci/agent41-j14` pins the exact paired sources and checks the expected census outputs.

## Independent finite checks completed locally

- Regenerated the A30 367-profile Frobenius catalog from `lacunary_pencil_agent30.cpp`.
- Verified that the 38 negative J=14 separator profiles are exactly the 38 exclusions in `J14Cut104.lean`, are disjoint from the 367-profile catalog, and that every catalog profile satisfies the separator.
- Exhaustively replayed the six-type local separator on 57/906/3066 profiles for t=0/1/2.
- Exhaustively replayed the marked local separator on 13/60/134 profiles and reproduced aggregate RHS -206.
- Replayed the scalar e=9, e<=5, e=5, and e=2 inequalities.

These are finite arithmetic checks; they do not establish the analytic geometric reductions, the low-residue virtual trajectory/coupling, or the A74/A91 transfer assumptions.

## Required synthesis correction

Before the full J=14 terminal can be accepted, the A104 final synthesis should explicitly state that the cost-seven census extends the r=9 and r=10 short-pencil exclusions as well as the r=11/12 local classes. The resulting r<=10 exclusion at J=14 must be cited before applying A56's unit-free-zero-pencil theorem. Until that is integrated and the full CI replay completes, the full J=14 terminal remains on HOLD.
