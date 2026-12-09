# Unbounded high-B prefix family under the rank-five moment constraints

**Status:** exact construction and hand proof; the numeric moment profile is Lean-formalized in [HighBMomentFamily26.lean](../sims/HighBMomentFamily26.lean). This is a method obstruction, not a counterexample to the prefix-replacement conjecture.

## Statement

For every integer \(t\ge 6\), consider the binary code
\[
C_t=\{b,\ ab^t,\ aab,\ aaab\}\;\cup\;
      \{ab^g a:1\le g<t\}.
\]
Every codeword has at least one \(b\), and every codeword has at most three \(a\)'s. The code contains the unique one-\(a\) word \(ab^t\), and it contains the rank-two word \(ab^{t-1}a\), whose \(B\)-coordinate is \(t-1>4\).

## Prefix-freeness

The word \(b\) is the only word beginning with \(b\). Among the words beginning with \(a\):

- \(aab\) and \(aaab\) differ at their third symbol;
- each of these differs from \(ab^g a\) and \(ab^t\) at the second symbol;
- for \(1\le g<t\), the words \(ab^g a\) and \(ab^t\) first differ at position \(g+2\);
- if \(1\le g<h<t\), then \(ab^g a\) and \(ab^h a\) first differ at position \(g+2\).

Thus distinct words are incomparable under the prefix relation. In particular \(C_t\) is prefix-free, hence uniquely decipherable.

## Exact Bernoulli deficit

Put \(p=P(a)\), \(q=1-p\), and let \(F_t(p)=\sum_{w\in C_t}p^{A(w)}q^{B(w)}\). Directly from the displayed family,
\[
F_t(p)=q+pq^t+p^2\left(q+\sum_{g=1}^{t-1}q^g\right)+p^3q.
\]
Since \(q+\sum_{g=1}^{t-1}q^g=\sum_{g=0}^{t-1}q^g-p\) and
\[
p\sum_{g=0}^{t-1}q^g=1-q^t,
\]
we obtain
\[
F_t(p)=q+pq^t+p^2\sum_{g=0}^{t-1}q^g-p^3+p^3q
      =1-p^4.
\]
Consequently the deficit is exactly \(Q_t(p)=1-F_t(p)=p^4\): its first three coefficients vanish and its fourth coefficient is one. In particular \(q_1=q_2=q_3=0\) and \(q_4=1\le18\), with all higher deficit coefficients zero.

The same facts can be checked from the moment formulas:
\[
n_1=1,\quad n_2=t,\quad n_3=1,\quad n_4=0,
\]
\[
\sum_{A=2}B=1+\binom t2,\qquad
\sum_{A=2}\binom B2=\binom t3,\qquad
\sum_{A=3}B=1.
\]
These give \(q_1=1-n_1=0\), \(q_2=t-n_2=0\),
\[
q_3=\sum_{A=2}B-\binom t2-n_3=0,
\quad
q_4=\binom t3-\sum_{A=2}\binom B2+\sum_{A=3}B-n_4=1.
\]

## Consequence for the H5 investigation

There is no uniform bound on the \(B\)-coordinate of rank-two words that follows from the moment conditions \(q_1=q_2=q_3=0\) and \(q_4\le18\) alone, even when the code is already prefix-free. The high-\(B\) words here are not pathological exceptions: they are the canonical ladder \(ab^g a\), \(1\le g<t\), with one finite defect \(aab\) balanced by \(aaab\).

Therefore a proof based on the finite \(B\le4\) pool must retain a symbolic high-\(B\) ladder or quotient it out before bounding deviations. It cannot simply eliminate all high-\(B\) rank-two variables. This construction does **not** refute the original replacement statement; it identifies a necessary correction to the proposed finite-tail reduction.

## Next mathematical question

For a general singleton-one-\(a\) H5 code, identify the canonical rank-two ladder in the sorted multiset of internal gaps and express the residual high-\(B\) contribution as a nonnegative slot polynomial. Then determine which additional UD constraints force the rank-three/four/five words to fill those slots.