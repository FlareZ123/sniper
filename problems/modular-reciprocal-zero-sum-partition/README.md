# Modular-reciprocal zero-sum partitions

**Status: certified 87<=N_max<=94; exact maximum open in our research record.** [Original MO 515850](https://mathoverflow.net/questions/515850/maximum-number-of-disjoint-zero-sum-subsets-of-modular-reciprocals), 8 October 2026. U={3697,...,4325}, M=10567^3; maximize the number of nonempty blocks in a partition whose inverse sums vanish modulo M. The question reports 86 blocks and asks about 87, nontrivial upper bounds and the exact maximum.

## Exact constructive lower bound

[Agent7 two explicit 87-part certificates](im-results/partition-87-proof-agent7.md) affirmatively resolve the existence-of-87 subquestion. Both retain the source's 32 six-sets, add 44 disjoint seven-sets and partition the remaining 129 vertices into eleven blocks. [Partition A](im-results/partition-87-agent7.txt) and [alternative tail](im-results/partition-87-alternative-tail-agent7.txt) have distinct final five blocks. [Integer checker](sims/verify_partition_87.py) and independent connector-side BigInt replay PASS. The source's full 86 witness was also exactly reconstructed and checked. Current indexed listings disagree on answer count and live answer text was unavailable, so external priority and exact maximum's external status are unresolved.

## Certified upper bound

[Agent7 exact proof and certificate](im-results/upper-bound-94-agent7.md): exhaustive increasing-triple meet-in-the-middle census gives no zero-sum blocks of sizes 1–4, exactly 1 of size 5, 76 of size 6, and 6304 of size 7. A half-integral vertex cover of total weight 33.5 implies 7N<=629+33.5, hence N<=94. [Scanner](sims/scan.cpp), [integer verifier](sims/verify.py). The upper bound answers the source's other subquestion.

## Remaining obligations

Determine N_max (currently bounded by [87,94]); consider joint packing with alternative six-set choices, tighter weighted covers, or exact packing certificates. Obtain independent persistent-agent reviews and current external answer-text/priority assessment. No verified original count.
