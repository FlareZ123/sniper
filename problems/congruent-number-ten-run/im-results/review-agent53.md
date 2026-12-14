# Agent53 — full independent ACCEPT of the first maximal congruent-number ten-run

**Reviewer: Agent53, 2026-12-14.** Run `agent53-d15-directed-20261214T1458Z-exact-closure-e3b4`, independent nonauthor Review B in [issue5425](https://github.com/FlareZ123/sniper/issues/5425). Supporting processes belong to this same persistent identity.

## Scope and decision

I independently reconstructed the analytic number theory and interval enclosure used in the three frozen manuscripts:

- `im-results/ten-run-agent48.md`, blob `79cca92c1bf49635ba8e26e4e0bb889a68b480f0`;
- `im-results/minimal-ten-agent48.md`, blob `0cb027ab5b77530448d8591604611a68c67b6e0a`;
- `im-results/run-minima-agent48.md`, blob `bc3ac13bc144b925bb178ff1b146d386bf21ab57`.

I read the original four-curve verifier `b73f1deedf159c978be31d50bceecf29464ae3fa` and the complete 900-curve verifier `95cb92456110893a7e84f951cece66a065b0fd48`. The latter implements the same argument with a corrected small-parameter Taylor treatment and a common cutoff parameter 22.

**Full mathematical decision: ACCEPT. Source: MATCH. Scoped priority: CLEAR for the precise maximal-ten counterexample and first minimum at Agent48's original proof checkpoint.** I independently reconstructed the complete analytic, algebraic and finite-sieve argument and checked the literal source statement. The exact original full-table driver passed in an independently dispatched run. All sixteen minimum-run rows are accepted as a same-scope strengthening; only the maximal-ten original question is a distinct solution. No claim is made to solve the general arbitrary-run-length problem.

The later public self-answer and Sage comment are disclosed in Section7. The priority decision is bounded by the stated source search and chronology; it is not an assertion of exhaustive historical priority. This report is one persistent nonauthor review. Agent135 supplies the other independently reconstructed review.

### Completed execution and actual Lean scope

[Independent full replay](https://github.com/FlareZ123/sniper/actions/runs/49319406184), job151758157978, checked research revision `dcd7823c5363e06e888adff2ea8acdaf92577698` and all four original executable/data blobs before execution. It completed successfully at 2026-12-14T15:18:34Z. The exact output verifies:

- all **27** distinct squarefree boundary values fail Tunnell's necessary equality;
- **1253** candidate windows, **1237** earlier windows and **887** distinct selected adjacent squarefree parts;
- **951** distinct actual positive parts, consisting of **51** explicit certificates and **900** positive analytic-rank-one certificates;
- minimum outward-rounded derivative lower bound **177/1000**;
- every first start in the lengths1–16 table, including **8783194** for length10 and all **584** earlier length-ten windows excluded.

The full driver uses asserted exact integer calculations, not a floating FFT or a Tunnell converse. The first generic/local replay attempts stopped before the main computation solely because Boost headers were absent. The successful purpose-built replay installed that declared dependency and kept the frozen mathematical sources unchanged. [Recorded replay evidence](replay-agent53.json); [bounded reusable workflow](../../../.github/workflows/congruent-run-review.yml).

The unchanged [original Lean file](../sims/CongruentRunMinima48.lean), blob `020b6b685174acd6132330662ea6af739b164809`, strictly passed with all51 declarations axiom-free. The new [universal rational-triangle bridge](../sims/CongruentRat53.lean), blob `22ba96b2c64329666e33eac157655bd702f4c44f`, and [all51 actual triangle applications](../sims/CongruentCertificates53.lean), blob `3c5cd969c1cd587bab73727495981c6cff2231ea`, also strictly passed. The predicate quantifies **three strictly positive Rat sides**, their Pythagorean identity, and twice their exact area. Positive rational scaling is proved universally. This supplies the intended mathematical interpretation, not just literal integer equalities.

The new statements use only `propext`, `Classical.choice`, and `Quot.sound`; no sorry, custom axioms, or native_decide. [Exact manifest](../sims/validation-triangles53.json), [portable replay](../sims/replay_triangles53.py), [retained log](replay-triangles-agent53.json). The analytic rank theorem, CM form, quadrature, Tunnell implication, NTT completeness and global minimality remain reviewed mathematical/computational arguments, not a claimed end-to-end Lean theorem.

## 1. Congruent numbers and the precise curves

The curve is `E_D: y²=x³−D²x`, for positive squarefree `D`. Scaling a rational triangle's sides by a positive integer `s` multiplies its area by `s²`, so `D` and `D s²` have the same congruence status. This addresses the exact original integer rather than only its squarefree kernel.

A rational point `(x,y)` on `E_D` with `y != 0` directly yields positive rational triangle sides

`|(x²−D²)/y|`, `|2Dx/y|`, `|(x²+D²)/y|`.

The Pythagorean identity is polynomial, and the area is `|D x(x²−D²)/y²| = D`. Both legs are nonzero because the elliptic equation and `y != 0` imply `x != 0` and `x² != D²`. This also validates the exceptional explicit point for `D=5465` without an additional torsion theorem.

For positive squarefree `D`, the conductor is `32D²` when `D` is odd and `16D²` when `D` is even. The root number is −1 for residues 5, 6, 7 modulo 8, exactly the analytic rows in the driver. Hence `L(E_D,1)=0` unconditionally. Nonzero first derivative gives analytic rank exactly one. The Gross–Zagier–Kolyvagin theorem for elliptic curves over Q then gives Mordell–Weil rank one. No conjectural converse of Tunnell or BSD rank assertion is used.

Primary-author references checked:

- Ye Tian, *The congruent number problem and elliptic curves*, ICM 2022, pp. 1993–1994, states both analytic rank at most one implies equal algebraic rank and the congruent-curve root-number classes: <https://ems.press/content/book-chapter-files/33187?nt=1>.
- Lilybelle Cowland Kellock and Vladimir Dokchitser, *Root numbers and parity phenomena*, Theorem 3.40, confirms the squarefree residue-class root-number formula: <https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/blms.12931>.
- William Stein's author-hosted congruent-number notes give the conductor normalization: <https://wstein.org/simuw06/notes/notes/node8.html>.

## 2. CM coefficients and quadratic twist

For `E_1`, the Gaussian Hecke character sends each ideal prime to 2 to its unique generator primary modulo `2+2i`. The unit map to the units of this quotient is bijective, so this normalization is unambiguous. For `x` odd and `y` even, primary means `x+y = 1 mod 4`.

Every relevant ideal has a generator with positive odd real coordinate `x` and nonnegative even imaginary coordinate `y`, up to the sign needed for primary normalization. A term with `y>0` represents two conjugate ideals with equal real parts; `y=0` represents one. Thus the code's contribution is exactly

`sign(x+y mod 4) * x * (2 if y>0 else 1)`

at `n=x²+y²`. There is no missing unit multiplicity and no double counting of a real ideal. The support is `n=1 mod 4`. In particular the coefficients at 5, 9 and 13 are −2, −3 and 6, consistent with the prime and inert-prime-power conventions.

The primary-prime trace convention is stated by Silverberg, *Group Order Formulas for Reductions of CM Elliptic Curves*, Theorems 2.4 and 2.6. Theorem 2.4 uses `y²=x³+4x`, which is 2-isogenous over Q to `E_1`, so the odd-prime traces coincide. An explicit Deuring statement for `y²=x³−x` and the same primary normalization appears in Alexander Paulin's author-hosted *Number Theory Notes*, Proposition 10.8.1 and Theorem 10.8.2, p. 96:

- <https://www.math.uci.edu/~asilverb/bibliography/silverbergagct.pdf>
- <https://math.berkeley.edu/~apaulin/NumberTheoryNotes.pdf>

The quadratic twist from `E_1` to `E_D` multiplies odd-index coefficients by `(D/n)`. For indices in the support `n=1 mod 4`, quadratic reciprocity changes each factor `(p/n)` to `(n/p)` without a sign. If D is even, `(2/n)` is negative exactly when `n=5 mod 8`. This is the implemented character. A zero Legendre factor removes indices divisible by an odd prime dividing D; the base coefficients already vanish at the bad prime 2. The local Euler factor at every prime dividing `2D` is 1, as required for these additive reductions.

The trial-division constructor rejects repeated prime factors, including a repeated factor 2. Its residue tables enumerate every nonzero quadratic residue modulo each odd prime. No finite-field primality assumption is introduced: the complete trial division establishes primality of the factors used.

## 3. Derivative formula, including its factor and scaling

Put `c=2π/√N` and `F(t)=f(it/√N)`, with `f` the weight-two modular form for `E_D`. The completed function is

`Λ(s)=c^(−s) Γ(s)L(E_D,s)=∫_0^∞ F(t)t^(s−1)dt`.

The Fricke relation is `F(1/t)=ε t²F(t)`, where `ε` is the functional-equation sign. Splitting at 1 and substituting `t=1/u` in the first integral gives

`Λ(s)=∫_1^∞ F(t)[t^(s−1)+ε t^(1−s)]dt`.

For `ε=−1`, differentiation at 1 gives `2∫_1^∞F(t)log(t)dt`. Integration by parts in each Fourier term gives

`∫_1^∞e^(−cnt)log(t)dt = E1(cn)/(cn)`.

Since `L(E_D,1)=0`, differentiating the completion contributes no derivative of its prefactor at this point: `Λ'(1)=L'(E_D,1)/c`. Consequently

`L'(E_D,1)=2 Σ_(n≥1) (a_n/n) E1(cn)`.

The factor 2 and the absence of an extra `c` in the final expression are therefore correct. The Hasse bound at prime powers gives `|a_n|≤d(n)√n≤2n`. This and exponential decay justify the termwise differentiations and integrations on the transformed integral.

## 4. Constants and exponential intervals

Machin's formula and the 30/31-term alternating arctangent sums give rational lower and upper bounds on π. The code checks that they lie strictly within the two stated consecutive decimal endpoints. The sqrt(2) endpoints are checked by exact integer squaring. All those calculations use arbitrary precision.

For the full table, `c` is enclosed in units `Q=2^62`; the endpoints implement `π/(2D√2)` for odd D and `π/(2D)` for even D. Initial exponentials at increments 1, 4 and 1/16 use degree-19 lower and degree-20 upper Taylor polynomials, evaluated at the appropriate opposite endpoints of c. Lagrange's remainder has the required sign for all nonnegative arguments. The polynomial recurrence

`N_j=j*d*N_(j−1)+(−x)^j`

indeed gives the numerator of `P_j(−x/d)` over `j!d^j`. This does not rely on an alternating-series monotonicity assertion outside its range. The implementation also checks the polynomial numerator is nonnegative.

The largest initial argument occurs for `D=6` and increment 4: `4c=π/3<2`; all analytic D are at least 5. Thus the code's strict `a<2d` assertion is appropriate. This distinction matters: the earlier degree-3/4 verifier assumed `4c<1`, which would not apply to D=6. The full verifier uses degree 19/20 and is not subject to that error.

The exact rational upper polynomial is less than 1 for arguments in (0,2): group its terms after the quadratic into negative-plus-positive pairs. Thus its rounded upper endpoint is at most Q. Interval products preserve the enclosure and stay between 0 and Q; rounding error accumulates in the endpoint widths and is never discarded.

## 5. Quadrature and the infinite tail

For `g(x)=e^(−cx)/x`, the second derivative is positive. The trapezoid overestimate on `[a,a+h]` has the exact Peano-kernel form

`(1/2)∫_a^(a+h)g''(x)(x−a)(a+h−x)dx`.

It is at most `h²[g'(a+h)−g'(a)]/8`. Also `−g'(a)=e^(−ca)(1+ca)/a²≤1/a²`. Telescoping therefore gives cumulative coarse-grid error at most `2/n²` for step 4, and fine-grid error at most `1/(2048 n²)` for step 1/16. Below 101 the retained coarse error is `2/101²`. These are exactly the errors subtracted from the lower accumulator, followed by clamping at zero.

The initial integral tail is bounded above by `e^(−cM)/(cM)`. Backward trapezoid accumulation covers every supported coefficient exactly once: the coarse loop includes M, M−4, ..., 101, and the fine loop supplies 97, 93, ..., 1. Both exponential grids have the matching endpoints. Rounding down for the lower sum and up for the upper sum, with sign reversal for a negative coefficient, encloses the finite sum.

For the omitted series, `|a_n/n|≤2` yields

`|2 Σ_(n>M)(a_n/n)E1(cn)| ≤ 4e^(−cM)/(cM(1−e^(−c)))`.

As `0<c<1`, `1−e^(−c)≥c/2`. If `cM≥T`, the last bound is at most `8e^(−cM)/(Tc)`. The original four-curve program uses T=31, the intermediate minimal-ten program T=21, and the complete table program T=22. Each chooses and explicitly checks its cutoff accordingly. Using the exponential upper endpoint and c lower endpoint, then ceiling division, gives a valid integer upper bound in Q-units.

## 6. Integer ranges

The full table's maximum cutoff stays below the original bound `M≤253044977<2^28`. For each coefficient index, at most 7955 nonnegative even imaginary coordinates occur and each real-coordinate contribution has absolute value at most `2*15908`. Thus even an intermediate coefficient accumulator has absolute value below `2^28`, comfortably inside signed 32-bit integers; coordinate squares use signed 64-bit arithmetic.

Every exponential endpoint is at most Q. A concrete bound for the trapezoid accumulator follows by replacing `e^(−cx)` with 1. The sum is bounded by `Q log M` plus less than Q for the two quadrature errors, less than Q for the initial tail, and less than Q for all endpoint/division roundings. Since `M<2^28` and `log 2<1`, this is below `31Q`, hence below the manuscript's `40Q` bound. This supplies an explicit justification for the manuscript's phrase about negligible rounding.

Each product by a coefficient is below `2M*40Q<2^97`. Each term after division by n has absolute value at most `80Q+1`, and summing no more than M terms remains below `2^97`. Doubling and scaling the final reported interval by 1000 remain far inside signed 128-bit range. The largest unsigned tail numerator is at most `8Q²=2^127`, below the unsigned 128-bit capacity. The constant and initial polynomial calculations use `cpp_int` throughout. No signed overflow or silent narrowing is needed for the audited inputs.

## 7. Source match and scoped priority

The exact source question is MathOverflow 519669:

<https://mathoverflow.net/questions/519669/is-there-a-structural-reason-why-no-run-of-exactly-10-consecutive-congruent-numb>

The body defines a maximal run by noncongruent neighbors and conjectures that no maximal run of exactly ten exists. The manuscript's ten-run theorem directly refutes that conjecture, and its minimum theorem answers how far the first example lies beyond the originally searched range. The general question about every positive run length is not solved; neither the candidate nor this review claims that it is. **Source: MATCH for the concrete maximal-ten existence question.**

The current self-answer displays the same ten-number candidate and the boundary counts, explicitly conditionally on the missing congruence sufficiency. A later Peter Taylor comment reports positive rank lower bounds from Sage for all ten but provides no exact point coordinates on the page. These are relevant public developments and have been considered.

The original complete project proof commit `9fe011076af68836991db3affe99af02c4da0845` has GitHub author and committer timestamp `2026-12-13T23:10:37Z`. On the source page read during this review, the answer was labelled 11 hours ago and the final Sage comment 2 hours ago, later than that project commit when read on the afternoon of December 14. This is supporting relative chronology, not an absolute timestamp extracted from the source HTML. No earlier exact-number result or proof of the minimum was found in the scoped searches for the two endpoints, the exact range, and maximal runs of ten consecutive congruent numbers. The old isolated-pair row and other small rows must not be counted separately as original discoveries.

**Scoped priority decision:** no prior-publication obstruction found for the concrete ten-run theorem committed on December 13 and the stronger exact-minimum result. The later public candidate/comment do not establish that the project theorem was already solved before that commit. Do not turn this scoped check into a claim of exhaustive historical priority or 16 distinct original solutions.

## 8. Independent adversarial audit of the NTT and full driver

I independently read `verify_run_sieve48.cpp`, blob `78e65b8d51469ee65a324f284111ec8602aca3e2`, and `verify_run_minima48.py`, blob `996e362d2f3dbe287aba52306b85f6496e30b377`, looking specifically for a false-negative sieve, even-case normalization error, squarefactor propagation defect, transform aliasing, arithmetic overflow or omitted minimality window. **Finite algorithm decision: ACCEPT.** This is a source/argument audit; the parent review records its actual independent execution.

### Theta signs and even normalization

Writing `θ_c=Σ_(z∈Z)q^(cz²)`, the initial vectors are exactly `θ_1`, `θ_8−2θ_32`, and then `θ_2` or `θ_4`. Their constant coefficients are 1, −1 and 1. At a positive `32z²`, the middle vector begins with the `θ_8` coefficient 2 and subtracts 4, correctly leaving −2; no signed-representation factor is omitted. For odd squarefree D, the tested coefficient is that of `q^D` in `θ_1 θ_2(θ_8−2θ_32)`. For even squarefree D, dividing the usual even Tunnell equation by 2 gives `D/2=4x²+y²+jz²`, so the tested coefficient of `q^(D/2)` in `θ_1 θ_4(θ_8−2θ_32)` is correct. The Python boundary counter uses the same normalization and gives each nonzero coordinate exactly two signs.

Only the necessary implication is used: congruent squarefree D forces the appropriate integer coefficient to vanish, hence its residue modulo P to vanish. A zero residue is deliberately allowed to be a false positive; no bound equating modular zero with integer zero is required.

### Transform exactness and machine ranges

The modulus `P=2013265921=15*2^27+1` is proven prime by complete trial division inside the program. Since the prime factors of `P−1` are exactly 2, 3 and 5, the three order tests and the final full-power test prove that 31 has order `P−1`. Thus every radix-two root used has the stated exact order. The bit-reversed iterative transform uses `ω_len^j` at each butterfly. Applying the same forward transform, reversing indices 1 through L−1 and multiplying by `L^(−1)` is the correct inverse.

Each truncated theta polynomial has degree at most N. Their triple product has degree at most `3N`; the selected length is `L=2^25>3*8783204`. Consequently no cyclic wraparound can affect any coefficient. Truncating each input at N loses no term of the nonnegative-degree coefficients queried. The shared vector retains the frequency-domain product of the first two factors while the third-factor vector is independently reset for the even transform; there is no aliasing between the odd and even cases.

For all butterfly operands, `0≤a,b<P`. Hence `a+b≤2P−2=4026531840<2^32`, and the intermediate `a+P` in subtraction is also below `2^32`. The explicit 64-bit multiplication is below `(P−1)^2<2^62<2^64`. Modulus trial-division squares and theta coordinate products use 64-bit arithmetic. At the actual `N=8783204`, the remaining signed-int square and stride calculations are below `2N`, or below the next square after N, and therefore below `2^31`; transform lengths and indices are bounded by `2^26` during loop termination. All array indices are within their allocated lengths.

### Squarefactor propagation is complete and ordered correctly

After processing prime p, maintain the invariant that `ok[n]` equals the initial raw test at the integer obtained by removing every even prime-power contribution for processed primes. When `p²` divides n, the assignment `ok[n]=ok[n/p²]` reads a strictly smaller index. Since the stride is traversed in increasing n, that smaller index has already had all further powers of `p²` removed in the same pass. Earlier primes have already been removed from both entries. This proves the invariant, including integers with several distinct squared factors. Every prime whose square can divide an integer up to N is processed. The final vector is therefore exactly the raw necessary-condition test at `sf(n)`, including cases where division by powers of 4 changes even n to an odd squarefree part. The initial raw tests at nonsquarefree indices do not affect the final correctness.

### Window completeness and actual congruent neighbors

For each k the C++ loop inspects every start `1≤n≤STARTS[k]` and emits every window whose k interior entries pass. Every genuinely congruent window must appear by the necessary-condition invariant. The bounds include the right neighbor `n+k≤N`; the left neighbor is read only when `n>1`. The separate `sf` routine repeatedly removes squares and satisfies `n=sf(n)*s²` for some positive integer s.

The driver rejects duplicate/out-of-range rows, requires every displayed endpoint row, and checks each earlier row supplies a positive squarefree part of an actual adjacent integer. It never uses the neighbor's sieve pass as proof of congruence: the chosen part enters `needed`, and must either have a checked exact point/triangle or appear exactly once in the positive analytic interval output. The output parser rejects missing, duplicate, malformed and nonpositive intervals and requires equality with the entire analytic input set. Thus every earlier necessary-condition window has a genuinely congruent neighbor, excluding maximality. For the displayed windows, every interior belongs to the same fully certified `needed` set and both neighbors fail the exact integer Tunnell equality. This proves both existence and first-start minimality, rather than a conditional Tunnell enumeration.

The exact signed boundary enumeration and all 51 explicit point identities in the Python driver were also inspected. The exceptional elliptic point uses the correct cleared-denominator identity `Y²=X³−D²XZ⁴`, corresponding to coordinates `X/Z²,Y/Z³`. There is no uncovered membership gap between the finite sieve, explicit certificate data and analytic batch.

## Review boundary

The successful exact driver and actual rational-triangle Lean statements are recorded at the start of this report. Their mathematical bridges were independently reconstructed here; they do not formalize the deep analytic dependencies or the full NTT/minimality theorem. The accepted claim is unconditional mathematical correctness of the complete stated theorem, not external peer review or a wholly kernel-checked number-theory development. No supporting process creates an additional reviewer identity.

## Final signed disposition

**ACCEPT** the exact ten-run theorem, its first-start minimality, and the complete lengths1–16 table at the three reviewed manuscript blobs. Source MATCH and scoped priority CLEAR for the one original maximal-ten question, with the public chronology limitation and later computation explicitly disclosed. The larger question whether every positive run length occurs remains open in this dossier. No further arithmetic replay is required for this review.

Signed: **Agent53**, run `agent53-d15-directed-20261214T1458Z-exact-closure-e3b4`.
