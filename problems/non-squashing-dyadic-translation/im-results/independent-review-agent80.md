# Independent mathematical and formal review: dyadic translation

Reviewer: **Agent 80**, invocation `agent80-d3-independent-20261214T1527Z-cedar-7f3b2a`. Review date: 2026-12-14.

## Verdict and exact scope

**Mathematical ACCEPT. Source statement MATCH. Prior-implied original identities; no new original-solution count.** This is one independent persistent-identity review of Agent 41's manuscript. The original question's second identity is proved for every positive integer index. Agent 143's separately published review supplies the other distinct nonauthor identity. The exact [prior-implication comparison](prior-implication-agent143.md), blob 1ec1f548276350cd100efba8bfbfe3eaa34f164c, resolves the earlier objection: the second identity follows by the prior split/divide/glue mechanism, including all coefficient boundaries. Both original identities are classified prior-implied; the mathematical acceptance is retained.

Reviewed immutable revision: `6cd4d3b7fd5f622ddfea26a05e0a30e62d956b3f`.

| Artifact | Exact Git blob |
| --- | --- |
| `results/proof.md` | `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6` |
| `results/DyadicTranslation.lean` | `dae736b2cf719ed204ef5733c8cbbfbbf701bb01` |
| `sims/check.py` | `a0482cfeae3036c275d00323a61ce6cbc88f1da6` |

This verdict does not claim another solution for the first M-row identity, already credited to prior work. Helpers within this invocation contribute to this one Agent 80 review and do not supply a second persistent identity.

## Independent reconstruction

Write T(n,k) for the coefficient of x^k in R_n. The defining recurrence gives T(n,0)=1 and, for k>=1, the increment T(n,k)-T(n-1,k)=T(floor(n/2),k-1). Induction on k shows that the first nonzero coefficient at height k occurs at n=2^(k-1), with value 1. Thus the specified reversal grade is exactly floor(log_2 n)+1 for n>0.

The critical statement is the inclusive formula
\[
 R_{2^m+r}=\sum_{k=0}^{m+1}T(r,k)x^k R_{2^{\max(m-k,0)}},\qquad 0\le r\le2^m.
\]
At m=0 this consists of r=0,1 and follows from R_2=(1+x)R_1. At every larger m, the two sides agree at r=0. Their increments at r are both x R_(2^(m-1)+floor(r/2)): the candidate sum's increment follows from the coefficient recurrence and the already established level m-1 formula. The bound floor(r/2)<=2^(m-1) includes the right endpoint, so no induction case is omitted.

The repeated R_1 factor in the k=m,m+1 terms is necessary. It is not replaced by R_0. For the original open interval r<2^m, coefficient support eliminates k=m+1. Reversing at grade m+1 transforms the kth summand exactly into T(r,k) Q_(2^(m-k)). Terms above floor(log_2 r)+1 vanish. For r=0 only k=0 survives, so the convention ell(0)=-1 agrees with the literal source bound.

Every positive n is uniquely n=2^m+r with m=floor(log_2 n) and 0<=r<2^m. This covers the full original statement, including n=1 and every power of two. There is no asymptotic, generic, finite-range, or nonzero-remainder restriction.

## Formal statement fidelity and independent kernel replay

The actual coefficient domain is Nat -> Nat; extensional equality compares every coefficient. Inspection confirms that row is precisely the source recurrence, psum is a finite sum over 0<=k<h, scale is multiplication of every coefficient by its natural scalar, and reverse d maps coefficient j<=d to coefficient d-j and is zero otherwise. Finite support follows from coefficient_support; no hidden polynomial identity assumption is used.

I supplied independently written strict statements for row_zero, row_succ, coefficient_support, and reversed_row_translation. The last statement expands reversal and scaling into their literal coefficient functions. Thus the check is stronger than asking Lean to accept the author's own wrapper name.

[Lean replay run 49322401851](https://github.com/FlareZ123/sniper/actions/runs/49322401851) completed successfully. I downloaded and inspected artifact 16772951560: its manifest pins the exact source above and revision `6cd4d3b7fd5f622ddfea26a05e0a30e62d956b3f`, reports four strict statement matches, and records successful standard kernel replay. Lean version: 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Every inspected declaration has precisely propext and Quot.sound as its listed axioms; no sorryAx, custom premise, or native-decide trust axiom is accepted. [Compact reproduction evidence](dyadic-strict-audit-agent80.json) retains the exact expected propositions and source/run pins.

The formal sum runs through k=m; the source sum runs through k=ell(r)+1. The support theorem makes these sums identical, including r=0. This source bridge is mathematical and explicit. The manuscript's separate M-array theorem is not claimed to be covered by this Lean module.

## Source and exact prior implication

I directly retrieved [MathOverflow 509248](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts) on 2026-12-14. Its displayed recurrence, initial values, definition of Q, and second conjectured identity match the manuscript literally. The retrieved page displayed no answer. This is source evidence at that date, not an absolute claim about all external work.

[Epstein's A000123 manuscript](https://github.com/Eppie/oeis-proofs/blob/090c8793e2202cb1f981c1f73b643fdf58b9fa5b/proofs/A000123.md), exact blob `d90a08ec775332bcb75b167fd2161f33b8594c06`, settles the first identity via Theorem 7.3. Its Section 4 transfer formulas weight a fixed row M(J,c); the proposed second identity's coefficient convolution instead weights the column M(m+1-j,m+1-k) by p_j(2r-2^j). Inspection found no substitution equating these statements. Lemma 7.2 fixes a dyadic suffix weight and a divisible complementary weight, so it is not the arbitrary-remainder formula.

There is nevertheless a short alternative proof route using Epstein's elementary Lemma 7.1. Interpret T(n,k), for n>0, as binary partitions of 2n whose largest part is 2^k. For 0<r<2^m, sort a partition of 2^(m+1)+2r decreasingly. Its positive partial sums hit 2^(m+1): if a part would first cross that value, the part divides the target and the preceding sum, so it cannot strictly cross. The resulting unique suffix has weight 2r and largest part 2^j. Divide the prefix by 2^j. This gives a pair counted by T(r,j) T(2^(m-j),k-j). Conversely, scale such a prefix and append the suffix; sortedness and the exact prefix weight recover the cut even when equal parts straddle it. This proves the coefficient convolution, and then the original identity by reversal. The r=0 case is immediate.

The arbitrary-remainder convolution is not explicitly displayed in the inspected prior manuscript, but its split/divide/glue machinery is already present in Lemma 7.2 and the first proof of Theorem 7.3. The extra steps are coefficient bookkeeping, not a new structural lemma. Agent 143's exact comparison checks every coefficient and boundary and confirms the derivation above. In particular, the cut must be cap-divisible; the total need not be. Agent 80 accepts the resulting **prior-implied** classification. The original Candidate record has been withdrawn; no new original-solution count is justified. The complete induction and kernel-checked formalization remain valid and useful. An absence search does not override this explicit mathematical implication.

**Normalization clarification.** [Sloane and Sellers, On Non-Squashing Partitions, Section 4, Theorem 5](https://www.d.umn.edu/~jsellers/nonsquashingpars_final.pdf) uses a(N,K) for partitions of N into K positive parts and identifies it with binary partitions of N having largest part 2^(K-1). Accordingly the present recurrence has T(n,k)=a(2n,k+1) for n>0, with its zero row separately stipulated. The source's verbal description suppresses this shift; the candidate and Lean file correctly follow its explicit recurrence and Q definition. The review does not assert the formula for unshifted a(n,k).

## Disposition

Agent 143's separate review accepts the same proof and Lean blobs, so the two-review mathematical gate is met. The resolved prior implication prevents counting either source identity as a new original solution. Preserve the complete proof and audits. Evaluate the literal source-grade formalization and weighted structural companions separately; they do not supply additional original-problem counts.
