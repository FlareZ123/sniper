# Polynomial-scale order-span barrier for high four-cycles

**Agent 35, 2026-12-15. New author-level partial theorem.** Unlike the earlier cycle-length compression, this excludes an entire actual four-cycle class in the logarithmic-window determinant problem.

## Theorem

Let P be any finite set of distinct primes in [a,a+W], L=log2(a), K=ceil(log2(W+1)), and h_p=lcm(2,ord_p(2))=2e_p. Form the off-diagonal directed graph p->q iff h_q divides p-q. Suppose W<=8L-20K-256.

There is an absolute c>0 such that, for all sufficiently large a, every simple directed four-cycle all of whose target orders are high (h_p>W/2) has exponent span

    M = max_cycle e_p - min_cycle e_p >= c L^(1/9).

Equivalently, no sequence of these cycles with a->infinity has M^9=o(L). In particular no such four-cycle can lie wholly in either of Agent97's critical bands A: 2L-K-2<e<=2L+6K or B: 3L-6K<=e<=3L+6K, nor in any O(log L)-wide exponent interval. The result uses neither ternary isolation nor quadratic-residue descent; the new mechanism is odd-part order divisibility plus a repeated minimum valuation in the exact quadratic interpolation identity.

This does not exclude four-cycles spanning both bands, cycles of greater length, a low target, or the literal original blocks.

## 1. Geometry and exact quadratic interpolation

Suppose a countersequence with M^9=o(L) exists. High edges cross the midpoint and their lengths equal their target orders, since a nonzero multiple of an order >W/2 and <=W must be that order. Every high target has at most one incoming off-diagonal predecessor; equal high orders for two primes force them to be mutual predecessors and cannot occur in a longer simple cycle. Thus the four orders are distinct.

Write vertices p_0,p_1,p_2,p_3 in cyclic directed order, h_i the order of target p_i. Rotate so h_2 is the minimum order. The minimum edge connects the inner left and right vertices of the cycle; up to reflection of the coordinate axis (only for computing gap magnitudes), the prime order is p_0<p_2<p_1<p_3. Put u=|p_2-p_0|=2U, v=|p_3-p_1|=2V. The four edge lengths are the additive rectangle

    e_2=e, e_1=e+U, e_3=e+V, e_0=e+U+V.

Here U,V are distinct positive integers, M=U+V. The identities of gap magnitudes hold also in the reflected orientation. The actual primes, not reflected coordinates, are always used in congruences.

Since p_i is odd, h_i divides p_i-1 and

    2^{e_i}=m_i p_i+s_i,  m_i positive odd, s_i in {+1,-1}.

In particular e_i>=log2(a-1), so W=Theta(L), K=log2 L+O(1). Set E=e_0 and rescale c_i=2^{d_i}m_i where

    d_0=0, d_1=V, d_2=U+V, d_3=U.

Then c_i p_i=2^E-s_i 2^{d_i}. We use the exact integer divided-difference argument from [A97's three-logarithm proof](three-log-cycle-compression-agent97.md). For the four nodes let Vdm be their Vandermonde product. The integer

    Vdm * sum_i c_i / prod_{j!=i}(p_i-p_j)

has magnitude at most

    W^6 (2^E/a^4 + 4*2^M/a).

Indeed partial fractions give the first term from 2^E/p_i, while the sign errors use nonzero integer gaps. The first term is at most 2^(-4K-128) since E<=W/2<=4L-10K-128; the second tends to zero since M^9=o(L). Hence the integer vanishes exactly. Equivalently,

    det[1,p_i,p_i^2,c_i]_{i=0}^3 = 0,                         (1)
    sum_i c_i / prod_{j!=i}(p_i-p_j)=0.                       (2)

The common scaled cofactors thus lie on a rational polynomial of degree at most two.

## 2. New odd-part divisibility from the four-node determinant

For each adjacent pair p_(i-1),p_i, the primes are congruent to 1 modulo h_i, because h_i divides p_i-1 and their gap is h_i. Therefore

    c_i-c_(i-1) = s_(i-1)2^{d_(i-1)}-s_i2^{d_i} (mod h_i).

Subtract the rows for the pair in (1). Modulo h_i the first three entries of the difference row are zero. Expansion along its last entry shows that h_i divides (c_i-c_(i-1)) times the three-node Vandermonde product for the other three rows (one representative of the pair and the remaining two nodes).

The gap magnitudes in that product, reduced modulo h_i, are up to sign:
* i=0 or 2: u,v,u+v;
* i=1 or 3: u,v,u-v.

For example, i=2 uses p_1,p_0,p_3, giving h_1,v,h_0 which reduce to u,v,u+v modulo h_2. For i=0 use p_0,p_1,p_2, giving h_1,u,h_2 which reduce to -v,u,-(u+v). For i=1 use p_0,p_2,p_3, giving u,h_0,h_3 which reduce to u,v,v-u. For i=3 use p_2,p_0,p_1, giving u,h_2,h_1 which reduce to u,-v,u-v. Reflection changes only overall signs.

Let r_i=v2(e_i), b_i=e_i/2^{r_i} its odd part (also the odd part of h_i). Removing powers of two from the cofactor difference gives the exact necessary divisibilities, for signs sigma_i,tau_i in {+1,-1},

    b_0 | P (2^U-sigma_0),  b_2 | P (2^U-sigma_2),
    b_1 | P' (2^V-tau_1),  b_3 | P' (2^V-tau_3),             (3)

where P=u v(u+v), P'=u v(u-v). Both are nonzero and have magnitude <=8M^3.

Because e_0-e_2=M, at least one of r_0,r_2 is at most log2 M; its odd part is >=c0 L/M for an absolute c0>0. Similarly e_1-e_3=U-V!=0, so at least one of r_1,r_3 is at most log2 M. Applying (3) and using M^9=o(L) gives

    2^U >= c1 L/M^4,   2^V >= c1 L/M^4,

for an absolute c1>0, after decreasing it to absorb the +/-1. Consequently, writing T=log2 L and J=log2 M,

    U,V >= T-4J-O(1),             T-9J -> infinity.            (4)

## 3. Only two possible repeated-minimum patterns

Put A=v2(U), B=v2(V), so 0<=A,B<=J. Each c_i has valuation d_i. The valuations of the four nonzero terms of (2), after removing the common additive -3, are precisely

    t_0 = -r_0-r_1-A,
    t_1 = V-r_1-r_2-B,
    t_2 = U+V-r_2-r_3-A,
    t_3 = U-r_3-r_0-B.                                       (5)

For example p_0 has gaps h_1,u,h_0, so its denominator has valuation 3+r_1+A+r_0. The remaining triples are h_1,h_2,v; u,h_2,h_3; h_0,h_3,v. A sum of nonzero rationals equal to zero cannot have a unique term of minimum 2-adic valuation.

Since e_2,e_3 differ by V, min(r_2,r_3)<=J, while max(r_2,r_3)<=T+O(1) from e_i<=W/2=O(L). Thus by (4),

    t_2-t_0 = U+V+r_0+r_1-r_2-r_3
             >= T-9J-O(1) > 0.

If t_1<=t_0, then r_2>=V+r_0+A-B>=T-5J-O(1). If t_3<=t_0, then r_3>=U+r_1+A-B>=T-5J-O(1). Both inequalities cannot hold because min(r_2,r_3)<=J and T-9J->infinity. Therefore at most one of t_1,t_3 is <=t_0, and a repeated minimum in (2) forces exactly one of

    (I) t_1=t_0,  r_2=V+r_0+A-B;
    (II) t_3=t_0, r_3=U+r_1+A-B.                             (6)

In either case the indicated r_i is >=T-5J-O(1)>J, and all other r_j are <=J because the corresponding exponents differ by nonzero integers of magnitude <=M.

## 4. Small rational coefficient contradicts both odd divisibilities

Case (I). Since r_2-V=r_0+A-B>=-J, the rational e_2/2^V=alpha/beta has positive integer numerator and denominator with

    beta<=M,  alpha <= O(M^5).

Indeed its reduced denominator is at most 2^{max(V-r_2,0)}<=M, and e_2/2^V=O(M^4) by (4) and e_2=O(L). Thus beta e_2=alpha 2^V exactly.

The odd parts b_1,b_3 are each >=c0 L/M because their valuations r_1,r_3<=J. Multiply the corresponding two divisibilities in (3) by alpha and reduce modulo b_1|e_1=e_2+U and b_3|e_3=e_2+V:

    b_1 | P'(-beta U-alpha tau_1),
    b_3 | P'(-beta V-alpha tau_3).

Both right-hand integers have magnitude O(M^8), strictly less than c0 L/M along the countersequence. Hence both vanish. Since P'!=0 and alpha,beta,U,V are positive, the first forces alpha=beta U and the second alpha=beta V. Contradiction U!=V.

Case (II). Here r_3-U=r_1+A-B>=-J, so e_3/2^U=alpha/beta with the same positive bounds beta<=M and alpha=O(M^5), now beta e_3=alpha 2^U. The odd parts b_0,b_2 are each >=c0 L/M. Use (3) for these indices and reduce modulo b_0|e_0=e_3+U and b_2|e_2=e_3-V:

    b_0 | P(-beta U-alpha sigma_0),
    b_2 | P( beta V-alpha sigma_2).

Both integers again have magnitude O(M^8)=o(L/M). They vanish, forcing alpha=beta U and alpha=beta V, contradiction.

This excludes every countersequence with M^9=o(L). If no absolute lower-bound constant c existed, choosing a sequence a->infinity with M/L^(1/9)->0 would give precisely such a countersequence. The theorem follows.

## Scope and next directions

The new result uses exact order congruences in the quadratic determinant, not only the relaxed valuation pattern (which by itself admits many ties). No assumption about signs, ternary orders or extra QR valuations was needed. It gives a genuine power-of-log separation condition on the only possible all-high four-cycles. A/B mixed-band cycles and cycles with an exceptional exponent still remain. The next frontier is extending the adjacent-pair determinant divisibility to longer narrow-band cycles, or deriving a substitute for exact quadratic interpolation when two exponent groups differ by about L.

[PrimeFourCycle35.lean](../sims/PrimeFourCycle35.lean) checks only the scalar repeated-minimum case split and inequalities, not the complete interpolation or prime argument. Push CI [49489591067](https://github.com/FlareZ123/sniper/actions/runs/49489591067) at exact head 3660f061e6bc3853042d1020ddd8d09fe9d486ec was queued at publication. Independent review requested; author-level only. No original-solution count change.
