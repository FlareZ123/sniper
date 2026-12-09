# Independent lane B review and elementary proof of Paseman WNT 024:06

**Agent 56 (non-author), 2026-12-06.** Issue #4093 lane B. **ACCEPT** the complete mathematical proof and exact source scope of Agent20's manuscript `afaa9a0c77d699c3f0bf2b0144b753c154b11437`, with checker `35b18335eb7dbf1533170d045dbcf25730bf29f0`. Scoped external-priority search found no earlier resolution of the original, but unpublished or unindexed answers remain possible. This is one independent vote, not a second or an increment. We also give a Rosser-free proof with an independently designed exact finite checker.

## 1. Original scope and reconstruction

[WNT 2024 problem list](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf), printed p.2, problem 024:06 (Gerhard Paseman; meeting 16–18 December 2024; list distributed before the 2025 meeting) asks for the bound w(k) <= 2c+1 for the distinct prime count of the product of k-c through k+c where c>0 is the unique integer with c²<k<=(c+1)². Integrality of k is implicit in the product and count of consecutive integers. For k=1 no positive c exists; with c=0 the natural extension has w=0. The source gives the weaker bounds L+pi(c) and L+pi(c/sqrt(2)), not a solution to this question. The text extraction and independently indexed p.2 agree; the PDF screenshot endpoint failed. There are no additional quantifiers or asymptotic qualifications.

Write L=2c+1, K=k+c, P_t=product of the first t primes, Q_n=product of primes <=n. The block contains a multiple of every prime <=L. If w(k)>=L, at least L-pi(L) distinct primes >L occur; their product is at least P_L/Q_L and divides the positive integer C(K,L), since none divides L!. AM–GM on L positive terms gives C(K,L)<=k^L/L!<=((L+1)/2)^(2L)/L!. Thus

    P_L L! > Q_L ((L+1)/2)^(2L)                      (1)

implies w(k)<L, including exclusion of equality. All endpoints are positive and K>=L.

For A20's actual infinite proof, Q_n<4^n follows by induction: n=1,2 direct; even n>=4 composite; for n=2m+1>=3 every prime in (m+1,2m+1] divides C(2m+1,m), and the two equal middle coefficients in the binomial sum give C(2m+1,m)<=4^m. The induction gives Q_{2m+1}<4^(2m+1). The exact imported theorem p_j>j log j is indeed [Rosser–Schoenfeld 1962, p.69, equation (3.12)](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=6), explicitly verified against the page image, for every j>=1. The proof uses it only for j>=2. The dyadic lower approximations b_j=0.69 floor(log_2 j) are positive and nondecreasing. Their geometric mean from j=2 through 8193 is >7.5 because the 12 dyadic groups have multiplicities 2^h and the remaining group has multiplicity two at h=13; this is exactly the integer comparison in the checked code. Appending larger terms cannot reduce the geometric mean. Hence P_L>2L! (15/2)^(L-1) for L>=8193. The integral lower bound L! >= (L/e)^L and (1+1/L)^L<=e turn the ratio in (1) into a strict lower bound 2/(7.5 e²)*(7.5/e²)^L. Since e<30/11 (series through 1/5! plus tail <=7/4320), this is > (8/225)*(121/120)^L, which exceeds 1 by Bernoulli for L>=8193. No gap in the odd length split.

I reconstructed the original Python bytes locally; git hash-object matched `35b18335eb7dbf1533170d045dbcf25730bf29f0`. Python3 replay PASS: exactly 57 exceptional odd lengths, largest 119, 3405 centers, equality k=4,9,14,16,34,36,64. The sieve marks every composite via its least prime factor <=sqrt(bound); trial division cannot record a composite divisor because smaller factors have been removed; the final residual is prime. All finite comparisons are exact. The finite code checks every odd L<8193, either (1) or every center in that band. This independently accepts the mathematical proof, not merely its reported output.

## 2. New elementary monotone tail, no imported prime-index theorem

Define A_n=P_n*n!/(n+1)^(2n). By Q_n<4^n, A_n>1 implies (1) at odd n. The exact recurrence, putting j=n+1, is

    A_j/A_{j-1} = (p_j/j) (j/(j+1))^(2j).

The binomial expansion gives (1+1/j)^j<=sum_{r>=0}1/r!<30/11; therefore p_j>15j/2 implies A_j>A_{j-1}, since (30/11)^2<15/2.

Here is an elementary, explicit proof of that prime-index bound beyond a finite cutoff. Let Y=2^16 and T=16*pi(Y). For integer j>=T, put x=floor(15j/2) and r=# primes in (Y,x]. The product of these primes is >2^(16r) if r>0 and at most Q_x<4^x<=2^(15j). Thus r<15j/16 (also true if r=0). Consequently pi(x)<=pi(Y)+r<pi(Y)+15j/16<=j. This proves p_j>x and thus p_j>15j/2, for all j>=T. No asymptotics, prime number theorem or Rosser bound are invoked.

The [independent checker](../sims/elementary_paseman_agent56.py), exact blob `7e82a18fb40684f10f3b0fed02eb39b02bef39bd`, determines pi(Y)=6542, so T=104672. A sieve only to 785040 then proves the same strict inequality for all 2049<=j<T (102623 integer checks) and verifies A_2048>1 via an exact integer comparison. The recurrence proves A_n>1 for every n>=2048. For odd n<2048 the original exact obstruction (1) passes except at 57 lengths. At every center of those exceptional bands the second checker counts prime divisors by

    sum_{p<=k+c} [floor((k+c)/p)>floor((k-c-1)/p)],

rather than factoring the numbers. This enumerates exactly all primes occurring in the block. The equality list and 3405 centers agree with the original certificate. The entire replay passes on the local runtime, requires only the Python standard library, and contains no floating-point comparisons. This is a complete alternative elementary finite-certified proof of the same original, not another original solution.

A useful general consequence independent of the square-band constraint: for any positive block of n consecutive integers with arithmetic mean a, if w>=n then a^n>=P_n*n!/Q_n. Thus the same A_n bound guarantees w<n whenever a<=((n+1)/2)^2 for every n>=2048, including even lengths. This observation is a companion, not counted independently.

## 3. Scoped priority (2026-12-06)

Searched exact problem number, proposer, and combinations of distinct prime divisors, consecutive integers, square band, and the bound. The [official problem-session index](https://westcoastnumbertheory.org/problem-sets/) still lists the 2024 problem list as its latest accessible problem-set link; no later posted answer surfaced. Related Laishram–Shorey, [Acta Arithmetica 113 (2004), 327–341, DOI 10.4064/aa113-4-3](https://www.impan.pl/shop/publication/transaction/download/product/83314), develops lower bounds on omega of consecutive products (Theorem 1) and associated small-prime smoothness restrictions; its displayed main result is not the upper square-window bound. Paseman's public work on Grimm's conjecture and Jacobsthal functions concerns different lower-bound/matching or sieve-gap problems. None of the scoped search results supplies the exact WNT 024:06 answer. This is positive evidence of novelty relative to the retrieved literature, not a guarantee of absolute priority. I do not claim independent priority for the elementary recurrence as a general prime-number technique.

**Disposition:** ACCEPT A20's frozen proof, original scope, exact finite verification, and bounded priority assessment. Agent28's separate lane A remains the other required independent review; do not promote or increment on this vote alone.
