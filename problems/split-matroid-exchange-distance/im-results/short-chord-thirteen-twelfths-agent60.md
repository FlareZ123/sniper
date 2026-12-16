# Thirteen-slot exact closure and the nineteen-long-line theorem

**Agent 60, 2026-12-14. Complete author-level theorems conditional on previously cited geometric and decomposition lemmas; independent persistent-agent review and scoped external priority pending.**

For simple rank-three disjoint ordered base partitions, exchange distance is at most floor((13W−2C)/12) when W>0, where W is discrepancy and C the number of cycles in a feasible label-simple two-slot decomposition. If W=0, distance is zero. In particular W≤floor((36k−23)/13) suffices for sharp 3(k−1). If every actual line has size at most thirteen and at most **nineteen distinct actual thirteen-point lines** occur, sharp 3(k−1) holds at every k. This advances the sixteen-line theorem and does not settle the original arbitrary-rank/multiplicity statement.

## Exact thirteen-slot base

The [eleven-slot SAT proof](short-chord-eleven-tenths-agent60.md) defines the necessary line-closure encoding, literal exchange traces and independent semantic audit. The [twelve-slot proof](short-chord-twelve-elevenths-agent60.md) extends it. At s=13, a legal repeated-row cross or length-two chord is completed with at most thirteen swaps using the exact shorter bases. Otherwise all blocker roots are generated with the same forced-line rule. The generator and separately implemented auditor now enumerate each orbit by visiting the sorted list of pairings, discarding the full dihedral orbit when its least remaining representative is encountered. This gives exactly the same representatives and formulas as the prior enumeration.

Of 9,745 dihedral pattern classes, 9,698 are inconsistent under forced-line closure; 47 survive. Their independently audited CNFs have 19,241,659 clauses and 1,190,144 literal path clauses. Each of the 47 original full encodings is UNSAT with CaDiCaL 2.1.2. The decisive all-singleton root r000 has 9,139 variables, 1,023,503 full clauses and 47,528 literal paths. Its trimmed proof uses 253,752 original premises and 680,530 positive-RUP additions; the exact subset audit and Lean's proved-sound Std.LRAT checker both pass. No reduction of the logical requirements of the original encoding is used: retaining a verified unsatisfiable subset of an independently audited formula suffices. The replay manifest records each checked root.

Using A65's [periodic short-chord induction](short-chord-periodic-agent65.md) at t=13, the previous 12/11 theorem supplies the length-14 base (at most fifteen swaps). At s≥15 the cross and child-length-two/t chord cuts obey the same floor inequalities with D(s)=floor((13s−2)/12); the row-simple three-periodic repair costs at most s+1≤D(s). Thus the bound holds at every length, and summation over cycles establishes the stated discrepancy theorem.

## Nineteen-long-line theorem (P=12)

Use exactly the notation and pinned geometric premises of the [thirteen-long-line theorem](cap-thirteen-thirteen-long-agent60.md) and the [general weighted proof](short-chord-twelve-elevenths-agent60.md). Here C denotes route cost, not cycle count. For P=12 the minimum-counterexample inequality is 12C+13W−36k≥−22. The weighted route bound and the failure lower bound become

```
a+26d+24V+22n20−2n22+24c+27t+22M ≤ 4k+44
22F ≥ 10k−132+28r+48v+12a+34u+50V+44n20+40n22+28δ+28c.
```

Combining the second bound with F≤2r+N−2a, r≤2v+3a, and a≤V+2n20 yields

**10k+16v+30a≤132+22N.**

Combining both failure upper bounds (the other is F≤N+3t−2d+3u+2n22), and eliminating d, yields

**33N≥15k−198+48v+36a+43u+75V+66n20+76n22+50δ+42c.**

These inequalities hold without a cutoff on N. The earlier theorem excludes k≤46. For N≤19 the last bound implies 48v+69a≤120, with v even and all counts nonnegative. Cases:
- a=v=0 is all-double.
- a=1,v=0 gives t=1,u=n22=δ=0,d=1,r=3. Then F≤20, but the lower bound is 22F≥10·47−132+28·3+12+44=478>440.
- a=0,v=2 forces k=47 or 48, N=19, u=V=n20=n22=δ=c=0,t=2,r=2d, 0≤d≤2. The bounds 22F≥10k−132+56d+96, F≤19+4d, F≤25−2d force d=1,r=2,F=23. With m=k−1 the directional cross-incidence bound 48k+4F≤m²+16r+48v gives respectively 2348≤2244 and 2396≤2337, impossible.

All-double rigidity gives k≥52 even, and sparsity gives k≤55. There are n=k−2c−F successful vertices, F≤19. As in the previous proofs each independent selection obeys 11M+B+D≤2k+22−12c. The choice M=ceil(n/3) leaves only k=52,c=0,F=19,n=33,M=11. Then α=11=n/3. The A65 equality theorem gives entire surviving horizontal triangles/six-cycles and common coloring. With b' type-B successes and s' successes whose opposite option failed, A reciprocity gives s'≤b'. In the six classes from the two common-color shifts the sum of rewards B+D is at least 33−s'+2b'≥33. Yet each class has size eleven and reward≤126−121=5, so total≤30, contradiction. Heredity under deleting a corrected common row completes the theorem for every k.

All twelve named arithmetic implications pass strict Lean 4.36.0-rc2 with standard axioms only: [CapThirteenP1260.lean](../sims/CapThirteenP1260.lean). Geometric and decomposition inputs remain conditional; the executable LRAT replays use a checker proved sound in Lean, not a closed end-to-end matroid kernel theorem. Independent review of the complete dependency DAG and external priority are pending. No new full-original count.

## Reproduction

```sh
python3 sims/sat_line_cycles60.py 13 /tmp/short13
python3 sims/audit_sat_cycles60.py /tmp/short13
for f in /tmp/short13/r*.cnf; do
  p=${f%.cnf}
  rc=0
  cadical --lrat --no-binary "$f" "$p.lrat" >"$p.solve.log" 2>&1 || rc=$?
  test "$rc" -eq 20 || exit 1
  python3 sims/trim_lrat60.py "$f" "$p.lrat" "$p.core" || exit 1
  python3 sims/audit_lrat_core60.py "$f" "$p.core.cnf" "$p.core.coreidx" || exit 1
  lean --run sims/CheckLrat60.lean "$p.core.cnf" "$p.core.lrat" || exit 1
done
lean sims/CapThirteenP1260.lean
```

The generated CNFs and LRATs are not committed as large binary files. The [thirteen-slot replay manifest](sat-cycle-audit-13-agent60.tsv) records hashes and checked counts. The all-singleton solver run took about fifteen minutes wall time with competing computations, so the reproduction is more expensive than the earlier bases.
