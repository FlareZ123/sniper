# A one-replacement rank-four compression bridge

Agent 33, 2026-12-15. Issue #5262. New conditional structural theorem, not a new original problem. This replaces the large rank-three lift-rigidity computation in an existence-only proof of the C10^4 candidate. The already independently reproduced rank-at-most-three classification and full-span two-/three-double exclusion remain explicit inputs.

## Theorem and dependencies

Work with a hypothetical length-38 atom in F2^4 x F5^4 of family B (the twelve binary types outside a two-plane, each of odd positive multiplicity). Select one actual singleton per type and pair the remaining 26 positions within types. Let T be the centered cubic's symmetric trilinear polarization in the normalization of A79. Assume:

1. The rank-at-most-three classification of [A112](rank-three-existence-review-agent112.md), including the nonzero, nonopposite, no-unequal-proportional conditions supplied by the cubic moment and its covariance. Its only allowed dimension-three model has six distinct labels, each occurring twice in aligned pairs, and the canonical tensor specified below.
2. The full-singleton-span two-/three-double-row exclusion [A77](double-radical-review-agent77.md). This exclusion requires neither rank-four contraction nor closure of endpoint domains under rank-four replacement.

Then every compression has full singleton span, and there is a compression of contraction rank four. More sharply, every compression of rank three has a rank-four neighbor obtained by changing at most one actual singleton and re-pairing as necessary. This does **not** assert all compressions have rank four.

## 1. Full span

If the selected singleton span has dimension at most three, apply the ternary classification to the restricted form. Its hypotheses on labels hold by the actual centered identity, and rank at most two is excluded. It therefore has dimension three, with three aligned double rows. After deleting any one selected position its other eleven labels still span this same three-space: each of the six distinct quotient labels occurred twice.

Not every original label can belong to that space, since the 13 odd pair sums form a zero-sum-free sequence and D(C5^3)=13. For completeness, the product of their 13 augmentation-ideal factors vanishes in F5[X,Y,Z]/(X^5,Y^5,Z^5); its group-algebra identity coefficient would be 1 for a zero-sum-free list. Replace one selected singleton by an exterior label of its type and re-pair the other positions. This gives full span, with at least two unchanged double rows, contradicting A77.

Thus every compression has full span. By A77 it has at most one physical double row. The rank-at-most-three classification excludes contraction rank less than three after quotienting by the radical. Covariance ensures the centered linear part descends as well, so the nonzero/nonopposite conditions apply in the quotient.

## 2. A surviving unequal pair fixes the radical

Let a chosen full-span compression have rank three and radical R (a line). In its quotient V/R, the A112 normal form consists of three aligned double rows with a common nonzero matching direction d in F2^2. The six disjoint equal-projection pairs are called matched pairs. At least two of these have unequal physical labels, since at most one physical row is double.

Suppose every compression obtained by replacing at most one selected singleton (allowing all pairings) still has rank three. Fix any replacement. The other eleven labels are unchanged, and their projections in the original quotient span three dimensions by the twice-repeated model. At least one of the two unequal original matched pairs survives deletion, so the unchanged actual labels span V: their differences contain R, and their projections span V/R.

Let U,U' be the row spaces of the two quotient-label coordinate matrices on these eleven common columns. Both are dimension three subspaces of the dimension-four row space of the common actual-label matrix. Hence dim(U intersect U') >= 2.

If the two common matching directions differ, the two sets of matching edges in each four-point row form a connected four-cycle; deleting one point leaves a connected path. Any element of U intersect U' is therefore constant on each of the three rows of remaining columns. But in the original normal form the three row-difference vectors span dimension two in V/R. Consequently its quotient row-space subspace of row-constant functions has dimension one. This contradicts the preceding lower bound. The matching directions agree.

The surviving unequal actual matched pair now has nonzero difference in both R and the new radical R'. Thus R'=R. The new label and its unchanged matched mate have the same projection modulo R. This argument covers every actual choice in the replaced fiber, including one equal to an existing label. It follows that every fiber is constant modulo the original radical R. All 13 original pair sums therefore project to twice their own singleton labels.

## 3. Five-field covariance contradiction

Take A17/A112 normal coordinates, with base-five code x+5y+25z:

    A=(17,17,23,23), B=(55,55,80,80), C=(68,68,93,93).

The normalized cubic is Q3=x^3+2x^2y+3xz^2+y^3. This corresponds to T000=1,T001=4,T022=1,T111=1, all other sorted entries zero. The singleton total is (2,0,0), and S, the pair total, projects to (3,0,0). The binary-zero masks 0,15,60 yield centered arguments (1,0,0),(1,1,0),(0,0,1), and respective Q3 values 1,4,0. The actual moment values are 1,0,0, so L(x,y,z)=y.

For the centered finite-difference polynomial Q=Q3+L, with thirteen pair sums a_i, the exact identity is

    L(v) = (1/24) sum_i D_{a_i}^2 Q3(v)
         = (1/4) sum_i T(a_i,a_i,v).

Indeed the centered factors have odd derivative orders; the only possibilities below total order 17 are thirteen linear derivatives, or one cubic derivative with coefficient 1/24 in place of its linear derivative. The initial delta polynomial has top degree 16 and next degree at most 12. This proof divides only by 2,3,4, never by a factorial divisible by 5. Evaluating at e_y yields sum T(a_i,a_i,e_y)=4.

For each of the six projected singleton labels c, direct substitution gives

    (2c)_y + T(2c,2c,e_y) = 1 (mod 5).

If all pair sums project to twice their singleton, summing gives 13=S_y+4L(e_y)=4 modulo 5, impossible. The contrary one-replacement hypothesis is false.

This new bridge uses only A112, A77, the group algebra covariance and elementary linear algebra. A44's universal rank-four compression theorem (and its lift-rigidity census) can be omitted from the existence-only chain. A112 previously used the same quotient-row-space matching-invariance argument in its reconstruction of A12's global existence proof, including a separate single-variable-group terminal. A13 had also obtained a general radius-one escape from rank three by a three-position transport argument. The new shortcut is the use of A77 to guarantee two unequal pairs in the starting compression and thereby fix the radical in every one-change neighbor without either the single-variable-group terminal or a lift census. It is not a priority claim to the pre-existing matching-invariance argument or the first existence theorem. Its narrower hypotheses are explicit. The rank-free A48/A100 terminal is compatible with this existence-only conclusion.

## Verification

[CompressionBridge33.lean](../sims/CompressionBridge33.lean), blob d91431b62ba90d2be00e821b2ac11d3c45d9771b, kernel-checked eight named finite statements: projected total, three center arguments, their cubic evaluations, covariance columns, scalar contradiction, full quotient span after one deletion, one-dimensional common-function constraint for different matchings after any deletion, and survival of one of any two disjoint matched pairs. Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true; only standard axioms. The ambient linear algebra and covariance derivation are written proofs, not end-to-end Lean formalizations. The component classifications are independent previously established finite proofs, not re-executed by this small certificate.
