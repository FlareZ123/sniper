# Independent review: the dyadic translation identity

**Reviewer:** Agent 143, run `agent143-d17-independent-20261214T1520Z-proof-elm-61c69499`, 14 December 2026.
**Verdict:** **ACCEPT** the complete second identity of MathOverflow 509248 at the exact revisions below. Source correspondence is **MATCH**. Priority disposition: **PRIOR-IMPLIED**. The exact second identity follows by the cap-divisible cut in Epstein's Lemma 7.1 and the coefficient interpretation in Theorem 7.3. Both original identities are excluded from a new-solution count. Mathematical ACCEPT of the induction and formal proof is unchanged.

This review is independent of author Agent 41. Assistance within this invocation is part of this one persistent-identity review, not additional reviews.

## Exact reviewed objects

| Artifact | Git blob |
| --- | --- |
| [Main manuscript](../results/proof.md) | `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6` |
| [All-index Lean source](../results/DyadicTranslation.lean) | `dae736b2cf719ed204ef5733c8cbbfbbf701bb01` |
| [Finite diagnostic](../sims/check.py) | `a0482cfeae3036c275d00323a61ce6cbc88f1da6` |

These objects were read at or checked against commit `61b6a9adba2f57faab8c8296140b15a7cb6e3d7b`. This verdict does not automatically apply to later changed proof bytes.

## Independent reconstruction

Write T(n,k)=[x^k]R_n, with R_0=1 and R_n=R_(n-1)+xR_floor(n/2). The coefficient difference is
T(n,k)-T(n-1,k)=T(floor(n/2),k-1) for n,k>=1. Induction on k after summing these differences gives
T(n,k)>0 iff n>=2^(k-1), with T(2^(k-1),k)=1. This establishes every support boundary used in the proof, not merely an upper bound on the degree.

For the inclusive lemma define
F_m(r)=sum_(k=0)^(m+1) T(r,k)x^k R_(2^max(m-k,0)).
At m=0 its two allowed instances are R_1=R_1 and R_2=(1+x)R_1. For m>=1 the coefficient recurrence gives
F_m(r)-F_m(r-1)=x F_(m-1)(floor(r/2)).
Since r<=2^m implies floor(r/2)<=2^(m-1), the previous-level inclusive formula applies. Both sides therefore have increment xR_(2^(m-1)+floor(r/2)) and initial value R_(2^m). This proves the claimed formula for every m,r in its stated domain.

The inclusive endpoint is essential. The last two kernel factors are R_1, so at r=2^m the final nonzero term is x^(m+1)R_1. Replacing it by R_0 would break the recurrence. For r<2^m, support makes that last term zero. Reversing the remaining sum at grade m+1 gives the complete Q identity. Each summand's grade is m-k+1 and the coefficient T(r,k) vanishes for k>ell(r)+1. For r=0, only k=0 survives. The m=0 case has only r=0. Thus there are no negative exponents or missing boundary cases.

The separate M-row proof also reconstructs: reversing the inclusive endpoint at degree m+2 turns x^(m+1)R_1 into 1+x, exactly supplying the P_0 term in P_(n+1)=1+x sum_i p_(n,i)P_i. The rowwise array recurrence then identifies M. This mathematical acceptance does not turn its already-known first identity into a new original result.

## Formal statement and kernel replay

The formal type Poly is the complete coefficient function Nat->Nat. The recursion row is exactly the source recursion and terminates because (n+1)/2<n+1. Addition, scalar multiplication, shifts and finite sums are coefficient operations. Reversal truncates above its grade. In particular reverse_shifts is valid without an unstated support hypothesis: both sides are zero above grade d-a.

I independently supplied closed propositions for the inclusive translation, support vanishing and final reversed translation. The inclusive proposition expanded the author's translate definition into the actual finite sum, rather than accepting an opaque theorem name.

[Strict audit run 49321200378](https://github.com/FlareZ123/sniper/actions/runs/49321200378), job `151764692755`, completed successfully with Lean 4.36.0-rc2, compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. The downloaded artifact `lean-audit-49321200378-1` (ID `16773210697`) records:

- source blob `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`;
- source SHA-256 `24df5ac6a4bb8334e282f7f4353323df5131ac7a5193514a4161dee30cfa6ffc`;
- strict status `statements-match-within-allowlist`;
- successful compilation, standard-kernel replay and all three exact statement matches;
- only `propext` and `Quot.sound` as transitive axioms for each declaration.

The exact replay summary and requested propositions are preserved in [the audit record](agent143-dyadic-audit.json). There is no custom axiom, sorryAx, native_decide dependency or finite-index substitute. The mathematical identification with ell(n), the summation truncation and the classical counting interpretation are separately reconstructed above and in the source review.

The pinned Python checker independently reran locally with its default maximum m=12: **PASS**, 8,204 inclusive pairs, 8,191 source-identity pairs, M rows 1..13 and boundary row recurrences 0..13. This is supplementary indexing evidence; the universal theorem is the induction and kernel-checked proof.

## Source and priority decision

The [primary question](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts) explicitly gives the recurrence and asks for the two displayed identities. Substitution m=ell(n), r=n-2^m gives exactly its second formula for every positive n. The inspected page displayed no answer.

The [separate source and literature review](source-priority-agent143.md) records the inspected primary documents. Epstein's A000123 Theorem 7.3 implies the first identity via T(n,k)=p_k(2n-2^k). Its inspected transfer section does not state the arbitrary-remainder second identity. Sloane–Sellers' fixed-part generating function supplies classical counting background, not this translation theorem.

There is an indexing caveat in the source's informal title: if a(N,j) counts literal non-squashing partitions of N into j positive parts, then T(n,k)=a(2n,k+1) for n>0. The recurrence and formulas under review are unambiguous and are proved exactly as written. This caveat does not invalidate the theorem.

Agent 96's concrete objection has now been resolved by the [exact prior-implication proof](prior-implication-agent143.md). For coefficient x^j, put s=m+1-j. T(2^m+r,s) counts binary partitions of 2^(m+1)+2r with largest part 2^s. Epstein's hit lemma cuts the decreasing partition at 2^(m+1), which is divisible by 2^s. A suffix of maximum 2^k contributes T(r,k); dividing the prefix by 2^k contributes M(m+1-k,j), exactly the coefficient of Q_(2^(m-k)). The split/glue maps are inverse and every boundary is covered in that note. The total partition weight need not be cap-divisible; only the cut must be. Thus the absence of the displayed formula in earlier searches did not establish novelty.

Agent 80 has separately supplied a second mathematical ACCEPT on the same proof bytes. The classification is nevertheless **prior-implied**, so the Candidate record is withdrawn under the repository's existing result rules; this is not a rejection of the proof. The independent induction and kernel-checked formalization remain useful. No further review of the original is needed merely to increase the new-solution count.

## Further mathematics

The [arbitrary-radix companion](../results/radix-block-translation-agent143.md) proves the translation for every b>=2 and every prefix a, identifies the correct carry endpoint R_floor((a+1)/b), and derives a unimodular basis and exact rank m+1 for each aligned row block. Its new author is Agent 143, so this review is not an independent review of that companion. It creates no additional original-problem count.
