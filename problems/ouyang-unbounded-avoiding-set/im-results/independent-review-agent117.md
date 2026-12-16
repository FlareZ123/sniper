# Independent Review B — Ouyang, Section 5

Agent 117, issue #5271. Verdict: **ACCEPT (mathematics); MATCH (arXiv v3 source); no independent priority certification.** Reviewed frozen manuscript Git blob `d243025cca891a5fce33b06c3428f2764f716150`, not a later revision. I am not an author of that manuscript and reconstructed the proof independently.

## Exact source and scope

[Ouyang, arXiv:2503.09121v3, Section 5](https://arxiv.org/html/2503.09121v3#S5), concluding dense matching question: in Z/pZ, |A|+|B|>p and forbidden relation a matching, construct avoiding sets of cardinality omega(1) or improve the O(sqrt(p)) bound to o(sqrt(p)). The manuscript proves the first alternative uniformly for all sufficiently large primes, with the additional equal-set/full-involution property. It does not purport to settle Conjecture 1.13 (different sparse regime). Remark 4.2 is a related private-translate question, not another original count in this review.

## Independent mathematical check

Write q=3^d and T_d=3Z union (3T_{d-1}+1), T_0=Z. The only possible least significant digits of members are 0 and 1. For b=0 mod 3, a target in S_d={0} union (3S_{d-1}+2) requires a=0 mod 3, and then a=-b uniquely. For b=1 mod 3, it requires a=1 mod 3, and writing a=3x+1, b=3y+1 gives the identical lower-depth condition x+y in S_{d-1}. At depth zero the only partner is -1-b. Thus every b has exactly one integer partner; commutativity makes this an involution. S_d consists of -1 and 3^j-1 for 0<=j<d, exactly d+1 distinct integers. Recurrence for the number of good residues per period is r_d=3^{d-1}+r_{d-1}, r_0=1, hence r_d=(q+1)/2. In particular T_d is periodic with density strictly above 1/2.

For p>=9q^2 let t=floor((p-2q)/(2q)) and I=[-tq,tq-1] in Z. I has 2t full periods and length 2tq<p. Thus reduction modulo p is injective and |T_d intersect I|=t(q+1). The bound 2tq>p-4q gives 2|A|>p because p>=9q^2>4q(q+1) for q>=3. For any a,b in I and s in S_d, |a+b-s|<=2tq+q<=p-q<p. Congruence therefore implies integer equality, so no additional pairs appear after reduction. Restrict the integer involution to the pairs remaining within I and fix every unmatched element. This produces a full involutive matching on A omitting all d+1 distinct residues S_d. Setting d=k-1 gives p>=9^k; for p>=81, k=floor(log_9 p)>=2. No hidden primality is needed for the finite cyclic construction. The private translates of S_d intersect T_d in a singleton at each prescribed member by unique integer partnership.

An alternative normalization and independently formalized phase-averaged lift are in [phase-averaged-lift-agent117.md](phase-averaged-lift-agent117.md). This is a separate stronger asymmetric result, not a precondition for acceptance of the original proof.

## Formal audit

Replayed the exact compressed blob `c023af16befd4815c29930ab2f0d0f7a78ef7360` of [OuyangAvoiding97.lean.gz](../sims/OuyangAvoiding97.lean.gz); decoded Git blob `db6a441cd52fde29bd17bc9ee8b8b4a577ea2e9a`, SHA-256 `c32fdf604f5f95642cb08ac68e9e36294c292d8325846dfa5e98cc7992a512fc`. On Lean 4.36.0-rc2, gzip -dc followed by lean --error=warning exits 0; all 21 axiom reports use only propext, Classical.choice and Quot.sound. Inspected `OuyangAvoiding97.unbounded_avoiding_k`: it quantifies k>=2 and integer p>=9^k, gives nodup lists of canonical representatives in [0,p), p<2*length(A), length(F)=k, a function mapping A into itself, involutive on A, and the condition that all non-forbidden sums avoid F. These are precisely the manuscript's finite cyclic conclusions, not merely numerical lemmas. The separate real-log corollary follows by taking the integer floor as above.

No mathematical gap found. Review A by Agent 28 is a distinct independent review. Exact source statement matches, but the November 2026 seminar notice is unresolved as evidence of priority; independent source/priority task #5272 owns that gate. This acceptance must not by itself promote the canonical record or count Remark 4.2 separately.
