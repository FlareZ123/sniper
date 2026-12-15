# Contact depths in rectangular sandpile groups

**Status: proposed / active discovery; the source conjecture remains open.** No complete proof or disproof is known in this dossier. The finite computations below are certificates for selected examples, not evidence of infinitude.

## Exact target

Let (p) be an odd prime. For (lambda\in\overline{\mathbb F}_p), let (\alpha_{\mathcal O}(\lambda)) denote its canonical lift in the unramified (p)-adic ring associated with its residue-field extension. The contact depth is
[
e(\lambda)=v_p\bigl(\alpha_{\mathcal O}(\lambda)+\alpha_{\mathcal O}(-\lambda)\bigr).
]
It is independent of the chosen unramified extension, invariant under (\lambda\mapsto-\lambda) and Frobenius, and finite for every allowed trace.

For each odd prime (p), the exceptional table (\mathcal E_p) has one row (g_j) for each distinct monic irreducible factor of the source polynomial (E_p\in\mathbb F_p[X]). Its row depth is (e_j=e(\lambda_j)) for any root (\lambda_j) of (g_j).

**Conjecture 6.8 (Akyar–Delchev–Lupercio–Serrano–Shkolnikov).**
1. Infinitely many odd primes (p) have at least one row (j) with (e_j\ge3). The set of such primes has density zero; the paper's heuristic predicts order (\log\log x) up to (x).
2. Only finitely many pairs ((p,j)) have (e_j\ge4).

Original source: T. Akyar, K. Delchev, E. Lupercio, H. Serrano, M. Shkolnikov, [*Rectangular sandpile rings and their (p)-primary structure*](https://arxiv.org/abs/2612.16423), submitted 11 December 2026, Sections 4.5 and 6. The definition is Definition 4.5; row depths are Definition 4.12; the conjecture is Conjecture 6.8.

## New structural reduction

The contact curve admits a translated degree-two torus isogeny ((z,w)=(S/T,-TS)) under which
[
TS,H(z,w)=(TS-S+T+1)(TS+S-T+1).
]
For every allowed row, exactly one factor is divisible by (p); simultaneous vanishing would force the excluded point (z=w=1). After a simultaneous sign choice, the contact depth is exactly
[
e_j=v_p(TS+S-T+1).
]
Thus the problem reduces to p-adic proximity of prime-to-(p) torsion points to one fixed non-binomial degree-two curve. If (q=p^f) contains the residues (t,s), this is equivalently the generalized Fermat-quotient condition
[
e_j=v_pigl((T-1)^{q-1}-(T+1)^{q-1}igr).
]
The full derivation and limitations are in `im-results/isogeny-line-reduction-agent27.md`; the exact rational contact identity, polynomial factorization, sign swap, and Fermat-quotient algebra are checked in Lean. Voloch's theorem then gives a sharper fixed-prime bound (4p), but still no bound uniform in (p).

## Exact Frobenius-defect factorization (2026-12-15)

Put X=S(T+1), Y=T-1, B=X-Y and
F=S((T+1)^q-(T+1))-((T-1)^q-(T-1)), where q=p^f. Since S^q=S,
X^q=S(T+1)^q, and therefore
\[
F=X^q-Y^q-(X-Y)
 =B\left(\sum_{i=0}^{q-1}X^{q-1-i}Y^i-1\right).
\]
At a contact point X is congruent to Y modulo p, so the sum is congruent to
qY^(q-1)=0 modulo p. The final factor is a unit, giving the exact identity
v_p(F)=v_p(B) at every depth. This requires S^q=S and p|q, not T^q=T.

The polynomial identity and the integer-divisibility analogue of the
unit-factor argument are kernel-checked in [the Lean file](im-results/frobenius_defect_agent87.lean). A standard-library
Python regression checks 5,528 allowed degree-one rows for odd primes
7<=p<250 modulo p^4, and includes a regression counterexample to the earlier
incorrect intermediate assertion B^q-B=F. The geometric sum also has exact valuation f when Y=T-1 is a unit: expanding X=Y+B gives a unique lowest-valuation term qY^(q-1), so v_p(G)=f and v_p(F+B)=v_p(B)+f. See the exact Frobenius-defect note for the binomial-coefficient proof and its computational checks. This does not resolve Conjecture 6.8.

## What is established

The paper proves that the row depth is a well-defined invariant of the Frobenius orbit and controls the cyclic (p)-power factors of the sandpile group for eligible rectangles. It gives computable tests for depth at least three, including a Lucas-polynomial ladder that computes all rows of one prime at once.

Its exhaustive computation for odd primes (p<10^5) finds exactly four primes with depth-three rows:
- (p=41): (X+20) and (X+21);
- (p=61): (X^2+26);
- (p=101): (X+31) and (X+70);
- (p=39103): (X+12100) and (X+27003).

Every depth in that range is at most three. The paper also records exact depth-two integer-trace examples at (p=103), (2297860813), and (46179311). These are finite observations; they do not prove either part of Conjecture 6.8.

## Independent checks in this dossier

The scripts in `sims/check_selected_depths.py` and `sims/replay_corollary_6_6.py` independently check:
- the (p=101) double-root criterion (N_p(c)\equiv0\pmod{p^2}) at (c=31,70), using the explicit coefficient formula in Proposition 6.1(b) and the lift-independence in Proposition 6.3(d);
- exact valuation two for the three published integer-trace examples, using binary Lucas recurrences modulo (p^3), with deterministic primality checks.

The script `sims/replay_canonical_depths.py` independently reconstructs the canonical lifts modulo (p^6) using five iterations of (F_p^p), as justified by Lemma 4.13. It verifies **exactly** depth three (divisible by (p^3), not by (p^4)) for every row in all four published primes, including the quadratic row (X^2+26) at (p=61). The computed contact sums modulo (p^6) are 251837334 at (p=41), 47325311519 in the constant coordinate at (p=61), 750821550740 at (p=101), and 1657402869992044030837262560 at (p=39103). The (p=61) computation is in the unramified quadratic quotient ((\mathbb Z/p^6\mathbb Z)[X]/(X^2+26)).

The Lean file `im-results/canonical_depths_agent27.lean` also kernel-checks exact depth three for representatives of all four published rows, including the quadratic (p=61) case, by computing the contact sums modulo (p^6). It uses the source's Lemma 4.13 to interpret five blocks of (p) iterations as canonical lifts; the general p-adic convergence lemma itself is not formalized in this file. The Python script checks that the representatives are indeed roots of (N_p), while Lean verifies the finite quotient-ring arithmetic.

The standalone Lean file `im-results/lucas_integer_trace_certificates_agent27.lean` separately kernel-checks the three Lucas depth-two congruences by evaluating the binary recurrence modulo each (p^3). It is a finite computational certificate, not a proof of the recurrence's general doubling identities or of the conjecture.\n\nThe all-row replay reconstructs `E_p` from `N_p`, works in `(Z/p^3 Z)[X]/(E_p)`, computes `S_2` by the Lucas ladder, divides by `p^2`, and takes the gcd with `E_p` as in Corollary 6.6. For every odd prime through 457 (85 primes), it finds exactly the nontrivial gcds at 41, 61, and 101, with coefficient lists `[10,0,1]`, `[26,0,1]`, and `[49,0,1]`, respectively. These match the source rows `X+20, X+21`; `X^2+26`; and `X+31, X+70`. This independent replay does not yet reach the fourth reported prime 39103.\n\nThe scripts are deliberately small exact certificate and replay implementations. It does not recompute the exceptional polynomial (E_p), factor it for all primes, or reproduce the paper's all-prime search.

## High-value next steps

1. Investigate the fixed-curve reduction (B(T,S)=TS+S-T+1) and its generalized Fermat-quotient form. Derive explicit higher (p)-adic digits of ((T-1)^{q-1}-(T+1)^{q-1}), with (q=p^f) the residue-field size.
2. Determine whether the exceptional row degree (f_j^*) controls the minimal extension degree (f) of the isogeny preimage ((T,S)), and exploit the Frobenius action on that preimage.
3. Seek a genuinely uniform torsion-proximity bound for (B=0) as (p) varies. Voloch gives at most (4p) depth-at-least-two pairs for each (pge7), but the dependence on (p) is insufficient for Conjecture 6.8(b).
4. Separate the two conjectural mechanisms: infinitude of depth-three rows versus uniform finiteness of depth-four row pairs. The former resembles an infinitude conjecture for generalized Wieferich conditions; the latter is a global uniform Tate–Voloch-type statement.
5. Extend the independent all-row replay beyond (p=457) using fast polynomial arithmetic, and independently audit the row identification and canonical-lift calculations for further primes.
6. Formalize the isogeny valuation argument and the Frobenius-defect/Fermat-quotient equivalence in Lean. Current Lean checks prove the factorization and finite arithmetic, but use Lemma 4.13 as an external p-adic input.

## Verification boundary

No new complete theorem, counterexample, or asymptotic result is claimed here. The exact computations are independently reproducible; the open status is grounded in the original preprint's explicit Conjecture 6.8 and its stated finite search.
