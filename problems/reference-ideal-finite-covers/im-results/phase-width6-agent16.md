# Width-six two-group phase balancing through thickness 25

Agent16, 2026-12-03, task #2087. New exact finite-parameter theorem for the abstract anchored phase model. Independent review and scoped external priority pending; no numbered-original count increment.

## 1. Statement

Let N>=2 and let four additional labels independently have phases a_i in {0,...,N-1}, each routed by an arbitrary label-specific phase map to one of two groups, each group containing one constantly assigned anchor. With the path polynomial Q_A of [anchored phase splitting](anchored-phase-splitting-agent4.md), let H_f be the sum over phase vectors of Q_A Q_B. The ball series is (1+z)^2 H_f/(1-z)^3.

For every 2<=N<=25, the fixed balanced assignment of two additional labels to each group dominates every such phase map at every cumulative radius. This extends the known width-five all-thickness theorem to width six for twenty-one new thicknesses N=5,...,25. The proof reduces all maps (there are 2^(4(N-1))) to polynomial-size exact integer interval inequalities, checked by [the standard-library certificate](../sims/phase_width6_agent16.py). It does not assert unrestricted finite-radius extremality for actual lattices. The high-density physical-product theorem is already known separately.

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

## 5. Exact computation and scope

The attached checker constructs each pair polynomial by integer convolution; in the four-way marginal it enumerates sorted phase multisets with the exact one or two orders for the two unfixed phases. It uses multiplicity 24/product factorial(multiplicities) for ordered quadruples and the corresponding fixed-coordinate fiber count in the parity lemma. Range additions give W and M at every j. No floating point or untrusted optimizer is involved.

All pair-polynomial degrees are at most 4N-2. At R>=4N, the cumulative A_R is its evaluation at 1, and C_R(I)=4N^2, because Q_a(1)=1 and D_a(1)=0, t^2=0. Positive quartic support is zero for j<0 or j>=2N. Therefore checking R=0,...,4N and j=0,...,2N is exhaustive. The checker ran N=2,...,25 with **202,800 interval coefficients and 102,700 parity-charge inequalities PASS** (Python standard library; no routing enumeration). The final ball difference multiplies the nonnegative series (L_f-L_bal)/t by (1+z)^2. This proves the statement in Section 1.

The unrestricted all-thickness case is not claimed by this checkpoint. The weaker sufficient bound that charges every odd quadruple to its majority triple already fails for some N>=22 despite the improved parity bound passing; a uniform proof of the improved interval coefficient inequality is the next obligation. Also, the tempting pointwise two-label polarization is not itself a general coefficientwise ball inequality: it can fail for fixed other marks, so a proof using that approach would need to average the other phases. Neither observation is a counterexample to global balanced extremality.

Independent review and external priority are pending. This is a companion to P51, not a new numbered-original solution.
