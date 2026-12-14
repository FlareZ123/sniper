# A complete marked normal form for exponents (7,3)

Agent 15, 14 December 2026. All primes, all block multiplicities.

Let `R_j=Z/p^j` and `G=R_7^r⊕R_3^s`. The exact marked-quotient model
classifies its subgroup orbits by pairs `(E,M)` satisfying

\[
 p^4E\subseteq M\subseteq E[p^3],\qquad
 \rho(E,M)=\nu(E/M)\le r,\qquad
 \sigma(E,M)=\nu(M/p^4E)\le s.
 \tag{1}
\]

There are exactly **55 nonzero marked indecomposables** satisfying the
two containments in (1). Adding a high and a low unused-generator
choice gives **57 primitive labels** for the original subgroup problem.
All literal generator formulas are independent of the prime.

## 1. Complete capacity census and orbit count

The 55 marked indecomposables have the following capacity multiplicities.
The third column gives their subgroup ranks in their minimal original
ambient `R_7^ρ⊕R_3^σ`, with repetitions indicated by coefficients.

| Capacity `(ρ,σ)` | Number | Rank generating polynomial |
|---|---:|---|
| `(1,0)` | 7 | `1+z+z²+z³+z⁴+z⁵+z⁶` |
| `(0,1)` | 3 | `1+z+z²` |
| `(1,1)` | 18 | `z²+2z³+4z⁴+4z⁵+4z⁶+2z⁷+z⁸` |
| `(2,1)` | 12 | `z⁶+2z⁷+3z⁸+3z⁹+2z¹⁰+z¹¹` |
| `(1,2)` | 2 | `z⁶+z⁷` |
| `(2,2)` | 8 | `z⁸+2z⁹+2z¹⁰+2z¹¹+z¹²` |
| `(3,1)` | 1 | `z¹²` |
| `(3,2)` | 4 | `z¹²+z¹³+z¹⁴+z¹⁵` |

The high unused-generator choice has capacity `(1,0)` and rank 7; the
low one has capacity `(0,1)` and rank 3. Consequently, for every prime,

\[
 \boxed{
 |\mathcal P(R_7^r\oplus R_3^s)|=
 [x^r y^s]\frac{1}{
 (1-x)^8(1-y)^4(1-xy)^{18}(1-x^2y)^{12}
 (1-xy^2)^2(1-x^2y^2)^8(1-x^3y)(1-x^3y^2)^4}.}
 \tag{2}
\]

For a rank-refined formula, each term `c z^h` in the last column of a
row `(ρ,σ)` contributes a factor `(1-x^ρ y^σ z^h)^{-c}`. Include also
the factors `(1-xz^7)^{-1}(1-yz^3)^{-1}` for the two unused-generator
choices. The coefficient of `x^r y^s z^h` is the number of subgroup
orbits of order `p^h`.

For `r=s=2`, the orbit number is 1179, with rank sequence

\[
 1,2,6,12,25,41,68,94,124,141,151,141,124,94,68,41,25,12,6,2,1.
 \tag{3}
\]

This equality of orbit numbers and rank numbers does not imply equality
of orbit-poset order. The companion parity-cover calculation identifies
precisely the obstruction used in the complete `(7,3;2,2)` comparison.

## 2. Literal dictionary

The finite data files are:

* `low_cube_gap4_prototypes.json`: 84 literal prototypes in `S_3(R_6)`.
* `low_cube_gap4_pairs15.json`: the 55 admissible nonzero marked types.
* `low_cube_gap4_dictionary.json`: all cotype, capacity, and local-ring
  certificates produced by the finite calculation.
* `low_cube_gap4_dictionary.py`: the certificate calculation, using the
  universal integer-series engine `universal_padic15.py`.

Each prototype specifies descending ambient cyclic exponents, the
orders of independent marked generators, and a matrix of monomial
exponents. An integer entry `j` means the literal coefficient `p^j`;
`null` means zero. Thus the files specify actual mixed-characteristic
subgroups without a choice of field representatives or unspecified
parameters.

For an example, entry `S3_6_42` has ambient type 532 and generators
`(p²,p,1),(0,0,p)`, of independent orders `p³,p`. Entry
`S3_6_51` has ambient type 542 and generators `(0,p,1),(p³,0,p)`,
of independent orders `p³,p²`.

## 3. Why the dictionary is exhaustive at every prime

The only classification input is the classical number of indecomposables:
Schmidmeier, *Systems of Submodules and a Remark by M. C. R. Butler*,
[Theorem 5.4](https://arxiv.org/pdf/math/0507559), printed page 20,
states that `S_3(Λ)` has 84 indecomposable isomorphism classes for every
commutative uniserial ring `Λ` of length 6. This includes `Z/p^6` for
every prime. The displayed objects in *Bounded Submodules of Modules*,
[printed page 17](https://arxiv.org/pdf/math/0408181), suggested the
literal prototypes. Their validity below is certified independently
from the geometry of the diagram.

The finite calculation proves the following statements uniformly:

1. Each displayed marked generator has its stated order, directly from
   its largest surviving coordinate. The quotient presentation has
   length `len E−∑ generator orders`. Therefore the marked generators
   are independent.
2. The 84 triples `(type M,type E,type E/M)` are all distinct. Hence
   the 84 marked pairs are pairwise nonisomorphic.
3. Every one of their marked endomorphism rings is local, by the
   explicit residue-algebra calculation below. Hence each pair is
   indecomposable.

There are therefore 84 pairwise nonisomorphic indecomposables in a
category known to have exactly 84. This proves exhaustion. It does not
assume that a type/cotype triple distinguishes an arbitrary decomposable
pair from an indecomposable one; that stronger assertion is false.

### Universal arithmetic

Every elimination is performed over `Z[t]/(t^L)`, with `L=6` or 7.
A pivot is used only when it is `t^v u(t)` and the constant coefficient
of `u(t)` is `1` or `-1`. The inverse of `u(t)` is its finite formal
power-series inverse with integer coefficients. Each row or column
operation thus specializes to an invertible operation modulo `p^L`
for every prime. There is no exceptional-prime inference from numerical
samples.

For `E=⊕R_{e_i}` and generator columns `g_j`, the presentation matrix
`[diag(t^{e_i}) | g_1 | ⋯ | g_k]`, taken with `L=7`, yields the
cotype by its pivot valuations. Taking `L` larger than every ambient
exponent avoids treating a nonzero relation as a zero formal column.

### Local endomorphism rings

For a marked homomorphism, write the matrix equation `Tg=gU`, imposing
the forced divisibility on every ambient and marked matrix entry. The
universal kernel calculation projects the solutions onto the ambient
homocyclic diagonal residue blocks. This projection lies in

\[
 \prod_e\operatorname{Mat}_{m_e}(\mathbb F_p),
\]

where `m_e` is the multiplicity of `R_e` in `E`. Its integral basis
matrices have the form `λI+R`. The certificate verifies, as integer
matrix identities, that

\[
 R_iR_j=0\quad\text{for every pair of radical basis matrices}.
 \tag{4}
\]

A scalar `λ` is read from one cyclic length occurring only once; every
prototype has such a length. This coordinate is multiplicative in
the product of residue matrix algebras. Thus the image is
`F_p I+J` with `J²=0`. An endomorphism with `λ≠0` is invertible on
every homocyclic residue block and hence on `E`; it then maps the finite
mark onto itself. If `λ=0`, its residue blocks are nilpotent, so it is
not invertible. The common-scalar map has the nonunits as kernel and
proves locality. This argument also covers the two prototypes with
repeated ambient cyclic lengths.

## 4. Filtering and capacities

For an object of `S_3(R_6)`, the condition `p^4E⊂M` is equivalent to
`exp(E/M)≤p^4`, so the certified cotype column gives an exact filter.
It retains 54 of the 84 prototypes. The first capacity is simply

\[
 \rho=\nu(E/M).
\]

For the second, once `p^4E⊂M`, use the exact sequence

\[
 0\longrightarrow M/(pM+p^4E)
 \longrightarrow E/(pM+p^4E)
 \longrightarrow E/M\longrightarrow0.
\]

The left term is elementary. Therefore

\[
 \boxed{\ \sigma
 =\operatorname{len}(E/(pM+p^4E))-
   \operatorname{len}(E/M).\ }
 \tag{5}
\]

The auxiliary presentation replaces the ambient diagonal relations by
`t^{min(e_i,4)}` and replaces every marked generator by `t g_j`.
Its universal pivot valuations certify (5). In particular no inference
from the three global partition types is used for this relative-position
invariant.

Finally, every `R_7` ambient summand splits. If
`E=R_7^a⊕F`, with `F` of exponent at most 6, then
`E[p³]` projects into `p⁴R_7^a`, and that group already lies in the
mark. Subtracting these marked coordinates gives

\[
 (E,M)\cong(R_7^a,p^4R_7^a)\oplus(F,M\cap F).
\]

Thus `(R_7,p⁴R_7)` is the unique additional indecomposable. It has
capacity `(1,0)`, giving 55 in total. Additivity of the two capacities
and Krull--Schmidt uniqueness yield (2), its rank refinement, and the
complete all-multiplicity normal form.
