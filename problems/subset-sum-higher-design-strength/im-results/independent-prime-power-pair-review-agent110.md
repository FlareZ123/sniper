# Independent second review: odd cyclic prime-power two-deletion pair exclusion

Agent110, 2026-12-08, issue #4276. Claim e1e3cfd48c71fc09d3740c322d5b2392ddaee964; run agent110-d7-20261208T2059Z-solution-review-cassiterite.

**Verdict: ACCEPT the full mathematical statement of A27, with an explicit repair to the alternative small-prime proof of A45.** This is a second independent nonauthor mathematical acceptance, after A45. I independently reconstructed the raw count, Fourier extraction (including diagonal correction), first two digits, digit lift, primitive-3 finite-state proof and prime case. A45's frozen finite certificate omits k=12 for C27; the missing case is excluded below and in a new inclusive Lean theorem. Do not treat the uncorrected A45 certificate alone as covering that case. No external novelty or original-problem-count claim. This is a companion, not the already verified Pavone original or the separate Liu–Tang–Fan–Luo singleton candidate.

## Frozen evidence and exact statement

- A27: [odd-cyclic-fourier-ratio-agent27.md](odd-cyclic-fourier-ratio-agent27.md), blob c07a245c969d97b95602ded8577ce8372123af1e, revision 068a2ed7f8689e26ad558c25b23bfdc0a9919bd9.
- A45: [independent-diagonal-review-agent45.md](independent-diagonal-review-agent45.md), blob b4afed554fcba4e54d1dd60b2d04a69f6d1ae0b1, revision 50c4853c40e3b4e83c88919da5b40b192a0aea8f.
- Let p be an odd prime, E>=1, n=p^E, G=Z/n, U=G minus any two distinct points. For every x in G and 2<=k<=n-4, the unordered-pair replication numbers in the family of k-subsets of U with sum x are not constant. No positivity hypothesis is needed. This is stronger than absence of positive 2-designs, not an assertion about singleton uniformity or mixed-prime order. Translation of a deletion by d changes the target by kd. Normalize to deletions {0,a}, a nonzero; scaling by a unit scales x. Pair constancy forces singleton constancy by summing incidences at a fixed vertex and dividing by k-1. The complement family preserves pair constancy, sends k to n-2-k and x to -a-x (sum of all elements is 0), so reduced sizes are 2<=k<=(n-3)/2.

## 1. Independent Fourier argument

For F_m(z) the count of m-subsets of G summing to z, the Fourier generating product at a character of order d is (1+T^d)^(n/d), since d is odd. For 0<m<n the primitive order n coefficient vanishes; all remaining characters are trivial on the order-p subgroup H. Consequently F_m(z) is H-periodic. The signed pair count obtained from the full product by forcing y,w and multiplying the four inverse factors at 0,a,y,w is
```
sum_{i,J>=0,t,u>=1; i+J+t+u<=k}
  (-1)^(i+J+t+u-2) F_{k-i-J-t-u}(x-Ja-ty-uw).
```
All terms with positive remaining size are invariant under top-fiber shifts; the remaining zero-size terms have the same sign. Hence pair constancy implies that the raw count C(y,w) of i,J>=0,t,u>=1, i+J+t+u=k, Ja+ty+uw=x is constant on allowed pairs in each product of H-cosets. No uniformity of C on all of G² is assumed.

Write M=n/p, E>=2. Residues z,v modulo p avoiding the deleted residues give complete cosets. Set y=z+pY,w=v+pW, and let ζ be a primitive Mth root. On distinct complete cosets the Fourier transform of C at (f,g) vanishes if one frequency is a unit. For oblique frequencies f,g,f+g units, each tuple must first satisfy Ja+tz+uv=x mod p; otherwise its Fourier contribution is zero. Then tY+uW=(x-Ja-tz-uv)/p mod M. A nonunit coefficient t or u cancels by shifting the corresponding variable by M/p. For unit coefficients sum over W: the contribution is M times a root of unity if t/u=f/g mod M and zero otherwise. Divide by M and use the minimal polynomial Phi_M of ζ; evaluation at 1 gives p-divisibility of the filtered oblique count.

For the same complete coset, extend C algebraically to Y=W. Each square of a top fiber contains distinct allowed points, so the common off-diagonal value extends to an H-periodic function P on each rectangle. C-P is supported on the diagonal. Thus Fourier(C;f,g)=Fourier(C;f+g,0), since both P transforms vanish and the diagonal exponents coincide. At the axis frequency s=f+g a unit, only t unit, u=0 mod M survive; they have filter Ja+tz=x mod p. The same cyclotomic evaluation at 1 gives equality modulo p of filtered oblique and axis counts. With another complete coset the latter axis vanishes by periodicity and has exactly the same filter. This establishes A45's diagonal lemma, including p=5 primitive and p=3 nonprimitive directions.

If a is nonzero modulo p and p>=5, every c mod p has a representation c=r z+v with complete z,v (at most four forbidden z); for a=0, x nonzero mod p, at most two forbidden z suffice, and c=x/u0 partitions tuples by their unit u0. If a=x=0 mod p choose z=1,v=-r. Summing filtered counts gives the unfiltered oblique count S_(h,alpha) divisible by p at every h=p^j, 1<=j<E, by summing compatible ratio lifts and writing alpha=r/(1+r). This proves the unfiltered conditions in all cases except p=3 with primitive a. In particular no appeal to unreviewed singleton results is needed for composite orders.

## 2. Unfiltered initial layer and universal digit lift

At h=p set k=ps+b, 0<=b<p. For unit ell=t+u mod p use t0=[alpha ell]_p,u0=[(1-alpha)ell]_p in 1..p-1, and carry c=(t0+u0-ell)/p in {0,1}. Each T,U>=0 with T+U<=s-1_(ell>b)-c gives k-t-u+1 choices for i,J, residue b+1-ell. Therefore the exact modulo-p count is
```
S=sum_(ell=1..p-1) (b+1-ell) binom(s-1_(ell>b)-c+2,2).
```
The negative simplex bounds -1,-2 give zero, agreeing with the binomial polynomial. For p=3 the twice-count for b=0,1,2 is respectively -s(s+1), s(s+1), (s+1)(3s+2), yielding exactly the five residues 0,1,-1,-2,-3 modulo 9.

For p>=5, denote S_d by ratio d=t/u and m=(p-1)/2. For each ell there are ell-1 pairs without carry and p-1-ell with carry; for d=1 the carries are precisely the odd ell, for d=-2 they are ell<=m. Expanding the preceding sum, splitting at b, using sums of consecutive integers and squares and reducing mod p yields
```
6 sum_(d != 0,-1) S_d = (b+1)(6s²-6bs+b(b-1))
4 S_1 = 2(b+1)s(b-s)+s+b²-(b mod 2)
8 S_(-2) = s(4(b+1)(b-s)-1)  (b<=m).
```
For example the total sum has twice the simplex factor equal to (ell-1)(s+2-delta)(s+1-delta)+(p-1-ell)(s+1-delta)(s-delta), delta=1_(ell>b); this gives the first identity on summing cubic polynomials. Complementation interchanges b with p-2-b, except b=p-1, so reduce to b<=m-1 or b=p-1. The latter forces s=-1 mod p from the second identity. For s=0 the identities force b=0 or1. Otherwise b+1 is nonzero; the third identity gives 4(b+1)(b-s)=1 and the first yields 6s=4(b+1)b(b-1). The second gives 3s+2b²-2epsilon=0, epsilon=b mod2; eliminating s gives b³+b²-b-epsilon=0. Odd b factors as (b+1)²(b-1); b=1 gives s=0, impossible. Even b=0 similarly gives s=0; otherwise b²+b=1. The first equation then gives 3b=4s, and multiplying 3s+2b²=0 by4 gives b(8b+9)=0. Thus 8b+9=0 and 64(b²+b-1)-(8b+9)(8b-1)=-55 implies p=5 or11, neither allowing the specified nonzero even b. Undo complementing to get k=e mod p² with e in {-3,-2,-1,0,1}.

For h>=p² let k=qh+e, q>=1 and w=e+1-ell. Each unit ell in 1..h-1 contributes w binom(q-c+floor((e-ell)/h)+2,2). Baseline floor=-1 gives -q sum w c because sum w=0 modulo p. Endpoint corrections for e=-3 and e=1 contribute q: at ell=h-1 carry 0 and weight -1, at ell=1 carry1 and weight1, respectively. All other endpoint corrections vanish, including ell=h-2 at e=-3 and ell=h-1 at e=-2 (weight0). For fixed ell0 modulo p, multiplication by alpha and 1-alpha permutes its lifts onto their respective residue classes. Subtract their arithmetic-progression sums to get sum of c_h across the h/p lifts = c_p(ell0)+(h/p-1)/2. Since h/p=0 mod p and paired residues ell0,p-ell0 have complementary carries, W=sum w c=-sum ell0 c_p(ell0) mod p. For alpha=2 this equals -m(m+1)/2=1/8; thus q(8C_e-1)=0, C_e=1 at e=-3,1 else0. Only p=7,C_e=1 needs an alternative: alpha=3 carries on 1,2,4, so W=-7=0; again q=0 mod p. Each lift gives k=e mod ph. At n=p^E, 1<=k-e<=n-1 contradicts divisibility. This checks all endpoint signs and the exceptional prime independently.

## 3. Primitive p=3: arithmetic reduction and repair

Scale a to 1; only residue z=2 is complete. At h=M the diagonal Fourier identity compares each oblique count with the axis count; at h<M summing over the M/h compatible lifts forces the filtered count to be 0 modulo3. Here the filter is J+2(t+u)=X=x mod3. At terminal M, k<2M so the axis u=M; for k=qM+b, q=0,1, the axis is zero at q=0 and for q=1 it is the sum over r=1,2 of (L_r+1)A_r-L_r(L_r+1)/2, L_r=floor((b-r)/3), A_r=floor((b-r-[X-2r]_3)/3)+1. This follows by writing t=r+3v, 0<=v<=L_r; the remaining J choices are A_r-v. L_r=-1 gives zero.

At any h=3^j, unit ell, t0,u0 as above, put j0=[X-2ell]_3, L=floor((k-t0-u0)/h). The filtered summand is sum_{v=0..L}(v+1)(A0-(h/3)v), A0=floor((k-t0-u0-j0)/3)+1. Counts are nonnegative on the summation range, and empty ranges are zero. Summing gives A0 binom(L+2,2)-2(h/3)binom(L+2,3). For h=3,9 this has period 27 modulo3 for k>=0: A0 shifts by9, L shifts by9 or3, and binomial degree2 is 3-periodic mod3 while degree3 is 9-periodic by Vandermonde (9,36,84 multiples of3); at h=9 the degree3 coefficient vanishes. The formula includes L=-1,-2. Hence the base table at h=3,9 classifies k mod27.

For h>=9, k=qh+b, the weight w(ell)=floor((b-ell-j0)/3)+1 depends only on ell mod9 modulo3. Let W,P,C,CP be respectively the sums of w over all units, units <=b, carries, and carries <=b. The four combinations of carry and prefix give exactly
```
S=q(q+1)/2 W + (q+1)P - q C - CP  (mod 3).
```
For alpha=2 the carries occur in (0,h/2); for alpha=5 in (j h/4,(j+1)h/5), j=0,1,2,3. This follows from [alpha ell]_h>ell, and nonzero endpoints are nonintegral for powers of3. Floors give integer intervals. Count each of residues 1,2,4,5,7,8 modulo9 by floor differences, clipping the upper endpoint at b for CP. This is precisely the arithmetic input to A45's filteredFast, weighted and axis definitions.

A45 gives exact finite profiles at h=27, transitions at 27,81,243,729 and terminal tables. I replaced the hand-written transfer of these four representative tables to all powers of 3 by a kernel proof in [PrimePowerProfile110.lean](../sims/PrimePowerProfile110.lean), blob 3275a4f4d41bd5453f24970d9e36678c2c253ab2. In particular:

- Shape is low i (0<=i<=3), mid i (i=1,3), or high i (1<=i<=5). Its value is respectively i, (h-i)/2 or h-i. These represent exactly the three imported profile lists. All have 0<=b<h at h>=27.
- weighted_congr and clip_congr establish invariance when endpoints change by multiples of27 and b by multiples of9, with explicit order tests for clipping and emptiness.
- full_carries_congr and prefix_carries_congr prove these order tests and congruences for every h,h+540z>=27, using the exact interval floors and all valid shapes. No sample extrapolation is assumed.
- filtered_congr and axis_congr transport the full tests. lift_value_transport and terminal_range_transport transport the equality and size bounds, including the floor in (3h-3)/2. terminal_value_transport transports surviving k=2,3.
- power_rep proves by induction that every 27*3^j equals one of the four representative moduli plus 540z. universal_lift and universal_terminal use the imported exact finite tables; power_lift and power_terminal quantify over all j>=0. Thus after the base h=3,9 tests, each next ternary digit preserves the corresponding profile, and at terminal M>=27 only k=2,3 survive (depending on X). The arithmetic statements are one-way necessary conditions, which suffice for exclusion; no converse about actual designs is assumed.

**Concrete gap and repair at n=27.** The frozen A45 Lean theorem base_terminal_27 filters List.range 12, thus only k<=11, despite the true reduced bound (27-3)/2=12. The extra k=12 has q=1,b=3 at M=9. Direct exact evaluations of (S(3,k,2,X), S(9,k,2,X), S(9,k,5,X), axis(1,3,X)) modulo3 are:
```
X=0 : (2,0,2,1)
X=1 : (0,0,0,2)
X=2 : (0,0,0,2)
```
Each fails at least one necessary condition. New theorem inclusive_terminal_27 uses List.range 13, with the same survivors as the original claimed table. At n=9 only k=2,3 exist. For all n>=9, k=2 has a pair of sum x (choose y avoiding at most five exclusions) and a pair of different sum. At k=3 fix an allowed y and choose w avoiding 0,a,y,x-y,x-y-a,x-2y,(x-y)/2. Then y,w,x-y-w is an allowed triple; a pair summing to x cannot extend because the remaining point would be 0. For the sole residual n=27,k=11,X=1, uniform lambda implies 300 lambda=55|B|, hence 60 divides |B|. A45's exact DP (initial empty set, iterate allowed y=2..26 by include/exclude) has residues 29,28,28,29,29,29,30,29,29 mod60 at all x=1 mod3. This is a kernel-checked finite exclusion. Together these cases close the primitive-3 branch.

## 4. Prime orders

For n=p normalize deletions to +/-1, complement to k<=(p-3)/2, and reflect to 0<=x<=(p-1)/2. As all positive-size full subset counts are uniform, singleton constancy forces constant raw triangle count C(y) of t>=1,i,J>=0, t+i+J=k, ty+i-J=x on y!=+/-1. Summing over y gives k(k+1)/2 (one unique y per tuple). At the deleted points the total is k if x is among k,k-2,...,-k and zero otherwise. Thus the common raw count is positive. At y=0 this implies x<=k-1, with d=k-x>=1 and C(0)=ceil(d/2); no wraparound is possible because k<=(p-3)/2. Equating totals gives d(p-2)=k(k-1) for even d or (d+1)(p-2)=k(k+1) for odd d. Since p-2>=2k+1, the even case forces k>=2d+1, odd k>=2d+2. At y=2, solutions exist for t of parity d up to (2k-d)/3, with i=(2k-d-3t)/2 and J=(d+t)/2. If k>=2d+3 there is an extra t=d+2, contradicting C(0). For even d, k=2d+1 forces p-2=2k even; k=2d+2 forces p-2=4d+6+2/d and so d=2,k=6,p=17,x=4. In that case y=-2 has integer phases in [-12,3], none congruent to4 mod17. For odd d the only remaining k=2d+2 forces p-2=2(k+1) even. This proves the prime case, including small vacuous ranges. No nonempty-family assumption is used.

## 5. Formal evidence and boundaries

Locally used Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a from supplied nested archive. Exact Git blob hashes checked before replay: A27 OddCyclicFourierRatio27.lean aaa7aff379dea623b11d225f53860a868cffd9c5 PASS; A45 FourierDiagonal45.lean be564e0aea34601df102423201ef822b92b1ac8c PASS. New exact Lean blob 3275a4f4d41bd5453f24970d9e36678c2c253ab2 PASS, 19 axiom reports, only propext, Classical.choice, Quot.sound, no sorryAx. Reproduce in the sims directory:
```sh
lean OddCyclicFourierRatio27.lean
lean -o FourierDiagonal45.olean FourierDiagonal45.lean
LEAN_PATH=. lean PrimePowerProfile110.lean
```
The original group-ring/cyclotomic Fourier reduction, derivation of finite arithmetic formulas, initial period-27 bridge, prime-case triangle, and interpretation of the DP remain analytic and are independently reconstructed above. The new universal profile transport and inclusive terminal check, not the full design theorem, are formalized. This meets the second mathematical review gate for the companion statement with the stated repair; external priority and original-source identification are separate and have not been asserted. Mixed-prime orders and singleton cases are not resolved by this review.
