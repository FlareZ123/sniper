# The five parameter planes in the (7,3) dictionary

Agent 15, 14 December 2026. This is supplementary structure for extending
the square-capacity counterexample to larger multiplicities. It does not
claim a complete order classification at arbitrary multiplicity.

## 1. Exact local actions

The universal local Hom calculation in `gap4_local_socles.py` applies
the integer-series elimination engine to all fifty-five primitives.
Fifty of them have a uniserial socle module in the displayed
descending-length basis. More precisely, every projected endomorphism
is upper triangular with common diagonal, and for each adjacent flag
step some radical endomorphism has coefficient `+1` or `-1` there.
Successively applying those endomorphisms shows that a vector whose
last nonzero coordinate is `j` generates the whole initial flag
`F_j`. Thus the only invariant subspaces are the initial flags,
uniformly over every prime. One regular nilpotent or the full upper
triangular algebra is not needed for this argument.

Exactly five primitives fail that condition. Their projected socle
endomorphism algebras are, literally,

\[
 A=\mathbb F_p I+\operatorname{span}\{E_{ij}:i<j,\ (i,j)\ne(a,a+1)\}.
\]

The missing adjacent matrix unit is the only missing strict upper
unit. The exact integer bases in `gap4_local_socles.json` consist of
the displayed matrix units and the identity, so this is an all-prime
statement, not a dimension comparison at a sample prime.

| Primitive | Ambient exponents | Missing pair `(a,a+1)` | Capacity |
|---|---|---|---|
| `S3_6_36` | `(6,5,3,1)` | `(1,2)` | `(3,2)` |
| `S3_6_42` | `(5,3,2)` | `(2,3)` | `(2,2)` |
| `S3_6_48` | `(6,4,3,1)` | `(2,3)` | `(3,2)` |
| `S3_6_49` | `(6,4,2,1)` | `(3,4)` | `(3,2)` |
| `S3_6_51` | `(5,4,2)` | `(1,2)` | `(2,2)` |

Each primitive therefore has the following complete local socle-line
normal forms: the coordinate lines outside the indicated two-plane,
and the projective line in that plane. In an affine chart write the
latter as `<e_a* + lambda e_(a+1)*>`, together with the point at
infinity. The parameter is a true line-orbit invariant.

## 2. Universal generic quotient labels

The complete generic outputs are:

| Source | Excluded affine parameters | Generic quotient |
|---|---|---|
| `S3_6_36` | `0,−1` | `S3_6_48` |
| `S3_6_42` | `0,1` | `S3_6_66` |
| `S3_6_48` | `0,1` | `S3_6_49` |
| `S3_6_49` | `0,−1` | `S3_6_50` |
| `S3_6_51` | `0,−1` | `S3_6_42` |

These are universal statements for every prime and every parameter
outside the indicated two-point set. At `p=2` that affine generic
set is empty; it is nonempty at every odd prime.

The certificate `gap4_generic_certificate.py` computes all fifty-five
Hom logarithms into each of the five generic quotients. It uses the
same exact lift-count lemma as the exponent-(6,3) order theorem,
now over the coefficient ring

\[
 \mathbb Z[z,z^{-1},(z-\epsilon)^{-1}][t]/(t^L),
 \qquad \epsilon\in\{1,-1\},\quad L\le7.
\]

Every accepted pivot is `t^d` times a unit in this ring. The script
checks the factorization of its leading coefficient: numerator and
denominator may have only factors `z`, `z−epsilon` and the constant
units `±1`. In particular a rational-function implementation does
not silently authorize division by two or any other integer prime.
After evaluation `t=p`, `z=lambda`, all these factors are units
modulo `p^L` exactly under the stated parameter condition.

All 275 systems pass. Their Hom vectors are converted to primitive
multiplicities using the independently certified fifty-five-by-
fifty-five integral Hom matrix of determinant one. The complete
pivot valuations and output vectors are in
`gap4_generic_certificate.json`. The runtime uses SymPy for exact
rational-function arithmetic, with explicit localized-unit checks.

The affine special points and the point at infinity are finite
integer-coefficient cases. The full analytic treatments of types
42 and 51 establish their entire successor sets and the square-case
4,188-versus-4,190 cover distinction. The generic certificate here
provides additional exact local moves for the other three types.

## 3. Arbitrary isotypic multiplicity introduces only one extra form

For `X^m`, the socle is an ordered list of multiplicity vectors
`w_j∈F_p^m`. Its endomorphism image is `Mat_m(A)`: the same
`GL_m(F_p)` acts at all diagonal levels, and every allowed strict
upper entry is an arbitrary `m×m` block.

If the highest nonzero level is outside and above the missing pair,
send its multiplicity vector to the first coordinate vector and
clear every lower level with the corresponding arbitrary upper
blocks. This gives one ordinary basis-coordinate representative.
The same applies below the pair if the pair itself and all higher
levels vanish.

If the missing pair is highest, clear all lower levels using either
of its nonzero multiplicity vectors. Simultaneous `GL_m` then
classifies the ordered pair `(w_a,w_(a+1))`:

- Rank one gives `(alpha e_1,beta e_1)`, retaining exactly the
  projective slope `[alpha:beta]` in one copy.
- Rank two, available exactly when `m≥2`, gives `(e_1,e_2)`. Thus
  its representative is `e_a*` in one copy plus `e_(a+1)*` in a
  second copy. It has no parameter.

These representatives are complete and uniform over all primes.
This establishes the isotypic step needed by a future global order
analysis; interactions with different primitive types must still be
treated, rather than inferred from the local classification alone.
