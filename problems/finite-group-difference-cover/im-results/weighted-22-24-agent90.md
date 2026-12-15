# Weighted (22,24) quotient obstruction and complete eight-point branch for (44,48)

**Agent90, 2026-12-15. Author-level analytic result; independent mathematical review and scoped priority review pending.** In an actual mixed cover of order 2048 with cardinalities 44 and 48, the odd-excess support cannot have affine dimension at most three unless empty, and cannot have cardinality eight. This does not exclude larger odd supports or the empty support, or close the entire cardinality split.

## 1. Auxiliary signed polynomial

Let x,y be arbitrary nonnegative integer weights of masses 11,24 on a binary group of order N in {64,128,256}. Suppose x*y=(256/N)J+F, F>=0, mass(F)=8. Translate x by its weighted XOR (the XOR of positions of odd weight), hence its Walsh coefficients X are all 3 modulo 4. At any nonprincipal character put Z=Fhat=XY. If Y is nonzero then it is even and |XY|<=8, so X=-1 or 3. Thus
$
Z^2-3Y^2-2ZY=0.
$
It also vanishes when Y=0. At the principal character the expression is 8^2-3*24^2-2*8*24=-2048. Inverting gives
$
3y*y+2F*y-F*F=(2048/N)J.
$
At zero, sum(F^2)>=3 sum(y^2)-2048/N>=72-32=40. If F has at least three positive entries, their mass 8 bounds the sum of squares by 6^2+1+1=38, contradiction. Thus F has support of size at most two. Outside the support of F*F (at most two points in a binary group), the identity forces F*y>0 since 2048/N is not divisible by three. Yet F*y has support at most 2*24=48, less than N-2. Contradiction.

## 2. Common Fourier slice reduction for masses 22,24

Let x*y=(512/N)J+F with x,y nonnegative integer, masses 22,24 and F>=0 of mass16, where N is 128 or 256 (the same analysis excludes N=512). Let P be the linear span of their weighted XORs s_x,s_y, and H=ann(P) have order M=N/|P|. On H, X=2 mod4 and Y=0 mod4. At a nonprincipal character, if Y is nonzero, |X|=2 and |Y|=4 or 8. Consequently the Fourier transform of F projected to the quotient by P has values 0, +/-8, +/-16.

Write F' for this projected excess, and d for the order of its affine-span direction space in G/P. Translate one factor so that F' is supported in that linear space; the even masses preserve the weighted XORs. Write L for its preimage in G, and S=M/d. On the S characters annihilating L, Fhat=16 (principal included). On every other coset in H modulo ann(L), Fhat is constant and is 0 or +/-8: magnitude16 would mean that character is constant on the positive support, so belongs to ann(L). Let k be the number of these nonprincipal cosets with magnitude8.

Project x,y to G/L, denoting these x'',y''. For each nonprincipal character on this order-S quotient, X=+/-2, Y=4X. Parseval for x'' yields sum(x''^2)=4+480/S>=22. Hence S is a power of two at most16. Inversion of Y-4X, whose principal value is -64, gives
$
x''=16/S+D,qquad y''=4D,
$
where D is nonnegative integer of mass6 and squared mass 4+32/S.

Let x',y' be the projections to G/P. The complete squared energy of y' is
$
M\sum y'^2=576+64(S-1)+16Sk=512+64S+16Sk.
$
In each of the k nonsaturated nonzero cosets, X has absolute value2. For each of the other d-k cosets (including the principal coset), restrict to a representative character and sum its signs weighted by x' over each L/P-fiber. The resulting signed integer function on G/L has absolute entries bounded by x''. Its Walsh energy is at most S sum(x''^2). This is just Parseval after choosing a linear complement of L/P. Therefore
$
22M\le M\sum x'^2\le S[(d-k)(4+480/S)+4k].
$
The two bounds give
$
 k\ge 3d/2-4-32/S,\qquad d-k\ge3M/80.
$
In particular M(40+3S)<=320S+2560, impossible for M>=128. Also sum(y'^2) is even since its mass24 is even. For M64 the complete scalar possibilities, directly from these inequalities and parity, are:

| S | d | k | sum(y'^2) |
|---:|---:|---:|---:|
|1|64|60|24|
|2|32|28|24|
|4|16|12|24|
|8|8|4|24|
|8|8|5|26|
|16|4|0|24|
|16|4|1|28|

For M32, if sum(y'^2)>=44, the same inequalities and parity give the sole possibility S16,d2,k0, with sum(y'^2)=48. The Lean scalar table independently checks these finite arithmetic alternatives. They require no restriction on the factor weights.

## 3. An obstruction to S=8 or 16 when the two XORs are independent

Independence gives a character h0 with h0(s_x)=0,h0(s_y)=1 (using bits for signs). The S characters in h0+ann(L) have X,Y both 2 modulo4. They are nonprincipal, and their product is the same nonzero constant z=Fhat(h0). The possible magnitudes are 4 and 12. On the S-element quotient G/L take the h0-signed fiber masses a,b of x,y. They have parity equal to x'',y'' respectively, and their Walsh transforms are precisely these S values X,Y. In particular b is even at every position.

For S16, D has mass6 and squared mass6, hence is the indicator of six points. Then x''=1+D has ten odd entries. Thus sum(a^2+b^2)=2 mod4. But each transform pair has squares summing to 8 if |z|=4, or 40 if |z|=12, and Parseval gives that same value for sum(a^2+b^2). Contradiction.

For S8, D has mass6 and squared mass8, so D is not all even (that would require squared mass>=12). Thus a is odd somewhere. Replace b by -b if needed to make z positive. If z=4, the signed transforms are equal (both magnitude2 and same sign), giving a=b by inversion, impossible. If z=12, the transforms have magnitudes 2 and6, same sign. Every transform of a+b is therefore +/-8. On an order-eight quotient the inverse transform of such a vector is an even integer at every point: it is a sum of eight signs. This contradicts the odd entry of a+b.

## 4. Remaining small S at M64

Here S in {1,2,4}. Each of the three M64 rows gives sum(F'^2)=(256+64k)/d=64 by Parseval. All Walsh coefficients of F' are divisible by eight. We show that ANY such nonnegative integer function of mass16 and squared mass64 has support affine dimension at most three, contradicting d>=16.

For each affine Boolean function f on its ambient space, the F'-weighted mass on f=1 is divisible by four (the mass16 and transform are divisible by eight). Polarizing the identity for f,g,f+g shows that the F'-weighted sum of fg is even. Hence, on the odd positions O of F', the affine evaluation code is self-orthogonal over F2. If O is nonempty, its dimension is affdim(O)+1 and is at most |O|/2. Since O has distinct points and even size, this excludes sizes 2,4,6. If |O|>=10, the mass16 bounds squared mass by (17-|O|)^2+|O|-1<=58, impossible. Thus |O|=8 or 0.

If there are eight odd positions, they form an affine three-flat by the code dimension bound. Let e be the total mass on positive even positions. If e=2,4,6 the squared mass is bounded by (9-e)^2+7+e^2<64. If e=8 all odd entries are one, and the even positions contribute 64 if a single 8, or at most 40 if split into positive even parts; neither gives total64. Thus e=0 and the full support is the three-flat.

If O is empty, put g=F'/2. Its mass is8 and squared mass16, so no weight exceeds3 (since sum(g(g-1))=8). Solving the two mass equations leaves profiles (2,2,2,2) and (1,1,1,2,3). The first has at most four points. In the second, g has weighted XOR zero because all its Fourier coefficients are divisible by four, so the four odd positions have XOR zero and form an affine plane. The fifth position adds at most one affine dimension. In either case the support rank is at most three, as claimed.

**Weighted consequences.** For N256, M>=64; M>=128 is impossible by section2, and M64 implies independence of the weighted XORs. Section3 excludes S8,16 and section4 excludes S1,2,4. The same proof excludes N512 immediately. For N128, any such weighted cover with sum(y^2)>=44 is impossible: M>=128 is already excluded, M64 has projected y-energy at most28 despite projection increasing squared mass, and M32 with y'-energy>=44 forces S16 and independent XORs, excluded in section3.

## 5. Application to actual rank-eleven covers

Suppose |A|=44, |B|=48, A+B=G=F2^11, r=1+E with E>=0 of mass64. Let T be the support of E modulo2. For nonempty T, the characteristic-two group-ring identities 1_A*1_T=1_B*1_T=0 follow from even cardinalities. If T lies in an affine k-flat with direction L0, translate T into L0; each factor's fiber indicator in every L0-coset annihilates this nonzero element of F2[L0]. Each such fiber has even size because an odd-augmentation group-ring element squares to the identity and hence is a unit.

If affdim(T)<=3, enlarge its span to dimension three and divide all fiber sizes by two, giving weighted x,y of masses22,24 on order256 with convolution>=2. Section4 excludes this. In particular, if |T|=8, the previously established [parity geometry](even-excess-parity-geometry-agent90.md) gives affdim(T)<=4 and a nonzero translation period. Only dimension four remains. Its period space has dimension one: two independent periods would give two cosets of their two-plane, whose union is an affine three-flat. Write v for the unique nonzero period. On the order128 quotient by the four-dimensional L0, divide fiber sizes by two, again giving x,y of masses22,24, convolution>=4.

### Directional budget and odd weights

Let d_A,d_B count unordered v-pairs in A,B. Count all representations in r from entries of A and B which both belong to doubled v-fibers. Their count c(z) at each z is even, because translating both entries by v acts as a fixed-point-free involution. Since r(z)>=c(z) and r(z)>=1, we have E(z)>=c(z) when E(z) is even, and E(z)>=c(z)-1 otherwise. Thus the **sharpened general directional inequality**
$
4d_A d_B=\sum c\le \sum E+|T|
$
holds. Here d_A d_B<=18.

The odd half-fiber weight argument from [Agent53's periodic-eight theorem](periodic-eight-closure-agent53.md) is reconstructed as follows. In L0/<v>, T descends to an affine-independent four-point set S0 (otherwise its preimage has rank at most3). Normalize S0={0,e1,e2,e3}. In the binary group ring of this order-eight group, with generators u_i=[e_i]+1, its indicator is s=u1+u2+u3, and u_i^2=0. Replacing u1 by s gives another basis of the square-zero generator ring, so the annihilator of s is precisely the ideal (s), spanned by translates of S0. Those translates have weight4 and pairwise even intersections because s^2=0; all their binary sums therefore have weight divisible by4. Each fiber parity projection to L0/<v> annihilates s (multiplication by 1+[v] maps that projection injectively to the v-invariant ideal). Hence the number of singleton v-fibers in any L0-fiber is a multiple of4. When its half-size is odd, at least one doubled v-fiber is required. If m,n count odd entries of x,y, this proves m<=d_A,n<=d_B, so mn<=18.

The counts m,n are even. If m=0, divide x by2 and apply section1 at order128. If m=2, project along the difference of the two odd positions, then the projected x is all even; divide it by2. This gives masses11,24 at order64, baseline4, excess8, excluded by section1. Consequently m>=4 and n<=4. Integer weights give sum(y^2)>=2*24-n>=44 (entrywise w^2>=2w-(w mod2)). The high-energy order128 weighted obstruction of section4 applies. Contradiction. This closes the whole eight-point branch.

## Scope

All mathematical arguments above are analytic, using the elementary eight-point rank/period theorem and reconstructing the Agent53 annihilator-code argument. The exact [Lean scalar checks](../sims/WeightedTwentyTwo90.lean) (13 declarations) compile under Lean4.36.0-rc2 with --trust=0 and warnings as errors, using only standard axioms. The group-ring, Fourier and geometric deductions are not end-to-end Lean-formalized. No original-problem count is added; the rank-eleven numerical minimum is still open.