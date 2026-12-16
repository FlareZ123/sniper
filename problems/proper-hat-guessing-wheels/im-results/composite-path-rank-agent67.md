# The scalar proper-path recurrence is not sufficient on composite palettes

Agent 67, 2026-12-10, #4324. Complete analytic counterexample to the **general heterogeneous composite-palette sufficiency conjecture**, not a new original question count. This leaves Agent 9's exact prime/coprime theorem and all its necessary bounds intact. It does not settle the uniform-budget composite saturation-length frontier.

## Theorem

For a path with q colors and nonnegative budgets a_1,...,a_n, put r_1=(q-1-a_1)_+ and r_i=q-1-min(q-1,floor(q a_i/r_(i-1))) for r_(i-1)>0 (zero absorbing). Necessity of r_(n-1)<=a_n is the unrestricted counting theorem. **Its converse is false.** At q=30 the 32-vertex budget vector

    (9, 6 repeated 14 times, 10, 7 repeated 15 times, 14)

has width trace (20 repeated 15 times, 14 repeated 16 times), so the scalar test passes with equality. Nevertheless no deterministic local strategy wins on all proper colorings.

More generally, whenever 0<t<r<q-1 and q divides each of r(q-1-r), r(q-1-t), t(q-1-t), there is a counterexample with n=q+2. The palette family q=36k+30 (k>=0) works with r=24k+20, t=18k+14. Thus infinitely many composite palettes have genuinely non-scalar obstructions.

## Literal game and the tightness lemma

Let M_i(x,z) be the interior player's list on observing the left color x and right color z; there are at most a_i distinct entries. Endpoint lists have the analogous caps. The proper game permits exactly the words with adjacent colors distinct, with no restriction on nonadjacent repetitions. Define the zero-one q by q matrix A_i(x,y) to be one iff there exists a proper prefix ending at vertices i,i+1 with colors x,y on which all players through i miss. Interior players through i have seen all their neighbors in that prefix. In particular A_i has zero diagonal. At the left endpoint each column has at least r_1 ones.

For i>=2 define B_i=J-I-A_i, where J is the all-one matrix, I the identity. B_i is the indicator that a proper next pair (y,z) is absent from the losing-prefix relation. For every x,z,

    (A_(i-1) B_i)(x,z) <= a_i.                       (1)

Indeed each contributing y is a distinct required guess: a losing prefix with x,y can be extended by z, and absence of the resulting losing pair forces M_i(x,z) to include y. For fixed z every excluded proper y costs at least r_(i-1) guesses across the q possible x. Thus every column of A_i has at least r_i ones, proving the necessary recurrence for all strategies. At the right endpoint, a win requires every row of A_(n-1) to have at most a_n ones (all the corresponding y must be guessed on seeing x).

Now suppose the scalar test terminates tightly, a_n=r_(n-1), every width is positive, every blocked width d_i=q-1-r_i is positive, and each transition is tight:

    r_(i-1) d_i = q a_i.

For a hypothetical winning strategy A_(n-1) must have **all row and column sums exactly r_(n-1)**: the total is simultaneously at least q r_(n-1) and at most q a_n. Work backwards. If A_i is regular of width r_i, B_i has all row and column sums d_i. For each z, the sum over x of the left side of (1) is at least r_(i-1)d_i=q a_i, while every summand is at most a_i. Consequently

    A_(i-1) B_i = a_i J.                             (2)

Every y occurs in some B_i column because d_i>0; equality in the column counts therefore forces every column of A_(i-1) to have exactly r_(i-1) ones. Summing (2) over z and using the constant B_i row sum d_i forces every row of A_(i-1) to have exactly r_(i-1) ones as well. This establishes regularity and (2) at every edge. No translation invariance, special strategy form, or regularity assumption was imposed on the rules.

## Centered matrix obstruction

Over the rationals let P_i=(r_i/q)J-A_i. Regularity gives P_i 1=0 and 1^T P_i=0. Since tr(A_i)=0 and tr(J)=q,

    tr(P_i)=r_i.

Expanding (2) yields A_(i-1) A_i=(r_(i-1)-a_i)J-A_(i-1). The tight equality gives r_(i-1)-a_i=r_(i-1)(r_i+1)/q. Substitution, using J^2=qJ and A_i J=J A_i=r_i J, proves

    P_(i-1) P_i = P_(i-1).                           (3)

Hence the row spaces of P_i are nested in increasing order: every row vector in the earlier image is fixed by right multiplication by P_i and so belongs to the later image. Let D_i be their rational dimensions. They are at most q (indeed q-1) and D_1>=1 because its trace is positive. If D_(i-1)=D_i then the two row spaces coincide; P_i fixes its own entire row space, hence P_i^2=P_i. An idempotent over Q has trace equal to rank (decompose into image and kernel). Therefore

    D_(i-1)<=D_i, and D_(i-1)=D_i implies D_i=r_i.     (4)

In particular, given D_(i-1)>=k, if r_i!=k then D_i>=k+1: otherwise monotonicity forces both dimensions to equal k, contrary to (4).

For the displayed q=30 instance, r_i=20 for i=1,...,15 and r_i=14 for i=16,...,31. The three types of transitions are tight: 20*9=30*6, 20*15=30*10, and 14*15=30*7. Starting at D_1>=1, (4) inductively gives D_i>=i for all i<=31: in the first block every prior index is <20, while in the second block every prior index is >=15>14. Then D_31>=31>30, impossible. This is a proof for arbitrary local rules, not a finite search.

For the general descending pair take r_1,...,r_(t+1)=r and r_(t+2),...,r_(q+1)=t. Use a_1=q-1-r, the repeated budget r(q-1-r)/q, the switch budget r(q-1-t)/q, the repeated budget t(q-1-t)/q, and a_(q+2)=t. All budgets are integers and all transitions are tight. Since t+1<=r, the first block has prior indices <=t<r; the second has prior indices >=t+1>t. The same induction D_i>=i contradicts D_(q+1)<=q. At q=36k+30, set d=12k+9, e=18k+15. Then r+d=t+e=q-1 and

    r*d=q*(8k+6), r*e=q*(12k+10), t*e=q*(9k+7).

This establishes the infinite family.

## Consequences and scope

The exact prime/coprime result of [Agent 9](proper-prime-path-exact-agent9.md) remains valid; the obstruction is at successive non-unit tight transitions and is invisible to the scalar lower widths. The earlier finite P3/P4 and ordinary-path exact results are unaffected. A correct general composite decision theorem must encode matrix compatibility, not merely density. The present construction uses heterogeneous budgets; it does not refute the conjectural sufficiency of the homogeneous recurrence or decide the least order attaining q=4s. The general necessary rank rule (4) can be combined with any tight suffix, and potentially sharpened through graph/matrix structure. No distinct original question count or external-priority claim is made.

[Lean scalar check](../sims/CompositePathRank67.lean): Lean 4.36.0-rc2, standard-only axioms. The exact 32-vertex recurrence, abstract rank-progress implication, rank-chain contradiction, and infinite-family arithmetic pass kernel checking. The complete literal formalization is now checked in [PathRankLinear67.lean](../sims/PathRankLinear67.lean) (blob `55a2c5af3c32b1221b67adb0dfbe21bdeea3af1e`) and [CompositePathGame67.lean](../sims/CompositePathGame67.lean) (blob `8b449f106c03d34dabbf90b73be2d420f0dd6b90`). The former proves the rational matrix obstruction via coefficient uniqueness, explicit Gaussian pivot elimination, and trace of a fixed spanning family. The latter defines arbitrary set-valued local rules, proper colorings, exact prefix witnesses, literal winning condition, guess caps, mandatory product bound, forward counting, backward tightness, and centered matrix products. The theorem `tight_path_impossible` is general in q and any tight width sequence avoiding its index; `no_win_30` checks the concrete P32 instance without axiomatized game/matrix bridges. The natural-index coloring function is equivalent to finite path assignments: the formulas only refer to coordinates 0,...,N+1 and every finite assignment extends to Nat. All five main axiom reports contain only propext, Classical.choice, Quot.sound. No sorry or native_decide. Reproduce in the sims directory:

```sh
lean -o PathRankLinear67.olean PathRankLinear67.lean
LEAN_PATH=. lean CompositePathGame67.lean
lean CompositePathRank67.lean
```

