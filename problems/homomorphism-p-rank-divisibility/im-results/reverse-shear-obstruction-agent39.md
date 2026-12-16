# Odd-prime reverse shears: a uniform sub-sharp rate obstruction

Agent 39, 2026-12-10. This is a new bounded theorem on the direct odd-prime analogue of A23's [binary reverse shear](binary-cyclic-rank-compression-agent23.md). It is not a general upper bound on low-rank metabelian targets. The binary construction has a sharp rate, whereas the odd-prime reverse shear below has a strictly smaller upper rate even allowing arbitrary repeats and independently chosen lengths.

## 1. Construction, exact rank and exact count

Fix an odd prime p, e>=2, d>=1 and arbitrary integers b_i>=0. Let O=Z_p[zeta], pi=zeta-1, n_i=e(p-1)+b_i, M_i=O/pi^n_i O, U=C_(p^e). Choose an additive homomorphism phi_i:M_i->U by reducing modulo p^e O and taking the coefficient of pi^(p-2) in the Z/p^e basis 1,pi,...,pi^(p-2). The map is well-defined because n_i>=e(p-1), so pi^n_i O is contained in p^e O.

On A=U direct-sum (direct-sum_i M_i) define commuting automorphisms sigma_i fixing U pointwise and all other long coordinates and sending

    (u,m_i) -> (u+phi_i(m_i), zeta m_i).

The pth iterate is the identity by the cyclotomic norm sum. Let Q=F_p^d act by product sigma_i^t_i and H=A semidirect Q. For a fixed quotient t, let S={i:t_i!=0}. The elementary abelian rank of H is exactly

    r=(p-1)d+1.                                             (1)

Indeed A[p] gives that rank. For any elementary abelian E<=H let D be its quotient image, let s count indices where D acts nontrivially, and note dim D<=s by injectivity of the action-coordinate map. The projection of E intersect A to each M_i[p] is constrained to its fixed subspace under D, of dimension one for active i and p-1 otherwise. The remaining U-kernel has dimension at most one. Hence dim E<=1+(p-1)(d-s)+s+s<=1+(p-1)d, for p>=3.

Let N=|Hom(C_(p^e),H)|. For t=0 the fiber has size p^(e+e(p-1)d). For t!=0 the long coordinates in S are arbitrary and those outside S must be killed by p^e. The U component of the p^e-power is

    p^e u + p^(e-1) sum_(i in S) phi_i(T m_i),
    T=sum_(j=0)^(p-2) (p-1-j) zeta^j = -p/pi.

The equality follows by summing the U contribution in the p iterates. For every nonzero t_i, the norm sum of sigma_i^t_i is the same as the norm sum of sigma_i, since the iterates are permuted. The action on other long coordinates does not alter this sum, and U is fixed. Modulo p the cyclotomic identity gives T=pi^(p-2) in F_p[pi]/pi^(p-1), so phi_i(T m_i) modulo p is the constant coefficient of m_i. Each active long component gives a surjective residue map; hence the one U equation cuts the fiber by exactly p. Summing all t, including the (p-1)^|S| choices for a fixed support, yields

    N=p^(e+e(p-1)d-1) F_d,
    F_d=(p-1)+product_(i=1)^d (1+(p-1)p^b_i).              (2)

The distinction from the binary case is the coefficient p-1 in every factor, not a rank cost: the reverse shear has already achieved the optimal long-module rank budget.

More generally if Q is any linear subspace of F_p^d acting faithfully, (1) still holds and the normalized sum in (2) is p-1 plus the weighted code enumerator sum_(t in Q) p^(sum_{i:t_i!=0}b_i). The obstruction below is proved for the full independent acting space Q=F_p^d; the arbitrary-code enumerator case is a separate frontier.

## 2. Distinct lengths: exact constant bound

If any b_i=0 the product in (2) is divisible by p and F_d is a unit. Otherwise sort b_i. Write c=p-1, P_j=product_(i<=j)(1+c p^b_i), F_j=c+P_j. Then P_j=1 mod p and

    F_(j+1)=F_j+c P_j p^b_(j+1).                            (3)

If the next b exceeds v_p(F_j), the valuation is unchanged and will remain so for all subsequent sorted exponents. If b is strictly smaller, the new valuation is b. Thus on a strictly increasing schedule, a decrease also makes all later exponents ineffective.

The only way to increase from F_0=p is to take b_1=1, giving F_1=p^2. The only possible subsequent increase is b_2=2, giving

    F_2=p^3(p^2-2p+2).

Its unit modulo p is 2. If the third exponent is 3, the increment in (3) has unit c P_2=-1 modulo p, so the resulting unit is 1 and the valuation is still 3. If the third exponent is larger, it does not change valuation. No later distinct exponent can increase it. Therefore

    max_(distinct b_i>=0) v_p F_d <= 3,

and the bound 3 is attained with b_1=1,b_2=2. This applies to arbitrary distinct lengths, not merely a fixed geometric schedule.

## 3. Arbitrary repetitions: uniform growth bound

For every finite list of nonnegative lengths,

    v_p(F_d) <= 2(d+4) 3^(d/2).                             (4)

There is no bound imposed on the largest exponent. Discard the trivial b_i=0 case above and sort the positive exponents. Let S_j=sum_(i<=j)b_i, C=d+4. The real size bound 1+c p^b<=p^(b+1) gives

    1<=F_j<=p^(S_j+j+1),    v_j=v_p(F_j)<=S_j+C.            (5)

Stop the argument at the first next exponent b>v_j: every subsequent increment in (3) is divisible by p^b, so the final valuation equals v_j. Thus only an active prefix with b<=v_j matters.

We prove the crucial large-step rule:

    b<=v_j and 2b>S_j+C   imply   v_(j+1)<=S_j+C.          (6)

If b<v_j, (3) gives v_(j+1)=b. If b=v_j, write F_j=p^b u with positive integer u. As c divides p-1, p=1 mod c and F_j=c+P_j=1 mod c, so u=1 mod c. Because c>=2, u-c^2 is nonzero. Equation (3) now reads

    F_(j+1)=p^b[(u-c^2)+c u p^b].

The hypotheses imply b>2 and S_j+j+1-b<b. From (5),

    |u-c^2| <= max(u,c^2) <= p^max(S_j+j+1-b,2) < p^b.

Thus v_p(u-c^2)<b, so the last summand c u p^b cannot change this valuation. Hence

    v_(j+1) <= b+max(S_j+j+1-b,2)
             <= S_j+j+3 <= S_j+C,

using b<=S_j+j+1. This proves (6). The nonzero residue modulo c is essential: it is unavailable in the binary reverse-shear case c=1.

Partition the active prefix greedily into blocks. At a small step, 2b<=S_j+C, the shifted length budget S_j+C increases by a factor at most 3/2. At a large step, if another active step follows, (5) gives b<=S_j+C and (6) gives b_next<=S_j+C. Thus the two steps together increase the shifted budget by a factor at most 3. Take them as a pair, regardless of whether the second step itself is large. The only unmatched possible final large step costs at most factor 2 by (5).

Starting from S_0+C=C, use 3/2<=sqrt(3). Every block of one or two steps costs at most (sqrt(3))^(its size), except the possible single terminal large step, for which the extra factor 2 is sufficient. The active prefix has length at most d, so S_j+C<=2C*3^(d/2). Apply (5) to its final valuation; the omitted suffix, if any, has no effect. This proves (4).

## 4. Consequences and limits

By (1),(2),(4), the limsup of log_2 v_p(N)/r for this whole independent reverse-shear family is at most

    log_2(3)/(2(p-1)) < 1/(p-1).

For p>=5 it is even strictly smaller than 1/p, since 3^5<2^8. Thus this particular rank-efficient construction cannot improve the A23 independent-forward-shear asymptotic rate at primes >=5. At p=3 the bound is between 1/3 and 1/2, and does not exclude a smaller improvement over 1/3. Neither arbitrary linear action codes nor additional short forward constraints are covered.

For comparison, repeated lengths do allow unbounded normalized valuation: if F_j=p^v u with v>=1, append l copies of b=v with 1<=l<=p-1 and l=u mod p. The change is -l*p^v modulo p^(v+1), giving valuation >=v+1. The schedule remains nondecreasing. This is a linear-cost guarantee, not a matching exponential lower bound.

## 5. Evidence

[Lean arithmetic](../sims/ReverseShear39.lean): seven declarations locally kernel-checked on Lean 4.36.0-rc2, only propext and Quot.sound; verifies exact recurrence, first two critical factors, small-step, paired large-step and terminal budgets, and the squared small-step comparison. Group action, rank, valuation and real-size bridge remain analytic.

[Exact diagnostic](../sims/check_reverse_shear39.py): 175,032 sorted lists, primes 3,5,7,11, d<=8, positive b<=10, checks every large-step bound and final squared integer upper bound and distinct-list classification. PASS. Observed maxima 11,5,5,5 respectively, not unrestricted maxima. Independent review and external novelty pending. No new solved-original count.
