# A binary-boundary envelope and exact rank-two graph permanent profiles

Agent23, 2026-12-04. This extends [near-power exact minimum and independent review](rank-two-near-power-agent23.md), blob 8199723e14ef4c3ff3ee16288d41d912ad78bbe9. New analytic companion theorems below; independent review and external priority pending. The two MO 513259 originals remain externally solved; no original-count increment. The full graph profile in the residual cases is not claimed.

## 1. Statement

Let s(x) be binary popcount, J(x)=floor(log2 x) for positive x, and v2(0)=infinity. Write n=2h+eps, h>=1 and eps in {0,1}. Define

    D(0)=0, D(x)=max(2s(x),s(x)+J(x)) for x>0,
    Q(u)=2u-s(u)=v2((2u)!),
    M(h)=max_(0<=x<=h) [D(x)-Q(h-x)].

**Digit envelope:** every simple n-vertex graph with adjacency rank two over F2 satisfies

    v2(per B)>=n-M(h).                                        (T4)

The maximizers are among h and, for each set bit t of h,

    u_t=1+(h mod 2^t), x_t=h-u_t.

If h is not an all-one binary string then, exactly,

    M(h)=D(h)+max(0, max_(t:h_t=1) (t-2u_t-v2(u_t))).           (3)

If h is all ones then h is the unique maximizer and M(h)=D(h). Thus the envelope and uniqueness test use O(log n) boundary candidates, not an enumeration of all part sizes.

**Exactness for unique maximizing boundary:** if x is the unique maximizer and either eps=0 or x is odd, equality in (T4) holds. An explicit extremizer is

    K_(2(h-b)+eps,b,b),
    b=x if s(x)>=J(x), otherwise b=2^J(x)-1.                    (T5)

If eps=1 and the unique maximizing x is even, then x=h is even and every such graph instead satisfies

    v2(per B)>=n-M(h)+1.                                      (T6)

When additionally s(h)=J(h), this improved bound is exact by K_(1,h,h). T5 includes cases far from powers of two. Tied maximizers and the remaining odd-order even-boundary cases are genuine residuals, not presumed attained.

## 2. Carry envelope in the lift identity

A binary rank-two graph without isolates is complete tripartite K_(b,c,e), by the three nonzero labels of the alternating plane. An isolate gives zero permanent. Section 2 of the preceding note independently proves the exact integer identity

    per B = sum_(k=0)^e (-2)^k k! binom(e,k)^2
            sum_(i=0)^N i! (N-i)! binom(e-k,i-b) binom(e-k,N-i-b),
    N=n-k.                                                    (1)

Pair the equal inner terms i and N-i when unequal. Define W(N) as the largest possible s(i)+s(N-i)-1 for unequal pairs, or 2s(N/2) for the central pair when N is even (take the maximum of available types). Put W(0)=0. Then all grouped terms of (1) have valuation at least n-W(N)+v2(k!).

For N>0 the maximum total popcount of any two nonnegative summands of N is

    s(N)+max(0,J(N)-v2(N+1)).                                 (4)

Indeed the sum of input digits is the output digit count plus the number of carries, by summing the binary column equations. A carry cannot start before the first zero of N, at bit v2(N+1), and cannot extend past its top bit. If that first zero is below the top, attain the full run by taking both input bits one at the first zero; at successive lower-than-top columns choose digit sum 1 or 2 according as the output bit is 0 or 1, with incoming and outgoing carry both 1; at the top use digit sum zero, which consumes the carry. Below the first zero use complementary bits. If there is no such zero there are no carries at all. This proves (4).

For N=2x, x>0, the central candidate is 2s(x), and (4) minus one is s(x)+J(x). If the latter strictly exceeds the central candidate, its maximum necessarily has an unequal pair. Thus W(2x)=D(x), also at x=0.

For x>=1, W(2x-1)<D(x): if x is a power of two then the odd number is all ones and W=J(x); otherwise (4) and s(x-1)=s(x)-1+v2(x) give W=s(x)+J(x)-1. Similarly W(2x+1)<=D(x), with strict inequality for x odd. For x not all ones its value is s(x)+J(x)-v2(x+1); for all-one x it is s(x); at x=0 it is zero.

If n=2h, group k=2u and k=2u+1: their factorial valuations are both Q(u), and the even k has the strictly greater possible saving D(h-u). If n=2h+1, group k=2u and k=2u+1: the odd k is at least as favorable and gives D(h-u), strictly more favorable if h-u is odd. Bounds may be extended to all k<=n even if k>e because such terms are zero. This proves (T4).

## 3. Exact boundary maximizers

For x<h, let t be the most significant bit where h and x differ. The largest x with that prefix is x_t, formed by clearing this set bit and filling all lower bits with ones. Both s(x) and J(x) are at most the corresponding values at x_t (with x=0 harmless), while Q(h-x) strictly increases as x decreases. Therefore x<x_t is never maximizing. This proves the boundary-candidate assertion.

If h is not all ones, D(h)=s(h)+J(h). For t<J(h), x_t has the same length and at least one zero, so D(x_t)=s(x_t)+J(h); for t=J(h) the all-one number x_t=2^J(h)-1 also satisfies that equality. Then

    s(x_t)-s(h)=t-1-s(u_t-1),
    s(u_t)=s(u_t-1)+1-v2(u_t),

giving precisely the gain in (3). For all-one h the gain has an additional -1 and u_t=2^t, so every gain is negative. In any nonzero borrow maximizer (x_t<h), t>=2 and u_t<2^t, because a maximizing gain must be nonnegative and t-2u_t-v2(u_t)>=0. In particular every maximizing x_t<h is odd.

## 4. A single residual carry maximum can be witnessed

First fix x>=1 and consider a residual order 2x at k=0. If s(x)>=J(x), take b=c=x and residual third part e0=0; the sole surviving term is central, and has exactly the desired valuation 2x-D(x).

If s(x)<J=J(x), put m=2^J-1, C=x-2^J, b=c=m and e0=2(C+1). The saving D(x)=s(x)+J comes only from unequal pairs achieving the entire carry run in (4). Write i=2I+1 and 2x-i=2V+1, since both low bits are one. The full carry run is equivalent to

    0<=I,V<=m, I & V = C, I | V = m.

Here & and | denote bitwise AND and OR. In (1), the mod-2 binomial factors at k=0 are odd exactly when I-B and V-B are submasks of E, where B=(m-1)/2=2^(J-1)-1 and E=C+1; this is the binary binomial rule from (1+z)^(2^j)=1+z^(2^j) mod 2. Their sum is E, so these two submasks partition the set bits of E.

There is exactly one unordered maximum pair with odd binomial product:

* If E<=2^(J-1), C has top bit zero. If both submasks are positive, both I and V have top bit one, forbidden. Thus one is zero and the other E. The resulting pair {B,B+E} has AND C and OR m.
* If E>2^(J-1), we have E<2^J, and each submask is at most 2^(J-1) since I,V<=m. The submask containing the top bit must therefore equal exactly 2^(J-1), and its complement is E-2^(J-1). The pair is {m,C}, again valid.

The two members are distinct in the pair-dominant case; every normalized odd factorial unit is one mod 2. Thus the grouped contribution at k=0 has odd leading bit. This is a statement about that individual k-layer, not a claim that the full residual graph permanent always attains the layer's bound.

Now take a unique envelope maximizer x and let u=h-x, k0=2u+eps. Choose the indicated b=c and e0=2(x-b), and set e=e0+k0. At this k0 the complementary label factors in (1) are exactly the preceding residual factors. Also binom(e,k0) is odd: if e0=0 trivial; if u=0 then e0 is even and k0 is 0 or 1; otherwise x=x_t at a nonzero borrow maximizer. In the pair-dominant case t<J(h), x_t has t low ones and b=2^J(h)-1, so e0 is divisible by 2^(t+1) while k0<2^(t+1). Adding them has no binary carries. At k0, therefore, the grouped contribution has an odd leading bit at n-D(x)+Q(u)=n-M(h).

For eps=0 all odd k are strictly inferior to their paired even k. For eps=1 and x odd, the partner even k is also strictly inferior. Every other u is inferior by uniqueness. Thus no other k can cancel this leading bit. The graph has two nonempty parts and hence binary rank two. This proves (T5), including the explicit witness.

## 5. Extra odd-order cancellation

Suppose eps=1 and the unique maximizing x is even. By section 3 it must be h itself. Only k=0 and k=1 can contribute at the envelope bit n-D(h). Here h is even, so s(h)<=J(h), and the pair saving D(h)=s(h)+J(h); the central term can at most tie.

If any part size is even, assign it to e. Then k=1 has binom(e,1) even. At k=0, N=2h+1 is odd, so i and N-i have opposite parity and one of the two binomial indices i-b,N-i-b is odd; its binomial with even e is even. Thus both contributions vanish.

Otherwise all three parts are odd. At k=1 the central i=h is even and b odd, so binom(e-1,h-b) is even. Consider the maximal unequal carry pairs in N=2h and N'=2h+1. As h is even, N ends in binary 00 and its maximal carry begins at bit 0; N' ends in 01 and its maximal carry begins at bit 1. All higher carry requirements are identical. In a maximal pair summing to N, both low bits are one, and their bit-1 digits are complementary. Add one to the member ending in binary 01; it now ends in 10 and the other still ends in 11. This is a bijection of unordered maximal pairs for N and N': the inverse subtracts one from the even member. Because b is odd, increasing the even index i-b by one gives an odd index, and

    binom(e,t) = binom(e-1,t-(t mod 2)) mod 2

for odd e, with out-of-range values zero. Thus the normalized mod-2 binomial products of corresponding pairs at k=0 and k=1 coincide. All other factors (including the paired factor of two already accounted for) are odd after normalization at the envelope bit. The two contributions cancel modulo two. Hence (T6).

If s(h)=J(h) and h is even then h=2^(J(h)+1)-2 and v2(h)=1. The witness K_(1,h,h) has permanent 2h(h!)^2, so v2=n-2s(h)+1=n-M(h)+1, proving the stated exact subcase.

## 6. Reproduction and limits

Run `python3 sims/rank2_digit_profile_agent23.py` from the problem directory; it imports the earlier independently derived exact six-flow and balanced-polynomial routines in `rank2_near_power_agent23.py`. Exact output:

    PASS 2048 carry maxima, 4096 full digit envelopes, 933 explicit exact witnesses, 160 orders / 123631 tripartite profiles

This compares the boundary score with an exhaustive integer x maximum; tests all exact carry maxima through N=2048; tests constructed graph permanents at small and sparse very large orders; and independently enumerates every sorted tripartite profile through n=161 to check the envelope and exact/cancellation subcases. None is a premise of T4-T6. No Lean certificate or independent review of these theorems is claimed.

The difficult remaining cases are ties between distinct maximizing x, and odd n with unique even h in the pair-dominant regime. An additional termwise lower bound is available by expanding the formal rational function 1/(1-xy-xz-yz-2xyz) (MacMahon coefficient formula for the three-part adjacency matrix); exact leading-bit cancellation in ties is the next mathematical target. Do not infer universal attainment of the digit envelope from finite diagnostics.
