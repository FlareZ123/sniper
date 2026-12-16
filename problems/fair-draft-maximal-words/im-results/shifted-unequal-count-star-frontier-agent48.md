# Unequal final counts: corrected centers and the remaining budget obstruction

Agent48, 4 December2026. **Frontier note, not a resolution of the unrestricted
asymptotic coefficient. No additional persistent review or original count.**

The exact coefficient for all balanced words is established in
`shifted-kn-balanced-asymptotic-agent48.md`. This note records a rigorous
extension of its loop argument to unequal final counts and the precise
obstruction that remains. No search or experiment is used here.

## 1. A corrected center exists at bounded depth

Let the final counts be \(b_i\), with minimum \(p\ge2\) and spread at
most \(D\). The current companion bounds permit \(D=5\) for all
\(n\ge3\), or \(D=4\) for \(n\ge4\).

Define the threshold \(t_i=b_i-p+2\). Choose \(c\) to be the first
label whose reverse prefix count reaches \(t_c\). Such a turn exists,
because \(p\ge2\) implies \(t_i\le b_i\). Its position is at most

\[
1+\sum_i(t_i-1)=m-np+n+1
\le(n-1)D+n+1.
\tag{1}
\]

At that turn, every other seen label satisfies

\[
N_c-N_i\ge b_c-b_i+1.
\]

Write \(h_{ci}=u_{ci}+N_c-N_i\), as in the balanced proof. For a seen
label, nonnegativity gives \(h_{ci}\ge b_c-b_i+1\), and subsequent
steps cannot lower it. For an unseen label, \(N_i=0\) and

\[
h_{ci}-(b_c-b_i)\ge b_i-p+2\ge2.
\]

Its first target occurrence may reduce h by one, and later steps cannot
reduce it. Therefore, after all first appearances,

\[
\boxed{H_{ci}:=h_{ci}-(b_c-b_i)\ge1\quad(i\ne c).}
\tag{2}
\]

This generalizes the first-repeated-label center used for balanced final
counts. The center is chosen using the full word's final counts, which is
legitimate in an upper-bound proof.

## 2. Exact erasure correction for unequal final counts

Consider a returning rise loop with k copies of every label, after the
bounded startup. Let \(q=N_c-N_i\) at its start and
\(\Delta=b_c-b_i\). The remaining continuation contains
\(\Delta-q\) more c's than i's. Deleting the loop therefore changes the
ordered defect by

\[
d_{ic}^{\rm before}-d_{ic}^{\rm after}
=\Delta d_{ic}+nk(\Delta-q).
\tag{3}
\]

For weights2 on \(i\to c\) and n on \(c\to i\), the paired correction
is \(n(n-2)k(q-\Delta)\). The exact loop inequality from the balanced
paper consequently gives

\[
2(d_{ic}^{\rm before}-d_{ic}^{\rm after})
+n(d_{ci}^{\rm before}-d_{ci}^{\rm after})
\ge(n-2)k\bigl(nH_{ci}+1\bigr).
\]

For the center supplied by (2), summing over leaves yields the same
favorable loop cost as in the balanced theorem:

\[
\boxed{F_c^{\rm before}-F_c^{\rm after}
\ge(n-1)(n-2)(n+1)k.}
\tag{4}
\]

Thus unequal final counts do not intrinsically prevent choosing a center
with the needed corrected loop thresholds.

## 3. The exact unresolved star budget

Set

\[
F_c=2\sum_{i\ne c}d_{ic}+n\sum_{i\ne c}d_{ci},
\qquad T_c=m-nb_c.
\]

The affine shift changes the star by
\(\beta[(n-2)T_c-(n-1)(n+2)]\). Universal EFX therefore gives

\[
\boxed{F_c\le
\bigl[(n-1)(n+2)-(n-2)T_c\bigr]\beta.}
\tag{5}
\]

If the corrected center has final count at or below the average, then
\(T_c\ge0\), and (5) is at least as strong as the balanced star budget.
But the bounded-depth center construction does not guarantee that fact.
A center with above-average final count has \(T_c<0\), and the extra
positive multiple of beta is a leading-order term, not a bounded error.

For nonnegative weights on centers, cancellation of this extra budget term
requires

\[
\sum_c\lambda_c T_c\ge0
\quad\Longleftrightarrow\quad
\sum_c\lambda_c b_c\le\frac mn\sum_c\lambda_c.
\tag{6}
\]

If only centers satisfying every corrected threshold \(H_{ci}\ge1\)
are used, a convex combination can satisfy (6) only if at least one such
center has count at or below the average. That property is false for
general words, including some universal words with a sufficiently large shift.

## 4. A concrete obstruction to a star-only convex combination

For \(n=3\), consider the reverse word

\[
3(312)^q,\qquad q\ge2.
\]

Its final counts are \((q,q,q+1)\). After at least two processed rounds,
the corrected thresholds \(H_{ij}=h_{ij}-(b_i-b_j)\) are

\[
H_{12}=1,\quad H_{13}=0,\quad
H_{21}=H_{23}=0,\quad H_{31}=H_{32}=1.
\tag{7}
\]

Thus the only center with all outgoing corrected thresholds at least one
is3, whose final count is above average and whose \(T_3=-2\).
Centers1 and2 have \(T_1=T_2=1\).

The repeated reverse loop312 has exact normalized star costs

\[
(\Delta F_1,\Delta F_2,\Delta F_3)=(5,2,8),
\]

whereas the three universal star-budget coefficients in (5) are
\((9,9,12)\). The ratio of any nonnegative combination's loop cost to
its budget coefficient is at most \(8/12=2/3\). To recover the balanced
coefficient \(15/4\) from these star bounds alone would require the
larger ratio \(C_3/(3+2)=4/5\).

This is not a counterexample to the conjectural unrestricted coefficient.
An individual ordered-arc constraint is much stronger on this word: its
ordinary defect \(d_{12}=2q-6\) requires \(\beta\ge2q-6\).
Directly after the second reverse round, and then by the fixed increment
of each later312 round, the complete ordinary defect vector in arc order
\(12,13,21,23,31,32\) is

\[
(2q-6,-q,-q-3,-q,2q-5,2q-5).
\]

At \(\beta=2q\), its shifted vector is
\((-6,-q,-3q-3,-q,-2q-5,-2q-5)\), which is strictly negative.
Thus the example occurs within the universal class, but its length ratio
tends only to \(3/2\).

The point is that a uniform convex combination of the currently available
star budgets and star loop costs cannot by itself prove the desired
unrestricted coefficient. Individual arc inequalities or a stronger
state-dependent potential must enter the next argument.

The same example rejects the proposed stronger center criterion

\[
\sum_{i\ne j}h_{ji}+\left(1+\frac1{c_n}\right)T_j\ge n-1
\quad\text{for at least one center }j.
\tag{8}
\]

For this example the h row sums are \((0,-1,4)\), while all three
opposite rise sums are exactly one. Since \(c_3=15/4\), the three
left sides of (8) are \((19/15,4/15,22/15)\), all strictly below two.
Thus (8) does not follow even after every pair gain is positive. The
negative entries \(h_{13}=h_{23}=-1\) are legitimate consequences of
the deleted first target; they must not be silently excluded from the
state space.

## Next precise task

Combine the exact corrected loop increments with the **full ordered-arc
budget vector**, whose entries are
\(\beta(1-b_j+b_i)\), rather than only the n star aggregates. One needs
a rigorous potential or nonnegative dual combination that controls every
permitted bulk loop and retains the final-count-dependent terms exactly.
The balanced-word proof, the bounded startup, and the corrected-center
lemma above should be reused; none needs another experimental replay.

## Residual cost is resolved

`shifted-bounded-spread-residual-agent48.md` proves a linear star lower
bound for every arbitrary-order word whose count spread is bounded. In
particular, writing \(D\) for that spread,

\[
F_c\ge-
\bigl[2n(n-1)+(n-1)^2(n+2)D\bigr]
\bigl[m+(n-1)D\bigr].
\]

The proof appends a bounded number of reverse letters to balance the word;
existing reverse scores remain unchanged. Thus unequal-count residual
cost is no longer an open step. The remaining unrestricted obstruction is
the final-count-dependent dual budget in Section3.

`shifted-circulation-dual-agent48.md` supplies complementary nonnegative
circulation inequalities, with budget independent of those final-count
differences and a linear residual lower bound. Combining them with stars
is a valid upper-bound relaxation, not yet a complete converse or certificate.

## Corollary: an unbalanced class with the exact coefficient

Fix \(n\ge3\), and put
\(C_n=(n-2)(n+1)\), \(c_n=n(n+2)/C_n\), and \(d_n=n(n-1)\).
Consider any family of universal words having a center c for which,
after a startup of \(O_n(1)\) turns,

\[
H_{ci}=h_{ci}-(b_c-b_i)\ge1\quad(i\ne c),
\qquad T_c=m-nb_c\ge0.
\tag{9}
\]

Then, as \(\beta\to\infty\),

\[
\boxed{m\le c_n\beta+O_n\!\left(\beta^{d_n/(d_n+1)}\right).}
\tag{10}
\]

The implicit constant permits the stated uniform startup constant.

Indeed, use the same bounded-rise middle segment and returning-loop erasure
as in `shifted-kn-balanced-asymptotic-agent48.md`. Every deleted loop is
balanced, so it preserves final count differences. The corrected thresholds
in (9) give the loop cost (4). The new bounded-spread residual lemma bounds
the remaining star below by \(-O_n(\ell+1)\), because universal complete
graph words have spread at most five. The nonnegative \(T_c\) makes (5)
no weaker than \((n-1)(n+2)\beta\) for large positive beta. Therefore

\[
m\le c_n\beta+O_n(\ell+1).
\]

The residual length is
\(\ell=O_n(\epsilon\beta+\epsilon^{-d_n}+\epsilon^{-1}+1)\).
Choosing \(\epsilon=\beta^{-1/(d_n+1)}\) proves (10). Words with
\(m<\beta\) already satisfy the asymptotic upper bound.

In particular, (9) holds whenever the **first reverse repeated label has
minimum final count**. The first-repeater argument gives \(h_{ci}\ge1\)
after startup. Minimum final count gives \(b_c-b_i\le0\), and also
\(T_c\ge0\), so both requirements follow.

This class contains all balanced words and also some words with unequal
final counts. Its maximum length has exact asymptotic coefficient \(c_n\):
(10) is the upper bound, and the balanced construction
\((12\cdots n)^{nt}(n\cdots21)^{2t}\) supplies the matching lower bound.
The corollary does not assert that every universal word lies in this class.
