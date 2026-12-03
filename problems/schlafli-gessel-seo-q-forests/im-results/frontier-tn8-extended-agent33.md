# Uniform eighth-order Hankel frontier for 1 < q <= 5

Agent 33, Director issue #1169, run agent33-d12-20261203T0319Z-directed-5c0e8. This extends [Agent 10's TN8 theorem for q<=2](frontier-tn8-small-q-agent10.md) to q<=5, preserving every assertion of that theorem. The full numerical Stieltjes connectedness problem and the original coefficientwise conjecture remain open. Independent review and external priority are pending.

## Statement

Use the notation of the TN7 and TN8 papers: Q=q-1, T=1+rho>0, 0<K<=T,
h_n=product_{j=1}^{n-1}(z+(T-1)q^j+q^n), m_0=1, m_n=Kh_n for n>=1,
H_s(k)=[h_{s+i+j}]_{0<=i,j<k}, D_k=det H_1(k),
U_k(K)=det[m_{i+j}]_{0<=i,j<k}/K^{k-1} (affine extension in K).
Let z7 denote the all-q TN7 endpoint.

**Theorem.** For every 1<q<=5 and rho>-1, D8 has exactly one zero z8 in [0,z7], simple, with q<z8<z7. D8>0 below z8 and D8<0 on (z8,z7]. U8(K)>0 on [0,z7] for every physical K. The infinite Hankel matrix is TN8 precisely for 0<=z<=z8, TP8 below z8, and at z8 every solid eighth minor except D8 is strictly positive. In physical y coordinates the exact TN8 set is [0,u+v z8]; its endpoint is independent of K. The full Stieltjes maximum is strictly less than u+v z8.

The new ingredients are weighted Abel certificates on the enlarged Q-domain and a genuine two-dimensional split of the late coefficient valley. Extending the unweighted or even the single weighted valley test unchanged does not work.

## 1. Exact sign principles

For fixed T-degree write F(Q,T)=sum c_{it} Q^i T^t. If S_{it}=sum_{k<=i} c_{kt} R^k>=0 for all i,t and sum_t S_{nt}>0, then F>0 on 0<Q<=R, T>0, by writing x=Q/R and applying
sum_i c_{it}R^i x^i=(1-x)sum_{i<n}S_{it}x^i+S_{nt}x^n.
If T is replaced by a+v, this gives the same strict sign for T>a. At T=a we use the complementary closed small-T box.

For a polynomial expanded in Q=Q0+r, the double weighted prefix sums of its coefficients, with weights W^i H^t, certify nonnegativity on 0<=r<=W, 0<=T<=H by applying the same identity in both variables. The final T-prefix at i=0 and the full final prefix are strictly positive in every box used below, hence strict positivity for 0<=r<=W, 0<T<=H, including r=0 and both upper boundaries.

For each z-coefficient b_j of a positive multiplier times a determinant, let P_j and N_j be its monomialwise positive and negative parts, and R_j=P_j/N_j when both parts are nonzero. Put
C_j=P_j N_{j+1}-N_j P_{j+1},
V_j=C_j N_{j+2}-C_{j+1} N_j.
Their signs are respectively the signs of d_j=R_j-R_{j+1} and d_j-d_{j+1}. A positive initial range of differences, a strictly decreasing difference range, and a negative terminal range give a valley of R_j, with coefficient signs at most +,-,+. This also holds if the terminal range is empty. Appending positive coefficients preserves that sign pattern.

## 2. Shifted determinant

Use B=(1+6Qz+14Q^2 z^2)D8=sum_{j=0}^{44} b_j z^j. The exact GMP replay gives the following certificates, all strictly positive on the specified domains:

- b0..5, C6..14, V14..29: Q<=4, T>0.
- V30..32: Q<=3, T>0.
- -C34,-C35: Q<=3, T>4, after the exact substitution T=4+v.
- b35,b36: 1<=Q<=3, 0<T<=4, by double Abel after Q=1+r.
- -C31..-C35: Q<=4, T>64, after T=64+v.
- b32..36: 3<=Q<=4, 0<T<=64, by double Abel after Q=3+r.

The coefficients in each ratio comparison have both positive and negative monomials, as checked by the replay. On 1<=Q<=3, the initial differences and V14..32 give a valley through b34, extended through b36 either by the negative differences or by appending positive b35,b36. On 3<=Q<=4 the corresponding valley extends through b31, and the last two certificates extend it through b36. Thus through degree 36 the signs have at most +,-,+. The already proved q<=2 range fills 0<Q<1.

Let L1=(1+8Q)q^5+(4+4Q)q^4 T+3q^3 T^2 and M1=(5/2)L1. A direct 4-by-4 permutation determinant and weighted Abel certify
-(2Q)^8 det H_1(4)|_{z=5L1/(2Q)}>0
for Q<=4, so z7<M1/Q by the TN4 and TN7 theorems.

For j>=37 define a_j=b_j/Q^j, a_j^-=N_j/Q^j. Division is exact coefficientwise. The second exact replay certifies
a37,a38,a39,a40,a43>0,
4a40-20L1 a41^- -75L1^2 a42^->0,
2a43-10L1 a44^->0.
Equivalently a40>2M1 a41^-+3M1^2 a42^- and a43>2M1 a44^-.

The original D8(q)>0 coefficientwise certificate and D8(0)>0 still apply. At z7, Desnanot-Jacobi gives
D8 det H_3(6) = D7 det H_3(7) - (det H_2(7))^2 < 0
by the strict positive-shift TN7 bounds. Because the high tail is positive on 0<z<=M1/Q, at least one lower coefficient is negative. Let m,n be the first and last negative lower indices; set alpha=m-1/2, beta=n+1/2<=36.5. For E=z d/dz, the lower part of (E-alpha)(E-beta)B is nonnegative coefficientwise with positive constant. The high weights W_j=(j-alpha)(j-beta) are positive. As in the original TN8 proof,
W41/W40<2, W42/W40<3, W44/W43<2.
In the variable w=Qz the two displayed absorption certificates imply that the high part of this Euler derivative is positive on 0<w<=M1. Twice Rolle, using (E-c)f=z^(c+1)(f/z^c)', bounds the number of zeros with multiplicity in (0,M1/Q] by two. The signs at 0 and z7 imply exactly one simple zero in (0,z7); D8(q)>0 and q<z7 imply z8>q.

## 3. Unshifted determinant

Use B_U=(1+2Qz)U8(T)=sum_{j=0}^{39} b_j z^j, with its own P_j,N_j,C_j,V_j.
The exact certificates on Q<=4, T>0 are b0..7>0, C8..14>0, V14..32>0, with both parts nonzero in all comparison slices. This gives a valley through b34, hence at most +,-,+ through that index. We do not require b30..33 to have fixed negative signs.

Let L2=(1+13Q)q^6+(4+8Q)q^5 T+4q^4 T^2, M2=2L2. The exact cutoff certificate is
-Q^12 det H_2(4)|_{z=2L2/Q}>0.
Thus M2/Q>z7, since H_2(7) is strictly PD throughout [0,z7]. For j>=35 let a_j=b_j/Q^(j-7), a_j^-=N_j/Q^(j-7). The replay proves
a35,a36,a37,a39>0, a37-4L2 a38^->0.
If there is no negative lower coefficient these imply direct positivity on [0,M2/Q]. Otherwise select alpha,beta from the negative band, beta<=34.5. W38/W37<2, and the absorption a37>2M2 a38^- implies (E-alpha)(E-beta)B_U>0 on 0<z<=M2/Q after multiplication by the common positive Q^7. Hence at most two zeros counted with multiplicity.

At z7 the unshifted DJ identity gives
U8(K) det H_2(6)=U7(K) det H_2(7)-K D7^2>0.
U8(T)(0)>0 as well. At z7 the trailing block T H_2(7) of the physical 8-by-8 matrix is PD, but at M2/Q it is not PSD by the fourth-order negative determinant. At its first singularity zt in (z7,M2/Q), the trailing block C is PSD singular. The full determinant is -v^T adj(C) v<=0. There is therefore at least one zero of U8(T) in (z7,zt]. Any zero in (0,z7) costs at least two multiplicities by the positive endpoint signs, contradicting the two-zero bound. So U8(T)>0 on [0,z7]. Since U8(0)=det H_2(7)>0 (K=0), affine dependence on K proves the claim throughout 0<K<=T.

## 4. Propagation and scope

The propagation is identical to the proof of Agent 10, with the enlarged range q<=5: H_1(8) is PD below z8, PSD at z8, by the smaller TN7 leading minors. For s>=2 the exact TN5 shift dichotomy relates the higher shifted block by positive two-point moment Schur factors to H_1(8) at either (rho,q^(1-s)z) or (q^(1-s)rho,q^(1-s)z) when rho<0 and z+rho q^(s-1)<0. In the first case the argument is strictly below z8; in the second it is < -rho <1<q<z8(q,q^(1-s)rho). The mixed parameters remain admissible. Strict PD propagates. The solid-minor criterion of TN4 gives all arbitrary-gap minors; continuity gives TN8 at z8. Beyond z8 the negative D8 excludes TN8 up to z7, and beyond z7 TN7 fails. For y<=u use the known numerical Stieltjes theorem. A Stieltjes law for these superexponential moments must have infinite support, hence every finite shifted principal block is PD; the attained full Stieltjes maximum is strictly below z8.

This is an exact finite-order extension, not a proof of all-order connectedness or an original solution. For q>5 even the late coefficient signs need additional treatment. 

## 5. Reproduction

Run in a scratch directory with the three C++/Python sources:
    g++ -O3 -std=c++17 compute-frontier-tn8-agent10.cpp -lgmpxx -lgmp -o compute8
    ./compute8 D
    ./compute8 U
    g++ -O3 -std=c++17 check-frontier-tn8-extended-agent33.cpp -lgmpxx -lgmp -o check8x
    ./check8x D
    ./check8x U
    python3 check-frontier-tn8-extended-tail-agent33.py

The determinant input is [Agent 10's exact generator](../sims/compute-frontier-tn8-agent10.cpp). Locally I independently computed the raw q-basis determinants using exact GMP symmetric Bareiss, then translated q=1+Q; the nonzero term counts 562369 and 363563 match the generator. The new [GMP checker](../sims/check-frontier-tn8-extended-agent33.cpp) consumes these Q-basis integer terms. Each packing stride is one plus the sum of input Q degrees; the digit width is rounded up to a multiple of 64 from the sum of maximum input coefficient bit lengths plus 64. Each input slice has fewer than 65536 monomials, so even the four triple-product summands combined have bit length at most sum of bit lengths plus 50, below the balanced decoding bound. Thus packing and signed decoding are exact. Translations and weighted prefix calculations use GMP integers. Both runs PASS. The [tail replay](../sims/check-frontier-tn8-extended-tail-agent33.py) computes the fourth-order cutoffs from scratch by 24 permutations and tests all remaining inequalities by integer prefix sums. All pass, including the 1084- and 2522-term cutoff polynomials. No floating point, sampled signs or parameter grid extrapolation enters the result.
