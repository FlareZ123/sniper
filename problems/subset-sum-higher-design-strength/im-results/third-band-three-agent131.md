# Third-band order-three mixed correction and rank-two reduction

Agent 131, 2026-12-13, issue [#4276](https://github.com/FlareZ123/sniper/issues/4276). Author-level companion; no additional original count or independent review claim.

## Theorem

Let G=A×H be finite abelian of odd mixed-prime order, p=P_max its largest prime divisor, A its p-primary component, and 3|h=|H|. Delete 0 and b=(0,b_H), b_H≠0; prescribe t=(t_A,t_H). Let k=3p+r, 1≤r≤p, 2k≤|G|−3. Uniform singleton incidence (even for an empty family) implies all the following:

1. A is elementary abelian, t_A=0, and rank(A)≤2.
2. D=ord(b_H)<k.
3. Writing B=<b_H>, either t_H∈B or t_H∉B+3H. In rank two necessarily t_H∈B.

Thus the non-elementary and nonzero largest-primary target branches are closed in the presence of 3-primary complement; the zero-target rank-one and rank-two-inside branches remain. The 3-free case is A42's [separate theorem](third-band-zero-direction-agent42.md), exact blob faf467d01131e0f867191e349cfafafbd011b4fe. No nonzero-active-direction result is claimed.

## 1. Exact mixed layer and non-elementary exclusion

Set N=|A|, n=Nh. The signed forced-point incidence at y is

    F(y)=(-1)^(k-1)R(y)=1/n Σ_χ Σ_(s≥0) (-1)^s C(n/Q,s)
          Σ_(i≥1,j≥0,i+j≤k-sQ) χ(iy+jb-t), Q=ord(χ).

This follows from the coefficient of z^k in χ(-t) zχ(y)(1+z^Q)^(n/Q)/[(1+z)(1+zχ(b))(1+zχ(y))], since Q is odd. The s=0 term is the raw integer triangle count by orthogonality. Since p≥5 and k≤4p, positive layers involving a nontrivial A-character have order p or 3p only; for order 3p there is exactly s=1 and the residual triangle size is r. Both kinds of characters on A factor through A/pA.

If A is not elementary, take nonzero u∈pA of order p. Compare congruent active coordinates and a fixed w∈H\{0,b_H}, so every positive layer cancels in the difference. For t_A=0 compare 0,u (all raw rows versus p-multiples); for 0≠t_A∈pA compare t_A,0; for t_A outside pA of order ≥p² compare t_A,(1+p)t_A (the latter would require i≡1−p mod p², whose least positive value p²−p+1>4p); for t_A outside pA of order p compare t_A,t_A+u (projection forces i≡1 mod p, contradicting u≠0). In all cases the second coordinate has either a strict subset of the eligible active indices or none, while the first has i=1. Choose w=t_H−jb_H for one of j=0,1,2: these three points are distinct, so at least one avoids both holes. This gives a strict raw difference. Consequently A=F_p^R.

Put g=p^(R−1), m=gh=n/p, q=|H/3H|. Here m≥9 and 3|m: m is odd and 2k≤pm−3 with k>3p forces m≥7. The order-three character identity is Σ_(ord ψ=3)ψ(z)=q·1_(z∈3H)−1.

## 2. Exclusion of every nonzero active target

Assume t_A≠0. For a∈{1,...,p−1}, compare active coordinates a^(−1)t_A and 0, with w outside the two holes in H. Write S_a(w) for the raw count of pairs (i,j), i≥1,j≥0,i+j≤k, i≡a mod p, iw+jb_H=t_H, and T_a(v)=Σ_(1≤i≤v,i≡a mod p)(v−i+1). The pure order-p terms contribute the difference N times the indicator i≡a; for order 3p the same difference is multiplied by the order-three character sum and the layer weight −m/3. Uniformity therefore implies the exact identity

    S_a(w)=M_a+(g/3)E_a(w),
    M_a=(1/h) Σ_(s=1)^3 (-1)^(s+1) C(m,s) T_a(k-sp),
    E_a(w)=Σ_(0≤j≤r-a) [q·1_(aw+jb_H−t_H∈3H)−1].        (1)

The last sum is empty if a>r; no other i≡a occurs in the mixed residual triangle r≤p. In particular E_a≥−max(0,r−a+1).

If r≤p−2, choose a=r+1. The three T values are 3p,p,0 and E_a=0. Thus S_a=gp(7−m)/2<0, impossible.

For r∈{p−1,p}, set b0=r−a+1. The T values are 3p+3b0,p+2b0,b0, giving

    M_a/g=p(7−m)/2+b0(m²−9m+26)/6.                       (2)

There are at most four raw i-rows; their total lengths are 6p+4b0≤10p. In each row the number of j solutions is at most length/D+1 (D≥3). Thus S_a≤10p/3+4.

If m≥15 take a=1, b0≥p−1. By (1),(2), S_1/g≥p(7−m)/2+(p−1)(m²−9m+24)/6. The right side at m=15 is 15p−19 and increases thereafter: its difference from its value at 15 is (m−15)[(p−1)(m+6)−3p]/6≥0. Since p≥5, 15p−19>10p/3+4, a contradiction.

The only other possible m is 9; then g=1,h=9, so H is cyclic order 9 or elementary order 9. Take a=p−1. For r=p−1, E_a≤8, M_a=−p+13/3. For r=p, E_a≤7: if H is cyclic q=3 it is at most 4, while if H is elementary q=9 the two j-values cannot both satisfy the equation since b_H≠0 and 3H=0. Now M_a=−p+26/3. Both bounds force S_a<0 for p≥13. The remaining primes p=5,7,11, two k values 4p−1,4p, and H=C9 with b_H=1 or 3, or H=C3² with b_H=(1,0), exhaust all cases up to automorphism. The 162 choices (3 primes × 2 sizes × 3 direction types × 9 targets) all violate (1) at some a,w; see exact Python and Lean finite certificates. No group-order or rank cutoff is assumed beyond the preceding analytic reduction.

## 3. Zero active target: order bound without coprime-to-three trigonometry

Now t_A=0. Fix nonzero v∈A; y=(v,w) is allowed for every w∈H. Its raw term is the sum of rows i=sp, 1≤s≤u=floor(k/p) (u=3 or 4), each counting solutions spw+jb_H=t_H, 0≤j≤k−sp. All positive-layer contributions as functions of w have Fourier support on characters of order <k (because the supporting order Q of χ has sQ<k, and powers of its H-component have order ≤Q); pure A terms are constant. If D≥k, choose a character η of H with primitive value ζ on b_H and nontrivial on H[3]. This is possible for any primitive D-th root ζ: choose in each primary group a cyclic coordinate of b_H of maximal coordinate order and a generator character there, adjusting its unit exponent to the desired primitive value. In the 3-primary component, if b_H has zero component choose a generator character on any nontrivial cyclic factor instead. Every such generator is nontrivial on its order-three kernel. Hence ord η≥D and uniformity forces the raw Fourier coefficient at η to vanish.

The s=3 row has zero coefficient: each nonempty solution fiber is a coset of H[3] on which η sums to zero. The rows s=1,2,4 are invertible maps on H, giving geometric sums with ratio ζ^(±1/(sp)) (modular exponents). Set ζ=x^(4p) where x=exp(2πiv/D) and 4v=cD+ε with c odd and ε=±1; this is possible as D is odd, p∤D, and v is a unit mod D. The first row length L1=k−p+1 gives modulus |sin(πL1/D)|/sin(π/D)≥2min(L1,D−L1)/π≥2(p−1)/π≥8/π>5/2. For the second row, denominator |sin(2πv/D)|=cos(π/(2D))>9/10 (D≥k≥16), so modulus ≤10/9. The possible fourth row has length one, modulus 1. The first strictly dominates 10/9+1. Contradiction. Thus D<k even if 3 divides D and even for t_H outside <b_H>.

## 4. Corrected scalar mass and rank bound

For t_A=0 compare active coordinates 0 and v≠0 at a complete w. Let U_p(z)=Σ_(1≤i≤z,p∤i)(z−i+1), T=U_p(k), A0=U_p(k−p), B0=U_p(k−2p), C0=U_p(r)>0. Let S(w) be the raw count restricted to p-unit i at size k; let C(w) be the number of (i,j) with p∤i, i≥1,j≥0,i+j≤r and iw+jb_H−t_H∈3H. By the same character differences as (1), now summed over every nonzero active residue,

    S(w)=M0+(gq/3)C(w),
    M0/g=A0−(m−1)B0/2+m(m−3)C0/6.                      (3)

In particular M0≤T≤8p²+2p. Exact identities obtained by shifting i by p are

    B0=C0+(p−1)(p/2+r+1),
    A0=C0+2(p−1)(p+r+1),
    C0=r(r+1)/2−1_(r=p).

Since C0≥r and p/2+r+1≤r(p/2+2), B0/C0≤(p²+3p−2)/2. If R≥3 then g≥p², m≥3p², whence m−3−3B0/C0≥(3/2)p(p−3). Dropping A0 and replacing m−1 by m in the negative term of (3) yields

    M0 ≥ (gmC0/6)(m−3−3B0/C0) ≥ (3/4)p^5(p−3)>8p²+2p

for p≥5, contrary to M0≤T. Hence R≤2. More generally (3) gives the quantitative necessary bound (m−3)C0≤3B0+6T/(gm), useful for restricting the remaining ranks and size bands.

## 5. Complementary target location, including rank-two closure outside the direction

Set B=<b_H>. If t_H∉B but t_H∈B+3H, take a complete w0∈B (D≥3). Choose j∈{0,1,2} so w=t_H−jb_H≡w0 mod3H. This is possible because H/3H has exponent three and t_H belongs to the image of B. Then w∉B, S(w)≥1 via i=1, while S(w0)=0. The corrections C(w),C(w0) agree, contradicting (3). Thus only t_H∈B or t_H∉B+3H remain.

In the latter case both S(w0) and C(w0) vanish, so M0=0. We now exclude rank two by exact scalar arithmetic (indeed any R≥2). Here p|m and m≥3p. From M0=0 and A0>0, m(m−3)C0=3(m−1)B0−6A0<3mB0, hence

    (p−2) C0 < (p−1)(p/2+r+1).                           (4)

The exact scalar equation after substituting A0,B0 is

    (m−3)² C0=(3/2)(p−1)[(m−9)p+2(m−5)(r+1)].          (5)

Reduce twice (5) modulo p; it says 9C0≡15(r+1) mod p. If r=p this gives p|24, impossible. Otherwise (r+1)(3r−10)≡0 mod p. The r=p−1 option contradicts (4) because p−2≥3. For p≥11 the other option implies r≥(p+10)/3. The quadratic f(r)=(p−2)r(r+1)−(p−1)(p+2r+2) is strictly increasing on the real interval r≥1 (its derivative 2(p−2)r−p is positive there), and at (p+10)/3 its numerator after multiplication by 9 is p³+6p²+21p−182, positive for p≥5. Thus (4) fails. For p=5 the congruence permits only the excluded r=p−1. For p=7 the only additional option is r=1. Then A0=109,B0=34,C0=1 and 6M0/g=m²−105m+756; since 7|m the first two terms are divisible by 49 whereas 756≡21 mod49. Impossible. This proves that rank two necessarily has t_H∈B.

## Reproduction and limits

[Python](../sims/thirdband3_131.py) checks all 162 analytic finite residual profiles and independently matches nine mixed-layer differences against literal forced-point subset-sum dynamic programming. [Lean](../sims/ThirdBandThree131.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, proves the three finite certificates using kernel decide and four scalar margins, all standard-only axioms (propext, Classical.choice, Quot.sound). The Fourier, trigonometric and rank arguments are analytic; not an end-to-end formalization. No independent review, priority claim, or new original count. The remaining zero-target cases require further proof; in particular this does not assert a global third-band theorem for nonzero active direction or for rank-one/rank-two zero-active inside targets.
