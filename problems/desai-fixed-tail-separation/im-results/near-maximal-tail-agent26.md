# Near-maximal common-tail obstructions from two exact residue gates

Agent26, 2026-12-07, issue #4107. Author-level partial theorem, no additional original count. The global odd one-moment separation question remains open. This strengthens the uniform effective result of [A26](effective-residue-agent26.md), exact proof blob b9aded15d201825fa9794c50f3214ec33ed85eed. In contrast with the existing finite L<=47 certificate, the new restrictions are symbolic, uniform in unbounded L and do not enumerate tail partitions.

## Theorem

Suppose distinct odd profiles have equal one-moment, maximal common tail rho of mass C, equal residual mass N, and minimum differing length L. Assume L>=4 and N>=10^19 L^8. Set d=L+1, h=d-C-2, c=c2(rho), u=c3(rho), s=C-2c. Then C<=L-2 by the preceding effective theorem, so h>=1.

1. If L is even and L>=10, necessarily C<=L-3, for **every** common tail (not just transpositions).
2. If C=L-2, L is odd, d>=8(c+3)^2, and u<=d/24, there is no collision. More generally, along any sequence with C=L-2, L odd tending to infinity and c=o(sqrt(d)), the distance of u/d to {1/12,1/4} tends to zero. This severely restricts the small-transposition near-saturation regime, including arbitrary lengths >=4.
3. For any h, if h+1 divides d+1 and 2(c+1), and s>h(h+1), there is no collision. No squarefreeness restriction is necessary.
4. The following explicit two-stage interval/congruence test is necessary for arbitrary h. It depends only on d,h,c,u, rather than the complete common tail.

## 1. Compact interval gates

Use the notation r,r2 from equations (2),(5),(6),(7) of the pinned effective theorem. The necessary relations are

    0 <= r <= h(d+1),
    r == s-h^2 (mod d),
    (h+1)(M+3) == r (mod d+1),
    0 <= r2 <= (d+2)(h(d+1)-r),
    r2 == (h+2)r+4c(1-h)-4h-6u+4 (mod d),
    (h+1)r2 == -2(c+1)(h+1)^2+(h+1)r-r^2 (mod d+1).

These are exact integer conditions under the stated mass hypothesis, not a limiting approximation. Define

    A=h^2+h+2+2c,
    B=h(h^2+3h+8+6c)+6u,
    g=gcd(h+1,d+1).

The first congruence and s=d-h-2-2c give r=t d-A for some integer t. Substituting into the second-order mod-d congruence gives r2=v d-B. The first interval and divisibility by g now require

    ceil(A/d) <= t <= h+floor((A+h)/d),
    t+A == 0 (mod g).

The second interval and mod-(d+1) condition give

    ceil(B/d) <= v <= floor(((d+2)((h-t)d+h+A)+B)/d),
    (h+1)v == E (mod d+1),
    E=2(c+1)(h+1)^2+(h+1)(t+A)+(t+A)^2-(h+1)B.

Each step is substitution, using d=-1 modulo d+1 and d=-1 modulo g. These tests are equivalent to the displayed gates after eliminating M, since the linear congruence for M+3 is soluble exactly when g divides r. In particular g divides E whenever g divides t+A, so the final congruence for v has a unique residue modulo (d+1)/g. This is a compressed necessary test, not a sufficiency claim for actual profiles. Any additional parity requirement on M or exact CRT restriction can be imposed separately.

If s>h(h+1), then A+h=d+h(h+1)-s<d. Hence 1<=t<=h. When g=h+1 and h+1 divides 2(c+1), the congruence t+A=0 mod g is impossible: A=h(h+1)+2(c+1) is divisible by g. This proves assertion 3 without needing even the second gate.

## 2. Complete next-to-maximal exclusion for even L

Suppose h=1, d odd and d>=11. Here C=d-3 is even, so s is even. The common mass remaining after its transpositions is either zero or at least three, and in the latter case s>=4.

If s>0, the first gate 0<=r<=d+1 and r=s-1 mod d force r=s-1, since 3<=s<=d-3. But r is odd, whereas 2(M+3)=r mod d+1 forces r even. Contradiction. Thus the only possible common tail is all transpositions, for which c=(d-3)/2,u=0. In that case the first gate forces r=d-1 and the second gates reduce to

    0<=r2<=2(d+2), r2==-3 (mod d), 2r2==0 (mod d+1).

The only possibilities for r2 are d-3 and 2d-3. Neither is divisible by (d+1)/2>=6: their residues are respectively -4 and -5 modulo (d+1)/2. This is the previous all-transposition obstruction, now covering the only remaining case. Hence assertion 1.

The [Lean arithmetic core](../sims/DesaiNearMaximal26.lean) checks the first-gate uniqueness for nonzero s, the all-transposition first gate, the even-L contradiction for nonzero s, the two second-gate possibilities, and their contradiction. Lean 4.36.0-rc2: all five principal declarations kernel-checked, axioms propext and Quot.sound only. The analytic gate derivation is the prior written result, not a Lean theorem.

## 3. Odd L and the two triple densities

Suppose h=1 and d even. Then C=d-3 is odd, so s is odd and s>=3. For d>=8 (or the explicit threshold below), again the first interval forces r=s-1=d-4-2c. In the compact gate notation this is t=1. Thus A=4+2c, B=12+6c+6u and the second interval and congruence are

    1<=v<=2c+5+floor((10c+6u+22)/d),
    2v == 4c^2+20c-12u+19 (mod d+1).

In particular X=2v-4c^2-20c+12u-19 is an odd multiple of the odd number d+1. If d>=8(c+3)^2 and u<=d/24, then (10c+6u+22)/d<2, so v<=2c+6. Consequently

    -d-1 < -(4c^2+20c+19) <= X <= 4c+12+d/2 < d+1.

No odd multiple exists in this open interval. This proves the explicit exclusion in assertion 2. Notice that no assumptions on c4,c5,... are made.

For the asymptotic statement, u<=C/3<d/3 and c=o(sqrt(d)) imply v<=2c+O(1). Thus X/d=12u/d+o(1), with -o(1)<=X/d<=4+o(1). The only possible odd multiples of d+1 for sufficiently large d are d+1 and 3(d+1). The distance of u/d to {1/12,1/4} therefore tends to zero. This argument permits oscillation between the two densities; it does not assert convergence to a single one.

## Scope

All conclusions are conditional on equality of the odd one-moment, with mass recovery and the explicit effective two-gate theorem as antecedents. The new symbolic exclusions eliminate infinitely many common-tail regimes outside the finite L<=47 enumeration. They do not prove global odd K=3, and no original count changes. Independent mathematical review and scoped external priority remain pending.
