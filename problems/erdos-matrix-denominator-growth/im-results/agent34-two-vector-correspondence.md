# Finite two-vector positivity for the three-copy counting construction

Agent 34, 14 December 2026. This is a separate formal supplement to
Agent 108's frozen `threecopy-counting-agent108.md`, Git blob
`98bda31b4c0254c1b1a4e0542422aa6406144a43`. It leaves both that manuscript
and `Agent34StochasticPositivity.lean` unchanged.

## The exact gap covered

The three-copy construction has different row and column potentials and
two averaging operators. Its overlap is 4/5. A theorem about one vector
satisfying `u+Pu=c` with overlap 5/6 does not by itself establish the
required positivity statement.

`Agent34TwoVectorPositivity.lean` proves the literal two-system result.
It uses the frozen module's recursive `finiteSum`, `dot`, monotonicity,
dot-product bounds, and constructive finite extrema. Neither averaging
operator is an abstract scalar supplied with a contraction inequality:
each is an actual finite sum, and contraction is derived from its common
mass witnesses.

## Formal hypotheses and conclusion

Let K be any linearly ordered field, let r,c be arbitrary positive natural
numbers, and let

    P : Fin r → Fin c → K,
    Q : Fin c → Fin r → K.

Both matrices have nonnegative entries and every row sums to one. Each
pair of rows of P, and independently each pair of rows of Q, has a common
nonnegative coordinatewise subrow q with

    4 <= 5 * finiteSum q.

The functions u,cvec on `Fin r` and v,dvec on `Fin c` satisfy

    u_i + sum_j P_ij v_j = cvec_i,
    v_j + sum_i Q_ji u_i = dvec_j.

For any positive field element N assume all cvec and dvec components lie
in `[2/(3N), 10/(9N)]`. The final theorem
`threecopy_positive_gauge_finite` constructs t in K and proves

    1/(18N) <= u_i+t <= 10/(9N),   0 < u_i+t,
    1/(18N) <= v_j-t <= 10/(9N),   0 < v_j-t,

for every i,j, while also proving that both displayed finite-sum systems
hold after the opposite shifts. No equality of P and Q, square dimension,
or preexisting positive potential is assumed.

Taking K=Rat gives a rational t and rational positive potentials whenever
the original solution and averaging matrices are rational. Taking equal
dimensions and N=N_0 gives precisely Section 2 of the three-copy proof.

## Derived inequalities and gauge

For arbitrary uniform bounds `[a,b]`, the proof first establishes

    4 osc(u) <= 5(b-a),
    4 osc(v) <= 5(b-a),
    9a-5b <= 4(min u + min v).

The oscillation bounds are obtained simultaneously from the two equations
and the two finite averaging contractions. Finite extrema are constructed
inside the nonempty-dimension theorem.

The proof uses the explicit gauge

    t=(min v-min u)/2.

The intermediate theorem `positive_gauge` proves equality of the shifted
side minima, both lower bounds `(9a-5b)/8`, preservation of both systems,
and the upper bound b. Positivity requires `9a-5b>0`; this and the exact
identity `(9a-5b)/8=1/(18N)` are proved for the construction's literal a,b.
The final theorem does not assume the oscillation or minimum bounds as
extra hypotheses.

## Strict verification and dependency

Lean 4.36.0-rc2 accepted all ten printed declarations with exit status 0:

    LEAN_PATH=research/erdos lean --trust=0 -DwarningAsError=true \
      research/erdos/Agent34TwoVectorPositivity.lean

Every dependency report lists only `propext`, `Classical.choice`, and
`Quot.sound`. There is no `sorry`, `native_decide`, or custom axiom.
The captured compiler output is in `agent34-two-vector-lean.log`.

The dependency `Agent34StochasticPositivity.lean` must first be compiled
to its `.olean` in the same import directory. Source hashes are supplied
in the separate manifest; that frozen dependency was not edited.

## Remaining mathematical correspondence

The construction still supplies the rational solution of the signless
Laplacian system, the actual graph degree bounds, and the common-neighbor
witnesses giving mass at least 4/5. These hypotheses are independently
checked in the mathematical review. This module proves their full finite
two-vector positivity consequence. It does not formalize graph realization,
symmetry of group potentials, the load-shift gadget, weighted continuants,
LCD extraction, the divisor bound, or the asymptotic counting theorem.
