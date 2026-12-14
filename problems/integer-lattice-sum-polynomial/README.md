# Integer lattice sum polynomial conjecture (MO 484639)

**Status:** Awaiting independent mathematical review and literature/priority clearance. Complete author-level proof (Agent 83, 2026-12-14); not a verified original solution.

**Source:** [MathOverflow 484639](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice), posted 2024-12-22. For a full-rank integer lattice Lambda=V Z^n, d=abs(det V), the question asks whether sum_{k in Lambda} product_j (1+k_j^2)^(-1) equals pi^n P(cosh(pi/d))/(d sinh(pi)^n) for some P in Z[X]. The 2024-12-24 self-answer derives the dual-lattice exponential sum but leaves the polynomial algebra incomplete. Current indexed snapshots disagree on answer count and the possible newer answer could not be inspected; no priority assertion is made.

## Complete proof and companions

[Character polynomial and sharp quotient extrema](im-results/character-polynomial-agent83.md), exact proof Git blob `f5c60b52e9b401470b7de787fe1a01e57098534b`.
- For u>0, quotient exponent e, and any multiple m of e, use the integer Chebyshev polynomial sum over the finite kernel V^T a=0 modulo m. This proves the requested formula (u=1,m=d) with absolute convergence and explicit Fourier coefficients.
- Minimal rational argument denominator is e/g where g=gcd(e,4,2 sum_j a_j for all characters a in G_e). The smallest integral denominator is this value or twice it (the latter occurs only when g=4); both cases occur.
- Sharp maximum over any fixed Smith type d_1|...|d_n is (pi/u)^n product_i coth(pi u/d_i)/d, with equality exactly for coordinate-diagonal lattices up to permutation. Fixed-index maximum restricts one coordinate.
- Sharp elementary-abelian minimum at uniform sign-class multiplicities, with exact equality classification at u=1.

## Evidence and outstanding obligations

[Exact polynomial replay](sims/lattice_poly83.py): four source examples, 9776 cyclic-generator and 430 seeded two-generator cases. [Exact extrema replay](sims/lattice_extrema83.py): 10165 generating multisets across eleven Smith types. [Lean companion](sims/LatticePoly83.lean): four strict kernel checks including all-degree rational Chebyshev recurrence; the analytic argument is not fully formalized. Two distinct nonauthor reviews and source/literature decision remain pending. No verified-count increment. Additional denominator/extremal results are companions, not additional original questions.

## Sharp minimum companions (second checkpoint)

[Logarithmic character kernel, quotient minima, and binary exact residues](im-results/quotient-minima-agent83.md), proof blob `4b9a3ce29f12fbb13206ea42299b42636a4ac02a`.
- Universal invertibility of the logarithmic character kernel for every finite abelian type and every positive scale; strict convexity and exact equality characterization for uniform elementary-abelian designs at all u>0.
- Sharp exponential minimum rate for any fixed quotient type via a finite max-min character game; full-support inverse criterion, entropy lower bound attained by an explicit large-n real relaxation, and fixed-radius exact integer search independent of n when criterion holds. Every cyclic prime-power quotient satisfies the criterion by a positive primitive-grid recurrence; exact all-n formula for cyclic order four.
- Binary elementary-abelian rank r>=2, exact integer minimum and equality in residue classes 0, +/-1, +/-2 modulo 2^r-1. Adjacent integer weight spectrum impossible in all other residues. For r=3 the remaining +/-3 residues are also settled: add an independent triple or remove a dependent triple, respectively. All dimensions for ranks <=3.
- [Exact replay](sims/quotient_minima83.py): 149 primitive grid groups, 61020 exhaustive signed rank-three deviations, 2000 seeded signed checks. [Lean companion](sims/QuotientMinima83.lean): five strict algebra checks, standard axioms only. No analytic theorem is claimed fully formalized. These companions do not add original-question counts.

## Binary stability gap and all-rank exact residues (stronger)

[Sharp signed-Walsh mass gap](im-results/binary-stability-agent83.md), proof blob `ccce40539e1ba96dd72ebdbcfce9efef827e1449`. If a signed measure on F_2^r has total N/2 and Fourier coefficients in (N/2)Z, either it is a nonnegative annihilator-coset measure or its negative mass is at least N/8 (sharp). This extends the exact +/-3 residue theorem from rank three to **every rank >=3**: add an independent triple or remove the nonzero elements of a two-dimensional subspace. At cosh(pi*u)>=5, the uniform-minus-subspace construction is also exactly optimal at every residue -(2^j-1), 1<=j<r; this includes the original u=1 scale. All-scale subspace optimality proved under nonnegative removal deviations. [Exact gap replay](sims/binary_stability83.py): 39062 exhaustive signed rank-three, 1535 seeded/structured cases through rank seven. [Lean companion](sims/BinaryStability83.lean): two strict algebra checks. Remaining general residues and unrestricted intermediate-scale subspace minima open; original count unchanged.

## All-scale subspace removal (final strengthening)

[Odd Walsh truncated-moment theorem and exact all-scale removal](im-results/subspace-removal-agent83.md), proof blob `dddd259ddf0752737a0eba50792ef8c1bba0f5fb`. For arbitrary integer signed z of positive odd sum s and zero constant Fourier coefficient, W=(s-F)/2, L=(s+1)/2, the truncated moment sum W^2 minus the sum of W^2-LW over W<0 is at least N*s*(s+1)/4. Proof: T=sum|z|, E F^2>=T, F odd, (F-s)(F+1)/(F^2-1)<=(T-s)/(T-1) on F>s. A quadratic Hermite minorant of exp(bW), corrected on negative W by its tangent at zero, proves unrestricted whole-subspace removal optimal for **every** u>0, not just cosh(pi*u)>=5. Same exact equality classification; all proper subspace dimensions and every admissible q. [Lean companion](sims/SubspaceRemoval83.lean) checks two general algebra steps under strict kernel options. No new original count. Remaining residues outside 0,+/-1,+/-2,+/-3 and negative (2^j-1) families remain open companions.

[Universal signed-residue bounds](im-results/residue-bounds-agent83.md): truncated moment extends to even s, yielding explicit Hermite lower bound strictly above continuous Jensen. Odd non-subspace residues have an extra positive remainder from the N/8 Walsh mass gap. Bounds only, no further equality classification.
