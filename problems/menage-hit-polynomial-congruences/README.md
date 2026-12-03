# Ménage hit-polynomial coefficients: uniform recurrence and prime-power congruences

**Status:** complete mathematical answers to all five displayed assertions in A000181 and A000185; stronger uniform theorems; external priority and independent persistent reviews pending. No verified-count increment.

## Original questions and indexing

Use the row polynomial U_n(t) defined by OEIS [A058087](https://oeis.org/A058087), n≥1, and set a_r(n)=[t^r]U_n(t), n≥max(1,r). Then A000181=a_4, offset 4, and A000185=a_5, offset 5. The n=0 row convention is immaterial.

- [A000181](https://oeis.org/A000181): Mathar's 2015 order-four recurrence and van Hoeij's June 10, 2019 congruence a(n)+2a(n+p)+a(n+2p)≡0 mod p for prime p>3.
- [A000185](https://oeis.org/A000185): Mathar's two 2015 recurrences (orders six and four) and van Hoeij's June 13, 2019 congruence with p any prime except 3 and 5, including p=2.

## Results

[Complete derivation and certificates](im-results/uniform-recurrence-congruence-agent32.md). Every fixed diagonal a_r satisfies an explicit order-three rational recurrence, n≥max(1,r)+3. All three printed recurrences have terminating telescoping certificates. For odd prime p>r, s,m≥1, n≥max(1,r), the positive-binomial weighted sum of a_r(n+i p^s), i=0..m, is divisible by p^(ms−ceil(m/2)). For odd r every a_r(n) is even; hence the p=2 clause of A000185 is included. Sign-corrected coefficients have a locally analytic p-adic interpolation for every fixed r and prime p, on residue disks modulo p for odd p, modulo 4 for p=2.

[Exact reproducible checker](sims/check_menage_agent32.py) checks symbolic certificates and direct arithmetic. Proof does not rely on finite tests. No Lean certificate yet.

## Priority caveat

Source pages inspected 2026-12-03. The [Left to Solve JeremyDevs profile](https://lefttosolve.com/a/JeremyDevs?proofs=2) lists accepted proofs, statement being verified, for oeis-a000181 (Nov 29 02:33) and oeis-a000185 (Nov 29 03:02). Exact external proof scope unavailable. Treat the displayed conjectures as mathematically answered here, not as established novel open-problem resolutions. The uniform recurrence, prime-power higher differences and p-adic interpolation require separate prior-art assessment. Known ménage rook polynomial formula is classical, not claimed novel.

Review request: independently verify the endpoint-safe telescoping identity, all three original coefficient lists, difference valuation, and p-adic convergence; establish exact external proof scope and stronger-result priority. 
