# Exponents (7,3): constructive representatives, ranks, and annihilators

Agent 15, 14 December 2026. This complements the certified 55-object
marked dictionary for `p⁴E⊂M⊂E[p³]`. It gives original-group
representatives and the entire annihilator involution uniformly in
the prime. It makes no claim that the orbit order is prime-independent.

Write `G_(r,s)=R_7^r⊕R_3^s`. For a nonzero marked primitive `(E,M)`,
put

\[
 \rho=\nu(E/M),\qquad \sigma=\nu(M/p^4E),\qquad
 k=7\rho+3\sigma-\log_p|E|.
\]

The companion dictionary proves that exactly 55 nonzero marked
primitives occur, independently of `p`. With the two full-subgroup
padding labels, these give 57 original-group primitive labels. The
files `low_cube_gap4_duality15.py` and `low_cube_gap4_duality15.json`
supply a literal minimal quotient map for every one of the 55 and an
annihilator label for every one of the 57.

## 1. Minimal covers give explicit original-group representatives

Choose cyclic coordinates `e_i` of `E`, and use the independent
marked generators supplied by the dictionary. For each primitive the
certificate selects `ρ` of the `e_i` and `σ` of those marked
generators. Let their ordered lists be `X` and `Y`, respectively.
They satisfy

\[
 E=\langle X,Y\rangle,\qquad
 M=\langle Y\rangle+p^4E.                            \tag{1.1}
\]

The map

\[
 q:R_7^\rho\oplus R_3^\sigma\longrightarrow E
\]

sending high generators to `X` and low generators to `Y` is well
defined: every ambient cyclic length in `E` is at most seven, and
each marked generator is killed by `p³`. It is onto by (1.1).
Moreover,

\[
 q(G[p^3])=\langle p^4X,Y\rangle
          =p^4E+\langle Y\rangle=M,
\]

because `p⁴Y=0`. Thus `H=ker q` is the required original subgroup,
using exactly the two capacities of `(E,M)`. Its rank is `k`.

Both assertions in (1.1) are certified over the integral truncated
polynomial ring `Z[t]/t⁸`: the proposed generators lie in the stated
modules, and exact diagonalization proves equality of their finite
quotient lengths. Every pivot is a power of `t` times a unit with
constant coefficient `+1` or `−1`. Every operation therefore
specializes to an invertible operation modulo `p⁸` for every prime.
This verifies one common choice of `X,Y` for each primitive; it is
not a selection that changes after choosing a prime.

The JSON records the selected basis indices and all coefficients of
the quotient-map columns. Interpreting `t` as `p` gives explicit
linear congruences defining the subgroup `ker q`, in the original
two-block ambient group.

## 2. Weighted transposition computes every annihilator

Use the standard perfect pairing on each cyclic coordinate. If
`E=⊕_i R_(e_i)`, the source lengths of `q` are `a_j∈{7,3}`, and
`Q_(ij)` is its coefficient matrix, its dual injection is

\[
 q^*:E^*\hookrightarrow G^*,\qquad
 (q^*)_{ji}=p^{a_j-e_i}Q_{ij}.                       \tag{2.1}
\]

When `a_j<e_i`, the division in (2.1) is exact: the condition that
`Q_(ij)` define a map from `R_(a_j)` to `R_(e_i)` forces the necessary
power of `p` to divide it. The recorded polynomial coefficients make
this divisibility literal.

Exactness of finite character duality gives

\[
 H^\perp=\operatorname{im}q^*.
\]

The columns of (2.1), recorded in the JSON, are therefore independent
cyclic generators of this annihilator, with orders equal to the
cyclic lengths of `E`. Put

\[
 E'=G^*/\operatorname{im}q^*,\qquad
 M'=(G^*[p^3]+\operatorname{im}q^*)/\operatorname{im}q^*.
\]

Universal integral-unit diagonalization computes the types of `E'`,
`M'`, and `E'/M'`. For the mark type, it computes the four quotient
types by `p^jG[p³]+im q*`, `0≤j≤3`. The differences of their lengths
give the column lengths of the partition of `M'`.

The matching to the 55-object dictionary uses the full triple of
types. This is justified here because the original primitive is
indecomposable and annihilation preserves direct-sum decompositions.
Therefore its annihilator is again an original primitive. Apart from
the two zero-quotient padding cases, its marked quotient is an
indecomposable from the certified dictionary, whose triples are
pairwise distinct. One is not inferring indecomposability merely
from an equality of three module types.

The resulting table satisfies, exactly,

\[
 (P^\perp)^\perp=P,
 \quad (\rho(P^\perp),\sigma(P^\perp))=(\rho(P),\sigma(P)),
 \quad k(P)+k(P^\perp)=7\rho(P)+3\sigma(P).           \tag{2.2}
\]

The two zero-subgroup primitives exchange with the corresponding
full-subgroup padding labels. All 57 labels occur in the involution.
The computation of (2.1) and the classification of every resulting
pair use universal unit pivots; no exceptional behavior occurs at
`p=2` in this annihilator table.

## 3. Complete rank generating function

Let `c_(r,s,k)` count rank-`k` subgroup orbits in `G_(r,s)`. For each
row below, put one factor `(1−x^h y^l z^k)^(-m_k)` into the product,
where `m_k` is the indicated rank multiplicity.

| Capacity `(h,l)` | Ranks `k` | Multiplicities in that order |
|---:|---|---|
| `(1,0)` | `0,1,2,3,4,5,6,7` | all one |
| `(0,1)` | `0,1,2,3` | all one |
| `(1,1)` | `2,3,4,5,6,7,8` | `1,2,4,4,4,2,1` |
| `(2,1)` | `6,7,8,9,10,11` | `1,2,3,3,2,1` |
| `(1,2)` | `6,7` | `1,1` |
| `(2,2)` | `8,9,10,11,12` | `1,2,2,2,1` |
| `(3,1)` | `12` | `1` |
| `(3,2)` | `12,13,14,15` | all one |

The resulting product is exactly
`Σ_(r,s,k) c_(r,s,k)x^r y^s z^k`. At `z=1` it is

\[
\frac{1}{(1-x)^8(1-y)^4(1-xy)^{18}(1-x^2y)^{12}
 (1-xy^2)^2(1-x^2y^2)^8(1-x^3y)(1-x^3y^2)^4}.       \tag{3.1}
\]

Uniqueness of the marked decomposition and the two padding choices
prove this product formula for arbitrary multiplicities. In
particular, every coefficient is prime-independent even though an
additional argument is required for the orbit order.

For `r=s=2`, the count is 1,179 and the rank numbers are

\[
1,2,6,12,25,41,68,94,124,141,151,141,124,94,68,41,25,12,6,2,1.
\]

Other counts are 300 at `(r,s)=(2,1)`, 154 at `(1,2)`, 5,904 at
`(3,2)`, 3,096 at `(2,3)`, and 18,342 at `(3,3)`. These are exact
coefficient evaluations of (3.1).

Finally, the label involution (2.2) gives the rank symmetry

\[
 c_{r,s,k}=c_{r,s,7r+3s-k}
\]

for every prime and every pair of multiplicities. The full rank
factor table and the constructive annihilator map are independent
of any proposed cover-relation algorithm.
