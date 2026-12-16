# Uniform interior 3-adic digit-lift singleton obstruction (A69)

2026-12-10, #4276. Continues [mixed-three-singletons-agent69.md](mixed-three-singletons-agent69.md). This is a new unbounded-prime-power exclusion, not a counted original problem or independent review.

## Theorem

Suppose G=C_(3^A)×H, where 1<|H| is odd and coprime to 3, and the deleted midpoint direction a is primitive in the 3-primary factor. Let k be reduced, 2≤k≤(n−3)/2, and x the midpoint target. Let q=3^j, 2≤j≤A, h=q/3. Assume k≡−1 mod h and x∈hG. Write k=q s+r. If s≥2 and r∈{h−1,2h−1}, then singleton incidences are nonconstant, for all x and foreign directions. This covers the first two lifted size classes at every successive 3-power, even when q itself is arbitrarily large.

For q=9 we additionally exclude r=8 and x∉9G for s≥2. Thus for A≥2 and reduced k≥20 in the rank-one order-three resonance, the only surviving modulo-nine case is k≡−1 mod9 and x∈9G. Higher interior lifts are now excluded by the first statement whenever floor(k/q)≥2. The small quotients s=0,1 and higher outer target-digit lifts are not claimed solved.

## 1. Interior cyclotomic extraction

Use the extended Fourier S(α) from the previous note, and shift holes to 0,b=2a and target t=x+ka. Normalize b's 3-primary coordinate to 1 by a unit automorphism. Write P=3^A, n=q m, m odd ≥5, F=P/q a power of 3, H of order m/F. Since k≡−1 mod h and x∈hG, t3≡(h−1)/2 mod h. Thus
 t3=((2ℓ+1+6z)h−1)/2, 0≤ℓ≤2, 0≤z<F.
Take η of order q with η(b)=ζ_q. Under uniformity S(η)/n=c0+c1 ζ_q for rational c0,c1 (the extended counts are integers by group-ring orthogonality). A polynomial of degree <q in ζ_q is reduced to the basis of powers 0..2h−1 by subtracting coefficients at the corresponding lift in [2h,3h). In particular all coefficients at e not 0,1 must vanish.

Set e0=(h+1)/2, e1=(3h+1)/2, e2=(5h+1)/2. These are three lifts of one residue mod h, all ≡2 mod3. Uniformity forces both differences C(e0)−C(e2), C(e1)−C(e2) to vanish, where C is the unreduced coefficient vector of S(η)/n, ignoring a common sign.

For order-Q terms supporting η we have Q=q f d, f=3^a≤F and d|exp H; the possible forced indices are i=f d u, 1≤u<q, 3∤u. The 3-primary part of χ has order f q, and its coefficient v in that cyclic dual satisfies v d u≡−1 modq. There are f lifts v, and summing them in χ(jb−t) yields zero unless j≡t3 mod f; then the phase in ζ_q is v(j−t3)/f. Consequently the raw coefficient at e has the exact restriction
 j≡t3−i e mod f q.
The foreign exact-order-d sum is the integer Ramanujan weight
 R_d(jb_H−t_H)=Σ_(D|d) μ(d/D)|H[D]| 1_(jb_H−t_H∈D H).

For all Q here χ(b)≠1 (its 3-part is primitive). Dividing the two distinct linear factors in 1+z^Q gives a quotient of degree Q−2 with coefficient (-1)^v Σ_(j=0)^v χ(b)^j; at v=Q−1 the same sum is zero. Set D0=k−i=Q L+v, D0≥0, 0≤v<Q. The contribution divided by n is therefore, apart from the common sign (-1)^(k−1),
 (-1)^L binom(n/Q−2,L) f Σ_(0≤j≤v, j≡t3−ie mod f q) R_d(jb_H−t_H).
If n/Q=1 use the same expression with binomial 1 and L=0: then k<Q/2 and direct geometric expansion applies. No bound or approximation is used in this formula.

## 2. A nonzero leading digit coefficient

Write k=q s+r, A0=binom(m−2,s), B0=binom(m−2,s−1). For Q=q the coefficient is, up to common sign, A0 P_r(e)−B0 W_r(e), where
 P_r(e)=#{1≤i≤r,3∤i : (t3−ie modq)≤r−i},
 W_r(e)=#{r<i<q,3∤i : (t3−ie modq)≤q+r−i}.
For e≡2 mod3, P+W is independent of e. Indeed set a_i=(t3−ie modq), b_i=(r−i modq). The indicator a_i≤b_i equals 1+(b_i−a_i−(b_i−a_i modq))/q. Since e and e−1 are both units modulo q, the three residue sums over unit i are independent of e. Thus each extracted low coefficient difference is (A0+B0) times the corresponding difference of P.

First r=h−1. For e_c=(c h+1)/2 with c=1,3,5, the triangle condition is
 i+2j+c h i ≡(2ℓ+1)h−1 mod 3h.
Here i+2j is between 1 and 2h−3, so congruence mod h forces i+2j=h−1. In particular i is even, 1≤i≤h−1. The remaining condition is c i≡2ℓ mod3. There are (h+3)/6 even i≡2 mod3 and (h−3)/6 even i≡1 mod3. Thus, writing V=(h−3)/6, U=(h+3)/6, the three P values at e0,e1,e2 are:
 ℓ=0: (0,h/3,0);
 ℓ=1: (U,0,V);
 ℓ=2: (V,0,U).
In each row at least one of the two differences has magnitude ≥h/9=q/27 (for h=3 use U−V=1; for h≥9 use V≥h/9). For r=2h−1 the high triangle complements and reverses to the preceding low triangle: set i'=q−i, j'=q−1−j in the missing interval, giving W_r(e)=constant−P_(h−1,−1−t3)(e), since i'=h is not a unit. The target lift changes ℓ to 2−ℓ. Since P+W is constant across the three half-lifts, the same lower bound applies.

Therefore one interior coefficient has low magnitude ≥(q/27)(A0+B0).

## 3. Uniform bound on the higher coefficient error

For fixed Q=q f d, i=f d u, the two j-progressions at two half-lifts have common step f q and lie in the same interval [0,v] of length ≤Q. Their lengths differ by at most one. For each divisor D|d, either the equation jb_H=t_H mod D H is insoluble, or its solutions form one residue class modulo the order of b_H in H/D H, which divides D. Since gcd(f q,d)=1, each j-progression intersects this class in a count differing from the other progression by at most one: among intervals of consecutive indices of lengths N,N+1 the counts in any residue class lie between floor(N/L) and ceil((N+1)/L), whose difference is ≤1. Thus the difference of the two Ramanujan-weighted sums is bounded by
 M(d)=Σ_(D|d) |μ(d/D)| |H[D]|.
This sharper bound avoids a factor d. A crude bound is also 2d A(d), with A(d) the number of exact-order-d foreign characters.

Let U0=binom(floor(m/3),floor(s/3)). For Q>q we have f d≥3, so its binomial factor is bounded by U0, using the same middle-row monotonicity as in the earlier note. The number of supporting u is ≤min(2q/3,k/(f d)). Therefore the total higher difference Jc is bounded both by
 2 q m² U0, and 2 k m U0 < 2 q(s+1)m U0.
Indeed Σ_f f <3F/2 and Σ_d d A(d)≤|H|², while #(f)≤F and Σ_d A(d)=|H|. For R=m−2−floor(m/3), T=s−floor(s/3), Vandermonde gives A0/U0≥binom(R,T), T≤ceil(R/2).
* m≥256,s≥8: T≥6,R−5≥m/2, so binom(R,T)≥(m/2)^6/720>54m².
* m≥4096,2≤s≤7: T≥2,R−1≥3m/5, so binom(R,T)≥9m²/50>54·8m.
These strict inequalities prove the result in all unbounded m,s ranges, uniformly in q.

For the remaining m=5..4095 odd, H>1, s=2..(m−1)/2, omitting m≥256,s≥8, enumerate 19,335 (m,s) profiles and all primary group types for H. Use the sharper exact rational bound
 Jc/q ≤ Σ_(f,d:fd>1) min(2f/3,(s+1)/d) M(d) binom(m/(fd)−2,floor(s/(fd))),
with the binomial convention 1 at m/(fd)=1. Only nine actual group/size profiles fail (A0+B0)>27 Jc/q:
 (m,s,F,H)=(5,2,1,C5),(7,2,1,C7),(7,3,1,C7),(11,2,1,C11),(13,2,1,C13),(15,2,3,C5),(15,3,3,C5),(21,2,3,C7),(25,2,1,C5²).
The power q is STILL unbounded in these nine types. The next certificate treats all q symbolically, not by scanning a cutoff.

## 4. Exact quasi-linear coefficient certificate in the nine types

Write r=c h−1, c∈{1,2}, and k=(3s+c)h−1. Fix the finite parameters m,s,F,H,c,ℓ,z,b_H,t_H; complement bound requires 2(3s+c)<3m. In the exact coefficient formula in §1 choose e=e_ce, ce∈{1,3,5}. Split u into its four residues u0∈{1,2,4,5} mod6. Put v0=f d and B=3s+c−3v0 L, where L is the binomial shift, 0≤L≤floor(s/v0). From j≡t3−i e mod f q, multiplying by 2 and reducing the product involving h modulo 6fh gives
 2j=A h−1−v0 u,
 A≡2ℓ+1+6z−f(d ce u0 mod6) mod6f.
All admissible A are bounded independently of h: the inequalities 0≤j≤Dmod, 0≤Dmod<Q, 1≤u<q imply exactly
 Lb h ≤ v0 u ≤ Ub h−1,
 Lb=max(0,B−3v0), Ub=min(3v0,B,A,2B−A).
If Ub≤Lb there is no contribution. Otherwise A lies in [0,2B], and the number of possible u is exactly the difference of floors
 floor((Ub h−1−v0 u0)/(6v0))−floor((Lb h−1−v0 u0)/(6v0)).
The parity in 2j is automatic from the residue u0. Also j mod d=(A h−1)/2 mod d, independent of u, so its Ramanujan weight is fixed. Multiply the floor difference by f R_d(jb_H−t_H)(−1)^L binom(m/(fd)−2,L), with the usual m/(fd)=1 convention, and sum over f,d,L,u0,A. This computes each C(e) exactly, including Q=q.

Let M=6F exp(H). On each residue class h≡r0 mod M every foreign weight is fixed and every floor difference is affine in (h−r0)/M: replacing h by h+M changes it by (Ub−Lb)M/(6v0). The residues attained by h=3,9,27,... are precisely the finite orbit obtained by multiplication by 3 modulo M until repetition. For each residue evaluate the two extracted differences at r0 and r0+M (formal evaluations need not themselves be powers of 3). If their slopes both vanish, check the constant pair; otherwise solve the unique affine zero of one nonconstant difference, check the other, and check whether the resulting positive integer h is a power of 3. This is exhaustive at all powers, without any bound on j.

For the nine types, normalize foreign directions by independent coordinate units and permutations of equal cyclic primary factors, include the zero foreign direction, and enumerate every foreign target and all high digits z. The certificate checks 1,506 finite parameter profiles and 7,368 power-residue classes; zero simultaneous roots, zero identically-zero pairs. The exact floor formula was additionally cross-checked against direct u,j progression enumeration on seeded small parameters. This proves the main theorem.

## 5. Ninth-order outer target lift

For q=9,r=8, the center target t3 mod9 is 4. At t3 mod9=1 or7 the reduced order-nine coefficient vector is ±3 A0(1,−1,0,0,0,0). More generally the full-row P_(q−1) at outer target lift has reduced endpoint coefficient ±h: use the residue-sum identity from §2 at e=0 and 2h, where e−1 is a unit. We only claim the following quantitative all-m result for q=9 here.

For any polynomial c0+...+c5 ζ9^5, the mean square over its six conjugates is Σ_(i=0)^2(c_i²+c_(i+3)²−c_i c_(i+3)), at least 3/4 times any individual coefficient squared. For r=2,5 the half-lift signal yields a coefficient of magnitude ≥A0+B0; for r=8 outside center it is 3A0. Let L0=A0+B0 or 3A0 respectively. The higher absolute moment error J and maximal-order comparator K satisfy the same exact coefficient bound C_Q from the order-three note. Here higher Q≥27 and E≥45, with η indices i=Q/9 times u∈{1,2,4,5,7,8}. Uniformity is contradicted by 3L0²>4(J+2K)².

For m≥256,s≥8 use A0/U0≥(m/2)^6/720>2(9m)². For m≥4096, s=2 all higher residual degrees <Q, so J+2K≤234m+702<235m<A0/2. For s=3, k≤35 and J+2K<316m U0, A0/U0≥9m²/50>632m. For 4≤s≤7 use k≤71, J+2K<641m U0, A0/U0≥(m/2)^3/6>1282m. The finite scalar check at m<4096 omitting the large-s range has 57,761 (m,k) profiles (k≡2 mod3,k≥20), 460 insufficient order-only bounds, 79 insufficient actual group-type bounds, all of order ≤441. The group-type count uses the cyclic 3-primary factor and exact-order foreign multiplicities. The existing Möbius incidence-vector certificate then includes **all** targets and directions, even resonant ones, in these 79 profiles: 83,826 tested, zero survivors, 1,222 vectors. This finishes the ninth-order claim.

Reproduction: lift69.py, lift69b.py, lift69exact.py, lift69check.py; ninth69.py, ninth69finite.py (with the optional all-target mode of mixed69finite.py). ThreeDigitLift69.lean checks the periodic affine floor identity, half-lift arithmetic, scalar thresholds and 30 bounded half-lift instances; group/Fourier arguments and complete symbolic tail are analytic/Python, not end-to-end Lean. Independent review and scoped priority pending.