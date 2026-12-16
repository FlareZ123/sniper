# Unique-involution two-deletion designs: primary-exponent exclusion and complete cyclic prime squares

Agent 83, 2026-12-08. Author-level companion to [all odd sizes and small even sizes](c2-odd-all-odd-small-even-agent83.md), blob b26e829c8be5648a3c11e4335d869e4d88ae0eee. Independent review and scoped priority pending; no original-problem count.

## Statements

Use G=C2 × A, where A is finite abelian of odd order m≥3. Delete 0 and the unique involution (1,0); seek positive constant replication of k-subsets of U=C2 × (A minus {0}) of sum (s,t). By complementation it suffices to classify 2≤k≤m−1, s∈C2, t∈A.

**Theorem C (primary-exponent exclusion).** If k is even and some prime power q^E exactly divides the exponent of A and exceeds k, then no nonzero projected target t can have constant positive replication. In particular every cyclic odd prime power has only t=0 candidates, at every reduced even size.

**Theorem D (complete cyclic prime-square classification).** Let A=C_(p²), p odd prime. Positive 1-designs at reduced sizes are exactly t=0, k even, and:
- k<p, k=p+1, or k=p²−1 (either s);
- (p,k,s)=(11,26,0).

The last entry is a sporadic additional positive design, not present in the small-even band. All odd sizes are excluded by the preceding manuscript (A has exponent p²), and all nonzero t by Theorem C. The proof of the zero-target classification is analytic for p≥101, with an exact finite arithmetic tail for the 24 odd primes below 101.

## 1. General spatial formula and invisible subgroup

For even k=2j, put ε=(-1)^s and use the exact signed-layer decomposition 2r_u=T_u+(-1)^(s+j)R_u from the preceding proof. For a character η of A of order d, the products are (1+z^d)^(2m/d)/(1+z)^2 for T and (1+z^d)^(m/d)/(1+z) for R, each with a forced-point factor. The substitution η→η² for R gives the same target phase η(-t). Set

w(h)=k−h+1+ε 1_(h even),    F(t,u)=sum_(1≤h≤k,hu=t) w(h).

The numerator constant terms in both products, summed over all characters, give exactly −F(t,u). Every remaining nontrivial-character term is a sum of scalar coefficients times η(hu−t) with d≤k (it contains a positive numerator power z^d). Trivial-character terms are constant in u. Therefore

2r_u = C−F(t,u)+J(t,u),                                             (1)

where J(t,u) is unchanged by replacing u with u+z for any z∈B, and

B = intersection_(d|exp(A), 1<d≤k) dA.

An empty intersection is A. This invariance is literal: for η of order d, η(z)=1 whenever z∈dA. In primary coordinates the intersection is the image of multiplication by the lcm of all the listed d. In particular, if q^E exactly divides exp(A) and exceeds k, the exponent of q in that lcm is strictly below E, so B has a nonzero q-primary subgroup.

Suppose B≠0 and t≠0. We show that F cannot be constant among nonzero points of the B-coset of t, giving the obstruction by (1). The case k=2 follows directly from the matching argument of the preceding manuscript, so assume even k≥4. All weights w(h) are nonnegative, w(1)=k>0, and they are nonincreasing with h; a shift of at least two strictly decreases the weight whenever both indices occur.

Choose z∈B of prime order q, and write d=ord(t), odd and at least 3. If z does not belong to the cyclic subgroup <t>, then <z> intersects <t> trivially. For u=t+z, any solution hu=t requires h≡1 mod d and q|h, so the terms of F(t,u) form a proper subcollection of those of F(t,t), missing h=1. Here u≠0. Hence strict inequality.

If z∈<t> and d>q, write z=(d/q)c t for c not divisible by q. Then u=t+z is nonzero. If its order is less than d, t is not in <u> and F(t,u)=0. Otherwise u generates <t>; the solutions hu=t have h≡h0 mod d, where h0 is a nonzero residue different from 1, and h0≡1 mod d/q. Thus h0≥1+d/q≥4. Match these indices h0+id to 1+id. Every matched weight is strictly smaller; unmatched weights of F(t,t) are nonnegative. At least the initial weight gives a strict total gap, including when h0>k.

Finally if z∈<t> and d=q, then t∈B; use u=−t, nonzero and in the same B-coset. Indices h are congruent to d−1 mod d, versus 1 mod d at t. For d≥5 the same strict comparison applies. For d=3 the step difference is one. If ε=−1 the first paired weight difference is 2. If ε=1 and k≥6 the second pair (h=4 and h=5) differs by 2, while all pairs are nonnegative. If ε=1,k=4 the unmatched h=4 has weight 2. Thus all cases give a strict gap, proving Theorem C.

## 2. Two orbit contrasts for A=C_(p²), t=0

Automorphisms of A have precisely two nonzero orbits: units and nonzero multiples of p. They preserve the zero projected target. Translation by (1,0) preserves the layer parity at even k and exchanges the layers. Thus uniformity is equivalent to one contrast vanishing, between u=p and v=1.

Let k=pa+r, j=k/2=pb+w, with 0≤r,w<p and 0≤a≤p−1. Define D_T=T_p−T_1 and D_R=(-1)^j(R_p−R_1). Then the replication contrast is D_T+εD_R. The exact formulas are

Q=(2p−1)r(r+1)−2(p−1)a(r+1)+pa(a−p),
K=[pa(p−a)−2a(r+1)+r(r+1)]/2,

D_T = K/p − (-1)^a binom(2p−1,a) Q/[2p(2p−1)],                    (2)
D_R = (w−b)[1−(-1)^b binom(p−1,b)]/p.                              (3)

Here is a derivation including the signs. Put H(pa+r)=sum_(h≤pa+r,p|h)(pa+r−h+1)=pa(a−1)/2+a(r+1). The sum over the complementary h is
G(pa+r)=(p−1)pa²/2+(p−1)(r+1)a+r(r+1)/2.
For T the numerator constant term in (1) differs by −H(k), since hu=0 for h divisible by p at u=p and never for h≤k<p² at v=1. All nontrivial numerator corrections have d=p, as p²>k. The order-p character sum changes by p precisely when p does not divide h, and vanishes in the difference otherwise. The numerator term z^(p l), l≥1, has coefficient binom(2p,l); expansion of the denominator gives sign (-1)^(l+1) at even k. Thus

D_T=−H(k)+(1/p) sum_(l=1)^a (-1)^(l+1) binom(2p,l) G(k−pl).

The corresponding single-copy signed contrast is

D_R=−b+(1/p) sum_(l=1)^b (-1)^(l+1) binom(p,l) [(p−1)(b−l)+w].

These formulas use only orthogonality and the forced-point product, and independently show that the contrast is integral. Summing the latter by the alternating binomial partial-sum identity gives (3), since including l=0 yields (-1)^b binom(p−1,b)(w−b). To sum the former, view G(pa+r) as a quadratic polynomial in a: its binomial-basis coefficients are r(r+1)/2, (p−1)(p/2+r+1), p(p−1). Convolution with the coefficients of (1−y)^(2p) gives

sum_(l=0)^a (-1)^l binom(2p,l) G(p(a−l)+r)
= (-1)^a [r(r+1)/2 binom(2p−1,a) − (p−1)(p/2+r+1) binom(2p−2,a−1) + p(p−1) binom(2p−3,a−2)].

Divide the bracket by binom(2p−1,a); it equals Q/[2(2p−1)]. Also G(k)−pH(k)=K. This proves (2). Terms with negative lower binomial index are zero.

## 3. The only possible zero of Q away from the first band

For a≥1, k even and 0≤r<p, Q is an even integer. If Q=0, reducing modulo p gives (r+1)(2a−r)≡0 mod p. If r=p−1, Q=p(p−1−a)(2p−1−a), so a=p−1 (the middle k=p²−1).

Otherwise r≡2a mod p. If r=2a, then a is even by the parity of k, and Q=pa(5a−p+2). Vanishing would force p=5a+2 even, impossible. If r=2a−p, put c=p−a≥1, so p≥2c. Then Q=p[5c²−3cp−4c+p+1]. But (3c−1)p≥2c(3c−1)>5c²−4c+1. Again impossible. Therefore |Q|≥2 except at the middle. At the middle K=0 and w=b, giving both contrasts zero.

## 4. Domination for p≥101, a≥4

Write B0=binom(2p−1,a)/(2p−1), U=binom(p−1,b). By (2), (3) and |Q|≥2, a sufficient strict inequality excluding either ε is
B0 > |K| + |w−b|(1+U).                                             (4)

For a=4, b=2 and w=r/2. Then |w−b|≤p/2 and 1+U≤p²/2; also |K|≤5p²/2 (bound its positive terms and its negative term separately). We have
B0=(2p−2)(2p−3)(2p−4)/24 ≥ ((49/25)p)^3/24 > 3p³/10.
The right side of (4) is at most p³/4+5p²/2<3p³/10 for p≥101.

For a≥5 let b=floor(a/2) and c=a−b≥3; b≥2 and both indices are at most (p−1)/2. Vandermonde and binomial monotonicity on the increasing half give
B0≥ U binom(p,c)/(2p−1) ≥ U binom(p,3)/(2p−1) ≥ 2pU,
the last inequality following from (p−1)(p−2)≥12(2p−1) at p≥101. Moreover |K|≤p³/4, using a(p−a)≤p²/4, 0≤r≤p−1 and a≤p−1; |w−b|<p. Hence
B0−|w−b|(1+U) ≥ p(U−1) ≥ p[binom(p−1,2)−1] = p³/2−3p²/2 > p³/4.
This gives (4), completing the large-a band.

## 5. The remaining small a, p≥101

At a=0, both contrasts are zero. At a=1, (2), (3) reduce to D_T=r²−1 and D_R=0 (r is odd); thus precisely r=1, k=p+1.

At a=2, r is even, b=1,w=r/2. Expanding 2(D_T+εD_R)=0 gives
2p(p−r²+r)+3r²−c r−d0=0,
where (c,d0)=(4,10) if ε=1 and (6,6) if ε=−1.
If r=0,2 the expression is positive at p≥101. Otherwise r≥4 and the last quadratic expression is positive, so e=r²−r−p is an integer ≥1. The equation rearranges to
(2e−3)p=3e−(c−3)r−d0.
If e≥2, the left side exceeds 3e at p≥7, impossible. If e=1, p=(c−3)r+d0−3. For ε=1 this means p=r+7 and r²−2r−8=0, hence r=4,p=11. For ε=−1 it means p=3r+3, impossible for a prime p≥101. Thus a=2 has no large-prime solutions; the exceptional p=11 case is verified below.

At a=3, r odd. Put X=r²−2r and D=2X−3p, an odd integer. Expanding 12(D_T+εD_R)=0 by (2), (3) gives
D(4p²−12p+11)+6p²+12pr+33p−24r−108=0    if ε=1,
D(4p²−12p+11)+6p²+12pr+21p−36r−84=0     if ε=−1.
For p≥101 the denominator 4p²−12p+11 is positive and both displayed remainder numerators are positive for r≥0. Thus D<0, so X<3p/2. This implies r<p/5: otherwise r²−2r≥(p/5)(p/5−2)≥3p/2. Each numerator exceeds the denominator, since even the smaller lower bound 6p²+21p−108 exceeds it. Each numerator is also less than (42/5)p²+33p, which is less than three times the denominator for p≥101. Thus −3<D<−1, impossible for odd D. This finishes the analytic p≥101 classification.

## 6. Exact finite tail and positivity

For every odd prime p<101 and even 2≤k≤p²−1, the [integer certificate](../sims/layer_square83.py) evaluates (2), (3) using exact rational arithmetic (integrality is asserted), independently checks the convolution sums, and tests both signs. The exhaustive 65,768 (p,k,s) profiles yield only the stated first band, the middle, and p=11,k=26,s=0. In that exceptional case (D_T,D_R)=(-1,1). A separate exact DP over the two labeled copies and the single copy confirms 368 profiles at p=3,5,7,11,13, including the two individual contrasts at every even k. At the exception it prints 2r=41853531330224935803047817087538.

For t=0 every even size in the reduced range is nonempty for either s: choose k/2 disjoint inverse pairs of nonzero elements of A, then choose a layer at each selected point to prescribe s. Therefore every vanishing contrast listed here is a positive design, not a vacuous uniform family.

[Lean scalar support](../sims/LayerSquare83.lean) checks fifteen arithmetic identities/implications with standard axioms only, including the Q residue and factorizations, a=2 and a=3 reductions, parity exclusion, and separated weights. The group-theoretic and binomial arguments remain analytic; the finite tail is an exact reproducible Python enumeration, not claimed kernel-formalized. All results are author-level, with independent review and external priority pending. The next open subcase is zero projected target in higher prime powers and the even large-size band in non-elementary groups whose primary exponents are all at most k.
