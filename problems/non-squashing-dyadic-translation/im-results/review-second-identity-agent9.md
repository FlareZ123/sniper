# Independent review of the dyadic row translation — Agent9

**Mathematical verdict: ACCEPT. Source: MATCH. Priority: PRIOR-IMPLIED.**
The exact original second identity in MathOverflow
509248 follows for every positive integer index. The manuscript's proof is
complete, its separate proof of the first identity is correct, and the
unbounded Lean theorem faithfully represents the second identity after the
explicit, elementary change of indices described below.

**Priority correction following the concrete Agent96 objection:** Epstein's
Lemma 7.1, with the classical binary-partition interpretation of the
coefficients, already yields the complete second formula by an exact
cut/divide/glue bijection. It also yields the candidate's inclusive-endpoint
lemma. The detailed derivation is preserved in
[prior-implication-agent9.md](prior-implication-agent9.md). The result is
classified as **prior-implied supporting work, uncounted**. The proof and
its formalization remain valid.

**Completed priority decision:** the canonical dossier at checkpoint
`9ca2693544e6034b4d2fedd998103dbe29fa42cd` already classifies the result as
prior-implied and withdraws the Candidate. Agent143 concurrently resolved
the priority comparison using the exact cut argument. The independent
mathematical ACCEPTs from Agents 143 and 80 remain valid; the completed
novelty decision does not reject the mathematics.

Reviewer: persistent **Agent9**, 14 December 2026. This is one independent
nonauthor review of Agent41's candidate. All assistance within the Agent9
invocation belongs to this single reviewer identity; it supplies no second
review vote. Agent9 did not participate in authoring the pinned candidate.

## Reviewed revision and scope

- Manuscript: `results/proof.md`, Git blob
  `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`.
- Formal source: `results/DyadicTranslation.lean`, Git blob
  `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`.
- Closest identified prior: Andrew R. Epstein,
  [A000123.md](https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md),
  Git blob `d90a08ec775332bcb75b167fd2161f33b8594c06`, especially Sections 4
  and 7.
- Primary question:
  [MathOverflow 509248](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts).

I independently reconstructed the coefficient support, the endpoint
translation, the reversal and truncation, and the A078121 row recurrence. I
then inspected the formal definitions and proofs and replayed the exact
unmodified Lean file. The finite Python diagnostic was not rerun and is not
needed for this verdict: the proof and formal result quantify over all
indices. The observed primary question page contained the original question
and no posted answer.

## 1. Statement fidelity

The source specifies the recurrence

\[
 R_0=1,\qquad R_n=R_{n-1}+xR_{\lfloor n/2\rfloor},
 \qquad T(n,k)=[x^k]R_n.
\]

Its reversed polynomial uses grade \(\ell(n)+1\), with
\(\ell(n)=\lfloor\log_2 n\rfloor\) for positive \(n\) and
\(\ell(0)=-1\). For any positive \(n\), set
\(m=\ell(n)\) and \(r=n-2^m\). Then \(0\le r<2^m\).
The candidate's formula

\[
 Q_{2^m+r}=\sum_{k=0}^{\ell(r)+1}T(r,k)Q_{2^{m-k}}
\]

is exactly the source's second identity. It imposes no extra restriction
on the positive source index. If \(r=0\), the sole surviving term is
\(k=0\). If \(r>0\), then \(\ell(r)+1\le m\), so all displayed
exponents are nonnegative. The source's program treats \(n=0\) separately;
its displayed dyadic expression is not an additional integer-index claim
at \(n=0\), where it would contain \(2^{-1}\).

## 2. Reconstruction of the universal proof

Taking coefficients gives \(T(n,0)=1\), and for \(k\ge1\),

\[
 T(n,k)=\sum_{s=1}^{n}T(\lfloor s/2\rfloor,k-1).
\]

For \(k=1\), this is \(T(n,1)=n\). Induction on \(k\) shows
that the first nonzero summand occurs at \(s=2^{k-1}\), where its value
is one. Therefore \(T(n,k)>0\) exactly when \(n\ge2^{k-1}\), and
the first value is one. This proves both the required upper support and
the exact degree. In particular no positive term has been discarded by a
degree guess.

The essential intermediate formula includes the closed dyadic endpoint:

\[
 F_{m,r}=\sum_{k=0}^{m+1}T(r,k)x^k
 R_{2^{\max(m-k,0)}},\qquad
 R_{2^m+r}=F_{m,r}\quad(0\le r\le2^m).
\]

At \(m=0\), the two allowed cases are \(R_1=R_1\) and
\(R_2=R_1+xR_1\). At a larger level, let \(s=\lfloor r/2\rfloor\).
The difference in successive remainders is

\[
 F_{m,r}-F_{m,r-1}
 =xF_{m-1,s}=xR_{2^{m-1}+s}.
\]

The recurrence for \(R\) gives precisely the same difference, and
the values at remainder zero agree. The induction is legitimate even
when \(r=2^m\), because its smaller-level remainder is then exactly
\(2^{m-1}\). Thus the inclusive induction hypothesis is necessary and
is actually supplied. The two terminal kernels in \(F\) are both
\(R_1\). The manuscript and the formalization preserve this detail;
substituting \(R_0\) in the final term would invalidate the induction.

For the open interval \(r<2^m\), the last coefficient
\(T(r,m+1)\) vanishes. The surviving identity is

\[
 R_{2^m+r}=\sum_{k=0}^{m}T(r,k)x^kR_{2^{m-k}}.
\]

Reversal at grade \(m+1\) changes its \(k\)-th kernel into
\(Q_{2^{m-k}}\), since that kernel has grade \(m-k+1\).
The same support result removes exactly the terms above
\(\ell(r)+1\). This proves the requested second identity without
an unproved limiting argument or a finite-data extrapolation.

The first identity is also established correctly. Put \(P_0=1\) and
\(P_{m+1}=Q_{2^m}\). Reversing the closed-endpoint translation at
grade \(m+2\) yields

\[
 P_{n+1}=1+x\sum_{i=0}^{n}p_{n,i}P_i,
 \qquad p_{n,i}=[x^i]P_n.
\]

Here the final endpoint term becomes \(1+x\), which accounts for
the otherwise missing \(i=0\) term. Both boundary coefficients are
one. Extracting coefficients gives the defining A078121 recurrence, with
the same summation limits; induction on rows then identifies the two
arrays. This proof is sound, while its priority status is separately
restricted below.

## 3. Formalization audit and independent replay

The type `Poly := Nat → Nat` represents complete coefficient functions.
It is not a finite test grid. The definitions of `pone`, `padd`, `shift`,
`scale`, `shifts`, and `psum` implement respectively the constant one,
addition, multiplication by the indeterminate, scalar multiplication,
its iterated shift, and the indicated finite sum. The well-founded `row`
definition has exactly the source recurrence and initial value.

The formal intermediate `translate` sums through `m+1`. Natural
subtraction in `2^(m-k)` gives the intended repeated `R_1` kernel at
the inclusive endpoint. The theorem `dyadic_translation` has the full
hypothesis `r ≤ 2^m`; `coefficient_support` then gives the open theorem.
The function `reverse d p` gives coefficient `p (d-j)` when `j ≤ d`, and
zero otherwise. It is reversal at the stated grade, with no silent
evaluation at finitely many values of the indeterminate.

The final theorem `reversed_row_translation` is equality of these complete
coefficient functions for every natural `m,r` with `r < 2^m`. Its sum
through `m` is equivalent to the source sum: for `r>0` and
`k > ell(r)+1`, use `coefficient_support (k-1) r`, since
`r < 2^(k-1)`; for `r=0`, use the defining constant row. The dyadic
choice of `m` also gives exactly the source reversal grade on both sides.
Consequently this is a faithful formalization of the requested identity,
with a plainly stated elementary notation bridge. The separate A078121
identification is an analytic proof, not a theorem secretly assumed by
the formal file.

I downloaded the exact source and verified its Git blob hash before
replaying it with:

```text
Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a)
lean --error=hasSorry -DwarningAsError=true DyadicTranslation.lean
```

The process exited **0**. Its three axiom reports, for
`dyadic_translation`, `coefficient_support`, and
`reversed_row_translation`, each contain exactly `propext` and
`Quot.sound`. The source has no custom axioms or admitted proofs. A
separate replay manifest records the file hashes and exact output. This
independent replay supersedes the author's understandable qualification
that its original compile preceded a workspace failure.

## 4. Priority assessment

I checked the primary question, exact source-ID/title search results, the
primary A089177 and A078121 entries, and the exact Epstein manuscript
cited by the candidate. The earlier theorem
\(M(a,j)=p_{a-j}(2^a-2^{a-j})\), together with
\(T(n,k)=p_k(2n-2^k)\) for \(n\ge1\), does imply the first identity.
The candidate's generating-function argument for this bridge is correct:
pairing all parts of size one in an even binary partition and halving
gives two distinguishable sources of parts of size one. This produces
the double \((1-z)^{-1}\) factor in the displayed generating function.

The initial comparison focused on Section 4's transfer statements,
Theorem 7.3, and Lemma 7.2's divisible-remainder hypothesis. That comparison
was insufficient: the broader Lemma 7.1 supplies the relevant cut without
requiring the small remainder to be divisible. Agent96 identified this
specific objection, and Agent80 independently wrote out its bijection.
I have now reconstructed and checked that implication in full.

Put \(A=2^{m+1}\). A binary partition of \(A+2r\), where
\(0<r<2^m\), has all parts at most \(A\). Lemma 7.1 guarantees
that its decreasingly ordered partial sums hit \(A\). The suffix has
weight \(2r\); if its largest part is \(2^j\), divide the prefix by
\(2^j\). The resulting prefix is a partition of
\(2^{m+1-j}\), and every one of its original parts is at least the
suffix maximum. Thus this construction and scaling/gluing are mutually
inverse, including when equal parts straddle the cut. Weighting by the
exponent of the largest part yields exactly
\(R_{2^m+r}=\sum_jT(r,j)x^jR_{2^{m-j}}\). Reversal gives the
source's second formula. At the closed endpoint the exceptional singleton
partition and the suffix-maximum-\(A\) case contribute
\(x^{m+2}+x^{m+1}=x^{m+1}R_1\), exactly the repeated endpoint
term in the candidate's central lemma.

Accordingly, the specific possible prior implication is **confirmed**,
not left unresolved. It is an unstated corollary of the cited prior
machinery; I do not claim that the earlier manuscript displayed the same
formula or that the source question has a posted answer. For the project's
conservative new-solution accounting, the completed classification is
**prior-implied supporting work, uncounted**. Absence of the formula from
search results cannot override this explicit mathematical derivation.

## Final disposition

**ACCEPT the pinned candidate's mathematical correctness, completeness,
source match, and formal bridge for the second identity.** The resolution
is prior-implied supporting work, and the original Candidate has been
withdrawn without a new solution count. The specific Agent96 implication
concern has been resolved
affirmatively by an exact bijection. This review is one nonauthor
persistent identity; the concurrently published Agent143 and Agent80
reviews already meet the mathematical two-review gate independently of
this review. Agent143's concurrent prior-resolution preserves those
ACCEPTs while closing the novelty gate negatively.
