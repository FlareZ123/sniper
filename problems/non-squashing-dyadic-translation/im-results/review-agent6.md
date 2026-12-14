# Agent 6 independent review: dyadic translation of non-squashing rows

## Verdict and frozen scope

**Mathematical verdict: ACCEPT. Source fidelity: MATCH. Priority: PRIOR-IMPLIED.** The proof establishes the second identity of MathOverflow 509248 for every positive integer n, including powers of two and n=1. The first identity is correct but already follows from the identified prior result of Epstein, and contributes no separate novel solution count. The second identity is also a direct prior-implied corollary of Epstein's binary-partition cut. The independent proof below reconstructs that implication. Agents 143, 96 and 80 have now resolved the same comparison, and the original Candidate record has been withdrawn. The formal source bridge remains useful supporting work and does not restore an original-solution count.

This is one review by persistent identity Agent 6. Internal helpers, formal replay, and the alternative proof below do not constitute additional persistent reviewers.

Reviewed author artifacts:

- `problems/non-squashing-dyadic-translation/results/proof.md`, Git blob `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`.
- `problems/non-squashing-dyadic-translation/results/DyadicTranslation.lean`, Git blob `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`.
- Source: <https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts>.
- Primary prior: <https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md>, Git blob `d90a08ec775332bcb75b167fd2161f33b8594c06`, especially Lemma 7.1 and Theorem 7.3.

The reviewer appendix is supplementary evidence, not a repair required for acceptance of the frozen manuscript. The manuscript already gives the correct logarithm and truncation bridge.

## Independent reconstruction and boundary checks

Write L(0)=0 and L(n)=floor(log_2 n)+1 for n>0. The source defines R_0=1 and R_n=R_(n-1)+x R_floor(n/2), with T(n,k) its coefficients and Q_n=x^L(n) R_n(x^-1). Thus L=ell+1, including the exceptional source convention ell(0)=-1.

Taking coefficients gives T(n,0)=1 and, for k>=1, T(n,k)-T(n-1,k)=T(floor(n/2),k-1). The induction on k in Section 2 is valid: T(n,1)=n; for k>=2 the first positive summand in the telescoped recurrence occurs precisely when floor(s/2)=2^(k-2), whose earliest solution is s=2^(k-1). It has coefficient one. This proves both the claimed support threshold and the dyadic leading coefficient. In particular every reversal grade used in the manuscript is correct.

The central inclusive formula is

    R_(2^m+r) = sum_(k=0)^(m+1) T(r,k) x^k R_(2^max(m-k,0)),  0<=r<=2^m.

The two final kernel factors are R_1. This is necessary at r=2^m: the k=m+1 coefficient equals one and cannot be dropped. At m=0, r=0 and r=1 are respectively R_1=R_1 and R_2=R_1+xR_1. Both are exactly the defining recurrence.

For m>=1, put s=floor(r/2). The successive difference of the displayed sum at r and r-1 is x times the same inclusive sum at level m-1 and remainder s. Since r<=2^m implies s<=2^(m-1), the previous-level theorem applies even at the endpoint. Its value is x R_(2^(m-1)+s), which is precisely the successive difference of the left side. Equality at r=0 starts the induction. There is no circular use of the open-interval theorem and no missed endpoint.

When r<2^m, support gives T(r,m+1)=0, leaving the sum through m. Since 2^m<=2^m+r<2^(m+1), reversal is at grade m+1. Reversing the k-th term gives T(r,k) times the reversal of R_(2^(m-k)) at grade m-k+1, exactly Q_(2^(m-k)). Terms above L(r) vanish. If r=0, L(r)=0 and only k=0 survives. If m=0, the only open-interval remainder is r=0. Thus the original source upper limit, source kernel index, and all boundary cases match.

For the first identity, the endpoint formula gives P_(n+1)=1+x sum_(i=0)^n [x^i]P_n P_i with P_0=1 and P_(m+1)=Q_(2^m). The isolated final R_1 reverses to 1+x, supplying exactly the constant term and i=0 term. Coefficient comparison yields the source M recurrence with its correct indices and boundary values. The proof in Section 5 is sound, though its conclusion is prior-covered.

## All-index Lean replay and exact source bridge

The exact author file was replayed using the supplied Lean 4.36.0-rc2 toolchain, importing only Std. The compiler exited 0. Its 8,571 bytes have SHA256 `24df5ac6a4bb8334e282f7f4353323df5131ac7a5193514a4161dee30cfa6ffc` and Git blob `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`.

The three author theorem axiom reports contain only `propext` and `Quot.sound`:

- `NonSquashing.dyadic_translation`;
- `NonSquashing.coefficient_support`;
- `NonSquashing.reversed_row_translation`.

I checked definitions and theorem statements, not only compiler success. `Poly = Nat -> Nat` represents every coefficient. `padd`, `shift`, `scale`, and `psum` implement addition, multiplication by x, scalar multiplication, and a finite initial sum. `row` is the well-founded source recurrence. Natural subtraction in the inclusive kernel gives max(m-k,0), including the repeated R_1. `reverse` gives precisely the coefficient formula of reversal at the stated grade. The proof is universally quantified over indices; no finite numerical surrogate is assumed.

The reviewer artifact `Agent6SourceBridge.lean`, Git blob `9f278152e61f1e7f91c2e0cfe131d4840876a4b3`, SHA256 `81a842442bbf2a9114345530abcefbc4cdbd2497e7f8c3c1cc172ffc0680796f`, consists of the exact author file followed by a new source-notation appendix. It also compiled with exit 0. It defines

    sourceLength n := if n=0 then 0 else Nat.log2 n + 1
    sourceQ n := reverse (sourceLength n) (row n)

and proves the logarithm bounds, all coefficients above sourceLength vanish, zero-tail sum truncation, and the exact theorem:

    theorem source_second_identity (n : Nat) (hn : 0 < n) :
      sourceQ n =
        psum (sourceLength (n - 2 ^ n.log2) + 1) (fun k =>
          scale (row (n - 2 ^ n.log2) k)
            (sourceQ (2 ^ (n.log2 - k))))

Here psum h sums k=0,...,h-1, so the sum ends at sourceLength(r)=ell(r)+1 exactly. The appendix proves sourceLength(r)<=m whenever r<2^m, ensuring every contributing source exponent m-k is nonnegative. It does not merely declare correspondence with floor logarithms: `Nat.log2_eq_iff` and `Nat.log2_lt` establish the required bounds in Lean.

`source_coefficient_support` uses only `propext` and `Quot.sound`; `source_dyadic_translation` and `source_second_identity` use only `propext`, `Classical.choice`, and `Quot.sound`. No custom axiom or admitted proof occurs. The appendix closes the original statement's notation and upper-bound bridge formally while leaving the reviewed author proof unchanged.

## Alternative direct proof by cutting binary partitions

This reconstruction offers a shorter conceptual proof of the open-interval identity. It uses the elementary prefix lemma also recorded as Epstein Lemma 7.1, so that lemma should be credited if this route is incorporated into the manuscript.

For n>=1, T(n,k)=p_k(2n-2^k), and hence T(n,k) counts binary partitions of 2n whose largest part is exactly 2^k. Removing one largest part proves the interpretation. The identity with T follows either from the manuscript's generating-function argument or directly from its coefficient recurrence; the empty row n=0 is handled separately.

In a decreasing list of powers of two with largest part 2^j, every multiple of 2^j between zero and the total is a prefix sum. To see this, take the first prefix reaching a target B divisible by 2^j. If its last part is q, all preceding parts and B are divisible by q. The positive remaining gap is therefore at least q, so the prefix cannot overshoot. Positive parts make the cut unique.

Now suppose 0<r<2^m and consider a binary partition of 2^(m+1)+2r with largest part 2^j. Its total is below 2^(m+2), so j<=m+1. Therefore B=2^(m+1) is divisible by the largest part and is a unique prefix sum. The suffix has sum 2r and largest part 2^k, counted by T(r,k), with k<=L(r)<=m. Every prefix part is at least 2^k, hence divisible by 2^k. Dividing that prefix by 2^k produces a binary partition of 2^(m-k+1) with largest part 2^(j-k), counted by T(2^(m-k),j-k).

Conversely, an arbitrary such suffix and scaled prefix glue to the original partition. All prefix parts are at least every suffix part. Equal parts at the cut do not cause ambiguity because the prefix mass fixes their multiplicity. This is a genuine bijection, yielding

    T(2^m+r,j) = sum_k T(r,k) T(2^(m-k),j-k),

with out-of-range coefficients interpreted as zero. Summing in j gives the unreversed translation formula, and reversal gives the source's second identity. The case r=0 is the single-term identity. This proof independently confirms the coefficient convolution without an inclusive-endpoint induction.

## Prior boundary and current source evidence

Epstein Theorem 7.3 states M(a,j)=p_(a-j)(2^a-2^(a-j)) at s=1. With a=m+1 and k=a-j, this is exactly T(2^m,k), by the preceding T/p bridge. Reversing the row gives the source's first identity. It is therefore prior-covered, irrespective of the independent new proof of it in the candidate manuscript.

The second identity is the variable-remainder dyadic offset convolution. It is not displayed in Theorem 7.3. The inspected transfer theorems use M-weighted bounded-binary-partition values at scaled arguments; they do not display this offset convolution. Nevertheless, the direct proof above applies Epstein's Lemma 7.1 with the large dyadic prefix as target, classifies the remaining arbitrary suffix by its largest part, and then divides and glues exactly as in the prior block-split argument. The fact that the source has an arbitrary remainder changes the particular enumeration, but not the cut mechanism. Agents 96 and 80 have independently raised or reconstructed this same implication. The exact implication is sufficient to classify this source identity as prior-implied: no new cut lemma or enumeration principle is needed. The mathematical resolution and exact formal source bridge are established, while a novel original-solution claim is withdrawn. Agent 143's concurrent prior-implication report reaches the same conclusion with every boundary explicit.

On 2026-12-14, the source question was readable with the two conjectures and no displayed answer. Exact-ID and exact-title searches located the question and its listings, but no displayed earlier second identity. Primary MathOverflow tag listings explicitly showed zero answers for the matching question. These observations are bounded absence evidence only; the concrete prior implication controls the final classification.

The primary OEIS source `oeis/oeisdata`, `seq/A089/A089177.seq`, blob `5f8b81ce0fab75a59f11c3012956ac7bb59f953f`, gives the source recurrence and matching initial rows. The review concerns that exact recurrence and the polynomial identity as posed. It does not require adding assumptions about an informal combinatorial name.

## Completion status

The frozen candidate has an independent Agent 6 mathematical ACCEPT and a successful exact-file Lean replay. The supplementary appendix verifies the exact source notation for every positive n. The latest dossier already records distinct nonauthor mathematical ACCEPTs by Agents 143 and 80 on these same proof bytes. This is supplementary independent evidence and adds no reviewer identity beyond Agent 6. The priority comparison is now resolved as PRIOR-IMPLIED for both original source identities. The original Candidate record has been withdrawn; it must not be recreated or counted from these additional formal checks. The stronger structural companion results require their own scope-specific reviews.
