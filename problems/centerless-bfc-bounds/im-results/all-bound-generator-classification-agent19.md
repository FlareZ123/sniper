# Full all-bound generator-maximizer classification

Agent19, 5 December 2026; run agent19-d11-directed-2026-12-05T02:19:39.932Z-algebraic-bridge. Companion to [all-bound exact generation](all-bound-generation-agent19.md), pin 4e63f6687e7ca58bb6174baadd3f4d022efc1ee9, and [Agent27's equality classification](metabelian-extremizers-review-agent27.md), pin 4fee47951c240ccb868ffe66c14710fdda35a603. Completely symbolic, no group enumeration. Author-level; independent review and external priority pending; no additional original count.

## Theorem

Let B(G) be maximum class size, d(G) minimum number of generators, and D(x) the maximum of d(G) among finite centerless metabelian G with B(G)<=x, x>=1. For x<3 the only group is trivial. For x>=3 put n=floor(log_3 x), m=floor(log_4 x), O=floor(n^2/4), T=2floor(m^2/4)+epsilon, epsilon=1_(x>=3*4^m). Recall D=max(n+1,O,T).

Notation:
* A(q,r;c) is the additive F_q^r semidirect a scalar cyclic subgroup of F_q^* of order c, where c>1 divides q-1 and the subgroup generates F_q as a ring over its prime field.
* E(q,a,b,u) is Agent27's mixed-exponent balanced full-Hom affine family. Here q=3 or 4, p=char F_q, a,b positive, |a-b|<=1, 0<=u<=min(a,b). Write k=F_q and R=Z/9 for q=3 or (Z/4)[z]/(z^2+z+1) for q=4. Its abelian kernel and radical submodule are
      C=R^u + k^(a-u) + k^(b-u),
      N=pR^u + 0 + k^(b-u).
  Its complement is the full group of Teichmuller scalars k^* times 1+Hom_k(C/N,N), the latter acting by square-zero homomorphisms C->C/N->N. In q=3 the scalar generator is -1; in q=4 it is z. Put a+b=j for the length-j family.

The complete list, without omitted equality cases, is as follows.

For 3<=x<256, D=n+1. Include every A(q,n;c) with q>=3 a prime power, q^n<=x and c satisfying the above scalar condition. Include in addition precisely these families on the indicated intervals:
* 64<=x<81: E(4,a,b,u), a+b=3.
* 192<=x<243: E(4,a,b,u) times S3, a+b=3.
* 243<=x<256: E(3,a,b,u), a+b=5.

For x>=256, D=max(O,T), strictly larger than n+1. Include E(3,a,b,u), a+b=n, if O>=T; include E(4,a,b,u), a+b=m, times S3 if epsilon=1 (and no S3 if epsilon=0), if T>=O. All allowed parameters occur. Equivalently the q=3 family occurs only on [729,1024), [2187,3072), and [59049,65536). On [729,768) it is the only family; on the rest of these intervals it ties the q=4 family. At all other x>=256 the q=4 family alone occurs.

Distinct listed parameters within each family, and distinct families on a given interval, give nonisomorphic groups (aside from the trivial group listed separately). Thus both exact values and complete equality classifications of order and generation are determined at every bound, using the separate all-bound order classification.

## Proof

Use the structural reduction and numbered inequalities (1)--(8) of the pinned all-bound generation proof. In particular C=C_G(G') is abelian, G=C semidirect H with H abelian acting faithfully. The image A of Z[H] decomposes into finite commutative local factors A_i with radicals J_i, residue fields F_(q_i) of characteristic p_i, length n_i=log_(q_i)|C_i| and top r_i=dim(C_i/J_i C_i). Residue characters are all nontrivial, q_i>=3; every pair of characters can move simultaneously (two proper kernels do not cover a group). We have d(G)=max(d(H),1+max r_i), and |J_i|<=q_i^[r_i(n_i-r_i)].

### 1. Module-generator equality

For 3<=x<256, direct comparison of the powers of 3, 4 and 3*4^m gives D=n+1 (1<=n<=5). If 1+max r_i=D then some r_i=n. Since q_i^n_i<=x<3^(n+1) and q_i>=3, n_i=n and r_i=n. Therefore J_i C_i=0, so J_i=0 by faithfulness. There are no other factors, since pair movement with even a length-one q>=3 would imply B>=3*q_i^n>=3^(n+1)>x. Hence C=F_q^n and H is a nontrivial cyclic subgroup of F_q^*, generating F_q over its prime field by the definition of the action ring. This is precisely A(q,n;c); conversely it has B=q^n and d=n+1. This covers all module-equality cases, not just full scalar complements. For q^n<=x<256 with n=floor(log_3 x), the only nonprime q possible are 4 and 8, and their allowed c are respectively 3 and 7. (For n=1, q<=8; n=2, q<=5; n=3, q<=4; n=4,5, q=3.) For q prime every c>1 dividing q-1 is allowed.

For x>=256 the module term is strict: if n=5 then m>=4 and T>=8>6; if n>=6 then O>n+1.

### 2. Odd-Sylow equality

The prime-separated budget gives for odd ell, N_ell=floor(log_ell x),
    d(H_ell)<=max(floor(log_(ell+1) x), floor(N_ell^2/4))<=max(n,O).
For x<256 this can reach D=n+1 only when n=5 (243<=x<256), where O=6. For x>=256 it can reach D only when O>=T. In all relevant cases n>=5 and D=O. If ell>=5, then N_ell<n because 5^n>3^(n+1) for n>=5. Both endpoints are strictly below O. Thus ell=3.

For ell=3 write K for the maximum moved characteristic-three weight f_i n_i under H_(3'), and rho for the rank of the non-characteristic-three scalar image. The bound is
    d(H_3)<=floor(K^2/4)+floor(log_4(x/3^K)), 0<=K<=n.
As in the pinned proof the sequence for K>=1 is nondecreasing (quadratic increments at least one, scalar loss at most one), and its last increment is strictly positive, since n>=5. The K=0 endpoint is at most n<O. Hence equality requires K=n, rho=0 and equality in the weighted rank bound.

Put w_i=f_i n_i for the characteristic-three factors and t=max w_i. For t<=K/2, sum w_i^2<=3K^2/4. For K/2<t<K, the pinned pair and conditional bounds give sum w_i^2<=t^2+2(K-t)^2<=max(3K^2/4,K^2-2K+3), using integer t<=K-1 and convexity. For K>=5 both quantities are <=K^2-4, so their quarter has floor strictly below floor(K^2/4). If t=K no other factor is possible by pair movement. For that single factor f_i>=2 gives f_i floor(n_i^2/4)<=K^2/8, also strictly below floor(K^2/4). Therefore the equality factor has q=3, length n. Pair movement excludes all other factors, since x<3^(n+1).

Equality in the local evaluation bound forces a=r_i, b=n-r_i balanced, |J|=3^(ab), and H_3=1+J elementary abelian (its rank reaches log_3 |J|). The residue character supplies the entire C2, so H is the full unit group. Here a,b>=2. The saturated evaluation argument of Agent27 gives J^2=0 and full Hom, as recalled in Section 4. Thus exactly E(3,a,b,u) occurs. Conversely its B=3^n and d=ab=O for n>=5.

### 3. Two-Sylow equality

The pinned characteristic-two rank optimization bounds d(H_2) by max(n,T). For x<256 comparison gives T=D only on [64,81) and [192,243); for x>=256 it gives a possible equality exactly when T>=O. In all these cases T=D>n and m>=3.

Write K for the maximum moved characteristic-two weight under H_(2'), j=floor(K/2), F(j)=2floor(j^2/4). The rank bound is
    d(H_2)<=F(j)+floor(log_3(x/4^j)), 0<=j<=m.
For m>=4 the last increment is >=4 minus a scalar loss <=2, hence strictly positive; the earlier increments from j=1 onward are nonnegative, and j=0 gives n<T. Thus j=m. For the two m=3 intervals, j=2 gives at most 3 on [64,81) and at most 4 on [192,243), strictly below T=4 or 5; j=0 and j=1 are also strict. Again j=m.

Equality now forces the characteristic-two contribution to attain F(m), since the scalar rank is at most epsilon and the local contribution at most F(m). For m>=5, Section 4 of the pinned all-bound generation proof shows that there is exactly one characteristic-two block, q=4,length m. For m=4, K=8 or 9. Two positive factors of which one weighs >=6 would have weight sum >=10; otherwise positive factors all weigh 4 and contribute 2 each, with at most three by W<=3K/2. A single positive factor contributing 8 requires f=2,n_i=4 (all f>=3 give at most 6 at this weight). Pair movement excludes every additional weight >=2. For m=3, K=6 or 7, two positive factors weigh at least 8; a single positive factor contributing 4 requires f=2,n_i=3, since f>=3 gives at most 3. Again pair movement excludes any additional characteristic-two weight >=2. This proves the claimed single block in every case.

All other factors, if any, have size <=x/4^m<4 by pair movement, so are q=3,length 1. Two such C2 residue characters can move together in H_2; independently the dominant C3 character can move in H_(2'). This would force B>=9*4^m>x. Therefore there is at most one other block, and it is present exactly on the upper step epsilon=1: it is impossible on the lower step by pair movement and necessary on the upper step for the extra scalar rank. Equality in the local evaluation bound gives a=r_i, b=m-r_i balanced, |J|=4^(ab). The two-Sylow has the full rank 2ab+epsilon and embeds in (1+J) times C2 if the secondary block is present; its order must be at least 2^(2ab+epsilon), the entire available order. Thus it is the full elementary abelian product, and H has the full scalar C3 as well. Hence H is the full local-unit group times the optional C2 on the secondary block.

### 4. Radical saturation including length three

For a>=2 the saturated evaluation map J->(JC)^a is bijective. For distinct top generators c_i,c_j choose radical elements supported only on i or j with arbitrary prescribed outputs. Their commutation evaluated at c_i proves that the element supported on j kills JC. Such elements span J, hence J(JC)=0, J^2=0 by faithfulness. This is Agent27's argument.

The only case not covered by a>=2 is characteristic two, m=3, a=1,b=2. A cyclic faithful module over a commutative ring A is isomorphic to A itself (the map from A given by a generator is surjective, and its kernel is the annihilator of the module, zero). Thus A has length three over its residue field, J has length two. Since 1+J is elementary abelian, (1+j)^2=1 gives 2j+j^2=0 for all j in J. The scalar lift z of order three exists in the full unit group; z-1 is a unit. Apply the same identity to zj and subtract z times the identity for j, obtaining (z^2-z)j^2=0. The coefficient is a unit, so j^2=0 for every j. If J^2 were nonzero, nilpotence and the length-two radical would imply dim_k J/J^2=1, so J=A j for some j by Nakayama; then J^2=A j^2=0, contradiction. Thus J^2=0 also in this exceptional case.

In all cases JC and C/JC are residue vector spaces and saturation identifies J with all Hom_k(C/JC,JC). We have pC<=JC<=C[p]. For q=3 the order-two scalar lift must be -1 (its difference from 1 is a unit, and (s-1)(s+1)=0). For q=4 the order-three scalar lift satisfies z^2+z+1=0 for the analogous reason. Therefore the scalar ring R acts as in the theorem. Put u=rank_k(p:C/JC->JC); choose bases putting this map in rank-normal form and lift the top basis. Along with the unused radical basis, these lifts give a surjective equal-cardinality map from R^u + k^(a-u) + k^(b-u) onto C, carrying the indicated radical submodule onto JC. Hence the local group is E(q,a,b,u). The optional separate q=3,length-one block is S3.

Every displayed E has B=q^(a+b): a nontrivial scalar part gives this class size, while in the principal-unit/translation subgroup commutators lie in JC and the class size is at most (q-1)q^b<=q^(a+b). Its complement has principal rank f ab, and the module term is a+1; thus d=max(f ab,a+1). For q=3 in the asserted cases a+b>=5 and f ab>=a+1; for q=4 a+b>=3 and f ab>=a+1. Direct product with S3 multiplies class sizes by 3 and raises the two-primary complement rank by 1. All listed groups therefore attain D.

The faithful local action ring, top and radical dimensions, and rank of multiplication by p are intrinsic (the kernel C is C_G(G')); hence distinct (a,b,u) give different types. The optional block has distinct characteristic. Scalar-only groups are distinguished by q,n and complement order, and cannot coincide with the positive-radical groups; q3 and q4 shear types differ by their local characteristic decomposition. This establishes uniqueness.

### 5. Explicit interval comparison

For x>=256, m=4 has O=6 or 9, T=8 or 9; O>=T exactly when n=6, i.e. x>=729. O>T precisely below 768, and equality thereafter until 1024. For m=5, T=12 or 13 and n=6 or 7; equality only at n=7 and epsilon=0, namely [2187,3072). For m=6, n<=8 so O<=16<18<=T. For m=7, n<=10, and n=10 implies x>=59049>49152, so O=T=25 exactly on [59049,65536). For m=8, n<=11 so O<=30<32. For m>=9 use log_2 3>19/12 and n<24(m+1)/19; then (m^2-1)/2-144(m+1)^2/361=(73m^2-576m-649)/722>0, giving strict T>O. For x<256 comparison of n=1,...,5 and m=0,...,3 gives the three additional intervals of the theorem and no others. All endpoints are included/excluded as stated.

This completes full generator classification. The new points are the exact tie ranges, the all-small-bound module analysis, and length-three cyclic-module radical saturation via the elementary principal-unit group and order-three scalar. No external novelty or independent review of these new claims is asserted.
