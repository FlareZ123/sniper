# Reconstruction for five-spine caterpillars with at most one count two

**Theorem (Agent 6, 2026-12-15).** Let two caterpillars have five non-leaf spine vertices, with all five leaf counts at least two and at most one leaf count equal to two, in each tree. Their fourth t-principal specializations are equal only when they are isomorphic. In particular all five-count vectors with entries >=3 are reconstructed, as are comparisons with and between the three possible positions of a unique 2. The theorem is unbounded in the other leaf counts. It is not the unrestricted source conjecture.

## 1. Data and coefficient identities

Use the notation F_j, R_k, f_i=[q^i]F_4, r_i=[q^i]R_3 and D from [central-zero PS4](central-zero-ps4-agent6.md). Write the vector (a,b,c,d,e) in spine order, put X=a+e,Y=b+d,S=X+Y+c,P=ae,Q=bd,R=ab+de,W=ad+be. Then
[z³]D=2+S+c+R+cY,
[z^4]D=1+S-c+cX+Q,
[z^5]D=X+W, [z^6]D=P.
Equal specializations have equal S, D'-D=h z²(z-1)(z+1)(2z+1)(3z+1), h integer. With Delta=primed minus unprimed,
Delta P=6h,
Delta Q=-5h+Delta c-Delta(cX),
Delta R=-5h-Delta(c(Y+1)),
Delta W=5h-Delta X.
The unordered bipartition sizes are Y+3,S-Y+2; therefore Y'=Y or S-Y-1.

Write E_j=[a=j]+[e=j], I_j=[b=j]+[d=j], C_j=[c=j]. Here E2+I2+C2<=1. There are four types N (no 2), E (one endpoint 2), I (one inner 2), C (central 2).

The following are exact throughout this subfamily:
r7=1+I2,
r8=Y+1+2E2+4C2+I2(Y+3)+I3+2I2 I3,
f9=2Y+12+6E2+8C2+12I2.

For r9 start from g9=2(X+c)+Y(Y-1)/2+1 and add:
* E2(S+2), C2(2S+4);
* if b=2, 2(X+c)+d²/2+7d/2+6 (reflection if d=2);
* 2E3+4C3+I3(Y+3)+I4;
* 8 if {b,d}={2,3}, 2 if b+d=6 and both in {2,3,4};
* 2 for each of the nonadjacent pairs (a,c),(c,e),(a,d),(b,e) summing to 5;
* 1 if a+e=5.
For f10 start from Y²+8Y+10(X+c)+c+14 and add:
* if a=2, 2S+2c+2d+18 (reflection if e=2);
* C2(4S+24);
* if b=2, 6S+6Y+7-2a (reflection if d=2);
* 6E3+8C3+14I3.

For f11 we need two scoped formulas. Put
6G=21X²-24P+30R+42W+30Xc+99X+2Y³+27Y²-12Q+36cY+79Y+24c²+108c+72.
If endpoints >=4 and inners >=5, then
f11=G+6E4+8C4+(4(X+Y)+44)C3+J C2,
J=2(X²+Y²-P-Q+W+13(X+Y)+32).
If b=2,d=8,e>=12,c>=7,a>=4, then f11=G+6[a=4]+K, where
K=a²+4ad+27a+2c²+4cd+2ce+28c+7d²+4de+26d+2e²+28e+62.

All identities follow by summing q^(sum of spine colors) times the leaf palette factors as in the central-zero proof. In particular a zero-colored spine position contributes a positive minimum degree per leaf. At degree <=11 the corresponding leaf count can take only finitely many values; all nonzero-colored positions retain arbitrary symbolic exponents. Palettes without 0 contribute nothing, since n>=15 here. The exact [symbolic certificate](../sims/check-positive-sparse-ps4-agent6.py) checks 92 exhaustive zero-position/count cases for each of r7,r8,r9,f9,f10 and all 20 relevant cases of f11. It also checks the two algebraic residual identities below. These are universal identities, not interpolation or bounded-order testing.

## 2. Comparisons of the same type

r7 identifies type I. When two types agree, f9 gives equal Y, and r8 gives equal I3. Whenever Y is fixed and I3 is fixed, I4 differs by at most 1 if I2=0: if one inner is 3 the other is determined, and if both are >=4 then I4=2 is possible only at Y=8, when both are necessarily 4.

We will use the observation that equal Y,c and h=0 imply isomorphism: X and both products P,Q agree, and R-W fixes the relative orientation of the endpoint and inner pairs up to reversal.

### N versus N

From r9 with fixed Y,I3 we get 2E3+4C3+I4 equal, so I4 agrees by parity and the preceding bound, as does E3+2C3. f10 gives equal c+6E3+8C3. Thus c-4C3 agrees. Its value for c=3 is -1 and otherwise >=4, so c,C3,E3 agree. If E3>0, X and a fixed endpoint 3 determine P, giving h=0. If I3+I4>0 then Q fixed similarly gives h=0. Otherwise endpoints >=4, inners >=5; the f11 formula applies. With X,Y,c fixed, Delta G=(-24(6h)+30(-5h)+42(5h)-12(-5h))/6=-4h. Therefore -4h+6 Delta E4=0. Integer h requires Delta E4 even; a nonzero even difference is impossible at fixed X (E4=2 forces X=8, hence both endpoints 4 in each). So h=0.

### C versus C

c=2 fixed. r9 with Y,I3 fixed gives equal 4E3+I4, because each endpoint 3 also gives the endpoint-center sum-5 correction. The same bound determines E3,I4. If E3+I3+I4>0, a pair product is fixed, and h=0. Otherwise Delta G=-4h and Delta J=2(-6h+5h+5h)=8h, so 4h+6 Delta E4=0. Again parity and fixed X force h=0.

### E versus E

Orient a=a'=2. If h=0 then P=P' gives X fixed and c fixed. Otherwise exchange competitors to h>0. Since Delta P=6h, e'=e+3h and c'=c-3h. The identity W=2Y+b(e-2) gives, with u=b-b',
u(e-2)=h(3b'-2)>0.
Thus u>0, d'=d+u. Also
Delta Q=u(b'-d)=h(3X'-3c-8)
by the distance identity for Q. If I3>0 then Q fixed (Y fixed), making 3(X'-c)=8 impossible. Therefore I3=0. The r9 equality gives
-3[e=3]+6[c'=3]+Delta I4=0,
since e'>=6,c>=6 and neither inner is 3. As |Delta I4|<=1, both flags vanish. Now f10 equality reduces to -9h+2u=0. Combining with the W equation yields 9(e-2)=6b'-4, impossible modulo 3.

### I versus I

Orient b=b'=2. Then d=d'=Y-2, Q fixed, so h=0. The distance equation at z^4 gives c(X-1)=c'(X'-1), and X+c=X'+c'. Hence c'=c or c'=X-1, X'=c+1. In the first case done. In the second, exchange competitors to delta=c'-c>0. From X+W=3X+(d-2)a fixed, with u=a'-a,
(d-2)u=3delta.
Thus u>0; P'=P yields e=(a+u)(d+1)/3 and e'=a(d+1)/3. In particular e'>=4,e>e', a'>=4 and c=X'-1=a'+e'-1>=7. The r9 equality now gives -2[a=3]=0 (all other small-position contributions are the same). Hence a>=4. f10 gives delta-2u=0, forcing d=8. The only possible form is
(a,2,4a+u-1,8,3(a+u)) versus (a+u,2,4a+3u-1,8,3a), a>=4,u>=1.
The scoped f11 formula gives
Delta f11=-3u(2a+u-6)-6[a=4]<0.
The polynomial difference of G+K is checked exactly by the certificate. Contradiction.

## 3. Comparisons of distinct types

Type I cannot compare to any other by r7. For types C,E,N define w=4,3,0 respectively. f9 gives Y+w fixed; hence orient the comparison from larger w to smaller w, and t=Y'-Y=w-w'>0. The swap gives S=2Y+t+1, X+c=Y+t+1 and X'+c'=Y+1. The r8 equality gives I3'-I3=E2'-E2.

### C to N (t=4)

Here c=2,I3'=I3. f10 gives c'-38+6(E3'-E3)+8[c'=3]=0, which excludes c'=3 (even the maximal correction 12+8 is too small). The r9 equality is
0=-16+2E3'-4E3+4I3+Delta I4.
The right side is at most -16+4+8+2=-2. Contradiction.

### E to N (t=3)

Orient a=2. Then I3'=I3-1, so I3=1 or 2. Using the r9 formula, its difference is
3I3-15-2[I3=2]+2E3'-3[e=3]+4[c'=3]-6[c=3]-2[d=3]+Delta I4.
For I3=1 this is at most -12+4+4+2=-2. For I3=2, d=3, so at most -11+4+4-2+2=-3. Contradiction.

### C to E (t=1)

Orient a'=2. Now c=2,X=Y, c'+e'=Y-1, and I3'=I3+1. Since c',e'>=3, Y>=7. If I3=1 then I3'=2 forces Y'=6,Y=5 impossible. Thus I3=0, Y>=8, I3'=1. Original E3<=1 since X=Y>=8.

f10 gives
0=-2Y+3c'+2d'+1+6([e'=3]-E3)+8[c'=3].
If d'=Y-2, the expression is at least 3c'-3-6+8[c'=3]>0. Hence d'=3,b'=Y-2>=6, and I4'=0.
The r9 equality reduces to
3[e'=3]+6[c'=3]=4E3+I4.
The two primed flags cannot both hold (would give Y=7). If only e'=3, the left side 3 cannot be represented on the right, since E3<=1,I4<=2. If only c'=3, then E3=1,I4=2, so Y=8; original endpoints 3,5 and prime endpoints 2,4 give Delta P=-7, impossible modulo 6. Thus neither flag holds, E3=I4=0, and f10 gives 3c'=2Y-7.

We now have Y=3m+2, c'=2m-1,e'=m+2 and X'=m+4 for an integer m>=3 (original b,d>=5). Put H=-h. Substituting these into the distance equations gives
P=6H+2m+4,
Q=2m²+8m-5-5H,
W=3m²+4m+8+5H.
Both original pair sums are Y, so (Y²-2W)^2=(Y²-4P)(Y²-4Q). Dividing the difference by 4 and expanding yields
145H²+(-54m²-160m+264)H+50m³-45m²-108m+108=0.
Its discriminant is 4D(m), where
D(m)=729m^4-2930m³+5797m²-5460m+1764.
An integer H requires D(m) to be an integer square. This is impossible for every integer m>=3. For 3<=m<300000 the exact isqrt loop in the certificate checks every integer (no missing endpoints). For m>=300000 let
L=27m²-(1465/27)m+1039894/19683.
The exact identity
D-L²=1160(91264239m-343077404)/387420489
shows 0<D-L²<274m. Also L>=26m², so
0<sqrt(D)-L=(D-L²)/(sqrt(D)+L)<274/(26m)<1/19683.
But L has denominator dividing 19683 and numerator congruent to 340 mod 729, hence it is not an integer and its distance from any integer is at least 1/19683. Contradiction. The finite prefix and analytic tail together exclude all integers, not merely sampled values.

This exhausts the possible type comparisons and completes the theorem. QED.

## Evidence and limits

Local exact checker PASS (92 cases each of five coefficients; 20 scoped f11 checks; two polynomial residual identities; 299997 exact nonsquare tests and explicit rational bound for the infinite tail). The proof remains at author level, pending independent review and scoped source/priority clearance. It does not cover leaf count 1 or two or more counts 2, zero positions, or comparisons with longer spine length. No original solution count claimed.
