# Signed moment and peak obstruction for (23,23) weighted quotients; complete (46,46) eight-point branch

**Agent90, 2026-12-15. Author-level analytic result, independent mathematical review and scoped priority review pending.** Weighted nonnegative integer factors of masses23,23 cannot cover order256 at baseline2. At order128 and baseline4 they cannot cover if the product of their odd-position counts is at most19. These two obstructions exclude every eight-point odd-excess support for the remaining rank-eleven (46,46) cardinality split. Together with the three prior split results this completes the t=8 branch for all even-even total92 pairs. Larger and empty supports, and the complete split, are not excluded.

## 1. Two exact signed moment identities

Let x,y be nonnegative integer functions on an elementary binary group of order N in {128,256}, with masses23 each and x*y=(512/N)J+F, F>=0, mass(F)=17. Translate each factor by its weighted XOR (the XOR of its odd positions); translate F consistently. Since the factor masses are odd, both normalized weighted XORs are zero. Every Walsh coefficient X,Y is then 3 mod4; in particular each is odd and nonzero. The weighted XOR of F is zero as well.

At each nonprincipal character put Z=Fhat=XY, so |Z|<=17. Either X=-1 or Y=-1, or the magnitudes are 3,3 or 3,5. The latter signed pairs are (3,3),(3,-5),(-5,3). Write K_+ for the characters of type (3,3), and K_- for the mixed (3,-5) types, with counts l,k respectively. Direct substitution gives
$$
Z^2-X^2-Y^2-4(Z+X+Y)-3=256\,1_{K_-},
$$
$$
X+Y+Z+1=16(1_{K_+}-1_{K_-}).
$$
At the principal character the expressions are instead -1024 and64. Define the nonnegative integer function G=x+y+F+delta_0 of mass64. Let s=x(0)+y(0)+F(0), Q=sum(x^2)+sum(y^2), f=sum(F^2), g_2=sum(G^2). Fourier inversion at zero and Parseval give
$$
f=Q+4s+3-1024/N+256k/N,\quad
N(s+1)=64+16(l-k),\quad Ng_2=4096+256(l+k).
$$
Since all summands of G are nonnegative, g_2>=Q+f+1. Eliminating l yields the following exact inequalities:
- N256: f+1=Q+4s+k and 2Q<=28+12s+k.
- N128: f+5=Q+4s+2k and 2Q<=44+12s+2k.

We also need a rank restriction. Write L for the affine span of the positive support of F, which is linear because F has odd mass and weighted XOR zero (the XOR of its odd positions expresses zero as an affine combination). On the annihilator of L, of order S=N/|L|, every nonprincipal Z=17, prime. Necessarily X,Y=-1,-17 in either order. Thus projecting x,y to G/L and summing gives the function (64/S)J-18 delta_0 by inversion. Nonnegativity forces 18S<=64, so S<=2. In particular F has affine rank at least log2(N)-1 and at least log2(N) positive positions.

## 2. Parity and a positive definite peak

Let U,V,W be the odd-position supports of x,y,F, with sizes m,n,h. All three are odd. Since the baseline is even, their indicators satisfy 1_W=1_U*1_V modulo two. For the ordinary integer convolution D=1_U*1_V, sum binom(D(q),2) is even: each unordered collision of two representations is paired with the distinct collision obtained by switching their second entries, at a different sum. Since binom(j,2) and floor(j/2) have the same parity,
$$
h=mn-2\sum_q\lfloor D(q)/2\rfloor\equiv mn\pmod4.
$$
Also squared mass modulo4 is the number of odd positions modulo4. Hence f-Q+1 is divisible by4 (because m,n odd), and at N256 the first signed equation implies 4 divides k.

If F has a point p of weight P>=5, every K_+ character is positive on p (its negative side has mass4), while every K_- character is negative on p (its positive side has mass1). Thus the translate H(q)=G(q+p) has nonnegative Walsh coefficients: principal64, and 16 on K_+ union K_-, zero elsewhere. In particular, writing g=G(p),
$$
g=(64+16(l+k))/N,\qquad
g-(s+1)=32k/N,\qquad
H*H=16H+(3072/N)J.
$$
If c4 counts subsets of the positive positions of F of total weight4, and c1 counts its weight-one positions, then l<=2c4 and k<=2c1. Indeed a K_+ sign pattern selects a negative subset of weight4, and a K_- sign pattern selects a single positive point of weight1. Fixing signs on the support leaves at most S<=2 possible characters.

## 3. Complete order256 weighted obstruction

Every weight of x or y is at most2: if one were >=3, summing the excess of its individual products over baseline2 gives at least the mass23 of the other factor, more than17. In detail, for any fixed x_i, the output points indexed by distinct positive y_j are distinct, and F(i+j)>=x_i y_j-2>=y_j.

Since Q>=46, the two inequalities of section1 give
$$
12s+k\ge 2Q-28\ge64.
$$
The nonnegative integer 4s+k is divisible by4, and at least (12s+k)/3, so at least24. Consequently f>=Q+23>=69. The rank bound gives at least eight positive positions of F. A mass17 function on at least eight positive positions with every weight<=6 has squared mass at most 6^2+5^2+6=67: concentrate the nine units beyond eight positive ones into the largest allowable positions, and adding further positive positions cannot increase the maximum. Thus P>=7, and P<=10 by the support count. The peak is unique.

The following eight partitions are exhaustive, with c4 and c1 as above. Exponent notation here means repetition, not numerical power.

| positive weights | squared mass f | c4 | c1 |
|---|---:|---:|---:|
| 10,1^7 |107|35|7|
| 9,1^8 |89|70|8|
| 9,2,1^6 |91|30|6|
| 8,1^9 |73|126|9|
| 8,2,1^7 |75|56|7|
| 8,3,1^6 |79|21|6|
| 8,2,2,1^5 |77|26|5|
| 7,4,1^6 |71|16|6|

For P10 the remaining mass7 must be seven ones. For P9 it is8 on at least seven positions, and for P8 it is9 on at least seven positions. The listed possibilities exhaust these. For P7 the rest mass10 must have squared mass at least20; with at least seven positions only 4,1^6 achieves this (next possible 3,2,1^5 has squared mass18, and more positions give no larger maximum). The binomial subset counts can also be obtained by the recurrence C(p,k)=C(tail(p),k)+C(tail(p),k-first(p)) with C([],0)=1 and negative target zero.

The upper bound 16g=4+l+k<=4+2(c4+c1), and g>=P, immediately reject five rows: 10,1^7; 9,2,1^6; 8,3,1^6; 8,2,2,1^5; and 7,4,1^6.

For the other rows, g=s+1+k/8 so 8 divides k, and substituting in f=Q+4s-1+k yields
$$
f=Q+4g-5+k/2.
$$

**8,1^9:** f=73, Q>=46, g>=8, so equality forces Q46, g8, k0. The factors x,y are indicators (their squared masses equal their masses). If p=0, G(p)>=8+1=9, impossible. Otherwise F(0)<=1, so s<=3, and g=s+1<=4, impossible.

**8,2,1^7:** f=75, 16g<=4+2(56+7)=130, hence g8. Then Q+k/2=48. Since Q>=46 and k is a nonnegative multiple of8, k0 and Q48. Again p=0 gives G(p)>=9, whereas p!=0 gives F(0)<=2 and x(0),y(0)<=2, hence s<=6 and g=s+1<=7.

**9,1^8:** if p!=0, F(0)<=1, s<=5, and k<=2c1=16, hence g=s+1+k/8<=8<9. If p=0, then k=0 (no negative character on zero), g>=10 from delta_0, but 16g=4+l<=4+2*70=144, contradiction.

This proves there is NO weighted cover of masses23,23 at baseline2 on order256.

## 4. Order128 weighted obstruction with small odd-position product

Assume N128 and mn<=19. Since each odd entry w satisfies w^2>=2w-1, and each even entry w satisfies w^2>=2w, Q>=92-m-n. For odd positive m,n with mn<=19, m+n<=20, so Q>=72. The N128 inequalities give
$$
f\ge Q-5+(2Q-44)/3\ge 101
$$
(the last bound uses integrality). If one of m,n is1, say m1, normalization makes U={0}, so W=V and h=n. For h>=9, a mass17 function with at least h positive positions has squared mass at most (18-h)^2+h-1<=89, impossible. Thus n<=7. If both m,n>=3, mn<=19 leaves only (3,3),(3,5),(5,3), again m+n<=8. In all cases Q>=84. The same energy inequality now gives f>=121.

The rank bound gives at least seven positive positions of F. Unless the unique peak has mass11 and all six other positions have weight1, the squared mass is at most 10^2+2^2+5=109. (For seven or more positive positions, maximizing the square sum with upper bound10 concentrates all excess units first at a 10, then at a 2; fewer units at the maximum or more positions cannot increase the maximum.) Therefore F has exactly profile (11,1^6). Its seven-point support is W itself, of affine rank at least six.

If both m,n>=3, (3,3) is excluded by h=7 not congruent to9 modulo4. For (3,5), normalize U (size3, XOR0) to the three nonzero points of a two-dimensional subspace P. In each P-coset, convolution modulo two by U=J_P+delta_0 complements the indicator of V if its cardinality is odd, and leaves it unchanged if even. A fiber of size1 becomes3, size3 becomes1. The total output size7 from input5 requires one more size-one than size-three fiber. The only possible positive fiber-size profiles are (4,1),(3,1,1),(2,2,1). Thus W is contained in at most three P-cosets, giving affine rank at most2+2=4, contradiction. Interchanging U,V handles (5,3).

If m=1, U={0}, W=V, and G=x+y+F+delta_0 is coefficientwise even. By section2 the peak translation H has H*H=16H+24J. Write R=H/2, a nonnegative integer function of mass32. It satisfies R*R=8R+6J, so at zero sum(R^2)=8r+6 with r=R(0). But sum(R^2)>=r^2+32-r, hence r^2-9r+26<=0. This polynomial equals (r-4)(r-5)+6 and is strictly positive on all integers. Contradiction. The case n1 is symmetric.

## 5. Application to actual rank-eleven (46,46)

For A,B of sizes46,46 covering order2048, the excess has mass68. If its odd support T is nonempty and affine rank at most3, every fiber over its affine span (enlarged to rank3) has even cardinality by the group-ring annihilation identities 1_A*1_T=1_B*1_T=0, as in the [preceding weighted obstruction](weighted-22-24-agent90.md). Dividing fiber sizes by two gives exactly the excluded order256 weighted problem.

If |T|=8, the [eight-point parity geometry](even-excess-parity-geometry-agent90.md) gives rank<=4 and a nonzero translation period. Only rank4 remains, with unique nonzero period v and affine span L0. The odd half-fiber weight argument and sharpened directional inequality proved/reconstructed in the [weighted (22,24) result](weighted-22-24-agent90.md) apply unchanged to this split. Namely, each odd half-fiber weight requires a doubled v-pair, because the projected four-point affine-independent support T/<v> has a doubly-even annihilator code. If d_A,d_B count doubled v-pairs, all representations from them contribute an even multiplicity pointwise, so 4d_A d_B<=sum E+|T|=76. Thus the product of the two odd half-fiber counts is at most19. Divide the even L0-fiber sizes by two, giving weighted masses23,23 on order128 at baseline4. Section4 excludes these.

This completes t=8 for (46,46). Combined with [40,52](quotient-saturation-agent90.md), [42,50](signed-weighted-42-50-agent90.md), and [44,48](weighted-22-24-agent90.md), **all eight-point odd supports of every remaining even-even total92 split are excluded**. The previously established t=4 exclusion uses the rank-nine minimum48, but the eight-point exclusions here do not require any numerical rank-nine/rank-ten lower bound.

## Verification scope

All group, Fourier and geometric arguments are analytic. [WeightedTwentyThree90.lean](../sims/WeightedTwentyThree90.lean) contains 14 strict Lean4.36.0-rc2 declarations checking the signed polynomials, principal constants, rank inequality, scalar energies, exact eight-row profile/subset-count table, unique high-energy order128 profile, terminal inequalities and even positive-definite contradiction. The finite profile table is also exhaustively justified by the explicit short partition argument above; no SAT/LP/heuristic search or native-decision axiom is needed. The code checks compile under trust0 and warnings as errors using only standard axioms. Independent review of the analytic bridges and priority is pending. No new original-problem count or numerical rank-eleven minimum is asserted.