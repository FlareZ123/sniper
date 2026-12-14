# Exponents (6,3): the full orbit order is independent of the prime

Agent 15, 14 December 2026. This is a joint author-level result within the
current Agent 15 incarnation, not a persistent-identity independent review.
The classification input is the classical marked-pair dictionary in
[low-cube-normal-form-agent15.md](low-cube-normal-form-agent15.md) and [low-cube-primitive-agent15.md](low-cube-primitive-agent15.md).
The universal socle-line reduction is proved in
[socle-antichain-agent15.md](socle-antichain-agent15.md). The arithmetic certificate below works
over the integers with an indeterminate; it does not extrapolate from
a finite list of primes.

Write `R_j=Z/p^j` and `G_(r,s)=R_6^r ⊕ R_3^s`. For a subgroup, its rank
means `log_p|H|`.

## 1. The theorem and the finite cover rule

**Theorem.** For every `r,s≥0`, the ranked automorphism-orbit poset of
subgroups of `R_6^r ⊕ R_3^s` is independent of the prime. The canonical
identification uses the twenty-nine primitive ambient-subgroup labels
in the normal-form theorem. Its complete cover relation is given by
the eighty-one local substitutions in the certificate and table below.

More generally, let `C_p` be the category of finite marked abelian
`p`-groups

\[
 (E,M),\qquad p^3E\subseteq M\subseteq E[p^3].                 \tag{1.1}
\]

Order its isomorphism classes by **mark-surjective epimorphisms**:
an arrow requires a surjective homomorphism `f:E→E'` with `f(M)=M'`.
The resulting quotient order on all multiplicity labels of the
twenty-seven nonzero indecomposables is independent of `p`. The
fixed-`(r,s)` subgroup theorem is the capacity-bounded case, with
order oriented toward larger subgroups.

The exact marked-quotient correspondence attaches to `H≤G_(r,s)`

\[
 E=G_{r,s}/H,\qquad M=(G_{r,s}[p^3]+H)/H.                   \tag{1.2}
\]

Its allowed multiplicities `m_i` satisfy

\[
 \sum_i\rho_i m_i\le r,\qquad \sum_i\sigma_i m_i\le s,
 \qquad \operatorname{rank}(H)=6r+3s-\sum_i m_i\ell(E_i).
                                                               \tag{1.3}
\]

Here `ell(E_i)=log_p|E_i|`, `rho_i=ν(E_i/M_i)`,
`sigma_i=ν(M_i/p³E_i)`, and `ν` is the minimum number of generators.
The unused capacities give the full-subgroup
padding primitives uniquely.

To apply a local rule, take any multiplicity label containing all the
primitive types in its socle support. Remove one copy of each such
primitive and add the quotient multiset in the rule. Other summands
remain in place. Duplicate outputs give the same cover. Each rule
decreases the marked quotient's ambient length by one, so increases
the original subgroup rank by one. The complete comparison relation
is the reflexive transitive closure of these covers.

## 2. Why eighty-one local rules suffice for every multiplicity

Each displayed classical primitive has a descending-length ambient
cyclic basis. Its automorphism action on the socle contains all upper
unitriangular matrices and common nonzero scalars. For cyclic poles
this follows from explicit mark-fixing shears. For each of the five
noncyclic primitives the endomorphism matrices have arbitrary allowed
off-diagonal entries and a common diagonal residue. See the companion
socle-antichain proof for the complete all-prime argument.

The socle-antichain theorem uses nodes `(i,j)`, where `i` is a primitive
type and `j` one of its ambient socle coordinates, and the relation

\[
 (i,k)\preceq(j,\ell)
 \Longleftrightarrow
 e_{i,k}^{*}\in\operatorname{Hom}(X_j,X_i)e_{j,\ell}^{*}.       \tag{2.1}
\]

Each Hom image on the right is an initial coordinate flag. The
relation is a partial order, and in an arbitrary direct sum the
automorphism orbits of nonzero socle lines are exactly its antichains
among the types present. The representative is the sum of the
selected socle basis vectors with all coefficients one. Arbitrary
isotypic multiplicities introduce no additional parameters.

The universal certificate [low_cube_universal15.json](../sims/low_cube_universal15.json) proves that
this relation is the same at every prime. There are forty-one nodes
and 821 related ordered pairs, including the diagonal. Its antichains
are the empty set, forty-one singletons, and forty pairs. Its width
is two. Thus every nonzero socle line has a representative supported
on at most two primitive summands, irrespective of multiplicities.
There are exactly eighty-one quotient schemes to identify.

Every mark-surjective epimorphism factors into order-`p` kernel
quotients: refine its finite kernel by subgroups with order-`p`
successive quotients. Every intermediate marked quotient still
satisfies (1.1). Conversely these quotients compose to mark-surjective
epimorphisms. Therefore prime-independent outputs for these eighty-one
schemes prove the full order theorem, not only a statement about
individual covers or a bound on ranks.

## 3. Complete additive invariants from Hom cardinalities

List the twenty-seven classical primitives as `X_1,…,X_27` in the
order of [low_cube_pairs15.py](../sims/low_cube_pairs15.py). For a marked pair `Y`, set

\[
 h_i(Y)=\log_p|\operatorname{Hom}(X_i,Y)|,
 \qquad H_{ij}=h_i(X_j).                                    \tag{3.1}
\]

A Hom carries the source mark into the target mark; it need not be
surjective. These Hom sets are finite abelian `p`-groups and satisfy

\[
 Y\simeq\bigoplus_j X_j^{m_j}\quad\Longrightarrow\quad h(Y)=Hm.
                                                               \tag{3.2}
\]

The certificate computes every one of the 729 entries of `H` by
universal integer operations and obtains

\[
                              \det H=1.                    \tag{3.3}
\]

The complete matrix is in [low_cube_quotients15_universal.json](../sims/low_cube_quotients15_universal.json).
Exact rational Gaussian elimination in the portable Python script
proves (3.3), without floating-point arithmetic or an external algebra
package. Thus `h(Y)` determines the complete classical multiplicity
vector:

\[
                              m=H^{-1}h(Y).                \tag{3.4}
\]

There is no unproved separation assumption. The independently encoded,
source-order-restricted Hom systems used for the socle-poset
certificate give exactly the same `H` as the lift systems below.

## 4. Hom into a line quotient without choosing a normal form

The following counting lemma applies to arbitrary finite marked
abelian `p`-groups with the displayed independent cyclic marked
generators. Write the source as

\[
 E_S=\bigoplus_{i=1}^{n}R_{s_i}e_i,\qquad
 M_S=\langle g_1,\ldots,g_k\rangle,\qquad
 g_b=\sum_i g_{bi}e_i,
\]

and the target as

\[
 E_T=\bigoplus_{j=1}^{N}R_{t_j}f_j,\qquad
 M_T=\bigoplus_{a=1}^{K}\langle h_a\rangle,
 \qquad |h_a|=p^{\mu_a}.
\]

Let `v` be a nonzero socle vector and `L=<v>` its order-`p` line. Set
`epsilon=1` if `L⊆M_T`, and zero otherwise. Introduce

\[
 y_{ji}\in R_{t_j},\quad u_{ab}\in R_{\mu_a},\quad
 \beta_i,\gamma_b\in\mathbb F_p.
\]

Impose, in every target cyclic coordinate, the congruences

\[
 p^{s_i}y_{ji}=\beta_i v_j,                                 \tag{4.1}
\]

\[
 \sum_i g_{bi}y_{ji}-\sum_a(h_a)_j u_{ab}=\gamma_b v_j.       \tag{4.2}
\]

**Lift-count lemma.** If `Z` is their number of solutions, then

\[
 |\operatorname{Hom}((E_S,M_S),(E_T/L,(M_T+L)/L))|
                     =Z/p^{n+\epsilon k}.                  \tag{4.3}
\]

**Proof.** Each ambient generator image of a given homomorphism into
the quotient has exactly `p` lifts to `E_T`, yielding `p^n` choices
of all `y`. The left side of (4.1) belongs to `L`, and its coefficient
`beta_i` is unique. For each marked source generator, a lift through
`M_T→(M_T+L)/L` has exactly `|M_T∩L|=p^epsilon` choices. The independent
target marked generators give a unique coefficient list `u_ab` for
each such lift. Its difference from the ambient lift has a unique
coefficient `gamma_b` in `L`. These choices are independent for the
`k` marked generators. Conversely the congruences give exactly a
group homomorphism into the ambient quotient carrying the source
mark into its target. This proves the constant fiber size. The
variables `u` have no separate source-order restriction: the ambient
relations and (4.2) already impose the required relations in the
quotient. ∎

For `L=0`, omit `beta,gamma` and their terms and omit the denominator.
This gives an independent encoding of ordinary Hom.

Take `A=max(s_i,t_j)` and give every variable the common domain `R_A`.
Multiply coordinate-`j` equations by `p^(A-t_j)`. The logarithm of
the uniform-variable redundancy is

\[
 D=n\sum_j(A-t_j)+k\sum_a(A-\mu_a)+(n+k)(A-1),               \tag{4.4}
\]

with the last term absent when there is no line. If the resulting
matrix has `q` columns and nonzero Smith pivot valuations
`d_1,…,d_b<A`, its kernel has logarithm

\[
                      Aq-\sum_{a=1}^{b}(A-d_a).             \tag{4.5}
\]

Subtract (4.4) and then `n+epsilon*k` for a nonzero line. These are
the formulas implemented in `hom_lift_system` and `hom_log`.

The primitive mark socles in the displayed bases are coordinate
flags: none for zero marks, the first coordinate for cyclic poles,
and the first two for each noncyclic primitive. Hence an all-one
antichain line is contained in the mark exactly when every selected
local coordinate is contained in its local mark. This test is
symbolic and prime-independent.

## 5. Why the certificate is universal over all primes

Replace every occurrence of `p` by an indeterminate `t`, and work in

\[
                            \mathbb Z[t]/(t^A),\quad A\le6.
\]

The elimination engine takes a pivot of least formal `t`-valuation,
and accepts it only when its leading coefficient is `+1` or `-1`.
Such a pivot has the form `t^d u(t)` with `u(0)=±1`. Invert this unit
in the truncated integer ring, normalize the pivot, and clear its
column and row using exact division by `t^d` and invertible elementary
operations. Least valuation makes every required division exact.
The engine finally asserts that all entries outside the recorded
diagonal vanish.

Evaluation `t↦p` sends these identities to identities modulo `p^A`
for every prime. The evaluated unit has residue `±1` modulo `p`, so
the row and column operations remain invertible at every prime.
The same Smith valuations therefore apply in (4.5) universally.
Nonunit coefficients elsewhere in the matrix cause no exception;
the integral identities already handle them.

All 729 ordinary Hom systems and all `81*27=2,187` quotient Hom
systems pass. Every vector (3.4) is nonnegative integral. The script
also checks that the output ambient length decreases by exactly one
and the marked length decreases by exactly `epsilon`. The output
stores the full Hom matrix, all eighty-one Hom vectors and output
multisets, and the pivot-valuation lists of all 2,916 systems.

This is an exact finite arithmetic certificate attached to the
general mathematical reduction. The Python checker is not a Lean
formalization of the entire group-theoretic theorem. Any accompanying
Lean statement about the finite poset or a universal algebraic lemma
has its own stated scope. Literal `p=2` and `p=3` runs agree exactly,
but are diagnostics, not the reason other primes follow.

### Lean scope

[UniversalHomCertificates15.lean](../sims/UniversalHomCertificates15.lean)
replays all 729 source-order-restricted Hom-system polynomial row and column
operations over the truncated integer polynomial rings. It also checks the
integral column-transform residues and integer unit-row traces proving every
socle image is exactly the claimed coordinate prefix. The self-contained
certificate uses Lean's trusted kernel (`decide +kernel`), with no
`native_decide`, admissions or added axioms. The
[axiom report](../sims/UniversalHomCertificates15.out) contains only standard
Lean axioms. [CubeFinite15.lean](../sims/CubeFinite15.lean) separately checks
both Hom-matrix inverse identities, the finite partial order, its width two,
and the exact 81 nonempty antichains. The 2,187 line-quotient Hom systems are
certified by the universal integer engine; they are not included in that
729-system Lean replay. The group-to-matrix correspondence, classical
classification and general specialization argument remain analytic.

## 6. Reproduction and formula-generated graphs

Place [low_cube_pairs15.py](../sims/low_cube_pairs15.py), `universal_padic15.py`,
[low_cube_universal15.json](../sims/low_cube_universal15.json), and [low_cube_quotients15.py](../sims/low_cube_quotients15.py) together,
then run both universal certificate stages:

```text
python low_cube_universal15.py
python low_cube_quotients15.py
```

The universal run uses only the Python standard library. The default
capacity examples are `(2,2)` and `(3,3)`; use, for example,
`--graphs 1,1 2,1 1,2 2,2 3,3` to request others. The output contains
graph sizes and hashes of the complete cover edge sets.

| Capacities `(r,s)` | Orbit labels | Covers |
|---|---:|---:|
| `(2,2)` | 718 | 2,406 |
| `(3,3)` | 8,300 | 40,869 |

These graph calculations apply the proved local rules; they are not
an independent ambient-subgroup census. The optional `--prime 2`
or `--prime 3` diagnostic uses a separate literal modular elimination
implemented in the same script, also using only the standard library.

The CSV [low_cube_quotients15_universal.csv](../sims/low_cube_quotients15_universal.csv) is the same rule table in
machine-readable form. In the table below, `e_j` means the socle
vector of the `j`th ambient coordinate in the primitive's
descending-length basis. A support `X:e_j + Y:e_k` denotes the line
generated by their sum, not a sum of the full cyclic generators.

## 7. The complete eighty-one quotient rules

| # | Socle support | Line in mark? | Quotient multiset |
|---:|---|:---:|---|
| 1 | `Z_32_531_31:e3` | no | `pole_1_2 + pole_2_3_4` |
| 2 | `Z_32_531_31:e2` | yes | `pole_0 + pole_1_3_4` |
| 3 | `Z_32_531_31:e1` | yes | `pole_0_3 + pole_1_2` |
| 4 | `D_31_531_32:e3` | no | `C_31_53_31` |
| 5 | `D_31_531_32:e2` | yes | `zero_2 + pole_0_3_4` |
| 6 | `D_31_531_32:e1` | yes | `pole_3 + pole_0_2` |
| 7 | `C_31_53_31:e2` | yes | `pole_1_3_4` |
| 8 | `C_31_53_31:e1` | yes | `pole_3 + pole_1_2` |
| 9 | `B_31_52_3:e2` | yes | `pole_0_3_4` |
| 10 | `B_31_52_3:e1` | yes | `pole_3 + pole_0_1` |
| 11 | `A_31_42_2:e2` | yes | `pole_0_2_3` |
| 12 | `A_31_42_2:e1` | yes | `pole_2 + pole_0_1` |
| 13 | `top_6:e1` | yes | `pole_3_4` |
| 14 | `pole_2_3_4:e1` | yes | `pole_2_3` |
| 15 | `pole_1_3_4:e2` | no | `zero_1 + pole_2_3_4` |
| 16 | `pole_1_3_4:e1` | yes | `pole_1_3` |
| 17 | `pole_1_2_3:e1` | yes | `pole_1_2` |
| 18 | `pole_1_2_3:e1 + D_31_531_32:e1` | yes | `pole_0_2 + C_31_53_31` |
| 19 | `pole_1_2_3:e1 + B_31_52_3:e1` | yes | `pole_0_1 + C_31_53_31` |
| 20 | `pole_0_3_4:e2` | no | `pole_2_3_4` |
| 21 | `pole_0_3_4:e1` | yes | `pole_0_3` |
| 22 | `pole_0_3_4:e1 + C_31_53_31:e1` | yes | `pole_3 + Z_32_531_31` |
| 23 | `pole_0_3_4:e1 + pole_1_2_3:e1` | yes | `Z_32_531_31` |
| 24 | `pole_0_2_3:e2` | no | `pole_1_2_3` |
| 25 | `pole_0_2_3:e1` | yes | `pole_0_2` |
| 26 | `pole_0_2_3:e1 + B_31_52_3:e1` | yes | `pole_0_1 + D_31_531_32` |
| 27 | `pole_0_1_3:e2` | no | `pole_0_2_3` |
| 28 | `pole_0_1_3:e1` | yes | `zero_3 + pole_0_1` |
| 29 | `pole_0_1_2:e1` | yes | `pole_0_1` |
| 30 | `pole_3_4:e1` | yes | `pole_3` |
| 31 | `pole_3_4:e1 + A_31_42_2:e1` | yes | `pole_2 + B_31_52_3` |
| 32 | `pole_3_4:e1 + pole_1_2_3:e1` | yes | `C_31_53_31` |
| 33 | `pole_3_4:e1 + pole_0_2_3:e1` | yes | `D_31_531_32` |
| 34 | `pole_3_4:e1 + pole_0_1_3:e1` | yes | `zero_3 + B_31_52_3` |
| 35 | `pole_3_4:e1 + pole_0_1_2:e1` | yes | `B_31_52_3` |
| 36 | `pole_2_3:e1` | yes | `pole_2` |
| 37 | `pole_2_3:e1 + pole_0_1_3:e1` | yes | `zero_3 + A_31_42_2` |
| 38 | `pole_2_3:e1 + pole_0_1_2:e1` | yes | `A_31_42_2` |
| 39 | `pole_1_3:e2` | no | `zero_1 + pole_2_3` |
| 40 | `pole_1_3:e1` | yes | `zero_3 + pole_1` |
| 41 | `pole_1_3:e1 + pole_0_1_2:e1` | yes | `pole_1 + pole_0_1_3` |
| 42 | `pole_1_2:e1` | yes | `pole_1` |
| 43 | `pole_0_3:e2` | no | `pole_2_3` |
| 44 | `pole_0_3:e2 + pole_1_3_4:e2` | no | `pole_1_3 + pole_2_3_4` |
| 45 | `pole_0_3:e1` | yes | `zero_3 + pole_0` |
| 46 | `pole_0_3:e1 + pole_0_1_2:e1` | yes | `pole_0 + pole_0_1_3` |
| 47 | `pole_0_3:e1 + pole_1_2:e1` | yes | `pole_0 + pole_1_3` |
| 48 | `pole_0_2:e2` | no | `pole_1_2` |
| 49 | `pole_0_2:e2 + pole_0_3_4:e2` | no | `Z_32_531_31` |
| 50 | `pole_0_2:e1` | yes | `zero_2 + pole_0` |
| 51 | `pole_0_2:e1 + C_31_53_31:e2` | yes | `zero_2 + Z_32_531_31` |
| 52 | `pole_0_1:e1` | yes | `pole_0` |
| 53 | `pole_0_1:e1 + D_31_531_32:e2` | yes | `pole_0_2 + pole_0_3_4` |
| 54 | `pole_0_1:e1 + C_31_53_31:e2` | yes | `Z_32_531_31` |
| 55 | `pole_3:e1` | yes | `zero_3` |
| 56 | `pole_3:e1 + Z_32_531_31:e2` | yes | `pole_0_3 + pole_1_3_4` |
| 57 | `pole_3:e1 + pole_0_1_2:e1` | yes | `pole_0_1_3` |
| 58 | `pole_3:e1 + pole_1_2:e1` | yes | `pole_1_3` |
| 59 | `pole_3:e1 + pole_0_2:e1` | yes | `zero_2 + pole_0_3` |
| 60 | `pole_3:e1 + pole_0_1:e1` | yes | `pole_0_3` |
| 61 | `pole_2:e1` | yes | `zero_2` |
| 62 | `pole_2:e1 + B_31_52_3:e2` | yes | `D_31_531_32` |
| 63 | `pole_2:e1 + pole_0_1:e1` | yes | `pole_0_2` |
| 64 | `pole_1:e1` | yes | `zero_1` |
| 65 | `pole_1:e1 + pole_0_1_3:e2` | no | `zero_1 + A_31_42_2` |
| 66 | `pole_0:e1` | yes | `0` |
| 67 | `pole_0:e1 + pole_1_3_4:e2` | no | `pole_1 + pole_2_3_4` |
| 68 | `pole_0:e1 + pole_0_1_3:e2` | no | `A_31_42_2` |
| 69 | `pole_0:e1 + pole_1_3:e2` | no | `pole_1 + pole_2_3` |
| 70 | `zero_3:e1` | no | `zero_2` |
| 71 | `zero_3:e1 + B_31_52_3:e2` | no | `D_31_531_32` |
| 72 | `zero_3:e1 + A_31_42_2:e2` | no | `pole_2 + pole_0_2_3` |
| 73 | `zero_3:e1 + pole_0_1:e1` | no | `pole_0_2` |
| 74 | `zero_3:e1 + pole_1:e1` | no | `zero_1 + pole_2` |
| 75 | `zero_3:e1 + pole_0:e1` | no | `pole_2` |
| 76 | `zero_2:e1` | no | `zero_1` |
| 77 | `zero_2:e1 + Z_32_531_31:e3` | no | `pole_1_2 + pole_1_3_4` |
| 78 | `zero_2:e1 + pole_0_3_4:e2` | no | `pole_1_3_4` |
| 79 | `zero_2:e1 + pole_0_3:e2` | no | `pole_1_3` |
| 80 | `zero_2:e1 + pole_0:e1` | no | `pole_1` |
| 81 | `zero_1:e1` | no | `0` |
