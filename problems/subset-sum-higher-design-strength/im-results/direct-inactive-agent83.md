# Complete mixed-direction singleton classification for odd p-groups with direct C_p summands

Agent 83, 2026-12-11. Author-level analytic companion, independent review and scoped external priority pending; no new original-problem count.

## Theorem

Let A be a non-elementary finite abelian odd p-group with a direct C_p summand, m=|A|, G=C2 x A, and delete 0 and a=(1,b), b!=0. At every even reduced size 4<=k<=m-1, the prescribed-sum singleton incidences at x=(s,t) are constant if and only if

    k=m-1 and 2t=-b.

Both centered parities are positive. This covers every target and direction, including b in pA. The [primitive theorem](primary-spike-tail-agent83.md) covers b outside pA; the [all-odd-group middle theorem](all-odd-mixed-middle-agent87.md) covers k=m-1 and positivity. We prove the remaining nonprimitive nonmiddle case here. Odd p-groups without direct C_p factors, and mixed-prime noncyclic groups, are distinct remaining cases.

## 1. Exact prime-order spike versus a maximal-exponent frequency

Use the artificial extension F=-2m r* from the [maximal prime-character proof](maximal-prime-spike-agent83.md). Uniformity means F at parity 0 is a constant plus one spike d0 at the deleted 0; consequently its normalized Fourier coefficient is d0/m at *every* nontrivial character.

For k<p the sparse raw argument in that proof applies. Assume k>=p. The existence of a direct C_p summand gives a maximal cyclic order-p character eta; because b is in pA, it annihilates b. By Section 2 of that proof, its isolated projection forces eta(t)=1. (In fact all maximal order-p characters do, and they span (A/pA)^*, so t is in pA.) Write g=m/p, e=(-1)^s, and define S=floor((k-1)/p), B0=k-Sp in [1,p], T0=floor(S/2), w=k/2-pT0 in [1,p]. Since A is non-elementary and has a direct C_p factor, g>=p^2; since k even and nonmiddle, 1<=S<=g-1.

The exact inactive quotient spike divided by p, which equals d0/m, is O+eE, where

    W_p(J)=sum_{1<=r<=J,p not dividing r}(J-r+1),
    U_p(J)=J-floor(J/p),
    O=sum_{h=0..S} (-1)^h C(2g,h) W_p(k-hp),
    E=sum_{h=0..T0} (-1)^h C(g,h) U_p(k/2-hp).

This is the same coefficient calculation as Section 4 of the two-maximal-quotient proof, but now at arbitrary k. Its closed form, derived from the short polynomials P^2 Q and P Q with P=1+...+Z^(p-1), Q=1+...+Z^(p-2), is

    alpha=B0(B0+1)/2-[B0=p],
    beta=(p-B0-1)(p-B0-2)/2 if B0<=p-2, else 0,
    gamma=p(p-1)-alpha-beta, A0=min(w,p-1),

    O=(-1)^S[alpha C(2g-3,S)-gamma C(2g-3,S-1)+beta C(2g-3,S-2)],
    E=(-1)^T0[A0 C(g-2,T0)-(p-1-A0) C(g-2,T0-1)].         (1)

These identities and the scalar estimates for them were established in [the cyclic inactive-zero proof](inactive-least-zero-agent83.md), Section 3; they are purely scalar and need no cyclicity or mixed-prime assumption. Binomial coefficients outside the row are zero.

Choose a character xi of maximal exponent q=exp(A)>=p^2. Every odd character theta contributing to the Fourier coefficient at xi generates the same cyclic subgroup <xi>, since q is maximal. The exponents h in theta^h=xi therefore run exactly once over the units mod q. Put M=m/q>=p. By the exact formulas (3),(4) of the primitive theorem, at parity 0 the odd/even contribution for a given theta (apart from the unit phases) is

    [Z^(k-h)] (1-Z^q)^(2M-1)/((1-Z)(1-alpha' Z)),
    [Z^(k-h)] (1-Z^(2q))^(M-1)(1+Z^q)/((1-Z)(1+alpha' Z)),

with alpha'=theta(b). When q<=k their magnitudes are bounded by q C(2M-2,floor((k-h)/q)) and q C(M-1,floor((k-h)/(2q))), respectively, as proved there. Consequently

    |O+eE| <= H_q := q sum_{1<=h<q,p not dividing h}
            [C(2M-2,floor((k-h)/q))+C(M-1,floor((k-h)/(2q)))]
        <= 2 k^2 B1,
    B1=C(2g/p,floor(S/p)).                               (2)

The last bound uses q<=k, at most q generators, 2M-2<=2g/p and floor((k-1)/p^2)=floor(S/p) (the indices lie in the lower half of the upper row).

When q>k there are no numerator corrections in either term. Combining the two geometric sums *before* taking the absolute value restricts the deletion exponent i to parity s: their sum is 2 sum_{0<=i<=k-h, (-1)^i=e} (alpha')^i. Only h<=k coprime to p contribute. Thus the sharper bound is

    |O+eE| <= H_q := 2 sum_{1<=h<=k,p not dividing h}
                            #{0<=i<=k-h:(-1)^i=e}
        <= k(k+2)/2.                                     (3)

This is the new comparison: no factor m in the raw bound, and no group-type enumeration for the large sizes.

## 2. First three quotient bands

The following low-band margins are new; they use (1)--(3), not the older cyclic raw-incidence estimates. We may exclude g=9 (p=3) by the exact C3 x C9 finite remainder in the primitive theorem, which covers all directions.

**S=1.** Here B0 odd and q>=p^2>k (k<=2p). If B0=1 then O=-2g+(p^2+3p-2)/2 and E=(p+1)/2. Hence

    |O+eE| >= 2g-(p^2+4p-1)/2 > (p+1)(p+3)/2=k(k+2)/2

for p>=5 and g>=p^2, since p^2-4p-1>0. For p=3,g>=27 the same strict inequality is immediate. If B0>=3, alpha>=5 and |E|<=p-1, so

    |O+eE| >= 5(2g-2)-p(p-1)-(p-1)
              >= 9p^2-9 > 2p^2+2p >= k(k+2)/2.

**S=2.** B0 even in [2,p-1], alpha>=3, gamma<=p^2<=g, and q>k since k<3p<=p^2. Formula (1) gives O>=(2g-3)(2g-6)>=g^2 and |E|<=p(g-2)<=pg. Thus

    |O+eE| >= (2/3)g^2 >= (2/3)p^4 > 3p(3p+2)/2 > k(k+2)/2,

where the strict polynomial margin holds already at p=3 and increases.

**S=3.** B0 odd. The unsigned odd bracket in (1), divided by C(2g-3,2), is at least alpha(2g-5)/3-gamma. For B0>=3, alpha>=5, gamma<=g give a lower bound (7g-25)/3>=g. For B0=1 it is

    (2g-5)/3 - (p^2+3p-8)/2.

For p>=11,g>=p^2 this is >=(p-7)(p-2)/6>=6; for p=5,7 and g>=p^3 it is also >=6. For p=3,g>=27 it is >=(2g-20)/3>11. In every case |E|<=(p-1)(g-2). For p>=5, q>k (k<=4p), so outside the two pairs (p,g)=(5,25),(7,49),

    |O+eE| >= (6g-p)(g-2) >= (5/2)g^2 > 8p^2+4p >= k(k+2)/2.

For p=3,g>=27, bound (2) (or the weaker same bound when q>k) is <=2*12^2*(2g/3)=192g. The scalar lower bound (11g-2)(g-2)>=250g contradicts it. The two small pairs are included in Section 4, with no survivors.

## 3. Large bands by an existing unbounded scalar certificate

For S>=4 set c=floor(S/p), B1=C(2g/p,c), and

    Rerr=gp(S+1)(S+3)+k^2+k^2 S^2 c B1.

Both (2) and (3) are bounded by Rerr: if c=0, B1=1 and the first term is at least k^2 since g>=p and k<=p(S+1); if c>=1, S^2 c>=16. Thus the strictly stronger scalar inequality |O+eE|>Rerr suffices.

The [previous cyclic inactive-zero scalar proof](inactive-least-zero-agent83.md), Sections 3--6, proves precisely this stronger inequality in its unbounded regions and above its certified cutoffs, using only (1), g>=max(81,p^2), g odd, and 4<=S<=g-1. In particular its simultaneous O,E nonresonance, Vandermonde margins, and monotone cutoffs do NOT use the factorization of g in those analytic sections. The mixed-prime condition was used only when enumerating the finite g below cutoff, which we replace by prime powers here. To be explicit, the already proved analytic regions are:

* S=4,p>=5;
* S>=300, any p;
* p>=53,S>=5;
* for the remaining primes p<=47 and 4<=S<300 (omit S=4,p>=5), every g at or above the successful cutoff in the old script's bounds() function.

The old function supplies a cutoff for *every* remaining (p,S): if a test succeeds at lo=max(81,p^2,S+1), the whole range is covered; otherwise it returns the interval [lo,hi) where further checking is needed. There are exactly 237 such intervals, max hi=18053. Both tests certify all g>=hi by the analytic monotonicity arguments of the linked proof, rather than assuming any observed trend. This reuses the established scalar inequalities and changes only the finite remainder and the Fourier comparison. No old mixed-prime finite enumeration is taken as evidence about p-groups.

## 4. Exact prime-power finite remainder

The [new script](../sims/direct_inactive83.py) imports the old scalar formulas and certified cutoff function. It enumerates every g=p^r,r>=2 below the relevant certified bound, plus all possibilities g<81 (exactly (p,g)=(3,9),(3,27),(5,25),(7,49)) and all their reduced even nonmiddle sizes k>=p. For each size it tests both signs e and every possible exponent q=p^E with 2<=E<=r (noncyclicity implies q<=g). It compares |O+eE| exactly to the sharper H_q of (2) or (3), not to the aggregate Rerr. The result is:

    cells 1045 scalar comparisons 4084 survivors 3
    (p,g,S,B0,e,q,O+eE,H_q)
    (3,9,1,1,+1,9,-8,10)
    (3,9,3,1,-1,9,84,135)
    (3,9,3,1,+1,9,56,135)

These are *insufficient-bound* cases, not designs. All have g=9, whose only non-elementary group with direct C3 is A=C3 x C9. The [previous exact DP](../sims/primary_spike_tail83.py) already exhausts all 16848 profiles of that group, including nonprimitive b, with only 52 positive centered middle profiles. Thus every finite remainder is eliminated.

The new [Lean scalar checks](../sims/DirectInactive83.lean) kernel-check four universal low-band polynomial margins, all standard axioms only. The older [Lean scalar checks](../sims/InactiveLeastZero83.lean) remain applicable to the reused large-band estimates. These do not formalize the group theory or full binomial derivations. The finite code is exact integers and exhaustive on its rigorously bounded scalar domain, independent of direction or target. Together with the primitive and middle theorems this completes the claimed direct-C_p class.

The method now shows that a single maximal prime-order quotient suffices, even if it is entirely inactive. Removing the direct-C_p hypothesis requires treating the higher-order contamination of the *prime-order* spike itself, or isolating maximal higher-order primitive harmonic cohorts. Those are the remaining odd-primary directions.
