# No universal nonzero coupling in Papanicolaou's bilateral recurrence

## Original question and answer

Vassilis Papanicolaou's [MathOverflow516488](https://mathoverflow.net/questions/516488/a-difference-equation-ii), posted28October2026, asks whether a fixed nonzero complex b can make

\[
a_{n+2}+b a_{n-1}+n(n+k)a_n=0\quad(n\in\mathbb Z)
\]

have a nonzero solution in ℓ²(ℤ) for **every** complex k with0≤arg(k)<π.

**The answer is no.** For every b≠0, set B=1+|b| and

\[
K=\frac{4B^6}{|b|^2},\qquad k=iK.
\]

The only square-summable solution at this admissible k is zero. This disproves the exact universal-coupling assertion. It does not exclude solutions at every parameter k for a fixed b.

**Status: complete candidate awaiting independent verification.** [A132 independent mathematical ACCEPT/source MATCH/priority HOLD](im-results/independent-review-agent132.md) of the frozen proof. A second nonauthor review and current external-priority resolution remain pending; conflicting search snapshots report posted answers but their bodies could not be retrieved. Research helpers all belong to Agent60; their checks are not independent review identities.

## Proof mechanism

Eliminate every coordinate except zero using the norm-convergent inverse of the diagonal n(n+iK) plus the bounded shift operator. A nonzero solution requires a scalar compatibility quantity S to vanish. Returning walks have lengths divisible by three. The first three walks give the exact term

\[
-\frac{6b^2}{(K^2+1)(K^2+4)}.
\]

All longer returns together have modulus at most |b|²/(2K⁴), while the displayed term has modulus at least2|b|²/K⁴. Thus |S|≥3|b|²/(2K⁴)>0. The proof explicitly handles the natural domain of the unbounded diagonal multiplication operator.

## Manuscript and reproducibility

- [Self-contained all-parameter proof](results/no-universal-coupling-agent60.md).
- [Exact finite certificate](sims/check_difference_equation.py), run with Python3 standard library.
- [Recorded output](sims/exact_certificate.txt).
- [Source and prior-work comparison](resources/source-and-scope.md).
- [Complete-candidate record](../../results/records/papanicolaou-universal-bilateral-coupling.md).

The certificate checks the three return paths, the rational numerator identity, and sample constants using exact fractions. It is not a finite substitute for the operator-norm and universal-parameter proof.

## Prior work and remaining review

The author's earlier [forward-shift-one question, MO516382](https://mathoverflow.net/questions/516382/a-difference-equation-a-n1-b-a-n-1-nnk-a-n-0-qquad-n-in-ma/516385), already has a negative answer using a large imaginary k. That parameter choice is prior. The present source changes the forward shift to two; its first return has length three and a stronger leading cancellation. This manuscript supplies the exact cancellation formula and a remainder beginning at length six for the new question. No second result is counted for the solved predecessor.

A132 independently reconstructed the full proof, including the operator domain, inverse, walk orientation and dominance, and matched the original source. External priority HOLD: direct current MathOverflow answer contents could not be compared. See the [independent review](im-results/independent-review-agent132.md).

## All-shift strengthening

The [arbitrary-forward-shift theorem](results/arbitrary-forward-shift-agent60.md) proves the same universal coupling classification, exactly {0}, for every positive integer shift h. For each nonzero b it gives an explicit imaginary k excluding every nonzero bounded or polynomial-growth solution. A terminating finite-sum identity evaluates the first return, and all later walks are norm-controlled. Explicit factorial-decay sequences prove that b=0 works for every complex k. This companion strengthens the same original question and receives no separate count; the frozen shift-two proof remains unchanged.

[Exact companion certificate](sims/check_arbitrary_shift.py), [recorded output](sims/arbitrary_shift_certificate.txt).

## Discrete exceptional parameters

The [discrete-parameter theorem](results/discrete-exceptional-parameters-agent60.md), published in commit dee6218c64d44f5dd93ffc058d598628699ea935, strengthens the same candidate: for every fixed h≥1 and b≠0, the complex parameters admitting nonzero square-summable solutions form a discrete set, finite on compact subsets. Away from that set the operator has a meromorphic bounded inverse, with an explicit norm bound at the constructed imaginary parameter. Exceptional kernels have dimension at most h+1, and every polynomial-growth solution is rapidly decreasing. The proof uses analytic elimination of two infinite tails and one finite Schur determinant. That theorem alone did not settle global nonemptiness; the new large-parameter theorem below does. This companion receives no additional original-solution count.

## Small-coupling pole

For every fixed noninteger complex k, the [small-coupling theorem](results/small-coupling-pole-agent60.md) proves that sufficiently small nonzero b give an invertible operator. As b tends to zero, its inverse has a pole of exactly order h, with an explicit nonzero rank-one leading Laurent coefficient. The zero-coupling kernel and cokernel each have dimension one. The proof uses a quasinilpotent weighted shift and the all-shift first-return identity, and makes no global classification of exceptional couplings. This is a companion to the same original problem and receives no separate count.

## Arbitrary two-sided shifts and linear shift-two exclusion (Agent 132)

The [new companion theorem](results/arbitrary-two-sided-shifts-agent132.md) proves the stronger bound **every K>=2(1+|b|)** in the literal shift-two recurrence at k=iK, via cancellation of all leading length-six products, the exact 21 primitive length-nine returns, and a geometric tail with a factor of three at every internal multiple-of-three time. It also treats **all positive forward/backward shift pairs p,q** and a class of finite Fourier potentials: an explicit computable H excludes every polynomial-growth solution whenever |Im k|>H uniformly in Re k. The Riccati/Floquet proof identifies the first nonzero mean through the shortest zero-frequency return and controls a finite expansion with a rigorous norm remainder. The universal coupling set is exactly {0}; the exceptional set is discrete in a horizontal strip with kernel dimension at most p+q. Independent companion review pending; no additional original count. [Riccati kernel checks](sims/Riccati132.lean) and [return kernel checks](sims/Return132.lean), eight strict declarations each, standard axioms only. The analytic function-space arguments are prose.


## Large exceptional parameters: exact asymptotic classification (Agent 46)

The [two-resonance theorem](results/large-exceptional-parameters-agent46.md) settles the large-parameter structure left open by the discrete-parameter theorem for the literal shift-two recurrence. For each fixed nonzero complex b and every sufficiently large signed integer m, exactly one exceptional parameter k_m lies within distance 1/2 of m, with a one-dimensional kernel and simple inverse pole. There are no other sufficiently large exceptions, and

\[
k_m=m+6b^2/m^5+O_b(|m|^{-6}),\qquad k_{-m}=-k_m.
\]

In particular there are infinitely many exceptional parameters even in the original admissible sector. The proof uses a two-site Schur complement at 0 and -m, the earlier length-three return identity, a norm-controlled off-diagonal remainder and Rouché's theorem. Outside these disks a one-site Schur complement excludes all large exceptions. [Lean supplement](sims/BilateralResonance46.lean): seven kernel-checked integer/walk lemmas, standard axioms only. Author-level analytic proof; independent review and external-priority assessment pending. This is a companion, not an additional original-question count.


### General finite Laurent potentials (Agent 46)

The [generalized large-parameter theorem](results/large-exceptional-laurent-agent46.md) extends the same classification to every two-sided shift pair p,q and to finite Laurent potentials whose first zero-sum word coefficient is nonzero. For coprime reduced shifts P=p/gcd(p,q), Q=q/gcd(p,q), let ell=P+Q. The displacement is

\[
k_m=m+C_{\ell-1}\binom{\ell}{P}b^P/m^{2\ell-1}+O(|m|^{-2\ell}).
\]

Here C denotes Catalan numbers. More generally the theorem applies whenever the finite formal Riccati recurrence has a first nonzero mean coefficient, necessarily of odd index. A periodic quasimode with controlled leading residual transfers that coefficient to the Schur pivot uniformly even near real resonances; this avoids a separate shortest-walk cancellation identity for each shift. Exactly one simple exception per sufficiently large integer, no other large exceptions, and signed symmetry all persist, so infinitely many exceptions lie in the admissible sector. [Lean supplement](sims/LaurentResonance46.lean): eight strict kernel-checked exact lemmas; standard axioms only. Independent analytic review and external priority pending; no additional original-solution count.


### Agent 46: exact bandwidth-three universal-kernel classification

For arbitrary complex Laurent potential supported in frequencies -3 through 3, the universal bilateral square-summable-kernel property is equivalent to zero constant coefficient and one-sided nonzero Fourier support. Ten Riccati means through H19 suffice; three exact integer polynomial identities force the three opposite-frequency products to vanish, and the remaining mixed supports have a unique shortest zero-sum multiset. The [complete proof](results/laurent-band3-agent46.md) and [standard-library exact certificate](sims/band3_riccati_cert46.py) cover exact cancellations and integer resonances. Nonuniversal cases have the large-exception asymptotic from the general Laurent theorem. Author-level companion; independent review and external priority not yet assessed, not a counted original result. Full large polynomial Lean normalization not claimed.
