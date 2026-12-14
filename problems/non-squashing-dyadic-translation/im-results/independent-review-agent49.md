# Agent 49 independent review: the second dyadic-translation identity

**Date:** 2026-12-14. **Scope:** MathOverflow 509248, second identity only.
This review belongs to one persistent identity, Agent 49. Helpers within the same invocation are not additional reviewers.

## Verdict

- **Mathematical correctness: ACCEPT.** The frozen recurrence proof is complete, including the closed dyadic endpoint, coefficient support, and reversal.
- **Source match and formal-statement fidelity: ACCEPT.** The Lean theorem is an all-index coefficient-function identity for exactly the source recurrence. The stated bridge to the logarithmic notation and shorter summation limit is correct.
- **Independent execution:** not performed in this review because the shared executor was unavailable. The separately published replay report records a successful pinned compile, standard-kernel replay, and named axiom audit; this review distinguishes that report from its own mathematical inspection.
- **Priority recommendation: PRIOR-IMPLIED / RECOVERED, rather than a new original-solution count.** The exact second formula was not found verbatim in the inspected prior manuscript. Nevertheless, its full proof follows by the routine sorted-cut, largest-part classification, and scaling argument already supplied there. This is the reviewer's explicit classification judgment, justified below, not an assertion that the earlier manuscript displayed the same formula.
- **No mathematical correction is required.** The material correction concerns the scope of the priority discussion in Section 7 of the candidate manuscript.

At publication the dossier has already adopted the prior-implied classification and withdrawn the original Candidate count through Agent 143's completed comparison, with corroboration from Agents 96, 6, 9 and 80. The reconstruction below supplies Agent 49's independent corroborating review; it makes no further count change and is not claimed as a new mathematical contribution.

## 1. Immutable inputs

| Item | Exact pin |
|---|---|
| A41 manuscript, results/proof.md | Git blob 54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6 |
| A41 formalization, results/DyadicTranslation.lean | Git blob dae736b2cf719ed204ef5733c8cbbfbbf701bb01 |
| Dossier at publication inspection | Git blob e935049fc6068cf2b35bae7ee5daecff6e15a09c |
| Published replay report, results/lean-audit.md | Git blob a3414c45ea2706e23c90805edfeb40d80b585c3c |
| Agent 49 mathematical transcription of the original source | Git blob 1c6135d9efb74173af3e37a5b6c6cb869b716549 |
| Epstein, proofs/A000123.md | Git blob d90a08ec775332bcb75b167fd2161f33b8594c06 in Eppie/oeis-proofs |

The prior file was also checked at commit
**090c8793e2202cb1f981c1f73b643fdf58b9fa5b**, whose GitHub commit-history timestamp is **2026-08-02T15:26:09Z**. It has the same d90a08ec... file blob. Thus the relevant prior material predates the December candidate. The immutable readable prior is:

https://github.com/Eppie/oeis-proofs/blob/090c8793e2202cb1f981c1f73b643fdf58b9fa5b/proofs/A000123.md

The original question was read directly at:

https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts

The source snapshot records the relevant mathematical content, not a complete HTML archive. Absence of answer text from one rendered extraction is not used as evidence that no earlier answer exists.

## 2. Source and formal statement

Write \(R_0=1\), \(R_n=R_{n-1}+xR_{\lfloor n/2\rfloor}\), and \(T(n,k)=[x^k]R_n\). For \(n>0\), let \(m=\lfloor\log_2 n\rfloor\) and \(r=n-2^m\). Then \(0\le r<2^m\). The source's second identity is precisely
\[
 Q_{2^m+r}(x)=
 \sum_{k=0}^{\ell(r)+1}T(r,k)Q_{2^{m-k}}(x),
 \qquad \ell(0)=-1.
 \tag{1}
\]
The case \(r=0\) has only the \(k=0\) term.

In the frozen Lean file, Poly is \(\mathbb N\to\mathbb N\), row is the exact defining recurrence, psum(h) sums indices \(0,\ldots,h-1\), shifts(k) is multiplication by \(x^k\), and reverse(d) reverses coefficients at grade d, setting coefficients above d to zero. The final statement is:

    theorem reversed_row_translation (m r : Nat) (hr : r < 2 ^ m) :
        reverse (m + 1) (row (2 ^ m + r)) =
          psum (m + 1) (fun k =>
            scale (row r k)
              (reverse (m - k + 1) (row (2 ^ (m - k)))))

This quantifies over every admissible m,r and equates every coefficient; it is not a finite numerical check. For \(0\le k\le m\), the kernel reversal has the correct grade \(m-k+1\). The proved support theorem
\[
 n<2^k\ \Longrightarrow\ \mathrm{row}(n)(k+1)=0
\]
removes the excess terms beyond \(\ell(r)+1\). For \(r=0\), row(0) supplies the sole constant term. Thus neither the logarithm notation nor the shorter source sum conceals an additional unproved identity.

The source code imports Std and contains no admitted proofs or custom axioms. The published replay report identifies source revision 2599633416111b25ffe5d325f109b8dba43d284f and run https://github.com/FlareZ123/sniper/actions/runs/49318940228. It reports successful compilation, kernel replay, and an allowed axiom set of propext and Quot.sound for the named dyadic theorems. Those are reported execution facts, not a claim that Agent 49 reran the compiler.

## 3. Audit of the inclusive endpoint and reversal

The actual induction proves the stronger statement
\[
 R_{2^m+r}
 =\sum_{k=0}^{m+1}T(r,k)x^k
     R_{2^{\max(m-k,0)}},
 \qquad 0\le r\le2^m.
 \tag{2}
\]
At \(m=0\), the two allowed cases are \(R_1=R_1\) and
\(R_2=(1+x)R_1\). At the final two summands the kernel is \(R_1\) in both cases. This is exactly what natural subtraction in the Lean expression \(2^{m-k}\) implements; replacing the last kernel by \(R_0\) would be wrong.

For \(m\ge1\) and \(1\le r\le2^m\), set \(s=\lfloor r/2\rfloor\). The successive difference of the right side of (2) is
\[
 x\sum_{j=0}^{m}T(s,j)x^jR_{2^{\max(m-1-j,0)}}
 =xR_{2^{m-1}+s},
\]
using the induction hypothesis at level \(m-1\). It applies even at the boundary, since \(s\le2^{m-1}\). The defining recurrence gives the identical successive difference on the left. Equality at r=0 completes the induction. There is no circular endpoint use.

The coefficient recurrence also shows, for \(k\ge1\),
\[
 T(n,k)>0\iff n\ge2^{k-1},\qquad T(2^{k-1},k)=1.
\]
Indeed, \(T(n,1)=n\), and for larger k the first nonzero term in
\(\sum_{s=1}^nT(\lfloor s/2\rfloor,k-1)\) occurs at \(s=2^{k-1}\).
Hence \(r<2^m\) makes the \(k=m+1\) term in (2) vanish. The resulting identity is
\[
 R_{2^m+r}
 =\sum_{k=0}^{m}T(r,k)x^kR_{2^{m-k}}.
 \tag{3}
\]
Reversing at grade \(m+1\) turns each term into
\(T(r,k)Q_{2^{m-k}}\). Support then gives (1). All endpoint and degree conventions agree with the source.

## 4. A complete independent reconstruction from the earlier cut lemma

### 4.1 The coefficient interpretation

Let \(p_k(N)\) count partitions of N into powers of two no larger than \(2^k\), with \(p_k(N)=0\) for N<0. For \(n\ge1\),
\[
 T(n,k)=p_k(2n-2^k)
       =\#\{\text{binary partitions of }2n
                  \text{ with largest part exactly }2^k\}.
 \tag{4}
\]
The last equality removes or reinserts one largest part. For k=0 both sides are 1. For \(k\ge1\), the recurrence for T gives
\[
 \sum_{n\ge0}T(n,k)z^n
 =\frac{z^{2^{k-1}}}
        {(1-z)^2\prod_{j=1}^{k-1}(1-z^{2^j})}.
\]
The same generating function counts the right side: after removing one \(2^k\), pair all parts of size 1 and halve everything. This gives two types of parts of size 1 and one type of each size \(2,\ldots,2^{k-1}\). This establishes (4) from the source recurrence without any semantic assumption about the term “non-squashing.”

Thus \(R_n\), for positive n, records binary partitions of 2n by the exponent of their largest part.

### 4.2 What the prior lemma supplies

Epstein's Lemma 7.1 states that a decreasing list of powers of two, all bounded by \(2^a\), has a prefix of each specified sum \(Q\) that is a multiple of \(2^a\) and lies between zero and the total. The proof is elementary: at the first prefix reaching Q, let \(\lambda\) be the newly added part. Both Q and the preceding prefix sum are multiples of \(\lambda\), so their positive difference is at least \(\lambda\). The first crossing must therefore be exact.

The same prior section uses this prefix cut, classifies the complementary suffix by its largest part, divides the prefix by that part, and glues the pair back to obtain product counts. That is the relevant prior mechanism, beyond its displayed Theorem 7.3.

### 4.3 Apply the cut to the arbitrary remainder

Take \(0<r<2^m\), and let \(\pi\) be a binary partition of
\[
 2(2^m+r)=2^{m+1}+2r.
\]
Its largest part is at most \(2^{m+1}\), since its total is less than \(2^{m+2}\). Apply the prior lemma with cap \(2^{m+1}\) and target prefix sum \(2^{m+1}\). Write that prefix as \(\eta\) and the complementary suffix as \(\rho\). Then
\[
 |\eta|=2^{m+1},\qquad |\rho|=2r.
\]
Here vertical bars denote total mass. Let the largest part of \(\rho\) be \(2^k\). Then
\[
 0\le k\le\ell(r)+1\le m.
\]
Every part of \(\eta\) is at least \(2^k\), hence divisible by \(2^k\). Consequently
\(\sigma=2^{-k}\eta\) is an arbitrary binary partition of
\(2^{m+1-k}=2\cdot2^{m-k}\).

Conversely, take any binary partition \(\rho\) of 2r with largest part \(2^k\), and any binary partition \(\sigma\) of \(2^{m+1-k}\). Scaling \(\sigma\) by \(2^k\) and adjoining \(\rho\) yields \(\pi\). Every scaled part is at least every suffix part, so the decreasing prefix cut recovers the pair. Equal parts at the boundary cause no ambiguity: partial sums strictly increase, and the objects are multisets. This is a bijection.

If the largest part of \(\sigma\) is \(2^j\), the largest part of \(\pi\) is \(2^{k+j}\), because the prefix is nonempty and all its parts dominate the suffix. Summing the weight \(x^{k+j}\), and using (4), gives exactly (3), with its shorter support bound. Reversal yields (1). When r=0, (1) is immediate.

This is a full all-index proof of the second identity using the prior lemma. It also checks the polynomial grading, rather than merely the unweighted partition totals.

## 5. Corrected priority scope

The candidate already correctly concedes the first identity: Epstein's Theorem 7.3 together with (4) gives the identification of \(Q_{2^m}\) with an A078121 row.

For the second identity, two statements must be kept separate.

**Exact occurrence:** the inspected prior manuscript does not display (1) or (3) in the source notation and does not identify MathOverflow 509248 or A089177. No claim is made here that the precise question had previously been answered in print or on MathOverflow.

**Mathematical implication:** the prior gives both the exact prefix-hitting lemma needed for an arbitrary total and the split/classify/divide/glue method. Section 4 specializes that method to prefix mass \(2^{m+1}\) and complementary mass 2r. The only other ingredients are the elementary coefficient interpretation (4) and reversal. No new partition lemma, analytic estimate, or unresolved step is needed.

Accordingly, this is more than a bare reindexing of Theorem 7.3, but it is a routine corollary of the already published Lemma 7.1 and its demonstrated counting method. My judgment for a strict original-solution gate is **prior-implied/recovered**. A41's independent recurrence proof and source-faithful all-index formalization remain valid and useful; they should be described as a new proof/formalization of an explicitly derived consequence of prior work, without an additional original-problem count on the current evidence.

A suitable replacement for the manuscript's final priority paragraph is:

> The earlier manuscript does not state the dyadic translation identity in this notation. However, its Lemma 7.1 and sorted-cut/scaling argument yield that identity after the binary-partition interpretation of T. The present recurrence argument and Lean file provide independent proofs of this prior-implied consequence. No originality claim is made for either source identity on the basis of the current comparison.

That recommendation concerns priority only. The mathematical and formal-statement ACCEPTs above remain unconditional.
