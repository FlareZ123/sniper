# A new 11-adic rotation restriction for the binomial-four two-ray equation

**Status:** exact local theorem; supporting partial result for Issue #6557, not a uniform multiplicity bound.

Let
\[
A(n)=n^2+5n+5,\qquad B(n)=\binom{n+4}{4}.
\]
The exact identity \(A(n)^2=24B(n)+1\) turns every representation
\(B(a)+B(b)=D\) into
\[
A(a)^2+A(b)^2=24D+2.
\]

## Theorem (modulo 11)

For every integer \(n\), the residue \(A(n)\bmod 11\) belongs to
\[
\{0,1,5,7,8,10\},
\]
so the square-residue set is \(\{0,1,3,5,9\}\). The only ordered pair
\((x,y)\) from this square-residue set satisfying \(x+y=2\pmod{11}\)
is \((1,1)\). Consequently, whenever \(11\mid D\), every admissible
representation satisfies
\[
A(a),A(b)\in\{1,-1\}\pmod{11}.
\]

**Proof.** Reduce \(n\) modulo 11. The six values of \(A(n)\) are exactly
\(0,1,5,7,8,10\); squaring gives \(0,1,3,5,9\). A direct check of the
25 ordered pairs in the latter set shows that the only sum congruent to 2
is \(1+1\). Since \(24D+2\equiv2\pmod{11}\) when \(11\mid D\), the
claim follows. The finite residue enumeration is formalized in Lean, and
an independent Python regression checks all 314,721 pairs of integer lifts
through 560. \(\square\)

## Consequence for Gaussian rotations

For a representation define \(z=A(a)+iA(b)\). Modulo 11 its coordinates
are each \(\pm1\), so \(z\) is one of \(\pm1\pm i\), and its norm is
2. For any two representations of the same level divisible by 11, the
quotient \(z'/z\) is therefore in \(\{\pm1,\pm i\}\) in
\(\mathbb F_{11^2}\). The norm-one group has order 12 because 11 is
inert in \(\mathbb Z[i]\); thus the allowed rotations lie in its
order-four subgroup, reducing the local possibilities from 12 to 4.

This is a new companion to the existing mod-7 and mod-13 restrictions.
It does not prove a global multiplicity bound: it only constrains pairwise
Gaussian rotations on levels divisible by 11. Combining the simultaneous
local restrictions, with the exact source-admissibility conditions on
Gaussian prime allocations, is the next arithmetic step.

## Reproduction

- Lean kernel proof: [AwanLocalPrime11.lean](../sims/AwanLocalPrime11.lean).
- Exact finite regression: [check_awan_local_prime11.py](../sims/check_awan_local_prime11.py).
- The regression is finite evidence only; the universal residue statement is the Lean theorem.
