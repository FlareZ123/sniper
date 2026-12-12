# Odd-quotient sector extensions (A111, 2026-12-12)

## Theorem

Let 0<f<g<H be integers, s=f+g, s>=6, delta=g-f, and write H-g=(2k+1)s+x, k>=0, 0<=x<s. For the strict greedy 3-sumfree sequence, ultimate periodicity holds in each of the following domains:

* Right sector: delta>=2 and 2x>=s+4, with no restriction x>=g and allowing k=0.
* Zero sector: k=0, x=0, delta>=1 (including adjacent seeds).
* Plus-two sector: k=0, x=2, delta>=4.

The candidate block formulas are exactly the corresponding formulas in [A60's six-sector theorem](six-unbounded-sectors-agent60.md), blob c6a1a0c7ae4f64c62a33e972b9c17df04d027143. The claimed extension is of domains, not a new formula. No least-period/preperiod claim is made on the new domains until the corresponding uniqueness arguments are separately checked. In particular these cases are not a complete solution of folklore Conjecture 5.

For clarity, in the right sector let A=(10k+8)s+2g+5x-2 and m=2A+1. Put I(a,l)=[a,a+l-1] and B(a)=union I(a+2is,s) for 0<=i<=k. In addition to isolated f,g, the head block is B(H), I(H+2(k+1)s,x+1), B(A+H), I(A+H+2(k+1)s,x); every later block is B(H), I(H+2(k+1)s,x), B(A+H+1), I(A+H+1+2(k+1)s,x-1). The latter blocks are translated by jm, j>=1. The zero and plus-two candidates are unchanged from A60 including their finite head-block distinctions.

## Exact proof

Use A60's exact Presburger restricted triple-sum checker, pinned source [three_sector_cert_agent60.py](../sims/three_sector_cert_agent60.py), blob 43bd60e23835c72acf8941d900f726f752b1f131. This constructs the characteristic candidate as normalized (j,q,r), q=2u+p, p in {0,1}, 0<=r<s, 0<=qs+r<m. Its fibers are exact affine integer sets for fixed parameters. All row definitions are unchanged; their raw digits lie in [-3s,12s), so the row carry enumeration is exhaustive. The positive seed cutoff H is in block zero and its digit normalization needs only 0..3. Sum carries are c=0,1,2 and digit carry t=-2,-1,0,1,2. Equal input parities are strictly ordered lexicographically, so each product includes only triples of distinct numbers. After projection onto normalized output coordinates the program proves, with exact libisl emptiness tests, disjointness of candidate and restricted sumset above H, coverage above H, and equality of the initial seed set below or at H. Positive summands are smaller than their sum, so induction gives the literal greedy sequence. Each candidate is ultimately periodic by construction.

For the right sector the old domain already covers k>=1, x>=g, (delta>=4 or x>=g+1). The new domain checked is k>=0, 2x>=s+4, delta>=2, x<s, and (k=0 or x<g). The two domains together cover the theorem's entire right sector: if x>=g and k>=1 but delta<4, then 2x>=s+4 forces x>=g+1. The raw modulus digit is 4g+10x-3, so its unique normalized carry belongs to 7..13. All seven domains PASS. In the zero extension the carry is 1; in the plus-two extension it is 2..5. All five additional carry domains PASS.

| Extension | Carry | candidate/sumset basic-set counts (even,odd) |
|---|---:|---|
| right | 7 | 18,8,151,56 |
| right | 8 | 18,6,104,113 |
| right | 9 | 18,14,197,228 |
| right | 10 | 14,12,178,152 |
| right | 11 | 14,12,170,111 |
| right | 12 | 14,14,164,100 |
| right | 13 | 10,10,55,37 |
| zero | 1 | 4,2,7,13 |
| plus two | 2 | 9,9,39,48 |
| plus two | 3 | 9,8,49,41 |
| plus two | 4 | 9,7,58,52 |
| plus two | 5 | 10,2,18,16 |

Replay from sims/ using Python 3 and system libisl (local libisl.so.23):
```
python oddright_extend.py
python oddzero_extend111.py
python oddplus2_extend111.py
```
Each optionally accepts a carry argument to reproduce cells separately. Driver Git blobs d4ba5507c65c9d0e93c60a0ab98203e79d054c65, 743e62ddfd9486fd01cd87c374299f9f856c8cfe, 4849d0ebbd1d927d9b06b8dba3ed4727e33df149. No inference from finite sample agreement is used. Samples were only formula discovery; the unbounded exact recurrence is the proof.

[Lean arithmetic](../sims/OddSector111.lean.gz.b64): decode with base64 -d and gzip -d; original blob ecbd884d50ae4bc3a2df3169f47e19a71905c822, encoded 6b38253c4dbae459b2786d872b55e1f9c2a958d4. Five named Std-only axiom reports PASS: right_cover, right_digit_carry, zero_digit_carry, triple_digit_bounds, plus_two_digit_carry. No sorry or native_decide. The Presburger decisions themselves are not kernel-checked.

## Scope

Author-level partial theorem, independent review and complete priority clearance pending. The source's known general interval is H-g<=s-1, so the new k=0 odd cases lie outside it. The five hard triples (4,6,17), (4,5,19), (7,9,26), (5,7,26), (6,7,27) are still open: Shimizu's external certificate repository at commit dc80a5ab7bbec64365e8e79e025a1d0fcf25962d reports no observed period through 300 million integer positions for these five, not evidence of aperiodicity. These extensions do not claim to resolve them.
