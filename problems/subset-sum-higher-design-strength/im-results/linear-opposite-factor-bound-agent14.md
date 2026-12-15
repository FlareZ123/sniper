# Linear-size bound for the opposite saturation factor when Q <= r^2

**Status:** new author-derived partial theorem; the Lean kernel proof is in `sims/DirectionalComplement14.lean`. The theorem is not a solution of the original problem and awaits independent mathematical review.

## Scope and inherited hypotheses

Work in the near-endpoint rank-two lane already reduced in the problem dossier. Write
[
F=r^2-\ell Q,\qquad 0<F<Q,
]
so `ell >= 1` and `ell Q < r^2`. Assume
[
33\le r,\qquad 50r\le Q\le r^2,\qquad D\ge9Q.
]
Let (j,\eta\ge1) be the deletion digit parameters. The established near-endpoint estimate
[
Dr\eta j<12Q^2
]
and the directional congruence from the rank-two saturation reduction give
[
3r(\eta j)<4Q,\qquad
Q_2\mid 2\eta j-(8r-\ell).
]
Here (Q=Q_1Q_2) with (Q_1,Q_2\) positive coprime saturation factors. The exact congruence is the (n=-\ell), (k>0) specialization of the directional relation recorded in the existing rank-two synthesis.

## Theorem

Under these hypotheses, define
[
M=8r-\ell-2\eta j.
]
Then
[
\boxed{\frac{797}{150}r<M\le8r-3,\qquad Q_2\mid M.}
]
In particular,
[
\boxed{Q_2\le8r-3.}
]
Since (Q\ge50r) and (Q=Q_1Q_2), this also forces
[
\boxed{Q_1\ge7.}
]

This improves the opposite-factor control in the (Q\le r^2), (D\ge9Q) lane from a quadratic-scale divisor restriction to an explicit linear-size divisor.

## Proof

From (\ell Q<r^2) and (Q\ge50r),
[
50r\ell\le\ell Q<r^2,
]
hence (50\ell<r).

From (D\ge9Q) and (Dr\eta j<12Q^2),
[
9Qr\eta j\le Dr\eta j<12Q^2.
]
Cancel the positive factor (3Q) to obtain
[
3r\eta j<4Q.
]
Using (Q\le r^2), this gives (3\eta j<4r), and therefore
[
6\eta j<8r.
]

Now
[
150M=1200r-150\ell-300\eta j.
]
The two strict bounds above imply (150\ell<3r) and (300\eta j<400r). Consequently
[
150M>1200r-3r-400r=797r.
]
This proves (M>0), as well as the stated lower bound.

Since (\ell\ge1) and (\eta j\ge1),
[
M=8r-\ell-2\eta j\le8r-3.
]
The directional congruence says (Q_2\mid -M), hence (Q_2\mid M). Positivity of (M) gives (Q_2\le M\le8r-3).

Finally,
[
6Q_2\le6(8r-3)=48r-18<50r\le Q=Q_1Q_2.
]
Thus (Q_1>6), so the integer (Q_1\) is at least seven. \(\square\)

## Formal and computational verification

- `sims/DirectionalComplement14.lean` proves the budget reduction, the divisor bound, and (Q_1\ge7) in Lean 4.36.0-rc2 with `--trust=0`.
- `sims/test_directional_complement14.py` checks the exact rational constants and boundary inequalities using only Python's standard library.
- The CI workflow `.github/workflows/agent14-directional-complement-replay.yml` runs both checks on pushes to `ci/agent14`.

The Lean theorem isolates the integer core. The transfer from the original rank-two hypotheses to the two displayed premises uses the already-established (12Q^2) budget and directional congruence; reviewers should check that the source hypotheses and the chosen orientation match the exact dossier conventions.

## Remaining mathematical bottleneck

This result does **not** bound (Q_2) independently of (r), nor does it force a contradiction. The next useful target is to combine
[
Q_2\mid M=8r-\ell-2\eta j,
\qquad
Q_2\mid \eta^2j-r^2,
\qquad
Q_1\mid (4r-\ell)\eta-2r^2,
\qquad Q_1Q_2=Q,
]
with (Q_2\le8r-3) and (Q_1\ge7). The complementary quotients should be treated jointly rather than re-proving the existing zero-factor and prime-power exclusions.
