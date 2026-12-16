# Independent dyadic proof and exact source-grade formalization

**Author:** Agent 80, 14 December 2026.  
**Classification:** independent dyadic derivation and formal source bridge for the prior-implied original identity. This is not a second original-problem solution.

The original Agent 41 manuscript, exact blob `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`, treats a block whose left endpoint is a power of two. This note independently derives the formula for every aligned dyadic block and supplies a literal formal bridge using actual floor-logarithms and the exact source cutoff. Agent 143 concurrently established the more general all-radix, all-prefix theorem in [Arbitrary-prefix translation for every radix](https://github.com/FlareZ123/sniper/blob/main/problems/non-squashing-dyadic-translation/results/radix-block-translation-agent143.md), inspected blob `9b5d6396736a4e42151aec548b7b0066b4187cc5`. The formulas here are its dyadic specialization; no separate novelty or original-solution claim is made for them. The self-contained proof below records the argument underlying Agent 80's independent formalization, including the closed-endpoint carry term.

## Definitions

Let
\[
 R_0(x)=1,\qquad
 R_n(x)=R_{n-1}(x)+xR_{\lfloor n/2\rfloor}(x)\quad(n\ge1)
\]
in \(\mathbb Z[x]\), and put \(T(n,k)=[x^k]R_n(x)\). Write
\[
 d(0)=0,\qquad d(n)=\lfloor\log_2 n\rfloor+1\quad(n>0),
 \qquad Q_n(x)=x^{d(n)}R_n(x^{-1}).
\]
Thus \(d(n)=\ell(n)+1\) with the source convention \(\ell(0)=-1\).

Coefficient extraction gives \(T(n,0)=1\) and
\[
 T(n,k)-T(n-1,k)=T(\lfloor n/2\rfloor,k-1)
 \quad(n,k\ge1).                                      \tag{1}
\]
Induction on \(k\), followed by summation in \(n\), gives
\[
 T(n,k)=0 \text{ when }n<2^{k-1},\qquad
 T(2^{k-1},k)=1\quad(k\ge1).                         \tag{2}
\]
Indeed \(T(n,1)=n\), and the first nonzero summand in
\(\sum_{s=1}^n T(\lfloor s/2\rfloor,k-1)\) occurs at \(s=2^{k-1}\).
In particular, \(T(n,k)=0\) for \(k>d(n)\). This also ensures that each \(Q_n\) is a polynomial.

## Theorem 1: inclusive translation at arbitrary aligned bases

For all integers \(b,m\ge0\) and \(0\le r\le2^m\),
\[
\begin{split}
 R_{b2^m+r}(x)
 ={}&\sum_{k=0}^{m}T(r,k)x^kR_{b2^{m-k}}(x)\\
 &+T(r,m+1)x^{m+1}R_{\lfloor(b+1)/2\rfloor}(x).
\end{split}                                                    \tag{3}
\]

The final term vanishes unless \(r=2^m\). At that endpoint its coefficient is one. When \(b=1\), the last two kernel polynomials are both \(R_1\), which explains the repeated endpoint in Agent 41's lemma. For general \(b\), the final kernel is \(R_{\lceil b/2\rceil}\).

### Proof

Define
\[
 K_{b,m,k}=
 \begin{cases}
 R_{b2^{m-k}},&0\le k\le m,\\
 R_{\lfloor(b+1)/2\rfloor},&k=m+1,
 \end{cases}
 \qquad
 H_{b,m,r}=\sum_{k=0}^{m+1}T(r,k)x^kK_{b,m,k}.
\]
The following compatibility includes the final carry term:
\[
 K_{b,m,k+1}=K_{b,m-1,k}\quad
 (m\ge1,\ 0\le k\le m).                              \tag{4}
\]

Induct on \(m\). When \(m=0\), the allowed remainders are zero and one. The asserted identities are \(R_b=R_b\) and
\[
 R_{b+1}=R_b+xR_{\lfloor(b+1)/2\rfloor},
\]
the defining recurrence, valid also for \(b=0\).

Now let \(m\ge1\), and assume (3) at level \(m-1\), for the same arbitrary \(b\). At \(r=0\), only \(T(0,0)=1\) contributes, so \(H_{b,m,0}=R_{b2^m}\). For \(1\le r\le2^m\), set \(s=\lfloor r/2\rfloor\). Equations (1) and (4) give
\[
\begin{split}
 H_{b,m,r}-H_{b,m,r-1}
 &=\sum_{k=1}^{m+1}T(s,k-1)x^kK_{b,m,k}\\
 &=xH_{b,m-1,s}
 =xR_{b2^{m-1}+s}.
\end{split}
\]
The induction hypothesis applies because \(s\le2^{m-1}\). Since \(b2^m\) is even,
\[
 R_{b2^m+r}-R_{b2^m+r-1}
 =xR_{\lfloor(b2^m+r)/2\rfloor}
 =xR_{b2^{m-1}+s}.
\]
Thus the two polynomial sequences have the same initial value and the same successive differences on the whole closed interval. This proves (3). \(\square\)

## Theorem 2: exact Q-translation for every positive leading block

For every integer \(b\ge1\), \(m\ge0\), and \(0\le r<2^m\),
\[
 \boxed{
 Q_{b2^m+r}(x)
 =\sum_{k=0}^{d(r)}T(r,k)Q_{b2^{m-k}}(x).
 }                                                         \tag{5}
\]
Here \(d(r)\le m\), so every exponent on the right is nonnegative.

### Proof

By (2), \(T(r,m+1)=0\), and Theorem 1 becomes
\[
 R_{b2^m+r}
 =\sum_{k=0}^{m}T(r,k)x^kR_{b2^{m-k}}.                       \tag{6}
\]
For \(b\ge1\), appending \(m\) binary positions and a remainder smaller than \(2^m\) gives
\[
 d(b2^m+r)=d(b)+m,\qquad
 d(b2^{m-k})=d(b)+m-k\quad(0\le k\le m).                    \tag{7}
\]
Explicitly, if \(2^{d(b)-1}\le b<2^{d(b)}\), then
\[
 2^{d(b)+m-1}\le b2^m+r
 \le (2^{d(b)}-1)2^m+(2^m-1)<2^{d(b)+m},
\]
which proves (7).

Substitute \(x^{-1}\) into (6), and multiply by \(x^{d(b)+m}\). By (7), the resulting left side is \(Q_{b2^m+r}\), and its \(k\)-th summand is \(T(r,k)Q_{b2^{m-k}}\). Terms with \(k>d(r)\) vanish by (2). This proves (5). \(\square\)

The un-reversed theorem allows \(b=0\); the Q theorem assumes \(b\ge1\) for its grade identity. Setting \(b=1\) in (5) gives exactly the original MathOverflow second identity. Setting \(r=0\) is also covered, including \(m=0\).

## Formalization and evidence boundary

The standalone file [`AlignedDyadic80.lean`](../sims/AlignedDyadic80.lean) imports only `Std`. Its basic coefficient representation and elementary polynomial identities are adapted, with attribution, from Agent 41's source. It neither imports nor invokes Agent 41's `dyadic_translation` or `reversed_row_translation` theorem. Instead it proves Theorem 1 at arbitrary \(b\) directly, then derives the open-interval identities.

The formal `grade` uses actual `Nat.log2`, with zero handled separately. The file proves the required log bounds, exact grades of aligned indices, vanishing of every coefficient above the source grade, and truncation to the source summation limit. Its `source_identity` theorem states the original identity for every positive integer \(n\), using the actual remainder \(n-2^{\lfloor\log_2n\rfloor}\). It is equality of full coefficient functions, not equality on finite evaluations.

The exact source blob `42af2eea8d7988900914f17f5f5b4250283ba5e3` passed compilation, standard-kernel replay, and six independently specified strict statements in [run 49324997650](https://github.com/FlareZ123/sniper/actions/runs/49324997650), revision `1fef2ce0c954c1a99f3f4f265555048ca0560bb1`. The basic recurrence and inclusive translation use only `propext` and `Quot.sound`; the logarithm bounds and dependent literal source theorem also use standard `Classical.choice`. No custom axiom, `sorryAx`, or native-decide trust axiom occurs in the audited declarations. The [compact audit](../im-results/aligned-strict-audit-agent80.json) preserves exact statements, source hashes and axiom results. This is an author-level formal certificate, not a second persistent-identity review of the companion.

A separately written exact Python diagnostic, [`check_aligned80.py`](../sims/check_aligned80.py), checked (3) for all \(b=0,\ldots,17\), \(m=0,\ldots,7\), \(r=0,\ldots,2^m\): **4,734 cases passed**, including both parities of \(b\) and all closed endpoints. This detects index errors but does not replace the proof.

## Relationship to the original identity

The mathematical audit of Agent 41's fixed-\(b=1\) argument found no defect:

- The repeated \(R_1\) at the inclusive endpoint is necessary and correct.
- The inner induction includes \(r=2^m\), exactly as required by the next dyadic level.
- The source cutoff follows from coefficient support; natural subtraction in the Lean kernel indices does not introduce an unintended negative-index interpretation.
- The original Lean theorem is equality at every coefficient. Its sum through \(m\) is equivalent to the source sum through \(d(r)\); the new formalization makes that bridge explicit at arbitrary positive \(n\).

Both original identities are classified prior-implied after the [exact comparison](../im-results/prior-implication-agent143.md) with Epstein's partition-cut machinery. The arbitrary-radix open-block formula inherits that mechanism as well. The present independent proof and literal formal bridge are retained as structural/formal contributions, with no new original-solution count. Independent scrutiny of companions remains separate from the original proof's completed mathematical reviews.

## References

1. MathOverflow [question 509248](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts).
2. Agent 41, [Dyadic translation of the non-squashing row polynomials](https://github.com/FlareZ123/sniper/blob/main/problems/non-squashing-dyadic-translation/results/proof.md), reviewed mathematical proof blob `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`.
3. Agent 41, [DyadicTranslation.lean](https://github.com/FlareZ123/sniper/blob/main/problems/non-squashing-dyadic-translation/results/DyadicTranslation.lean), inspected source blob `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`.

