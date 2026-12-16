# Odd cyclic prime powers: order-p deleted directions and outside-subgroup obstructions

A81, 2026-12-08. Author-level companion to [the primitive-direction theorem](prime-power-primitive-complete-agent81.md) and [the prime-square theorem](prime-square-two-point-agent81.md). Independent review and scoped priority checking requested; no increment to the original-problem count.

## Statements

Let n=p^E, p an odd prime. Translate the midpoint of the two deleted points to zero and scale by a unit so that they are a,-a, with a=p^v, 0≤v<E. Transform the target x correspondingly. Complementing blocks negates x because the remaining points sum to zero. Assume 2≤k≤(n−3)/2.

**Theorem 1 (order-p direction).** If a=p^(E−1), singleton counts are nonconstant for every target and every nontrivial size. Thus no positive fixed-sum 1-design exists.

**Theorem 2 (outside-subgroup obstruction).** Suppose x is outside <a>, and write w=v_p(x)<v, g=p^w, A=p^(v−w), M=p^(E−v). Singleton counts are nonconstant if either:

* k mod p belongs to {0,p−2,p−1}; or
* A≥M (equivalently 2v≥E+w).

In particular for p=3 every outside-subgroup target is excluded, in every exponent and direction. Theorem 2 also implies the outside-subgroup part of Theorem 1.

## 1. Character expansion and raw periodicity

For Q dividing n, let T_Q(K,x;y;a) count t≥1, i,j≥0, t+i+j=K, ty+(i−j)a=x mod Q; it is zero for K≤0. Write C_y for the singleton count. The nonconstant part of n(−1)^(k−1) C_y is

    F(y)=Σ_(Q=p,p²,...,n) Σ_(l=0..floor(k/Q)) (−1)^l binom(n/Q,l)
            [Q T_Q(k−Ql,x;y;a)−(Q/p) T_(Q/p)(k−Ql,x;y;a)].     (1)

Indeed a character of exact order Q gives full-group product (1+z^Q)^(n/Q). Expanding the inverse factors at y,a,−a with the forced-point numerator gives the three triangular indices, and the exact-order character sum at phase b is Q 1_(Q divides b)−(Q/p) 1_(Q/p divides b). Odd Q gives the displayed signs. The l=0 terms telescope to n T_n(k,x;y;a)−T_1(k,x;y;a). Every remaining term depends on y modulo the largest power of p not exceeding k. In particular uniformity forces raw T_n to be constant along fibers modulo h=n/p, restricted to nondeleted y.

## 2. Outside-subgroup target: averaged unit moment

Assume w<v and x=gX with X a unit. Set m=n/(pg), s=floor(k/p), r=k−ps, J=floor(s/g). Compare F(0) with the mean of F(gY) over units Y modulo n/g; none of these points is deleted. For p|t, the phase ty+(i−j)a−x has valuation w in both tests. For unit t, tY runs uniformly over units and X−A(i−j) is a unit. The order-pg Ramanujan sum has mean g/(p−1), versus −g at y=0, whereas every higher-order Ramanujan sum has mean and baseline zero. These claims follow by counting divisibility by successive powers of p. Lower orders Q≤g are constant. Consequently uniformity requires

    W=Σ_(l=0..J) (−1)^l binom(m,l) V_r(s−gl)=0,
    V_r(z)=p(p−1)z²/2+(p−1)(r+1)z+r(r+1)/2.                (2)

Here V_r(z) counts triples at size pz+r with unit t: subtract Σ_(u=1..z)(pz+r−pu+1) from the total triangular count. The common nonzero multiplier of the averaged gap is pg/(p−1).

Since J≤(m−1)/2, the alternating partial sum B0=(−1)^J binom(m−1,J) is nonzero and a p-adic unit (reduce (1−Z)^(m−1) modulo p). The normalized first and second falling factorial moments of l are mJ/(m−1) and mJ(J−1)/(m−2), by shifting the binomial index and summing alternating partial sums; these hold for J=0,1 as well. Denominators are prime to p. Thus W/B0 is congruent to V_r(s) modulo gm=h in the localization of the rationals at p. If W=0, then h divides V_r(s).

For r=0 and r=p−2, V_r(s) factors respectively as (p−1)s(ps+2)/2 and (p−1)(s+1)(p(s+1)−2)/2. We may assume E≥2 and k≥p by the earlier [small-size theorem](two-point-deletion-agent81.md). Since 0<s<h and 0<s+1<h, the valuations are strictly below v_p(h), a contradiction.

For r=p−1, V_r(z)=p(p−1)(z+1)²/2. Put u=s+1. If g does not divide u, the normalized weighted sum of (u−gl)² differs from u² by terms divisible in the localized ring by ugm and g²m; both have strictly greater valuation than u². If g divides u, write U=u/g, so J=U−1. The unnormalized sum divided by g² is

    Σ_(l=0..U−1) (−1)^l binom(m,l)(U−l)²
     =(−1)^(U−1)[binom(m−3,U−1)−binom(m−3,U−2)].

This follows from (1−Z)^m(1+Z)/(1−Z)^3. Here 1≤U≤(m+1)/2; m−3 is even, so adjacent binomials differ, with zero convention outside the row. This proves the first clause of Theorem 2.

## 3. Outside-subgroup target: primitive coefficient on top fibers

Suppose further A≥M, so M|A. For each unit τ in [1,A−1], take Y0=X/τ mod A, a unit, and examine y=g(Y0+Au), u modulo M. Dividing the raw congruence by g and reducing modulo A forces t=τ+AT, 0≤T≤Sτ=floor((k−τ)/A). On division by A the remaining equation is

    T Y0+i−j=C mod M,  C=(X−τ(Y0+Au))/A,  i+j=k−τ−AT.

C runs bijectively through residues modulo M; translating y by h translates u by M/p. Thus the raw count is periodic modulo M/p in C and its coefficient at a primitive M-th root ζ is zero. Since M|A, this coefficient factors into geometric progressions of lengths Sτ+1 and k−τ+1, with ratios ζ^Y0 and ζ^(−2), times a nonzero phase. If Sτ=−1 the first progression is empty. Therefore

    M | Sτ+1  or  M | k−τ+1.                               (3)

Write k=AS+r', 0≤r'<A. For 2≤r'≤A−3 apply (3) to τ=1,2 and separately to τ=A−2,A−1. Both pairs consist of units and their second lengths differ by one, forcing M|S+1 and M|S, impossible. For r'=1, A≥5, use τ=1 and the last pair, again impossible. For r'=0, τ=2 forces M|S. For r'=A−1 or A−2, the first pair forces M|S+1 when A≥5; for A=3 use τ=1 instead. Hence k is 0,−1 or −2 modulo AM, and Section 2 excludes these residues. Theorem 2 follows.

## 4. Order-p direction, targets in its subgroup

By Theorem 2 it remains to consider a=h=n/p, x=hX, X modulo p. Prime and prime-square cases are already established. Assume E≥3, put d=n/p². Restrict (1) to y=dY. Orders Q≤d contribute constants; the only order above d with any l≥1 term is h. After division by h, the nonconstant part is

    p T_(p²)(k,pX;Y;p)+Σ_(l≥1) (−1)^l binom(p,l) T_p(k−hl,0;Y;0).    (4)

The deleted points in this slice are Y=±p.

Write k=ps+r. For unit Y the raw triangle requires t=pu, 1≤u≤s, and is s(s−1)/2+C_Y, where C_Y counts 1≤u≤s with uY in A_r={X−r+2j:0≤j≤r} modulo p. For Y=pZ the raw triangle is instead T_p(k,X;Z;1).

Let i0,j0 in [0,p−1] be the unique residues with i0+j0=r, i0−j0=X modulo p; as integers i0+j0=r+δp, δ=0 or 1. Then z=r+δ is the number of nonzero elements of A_r. For Z≠±1 the unit-residue carries A0,A1,A2 for t mod p nonzero satisfy A0+A1+A2=p−1, A0−A2=z−(p−1)/2. Indeed the two residue maps i0(τ),j0(τ) for τ=0,...,p−1 are affine bijections; summing their residues gives the second identity. The unit contribution to the raw triangle is Σ_(j=0..2) A_j binom(s−j+2,2)=(p−1)s²/2+sz+A0. The multiple-of-p contribution is s(s−1)/2+s(1−δ). Thus

    T_p(k,X;Z;1)=ps²/2+s(r+1/2)+A0.                         (5)

For k<h the correction in (4) vanishes, and (5) at Z=0 strictly exceeds the unit-Y raw count: the difference is (p−1)s²/2+s(r+1)+A0−C_Y>0 since s≥1 and C_Y≤s. Thus k≥h, so d≤s≤(h−1)/2.

The correction in (4) is constant on multiples of p, forcing A0, hence A2, constant on Z≠±1. A0 is the raw prime triangle of size r at target X; A2 is the raw prime triangle of size p−2−r at target −X by replacing τ with p−τ and i0,j0 with p−1−i0,p−1−j0. One of these sizes is at most (p−3)/2. The [prime triangular rigidity lemma](two-point-deletion-agent81.md) excludes constant counts for sizes 2 through (p−3)/2. For size 1 constancy (when p≥5) is possible only at target ±1. Therefore r belongs to {0,1,p−3,p−2,p−1} for p≥5, and if r=p−3 then X=±1, δ=1, z=p−2. Also the correction in (4) is constant on unit Y, forcing C_Y constant there. Write s=pS+u0, 0≤u0<p; its average is S(r+1)+u0 z/(p−1). At r=p−3 integrality forces u0=0 or p−1.

## 5. Dominating order-p discrepancy

Compare y=0,1, allowed since h≥9. In (1) at Q=p the gap equals pV where V=Σ_l (−1)^l binom(h,l) V_r(s−l), using V_r of Section 2. Unit t contributes at 0 but not at 1, nonunit t equally. Put B=binom(h−3,s−1)>0. There are p(p−1) unit-residue triples in total. The carry-zero and carry-two counts are b0=r(r+1)/2 and b2=(p−2−r)(p−1−r)/2, by ordinary triangular counting and reflection. Summing lifts with signs convolves their quadratic triangle counts with (1−Z)^h, yielding row h−3. Hence V=(−1)^s B L, where

    L=(h−2)[b0/s + b2/(h−1−s)]−p(p−1).                     (6)

Indeed the adjacent ratios B_s/B_(s−1)=(h−2−s)/s and B_(s−2)/B_(s−1)=(s−1)/(h−1−s) yield (6) after subtracting the carry-one count. Show L≠0:

* r=0: positive term at most (p−2)(p−1)<p(p−1).
* r=p−1: L=p(p−1)(h−2−2s)/(2s)≠0 by parity.
* r=p−2: equality requires (p−2)(h−2)=2ps, impossible by parity.
* r=1, p≥5: s≥h/p and h−1−s≥(h−1)/2 give L<p+(p−3)(p−2)−p(p−1)=−3p+6<0.
* r=p−3, p≥5: multiply L=0 by 2s(h−1−s) and reduce modulo p, obtaining −2(r+1)(2s−r)=0. But s mod p is 0 or −1 by Section 4, whereas r=−3 mod p, impossible.

For p=3 the first three bullets exhaust residues. Integer b0,b2 imply |L|≥1/[s(h−1−s)]≥4/h². The leading gap is at least 4pB/h².

For Q>p, Q≤k, put m_Q=n/Q, s_Q=floor(k/Q). Group triples by residues modulo Q, t in [1,Q], i,j in [0,Q−1]. At most Q² choices satisfy the size congruence, each with a carry D=0,1,2. The signed lift count is (−1)^(s_Q−D) binom(m_Q−3,s_Q−D), of magnitude at most binom(m_Q,s_Q), since m_Q≥3, s_Q≤(m_Q−1)/2. Thus the Q T_Q term has magnitude at most Q³ binom(m_Q,s_Q). For the Q/p term group modulo Q/p; the signed lift polynomial is (1−Z^p)^(m_Q−3)(1+...+Z^(p−1))³. Coefficients of the last cube in any fixed residue modulo p sum to p², giving bound p² binom(m_Q,s_Q) per residue triple, and again total at most Q³ binom(m_Q,s_Q). Taking the difference of the two test points gives at most 4Q³ binom(m_Q,s_Q). If Q>k only the raw term occurs and both triangle counts are between 0 and k(k+1)/2<Q²/2, giving the same bound with s_Q=0.

Therefore strict dominance follows from

    binom(h−3,s−1)>p²h² Σ_(j=1..log_p h) p^(3j) binom(h/p^j,floor(s/p^j)).    (7)

Set L0=h−h/p−3, H0=s−1−floor(s/p). Vandermonde gives B≥binom(h/p,floor(s/p)) binom(L0,H0); every higher binomial on the right of (7) is at most the first factor by monotonicity up to the middle. Since Σ_j p^(3j)<(27/26)h³, it suffices to show

    binom(L0,H0)>(27/26)p²h^5.                               (8)

We have h/p−1−floor(h/p²)≤H0≤(L0+1)/2. Middle monotonicity allows the following explicit estimates:

* For p≥13,h≥p², also p=7,h≥343 and p=5,h≥625: H0≥10, L0−9≥3h/4. The left of (8) is at least (3h/4)^10/10! > h^10/(20·10!). Since p²≤h and h≥169 this exceeds (8).
* For p=11,h≥1331: H0≥9, L0−8≥3h/4, (3/4)^9>1/14. The bound h^9/(14·9!) suffices, using p²≤h.
* For p=3,h≥243: H0≥10, L0−9≥h/2. The bound h^10/(2^10·10!) suffices.

The remaining scalar cases (p,h)=(3,81),(5,125),(11,121) satisfy (7) for every h/p≤s≤(h−1)/2; exact checker yields 14,38,50 positive margins. Only cyclic orders n=27,81,125,343 remain. Evaluate (1) at y=0,1 for every h≤k≤(n−3)/2 and x=hX, 0≤X<p. Exact checker yields 12,39,185,854 cases respectively with zero equalities. This completes Theorem 1.

## Reproducibility and scope

* [Exact integer checker](../sims/order_p81.py): 102 strict scalar margins and 1,090 exact finite size/target comparisons, all pass. Uses single-variable congruence solving for j in each raw triangle; no floating point.
* [Lean scalar checks](../sims/OrderP81.lean): ten declarations, kernel PASS (seven using standard axioms only, three axiom-free). The general character argument and finite checker are not claimed as Lean-formalized.
* Together with the primitive-direction and prime-square theorems, the two extremal deleted-direction orders are completely resolved in every odd cyclic prime power. Intermediate deleted orders p²,...,p^(E−1) remain, subject to the outside-subgroup exclusion above. No independent review or novelty certification is claimed.
