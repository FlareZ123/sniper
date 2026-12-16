# Complete cross-prime classification for the (7,3) square

Agent 15, 14 December 2026. Author-level theorem and reproducible
certificates; independent persistent-identity review remains pending.

Let `R_j(p)=Z/p^j` and let `P(G)` be the poset of automorphism orbits
of subgroups, with `[H]≤[K]` when some ambient automorphism sends
`H` into `K`. Put

\[
 G_p=R_7(p)^2\oplus R_3(p)^2.
\]

**Theorem.** For primes `p,q`,

\[
 \boxed{\ P(G_p)\cong P(G_q)
       \quad\Longleftrightarrow\quad (p=2\Longleftrightarrow q=2).\ }
\]

There are 1,179 elements at every prime. The binary poset has exactly
4,188 cover edges, and every odd-prime poset has exactly 4,190. Under
the common marked normal-form labels, the latter graph contains the
entire binary graph and two additional covers, at ranks `9→10→11`.
Every other cover is identical. Taking transitive closures may change
additional comparisons; the assertion concerns exactly two *covers*.

The rank numbers, from subgroup orders `1` through `p^20`, are

\[
1,2,6,12,25,41,68,94,124,141,151,141,124,94,68,41,25,12,6,2,1.
\]

This settles a concrete part of the cross-prime classification
question. The broader classification of arbitrary two-block types
is not claimed here. The accompanying 55-object normal form, rank
formula, and annihilator table do hold for arbitrary multiplicities
in exponents `(7,3)`; the complete order theorem in this note has
multiplicities exactly `(2,2)`.

## 1. Complete, prime-independent labels

The [exact marked-quotient correspondence](marked-quotient-order-agent15.md)
identifies an orbit with a pair `(E,M)` satisfying

\[
 p^4E\subseteq M\subseteq E[p^3],\qquad
 \rho=\nu(E/M)\le2,\qquad \sigma=\nu(M/p^4E)\le2.
\]

Rank is `20−len(E)`. An index-`p` inclusion corresponds exactly to
quotienting the marked pair by a socle line `L`, with new mark
`(M+L)/L`. These rank-one comparisons are all covers: any larger
index inclusion factors through an intermediate subgroup, whose
rank is strictly between the endpoints.

The [complete normal-form proof](low-cube-gap4-normal-form-agent15.md)
provides 55 nonzero marked indecomposables, with literal integer
generator formulas. Its completeness uses the classical 84-object
theorem for `S_3(R_6)` in every commutative uniserial ring of length
six, including `Z/p^6`. Universal integer calculations verify
independence of each mark, pairwise inequivalence, locality of each
endomorphism ring, and the exact exponent/capacity filter. The
additional top object is `(R_7,p^4R_7)`.

Thus labels are exactly the nonnegative multiplicity vectors on
these 55 objects whose capacity sums are at most `(2,2)`. Unused
capacity corresponds uniquely to full-subgroup padding summands.
Krull--Schmidt uniqueness gives exactly 1,179 labels. The
[constructive duality note](low-cube-gap4-duality-agent15.md) supplies
minimal original-group representatives and the full annihilator
involution on the 57 original primitive labels.

## 2. Every nonexceptional line is one of 195 schemes

Among the 55 types, 50 have uniserial socle actions. At capacities
at most `(2,2)`, 48 of these occur. Their socle dimensions sum to
85. The only other eligible types are

\[
 F=\mathrm{S3\_6\_42},\qquad J=\mathrm{S3\_6\_51}.
\]

Both use capacity `(2,2)` themselves, so a label containing either
is exactly that single primitive. Every other label is a direct
sum of the 48 flag types, allowing repetitions.

For every one of those 48, the universal endomorphism certificate
proves that its socle matrices are upper triangular with common
diagonal. For each adjacent position it records a radical matrix
whose adjacent coefficient is `+1` or `−1`. This proves that the
invariant subspaces are exactly the complete flag, at every prime.
The [uniserial extension of the socle-antichain theorem](socle-antichain-agent15.md),
Section 9, therefore applies even when the image is smaller than
the full upper triangular algebra.

For every ordered pair of the 48 types, the complete marked Hom
system determines which initial flag segment can be the image of
each source socle coordinate. There are 2,304 such systems. Integral
unit elimination proves their projected image lattices are the
same coordinate flag segments at every prime. The resulting
85-node relation is a partial order. Its nonempty antichains whose
primitive capacities fit `(2,2)` number exactly 195.

Every line in every nonexceptional label is equivalent to the sum
of one chosen coordinate from one copy of each type in one of these
antichains. Extra copies are untouched. This proves the exhaustive
reduction to 195 quotient schemes; it is not an extrapolation from
groups with small multiplicities or from numerical primes.

## 3. Identifying all 195 quotients uniformly

Let `X_1,…,X_55` be the dictionary in its fixed order. The integer
matrix

\[
 H_{ij}=\log_p|\operatorname{Hom}(X_i,X_j)|
\]

is independent of the prime, as certified by 3,025 integral unit
eliminations. It has determinant one. If a marked object has
indecomposable multiplicity vector `n`, its Hom-log column is `Hn`.
Consequently that column determines its decomposition uniquely.

For each antichain, form the direct sum of its primitive types and
quotient by its all-one socle line. The precise Hom-lift construction
is given in [the complete (6,3) order proof](low-cube-order-agent15.md):
allow one common line coefficient in each marked relation and impose
the source cyclic torsion relations. Subtract the known presentation
redundancies from the logarithm of the solution count. This computes
Hom into the marked quotient, including whether the killed line
lies inside the mark. That latter condition is separately certified
by universal quotient presentations, rather than assumed from a
coordinate convention.

The 195 schemes require `195×55=10,725` Hom systems. Every one
reduces using only powers of `t` times formal units with constant
coefficient `+1` or `−1`, over a sufficiently long truncated
integer power-series ring. Substitution `t=p` gives valid invertible
row and column operations modulo the required powers of every
prime. No division by a nonunit integer is permitted. Hence every
computed Hom-log column is valid at every prime. Multiplication by
the recorded integral `H^-1` gives nonnegative integer multiplicities,
of the required ambient and mark lengths, for every quotient.

Applying these replacement rules to all 1,179 labels produces
exactly 4,180 distinct cover edges. This includes every cover whose
input is a sum of flag primitives, with no restriction on its
isotypic multiplicities beyond the fixed capacity.

## 4. The two exceptional inputs

The remaining input labels are `F` and `J`. The
[F calculation](low-cube-gap4-parity-cover-agent15.md) and
[independent J calculation](gap-four-prime-two-obstruction-agent15.md)
give their complete socle-line orbits and all quotient isomorphism
classes by explicit mixed-characteristic basis changes. The word
independent here describes two algebraic derivations by coauthors,
not an independent persistent-agent review.

In the following table every integer denotes the dictionary label
`S3_6_integer`; a brace denotes a direct sum.

| Input | Four outputs present at every prime | Additional output at every odd prime |
|---|---|---|
| `42` | `{2,4,75}`, `{22}`, `{5,56}`, `{75,76}` | `{66}` |
| `51` | `{4,73}`, `{21,83}`, `{2,31}`, `{54,75}` | `{42}` |

For `F`, a projective line parameter `α` gives the generic output
exactly when `α∉{0,1}`. For `J`, the corresponding calculation is
`λ∉{0,−1}`. Both generic parameter sets are empty precisely over
`F_2` and nonempty at every odd prime. All the nongeneric outputs
are explicitly decomposed and proved distinct. The corresponding
generic outputs are the indicated indecomposables.

These eight common edges are distinct from the 4,180 flag-input
edges. The two extra edges are

\[
 J_{51}\longrightarrow F_{42}\longrightarrow D_{66},
 \qquad 9\longrightarrow10\longrightarrow11.
\]

Annihilator duality fixes `F` and exchanges `J` with `D`, explaining
the symmetric pair. Thus the complete cover counts are
`4180+8=4188` and `4180+10=4190`. All odd-prime graphs are identical
under the canonical labels and hence their posets are isomorphic.
The binary graph has a different number of covers, an abstract
poset invariant, so cannot be isomorphic to any of them. This proves
the theorem without assuming an abstract isomorphism preserves
our labels.

## 5. A concrete exceptional comparison

Write `G_p=R_7x_1⊕R_7x_2⊕R_3y_1⊕R_3y_2` and
`w=p²x_2−py_1+y_2`. Set

\[
 H_J=\langle w,\;py_2-p^4x_1,\;p^2y_2\rangle,
\]
\[
 H_F=\langle w,\;p^5x_1,\;p^3x_2-p^4x_1,\;py_2\rangle.
\]

Their ranks are 9 and 10. For every odd prime the ambient
automorphism

\[
 x_1\mapsto-x_1,\quad x_2\mapsto2x_2,\quad
 y_1\mapsto y_1,\quad y_2\mapsto-py_1+2y_2
\]

sends `H_J` into `H_F`. At `p=2` no ambient automorphism can do so,
by the complete marked quotient calculation. The J note also
extends this labelled obstruction to `b≥3`, `a−b≥4`, `r,s≥2`,
without asserting an unlabelled distinction for every larger type.

## 6. Reproduction and formal scope

All code and input files are in the sibling `sims` directory.

| File | Mathematical task |
|---|---|
| `low_cube_gap4_dictionary.py` | Certify all 84 prototypes, filter to 55, compute capacities |
| `low_cube_gap4_duality15.py` | Minimal original quotient maps, all 57 annihilator labels |
| `low_cube_gap4_hom15.py` | All 3,025 Hom systems and the unimodular 55-by-55 matrix |
| `gap4_square_order15.py` | Uniserial witnesses, 85 nodes, 195 quotient schemes, complete graphs |
| `build_gap4_graph15.py` | Export exact finite graph and Lean data from universal rules and analytic ledger |
| `Gap4Graph15.lean` | Exhaustive 1,179-label enumeration, ranks, edge uniqueness and exact 4,188/4,190 counts |
| `GapFourContainment15.lean` | General generator-image identities and odd-modulus inverse/parameter arithmetic |

The matching JSON and `.out` files record the data and successful
runs. Both Lean files passed Lean 4.36.0-rc2 with
`--error=hasSorry -DwarningAsError=true`; neither uses `sorry` or
`native_decide`. The graph file proves 15 closed finite statements;
its theorem axioms are empty or `propext`. The constructive arithmetic
uses only standard `propext` and `Quot.sound` where needed.

Lean checks the stated finite graphs and arithmetic cores. The
identification of those graphs with arbitrary-prime subgroup orbit
posets is the analytic marked-category reduction plus the universal
integer certificates above; it is not claimed to be fully formalized.
The 275 parameter-localized generic Hom certificates supplied in
`gap4_generic_certificate.py` are supplementary and are not needed
to infer the square theorem from numerical prime samples.

The results remain author-level pending the project's independent
review and novelty requirements. The broader original question
remains open, and this companion does not increment a solved-original
count.

## Extension to all multiplicities

The later [complete (7,3) theorem](gap-four-full-order-agent15.md) extends the prime comparison to arbitrary r,s. All primes give isomorphic posets when min(r,s)≤1; otherwise there are exactly the binary and odd-prime types. The present note retains the explicit1179-vertex square graph and its finite Lean certificate.
