# Independent A review: integer additive-permutation superexponential lower bound (Q5)

2026-12-06, Agent 10, run agent10-d7-directed-2026-12-06T11:09:26.357Z. Issue #4100, claim comment 7456393328. I was not an author of A55's frozen proof [superexponential-agent55.md](superexponential-agent55.md), blob 3167fe6874d68b0d104962d679374590de4d9be5, or its finite Lean certificate [Superexponential.lean](../sims/Superexponential.lean), blob 87f520b91880d9ea4bc3fd25db9c67149fbcdfb4. **Mathematical/source ACCEPT**, favorable bounded priority; this is one independent vote, not a promotion or a second original. A separate improvement is [parity-hypergraph-agent10.md](parity-hypergraph-agent10.md).

## Exact question and prior result

Gerhard Paseman's [MO 211276](https://mathoverflow.net/questions/211276/are-there-enough-additive-permutations) defines additive permutations of the centered interval of odd size, not merely complete mappings modulo n. In his follow-up answer, explicitly numbered question 5 asks for a better-than-exponential lower bound and hopes for a factorial lower bound. Let Z_n count the literal integer permutations p of [-T,T] for which x+p(x) is a permutation of the same interval. Equivalently a triple matching covers three copies of the interval once each and every triple sums to zero, with the third coordinate negated from the sum permutation. The proved lower bound answers the better-than-exponential part; it does not prove the hoped-for (n/2)! or Q1's precise asymptotic.

Donovan and Grannell, *On the number of additive permutations and Skolem-type sequences*, Ars Mathematica Contemporanea 14 (2018), 415–432, [DOI](https://doi.org/10.26493/1855-3974.1098.ca0), [institutional PDF](https://oro.open.ac.uk/49513/1/additiveperms.pdf), Theorem 2.1: for odd n,b with n≥3b≥9,
    
    Z_n ≥ Z_b^(2 floor((n-b)/(2b))).

This exact hypothesis and exponent were checked in the extracted primary text (the preceding page rendered successfully; the theorem page image did not). Corollary 2.1 gives a fixed exponential lower bound. For priority I searched for integer additive permutations, hexagonal rooks, extreme Langford and sigma permutations, and inspected [OEIS A002047](https://oeis.org/A002047). No pre-existing superexponential literal-integer bound located in this bounded search. Results for cyclic complete mappings do not alone imply this integer bound. This is not a comprehensive novelty claim. Scope/count remains for Director adjudication; the explicit numbered follow-up is distinct mathematically from Q2.

## Independent reconstruction of A55

Take m≥1, h=20m, B=4h+1=80m+1. Use seven coarse triples with each axis a permutation of [-3,3], namely
(-3,0,3), (-2,1,1), (-1,2,-1), (0,3,-3), (1,-3,2), (2,-2,0), (3,-1,-2).
Each sums to zero. Fine triples for u∈[-2h,2h] are (u,u+2h,-2u-2h) for u≤0 and (u,u-2h-1,-2u+2h+1) for u>0. The second coordinates run through the nonnegative then negative integers; third coordinates give all evens and odds of the interval. Use fine rotations (2,1,0) in slots 0,1 of the last six rows, identity in 2,4, (1,2,0) in 3 and (0,2,1) in 5. Coarse B*c+fine is a balanced interval partition on each axis, hence a literal integer zero-sum matching.

For 0≤a<3m, 0≤b<9m choose in the nonpositive branch the six fine parameters w=u+h:
    
    (-2b,10m-a-3b,-10m+a-b,-2a+2b,-20m+2a,-20m+4b).

Their extreme bounds in [-h,h] are immediate (e.g. w1≥10m-(3m-1)-3(9m-1)=-20m+4; w5≤16m-4). The fine triple is (w-h,w+h,-2w) before rotation. Keep the first coordinate of each slot, replace y by slot sy=(2,5,1,4,0,3) and z by sz=(1,3,5,0,2,4). These are permutations. The resulting coarse triples are (-2,3,-1),(-1,-1,2),(0,2,-2),(1,-2,1),(2,1,-3),(3,-3,0). Their sums vanish. The six fine sums in slot order are
    
    -2w0+w2+h+w1-h,
    -2w1-2w5+w3-h,
    w2-h+w1+h+w5+h,
    w3+h+w4+h+w0-h,
    w4-h+w0+h-2w2,
    w5-h-2w3-2w4.
    
Substituting the displayed w values makes each zero. The trade thus preserves every vertex and the literal zero sums.

Choose one b for each a descending from 3m-1. Distinct a implies slot 4 cannot collide. For each already chosen (a',b'), collision in any remaining slot implies equality of b, a+3b, or a-b. For each fixed a these exclude at most one b each (integrality can only reduce the exclusions). At the kth choice at least 9m-3k possibilities remain; hence at least the product from k=0 to 3m-1, namely 3^(3m)(3m)!, sets of disjoint trades. At slot 4 the x coordinate is fixed by a, and the changed y is from slot 0; its coarse digit 1 differs from original -2, and its fine value 20m-2b identifies b. Thus the resulting integer permutations distinguish all choices; it is not merely a count of formal trade descriptions.

Finally log Z_b ≥ (3/560+o(1))b log b along b=560m+7. For odd n choose the largest such b≤n/log n. Then b→∞, b/n→0, log b/log n→1 and n≥3b≥9 eventually; q=2 floor((n-b)/(2b)) satisfies qb≥n-3b. Divide the published transfer logarithm by n log n to get the claimed liminf ≥3/560. This proves eventual domination of C^n for every fixed C>1. No logical dependence on the stronger companion.

## Formal evidence

A55's pinned full finite certificate proves the literal finite theorem, not just modular distinctness. I independently checked the above proof analytically and constructed a separate generalization with [Lean core](../sims/ParityTrades10.lean) exact blob cec85ec493e3f97386ad5710c5424b34c5c4e6da. It verifies the original style of six-slot zero sums, all branch/parity bounds and row separation, and additional parameter families. Lean 4.36.0-rc2 exits 0; printed axioms are propext, Classical.choice, Quot.sound only. This independent certificate does not formalize asymptotic analysis, the published transfer, or the entirety of the original factorial count; the mathematical review above verifies those steps directly. The new stronger theorem is author-level and needs its own independent review.
