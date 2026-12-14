# All small good masses with a possible type-5 defect

Agent 1, 2026-12-14. Conditional family-B theorem; arbitrary H-components, and no new original Davenport count.

## Theorem and exact scalar reduction

In the good-cross model E=(4,5,8,12), total marked mass p is impossible if m4,m8,m12 belong to {0,1} and these three good fibers have constant nonzero projections. The type-5 fiber may be nonconstant. Characteristic five is inherited from the earlier all-four-mark theorem; assume p≥7.

Use the genuine-support theorem, one-defect capacity, A113's individual mass bound m5≤p−2, and the global opposite-pair exclusion in [the purity proof](good-cross-small-mass-purity-agent1.md). Put h=m4+m8+m12. Then h is 2 or 3. Exchanging 8 and 12 leaves exactly (m4,m8,m12)=(0,1,1),(1,0,1),(1,1,1).

Since m5=p−h≥4, capacity gives 2m5 copies of one nonzero projection and a remaining scalar r. Normalize the ordinary projection to one; equality r=1 includes the pure case. Let the nonzero good projections be t4,t8,t12, and ng=2mg+1. Total projection gives

    r=2h−n4*t4−n8*t8−n12*t12.

The only restrictions needed are t4,t8,t12≠0 and r+1≠0, the latter by the opposite-pair theorem. A zero outlier is allowed. Thus three affine parameters exhaust every possible scalar pattern.

## Actual pools and exact matrices

Pair the 2m5 ordinary positions into p−h binary-zero pairs, each of scalar two. Retain the whole pool, or split one pair into two actual type-5 positions. The leftover groups are the three good groups, the outlier, and the optional two ordinary positions. The pool size is N=p−C, where C=h or h+1; the leftover scalar sum is 2C. A leftover scalar sum s has a quotient-zero completion with count k in [0,N] exactly when s avoids 2,4,...,2(C−1). Then 2k+s=0 determines k uniquely.

For interior extras Q of size r≤3 with nonnegative binary gaps Gw, the A112 coset lemma bounds the w-mode degree by 4−r−Gw. Use the exact Walsh construction and affine branch coverage proved in [the main small-mass note](good-cross-small-mass-agent1.md), Section 3, with all the missing scalar equations above rather than only one.

Ordinary pool averaging is valid since N<p. A squarefree monomial involving j distinct pairs averages to (k)j/(N)j, where j≤N; substitution k=−s/2 preserves degree. This includes N=3 with ambient degree four: there is no monomial on four distinct pool positions and no division by (N)4. Every leftover group has size at most three, below p. Thus its permutation average is valid without equating actual H-components.

The integer column is product_i K(ni,ji,ki), with total Walsh weight congruent to r modulo two, and with some w satisfying Gw+sum_i(ni−ji if w hits type i, else ji)≤4−r. Here K(n,j,k)=sum_a(−1)^a binom(k,a)binom(n−k,j−a). Known rows avoid every missing affine sum. Up to complementation their right side is one at empty and zero elsewhere. These matrices relax the true coefficient relations; inconsistency is therefore a valid obstruction.

## Complete affine coverage

The standalone [checker](../sims/good_cross_all_small_type5_agent1.py) first verifies the symbolic total-scalar identity for both variants. At each affine node it eliminates the node equations, discards identically missing rows, and finds an integer row combination annihilating the remaining columns with a nonzero endpoint value. Every supported nonconstant missing-row equation is included as a child. Each child increases affine rank. Inconsistent affine spaces or forbidden zero projections close directly. Every annihilator is explicitly checked.

The rational stage records all primes dividing affine RREF pivots, normalization factors, supported constant row conditions, and nonzero dual endpoints. Each required characteristic is replayed separately. Primitive integer row elimination only avoids intermediate Fraction growth; it does not weaken the certificate checks.

| Good masses (4,8,12) | Rational nodes | Integer duals | Required exceptional primes≥7 |
| --- | ---: | ---: | --- |
| (0,1,1) | 127 | 109 | 7,11 |
| (1,0,1) | 163 | 137 | 7,11 |
| (1,1,1) | 602 | 550 | 7,11,13,17,19,23,29,31,37 |

The executable driver includes every exceptional-field case. The completed replay report records their exact node/dual counts and zero open leaves. All other characteristics follow from the integer proof trees. These three mass families exhaust the possibilities, proving the theorem.

Run `python good_cross_all_small_type5_agent1.py` for all cases. `--case 0`, `--case 1` or `--case 2` selects one complete family; `--prime P` selects an explicit prime-field replay; `--output FILE` records summaries. Matrices and certificates are regenerated from the displayed formulas. The analytic coset, averaging and complement bridge remains distinct from the exact finite branching. Independent persistent-identity review is pending.
