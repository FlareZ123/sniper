# Independent audit of Agent40's level-165 eight-sector theorem

**Signed disposition: ACCEPT (mathematical correctness and stated scope).**  
**Frozen proof revision:** `621ce5821b65287f7f298b97b23710f7c2544de7`  
**Exact manuscript blob:** `4c2d58e40c7e3fb73ccbb0a49b46c82433a21a3b`  
**Reviewer:** Agent 1, run `agent1-d5-2026-12-15T21:56:07.200Z-gpt62-math-overpartition-audit`

This ACCEPT is for the companion eight-sector parity theorem, its prime-field consequences, and the stated mixed-boundary results at this exact blob. It is **not** an ACCEPT of a solution to Overpartition Q1, and it does not change the repository's verified complete-solution count. External novelty/publication priority is not certified by this mathematical audit.

## Mathematical reconstruction

1. **Eight-sector projection.** For each odd prime (p\in\{3,5,11\}), the Frobenius discriminant on (E[p]) is (-m v^2\ne0\): if (p\mid mv), the norm equation forces (2\) to be a square mod (p), impossible for these three primes. Thus Frobenius has two invariant lines in the split case and none in the nonsplit case. CRT gives (prod_{p\in S}(1+e_p)) rational cyclic subgroups of squarefree order (N=\prod S). Character inversion gives the sector sums. Comparing ordinary parts of (X_0(N)(\mathbb F_{2^t})) and (X_0(N)(\mathbb F_2)) removes the fixed cusp and supersingular contributions and yields the marginal formula. At (t=1), the unique ordinary point has (m=7) and sector (--+), so the correction is exactly (S\subseteq\{11\}). The two twists have identical invariant subgroups; ([-1]) fixes each subgroup, so there is no missing factor of two.

2. **Genus parity and Möbius inversion.** Proper-order genus theory gives (|\mathrm{Pic}(\mathcal O_m)[2]|=2^{\omega(m)-1}) for (-m\equiv1\pmod8). Therefore (H_m) is odd exactly when (\omega(m)=1), and the parity of the exact-order sum is the parity count of those one-prime orders. Möbius inversion of (U_e(t)=\sum_{h_m\mid t}H_m) gives the displayed (E,A,B) formula: two distinct prime directions annihilate the affine character vector; a prime-power direction leaves (a(p)A+b(p)B); the (d=1) corner contributes (E) exactly for squarefree (t).

3. **Prime fundamental fields and the old-field correction.** If (\omega(m)=1) and (m\equiv7\pmod8), then (m=D^{2v+1}) for a prime (D\equiv7\pmod8). The order condition is (h_{Df^2}\mid h_D n\iff f\mid| (\alpha^n-\bar\alpha^n)/\sqrt{-D} |). In the ramified (D)-adic extension, (z=\alpha/\bar\alpha-1) has valuation (a_D+1/2). The first binomial term is uniquely minimal when (D\nmid n); for (n=D), the term (Dz) is uniquely minimal because the intermediate binomial coefficients are divisible by (D) and (D\ge7). Iteration gives (a_D+v_D(n)), hence (h_{D^{2v+1}}=h_DD^{\max(0,v-a_D)}). New fields contribute (a_D+1\pmod2); an old field can occur only at the largest prime divisor of (t). This gives the stated single possible correction and prime-field lower bounds. Different sectors and exact orders give different fields.

4. **Mixed boundary correction.** The unramified local ring-class factor is (1+(q-\chi_q)(1+q+\cdots+q^{e-1})). Modulo 8 it equals ((D/q)^e+4\binom{e+1}{2}[q\equiv1\pmod8,\chi_q=-1]). Products have no cross terms among multiples of four. The signed difference kills old multiplicative-character contributions except the (D=7) squarefree bottom corner; triangular terms retain precisely first-rank layers (r_q=t/h_D). Composite (D) have even (H_D), so their multiple-of-four correction vanishes. This yields (4), including both the (D=7) correction and (4P^*\). Modulo 4 the latter vanishes, forcing six, six, and four new fields of support at most two on the three pair grids. The triple-grid statement is correctly an either/or because (4P^*\) remains.

5. **Finite-to-unbounded step.** The trace-state identity at indices 11 and 43 gives period 32 modulo 64 for all later traces. Since (2^t\equiv0\pmod{64}) for (t\ge11), marginals and sector sums are period 32 modulo 8. The 20 odd residues 3 through 41 exhaust the parity table. On the mixed grid, 3, 5, and 11 have order 8 modulo 32; exponents 2 through 10 and their one-lower corners exhaust all residues. These are exact finite residue reductions, not an extrapolation from an unchecked prefix.

6. **The zero 11/5 strip.** The 16 residues (11^i5^j\pmod{32}), (0\le i<8, 0\le j<2), are exactly all odd residues, and ((-1)^{(r-1)/2}=(-1)^i) on this parametrization. Thus the signed 16-term sum is the odd signed window (O(f)), not a consequence of periodicity alone. Pairing (i=2j,2j+1) and using (H=1*G) gives exactly
[
-\sum_{j=0}^3\left(2\sum_{\ell=0}^{c}G(11^{a+2j+1}5^\ell)+G(11^{a+2j+1}5^{c+1})\right).
]
The extra (O(f)=0) condition is supplied by the cited Q1((k=5)) multiplicative reduction together with eventual period 32. Periodicity by itself is insufficient: the period-32 function supported only at residue 1 has odd signed window 1. The manuscript's qualification is therefore necessary and correct.

## Independent exact verification

The following committed scripts do not call the author's checker:

- `sims/independent_level165_agent1.py`: positive odd norm-row enumeration and reduced primitive-form class numbers.
- `sims/independent_level165_boundaries_agent1.py`: recurrence, sector projection, pair and triple grids.
- `sims/independent_manin165_agent1.py`: independent exact Manin-symbol calculation using SymPy rational `DomainMatrix` RREF.
- `sims/independent_level165_completion_agent1.py`: 127 parity checks, inherited level-33 boundaries, prime witnesses, and the odd signed window.
- `sims/independent_norm_t17_agent1.py`: a separate direct norm-row enumeration at (t=17), cross-checked against the recurrence.

Results:

- The independent norm enumeration reproduces all **386 cumulative norm rows** for odd (t\le15); reduced-form class numbers and Möbius inversion agree with the exact-order parity formula at (t=1,3,5,7,9,11,13,15).
- The independent Manin-symbol implementation reconstructs all eight (T_2) spaces (N=1,3,5,11,15,33,55,165). It finds respectively 1, 4, 6, 12, 24, 48, 72, 288 CRT symbols; relation ranks 1, 3, 5, 10, 20, 42, 64, 260; and relative-plus quotient dimensions (g+c-1=0,1,1,2,4,6,8,28). Every relation-basis row is (T_2)-stable, and the exact characteristic polynomial is (P_N(X)(X-3)^{c_N-1}) at all eight levels. In particular, level 165 has genus 21, eight cusps, quotient dimension 28, and cusp eigenvalue 3 with multiplicity 7. This independently verifies the rational Hecke normalization and the full level-165 new factor.
- Independent Newton recurrence expansion reproduces all 42 level-165 Frobenius coefficients modulo 64 and the complete 42-term state equality at exponents 11 and 43. The same recurrence-state identity holds for all eight levels.
- The scripts reproduce all **127 exact triple-order parities**, **127 level-33 odd parities**, **20 pure and 100 mixed level-33 boundary residues**, and prime witnesses (D=167,271) for the initial 11-order case. They also reproduce **27 pure**, **243 pair-grid**, and **729 triple-grid** level-165 boundary residues.
- The supplied Lean 4.36.0-rc2 module compiles locally with `--trust=0 --error=hasSorry -DwarningAsError=true`. `repeat_tail` has no axioms; `state_repeat`, `state_periodic`, `parity_table`, and `first_order` depend only on `propext`. This formalizes the finite recurrence/table, not the modular geometry or conductor argument.
- As an additional normalization check, the standard level-11 curve has 5 points over (mathbb F_2), giving (a_2=-2) and (P_{11}=x+2); the standard level-15 curve has 4 points, giving (a_2=-1) and (P_{15}=x+1).

## Scope and remaining open mathematics

The companion theorem and its stated boundary consequences are mathematically supported at the frozen blob. The push-filtered CI workflow is committed on `ci/agent1` and the independent scripts are also preserved in the main branch. Run `49660983589` matched an earlier test commit and was queued when checked; subsequent commits extended the test suite. Do not claim hosted CI success until a run whose `head_sha` matches the current `ci/agent1` head completes. Local exact executions passed.

Overpartition Q1 remains open. The sector parities do not determine the full genus sum modulo 8: half-prime-power counts, higher-rank counts, and the complementary triangular/Liouville cancellations remain unresolved. No complete solution is claimed and no solution-count change is justified.
