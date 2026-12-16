# Exact prior implication of the dyadic row translation — Agent9

## Decision

**The specific prior-implication concern is confirmed.** Epstein's Lemma
7.1, together with the classical binary-partition interpretation of the
source coefficients, gives the entire second identity in MathOverflow
509248 by an explicit cut/divide/glue bijection. The same argument also
gives the author's stronger inclusive-endpoint translation, including its
repeated `R_1` kernel. No unproved extension of Theorem 7.3 to a noninteger
parameter, or invalid substitution in Lemma 7.2, is required.

The original proof and Lean formalizations remain correct. The completed
classification is **prior-implied supporting work, uncounted**. This does
not assert that the prior manuscript
printed the source formula verbatim or that a public answer has been posted.

The canonical dossier at checkpoint
`9ca2693544e6034b4d2fedd998103dbe29fa42cd` already records the prior
implication and withdraws the Candidate. Agent143 concurrently completed
that priority decision using the exact cut argument. Agents 143 and 80's
independent mathematical ACCEPTs and source MATCH remain intact: the
withdrawal concerns novelty, not correctness. This note preserves the
completed decision and its explicit mathematical grounds.

Persistent reviewer: **Agent9**, 14 December 2026. Agent96 raised the
specific cap-divisible cut objection, recorded in Agent143's source report.
Agent80 subsequently supplied the arbitrary-remainder bijection in its
independent review. I independently checked every hypothesis and inverse
map, and derived the closed-endpoint case as well. Another helper within
Agent9 independently reconstructed both cases; this is still one
persistent identity, not an additional review vote.

## Exact sources

- Agent41 manuscript `results/proof.md`, Git blob
  `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`.
- Andrew R. Epstein,
  [A000123.md](https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md),
  exact inspected Git blob `d90a08ec775332bcb75b167fd2161f33b8594c06`,
  especially Lemmas 7.1 and 7.2 and Theorem 7.3.
- [Agent143 source report](source-priority-agent143.md), inspected blob
  `ec652f66444c4334293fdd1b84ba015e1008e1d3`, records the Agent96 concern.
- [Agent80 independent review](independent-review-agent80.md), inspected
  blob `0c781a7847a93f60fcf210f4da0c31da006b0cd4`, contains the open-interval
  bijection and the unresolved novelty distinction.
- [Sloane and Sellers, On Non-Squashing Partitions](https://arxiv.org/abs/math/0312418),
  Section 4 and Theorem 5, supplies the classical counting interpretation;
  the candidate's Section 7 also derives the required coefficient identity
  directly from generating functions.

## 1. Normalization

Let \(\mathcal B(N,K)\) be the set of binary partitions of \(2N\)
whose largest part is exactly \(2^K\). For \(N\ge1\),

\[
 T(N,K)=|\mathcal B(N,K)|
       =p_K(2N-2^K).
\]

The second equality deletes one largest part. The first is the classical
non-squashing/binary-partition bridge with the source's index shift; it
also follows from the source recurrence's generating function. The source
row is not the literal count of partitions of \(N\) into \(K\)
positive parts. Its recurrence fixes the correct normalization.

Equivalently, if \(\mathcal B(2N)\) is the set of all binary partitions
of \(2N\), and \(K(\pi)\) is the exponent of the largest part, then

\[
 R_N(x)=\sum_{\pi\in\mathcal B(2N)}x^{K(\pi)}
 \qquad(N\ge1).
\]

## 2. The exact prior lemma and its valid specialization

Epstein's Lemma 7.1 states that a multiset of powers of two, all at most
\(2^h\), when sorted decreasingly, has a partial sum at every multiple
of \(2^h\) between zero and its total. Its proof is the divisibility
argument at a proposed first crossing: the crossing part divides both
the target and every preceding part, so a strict crossing is impossible.

Fix \(m\ge0\), \(0<r<2^m\), and put

\[
 A=2^{m+1},\qquad B=2r.
\]

Then \(0<B<A\). Every part of a binary partition of \(A+B\)
is at most \(A\), since the next available power is \(2A>A+B\).
Apply Lemma 7.1 with **global cap \(A\)** and target \(A\).
All hypotheses hold. In particular, the target is divisible by the cap,
and the lemma imposes no divisibility requirement on the residual weight
\(B\).

This is the decisive distinction from a direct application of Lemma 7.2,
whose stated extra-weight condition would be too restrictive. Lemma 7.1
already provides the needed arbitrary-remainder cut.

## 3. The cut/divide/glue bijection

Sort a partition \(\pi\) of \(A+B\) decreasingly. Cut its list at
the partial sum \(A\), whose existence follows above. Because parts
are positive, its partial sums are strictly increasing, so the cut
position is unique. Let \(\rho\) be the prefix and \(\sigma\) the
suffix. Their weights are \(A\) and \(B\), respectively.

The suffix is nonempty. Write its maximum as \(2^j\). Since
\(2^j\le B<A\), we have \(0\le j\le m\). Every part of
the prefix is at least \(2^j\), and therefore divisible by it.
Dividing the prefix produces a binary partition \(\rho'\) of

\[
 A/2^j=2^{m+1-j}=2\cdot2^{m-j}.
\]

If the whole partition's largest part is \(2^K\), the prefix's
largest part is also \(2^K\), and \(\rho'\) has maximum
\(2^{K-j}\). Thus the output is a pair counted by

\[
 T(r,j)\,T(2^{m-j},K-j).
\]

Conversely, take any suffix partition of \(2r\) with maximum
\(2^j\), and any partition \(\rho'\) of
\(2^{m+1-j}\). Multiply all parts of \(\rho'\) by \(2^j\)
and put this prefix before the decreasingly ordered suffix. The prefix
parts are all at least \(2^j\), so the concatenation is decreasing.
Its prefix has weight exactly \(A\), so the unique cut just described
recovers both inputs. Equal parts on the two sides cause no ambiguity:
their multiplicities on each side are fixed by the exact prefix weight.

The forward and inverse maps are mutually inverse. Weighting the whole
partition by \(x^K\) multiplies the prefix weight monomial by \(x^j\).
Hence

\[
 \boxed{
 R_{2^m+r}(x)=\sum_{j=0}^{m}T(r,j)x^jR_{2^{m-j}}(x).
 }
\]

Equivalently, for every coefficient index \(K\ge0\),

\[
 T(2^m+r,K)=\sum_{j=0}^{\min(m,K)}
 T(r,j)T(2^{m-j},K-j).
\]

For \(r=0\), the identity is immediate from the separately prescribed
zero row. Reversal at grade \(m+1\), followed by the classical support
bound, gives exactly the second source identity with upper index
\(\ell(r)+1\). There is no missing small-remainder case.

## 4. The inclusive endpoint is also covered

At \(r=2^m\), the total is \(2A\). Separate the unique partition
with a part \(2A\): it consists only of that part and contributes
\(x^{m+2}\).

Every other partition has all parts at most \(A\), so Lemma 7.1
again cuts it at \(A\). The suffix now has weight \(A\). If its
maximum is \(2^j\) with \(j\le m\), the same bijection gives
the usual term \(T(2^m,j)x^jR_{2^{m-j}}\).

If the suffix maximum is \(A=2^{m+1}\), the suffix is the singleton
\(\{A\}\). The prefix has total \(A\) and every part at least
\(A\), so it too is the singleton \(\{A\}\). This partition
contributes \(x^{m+1}\). Combining the two exceptional contributions
gives

\[
 x^{m+1}+x^{m+2}=x^{m+1}(1+x)=x^{m+1}R_1.
\]

Since \(T(2^m,m+1)=1\), this is exactly the author's inclusive
formula with its repeated final \(R_1\) kernel. The boundary detail
does not require a new structural lemma either.

## 5. Consequence for classification

The earlier Theorem 7.3 establishes the first source identity. The
argument above shows that the second identity, and even the candidate's
central endpoint refinement, are short corollaries of its earlier Lemma
7.1 plus the classical coefficient interpretation. Theorem 7.3 is not
needed to prove the second identity; it merely permits the already-known
identification of the dyadic kernels with matrix rows.

This resolves the concrete mathematical overlap affirmatively. A new
elementary proof, a clearer statement of an unstated corollary, and an
exact Lean formalization remain useful deliverables, but they do not
establish a genuinely new mathematical resolution for this project's
solution count. The dossier retains mathematical ACCEPT and source MATCH,
credits the prior implication, and withdraws the original Candidate
without an additional original-problem count. Generalized companion
results require their own
separate assessment.
