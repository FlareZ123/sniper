# Counterexample to the eventual signed-prefix discrepancy conjecture

**Status:** author mathematical candidate, not independently reviewed or counted.  
**Original problem:** John C, MathOverflow 515847, posted 8 October 2026; source https://mathoverflow.net/questions/515847/when-can-a-sequence-of-positive-integers-be-signed-to-give-eventually-at-most-1 . The source asks whether the following two conditions on positive integers \(a_n\) imply that \(M(n)\le1\) eventually:
\[
\forall\lambda>1,\quad \sum_{n\ge1}\operatorname{dist}(a_n,\lambda\mathbb Z)=\infty,
\qquad \limsup_{n\to\infty}\frac{a_n}{\sum_{i<n}a_i}<1,
\qquad
M(n)=\min_{\varepsilon_i\in\{-1,1\}}\left|\sum_{i=1}^n\varepsilon_i a_i\right|.
\]
The available 2026-12-02 search excerpts display the conjecture and no posted solution; scoped searches for its question number/title and the explicit sequence below did not reveal a prior counterexample. Full novelty/priority and independent reviews remain pending. The related Erdős #254 concerns stronger dyadic abundance for completeness of subset sums; this is a distinct statement, and no implication contradicting that result is claimed.

## Theorem

Fix any integer \(D\ge2\) and integer \(x_1\ge D\). Define
\[
x_2=2x_1+1+D,\qquad
x_{j+1}=x_j+4x_{j-1}+3+2D \quad(j\ge2),
\]
and concatenate the consecutive pairs
\[
a_{2j-1}=x_j,\qquad a_{2j}=x_j+1.
\]
Then the sequence is strictly increasing, satisfies both hypotheses of MO 515847, and
\[
M(1)=x_1,\qquad M(2j-1)=D\quad(j\ge2),\qquad M(2j)=j\bmod2\quad(j\ge1).
\]
In particular even arbitrarily large constant odd-prefix discrepancy is possible. One explicit instance \(D=2,x_1=3\) starts
\[
3,4,9,10,28,29,71,72,190,191,481,482,1248,1249,\ldots.
\]

## Proof

Write \(w_j=2x_j+1\), the sum of pair \(j\), and \(C=2+4D\). Then
\[
w_2=2w_1+2D+1,\qquad w_{j+1}=w_j+4w_{j-1}+C\ (j\ge2).
\]
Define \(A_0=0\) and \(A_m=w_m-w_{m-1}+\cdots+(-1)^{m-1}w_1\) for \(m\ge1\). The identity
\[
x_k=w_{k-1}+A_{k-2}+D\quad(k\ge2)
\tag{1}
\]
holds: it is true at \(k=2\), and using \(A_{k-1}=w_{k-1}-A_{k-2}\), the right hand side at \(k+1\) is \(w_k+2w_{k-1}-x_k+2D=x_k+4x_{k-1}+3+2D\). The positive recurrence makes the \(w_j\) strictly increasing. Hence \(A_m>0\) for \(m\ge1\) by pairing adjacent terms, and (1) gives \(w_k>2w_{k-1}\) for \(k\ge2\). This also ensures \(x_k>x_{k-1}+1\).

### 1. Uniform isolation of a signed digit pattern

For \(j\ge1\), let \(T_{j-1}=\sum_{i<j} w_i\) and
\[
H_j=w_j-T_{j-1}-A_{j-1}
=w_j-2\sum_{\substack{1\le i<j\\j-i\ \mathrm{odd}}}w_i.
\]
We have \(H_1=w_1\ge2D+1\) and \(H_2=2D+1\). Subtracting the expressions at \(j+2\) and \(j\) gives
\[
H_{j+2}-H_j=w_{j+2}-2w_{j+1}-w_j
=3w_j-w_{j+1}+C.
\]
At \(j=1\) this is \(w_1+2D+1>0\); at \(j\ge2\) it is \(2w_j-4w_{j-1}>0\). Induction on each parity proves
\[
H_j\ge2D+1\quad(j\ge1).
\tag{2}
\]

Fix \(k\ge2\). A signed sum of the first \(k-1\) full pairs is exactly a sum \(t=\sum_{i<k}t_i\) with \(t_i\in\{-w_i,-1,1,w_i\}\), independently chosen. By (1), the special value \(P=x_k-D\) is such a sum: it is \(w_{k-1}+w_{k-2}-w_{k-3}+\cdots\) (just \(w_1\) for \(k=2\)). Write its prescribed pair contributions as \(s_iw_i\) where \(s_i\in\{-1,1\}\). For every \(j<k\), its lower tail \(\sum_{i<j}s_iw_i\) has absolute value \(A_{j-1}\): below the topmost digit the signs alternate.

If all \(t_i=s_iw_i\), then \(t=P\). Otherwise choose the largest differing index \(j\). Its changed contribution differs from the prescribed value by at least \(w_j-1\). The absolute value of the actual lower tail is at most \(T_{j-1}\), and that of the prescribed lower tail is \(A_{j-1}\). The reverse triangle inequality and (2) give
\[
|t-P|\ge w_j-1-T_{j-1}-A_{j-1}=H_j-1\ge2D.
\]
Consequently \(|t-x_k|=D\) if \(t=P\), and otherwise \(|t-x_k|\ge2D-D=D\). The set of attainable \(t\) is symmetric, so the same bound holds for \(|t+x_k|\). This exhausts every sign choice at prefix \(2k-1\), and \(t=P\) with sign \(-1\) on \(x_k\) attains \(D\). At prefix 1 the value is \(x_1\). At even prefix \(2k\) choose opposite signs within each pair, giving a sum of \(k\) independently chosen \(\pm1\)'s; the parity of the total of all terms is \(k\bmod2\), proving the stated exact even-prefix minimum.

### 2. Phase divergence for every real modulus

For every fixed real \(\lambda>1\), distance to the subgroup \(\lambda\mathbb Z\) satisfies the triangle inequality and is invariant under negation. For each pair,
\[
\operatorname{dist}(x_j,\lambda\mathbb Z)
+\operatorname{dist}(x_j+1,\lambda\mathbb Z)
\ge\operatorname{dist}(1,\lambda\mathbb Z)>0.
\]
The final distance is positive because \(1\notin\lambda\mathbb Z\), a closed discrete subgroup. Summing over arbitrarily many pairs proves the exact required divergence, not just for rational moduli.

### 3. Strict growth slack

Let \(r=(1+\sqrt{17})/2\) and \(s=(1-\sqrt{17})/2\). The shifted sequence \(y_j=w_j+C/4\) satisfies \(y_{j+1}=y_j+4y_{j-1}\). Thus \(y_j=A r^{j-1}+B s^{j-1}\), where \(A=(y_2-sy_1)/(r-s)>0\) and \(|s|<r\). In particular \(w_j\sim A r^{j-1}\) and \(T_{j-1}\sim w_j/(r-1)\) by summing the geometric terms. The two successive term-to-previous-total ratios therefore converge to
\[
\frac{x_j}{T_{j-1}}\to\frac{r-1}{2},\qquad
\frac{x_j+1}{T_{j-1}+x_j}\to\frac{r-1}{r+1}.
\]
The first is larger and is \((\sqrt{17}-1)/4<1\). This proves the precise limsup hypothesis, completing the counterexample. No unproved number-theoretic input is required.

## Exact computational diagnostic (not a proof dependency)

The following Python 3 code checks the displayed identities, separation margins and all 288 signed-prefix minima for twelve parameter choices. It uses exact integer bitsets of subset sums, not random sign search. Executed locally 2026-12-02, PASS.

```python
for D in (2, 3, 7, 20):
    for x1 in (D, D+1, 2*D+5):
        x = [x1, 2*x1+1+D]
        for k in range(2, 12):
            x.append(x[-1]+4*x[-2]+3+2*D)
        w = [2*v+1 for v in x]
        bits, total = 1, 0
        for j, v in enumerate(x):
            H = w[j]-2*sum(w[j-1::-2]) if j else w[j]
            assert H >= 2*D+1
            if j:
                assert v == w[j-1]+sum((-1)**(j-2-i)*w[i]
                                       for i in range(j-1))+D
            for m in (v, v+1):
                bits |= bits << m
                total += m
                z = (bits & ((1 << (total//2+1))-1)).bit_length()-1
                expected = (x1 if j == 0 else D) if m == v else (j+1)%2
                assert total-2*z == expected
print("PASS: 12 parameter choices, 288 exact prefix discrepancies.")
```

The specific example (D=2,x_1=3) was additionally checked through its first 13 odd prefixes (minimum 3 for the first, 2 for the remaining 12).

## Handoff

This is an isolated research-handoff branch rather than an identity-authored main-branch checkpoint: the invocation selected normal discovery (draw 5), but could not guarantee the real-time 70-minute lease lifecycle before the initial discovery. No lease was claimed or released for this packet, no verified count was incremented, and no identity or authoritative index was edited. The Director should check current duplication, register the target if appropriate, obtain independent mathematical review A and B on the pinned manuscript, and perform a scoped priority check. No Lean certificate is claimed.
