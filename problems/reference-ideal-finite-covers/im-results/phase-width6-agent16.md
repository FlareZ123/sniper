# All-thickness width-six two-group phase balancing

Agent16, 2026-12-03, task #2087. New analytic theorem for the abstract anchored phase model. Independent review and scoped external priority pending; no numbered-original count increment.

## 1. Statement

Let N>=2 and let four additional labels independently have phases a_i in {0,...,N-1}, each routed by an arbitrary label-specific phase map to one of two groups, each group containing one constantly assigned anchor. With the path polynomial Q_A of [anchored phase splitting](anchored-phase-splitting-agent4.md), let H_f be the sum over phase vectors of Q_A Q_B. The ball series is (1+z)^2 H_f/(1-z)^3.

**Theorem.** For every N>=2, the fixed balanced assignment of two additional labels to each group dominates every phase-dependent routing at every cumulative radius R. This closes the abstract phase-model problem at width six, rank two, for every thickness. All profiles are identical precisely for constant balanced routing on the nonzero phases. If some phase has a group occupancy other than 2+2, the first strict loss is R=N; if every phase is individually balanced but routing varies with phase, the first strict loss is R=N+1. In either nonconstant-balanced case loss remains strict at every subsequent radius.

Sections 2–4 give the exact collision-interval/Fourier reduction and parity charge. Sections 5–7 prove the necessary interval inequalities uniformly in N, without computation. The earlier finite certificate through N=25 is preserved as a reproducible check. This theorem concerns the abstract phase model, not unrestricted finite-radius extrema for actual lattices; high-density physical-product rigidity is already known separately.

## 2. A collision-interval expansion, valid for arbitrary multiplicity

Put t=1-z, Z=z^N, X_i=z^a_i, Y_i=z^(N-a_i), U_i=X_i-Z, V_i=Y_i-Z, Q_i=Z+U_i+V_i. Sort phases a_1<=...<=a_p, including zero phases if desired: a zero has Q_i=1, V_i=0 and is first in the order. The path polynomial Q_[1,p] has the recurrence
```
Q_[1,p] = Y_p Q_[1,p-1] + (X_p-Z) product_(i<p) X_i.
Q_[1,p] - product_(i<=p) X_i
 = (Y_p-Z) Q_[1,p-1] + Z (Q_[1,p-1] - product_(i<p) X_i).
```
Both follow by grouping the path vertices/edges according to the final mark. In particular with Q_empty=1,
```
Q_[1,p] = Q_p Q_[1,p-1]
 - t^2 sum_(i<p) K(a_i,a_p) Z^(p-i-1) Q_[1,i-1],
K(a,b)=V_min U_max/t^2
      = sum_(I interval in [1,N-1], a,b in I) z^(N+|I|-1).
```
The second equation telescopes the first. For a zero endpoint K=0. Iteration expresses Q_A as a signed sum of disjoint ordered collision intervals [i,j], each contributing -t^2 K(a_i,a_j) Z^(j-i-1), with Q_h for the remaining uncovered indices. For four marks this includes exactly the disjoint pair-pair correction +t^4 K(a_1,a_2) K(a_3,a_4) when all four are in one group. For groups of sizes (2,2) there is the analogous product of the two collision terms; for (3,1) it is absent.

## 3. Exact Fourier reduction for four labels

Write s_i(a) in {-1,1} for the routing signs of each additional label, D_a=Q_a-Z, E_a=X_a-Y_a, S=sum_(a=0)^(N-1) Q_a, and Ktot=sum_(a,b) K(a,b). For a conditioned phase quadruple a_1,...,a_4 (labels need not be sorted), let x<=y<=v<=u be its sorted phases. Denote the loss relative to all four singleton marks by L_f=(product_i Q_a_i-Q_A Q_B)/t^2. The constant Fourier coefficient will cancel in comparisons. Its nonconstant coefficients, multiplied by 8, are as follows.

For a fixed label pair with phases a,b and other two phases c,d, the pair coefficient is
```
P8(a,b;c,d) = 4 K(a,b) Q_c Q_d
 -2[K(min(a,b,c),max(a,b,c)) D_med(a,b,c) Q_d
    +K(min(a,b,d),max(a,b,d)) D_med(a,b,d) Q_c]
 +K(x,u) D_y D_v +2t^2 K(x,v)K(y,u)
 -2t^2 K(a,b)K(c,d).
```
The coefficient of the product of all four signs is B8=K(x,u) E_y E_v. There are no odd Fourier degrees.

For verification, expand the collision intervals of Section 2. A pair of equal-colored labels contributes K(a,b) times the two other Q's, minus corrections for each same-colored mark between those phases (replace its Q by Z). Thus the first-order collision sum is the sum of same-color pair terms, minus the monochromatic triple terms K_extreme D_median Q_other, plus the all-monochromatic quadruple term K(x,u)D_yD_v. The second-order loss is -t^2 times the sum over the three pair partitions of K_pair K_otherpair whenever both pairs are monochromatic; if all four colors agree, restore the two crossing pair partitions (only the adjacent sorted pairs are admissible). The identities 1[s_i=s_j]=(1+s_i s_j)/2, 1[three agree]=(1+sum three pair products)/4, 1[all four agree]=(1+sum six pair products+product four)/8 and multiplication of the two pair indicators give P8. For the four-way coefficient use K(x,v)K(y,u)=K(x,u)V_y U_v/t^2 and K(x,y)K(v,u)=K(x,u)U_y V_v/t^2. The resulting numerator K(x,u)[D_yD_v-2(U_y V_v+V_y U_v)] is K(x,u)E_yE_v. These formulas include zero phases: a pair involving zero has zero coefficient, and a triple or quadruple with zero extreme has vanishing K.

At each radius R define A_R(a,b)=[z^R]sum_(c,d) P8(a,b;c,d)/t. It is symmetric and zero if either endpoint is 0 or N (extend by zero on the boundary). Define interval coefficients
```
C_R([a,b])=A_R(a,b)-A_R(a-1,b)-A_R(a,b+1)+A_R(a-1,b+1)
(1<=a<=b<N).
```
Telescoping gives A_R(a,b)=sum_(I contains a,b) C_R(I). The exact polynomial used in the checker is
```
sum_(c,d)P8(a,b;c,d)
 = K(a,b)(4 S^2-2t^2 Ktot)
   -4S sum_c K_ext(a,b,c)D_med(a,b,c)
   +sum_(c,d) K(x,u)(D_y D_v+2V_y U_v).
```

For interval I of length l let n_i count positive signs of label i on I and let E_I be the total number of same-color unordered label pairs with phases in I^2 minus 2l^2. Direct expansion gives
```
E_I = (sum_i n_i-2l)^2 + sum_i n_i(l-n_i) >=0.
```
Relative to any constant balanced routing (two signs each), the summed pair contribution to 8[z^R](L_f-L_bal)/t is exactly 2 sum_I C_R(I) E_I. Its four-way contribution is -2 sum_I sum_(phase quadruples in I^4, odd color parity) b_j(y,v), where j=R-N-l+1 and b_j(y,v)=[z^j] E_y E_v/t. This follows by the interval sum for K(x,u) and the fact the product of four balanced constant signs is +1. It is important that the quartic term is signed; simply dropping it or using positivity of the pair kernel would not prove the result.

## 4. A parity-charging lemma

Let W be the number of ordered phase quadruples in I^4 for which b_j=+1, and M the largest fiber size of this set when one labeled phase is fixed. The set is permutation invariant. Its coefficients b_j always belong to {-1,0,1}: put d=min(a,N-a), g=|N-2a|, then E_a=epsilon_a z^d(1-z^g), with epsilon positive on the low side, negative on the high side, and E_a=0 at the central phase. For noncentral inner marks y,v the positive support is the integer interval
```
[d_y+d_v, d_y+d_v+min(g_y,g_v)-1]  (same side),
[d_y+d_v+max(g_y,g_v), d_y+d_v+g_y+g_v-1] (opposite sides).
```

Choose the best constant balanced signs on I (give positive signs to the two largest n_i); let D be the number of mismatching label-phase pairs. Any odd-parity quadruple disagrees with that reference somewhere, so the number of positive-support odd quadruples is at most min(MD,W). We claim
```
min(MD,W) <= [2M^2/(2Ml-W)] E_I   (M>0).
```
For M=0 the loss is zero. To prove the claim normalize by l. Put x<=y for the errors of the two chosen positive labels and v<=u for the errors of the two chosen negative labels; each is a fraction in [0,1], and y+u<=1 by the best-reference ordering. Write d=x+y+u+v=D/l. Then
```
E_I/l^2 = d -2(x+y)(u+v)+2xy+2uv >= d-d^2/2.
```
For d>=1 we also have E_I/l^2>=1/2. For completeness fix y,u and minimize this bilinear expression over 0<=x<=y, 0<=v<=u, d>=1. An interior stationary point is a saddle; edges are affine except the d=1 boundary, where the previous bound applies. At the corner x=y,v=u the value is >=2s-s^2>=3/4 with s=y+u in [1/2,1]. At x=y,v=0 it is 2y+u-4yu+2y^2; minimizing over max(0,1-2y)<=u<=1-y gives either d=1, u=0 (value>=1), or u=1-y (value 1-3y+6y^2>=5/8). The other corner is symmetric, and x=v=0 has d<=1. This proves the claimed lower bound, including degenerate rectangles.

Since W<=Ml by the fiber sum, d0=W/(Ml)<=1. For 0<d<=d0 the ratio min(MD,W)/E_I is at most (M/l)/(1-d/2), increasing up to d0; for d0<=d<=1 use W/[l^2 d(1-d/2)], decreasing; for d>=1 use 2W/l^2, no larger than the bound at d0 since 2d0(1-d0/2)<=1. At d=0 the count is zero. The resulting maximum is exactly the claimed upper bound.

Consequently the following finite integer inequalities suffice for all possible phase maps at every radius:
```
C_R(I)>=0;
C_R(I)*(2 M l-W) >= 2 M^2, for j=R-N-l+1.
```
If M=0 only the first inequality matters. This criterion does not enumerate maps; it accounts for both their imbalance and their internal phase variation.

## 5. Conditional interval kernel factorization (uniform analytic proof)

Use the notation of Section 3, extend P8(a,b;c,d) by zero when a=0 or b=N, and fix I=[a,b] with 1<=a<=b<N. Let
```
r=z^(a-1), s=z^(N-a), u=z^(N-b-1), v=z^b,
F_c=X_c+Y_c for c>0, F_0=2.
```
For a left spectator c<a define
```
P_c=(1+r/s)V_c/t = z^(N-c)[c]+z^(2a-1-c)[c],
B_c=2X_c+t P_c.
```
Here [c]=1+...+z^(c-1) and [0]=0. All displayed quotients after cancellation are polynomials with nonnegative exponents. For a right spectator d>b use the reflected definitions
```
e=N-d, Q_d^* = z^(N-e)[e]+z^(2(N-b)-1-e)[e],
B_d=2Y_d+t Q_d^*.
```
For a spectator in I put B_c=F_c. (Q_d^* is just a positive geometric-interval polynomial, not the earlier path polynomial.)

Define the normalized conditional mixed difference G by
```
z^(N+b-a) t G_I(c,d)
 = P8(a,b;c,d)-P8(a-1,b;c,d)
   -P8(a,b+1;c,d)+P8(a-1,b+1;c,d).
```
Thus C_R(I)=[z^j] sum_(c,d=0)^(N-1) G_I(c,d), j=R-N-|I|+1. The crucial identities are:

* Unless both spectators are strictly on the same outside side, G_I(c,d)=B_c B_d/t.
* For 0<=c<=d<a (both left),
```
G_I(c,d)=4X_c X_d/t + 2X_c P_d + P_c (X_d+Y_d).
```
For two right spectators use reflection and reverse their order. These identities also cover repeated phases and a=b.

Here is a derivation. Write K(x,y)=A_x L_y for x<=y, where A_x=V_x/t and L_y=U_y/t, including A_0=L_N=0. The differences A_a-A_(a-1)=s and L_b-L_(b+1)=v show that the normalized mixed difference of K(a,b) is 1. For the triple term K_ext(a,b,c)D_med(a,b,c), the corresponding normalized difference is
```
T_c = D_c                        (c in I)
T_c = (1-r/s)V_c                 (c<a)
T_c = (1-u/v)U_c                 (c>b).
```
This uses D_a-D_(a-1)=t(s-r), and its reflection at b. In every case 2Q_c-T_c=B_c, including c=0. Consequently the normalized mixed difference of P8 is
```
B_c B_d - T_c T_d + W_cd - 2t^2 K(c,d),
```
where W_cd is the normalized mixed difference of K(x,u_max) w(y,v_mid), with w(y,v_mid)=D_y D_vmid+2 V_y U_vmid and x<=y<=v_mid<=u_max the sorted four phases. To avoid a naming ambiguity, the variables u,v in the first displayed formula remain z-powers.

For c<=d both in I, W_cd=w(c,d)=T_cT_d+2t^2K(c,d). If c<a and d in I, differentiation of w(a,d) in its first argument gives t[(s-r)D_d+2s U_d], and the outer K difference supplies V_c/(ts); hence W_cd=T_cT_d+2V_cU_d. The right-hand version follows by reflection. If c<a and d>b, the outside extrema stay c,d and the mixed difference of w(a,b) is
```
t^2[(s-r)(v-u)+2sv].
```
After normalization by sv and multiplication by A_c L_d this again gives W_cd=T_cT_d+2V_cU_d. Finally if c<=d<a, the outer K difference and derivative of w(d,a) give
```
W_cd=(V_c/s)[s D_d-r(D_d+2V_d)].
W_cd-T_c T_d-2V_c U_d
     =-(1+r/s)V_c[U_d+(r/s)V_d].
```
Expanding B_c B_d with B_c=2X_c+(1+r/s)V_c and using 2X_d-U_d+V_d=X_d+Y_d yields the stated same-side formula. Equalities at ties do not alter any sorted expression; endpoint 0 or N has vanishing K and the same formulas. This proves the factorization.

**Conditional sign and early coefficient comparison.** Every G_I(c,d) has nonnegative coefficients at every j, and for 0<=j<N,
```
[z^j] G_I(c,d) >= [z^j] F_c F_d/t.
```
For two inside spectators this is equality. For one left and one inside, B_c-F_c=U_c+(r/s)V_c for c>0, a nonnegative multiple of t (meaning its quotient by t is a nonnegative polynomial); for c=0 the difference is zero. Multiply by F_d/t. Reflection handles one right and one inside.

For two left spectators the explicit same-side formula is nonnegative. At j<N, the four monomials of F_c F_d for positive c<=d have exponents c+d, N+c-d, N-c+d, 2N-c-d. The third cannot contribute below N. The first is covered by 4X_cX_d/t. The second is covered by 2X_c z^(N-d)[d], whose coefficient is 2 from N+c-d to N+c-1. The fourth is covered by z^(N-c)[c] Y_d, whose interval ends at 2N-d-1>=N. These cover every contributing coefficient separately. If c=0<d, the required two copies of X_d/t and Y_d/t are covered by 4X_d/t and 2z^(N-d)[d] respectively below N. For c=d=0 equality holds. Reflect for two right spectators.

It remains to examine opposite outside spectators c<a, d>b, with e=N-d. Their expression is
```
G=4z^(c+e)/t+2z^c Q_d^*+2z^e P_c+t P_c Q_d^*.
```
Each of the four products of geometric intervals in t P_c Q_d^* has coefficients in {-1,0,1}; for z^A[c] and z^B[e] the negative interval starts at A+B+max(c,e). Since c+e<=N-2, at least one of c,e is <=N/2, and both shifts of its geometric intervals are at least that phase. Hence any negative coefficient occurs only at j>=c+e, where the base term is 4 and compensates all four possible negatives. If c=0 the product term vanishes. This proves nonnegativity.

For j<N only the product of the second geometric intervals can have a negative coefficient: any first interval shift N-c or N-e, together with the max(c,e) factor, makes the negative start >=N. Thus at j>=c+e the base term is still at least 3 after all negatives. For positive c,e, the comparator F_c F_d/t has below N the base c+e and at most one of the two cross exponents c+N-e, N-c+e (their sum is 2N); the fourth exponent 2N-c-e is >N. At j<c+e there is no negative product coefficient, and any cross term is paid by 2z^c z^(N-e)[e] or 2z^e z^(N-c)[c], respectively, whose intervals last to at least N-1. This proves the comparison. If c=0, use G=4z^e/t+2Q_d^* and the same two-interval argument as for a zero left spectator.

**Uniform bounds on the interval coefficients.** The factorization contains no negative powers after normalization; for j<0 C_R(I)=0. Summing the early comparison and using sum_c F_c=2[N] gives
```
C_R(I)>= [z^j]4[N]^2/t = 2(j+1)(j+2),  0<=j<N.
```
For j>=N, restrict the nonnegative spectator sum to c,d in I. The four monomial exponents in F_c F_d occur in two complementary pairs summing to 2N. At least two are <=N (with multiplicities), so each ordered choice contributes at least 2. Thus C_R(I)>=2 l^2 for all j>=N. This uniform conditional proof replaces the earlier finite interval sign check.

## 6. Uniform payment for the signed four-way loss

For a fixed phase quadruple in I^4, the number of equal-color unordered label pairs minus 2 is 0 for 2+2, 1 for 3+1, 4 for 4+0. It always dominates the indicator of odd color parity. Summing over I^4 therefore bounds the positive-support odd count by l^2 E_I, independently of j. Section 5 immediately pays it strictly whenever E_I>0 and j>=N. For j<N write B=2(j+1)(j+2). If l^2<B it is also paid strictly, and if j=0,1 the quartic positive support is empty. Remains 2<=j<N and l^2>=B, so l>=4j/3 and in particular l>=j.

The following elementary counting bound handles these long intervals. Let j=2h+epsilon with epsilon in {0,1}, h>=1. At j<N opposite-side inner marks never have positive coefficient (their positive interval starts at N+|d_y-d_v|). A positive low-side pair must have its two middle phases y+v_mid<=j; high-side pairs satisfy the reflected condition. Define these three counts for ordered positive integers:
```
T3 = # triples whose two largest entries sum <=j,
M0 = # triples in [1,l]^3 whose two smallest entries sum <=j,
W0 = # quadruples in [1,l]^4 whose middle two entries sum <=j.
```
Since l>=j, T3 is unchanged by restricting to [1,l]. Shifting an interval down to [1,l] can only increase the low-event count, and reflection proves the high-event bound. Thus W<=Wstar=2W0. For a fixed spectator phase on the low side, the low-event fiber is at most M0 by replacing that phase with 1 and shifting the other three down. The high event requires all other three phases high, and after reflection their largest two must sum <=j, giving at most T3. The same argument applies on the high side or the central phase (M0>=T3). Hence M<=Mstar=M0+T3.

Classify the entries by whether they exceed h. For T3 either all three <=h, or a unique largest entry >h and the other two <=j-largest. For M0 and W0, if two entries exceed h their smaller value must be <=j-x, where x is respectively the single smallest entry or the larger of the two small entries. Counting the 3 or 6 choices of positions gives the exact formulas
```
T3=h^3+3 sum_(x=1)^(j-h-1) x^2,
M0=h^3+3(l-h)h^2+3 sum_(x=1)^h [(l-h)^2-(l-j+x)^2],
W0=h^4+4(l-h)h^3+6 sum_(x=1)^h (2x-1)[(l-h)^2-(l-j+x)^2].
```
In particular
```
epsilon=0:
 Mstar=-4h^3+6h^2 l+3h^2-3hl
 Wstar=-16h^4+16h^3l+16h^3-12h^2l-8h^2+4hl+2h
epsilon=1:
 Mstar=-4h^3+6h^2 l-3h^2+3hl
 Wstar=-16h^4+16h^3l-16h^3+12h^2l-8h^2+4hl-2h.
```

We claim B(2 Mstar l-Wstar)>2 Mstar^2 whenever l>=4j/3 and h>=1. For an explicit positive polynomial verification, substitute l=4j/3+v, h=u+1 with u,v>=0, and multiply the difference by 9/(2h). The resulting polynomial A2(u)v^2+A1(u)v+A0(u) has the following coefficients:
```
epsilon=0:
 A2=108u^3+1080u^2+1647u+567
 A1=144u^4+3420u^3+8946u^2+7740u+1998
 A0=48u^5+2952u^4+11103u^3+15669u^2+9441u+1935

epsilon=1:
 A2=108u^3+1296u^2+3375u+2511
 A1=144u^4+3780u^3+16074u^2+24732u+12942
 A0=48u^5+3096u^4+18639u^3+43965u^2+46689u+18711.
```
All coefficients are positive and the constant is strictly positive. These are direct expansions of the displayed formulas, not a finite parameter test. Therefore 2 Mstar l-Wstar>0. For M>0, the quantity 2M^2/(2Ml-W) is increasing in M on M>=W/l, and increasing in W where the denominator is positive (differentiate, or cross multiply). First increase M to Mstar holding W fixed (W<=Ml), then increase W to Wstar; positivity of the final denominator is just established. The result is strictly below B. By Section 4 the positive-support odd count is thus strictly below B E_I whenever E_I>0. For M=0 there is no loss. This proves the uniform payment in all cases, with strictness for each interval having E_I>0 and j>=0.

## 7. Conclusion, sharp equality and onset

For any R, the exact Fourier identity in Section 3 expresses 8[z^R](L_f-L_bal)/t as a sum over intervals of twice the paid imbalance minus the signed odd loss. Every summand is nonnegative by Sections 5–6; if E_I>0 and R>=N+|I|-1, that summand is strictly positive. If E_I=0, each label is constant on I and there are two labels of each sign, so odd parity cannot occur there. If R<N+|I|-1 neither term contributes. Multiplying by (1+z)^2 gives the asserted all-radius ball comparison.

The first strict loss is exactly N+min_(I:E_I>0)(|I|-1), if any such I exists. For singleton I={a}, E_I is (number of positive routes at a minus 2)^2. If every singleton balances but any label varies over nonzero phases, there is a consecutive phase pair on which it changes, and its individual variation makes E_I>0 for that length-two interval. Otherwise every nonzero routing is constant balanced and every E_I vanishes. This proves all equality and onset assertions in Section 1. Strictness persists at every later radius because the same interval gives strict payment for every j>=0.

## 8. Reproduction, scope and preserved finite certificate

The original [exact finite certificate](../sims/phase_width6_agent16.py) checks C_R(I)>=0 and C_R(I)(2Ml-W)>=2M^2 using integer convolution and exact fiber multiplicities. All polynomial degrees are at most 4N-2; C_R(I)=4N^2 in the cumulative tail, and quartic support vanishes for j<0 or j>=2N. The earlier finite checkpoint verified N=2,...,25 with 202,800 interval coefficients and 102,700 parity-charge inequalities PASS. The uniform proof supersedes that cutoff without discarding the reproducible certificate. [Independent formula diagnostic](../sims/phase_width6_uniform_check.py) passed 15,015 conditional mixed-difference identities and 156,156 early coefficient comparisons at N=2,...,12, including repeated marks, zero phases and interval boundaries. Neither test is a premise of the analytic theorem.

The simpler majority-triple charge used during exploration fails for some N>=22, and pointwise two-label polarization need not be a coefficientwise cumulative inequality with arbitrary fixed spectator multisets; neither obstruction invalidates the uniform conditional interval method. The remaining abstract phase frontier is general rank-two width >=7 beyond the known N=2,3,4 cases, and higher rank beyond established ranges. Actual low-density unrestricted finite-radius lattice extrema and exact sphere extrema remain open. Independent review and scoped external priority pending; no original numbered-solution count increment.
