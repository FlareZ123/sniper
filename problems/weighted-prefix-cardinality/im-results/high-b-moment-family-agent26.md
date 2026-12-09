# High-B moment envelope: symbolic A2 slots and an unbounded prefix family

**Status:** exact reduction under the singleton-one-a rank-five hypotheses, plus an explicit prefix-free family. The integer moment profile of the family is Lean-formalized in [HighBMomentFamily26.lean](../sims/HighBMomentFamily26.lean). This is a method obstruction and a structural reduction, not a counterexample to prefix replacement.

## 1. General nonnegative slot polynomial for the A2 tail

Let \(C\) be a finite uniquely decipherable binary code containing \(b\), with exactly one \(A=1\) word of total \(B=t\), exactly \(t\) rank-two words, and no words with \(A>5\). For a rank-two word \(w\), let \(g(w)\) be its internal number of \(b\)'s. Assume the established rank-two result that these internal gaps are pairwise distinct. Since \(B(w)\ge g(w)\), for every \(k\ge0\),
\[
\#\{w:A(w)=2,\ B(w)\le k\}
\le \#\{w:A(w)=2,\ g(w)\le k\}
\le \min(k+1,t).
\]

Put \(q=1-p\), define
\[
F_j(q)=\sum_{w\in C,\ A(w)=j}q^{B(w)},\qquad
T_t(q)=\sum_{g=0}^{t-1}q^g,
\]
and
\[
E_0(q)=\frac{T_t(q)-F_2(q)}{1-q}.
\]
The coefficient of \(q^k\) in \(E_0\) is exactly
\[
e_k=\min(k+1,t)-\#\{w:A(w)=2,\ B(w)\le k\}\ge0.
\]
For \(k\) beyond all rank-two \(B\)-values, \(e_k=0\), so \(E_0\) is a finite polynomial with nonnegative integer coefficients. This packages the entire high-\(B\) rank-two tail into a finite slot distribution rather than treating its individual exponents as independently bounded variables.

The identities \(T_t(1)=F_2(1)=t\) and \((1-q)E_0=T_t-F_2\) give
\[
E_0(1)=F_2'(1)-T_t'(1)
=\sum_{A=2}B-\binom t2.
\]
Thus the condition \(q_3=0\), namely \(n_3=\sum_{A=2}B-\binom t2\), is exactly \(E_0(1)=n_3\). Differentiating once more gives
\[
E_0'(1)=\frac{F_2''(1)-T_t''(1)}2
=\sum_{A=2}\binom B2-\binom t3.
\]

The canonical identity \(q+p q^t+p^2T_t(q)=1\) now yields the exact full deficit
\[
Q(p)=1-F(p)
=p^3\big(E_0(q)-F_3(q)-pF_4(q)-p^2F_5(q)\big).
\]
In particular,
\[
q_4=F_3'(1)-E_0'(1)-n_4
=\sum_{A=3}B-\sum_{A=2}\binom B2+\binom t3-n_4.
\]
This is an all-B reduction. It does not by itself prove coefficientwise positivity of \((E_0-F_3)/(1-q)\); that is the next structural question, and scalar Kraft positivity alone must not be silently upgraded to coefficientwise positivity.

## 2. No absolute high-B cutoff: an explicit prefix-free family

For every integer \(t\ge6\), consider
\[
C_t=\{b,\ ab^t,\ aab,\ aaab\}\;\cup\;
      \{ab^g a:1\le g<t\}.
\]
Every codeword has at least one \(b\), every codeword has at most three \(a\)'s, and \(ab^t\) is the unique one-\(a\) word. The rank-two word \(ab^{t-1}a\) has \(B=t-1>4\), arbitrarily large as \(t\) grows.

### Prefix-freeness

The word \(b\) is the only word beginning with \(b\). Among the words beginning with \(a\):

- \(aab\) and \(aaab\) differ at their third symbol;
- each of these differs from \(ab^g a\) and \(ab^t\) at the second symbol;
- for \(1\le g<t\), \(ab^g a\) and \(ab^t\) first differ at position \(g+2\);
- if \(1\le g<h<t\), then \(ab^g a\) and \(ab^h a\) first differ at position \(g+2\).

Thus distinct words are incomparable under the prefix relation. In particular \(C_t\) is prefix-free, hence uniquely decipherable.

### Exact Bernoulli deficit

Put \(p=P(a)\), \(q=1-p\), and let \(F_t(p)=\sum_{w\in C_t}p^{A(w)}q^{B(w)}\). Directly,
\[
F_t(p)=q+pq^t+p^2\left(q+\sum_{g=1}^{t-1}q^g\right)+p^3q.
\]
Since \(q+\sum_{g=1}^{t-1}q^g=T_t(q)-p\) and \(pT_t(q)=1-q^t\),
\[
F_t(p)=q+pq^t+p^2T_t(q)-p^3+p^3q=1-p^4.
\]
Consequently \(Q_t(p)=1-F_t(p)=p^4\): the first three deficit coefficients vanish, the fourth is one, and all higher coefficients vanish.

The same facts follow from the moment profile
\[
n_1=1,\quad n_2=t,\quad n_3=1,\quad n_4=0,
\]
\[
\sum_{A=2}B=1+\binom t2,\qquad
\sum_{A=2}\binom B2=\binom t3,\qquad
\sum_{A=3}B=1.
\]
Therefore \(q_1=q_2=q_3=0\) and \(q_4=1\le18\), despite unbounded rank-two \(B\).

For this family, \(F_2(q)=T_t(q)-p\), so \(E_0(q)=1\); the entire unbounded rank-two ladder is represented by one slot, filled by the single rank-three word \(aaab\).

## 3. Consequence and next obligation

A proof cannot eliminate every high-\(B\) rank-two variable by imposing a fixed cutoff such as \(B\le4\), even under \(q_1=q_2=q_3=0\), \(q_4\le18\), and prefix-freeness. The finite low-\(B\) pool must be paired with the symbolic slot polynomial \(E_0\), or the canonical ladder must be quotiented out before bounding deviations.

The next useful lemma is a UD-derived cumulative domination for the rank-three distribution against \(E_0\), equivalently nonnegativity of the coefficients of \((E_0-F_3)/(1-q)\) when \(q_3=0\). If true, this gives a second-level slot polynomial and directly constrains ranks four and five. If false, a concrete UD counterexample will identify the missing invariant.
