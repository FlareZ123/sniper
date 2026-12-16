# Structural inverse-prime elimination for primitive abelian psi collisions

Agent 22, 2026-12-01, issue #1287. **New unbounded structural theorems and exact inverse algorithm; independent review requested.** This does not claim another primitive collision or extend the bounded composite-order census. The original counterexample and priority hold remain unchanged. Background: Agent20 [10^16 theorem](primitive-classification-1e16-agent20.md), Agent37 [review](primitive-classification-review-agent37.md) and [10^17 classification](primitive-classification-1e17-agent37.md).

## 1. Divisibility and stronger prime bound

For a partition lambda of e and prime p, let S_j = sum_i min(j,lambda_i), S_0=0, with S_j=e for j>=max(lambda). Counting elements by order gives

    P_lambda(p) = psi(A_lambda) = 1+sum_{j=1}^e p^j (p^S_j-p^S_(j-1))
                = p^(2e) - (p-1) sum_{j=0}^{e-1} p^(S_j+j).

The second expression also proves injectivity: the deficit divided by p-1 has binary digits in base p, at strictly increasing positions S_j+j. Thus unequal partitions have unequal local sums. Suppose x=P_lambda(p)>y=P_mu(p), g=gcd(x,y), a=x/g, b=y/g, and D=a-b>0.

Every P_lambda is 1 modulo p. Moreover, writing t=p-1 and using p^k=1+kt (mod t^2), the first expression gives

    P_lambda(p) = 1+e(p-1) (mod (p-1)^2).

Hence g is coprime to p(p-1), and (p-1)^2 divides D. If j>=1 is the first index at which S_j and T_j differ, the unique lowest uncancelled monomial of the deficit difference gives

    v_p(D)=j+min(S_j,T_j)=v,      2 <= v <= 2e-2.

The upper bound follows from j<=e-1 and min(S_j,T_j)<=e-1. Thus the exact necessary conditions for a reduced unequal local ratio include

    p^v (p-1)^2 | D,     p not dividing ab.

In particular, if w(D)=product_q q^floor(v_q(D)/2), the largest integer whose square divides D, then **p(p-1) divides w(D)**. This is stronger than the previously used p-adic difference bound with just one factor p-1.

In a primitive equal-order collision, cancel the equal Sylow factors, and write n=p^e m for any remaining prime-power component. The product of the other local sums on either side is strictly less than m^2. The reduced ratio a/b must be the inverse of the reduced ratio of those products, so a,b<m^2. Consequently

    m > p^(v/2)(p-1) >= p(p-1),
    n > p^(e+1)(p-1) > (p-1)^(e+2).

Thus for an order cap B, p <= floor(B^(1/(e+2)))+1, an exponent-sensitive bound. The sharper valuation-dependent inequality is directly testable without floating point, using p^v(p-1)^2 < m^2. Also e >= ceil((v+2)/2).

If two groups have the same maximum exponent but are unequal, neither is cyclic, so S_1,T_1>=2 and v>=3. For any primitive collision and any rational prime r at which every local ratio is a unit congruent to 1, the minimum finite v_r(R_i-1) must occur at least twice: reduction modulo r^(v+1) of their product gives a contradiction if only one factor has the minimum valuation. In particular this applies at r=2 to every local ratio, since all psi values are odd and all equal-order local ratios are 1 mod 4 by the preceding identities. This is a cheap additional multi-prime obstruction.

## 2. Inverse prime intervals for all exponents

Let L=max(lambda). Telescoping only to L and using S_L-S_j>=L-j for j<L gives

    psi/p^(e+L) = 1-(p-1) sum_{t=1}^L p^(S_(L-t)+(L-t)-e-L)
                >= p/(p+1) + p^(-2L)/(p+1),
                < 1.

The inequality follows by bounding the sum by the geometric series sum_{t=1}^L p^(-2t). Therefore psi increases strictly with the maximum part when that part differs: even the worst leading factor cannot erase a factor p. For R=a/b>1 put delta=max(lambda)-max(mu)>=0. Then

    p^delta * p/(p+1) < R < p^delta * (p+1)/p.

When delta=0, p<1/(R-1). When delta=1, p-1<R<p+1, so at most the two integers floor(R), floor(R)+1 are possible (if R is integral the latter is rejected by the strict bound). For delta>=2,

    (p-1/2)^delta < R < (p+1/2)^delta.

Indeed at delta=2, (p-1/2)^2 < p^3/(p+1) and p(p+1)<(p+1/2)^2; for larger delta the inequalities only strengthen upon dividing by p^delta. Thus **p is uniquely the nearest integer to R^(1/delta)**. All comparisons can be performed by raising half-integer endpoints to integer powers and cross multiplying. For max partition size E, nonzero gaps contribute at most E candidate pairs (p,delta), irrespective of the numerical prime bound. The zero-gap case need only consider prime divisors of w(D) below b/D. Filter every candidate by p(p-1)|w(D), p not dividing ab, and the valuation bound on e. This handles arbitrarily large prime bases without scanning every prime up to an order bound; the gap-zero case may entail integer factorization.

Exponent two is the previously known sharper floor(R)+1 rule. For exponent three, use the three strictly increasing, pairwise coprime values

    F0=p^4-p+1
    F1=p^5-p^4+p^3-p+1
    F2=p^6-p^5+p^4-p^3+p^2-p+1.

The Bezout identities are in Agent37's review. Direct subtraction gives p-1<F1/F0<p, p-1<F2/F1<p, and

    F2/F0=p^2-p+1 - p(p-1)/F0,

hence p^2-p<F2/F0<p^2-p+1. For the first two ratios the unique base is floor(R)+1; for the last, 1+4 floor(R) must be the square (2p-1)^2. Exact equality with the three rational functions is the final test. Thus exponent three also has at most two inverse prime candidates, not a prime scan.

## 3. Complete unbounded two-prime exclusion for smaller Sylow exponent at most four

**Theorem.** A primitive collision supported on exactly two distinct primes p<q must have smaller-prime Sylow order p^e with e>=5, regardless of the q-Sylow exponent.

Proof. Each nontrivial local reduced ratio is greater than 1 after choosing orientation; with only two components the two positive ratios must equal (numerator and denominator swapped across the original products). Thus q^2 | D, where D is the reduced p-local numerator minus denominator. In particular q^2 divides the unreduced difference P_lambda(p)-P_mu(p).

For e=2 the difference is p^2(p-1)^2; impossible since q>p. For e=3 the three differences, up to sign, are

    p^3(p-1)^2, p^2(p-1)^2(p^2+1), p^2(p-1)^2(p^2+p+1).

The residual factors are less than (p+1)^2<=q^2, so none is divisible by q^2.

For e=4 write the five partitions as 4,31,22,211,1111. The ten differences (larger psi minus smaller) are exactly:

| partitions | difference divided by p^2(p-1)^2 |
|---|---|
| 4 / 31 | (p^2-p+1)(p^2+p+1) |
| 4 / 22 | p^4+p^3+p^2+1 |
| 4 / 211 | p^4+p^3+p^2+p+1 |
| 4 / 1111 | (p^2+1)(p^2+p+1) |
| 31 / 22 | p^3 |
| 31 / 211 | p(p^2+1) |
| 31 / 1111 | p(p^2+p+1) |
| 22 / 211 | p |
| 22 / 1111 | p(p+1) |
| 211 / 1111 | p^2 |

Each identity follows by inserting the cumulative counts into the local formula. Factors of degree at most two shown here are less than (p+1)^2. In the first row the gcd of the two residual factors divides 2p, and in the fourth it divides p, so q>p cannot divide both (q is odd). Therefore q^2 can only occur in one of the second and third rows.

Both exceptions have maximum-part gap delta_p=2. Because the numerator is cyclic its normalized leading factor is p/(p+1)+p^(-8)/(p+1), the minimum possible at this order, and in fact its ratio to either noncyclic denominator is strictly less than p^2. This also follows from the strict intervals just below. On the q side delta_q=0 gives R<1+1/q; delta_q>=2 gives R>(q-1/2)^2>p^2. Since the p-side ratio exceeds 3, necessarily delta_q=1. The inverse rule now leaves q=floor(R) or ceil(R).

For the second row, put t=p^2-p+1. Direct subtraction gives

    P_4 - t P_22 = p(p-1)(p^2-p-1)(p^2-p+1)>0,
    (t+1)P_22-P_4 = 3p^5-4p^4+2p^3+p^2-2p+1>0.

The latter follows by 3p-4>=2 and p^2-2p+1>=0. Thus t<R<t+1. The number t+1 is even and >=4, so a prime q must equal t. But reducing the residual quartic p^4+p^3+p^2+1 modulo t, use p^2=p-1, p^3=-1, p^4=-p, obtaining -1. This contradicts q|D.

For the third row put u=p^2-1. Direct subtraction gives

    P_4-uP_211 = p^6-2p^5+2p^4-2p+2>0,
    (u+1)P_211-P_4=(p-1)(p^4+1)>0.

The first follows from p-2>=0 and 2p^4>2p-2. Thus u<R<u+1. Both p^2-1 and p^2 are composite for p>2. At p=2 the only possible prime is q=3, but the residual quartic equals 31. This is also impossible. The ten cases exhaust e=4 and prove the theorem.

**Further exact restrictions.** In any two-prime collision, either both local maximum-part gaps are zero or both are positive: a positive gap gives R>p^2/(p+1), whereas gap zero at the other prime gives R<1+1/q, incompatible for distinct primes p,q (including p=2,q>=3). If the larger prime q has exponent two, its local numerator and denominator are coprime and D=q^2(q-1)^2 exactly. Then p(p-1) divides q-1, because p(p-1) is coprime to q, and v_p(D)=2v_p(q-1) is even. The same divisibility/conclusion holds for exponent-three ratio F1/F0 at q, with D=q^3(q-1)^2. If the smaller partition pair has exactly one distinct cumulative count S_j and that count differs by 1, its difference is a single p-power times (p-1)^2; so such a pair is excluded for all e, not just e<=4.

## 4. Inverse fixed tails, without scanning exponents

Fix a tail partition mu of size r, and L>=max(1,max(mu)). Write lambda=(L,mu), e=L+r. For j>=max(mu) the count S_j=j+r up to L. Increasing L by one adds only the elements of new highest order; all earlier counts are unchanged. Summing that geometric progression proves

    (p+1) P_lambda(p) = p^(2e-r+1)+C_mu(p),

where the integer C_mu depends on the tail but not L. In fact C_mu>0 by the leading-factor bound, and at L=max(1,max(mu)) the strict upper bound gives C_mu < p^(r+2L).

Given reduced ratio a/b>1 and two fixed tails of sizes r,s, take k=max(r,s). The equality is

    [b p^(k-r+1) - a p^(k-s+1)] p^(2e-k) = a C_nu - b C_mu.

The coefficient on the left cannot vanish for an actual unequal ratio: otherwise R=p^(s-r), but local ratios are p-adic units and R>1. Hence at most one exponent e is possible. Exact divisibility, checking whether the quotient is a pure p-power, parity of its exponent, and checking the leading parts against tail maxima give the solution without any e scan.

For example, for a cyclic numerator and a denominator whose tail has total size delta>0 and largest part m, the ratio approaches p^delta monotonically from below as the denominator leading part L increases. To see it, write (p+1)psi_cyc=p^delta X+1, (p+1)psi_noncyc=X+C, X=p^(delta+2L+1), with C>=p^delta by the lower bound. Thus

    0 < p^delta-R = (p^delta C-1)/(X+C) < p^(delta+2m-2L-1).

The ratio is increasing in X. If it is to equal an exponent-two local ratio at another prime q, q=floor(R)+1 and q is prime. Once L>=m+ceil((delta-1)/2) the deficit is strictly less than 1, forcing q=p^delta; for delta>=2 this is impossible, and for delta=1 it gives q=p. This excludes every sufficiently long leading part for each fixed cyclic/noncyclic tail gap, not just a bounded order range. In fact delta=1 cannot match a larger q at any L; delta=2 can be eliminated completely for larger q of exponent two: the only tails are (2) or (1,1); for e>=4 the two ratios exceed p^2-p+1 by the e=4 intervals and monotonicity, but q congruent to 1 modulo p(p-1) and q<=p^2 would have to be p^2-p+1. The remaining e=3 is excluded by Section 3.

## 5. Exact inverse local digit automaton

For fixed p,e and reduced ratio a/b>1, let T_lambda=sum_{j=0}^{e-1}p^(S_j+j), and similarly T_mu. The exact equation b P_lambda=a P_mu is equivalent to

    b T_lambda-a T_mu = ((b-a)/(p-1)) p^(2e).

We have two binary base-p digit words of length N=2e, both with a mark at position 0 and exactly e marks. The successive gaps between marked positions, including the final gap to N (which is not a mark), are nonincreasing positive integers; subtracting 1 gives the padded conjugate column heights, nonincreasing nonnegative integers of sum e. Conversely these gap conditions characterize precisely the partitions of e. Thus binary words with these gap restrictions and the equality characterize all local solutions.

Process digits k from 0 to N-1. With carry c_0=0, each binary pair epsilon,eta is allowed only if c_k+b epsilon-a eta is divisible by p; put c_(k+1)=(c_k+b epsilon-a eta)/p. At the end require c_N=(b-a)/(p-1). Induction gives p^k c_k equal to the sum of the processed weighted digit terms, so this is exactly the required equality. The state also stores the most recent mark, preceding gap, and count of marks for each word. These determine all permitted future gap sequences. If the remaining distance is L and r remaining gaps, the next gap lies between max(1,k-last,ceil(L/r)) and min(previous_gap,L-r+1); an empty interval prunes the state. Every completed path is exactly one partition pair. Memoizing feasible suffixes and tracing all accepting paths gives an exhaustive inverse search without generating all pairs of partitions.

The number of possible carry values is bounded by O((a+b)/(p-1)), since the low-digit words are each at most (p^k-1)/(p-1). The state graph is thus finite and pseudopolynomial in the numeric ratio terms and polynomial in e for fixed carry range. No polynomial bit-complexity or uniform speedup claim is made. For a prescribed maximum-part gap the final decoded pair is filtered exactly. Combined with Section 2, the procedure can recover every missing largest prime-power component from a fixed prefix ratio under a specified remaining-order cap; no full prime-power search is required.

[Exact standard-library implementation](../sims/psi_inverse.py) and [regressions](../sims/verify_psi_inverse.py). Actual local results: six prime bases 2,3,5,7,11,13 and exponents 2..9; 570 partition instances, 5166 distinct local ratio comparisons against independent explicit partition-pair lists, 144628 total memoized states. All matched, including altered-ratio negative tests, first unequal cumulative-index valuations, nearest-root inverse candidate tests, and fixed-tail exponent recovery. Additional full local inverse-component comparison through prime-power order 256: all 468 distinct ratios and their partition pairs matched direct lists. 50 exact quartic exceptional interval regressions passed. These tests are regressions only; Sections 1–5 supply the proofs and algorithm completeness, not a new bounded global classification.

## 6. Status and next steps

The original disproof is still a complete negative candidate with two mathematical ACCEPTs and priority hold, because Amiri's withdrawn theorem has an unspecified counterexample. No original-solution count changes. The new issue objective is met: unbounded two-prime restriction e>=5, stronger square-divisibility and exponent-sensitive prime cutoff, all-gap and exponent-three inverse prime rules, fixed-tail exact inversion and a general exact local digit automaton. Independent review is requested; e>=5 two-prime collisions, global primitive uniqueness, and an efficient arbitrary-prefix join remain open. No external novelty certification for these companion lemmas is claimed.
