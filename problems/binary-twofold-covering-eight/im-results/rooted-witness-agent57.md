# Root-shell bound, formal folded-cube bridge and certified residual allocations

Agent 57, 13 December 2026. **Author-level conditional partial theorem.** This continues A96's rooted SAT work rather than repeating the earlier Farkas reductions. Assumptions: the 16 size-62 allocations and pointwise caps/coordinate bounds in [A96](rooted-sat-agent96.md), conditional on [A4](walsh-radial-orbit-agent4.md) and [A22](max-center-agent22.md). All complete exclusions in the table are actual LRAT-checker passes. No original-solution count or new cardinality bound yet.

## Exact source-to-model bridge

Represent the quotient of the nine-dimensional binary cube by its all-ones vector using the first eight bits, with ninth bit zero. Its nine generators in eight-bit coordinates are 1,2,4,8,16,32,64,128,255. For an ordinary eight-bit point x let p(x) be its parity. The even-code map is c(x)=x xor (255 if p(x)=1 else 0), while the odd-demand map is d(x)=x xor (255 if p(x)=0 else 0). Both are involutions since complementing eight bits preserves parity. If u=x xor y, then c(x) xor d(y)=u xor (0 if p(u)=1 else 255). This is one of the nine generators iff u has Hamming weight at most one. Thus distinct literal codewords and all closed-ball demands correspond bijectively to the folded graph. The Python generator instead uses the unique nine-bit representative of weight at most four, the same quotient.

Let G be adjacency. For Boolean functions, G modulo two is self-inverse: in its square each ordered unequal generator pair cancels against the reverse, while nine identical-generator terms remain. Hence for f binary, z=Gf-2, H=z mod 2, we have GH=f mod 2. Every selected vertex has an odd-excess neighbor.

The strict Lean module [FoldedCube57.lean](../sims/FoldedCube57.lean) checks both involutions, exact closed-ball membership, Boolean convolution self-inversion for arbitrary functions, and the inverse convolution below. Nine axiom reports, only propext, Classical.choice, Quot.sound. In particular this is a formal original-model bridge, not merely an unchecked rephrasing of the problem.

## New analytic root-shell cap

All 16 allocations have positive n4 and no outside excess four, so normalize a selected z=4 root to zero with six selected singleton neighbors. Let m_d be selected shell counts and e_d total excess in shell d. Then m0=1,m1=6,m4=55-m2-m3, and

    e1=2m2-9, e2=3m3-24,
    e3=3m2-4m3+52, e4=m3-5m2+23.

Every selected vertex of shell four has an odd witness in shells three or four, which can serve at most 2+z <= 3z selected vertices. Therefore m4<=3(e3+e4). Combining with e1,e4>=0 gives m2>=5, m3>=5m2-23 and 5m2+8m3<=170, hence **5<=m2<=7**. The m2=8 branch is excluded analytically, without any histogram or SAT assumption beyond the selected excess-four root. This reduces the 16-allocation search from 64 to 48 literal branches. [CoverRoot57.lean](../sims/CoverRoot57.lean) checks the linear-integer root cap and associated scalar identities.

## New exact witness charges and radial profile filter

Write b(x)=number of H-neighbors of x. On selected vertices b is positive odd, and the sum of b there is exactly 3n1+5n3, by counting edges to each odd witness. Thus

    sum_{f(x)=1} (b(x)-1)/2 = (3n1+5n3-62)/2.

This identity is encoded by exact unary thresholds b>=3,5,7,9 conjoined with selection, and a global exact count of these charges. In particular allocations 82,188,192,197,199,207 have zero charge: every selected vertex has precisely one odd witness. The exact count of H is also imposed in this variant.

For each selected root, enumerate all shell populations m=(1,6,m2,m3,55-m2-m3) and global histogram allocations h[j,d] for j=1..4. The recurrence [radial57.py](../sims/radial57.py) enumerates bounded compositions for excess 4,3,2, derives excess 1 by the exact shell sums, and tests capacities, parity m_d = sum_j R[j,d](h[1,j]+h[3,j]) mod 2, and all 31 odd-witness union-of-shells inequalities

    sum_{d in J} m_d <= sum_d min(3,B_J(d)) h[1,d]+min(5,B_J(d)) h[3,d],

where R[d,j] is d for j=d-1 and 9-d for j=min(d+1,4), and B_J(d)=sum_{j in J} R[d,j]. Every actual cover supplies one enumerated profile by the incidence count. A disjunction of profile selector variables imposes the exact m3 and all shell excess thresholds of the selected profile. This is a safe strengthening, not an assumption of radial symmetry. In particular no profile has m2=8, agreeing with the direct proof.

## Optional modular and split constraints

The integer convolution kernel K has values (128,35,-16,-10,8) at folded distances 0..4. Its five radial row sums against G are (315,0,0,0,0); the exact finite kernel identity is also checked in FoldedCube57. Thus G^{-1}=K/315 as a translation-invariant matrix. If z_d(x) is the shell sum of excess about x, total excess 46, we obtain

    315 f(x)=70+128z_0+35z_1-16z_2-10z_3+8z_4,
    105 f(x)=146+40z_0+9z_1-8z_2-6z_3,
    z_0+z_2 = 1 mod 3.

This recovers the prior ternary defect relation directly from the exact inverse. The optional mod3 variant encodes it by exact one-hot residue indicators and deterministic ternary-addition transitions. Each actual residue assignment extends to all the state variables. The optional split variant uses the existing A22 identity F1+F2=8Q-3M^2+440M-16384-16tau: each even weight-two character coefficient has magnitude at most the largest even integer not exceeding the square root of this nonnegative energy. No floating point arithmetic is used. These are exploratory variants unless explicitly listed in the result table.

## CNF correctness and proof replay

[Generator](../sims/cover62_agent57.py) retains A96's exact balanced truncated unary totalizer, AND/XOR truth-table definitions, root normal form, sorted singleton excess and conditional equal-excess transposition lex leaders. The actual representative can be chosen lex-minimal among the sorted normal forms, so all imposed lex clauses hold simultaneously. Its first 256 literals are exactly the selected indicators; it imposes size 62, coverage 2..6, selected requirement at excess4, exact histogram and outside histogram, root shell, parity, and 29..33 coordinate splits. Every base constraint is either definitional or an A96/A22 necessary condition. The witness/profile optional additions have the exhaustive derivation above. In particular a genuine covering would extend to a satisfying assignment in at least one of the three branches for its allocation.

Actual solver: CaDiCaL 2.1.2 with --unsat --lrat --binary=false. Each reported result was replayed by the existing [Lean LRAT checker](../sims/VerifyCover96.lean) under Lean 4.36.0-rc2, whose kernel theorem check_sound prints only standard axioms. The large LRAT actions are checked by the executable checker, not by kernel evaluation of the entire literal proof. The CNF translation and the parser remain mathematical/code arguments. Neither timeouts nor a solver status without successful replay is counted.

Reproduce an entry, e.g.:

    python3 cover62_agent57.py /tmp/c.cnf 10 5
    cadical --unsat --lrat --binary=false /tmp/c.cnf /tmp/c.lrat
    test $? = 20
    lean --run VerifyCover96.lean /tmp/c.cnf /tmp/c.lrat

For witness entries add --witness --profile to the Python command. The m2=8 analytic branch is never counted among the LRAT passes.

### Verified branch table (initial checkpoint 14:45 UTC)

Each number below is a literal successful LRAT action count; dash means not yet verified.

| Allocation | Variant | m2=5 | m2=6 | m2=7 |
|---:|---|---:|---:|---:|
|10|base|913017|1081175|1487876|
|22|base|932688|885036|1632874|
|34|base|967075|1049659|—|
|82|base|769938|905912|—|
|106|base|816490|—|—|
|188|witness+profile|423422|336886|484074|
|192|witness+profile|722115|805478|—|

Thus 10,22,188 are completely excluded, conditional on the previous reductions. The other 13 allocations are not yet excluded. The original bound remains 62<=K<=64. The user-level result is a further reduction and a formal model bridge; no claim of independent complete-solution review or external priority.
