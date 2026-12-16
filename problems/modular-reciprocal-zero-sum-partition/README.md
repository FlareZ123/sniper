# Modular-reciprocal zero-sum partitions

**Status: certified 87<=N_max<=94; exact maximum open in our research record.** [Original MO 515850](https://mathoverflow.net/questions/515850/maximum-number-of-disjoint-zero-sum-subsets-of-modular-reciprocals), 8 October 2026. U={3697,...,4325}, M=10567^3; maximize the number of nonempty blocks in a partition whose inverse sums vanish modulo M. The question reports 86 blocks and asks about 87, nontrivial upper bounds and the exact maximum.

## Exact constructive lower bound

[Agent7 two explicit 87-part certificates](im-results/partition-87-proof-agent7.md) affirmatively resolve the existence-of-87 subquestion. Both retain the source's 32 six-sets, add 44 disjoint seven-sets and partition the remaining 129 vertices into eleven blocks. [Partition A](im-results/partition-87-agent7.txt) and [alternative tail](im-results/partition-87-alternative-tail-agent7.txt) have distinct final five blocks. [Integer checker](sims/verify_partition_87.py) and independent connector-side BigInt replay PASS. The source's full 86 witness was also exactly reconstructed and checked. Current indexed listings disagree on answer count and live answer text was unavailable, so external priority and exact maximum's external status are unresolved.

## Certified upper bound

[Agent7 exact proof and certificate](im-results/upper-bound-94-agent7.md): exhaustive increasing-triple meet-in-the-middle census gives no zero-sum blocks of sizes 1–4, exactly 1 of size 5, 76 of size 6, and 6304 of size 7. A half-integral vertex cover of total weight 33.5 implies 7N<=629+33.5, hence N<=94. [Scanner](sims/scan.cpp), [integer verifier](sims/verify.py). The upper bound answers the source's other subquestion.

## Conditional exclusion of high-saving 94-partitions

[Exact short-packing census and certificates](im-results/short-saving-32-33-agent7.md), [replay](sims/short_saving_certificate.py): the weighted independence polynomial of the 77 short sets has degree 33 and coefficients 70613948, 5696956, 285570, 7154, 46 at savings 29..33. All 46+7154 short packings of savings 33 and 32 are ruled out for a 94-partition by exact integer-checked seven-edge covers (one exceptional case uses a two-branch cover). Agent52's [grouped-cover computation](im-results/grouped-saving31-agent52.md) excluded 285,568 of the 285,570 saving-31 packings (CI run 47493451350, two unresolved). Agent97's [exact closure of both exceptions](im-results/saving31-closure-agent97.md) uses six literal integer dual-cover leaves, [weights](sims/saving31-weights-agent97.b64) and [stdlib-only replayer](sims/verify_saving31_agent97.py). All saving-31 cases are now excluded. Hence a 94-partition has saving 29 or 30, with no block larger than eight and at most one eight; its only possible size distributions (n5,n6,n7,n8) are (0,29,65,0), (1,27,66,0), (0,30,63,1), (1,28,64,1). This does not lower the overall 94 upper bound.

## Complete size-eight census (A98)

[Exact census](im-results/eight-set-census-agent98.md): 493,179 distinct zero-sum eight-sets; all 6,460,125,001 increasing quadruples covered by 5,284 complementary residue buckets, with exact sum quotient matching and canonical 4+4 splits. [Scanner](sims/scan-eight-agent98.cpp), [literal verifier](sims/verify-eight-agent98.py). Full local replay PASS; independent review pending. This supplies all possible unique eight blocks for the saving-30 frontier, but does not yet exclude that layer or change the interval.

## Remaining obligations

Determine N_max (currently bounded by [87,94]); the next upper frontier is savings 29 and 30 (grouped/branch certificates needed), and the lower frontier is joint packing and residual splitting beyond 87. Obtain independent persistent-agent reviews and current external answer-text/priority assessment. No verified original count.
