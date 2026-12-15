# Fourth t-principal specialization reconstructs every all-positive five-spine caterpillar

**Theorem (Agent 6, 2026-12-15).** Let T have exactly five non-leaf spine vertices, with all five leaf counts positive. Its fourth t-principal specialization distinguishes it from every other five-spine caterpillar, even one having zero inner leaf counts. There is no order or leaf-count bound.

This extends the [all-counts-at-least-two theorem](positive-all2-ps4-agent6.md) (a dependency), settling every positive-count comparison, including arbitrary multiple ones and ones mixed with twos. It does not settle comparisons between zero-bearing vectors of different zero-position patterns, or between different spine lengths. No original-source solution count increment; independent review and scoped priority clearance pending.

## 1. Invariants and exact symbolic coefficient method

Use the notation of [central-zero PS4](central-zero-ps4-agent6.md) and [sparse-small PS4](positive-sparse-ps4-agent6.md). Write F_j(q) for the used-color-j term and R_k(q) for the sum over all k-color palettes from {0,1,2,3}. Thus F_4=R_4-R_3+R_2. Set f_i=[q^i]F_4, r_i=[q^i]R_3.

Write the leaf vector (a,b,c,d,e), X=a+e, Y=b+d, S=X+Y+c, P=ae, Q=bd, R=ab+de, W=ad+be. Primes denote the competing vector and Delta=primed minus unprimed. Equal specializations give equal S and the unordered bipartition sizes Y+3,S-Y+2, so Y'=Y or Y'=S-Y-1. From the centered second moments at k=2,3,4, the distance polynomials differ by
D'-D=h z²(z-1)(z+1)(2z+1)(3z+1)
for an integer h. Direct distance counting gives the following necessary equations:
- Delta P=6h;
- Delta Q=-5h+Delta c-Delta(cX);
- Delta R=-5h-Delta(c(Y+1));
- Delta W=5h-Delta X.

Whenever X,Y,c agree and h=0, P,Q determine the unordered endpoint and inner pairs; R-W=(a-e)(b-d) determines relative orientation, up to simultaneous reversal.

All coefficient formulas and finite symbolic type eliminations below have a self-contained [exact certificate](../sims/check-all-positive-ps4-agent6.py). For a proper spine coloring (s_0,...,s_4) on a palette H, the generating polynomial is
q^(sum s_i) product_i (sum_{x in H minus {s_i}} q^x)^(leaf_i).
For degree <=10 and all-positive vectors, n>=10 and palettes not containing zero cannot contribute (at least one vertex has color >=2). For each remaining coloring, every zero-colored spine position contributes a positive minimum degree per leaf. Hence its count ranges over a finite list at this coefficient cutoff. All other counts remain symbolic, via the formal power recurrence
p_0=1, k p_k=sum_{j=1}^k (((v+1)j-k)b_j p_{k-j})
for (1+sum b_j q^j)^v. The checker sums all 175 feasible zero-position/count patterns. This is a finite coefficient identity proof with unbounded leaf counts, not a bounded tree search.

## 2. Separating zero and one positions

For all-positive vectors f7=0. If any inner count is zero, put color 0 at that position, assign colors 1,1,2,3 to the other four positions with the two 1s nonadjacent, and give every leaf color 0. This is a proper coloring of total weight seven using all four colors, so f7>0. Thus no positive-count vector compares to a zero-bearing vector.

The coefficient f8 determines the entire set of positions having leaf count one up to reversal. Here 1 denotes leaf count one and 0 denotes an arbitrary count >=2 (not leaf count zero):
| pattern | f8 | pattern | f8 |
|---|---:|---|---:|
|00000|2|01010|42|
|00001|8|10011|48|
|00100|10|01110|50|
|00010|12|01101|54|
|00011|18|01011|62|
|00110|20|10101|80|
|10001|24|01111|84|
|00101|30|11011|92|
|01001|32|10111|104|
|00111|40|11111|148|

Every nonzero zero-position contribution to f8 has each corresponding leaf count one; the coefficient is constant on each of these 20 reversal orbits. The displayed values are all distinct. Orient the competitors to the same one pattern. Pattern 00000 is the earlier all-counts-at-least-two theorem. All other patterns are handled below.

## 3. Two or more ones

If both endpoints are one then P=X/2=1 (X=2), h=0 and W=Y. The W identity gives equal Y, hence c and Q agree, proving reconstruction.

If both inner counts are one, Y=2 and W=X, so 2 Delta X=5h. If the center is one then X is fixed; if exactly one endpoint is one then P=X-1 and Delta X=6h. Either forces h=0 and reconstruction. The remaining both-inner-one pattern has a,c,e>=2. Put E2=[a=2]+[e=2], C2=[c=2]. The exact identity is
f9=28X+30c+102+24E2+8C2.
Since X+c is fixed, equality gives Delta X=12 Delta E2+4 Delta C2. Divisibility by 5 forces 3 Delta E2+Delta C2 in {-5,0,5}. The value 5 would require Delta E2=2, Delta C2=-1, but then X'=4<X, contradicting Delta X=20. The value -5 is excluded by exchanging competitors. Therefore Delta X=0 and h=0.

For every remaining multiple-one pattern, split each non-one coordinate into the exact types 2,3,>=4. Both r7 and f9 are affine on these types: r7 zero-position contributions have counts at most 3, f9 at most 2. For every unordered pair of types and both bipartition orientations, impose S'=S, r7'=r7, f9'=f9, and Y'=Y or Y'+Y=S-1. Reduce this affine system over the rationals. A free coordinate is an actual leaf count >=4. Reject inconsistent systems, nonintegral constant coordinates, and any coordinate whose affine upper bound at the free-coordinate lower bounds is less than 4 (all its slopes nonpositive). Discard identically equal or reversed vectors. The remaining necessary polynomial equations, after eliminating h, are
6 Delta Q+5 Delta P-6 Delta c+6 Delta(cX)=0,
6 Delta W-5 Delta P+6 Delta X=0,
6 Delta R+5 Delta P+6 Delta(c(Y+1))=0.
The certificate performs this exact elimination over QQ, rejecting a nonzero constant equation or a Groebner basis {1}. It exhausts 3,204 type/orientation systems in these multiple-one patterns, with **no nonisomorphic residual**. All rejected conditions are necessary consequences of specialization equality; no heuristic root search is used.

## 4. Unique central one (c=1)

Write E_j=[a=j]+[e=j], I_j=[b=j]+[d=j]. The exact formulas are
r7=5+I2+2[I2=2]+2E2+2[E2=2],
f9=2Y+4S+28+24E2+12I2.
The nine (E2,I2) possibilities have distinct r7 values except (1,2) and (2,0), both giving 11. These two types have the same f9 correction, forcing equal Y, whereas one has Y=4 and the other Y>=6. Thus E2,I2 agree, and f9 fixes Y. Since c=1, X is fixed. A positive E2 or I2 fixes the corresponding pair product, hence h=0.

Otherwise all other counts are >=3. Now r8=Y+1+2S+2+I3+2E3. At fixed Y, possible I3 differ by at most one (Y=6 or 7 fixes the flag); hence I3,E3 agree. A positive flag fixes a pair product. If neither is positive, all other counts >=4 and
f10=Y²+8Y+10X+25+2(X²+Y²-P-Q+W+10(X+Y)+14).
With X,Y,c fixed its difference is 2(-6h+5h+5h)=8h, forcing h=0. This completes the central-one family.

## 5. Unique endpoint one (a=1)

Use lowercase flags b2=[b=2], etc. The exact formulas are
r7=3+b2+3d2+2c2+e2+2b2 d2+2c2 e2,
f9=2(Y+d+c)+2S+24+12b2+26c2+30d2+18e2.

### Same two-mask
If the four flags agree, set t=Y'-Y. Since P=e, the distance and f9 equations give
Delta e=Delta d=6h, Delta b=t-6h, Delta c=-t-6h,
e(t-6h)=-h(7+6b').
At t=0 the last equation gives h(7+6b'-6e)=0, impossible modulo 6 unless h=0. If t differs and any flag is positive, e2 or d2 forces h=0, b2 forces t=6h, and c2 forces t=-6h. The displayed W equation excludes each nonzero possibility (in the c2 case 12e=7+6b'). Hence the only remaining case is no twos and a genuine bipartition swap.

Exchange the competitors to t>0. Then c=b+d+t-e from S=2Y+t+1. The Q and W equations simplify to
et=h(6e-7-6b'),  t(d-3e)=3h(3+2t).
In particular h is nonzero. Since there are no twos,
r8=Y+S+2+F, F=[b=3]+3[d=3]+2[c=3]+[e=3],
so t=F-F'>0.

If h>0, the second equation gives d>3e>=9. Also c>3 and d',e'>3. Thus t<=[b=3]+[e=3]<=2. But b=b'-t+6h>=7, so t=1,e=3, making et=h(11-6b')<0, impossible.

If h<0, put H=-h. Then d,e>=6H+3, b'>3; F=[b=3]+2[c=3], t<=3, and c'=c+6H-t>3. Hence F'=3[d'=3]+[e'=3]. The first equation becomes et=H(7+6(c-d')). If c=3, positivity gives d'<=4, and d'=3 would give F'>=3>=F. Thus d'=4, et=H, impossible since e>=6H+3. If c>=4, then t=1,b=3,d',e'>=4. Now e=H(7+6(4-e')). The value e'>=6 makes the right side negative; e'=5 gives e=H. At e'=4 we have e=4+6H=7H, so H=4, and the second equation yields d'=3e'-3H=0. All cases contradict positivity.

### Different two-masks
Apply the exact affine-and-distance elimination of Section 3 with each of b,c,d,e either 2 or >=3. The displayed r7,f9 formulas show that this cutoff is exact. Only compare different masks. In 240 type/orientation systems the certificate leaves the five rows below. A star is a free-type coordinate >=3; free parameters u,v,w in the reduced system are actual free coordinates, not arbitrary scaled unknowns. The checker verifies every listed polynomial as a consequence of the exact rational distance ideal.

| row | left type | right type | swap? | necessary residual |
|---|---|---|---|---|
|1|122**|1**2*|no|u+12v=14|
|2|122**|1**2*|yes|6v³-24v²+17v+4=0|
|3|12**2|1*2**|yes|4u+11v=22|
|4|12***|1***2|no|7u=53|
|5|12***|1***2|yes|see below|

Rows 1 and 3 violate u,v>=3, row 4 violates integrality, and row 2 is 1 at v=3 and strictly positive for v>=4. In row 5 the two affine vectors are
(1,2,u-v+2w+1,v,v-w-1) and (1,u,v,w,2).
Necessary identities are 12u-19v+19w+15=0 and 7(v-w)(v-2w)+3w-27=0. Put j=v-w>=4. Then
w=j+(3j-27)/(7j-3).
For every j>=4 the correction is strictly between -1 and 1, so integrality forces j=9,w=9,v=18,u=13. The resulting vectors (1,2,14,18,8) and (1,13,18,9,2) have r8=88 and 92, respectively, and cannot compare. This closes all endpoint-one cases.

## 6. Unique inner one (b=1)

The exact formulas are
r7=d+5+7[d=2]+2[d=3]+2[e=2],
f9=6S+6d-2a+26+6[a=2]+8[c=2]+42[d=2]+24[e=2].
For r8 use lowercase flags and
r8=2S+(d²+3d)/2+3+2a2+4c2+(c+d+12)e2+(2S+21)d2+8d3+2d4+2e3
    +2a2 c2+2c2 e2+2a2 d2+a2 e2+2a2 c2 e2.

If the four two-flags agree, r7 determines d except the possible pair d=3, d'=5 (or reverse). That pair requires a bipartition swap with S=(3+1)+(5+1)+1=11. At d'=5,b'=1, the three remaining counts sum to 5, below their minimum 6. So d is fixed. Then f9 fixes a. Since W=ad+e, Delta X=Delta W=Delta e, giving 2 Delta e=5h and a Delta e=6h. Nonzero Delta e would give 5a=12, impossible.

For different two-masks, apply Section 3 with a,c,e in {2,>=3} and d in {2,3,>=4}. These are the exact affine regions for r7,f9. The 536 systems leave the following 14 rows. The notation and parameter order (u,v,w,...) match the checker; a star at d has lower bound 4, elsewhere 3.

| row | left type | right type | swap? | residual or immediate obstruction |
|---|---|---|---|---|
|1|21*2*|*122*|no|15v²-108v+196=0|
|2|21*3*|*123*|no|15v²-156v+404=0|
|3|21***|*12**|no|see below|
|4|21***|*12**|yes|3v²+88v+404=0|
|5|21***|*1**2|yes|u=9v-16, c=v-u|
|6|*122*|*1*2*|no|c=2,c'>=3, d'=d, no endpoint twos|
|7|*123*|*1*3*|no|same as 6|
|8|*12*2|*1**2|no|3u=8|
|9|*12*2|*1***|yes|c'=12-v, 5v³-25v²-448v+6716=0|
|10|*12**|*1*2*|yes|e=u+v-13, a'=11-u-v|
|11|*12**|*1**2|yes|5u=-14|
|12|*12**|*1***|no|same as 6|
|13|*12**|*1***|yes|same as 6|
|14|*1**2|*1***|yes|see below|

Row 1 has discriminant -96, row 2 discriminant 96 (nonsquare), row 4 is positive. Row 5 gives c=16-8v<3. Rows 6,7,12,13 have r8 difference -4+2([e'=3]-[e=3])<0. Rows 8,11 violate integrality/positivity. Row 9 has 3<=v<=9 and the displayed cubic is nonzero at all seven integers. Row 10 gives u+v>=16 and u+v<=8 simultaneously.

Row 3 has affine vectors (2,1,-u+w+3,v,u) and (3,1,2,v,w), with identities
2u-6v+3w-6=0,
36v²-48vw+28v+15w²-12w-4=0.
The r8 difference is 2+2([e'=3]-[e=3]), so equality forces u=3 and w>=4. The first equation then gives w=2v and the second reduces to 4(v-1)=0, impossible.

Row 14 has affine vectors
(-u+v-w+6,1,u+w-6,v-2,2), (-u+v-w,1,u,v,w).
Put d=v-2>=4, c=u+w-6. Their r8 difference is d-c-7+2[w=3]-2[d=4]. Equality and c>=3 imply d>=8, so the d=4 flag vanishes. Therefore c=d-7+2[w=3]. Substitution into a'= -u+v-w gives a'=3-2[w=3]. Since a'>=3, w>=4 and a'=3,a=9. The W/P equation reduces to 12v+w=46, impossible as v=d+2>=10. This finishes the inner-one family.

Combining Sections 2–6 and the prior all-counts-at-least-two theorem proves the stated all-positive result. QED.

## Evidence and scope

Local exact certificate PASS: 175 zero-position/count patterns, all 20 one-set reversal types, 768 unique-one flag formula checks, 3,204 multiple-one type/orientation systems, 240 endpoint-mask systems, 536 inner-mask systems; all 19 residuals are eliminated as above. The polynomial checks are rational ideal consequences, not numerical approximations. The all-counts-at-least-two theorem and its sparse-small dependency must also be accepted for the full statement. This is an author-level theorem with independent review and source/priority clearance pending, not an unrestricted solution or an original-source count increment.
