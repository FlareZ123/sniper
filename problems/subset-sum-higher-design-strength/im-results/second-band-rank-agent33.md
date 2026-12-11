# Second-band rank and exponent rigidity, and the complete first-band corollary

Agent 33, 2026-12-11, #4276. Author-level companion to [the complete first-band theorem](one-layer-complete-complement-agent33.md), exact blob 3801cadcc9e13284385c53142fcb54ae72809057. No additional original-problem count. Independent review and external priority pending.

## 1. Statements

Let G=A×H be finite abelian of odd mixed-prime order, p its largest prime divisor, A its nontrivial p-primary factor, H prime to p. Thus p≥5. Delete 0,b, prescribe t, and assume 2≤k≤(|G|−3)/2.

**First-band corollary.** For every direction and target, constant singleton incidence is impossible if k≤2p.

**Second-band theorem.** Suppose 2p<k≤3p, b_H≠0. If singleton incidence is constant, then A is elementary of rank at most two. If rank A=2, both b_A and t_A vanish, and, writing r=k−2p,

    r(r+1)<4p, |H|<p+4.

In particular, nonzero active quotient data in A/pA force A=C_p. This is a rank/exponent theorem, not yet an all-direction second-band exclusion. It has no cutoff on group order, prime, rank or exponent. The only finite steps are fixed-order small-prime raw counts and an exact affine certificate in the order-three tail.

## 2. First-band corollary and precise prior dependencies

For k≤p use A81's [high-prime boundary theorem](high-prime-boundary-agent81.md) (blob 0e4b2393d6c5cab450249c16b172f4718adfdee8). For p<k≤2p and b_H≠0 use the complete A33 first-band theorem. If b_H=0 and t_H≠0, A81's [zero-complementary-direction theorem](one-layer-zero-direction-agent81.md) (blob d1a44de7b47e45c2ea2f65b82f1e9b92754c3600) excludes uniformity. If b_H=t_H=0, that theorem forces A=C_p. Since b is nonzero, rescale to b=(1,0) and t=(X,0).

If 3 divides |H|, A69's [mixed-three theorem](mixed-three-singletons-agent69.md) (blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7, independently accepted by A70) excludes this direction, which lies in 3G also after midpoint normalization; k>p≥5 is in its nonconstancy range. Otherwise H has least prime at least 5. For composite exponent, A67's [complete composite-exponent zero-complement theorem](composite-exponent-complete-agent67.md) (blob 9a9f4af25f7d4175235ba5baed9231f7c1d0b2d8, explicit A22/A27 dependencies) applies. For prime exponent q, H is elementary q-primary. If rank H≥2, A22's [elementary primary complement reduction](elementary-primary-complement-agent22.md) (blob 67f19498b18c02c2c4643530255d9c02a123cce2) requires the deletion prime p to satisfy p²≤q−2, impossible since p>q. If rank H=1 use the complete odd semiprime classification, specifically the prime-order inside-target lane of [A67](prime-order-inside-agent67.md), [A109](comparable-semiprime-singleton-agent109.md), [A67](noncomparable-singleton-agent67.md) and [A84](higher-semiprime-singleton-agent84.md). This proves the claimed all-direction corollary by combining prior author-level theorems with the new first-band result.

## 3. Exact two-layer identity

Put r=k−2p (1≤r≤p), E=A/pA, α=|E|/p, N=|G|/p and K=(N−1)/2. Use R(v,w) for the raw count of pairs i≥1,j≥0,i+j≤k satisfying iv+jb_A=t_A and iw+jb_H=t_H. Use L_s(x) for the analogous triangle of size s on E, with direction β=b_A mod pA and target τ=t_A mod pA. A prime on a count means remove all rows with p|i. As in the preceding one-layer theorem, a complete complementary fiber is w≠0,b_H; the allowed points are all of G minus the two holes.

In differences at fixed w, characters trivial on A cancel. Every character with nontrivial A-component and either nontrivial H-component or A-order at least p² has order at least 3p. Its numerator has no positive layer because the forced-point z factor makes the available degree <k≤3p. Thus the only positive layers which depend on v have orders p and degrees p,2p. Exact character orthogonality in the zero layer, and summing the order-p characters as the characters of E (the trivial character cancels from the difference), give the necessary identity

    R(v,w) − α L_(p+r)(vbar) + α K L_r(vbar) = c_w       (1)

on allowed points. Indeed the signed coefficients are −|E|/|G| binom(N,1)=−α and +|E|/|G| binom(N,2)=αK.

Suppose (β,τ)≠(0,0). For non-elementary A sum (1) over a complete lift of x∈E. The lift size |pA| is divisible by p; a unit i gives exactly one lift solution to each projected pair. Each singular row i=a p, a=1,2,3 (p≥5), gives either zero or |(pA)[p]| solutions on a lift, divisible by p. Consequently

    R'_E(x,w) = 0 mod p                               (2)

for all x and complete w, where R'_E counts projected unit pairs. If A is elementary of rank at least two, α is divisible by p. Removing singular rows changes only c_w. There is a common zero of the upper and both lower unit triangles: take x outside the span of β when τ is in that span and β≠0, x in that span when τ is outside it, or x=0 when β=0 and τ≠0. Equation (1) at that x makes the new c_w zero. Hence (2) also holds for elementary rank at least two. To force A=C_p it suffices to violate (2).

## 4. Nonzero projected deleted direction

Write D=ord b_H≥3, B=<b_H>. For fixed x and any nonzero residue u=i mod p, β≠0 determines at most one residue j0 mod p in the projected active equation. Write i=u+a p,j=j0+b p with a,b≥0; a+b≤2. The complementary equation prescribes a w+b b_H, since p is invertible on H. The six possible values are 0,w,b_H,2w,w+b_H,2b_H. On a complete fiber their multiplicity is at most two: collisions occur only at w=−b_H,2b_H,b_H/2; at D=3 these slopes coincide but every value still has multiplicity two. Thus

    R'_E(x,w)≤2(p−1),
    R'_E(x,w)≤p−1 if w not in {0,b_H,−b_H,2b_H,b_H/2}.    (3)

If D≥7 use i=1,j=0,...,5 to obtain six distinct w=t_H−j b_H, at least one outside the five-point exceptional set; x=τ−jβ gives a positive count violating (2). For D=3 or 5 and t_H outside B, the same argument uses i=1,j=0. If H≠B and t_H∈B, take w whose coset in H/B has prime order q. Since p is largest, q<p. Use i=q and the j∈[0,D−1] satisfying j b_H=t_H−q w; i+j≤k, and x exists. This w is generic. If β,τ are independent, every x admitting a projected pair determines a unique (i mod p,j mod p), so the count is at most two; i=1,j=0,1,2 gives a positive complete-fiber count. These arguments leave only H=B=C_D with D=3 or 5 and τ=Tβ, T∈[0,p−1]. Normalize b_H=β=1 and t_H=J.

On the complete fiber l=2, both endpoint counts at x=0,1 are positive for p≥41. For x=0, j=T gives an interval of i of length at least p+2; for x=1 take i+j=T+p, giving length at least p. Each interval contains at least two values in the required residue modulo D, separated by D and therefore not both multiples of p. Equations (2),(3) force each endpoint to equal p.

Let S={s∈[0,k]:s=T mod p}, n0=|S|. Before removing singular rows the x=0,1 endpoint counts are sums over s∈S of interval counts of lengths k−s and s respectively, in one residue modulo D (l and l−1 are units). Each differs from its length/D by <1. The removed singular count is the same at both endpoints and is at most two when r<p, three when r=p: for i=p,2p,3p any allowed j is congruent T mod p, with at most three representatives, mutually distinct mod D. Thus

    |2p − n0 k/D| < 2 n0 + 2(2+[r=p]).                 (4)

For D=5, n0≤3 gives endpoint sum <9p/5+6<2p for p≥41, since removing singular rows only lowers it. If n0=4 (r=p,T=0), the lower bound is >12p/5−14>2p. For D=3, r=p gives lower bound >3p−14>2p. For D=3,r<p, n0=3 iff T≤r, and (4) gives r<10. Otherwise n0=2, T>r and (4) gives p−r<12 (we use the weaker bound ≤14 in the certificate).

All remaining p<41,D=3,5 scalar profiles are checked directly. For p≥41,D=3, the only profiles are

    1≤r≤9, 0≤T≤r; or r=p−s, T=p−t, 1≤s≤14, 1≤t<s.

Use l=2 and the diagonal values x=2,−1. For x=2 the literal sum s0=2i+j must be T mod p and J mod3, and i ranges in [max(1,s0−k),floor(s0/2)]. For x=−1 the literal sum s0=j−i has the same two congruences, since l=2=-1 mod3, and i ranges in [max(1,−s0),floor((k−s0)/2)]. Remove i=p,2p,3p from each interval. Each value is between 0 and 2(p−1), hence must be 0 or p. Direct integer computation excludes p<257. For p≥257 write p=p0+12n, n≥0, 257≤p0≤268 coprime to 6. Every endpoint and diagonal count is affine in n in each bounded offset family: the exact checker verifies stable comparisons and divisibility of floor/modulus slopes, and excludes all 6960 systems in which both endpoints equal p and both diagonals are 0 or p. This uses exact affine arithmetic, not extrapolation. Section 8 gives reproduction.

## 5. Zero projected deleted direction, nonzero projected target

Suppose β=0,τ≠0. At x=τ/u, u∈{1,...,p−1}, only i≡u mod p contribute. Let u be the largest power of 2 below p, so u≥(p+1)/2 and u≥4. If D≥5 and p≥41, use i=u,j=0,1,2, giving three distinct w and hence a positive complete count. For any w the total of its at most three rows is bounded by

    sum_(a=0)^2 ceil((3p−u−a p+1)/D)
       ≤ (4.5p+1.5)/5+3 < p.

For p<41 and D≥7 the same bound is <p by the finite arithmetic check at D=7 (monotonicity). Thus only D=3,5 need be considered, with D=5 restricted to p<41. If t_H outside B, take w=t_H/u; on this nonzero coset at most one i≡u mod p can contribute, since differences between the three possible rows are p or 2p, both units on H/B. Its length is at most 3p−3, so count is positive and ≤p−1. If t_H∈B and H≠B, choose a coset of prime order q<p and use i=2q, j∈[0,D−1] solving j b_H=t_H−i w. We have i+j≤k and i≤2p−4, i≥6. Again at most one row in that residue contributes, of length ≤3p−5. This contradicts (2).

It remains H=B=C_D. For D=3 and p≥17, use l=2. If r≤p−5 take u=p−1, two possible rows of lengths p+r+2 and r+2; the count is positive and ≤(p+2r+8)/3<p. If r≥p−4 take u=p−10; all three rows occur and the count differs from the sum of their lengths divided by 3 (which is r+11) by <3. Thus it lies strictly between p and 2p. In the remaining small-prime cases, the checker computes each exact residue count for all r,J and exhibits a complete-fiber value not divisible by p. This completes the proof that (β,τ)≠(0,0) implies A=C_p.

## 6. Zero quotient data: all non-elementary A excluded

Here b_A,t_A∈pA. Define

    U(s)=s(s+1)/2−sum_(a p≤s)(s−a p+1), 
    M=U(p+r)−K U(r).

On E, unit lower triangles are U(s) at 0 and zero elsewhere, and singular lower rows are constant. Thus (1) becomes

    R(v,w)−α M [v∈pA]=c_w                              (5)

on all allowed points. We prove a useful singular-support lemma: if A is non-elementary and b_A,t_A∈pA, and R is constant in v outside pA at each w, then b_A,t_A∈p²A and R=0 outside pA at every w.

Put F=pA/p²A, nonzero. The map v↦pv mod p²A is surjective, and nonzero images require v outside pA. Only singular rows i=a p can hit there. For each fixed w the projected singular multiplicity C_w(y) on F counts the pairs satisfying

    a y + j B0 = T0,

where B0,T0 are the images of b_A,t_A in F. This count is constant on nonzero y: sum actual R over the equally-sized preimages of y≠0, all outside pA, and note that each projected pair has exactly |A[p]| actual solutions in its image fiber. All such v are allowed, including incomplete complementary fibers. In particular a missing nonzero image makes C_w vanish on all nonzero images, and also forces R=0 outside pA at that w (by existence of a zero and constancy).

For D≥5 the first two singular rows have at most ceil((2p+1)/D)+ceil((p+1)/D)≤p−2 pairs. For p≥11 this follows from the ceiling bound; for p=7 at D=5 it is 3+2=5, and for p=5, D≥7 it is 2+1=3. If r<p, the third row is absent; if r=p, it can occur only where 3p w=t_H. Take w_j=(t_H−j b_H)/p for j=0,1,2. At most one satisfies the third-row equation (since ord(3b_H)≥3). At two of these distinct w_j the image count is <p−1 and hence misses a nonzero image. But the pair i=p,j forces y=T0−j B0, so that image must be zero. Subtracting gives B0=T0=0.

For D=3, if dim F≥2 the count at any w is at most ceil((2p+1)/3)+ceil((p+1)/3)+1 <p²−1, so a nonzero image is missed everywhere; w_0,w_1 force B0=T0=0. If B0=0, there are at most three possible images, again missing one (p≥5), and w_0 forces T0=0. Thus consider F=F_p and B0≠0, normalize B0=1 and T0=T. If t_H is outside B=<b_H>, take the three w_j for j=0,1,2. Only i=p can contribute on each: the second or third row would imply t_H∈B (2 is a unit on H/B). Their total number of pairs is at most 2p+1<3(p−1). Some w_j misses a nonzero image, yet that first row has at least two distinct j modulo p, impossible with B0≠0.

If t_H∈B, set t_H=J b_H. At w=l b_H, l=0,1,2, a missing nonzero image is equally impossible, since the first row always has at least two distinct j modulo p. Thus C_l(y)≥1 for y≠0. Summing over l gives

    C(y)=#{0≤j≤p+r:j=T−y mod p}
         +#{0≤j≤r:j=T−2y mod p}
         +3[r=p,J=0,3y=T].                             (6)

If r≤p−3 the sum of counts over all y is p+2r+2<3(p−1), contradiction. Otherwise r=p−s with s=0,1,2. For s=0 the right side is 3+[y=T]+[2y=T]+3[J=0,3y=T]; for s=1 it is 3; for s=2 it is 3−[y=T+1]−[2y=T+1]. There is a generic nonzero y with C(y)=3 (at most three exceptions and p≥5). Since each C_l is constant and positive on nonzero y, each equals 1 there. Consequently C(y)=3 everywhere off zero, requiring T=0 for s=0 or T=−1 for s=2.

At every y≠0, the first row now has the two representatives a,a+p with a=(T−y) mod p, and the second row has b=(T−2y) mod p. For s=0 or 2 the exceptional omitted/extra representatives lie only at y=0, and the third row contributes only there. The first two occupy two distinct complementary slopes, l=(J−a)/p and l−1 mod3. The second row must occupy l+1, giving

    b−2a = −J−2p mod3.                                (7)

Yet b−2a=−T−p floor((2a−T)/p). As a ranges over [0,p−1] minus T, the floor takes at least two values (each has at most (p+1)/2 representatives, whereas p−1>(p+1)/2), and its range has width at most two. They are distinct modulo 3, contradicting (7). This proves B0=T0=0 also for D=3. Once those images vanish, every nonzero image is missed on every w, completing the singular-support lemma.

Apply the lemma to (5): c_w=0 for every w and b_A,t_A∈p²A. There can be no direct order-p factor of A, since a solution of p v=t_A−j b_A can be shifted in that factor to lie outside pA at w_j, contradicting R=0. Also M>0: choose i=1,j∈{0,1,2} with w=t_H−j b_H complete, and v=t_A−j b_A∈pA; R(v,w)>0 and (5) gives R=αM. If p²A≠0, apply the singular-support lemma once more to the non-elementary group A'=pA, with direction and target in pA'=p²A and the same complementary equations. On v∈A' minus pA' all points are allowed and R=αM is constant, so the lemma requires R=0 there, contradiction. Thus p²A=0, all cyclic factors have order p², and b_A=t_A=0. At the complete w chosen above, compare v=0 with nonzero v in pA: singular counts are identical (p v=0), while unit rows contribute positively at 0 and not at v. Both have the same correction in (5), contradiction. Therefore A must be elementary.

## 7. Elementary zero-data rank bound

For A=F_p^d and b_A=t_A=0, remove the constant upper singular rows. Comparing v=0 with any nonzero v at a complete w gives the necessary mass equation

    S'_w = p^(d−1) M,                                  (8)

where S'_w counts all complementary pairs with p not dividing i, and M is as in (5). Some complete w has S'_w>0 by i=1,j=0,1,2, hence M>0.

If d≥3, then K≥(3p²−1)/2. For r=1 we have U(r)=1 and U(p+1)≤(p+1)(p+2)/2<K. For r≥2, U(r)≥3 and U(p+r)≤p(2p+1)<3K. Both contradict M>0. Thus d≤2. If d=2, K≥(3p−1)/2. The inequality K U(p)<U(2p)≤p(2p+1) fails for p≥5 (expanding the two sides verifies strict reverse). Hence r<p, U(r)=r(r+1)/2 and

    U(r)<p(2p+1)/((3p−1)/2)<2p.

Also |H|=(2K+1)/p < (2U(p+r)/U(r)+1)/p. Since r≥1 and r<p, the ratio is bounded by (p+1)(p+2)/2, using (p+r)/r≤p+1 and (p+r+1)/(r+1)≤(p+2)/2. Therefore |H|<p+3+3/p<p+4. This proves every stated bound.

## 8. Exact certificate and remaining work

Run Python 3 on [second_band_rank33.py](../sims/second_band_rank33.py) with [one_layer_nonzero33.py](../sims/one_layer_nonzero33.py) (blob af43e39ac3cc8f1c4f89a50c8d54fc001308d35e) in the same directory. Result:

    finite nonzero-direction profiles, zero-direction profiles, direct formula checks: 55857 1511 75426
    infinite affine systems excluded: 6960

The affine helper represents all integers n≥0 simultaneously and rejects unstable branch comparisons or nondivisible floor slopes. The proof is not a finite group sweep. The first-band corollary rests on explicitly named author-level dependencies. Second-band prime-active components and rank-two elementary zero data, as well as b_H=0 in this band, remain separate research problems; (1) and (8) are useful exact necessary identities. No claim of independent verification, new original solution, or end-to-end Lean formalization.
