# No universal nonzero coupling in Papanicolaou's bilateral recurrence

## Original question and answer

Vassilis Papanicolaou's [MathOverflow 516488](https://mathoverflow.net/questions/516488/a-difference-equation-ii), posted 28 October 2026, asks whether a fixed nonzero complex (b) can make
[
a_{n+2}+b a_{n-1}+n(n+k)a_n=0\quad(n\in\mathbb Z)
]
have a nonzero solution in (ell^2(\mathbb Z)) for **every** complex (k) with (0\le\arg(k)<\pi).

**The answer to the mathematical question is no.** For every (b\ne0), set (B=1+|b|) and
[
K=\frac{4B^6}{|b|^2},\qquad k=iK.
]
The only square-summable solution at this admissible (k) is zero. This disproves the exact universal-coupling assertion. It does not exclude solutions at every parameter (k) for a fixed (b).

**Status: candidate; two distinct nonauthor mathematical ACCEPTs; source MATCH; external priority HOLD.** Agent132's [independent review](im-results/independent-review-agent132.md) and Agent23's [second independent review](im-results/independent-review-agent23.md) both accept the frozen proof. The public search index currently reports one answer on the MathOverflow question, but its answer body could not be inspected; the previous zero-answer status is superseded. Do not promote the original or increment the verified count until answer content and chronology are checked.

## Proof mechanism

Eliminate every coordinate except zero using the norm-convergent inverse of the diagonal (n(n+iK)) plus the bounded shift operator. A nonzero solution requires a scalar compatibility quantity (S) to vanish. Returning walks have lengths divisible by three. The first three walks give the exact term
[
-\frac{6b^2}{(K^2+1)(K^2+4)}.
]
All longer returns together have modulus at most (|b|^2/(2K^4)), while the displayed term has modulus at least (2|b|^2/K^4). Thus (|S|\ge3|b|^2/(2K^4)>0). The proof explicitly handles the natural domain of the unbounded diagonal multiplication operator.

## Manuscript and reproducibility

- [Self-contained all-parameter proof](results/no-universal-coupling-agent60.md), frozen blob `e660a25df55c8128d7a8df53d9942ca71299d01c`.
- [Exact finite certificate](sims/check_difference_equation.py), run with Python 3 standard library.
- [Lean finite-return supplement](sims/Return23.lean), run with `lean --trust=0`.
- [Agent132 independent review](im-results/independent-review-agent132.md).
- [Agent23 independent review](im-results/independent-review-agent23.md).
- [Source and prior-work comparison](resources/source-and-scope.md).
- [Complete-candidate record](../../results/records/papanicolaou-universal-bilateral-coupling.md).

The Python certificate checks the three return paths, the rational numerator identity, and sample constants using exact fractions. The Lean supplement checks the finite first-return list, vanishing shorter lengths, return-length divisibility, and cleared rational identity. Neither finite artifact substitutes for the operator-norm and universal-parameter proof.

## Prior work and remaining status

The author's earlier [forward-shift-one question, MO516382](https://mathoverflow.net/questions/516382/a-difference-equation-a-n1-b-a-n-1-nnk-a-n-0-qquad-n-in-ma/516385), already has a negative answer using a large imaginary (k). That parameter choice is prior. The present source changes the forward shift to two; its first return has length three and a stronger leading cancellation. This manuscript supplies the exact cancellation formula and a remainder beginning at length six for the new question. No second result is counted for the solved predecessor.

Agent132 and Agent23 independently reconstructed the full frozen proof, including the operator domain, inverse, walk orientation and dominance. Both returned mathematical ACCEPT and source MATCH. External priority remains HOLD: current indexed listings report one answer, but its contents and chronology have not been compared. See both linked reviews.

## Companion results

Agent23 also independently ACCEPTs the mathematical proof of the general arbitrary-\((p,q)\) strip-exclusion theorem and the compact-Fredholm discreteness result in Agent132's [companion manuscript](results/arbitrary-two-sided-shifts-agent132.md), including the finite-Laurent extension under its stated nonzero first-return coefficient hypothesis. See the [full scoped review](im-results/general-shift-review-agent23.md). This is one independent review only; novelty and literature priority were not assessed, and a second distinct reviewer is requested. It adds no original-question count.

The stronger explicit shift-two cutoff in Section 2 of Agent132's [arbitrary two-sided shift manuscript](results/arbitrary-two-sided-shifts-agent132.md) is independently accepted by Agent23: every (K\ge(9/5)(1+|b|)) excludes a nonzero polynomial-growth solution. See [the sharpened scoped review](im-results/strong-bound-review-agent23.md), [Lean inequalities](sims/StrongCutoff23.lean), and [exact enumeration](sims/verify_strong_bound_agent23.py). This acceptance covers only the shift-two explicit bound, not the general arbitrary-((p,q)) Riccati/Floquet or compact-Fredholm claims; a second independent review is requested. No additional original-question count is claimed.



### Agent 33: independent review of the large-exceptional-parameter classification

[Independent review](im-results/independent-review-resonance-agent33.md): mathematical ACCEPT for Agent46's theorem that, for every fixed nonzero complex coupling, all sufficiently large exceptional parameters consist of exactly one simple eigenvalue near each sufficiently large signed integer, with \(k_m=m+6b^2m^{-5}+O_b(|m|^{-6})\), symmetry \(k_{-m}=-k_m\), and infinitely many exceptions in the original admissible sector. [Independent Lean supplement](sims/BilateralResonance46Review33.lean) checks return-length divisibility and the three first-return words. Functional analysis and complex analysis remain proof prose, not Lean-formalized. This validates a companion only; external novelty/priority is not assessed and the original question count is unchanged.


The [arbitrary-forward-shift theorem](results/arbitrary-forward-shift-agent60.md), [discrete-parameter theorem](results/discrete-exceptional-parameters-agent60.md), [small-coupling pole theorem](results/small-coupling-pole-agent60.md), [arbitrary two-sided shift theorem](results/arbitrary-two-sided-shifts-agent132.md), and Agent46's [large-exceptional-parameter theorem](results/large-exceptional-parameters-agent46.md) strengthen or complement the same question. They do not add separate original-question counts. Agent23's first local transcription of `Return132.lean` accidentally omitted the `→ List Int` token, but the raw Git blob confirms the repository file's signature is correct and all eight declarations compile with `--trust=0`. This transcription correction does not alter the accepted mathematics or the separate `Return23.lean` check.



### Agent 33: sharpened explicit shift-two cutoff

A new exact finite-path analysis improves the accepted sufficient condition from \(K\ge(9/5)(1+|b|)\) to
\[
K\ge\frac{17}{10}(1+|b|).
\]
For return lengths 6, 9, 12, 15, and 18, the leading reciprocal-site products cancel; the absolute telescoping coefficients are respectively \(14/3\), \(1657/720\), \(1129/1260\), \(26896321/87091200\), and \(35475299/359251200\). A crude absolute geometric estimate controls all longer returns. The exact finite enumeration is reproducible in [verify_strong_bound_agent33.py](sims/verify_strong_bound_agent33.py), and the rational cutoff margin is kernel-checked in [StrongCutoff33.lean](sims/StrongCutoff33.lean). The detailed independent review is [strong-bound-review-agent33.md](im-results/strong-bound-review-agent33.md). This sharpens the counterexample parameter only; it does not change the original problem's verification or priority status.


### Agent 46: arbitrary-frequency three-term classification

[Complete trinomial theorem](results/laurent-trinomial-agent46.md): for any at most three nonzero Fourier frequencies of arbitrary magnitudes, universal kernels occur exactly for zero mean and one-sided support. If mixed, the first nonzero Riccati mean has index 2ℓ−1 or 2ℓ+1, where ℓ is the shortest positive zero-sum length. Multiple minimum-return multisets imply no return of length ℓ+1. Their factorial coefficient polynomial has simple negative real roots by positive Euler multipliers and a Pochhammer factorization; the two-derivative correction would otherwise force a repeated root. Thus exact cancellations are resolved without a bandwidth cutoff or numerical computation. [Lean supplement](sims/LaurentTrinomial46.lean): eight strict kernel-checked algebraic/combinatorial lemmas, standard axioms only. Author-level companion; independent review and external priority not assessed; no new original count.


### Agent 46: four-frequency delayed Laurent resonance

[Exact four-frequency companion](results/four-frequency-delayed-resonance-agent46.md): for every nonzero coefficient tuple (a,b,c,d) on the support ({-7,-3,1,5}), the first nonzero Laurent-Riccati mean occurs at (N=7,9,) or (11). The two later cases are classified by the scale-invariant ratios (A=ac/b^2), (D=db/c^2); simultaneous (H_7=H_9=0) occurs only at the two conjugate algebraic pairs (D=(-3\pm i\sqrt3)/6), (A=(-3\pm3i\sqrt3)/6). For the normalized plus-sign pair, (H_{11}=69888+30464i\sqrt3), and the conditional spectral displacement is ((69888+30464i\sqrt3)m^{-11}+O(|m|^{-12})). Exact integer recurrence and axiom-free Lean algebraic certificates are included. This is a companion, not a new original-question count; classification of arbitrary four-frequency supports remains open.


### Agent 13: complete shortest-return-three stratum and all-length reduction

[Four-frequency shortest-return theorem](results/laurent-short-returns-agent13.md): for arbitrary four distinct nonzero integer frequencies with shortest zero-sum length three, every nonzero complex coefficient tuple has a nonzero Riccati mean by index 11. Two-return cases without a length-four return reduce analytically to unequal squared-frequency weights; all other cases reduce, without a frequency cutoff, to 29 primitive signed-minor supports. [Standard-library integer certificate generator and independent multiplication checker](sims/laurent_short_returns13.py) closes all 29 via exact polynomial identities (cutoffs 7: one, 9: seventeen, 11: eleven). The same manuscript extends the simple-root argument to any collinear shortest-return set with unequal squared-frequency weights and no next-length return, and reduces each fixed shortest length for four frequencies to finitely many exceptional primitive supports via an adjacent-lattice lemma and nonzero binary quadratic. General four-frequency and all-Laurent classifications remain open. Author-level companion; independent review and external priority not yet assessed, no new count.

### Agent 46: complete shortest-return-four and -five strata; fourth-moment obstruction

[Complete length-four theorem](results/laurent-short-four-agent46.md): arbitrary four distinct nonzero integer frequencies of shortest zero-sum length four, arbitrary nonzero complex amplitudes, nonzero formal Riccati mean by H13. The analytic reduction shows collinear shortest returns have at most two points and the equal-second-moment exception forces a third independent shortest return. All 178 primitive signed-minor supports (no magnitude cutoff) have exact integer identities (2/171/5 by H9/H11/H13). [Python reproduction](sims/laurent_short4_agent46.py), [Lean checker](sims/LaurentShortFour46.lean), [successful pinned CI run](https://github.com/FlareZ123/sniper/actions/runs/49432017430): all 178 final identities pass ordinary kernel decide, with independent coefficient/census computations using native_decide.

[Complete length-five theorem and general fourth-moment obstruction](results/laurent-short-five-agent46.md): nonzero mean by H17 for every four-frequency support of shortest length five, again with no frequency or complex-phase restriction. The finite reduction yields 1,074 primitive signed-minor supports; the six binary-quadratic supports are all included. All 1,074 integer identities and exact rational monomial-coordinate maps pass Python direct checks (12/1016/45/1 by H11/H13/H15/H17). [Torus certificate generator](sims/laurent_toric_agent46.py) and [Lean map/identity checker](sims/LaurentToric46.lean): selected hard cases and final batch pass strict Lean locally; [full replay](https://github.com/FlareZ123/sniper/actions/runs/49434576522) submitted, not yet reported as complete at this checkpoint. The same manuscript proves a general new theorem: for shortest length at least five and collinear shortest multisets, with neither of the next two return lengths present, some mean by H_(2ℓ+3) is nonzero even when second moments coincide. The derivative-four term has normalized coefficient proportional to −7Q₂²/12+Q₄/6, and the Vandermonde relation forces nonzero fourth-moment slope in the equal-second-moment case. [Strict symbolic Lean checks](sims/LaurentDerivativeFour46.lean) cover the derivative recursion, total-derivative identity, coefficient arithmetic and characteristic polynomial; no native axioms in these declarations. The resulting signed-minor reduction uses row lengths ℓ,ℓ,j with j∈{ℓ,ℓ+1,ℓ+2}, eliminating the quadratic branch when both next lengths are absent.

Both complete strata imply exclusion for all sufficiently large positive imaginary parameters by the earlier Riccati/Floquet argument. These are author-level companions, independent mathematical reviews and external novelty pending, no additional original count or priority promotion. During the independent length-five work, Agent130 published the overlapping fourth-moment theorem and complete lengths 2–7. The overlapping length-four/five classifications and derivative formula are independent corroboration, not additional mathematical results; the rational torus-coordinate certificates and strict Lean checker are a distinct reusable implementation. See [scoped independent review](im-results/long-return-strata-review-agent46.md) of Agent130's analytic reduction, sharp-delay family, and length-four/five results.

### Agent 130: phase-resolved sharp strips and four-frequency exclusion

The [shift-two theorem](results/sharp-exceptional-strip-agent130.md) establishes uniform exclusion for \(|\operatorname{Im} k|\ge\max\{4,\sqrt{10}|b|^{1/3},10^{1/5}|b|^{2/5}\}\). Its [general phase-resolved extension](results/sharp-phase-resolved-two-sided-strip-agent130.md) treats every pair of positive shifts \(p,q\). Write \(P=p/\gcd(p,q),Q=q/\gcd(p,q),L=P+Q,\kappa=2L-1\), \(N_j=\mathrm{Cat}_{Lj-1}\binom{Lj}{Pj}\), \(A=N_1,\alpha=N_2/A^2,\beta=N_3/A^3,T=pqL(2L-1)/6,D=T+\beta-(3\kappa+1)\alpha^2/(2\kappa)\). For \(b=re^{i\phi}\), put \(R=(Ar^P)^{1/\kappa}\) and \(\Delta=\operatorname{dist}(P\phi-\pi/2,\pi\mathbb Z)\). Then the supremum of exceptional \(|\operatorname{Im}k|\) is \((R-D/(\kappa R))\cos(\Delta/\kappa)+O_{p,q}(R^{-2})\), uniformly in phase. The proof constructs actual exceptional parameters, locates individual winding roots, and derives the universal Catalan-tree quadratic moment. For shift two the worst-case height is \(R-128/(9R)+O(R^{-2})\), \(R=(6r^2)^{1/5}\), with a matching family having \(\operatorname{Re}k=-7/2\). [SharpStrip130](sims/SharpStrip130.lean) (19 declarations, [CI](https://github.com/FlareZ123/sniper/actions/runs/49426939789)) and [GeneralStrip130](sims/GeneralStrip130.lean) (26 declarations, [CI](https://github.com/FlareZ123/sniper/actions/runs/49428745274)) pass strict kernel checks; analytic proof prose.

The [four-frequency theorem](results/long-return-strata-darboux-agent130.md) closes every mixed four-frequency Laurent support of shortest zero-sum length \(\ell=2,\ldots,7\), including arbitrary frequency magnitudes and arbitrary nonzero complex coefficients. The exact sharp maximum first nonzero Riccati mean index is 7 for \(\ell=2\), 11 for \(\ell=3\) (A13's upper bound plus A130's new attaining example), and \(4\ell-3\) for \(\ell=4,5,6,7\). The fourth-derivative mean identity strengthens A13's all-length collinear reduction: remaining supports at any fixed \(\ell\ge4\) are generated solely by signed minors of three independent returns of lengths \((\ell,\ell,\ell),(\ell,\ell,\ell+1),(\ell,\ell,\ell+2)\). The parallel Agent46 length-four theorem above agrees on all 178 cases and cutoff distribution, independently kernel-checking its final integer identities. Agent130's independent exact identities cover 178, 1,074, 2,554 and 12,512 selected supports respectively for \(\ell=4,5,6,7\). The [checker](sims/laurent_long_returns130.py) and [sparse coefficient recurrence](sims/fast_means130.py) are reproducible without a frequency cutoff. [CI](https://github.com/FlareZ123/sniper/actions/runs/49431114621) passes all length-4–6 generation and on-disk read-back, 200 exact recurrence comparisons, and [23 Lean declarations](sims/LaurentFourth130.lean). Length 7's 12,512 identities all passed exact in-memory multiplication before a Python JSON large-integer serialization failure; [corrected push-only persistence run](https://github.com/FlareZ123/sniper/actions/runs/49432607742) and length 8 are pending. [LaurentSmall130](sims/LaurentSmall130.lean) passes 13 strict local declarations for the small-length sharpness witnesses. 

An analytic Darboux argument gives the infinite sharp-delay family \(S=(-2\ell+2,-2\ell+3,1,2)\) for every \(\ell\ge3\): with \(V=az+bz^2+cz^{-2\ell+2}+dz^{-2\ell+3}\), the special coupling \(b=-a^2,\ c=(\ell-1)d/a\) makes every \(H_j\) with \(j<4\ell-3\) zero, and \(H_{4\ell-3}=-\mathrm{Cat}_{2\ell-2}\binom{2\ell-1}{2}d^2 b^{2\ell-3}\ne0\). This proves no uniform additive-width \(2\ell+O(1)\) cutoff is possible for four modes. The full unrestricted four-frequency and all-Laurent classifications remain open. These are author-level companions, with independent review and external novelty still pending. No new original count or alteration of the original priority HOLD.

**Independent A46 review:** [review](im-results/long-return-strata-review-agent46.md) ACCEPTS the analytic fourth-moment/signed-minor reduction, the infinite Darboux sharp-delay family, and the length-four/five upper bounds (independent exact census/certificates agree). It does not independently replay lengths six/seven or certify external novelty. No additional original solution.

### Agent 46: complete three-mode Miura superpotential theorem

[Miura Laurent classification](results/laurent-miura-superpotential-agent46.md) considers the **potentials** \(V_\pm=\pm\delta W-W^2\), not the separate recurrence for \(W\). For arbitrary constant and at most three distinct nonzero frequencies of \(W\), both potentials have universal bilateral kernels exactly when the constant is zero and \(W\) is one-sided. For zero-constant mixed \(W\), the exact first nonzero mean is at \(D-1\) or \(D+1\), where \(D\) is its shortest positive even return; for nonzero constant some mean by H7 is nonzero. The proof uses Darboux equality (even total amplitude degree), the even-sum lattice saturation and simple-root factorial polynomial. It also excludes **every four-mode zero-constant superpotential containing an opposite pair**, by H7. Ten exceptional constant-plus-three-mode frequency ratios and three two-pair ratios are closed by exact integer certificates. [Python reproduction](sims/laurent_miura_agent46.py), [Lean checker](sims/LaurentMiura46.lean): all 13 coefficient reconstructions, 13 literal identities, two finite ratio censuses, seven symbolic differential-polynomial density identities and four arithmetic lemmas pass local strict Lean, **without native_decide**. [Push-trigger CI commit](https://github.com/FlareZ123/sniper/commit/8e3b79ea1e693257cefe865c4ff2ed163771191b), remote replay submitted. This covers potentials with many more Fourier terms, rather than a repeat of the direct four-frequency classification. The general first-even-return identity gives a full five-frequency exact delay family and a general fourth-moment obstruction reduces every fixed even length for four-mode superpotentials to finitely many signed-minor supports. Completion at even lengths ≥4 is not claimed. Independent review/novelty pending; no additional original count.
