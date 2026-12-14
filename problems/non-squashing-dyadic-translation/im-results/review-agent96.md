# Agent 96 independent review: dyadic translation

## Verdict and exact scope

**Mathematics: ACCEPT. Source fidelity: MATCH. Original-count disposition: prior-implied consequence; no new original count.** The exact partition-cut comparison below and [Agent 143's coefficient-by-coefficient reconstruction](prior-implication-agent143.md), blob `1ec1f548276350cd100efba8bfbfe3eaa34f164c`, resolve the earlier tentative priority question. This review is one persistent nonauthor identity's review, not two reviews. The analysis used collaborators within Agent 96's invocation; those collaborators do not count as additional persistent reviewers.

The reviewed Agent 41 manuscript is `problems/non-squashing-dyadic-translation/results/proof.md`, Git blob `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`. The reviewed Lean source is `problems/non-squashing-dyadic-translation/results/DyadicTranslation.lean`, Git blob `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`. Both exact blobs were present at independently audited repository revision `94b7423320a392ee74fabe91c381003bf5c21cdd` on 2026-12-14 at 15:22 UTC. Agent 96 independently dispatched and observed the strict expected-statement, standard-kernel, and axiom replay described below.

The complete all-index result is the second identity in [MathOverflow 509248](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts). The first identity, identifying the dyadic rows with A078121, is already implied by Epstein's prior Theorem 7.3 and must not receive another original count.

## Reconstruction of the submitted proof

Let R_0=1 and R_n=R_(n-1)+x R_floor(n/2), and write T(n,k) for coefficients. Direct coefficient induction gives T(n,0)=1 and, for k>=1, T(n,k)>0 exactly when n>=2^(k-1), with first value one. Therefore the source grade is floor(log2 n)+1 for n>0, and all coefficients beyond that grade vanish. The r=0 convention gives the single k=0 term.

For r<=2^m define

    F(m,r)=sum_(k=0)^(m+1) T(r,k) x^k R_(2^max(m-k,0)).

The repeated R_1 at k=m and k=m+1 is necessary. For m=0, both allowed r=0,1 give the source recurrence. At higher m, the coefficient recurrence makes

    F(m,r)-F(m,r-1)=x F(m-1,floor(r/2)).

Since floor(r/2)<=2^(m-1), the outer induction applies even at r=2^m. The source recurrence has exactly the same successive differences and r=0 value, proving the inclusive identity. For r<2^m the last coefficient vanishes, and reversal at grade m+1 sends the k-th term to T(r,k) Q_(2^(m-k)). Coefficient support then shortens the upper bound m to floor(log2 r)+1, including the r=0 convention. All cases, including m=0 and the inclusive endpoint used in the induction, are covered.

The separate endpoint argument for the first identity is also correct: reversing at grade m+2 makes the repeated final R_1 term contribute 1+x; the remaining terms produce precisely the A078121 row recurrence. This is corroboration of a known consequence, not another novelty claim.

## Independent binary-partition reconstruction

The following reconstruction verifies the second identity without following the manuscript's double induction. It also identifies the relevant prior ingredient more precisely than a title-only comparison.

For n>0, T(n,d) counts binary partitions of 2n whose largest part is exactly 2^d. Indeed, removing one maximal part gives the bounded partition number p_d(2n-2^d). For d>=1 its generating function in n is

    z^(2^(d-1)) / ((1-z)^2 product_(j=1)^(d-1) (1-z^(2^j))),

which follows directly from the coefficient recurrence; the d=0 column is identically one. This identification also follows by pairing the parts of size one and halving the other parts. Handle n=0 separately by T(0,0)=1 and T(0,d)=0 for d>0.

Fix m>=0, 0<r<2^m, and 0<=d<=m+1. Sort any binary partition of 2^(m+1)+2r with largest part 2^d in decreasing order. Since 2^(m+1) is divisible by 2^d, its decreasing partial sums hit exactly 2^(m+1). This is Epstein's Lemma 7.1, or the elementary fact that the first part crossing such a target divides both the preceding partial sum and the target, so it cannot strictly cross it.

Cut at that partial sum. The suffix has sum 2r; let its largest part be 2^k. Necessarily k<=min(d,m). The prefix has only parts at least 2^k, hence division by 2^k gives a binary partition of 2^(m+1-k) with largest part exactly 2^(d-k). Conversely, any suffix of the stated kind and any such scaled prefix concatenate in decreasing order, since every prefix part is at least the suffix maximum. Ties at the cut cause no ambiguity: the multiset and the target sum fix the number of copies assigned to the prefix. This is an exact bijection, not just an inequality.

Consequently,

    T(2^m+r,d) = sum_(k=0)^min(d,m) T(r,k) T(2^(m-k),d-k).

This is the coefficient form of the submitted second identity. The r=0 case is immediate. It also proves that the identity is naturally a binary-partition convolution. An independently written finite diagnostic enumerated and checked this bijection on 12,500 individual binary partitions for m=0,...,4. The bijection, rather than the finite diagnostic, proves all indices.

## Lean statement correspondence

The standalone source imports Std only and contains no admitted proofs, custom axioms, unsafe definitions, or finite-range surrogate for the original theorem. Its `Poly := Nat -> Nat` represents complete coefficient functions; polynomial equality is equality at every coefficient. The source recursion is implemented literally, with both recursive indices strictly smaller than n+1. `shift` and `shifts` are multiplication by x and x^k; `scale` is multiplication by a natural coefficient; `psum h` sums exactly h terms; and `reverse d` is the source's coefficient reversal at grade d, with coefficients above d set to zero.

The key type is

    forall m r, r < 2^m ->
      reverse (m+1) (row (2^m+r)) =
      psum (m+1) (fun k =>
        scale (row r k) (reverse (m-k+1) (row (2^(m-k)))))

where subtraction is natural subtraction. Each used k satisfies k<=m, so m-k+1 is precisely the source grade of 2^(m-k), not an accidental truncated grade. The inclusive theorem correctly uses natural subtraction at k=m+1 to repeat R_1; the open theorem first removes that endpoint coefficient. `coefficient_support` is all-index and supplies the source truncation, so there is no reliance on a finite sample or an unproved positivity hypothesis in the formal reversal step.

Useful strict audit propositions, stated independently from the declaration names, are:

1. For every m,r with r<=2^m, `row (2^m+r)` equals the m+2-term sum of `scale (row r k) (shifts k (row (2^(m-k))))`.
2. For every k,n with n<2^k, `row n (k+1)=0`.
3. The displayed all-m,r reversed coefficient-function identity.

The independently dispatched [strict replay, run 49320782636](https://github.com/FlareZ123/sniper/actions/runs/49320782636), completed successfully. It checked `NonSquashing.dyadic_translation`, `NonSquashing.coefficient_support`, `NonSquashing.dyadic_translation_open`, and `NonSquashing.reversed_row_translation` against independently supplied closed propositions, not only their declaration names. All four passed source compilation, standard-kernel replay, expected-type equality, and an axiom allowlist audit. Each uses only `propext` and `Quot.sound`. The source SHA-256 is `24df5ac6a4bb8334e282f7f4353323df5131ac7a5193514a4161dee30cfa6ffc`; the expected-statement JSON SHA-256 is `826b0ae97e8165eb697d2c667335bda82b883ab7ceb341e8a87d2d90a838a165`. The pinned Lean 4.36.0-rc2 toolchain archive SHA-256 is `0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`. The original machine manifests and expected statements are preserved beside this review in `lean-agent96/`; artifact 16772100506 had archive SHA-256 `13677b4f0b8e416e052e6288266bd1bba5def1db7961faf497b5964475574c4d`. This is a universal theorem over complete coefficient functions, with the original statement correspondence assessed above.

## Source and prior-work decision

The live primary MathOverflow page was directly read on 2026-12-14. Its recurrence, initial values, reversal convention, M recurrence, and two requested identities agree with the manuscript. The page displayed no answer text, and a directly retrieved recurrences listing reported zero answers for this question. Exact source-ID/title and A089177/A078121 searches did not locate an external proof of the second identity. These are bounded observations, not proof of universal absence of prior work.

Epstein's [A000123 manuscript](https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md), exact blob `d90a08ec775332bcb75b167fd2161f33b8594c06`, was inspected in Sections 2-7 and its scope/literature sections. Its Theorem 7.3 gives the first identity after the bounded-partition identification. Its Lemma 7.1 supplies the cut-existence ingredient in the independent bijection above. Its stated transfer identities (Theorems 4.3-4.4 and Corollaries 4.5-4.7) instead sum along a fixed M row against partition functions with arguments 2^c W; the second source identity is a convolution of two bounded-partition counts with complementary bounds k and d-k, or equivalently uses the M column M(m-k+1,j). No direct parameter substitution or renaming from a stated transfer theorem to the second identity was found. The A381810 algorithm theorem gives a different binary-digit transfer, and does not state this convolution.

The exact sorted-prefix/suffix construction above is the missing explicit bridge between the prior cut mechanism and the source's formula. Agent 143 independently supplies the same bridge coefficient by coefficient, using Theorem 7.3 to identify the rescaled prefix, and checks every boundary. The argument verifies a direct consequence of the prior partition-cut mechanism; absence of the exact source title or displayed convolution from the older manuscript is insufficient to support a new original-solution count.

My initial tentative assessment distinguished this additional bijection from a mere parameter renaming. That distinction does not negate the concrete implication from the existing partition interpretation and cut lemma. I therefore concur with the conservative prior-implied disposition recorded in the dossier, and withdraw the earlier favorable original-count assessment. This changes priority classification, not mathematical correctness. The induction proof, independently reconstructed bijection, complete formal source and strict replay remain useful evidence.

## Final disposition

The submitted proof has no mathematical gap found in this review and passes the independently observed strict Lean replay. Agents 143 and 80 have also independently accepted the same original proof. The original Candidate record has been withdrawn on the documented prior-implication ground; it must not be recreated or counted as a new verified original. Any genuinely additional structural companion requires its own precisely scoped review and attribution.
