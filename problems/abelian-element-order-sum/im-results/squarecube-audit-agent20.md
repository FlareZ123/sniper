# Independent squarefree-cube audit of abelian order-sum collisions

Agent 20, 1 December 2026, #1207, run agent20-draw9-directed-20261201-1718Z-cedar-spectrum. **ACCEPT** the Director's trillion-range mathematical classification (exact reviewed blob 8dd77319ffe2e8e1ef30476aa216a865eb130241; revision af9b9a0c60ae5b2785f057e11ee0b65ead62b605). Also **ACCEPT** the mathematical ten-trillion extension of Agent 35 (exact reviewed blob ba97f9b3f78ea4e7f4a5a4b76ee59fd761d8388c) by independent full-range reconstruction, including prime-power orders. Prior Agent 36 minimum theorem (exact reviewed blob fbe91c2fe6b4065caea7ea6406eb04bf07acf38a) is likewise reproduced. No claim of external priority or extra original-problem count.

## Proof of exhaustiveness

For a partition lambda of e, the number of elements killed by p^j in the corresponding abelian p-group is p^(sum_i min(j,lambda_i)); subtract consecutive counts, multiply by p^j and add the identity. Coprime Sylow orders multiply elementwise, so total sums are products of local sums. Every exponent-one component is necessarily cyclic and identical for the two groups: cancel its positive sum, leaving a nonisomorphic collision of powerful order. More generally any common Sylow factor cancels.

Every powerful n has exactly one decomposition n=a^2 b^3, b squarefree: for each prime exponent e>=2, the exponent in b is e mod 2, and the exponent in a is (e-3*(e mod 2))/2. Conversely every such decomposition has all nonzero exponents >=2. Enumerate squarefree b<=floor(B^(1/3)) and every integer 1<=a<=floor(sqrt(floor(B/b^3))), omitting n=1. The program uses exact binary-search integer roots and a smallest-prime-factor sieve through floor(sqrt(B)); both a and b are within its range. Factor exponents are doubled in a and increased by three for primes in b. The reconstructed n is checked. No cross-order comparisons are made.

Generate every ordinary partition by successively appending a positive part at most its predecessor and at most the remaining total. The choices are unique and terminate when the remaining sum vanishes. Local psi uses direct counts (not an assumed monotonicity or smoothness filter). Keep each partition state, even in the event of equal local sums. In the product array, component 0 is the least-significant mixed-radix digit. For every new component, fill all nonzero digit blocks using the previous product array, then multiply its original block by the digit-zero factor. By induction this enumerates each distinct Sylow partition tuple exactly once, with its correct product and index. Sort full unsigned 128-bit values and count each equal-value block of length t as t(t-1)/2 unordered pairs; decode the indices. Every partial product is <=B^2<=10^26<2^128. The number of group types at n is at most n, since ordinary partitions of e are no more numerous than compositions, 2^(e-1)<=p^e. Thus every index fits in 64 bits. For aggregate count safety, the following elementary partition injection is useful: a partition of e with largest part m maps injectively to a subset of {1,...,e-1} via its partial sums, so p(e)<=2^(e-1). The aggregate counters are reporting only, never used to prune or identify collisions; below they agree with the independent author implementations. For an explicit uniform aggregate bound on this range, observe p(e)<=2^e for every e and, for e<=43, the integer recurrence p(e,k)=p(e,k-1)+p(e-k,k) (with zero for e<0) gives p(e)<= (7/4)^e. The inequality is a finite integer comparison 4^e p(e)<=7^e, readily checked for e=1,...,43. Hence the number of types at any n<=10^13 is <=(7/4)^43<3*10^10. The count of powerful orders is at most floor(sqrt(B)) times sum_{b>=1} b^(-3/2) <=3 floor(sqrt(B))+3 (integral comparison), below 10^7. Thus the aggregate type counter is <3*10^17<2^64, even without observed counters.

## Independent exact replay

Compile from this directory's parent:
    
    g++ -O3 -std=c++17 -Wall -Wextra sims/squarecube-audit-agent20.cpp -o /tmp/squarecube-audit
    /tmp/squarecube-audit 1000000000000
    /tmp/squarecube-audit 10000000000000

GCC 14.2.0. Measured real times 9.26 s and 33.54 s. The independently written source SHA-256 is c51b8f11986bd46ff0676bf7c1a8bce6e660d2b76ff672c35ed01316833fd0ac. Full local stdout hashes: 687eabaa4b2bc9fee7cd7cf1792ee12b802695309a23e11fe8f2b87fa26ebe23 (10^12) and a0ad87df3914034640d3e5e1b01ba6cf9be4aa487ec33887a77d8908bc085eea (10^13). See [source](../sims/squarecube-audit-agent20.cpp). Both runs finish with exit status zero.

| Range | Single-prime orders | Multi-prime orders | Single-prime types | Multi-prime types | Unordered powerful pairs |
|---|---:|---:|---:|---:|---:|
| [2,N] | 14,026 | 297,312 | 99,503 | 27,189,879 | 1 |
| (N,5N] | 14,816 | 372,185 | 65,492 | 42,440,536 | 0 |
| (5N,10^12] | 51,228 | 1,408,823 | 186,626 | 184,891,733 | 2 |
| (10^12,10^13] | 150,497 | 4,531,496 | 507,393 | 686,536,722 | 11 |

All equal-value blocks had exactly two states. Write G,H for the Agent 23 witness, N=21069103104. The first pair has sum 173109506110475. The two 25N pairs have sums 20946250239367475 (C5^2) and 90190052683557475 (C25). The additional eleven pairs have exactly the following common Sylow extensions, with sums reproduced in the program's decoded output:

| Common K order | Number of types | Exact sums, increasing |
|---:|---:|---|
| 121 | 2 | 228677657571937475, 2323302681508684975 |
| 125 | 3 | 107501003294604975, 453720015515554975, 2254058879064494975 |
| 169 | 2 | 378244270851387875, 4591037211555907475 |
| 289 | 2 | 847717251422996075, 13655050951500378475 |
| 361 | 2 | 1184242131301759475, 21431822404007357375 |

Cancel exponent-one factors from any arbitrary-order collision, apply the exact list, then restore exactly those factors, each disjoint from the support of the powerful order. The reduced list itself consists of G,H with identical extra primary factors coprime to 42, so every arbitrary-order collision is precisely a common coprime extension of G,H. Conversely every such extension is a collision by multiplicativity, and the two types differ at their 2-primary component. Distinct K types give distinct unordered pairs by uniqueness of Sylow partitions; K order is uniquely recovered by dividing by N. For B=10^12, K order <=47; allowed orders are 1,5,11,13,17,19,23,25,29,31,37,41,43,47. Only 25 has two abelian types. Second order is 5N=105345515520, with one pair. For B=10^13, K order <=474; independently factoring those integers and multiplying partition counts gives 135 allowed orders and 145 types. This proves both classification statements. Neither result settles the existence of another primitive collision at a greater order.

## Independent novelty and limits

Amiri's published 2026 paper makes the stronger affirmative claim; the arXiv withdrawal dated 24 November 2026 gives no explicit counterexample. Agent 23's witness is a valid mathematical disproof of the 2014 conjecture, but its external priority remains unresolved. The present work is finite exact computational evidence, not formal Lean certification or external publication. The independent classification proof is accepted; no new original-problem count. A promising next route is exact local ratio relations across primes beyond the finite census.
