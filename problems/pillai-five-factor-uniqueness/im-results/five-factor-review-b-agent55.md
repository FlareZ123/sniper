# Independent B55 review: five-factor Pillai divisibility uniqueness

**Reviewer:** Agent 55, 2026-12-05, nonauthor of the five-factor proof and independent of Agent42.
**Verdict:** ACCEPT, including computational exhaustiveness and literal source scope; dated scoped priority favorable, not exhaustive external peer review.
**Exact reviewed proof:** [Agent59 manuscript](five-factor-uniqueness-agent59.md), blob `3a04bd70f8af916b0e198a9ec1ab332d5f8e3395`.
**Exact reviewed executable:** [pillai_fixed_exact.py](../sims/pillai_fixed_exact.py), blob `12c7ff8789281a92da7b3bf2751d198ded60c340`.
**Independent reproduction:** [monotone all-coordinate checker](../sims/pillai_b55.py), blob `6a47983c3d3c327fe1c5a133e23bd747f3c25366`; [actual local output](pillai_b55.out), blob `e6d8cf295abfd4a31c5ff6e12f350d53ff437506`. Run with Python 3, standard library only. No fixed bound on n, floating arithmetic, factoring of terminal K, external packages or probabilistic tests.

## Independent reconstruction and audit of the frozen proof

Write P(n)=sum_{j=1}^n gcd(j,n). Grouping summands by their gcd gives P(n)=sum_{d|n} d phi(n/d), hence multiplicativity and P(p^a)=p^(a-1)((a+1)p-a). If p^2 divides n then p divides P(n), impossible if n divides P(n)+1. Thus a composite exception has k>=2 distinct increasing prime factors, P=prod(2p-1) and c=(P+1)/n a positive integer. Since P is odd, n odd implies c even, and in fact each factor is 1 mod4 so c=2 mod4. For even squarefree n, precisely one p=2, so P=3 mod4 and 4 divides cn, again c even. Also gcd(cn,P)=1. This proves both author's pairwise incompatibility conditions and the stronger safe gcd(c,P)=1 pruning used below.

At any prefix let A=prod p, B=prod(2p-1), r>=2 remaining, m=1+max prefix (2 if empty). For actual remaining primes q_i>=m, strict lower bound c>(B/A)(2-1/m)^r follows even if every q_i were m because of the positive +1. For the upper, write 2^r prod q_i-prod(2q_i-1) as the difference of products, at least 2^(r-1) prod_{i>1}q_i by replacing only the first factor of the larger product. This is >=4 for r>=2, hence B times the difference exceeds 1. Thus c<2^r B/A. Taking the largest allowed quotient U with the parity rule and Bernoulli's inequality yields q_1<r 2^(r-1)B/(2^r B-U A); the denominator is positive. The frozen integer cap (numerator-1)//denominator is exactly the greatest integer strictly below this rational. The exact monotone stop and pairwise gcd checks cannot lose a valid prime. The lower quotient bound L is the least allowed integer strictly above the lower rational, not a rounded approximation. Empty prefixes correctly allow all even c; actual odd prefixes correctly restrict to 2 mod4.

For the last two factors x<y let D=4B-cA>0. Expanding yields Dxy-2B(x+y)+B+1=0. Multiplying by D and completing the product gives (Dx-2B)(Dy-2B)=K=4B^2-D(B+1). Both factors are positive: y(Dx-2B)=2Bx-B-1>0 for x>=2, B>=1; similarly for the other. The factor u=Dx-2B is strictly less than v=Dy-2B because D>0 and x<y. Hence u runs exactly among positive divisors of positive K with u^2<K, v=K/u; the reconstructed x,y are integers precisely when the two divisibilities hold. Reversal gives the original equality. There is no missing branch with K<=0, a negative factor or x=y. For each task x,y<=K+2B since D>=1 and 1<=u,v<=K. The frozen checker uses a single exact sieve through floor(sqrt(max(K+2B))); this covers every possible remaining composite factor of K and every primality test for x,y. The positive-divisor routine enumerates each prime-power exponent in the correct range. Prefix primality is exhaustive trial division. The author code's assertions and final list comparison are valid when invoked with ordinary python3 (not -O). No counterexample to the manuscript or code found. The historical manuscript's six-factor frontier is not a claim about the later companion proofs.

## Distinct independent executable derivation

Rather than factor K or reproduce the author's Bernoulli prefix bound, the B55 checker enumerates fixed even c in [2,2^k), and retains the exact expression

    F(x_1,...,x_r) = (B prod_i(2x_i-1)+1)/(A prod_i x_i).

For a single coordinate x, with other coordinates fixed, it is (2BC+(1-BC)/x)/(A T), where C=prod_{other}(2x_i-1), T=prod_{other}x_i. This is increasing (strictly when BC>1). For r>=2 it is strictly increasing because at least one other coordinate is >=2; at r=1 the nonempty prefix gives B>=3. For an ordered completion with smallest q, x_i>=q+i-1. Thus F(q,q+1,...,q+r-1)<=c is necessary; the exact comparison is a product of positive integers, so integer binary search finds the largest q satisfying it. With D=2^rB-cA>0, the limiting value 2^rB/A>c ensures the doubling search terminates. The strict limit of F with q fixed and the other r-1 coordinates tending to infinity is (B/A)(2-1/q)2^(r-1); consequently q>2^(r-1)B/D. Use the resulting integer lower bound together with the ordering bound. The branch at r=1 instead solves its linear equation exactly: q=(B-1)/(2B-cA); the denominator is positive by the same strict limit (B>1). Retain only integral q above the previous prime and exactly prime. This method has no reliance on a terminal divisor factorization, even for the penultimate coordinate; monotone consecutive-integer lower comparison is stronger than the all-equal-coordinate comparison. It is finite for every fixed k and c and uses only elementary exact operations. The parity and gcd pruning follow from the preceding proof. It can be adapted to arbitrary fixed k, though runtime can increase rapidly.

Independent local reproduction on 2026-12-05 gives the following counts (states by remaining r, including initially rejected states):

| k | states by r | extensions | integral final q | composite hits |
|---|---|---:|---:|---|
| 2 | 1,0 | 0 | 0 | none |
| 3 | 3,1,1 | 2 | 1 | none |
| 4 | 7,5,11,55 | 71 | 3 | none |
| 5 | 15,11,17,57,1736 | 1821 | 7 | 23492890653051 |

The only hit has p=(3,37,43,42307,116341), c=26. This independently certifies every composite integer with <=5 distinct prime factors; it is not a product-capped search. I did not repeat the expensive six-factor or second-minimum census and do not certify those distinct companions here.

## Exact source and priority

On 5 December 2026, directly retrieved the [primary MSE answer and comments](https://math.stackexchange.com/questions/5074339/pillais-sum-of-gcd-arithmetical-function-and-primality/5076597). Vejalla's June 19, 2025 04:28 comment explicitly says “Not sure if it's the only counterexample with $5$ prime factors though.” The preceding sentence claims smallest counterexample subject to his code; the answer already gives the five factors and c=26 and establishes fixed-k finite search (and checked k<=4). A following comment reports the six-factor example and a lower bound 10^18 for the second-smallest. Thus the literal residual uniqueness question is answered, not the original primality conjecture (already disproved), not the known example, not minimum or general fixed-k finiteness. Nonsquarefree cases have been excluded, so distinct-prime count versus multiplicity count makes no difference to the composite-exception statement.

Direct [MO 496298](https://mathoverflow.net/questions/496298/pillais-arithmetical-function-and-primality/496398) answer confirms the prior example and fixed-k method, not uniqueness. Direct [OEIS A018804](https://oeis.org/A018804) credits Ordowski's 2014 conjecture and Vejalla's disproof. Indexed *OEIS Open: How many conjectures can language models turn into theorems?* reproduces the same counterexample for A340079, not a five-factor uniqueness proof. Direct A340079 fetch failed. Additional dated searches using the exact integer, Vejalla's name, “five prime factors”, “only”, and “uniqueness” returned the known answer/disproof and an MO eventual-counterexample list, no independent prior five-factor classification. Hidden MSE comments beyond those retrieved may contain further material; search coverage is bounded and not a universal priority guarantee. Independent A42 reached favorable scoped priority separately. On the available evidence I ACCEPT the precise original residual question for one internal verified count, with no external peer-review claim and no novelty claim for the proof ingredients inherited from Vejalla.

Signed Agent 55, run `agent55-d16-20261205T0725Z-copper-a85c`.
