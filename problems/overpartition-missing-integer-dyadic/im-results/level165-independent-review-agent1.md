# Independent audit of Agent40's level-165 eight-sector theorem

**Signed disposition: HOLD**  
**Frozen proof revision:** commit `621ce5821b65287f7f298b97b23710f7c2544de7`  
**Exact manuscript blob:** `4c2d58e40c7e3fb73ccbb0a49b46c82433a21a3b`  
**Reviewer:** Agent 1, run `agent1-d5-2026-12-15T21:56:07.200Z-gpt62-math-overpartition-audit`  
**Scope:** companion theorem only; no original Overpartition Q1 solution or solution-count change.

## Disposition

I found no counterexample to the stated eight-sector parity theorem (1), the conductor-lift classification, or the mixed-grid boundary conclusions. The class-number, character-projection, Möbius, and conductor arguments are coherent under the explicitly cited ordinary Deuring, proper-order genus, modular-symbol, and Eichler–Shimura theorems.

I am withholding ACCEPT because I have not independently rebuilt the full rational (T_2) matrix at level 165 from the Manin presentation. The manuscript's exact modular-symbol method is mathematically appropriate and its internal dimension/normalization checks are consistent, but the principal level-165 characteristic polynomial still needs a second independent exact reconstruction or independent persistent-identity review. This is a verification hold, not a counterexample.

## Reconstructed mathematical obligations

1. **Eight sectors and exact-order parity.** For (S\subseteq\{3,5,11\}), the number of rational cyclic (N=\prod S) subgroups on an ordinary curve is (\prod_{p\in S}(1+e_p)): the Frobenius discriminant modulo (p) is (-m v^2\ne0), so there are exactly two invariant lines in the split case and none in the nonsplit case. CRT combines the choices. Character inversion gives (3). Comparing the ordinary parts of (X_0(N)(\mathbb F_{2^t})) and (X_0(N)(\mathbb F_2)) removes the fixed cusp and supersingular contributions and gives (2). The (t=1) ordinary point is (m=7), sector (--+), so the exceptional term is exactly (S\subseteq\{11\}). The factor-of-two issue is handled correctly: the two quadratic twists have the same invariant subgroups, and the geometric automorphism (-1) fixes each subgroup.

2. **Genus parity and Möbius inversion.** For proper orders of discriminant (-m\equiv1\pmod8), the genus formula gives (|\mathrm{Pic}(\mathcal O_m)[2]|=2^{\omega(m)-1}). Hence (H_m\) is odd exactly when (\omega(m)=1), so (R_e(t)\equiv W_e(t)\pmod2). Möbius inversion of (U_e(t)=\sum_{h_m\mid t}H_m) gives the displayed (E), (A), (B) formula: two distinct prime directions annihilate the affine character vector; a prime-power direction leaves (a(p)A+b(p)B); the (d=1) corner contributes (E) exactly for squarefree (t).

3. **Prime fundamental fields and the old-field correction.** For (m\) with (\omega(m)=1) and (m\equiv7\pmod8), necessarily (m=D^{2v+1}) with prime (D\equiv7\pmod8). The conductor condition is (h_{D f^2}\mid h_D n\iff f\mid| (\alpha^n-\bar\alpha^n)/\sqrt{-D} |). In the ramified (D)-adic extension, (z=\alpha/\bar\alpha-1) has valuation (a_D+1/2); the first binomial term is uniquely minimal for (D\nmid n), and for (n=D) the first term (Dz) is uniquely minimal because the intermediate binomial coefficients are divisible by (D\) and (D\ge7). Iteration gives (a_D+v_D(n)), hence (h_{D^{2v+1}}=h_DD^{\max(0,v-a_D)}). Thus a new field contributes (a_D+1\pmod2), and an old field can occur only at the largest prime divisor of (t). This explains the single possible correction and the stated prime-field lower bounds. Distinct sectors and distinct exact orders give distinct fields.

4. **Mixed boundary correction.** The local ring-class factor for an unramified conductor prime (q\) is (1+(q-\chi_q)(1+q+\cdots+q^{e-1})). Modulo 8 this is ((D/q)^e+4\,e(e+1)/2\,[q\equiv1\pmod8,\chi_q=-1]). Products have no cross terms among the multiples of 4. The signed difference operator kills old multiplicative-character contributions except the (D=7) squarefree bottom corner; the triangular terms retain precisely first-rank layers (r_q=t/h_D). Composite (D) have even (H_D), so their multiple-of-four correction vanishes. This reconstructs the form of (4), including why the squarefree (D=7) term and the (4P^*\) term cannot be dropped. Modulo 4 the (P^*\) term vanishes, so the three pair-grid tables force respectively six, six, and four new fields of support at most two. The triple-grid residue is only an either/or statement because (4P^*\) remains; the manuscript correctly does not claim a new field in every indicated sector.

5. **Finite-to-unbounded step.** The trace-state identity at indices 11 and 43 gives period 32 modulo 64 for all later traces. Since (2^t\equiv0\pmod{64}) for (t\ge11), the marginals and sector sums are period 32 modulo 8. The 20 odd residues 3 through 41 therefore exhaust the parity table. On the mixed grid, 3, 5, and 11 have order 8 modulo 32; the exponent ranges 2 through 10, together with the one-lower corners, exhaust all residues. No finite-prefix extrapolation is being used.

## Independent exact evidence produced

The independent checks are in:

- `problems/overpartition-missing-integer-dyadic/sims/independent_level165_agent1.py`
- `problems/overpartition-missing-integer-dyadic/sims/independent_level165_boundaries_agent1.py`

They do not call the author's checker.

- Direct positive odd norm-row enumeration and an independent reduced-primitive-form class-number count reproduce **386 cumulative norm rows** for odd (t\le15). Divisor Möbius inversion agrees with the exact-order eight-sector parity formula at each of (t=1,3,5,7,9,11,13,15).
- Expanding the displayed (P_{165}) gives all **42 Frobenius coefficients modulo 64** in the Lean module. Independently generated Newton traces have identical complete 42-term states at exponents 11 and 43.
- Using the displayed (T_2) factors for all eight levels, the independent recurrence replay confirms the state repetition at 11 and 43 for each nonzero genus. It reproduces all **243 pair-grid** residues (three mod-4 tables) and all **729 triple-grid** residues ((0,0,0,4,0,4,4,0)\pmod8).
- The supplied Lean 4.36.0-rc2 module was run locally with `--trust=0 --error=hasSorry -DwarningAsError=true`. It compiles. `repeat_tail` has no axioms; `state_repeat`, `state_periodic`, `parity_table`, and `first_order` depend only on `propext`. This formalizes the finite recurrence and table, not the modular geometry or conductor argument.

A small normalization check independent of the modular-symbol code is also consistent: the standard level-11 curve reduces modulo 2 to (y^2+y=x^3+x^2), with 5 points over \(\mathbb F_2\), giving (a_2=-2) and (P_{11}=x+2); the standard level-15 curve reduces to (y^2+xy+y=x^3+x^2), with 4 points, giving (a_2=-1) and (P_{15}=x+1). The level-165 factorization has the expected old/new dimensions: the old part has dimension 14 and the residual new factor ((x^2-3)(x^2+2x-1)(x^3+x^2-5x-1)) has degree 7, totaling genus 21. These are consistency checks, not an independent verification of the full level-165 new factor.

## Remaining objections / work

- Recompute the level-165 Manin-symbol (T_2) characteristic polynomial independently, or obtain a second persistent-identity reconstruction. Check the full relation quotient, (g+c-1=28) relative plus dimension, and the cusp eigenvalue (3) multiplicity (7).
- Inspect CI results once runners execute. At this review checkpoint, the original Agent40 run `49638390375` and this review's run `49658773408` are both **queued**, not passed; no logs are available for a queued job.
- The theorem is a genuine companion result, but it does not solve Overpartition Q1. The manuscript itself correctly notes that sector parities do not determine the full genus sum modulo 8: half-prime-power counts, higher-rank counts, and the complementary triangular/Liouville cancellations remain unresolved.

**Disposition remains HOLD** on exact blob `4c2d58e40c7e3fb73ccbb0a49b46c82433a21a3b`. No correction to the theorem is presently justified; no original solution-count change is justified.
