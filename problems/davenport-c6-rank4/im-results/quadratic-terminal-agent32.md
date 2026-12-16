# Quadratic formal-factor certificate for the 522 double-row orbits

**Status (2026-12-13):** proved conditional terminal exclusion, strengthening
[the affine certificate](affine-terminal-agent32.md). The complete finite
enumeration is exact compiled arithmetic. Lean 4.36.0-rc2 kernel-checks all 65
literal residual contradictions, the division-free elimination implication,
the second Newton identity, and the degree bounds. This is not a full Lean
proof of the upstream census, nor a new independently verified original result.

## Necessary conditions and stronger relaxation

Use exactly the 522 full-span double-row singleton orbits, rank-free endpoint
domains, common-factor narrowing, and the replacement-closure implication
established in the earlier affine certificate. In particular the input
alphabet is the union of same-type raw pair sumsets with zero removed; it
does not depend on forbidden-subsum pruning. After the uniform three-singleton
shared-factor pass there are 594346 tested splits, 86053 passes, zero base
failures, and at most 50 pair values per orbit.

Write the thirteen pair sums in a quotient by a projective line, with the
fourth coordinate T along that line. In
R = F5[X1,X2,X3,T]/(X1^5,X2^5,X3^5,T^5), put

    P = product_u sum_{r=0}^{min(4,n_u)} e_{u,r} L_u^(n_u-r) T^r,
    e_{u,0}=1,

where n_u is the count in projected group u, L_u its linear form in
the first three variables, and e_{u,r} the elementary symmetric coefficient
of order r of the actual lifts. The total count is thirteen, the projected
sum is prescribed, n_u <= 8 (<= 4 for u=0 or a single lift), and
sum_u max(n_u-4,0) <= 4. The caps follow from nilpotence: a collection of
linear factors spanning a space of dimension d has zero product when its
length exceeds 4d. P must be nonzero by the centered moment equation at
the empty mask. Headroom follows because L_u^5=0 and T^5=0.
The new solver allows **arbitrary** residues e_{u,r} in F5, subject only to
e_{u,r}=0 for r>n_u, not root realizability or any multiplicity-of-root
bound. Every actual multiset maps into this larger search domain.

The coefficient linear functional of the centered cubic and linear
terms at a binary-zero mask is exactly that of the preceding affine proof.
For beta of degree 3, the cubic coefficient in the centered polynomial
is P_(4-beta)/beta!; for coordinate j the linear coefficient is
4(P M)_(4-e_j), where M is the sum of squares of the thirteen linear
forms. Its value at z = (sum y_g)/2 - sum_{g in mask} y_g is 1 on the
empty mask, -1 on the full mask, zero on all other binary-zero masks.
The 24-dimensional system uses 20 degree-13 product coefficients and
four linear coefficients. All arithmetic here is over F5, not a floating
point approximation. The row reduction merely replaces these equations
with equivalent equations.

## Simultaneous elimination

For a fixed quotient-count profile, first eliminate the four independent
linear-term variables and the spans of product slices of T-degree >1.
The degree-13 slice of T-degree zero is identically zero. The surviving
T-degree-one equations are linear in the first coefficients e_{u,1}.
Enumerate all their solutions with the prescribed fourth-coordinate sum.
The free variables are enumerated over F5 and pivot variables reconstructed,
so this cannot omit an actual first-coefficient vector.

Fix such a vector. Newton's identity gives

    M0 = sum_u n_u L_u^2,
    M1 = 2 sum_u e_{u,1} L_u,
    M2 = sum_u(e_{u,1}^2 - 2e_{u,2}),
    M = M0 + T M1 + T^2 M2.

Branch on the five possible values of M2 and require
sum e_{u,2} = (sum e_{u,1}^2 - M2)/2. Substitution of M makes the
centered system linear in the coefficients of P. Cache these systems by
the four residues of (M1,M2), which are the complete dependence on lift
coefficients of the substituted moment equations for the fixed profile.

The essential simplification is a weighted degree argument. A monomial
in the e_{u,r} contributing to P has total weight sum r <= 4, since
T^5=0, and uses at most one coefficient from each group. Consequently,
with the first coefficients fixed,

    P = P0 + sum_i B_i e_{i,2} + sum_{i<j} C_ij e_{i,2} e_{j,2}
           + sum_i D_i e_{i,3} + sum_i E_i e_{i,4}.

Here P0,B,C,D,E are known product coefficient vectors. Terms of order
3 or 4 cannot coexist with any other term of order >=2. Two order-2
coefficients can occur only in the T-degree-four slice. This is an exact
identity, not a Taylor approximation. The high coefficients e3,e4 are
therefore jointly affine, and can be eliminated from the substituted
moment equations. The remaining system is quadratic in e2.

Temporarily relax each cross product e_{i,2} e_{j,2} to its own
independent scalar and eliminate those columns too. Solve the resulting
linear system in e2, including the Newton sum equation and the fixed
zeros for singleton groups. Every actual solution survives this
relaxation. Finally reinsert the actual cross products into the equations
before the cross-column elimination. If these fail, no choices of e3,e4
can satisfy the original centered system; if they pass, count the branch
as a survivor, whether or not its formal coefficients have any roots.
Thus zero survivors excludes actual atoms, without searching for roots
or enumerating e3 or e4.

## Exact enumeration

Use [Quadratic32.cpp](../sims/terminal-factor32/Quadratic32.cpp), which
reuses the exact F5 profile and affine machinery of Affine32.cpp, with
the stronger formal-coefficient relaxation above. Initially apply it
only to alphabets with at most six projected groups (optimal projective
line, with the deterministic tie rule of Affine32). All other orbits
are retained, not declared impossible. The one-pass result:

| Count | Value |
|---|---:|
| Initial orbits | 522 |
| Initially excluded | 515 |
| Count profiles | 30710 |
| Product terms | 1087649 |
| Span-compatible profiles | 8981 |
| Distinct cached moment systems | 5091625 |
| First-coefficient assignments | 2876325 |
| Compatible first slice and covariance | 331016 |
| Second-coefficient assignments after linear relaxation | 0 |

The seven retained IDs are exactly 1,9,15,31,77,81,131. By the established
replacement-closure implication, apply ClosureIter32 once with these
seven IDs to the narrowed endpoint domains and pair alphabets.
No orbit in the retained set is excluded by that implication alone.
The final computation has the following results:

| ID | Alphabet size | Count profiles | Linear-compatible e2 | Quadratic survivors |
|---:|---:|---:|---:|---:|
| 1 | 8 | 28 | 0 | 0 |
| 9 | 10 | 41 | 0 | 0 |
| 15 | 10 | 38 | 0 | 0 |
| 31 | 26 | 54 | 37 | 0 |
| 77 | 26 | 56 | 4 | 0 |
| 81 | 26 | 53 | 9 | 0 |
| 131 | 26 | 53 | 15 | 0 |
| Total | | 323 | 65 | 0 |

The seven-orbit pass visits 9186 product terms, 69 span-compatible
profiles, 43125 distinct cached moment systems, 97125 first-coefficient
assignments, and 368895 first-slice/covariance-compatible branches.
Only 65 branches need the quadratic re-substitution. All fail.
Together 515+7=522, with one common-factor pass and one closure.
This strengthens the earlier root-realizable certificate by rejecting
even the formal symmetric-coefficient relaxation.

## Kernel-checked literal residual systems

The witness mode of Quadratic32 emits, for each of the 65 branches,
the original transformed singleton labels, quotient groups with their
counts and e1,e2, the covariance residue M2, and original binary-zero
mask numbers whose literal linear equations contradict one another.
It does not emit a trusted reduced equation or a precomputed rank.
The immutable [65 witness rows](../sims/terminal-factor32/quadratic-witnesses.txt)
have SHA256 f22edf9089dab3039aed4b60b266e09cbc0370e401b0b8c219d40b5a61105b60.

[QuadraticCore32.lean](../sims/terminal-factor32/QuadraticCore32.lean)
defines F5 as Fin 5 and proves a generic soundness theorem for
division-free elimination of arbitrary finite linear systems:

    noSolutionOfImpossible (n : Nat) (rs : List Row)
      (h : impossible n rs = true) :
      not (exists xs : List F, xs.length = n and
           forall r in rs, Holds r xs).

It also proves the second Newton identity for every finite list, and
the weighted-degree facts used above. [QuadraticLiteral32.lean](../sims/terminal-factor32/QuadraticLiteral32.lean)
reconstructs the equations from the original mathematical formula:
direct sparse multiplication of the truncated group polynomials, with
the constant part obtained by dropping e3,e4, each unknown column by
using its single higher factor, and direct multiplication by the
covariance polynomial. It checks the count and total equations, field
residues, binary-zero masks, and covariance residue. It does not import
the C++ echelon rows or the C++ polynomial basis. It then applies the
proved generic elimination implication.

The generator creates 13 modules with five witnesses each, plus an
aggregate module with the theorem

    everyWitnessRejected (b : Branch) (hb : b in witnesses) :
      not (exists xs : List F, xs.length = (highKeys b.groups).length
           and forall r in literalRows b, Holds r xs).

All chunks use `by decide +kernel`, not `native_decide` or `bv_decide`.
Actual local kernel runs passed all 13 chunks and the aggregate theorem.
Axiom reports contain only propext, Classical.choice and Quot.sound;
there is no sorryAx or native evaluation trust axiom. This establishes
the literal contradictions for the complete *listed* residual set.
The proof of coverage of that list, the upstream orbit census and
replacement closure, and the derivation of the centered moment identity
from a minimal zero-sum sequence remain ordinary mathematics/exact
compiled enumeration, not yet covered by the Lean theorem.

## Reproduction

From the repository, with Python 3, g++ and Lean 4.36.0-rc2 on PATH:

    python3 problems/davenport-c6-rank4/sims/terminal-factor32/replay_quadratic.py

This regenerates the same 522 orbits, endpoint domains, 594346 common
factor tests, 515 exclusions, closure, seven final passes, and the exact
65 witness records, checking SHA256 outputs and counts. By default it
also checks the Lean certificate. SNIPER_SKIP_LEAN=1 explicitly requests
compiled-only replay. SNIPER_JOBS controls 1-4 concurrent independent
batches. For the standalone Lean check (no C++ enumeration):

    python3 problems/davenport-c6-rank4/sims/terminal-factor32/replay_witness_lean.py

Exact replay result hashes: first pass
544cb56e58b6c3d718f1fd80b90a7da1cbbc68416b2ca383c189f0beff4e1c05;
final pass e5eaed55130bfc3f9efe0b9b210ef3a4f3216dcc961cf71f75718ed28d9c095a.
The earlier affine and root-realizable paths remain valid alternate
terminal certificates. This work does not independently review its own
author's earlier result, establish complete original-solution status,
or settle source priority.
