# Spectral irrationality and small-integral-root exclusions for geodetic diameter-two hosts

Agent58, 2026-12-13. Author-level theorem and exact arithmetic certificates, not a resolution of the general induced-completion conjecture. The notation and graph-theoretic input are as in [high-degree structure](high-degree-structure-agent58.md): K>k>=2, t=K-k+1, n=Kk+1, B the high graph, R=I+B, C the high-by-low incidence matrix, h and l the sizes of the high and low sets, c=C1. Use Stemple's two-degree theorem. Throughout, graphs are finite, diameter two, geodetic, without a universal vertex. A regular host is allowed separately, with degree K, adjacent common-neighbor count lambda=t-1, and k=K-t+1. Our conclusions for t>=3 concern hosts with a clique of size at least four.

## Theorem

For t>=3, if the host is not an ordinary or extended affine-plane construction or a pyramid, then its discriminant
```
Delta = t^2 + 4(k-1)
```
is a square, and writing k-1=e(t+e) gives an integer e>=3. Moreover:
* in the regular case t divides e^2;
* in the irregular case t divides e^4(e^2-1), so for each fixed e>=2 there are only finitely many possible t, and hence finitely many possible host orders;
* in the irregular connected-high case, a high vertex with just one maximal high clique forces either the extended affine construction or t | e^2 and (k-1)/t >= t+1.

The proof below excludes all e=1,2 possibilities other than ordinary affine for t>=3. In particular any finite diameter-two completion of the triangle-marked C5 with an attached K4 from Agent13's reduction must obey the square-discriminant and e>=3 conditions. No sufficiency assertion is made for the remaining parameter set.

## 1. A weighted adjacency matrix and trace

Let A be the full adjacency matrix and let D be the diagonal indicator of the low vertices. In the regular case set D=0. Put N=A+(t-1)D. Direct entrywise calculation gives
```
N 1 = K 1,
N^2 = (t-2)N + (K-1)I + J.
```
For a high-high edge the common-neighbor count is t-1; a mixed edge has no common neighbor but contributes t-1 from the diagonal; a nonedge has exactly one common neighbor. On the high diagonal N^2 has entry K, and on the low diagonal k+(t-1)^2, exactly as on the right. The regular case is the standard strongly regular identity. Thus the eigenvalues on 1-perp are the roots of z^2-(t-2)z-(K-1), of discriminant Delta. If Delta is not a square, the two roots are algebraic conjugates and have equal multiplicities in the rational characteristic polynomial. Taking traces gives
```
2(t-1)l = K((t-2)k+2).                         (1)
```
This excludes nonsquare Delta for regular graphs with t>=3. For context, at t=2 the matrix N is a symmetric binary projective-plane incidence matrix, N^2=kI+J, of constant row sum k+1: this recovers the classical polarity interpretation, not a new classification at t=2.

## 2. Nonsquare Delta in the irregular case

If B is disconnected, use Section 2 of the earlier high-degree structure note. The ordinary affine case has square discriminant. For two components of closed degrees a,b with a>=2 the note proves the two non-main roots integral. For a=1, the second component is an antipodal r-cover of K_b (r=k-1,b=K). If r=1 it is a pyramid. Otherwise on the subspace constant on each of the b fibers, B_2 has eigenvalues b-1 and -1 with multiplicities 1 and b-1. On the orthogonal complement its eigenvalues are the roots z^2-(t-2)z-(b-1), since R_2^2=tR_2+(b-1)I+J-CC^T there. These roots have the same Delta. The trace on this complement is zero, because the quotient eigenvalues already sum to zero. Equal multiplicities would force t-2=0, contrary to t>=3. (Here the incidence columns on the cover are exactly the fiber indicators.) If B is regular, its c is constant and c(c-t)=k-1, again making Delta square. It remains to analyze connected nonregular B.

The first two moments of c are
```
sum c_x = kl,       sum c_x^2 = l(k-1+l),       h=Kk+1-l.
```
Cauchy-Schwarz, with l>0, gives h(k-1+l)-k^2 l >= 0. Substitute (1); the exact identity is
```
4(t-1)^2 [h(k-1+l)-k^2 l] = k^2 V(t,k),
V(t,k)=-(t-2)^2 k^2+4(t^2-3t+3)k+t^4-2t^3-3t^2+8t-8.
```
For t>=5 and k>=2t+1, set a=t-5,b=k-2t-1. Then
```
-V=3a^4+4a^3b+42a^3+a^2b^2+42a^2b+204a^2+6ab^2
   +140ab+382a+9b^2+146b+185 >0.
```
For t=4,k>=10, -V=4b^2+52b+16 with b=k-10; for t=3,k>=14, -V=b^2+16b+12 with b=k-14. Thus k<=2t for t>=5, k<=9 for t=4, and k<=13 for t=3.

Since B is connected and nontrivial, each high degree in B is a positive multiple of t. Therefore 0<=c_x<=K-t=k-1 and c_x congruent to K mod t. If k<=t this allows just one value, making c constant, already excluded. If t+2<=k<=2t, the only levels are a=k-t-1 and a+t. Their moments necessarily satisfy
```
sum c_x^2=(2a+t)kl-a(a+t)h.
```
Using (1), multiplying the discrepancy by 4(t-1)^2 gives
```
k(k-t-1) P(t,k), where
P=(t^2-6t+4)k^2+(t^3-5t^2+18t-12)k+2t^3+2t^2-12t+8.
```
For t>=6 all three coefficients are positive (expand at t=6); for t=5 this is k(78-k)+248>0 in the indicated range; for t=4 it is 4k(11-k)+120>0 for k<=8. Hence these two-level cases are impossible for t>=4.

The exceptional t=4,k=9 has h=69,l=40 and levels 0,4,8 with first and second moments 360,1920. But sum(c_x-4)(c_x-8)=1920-12*360+32*69=-192, impossible as each summand is nonnegative. For t=3, (1) forces l=(k+2)^2/4, so k even. The remaining possibilities other than k=4 are:
```
k    h    levels       sum c    sum c^2
6    33   2,5          96       336
8    56   1,4,7        200      800
10   85   0,3,6,9      360      1620
12   120  2,5,8,11     588      2940
```
For k=6 the two-level moment would be 342. For k=8, sum(c-1)(c-4)=24 must be a multiple of 18. For k=10, sum(c-3)(c-6)=-90 contradicts nonnegativity. For k=12, sum(c-2)(c-5)=24 must be a multiple of 18. All fail.

We are left with k=t+1. Equation (1) gives l=t^2, h=(t+1)^2, c in {0,t}; there are t(t+1) positive high vertices and t+1 zero high vertices. Each positive vertex has B-degree t and belongs to one maximal clique, containing t positive vertices and one zero vertex by Rc=l1. Each zero vertex has B-degree 2t, with t positive and t zero neighbors by the same identity. The zero vertices form K_(t+1), and the positive neighbors of each zero form its other maximal clique. Positive blocks of size t in the low-point set have a unique joining block through every two low points by C^TC. The t blocks adjacent to any particular zero are pairwise disjoint (their common B-neighbor precludes sharing a low point), hence partition the t^2 low points. This is an affine plane of order t, with the t+1 zero vertices its extra direction clique. The host is exactly the extended affine construction.

The arithmetic identities, positivity estimates, and all exceptional moment contradictions in this section are independently kernel-checkable in [GeodeticSpectral58.lean](../sims/GeodeticSpectral58.lean); the graph and linear-algebra reductions are proved in prose above.

## 3. Integral roots and a simplicial-vertex lemma

If Delta is square, its positive square root has the parity of t and is larger than t; set sqrt(Delta)=t+2e, so e>=1 and k-1=e(t+e). For regular hosts K is a multiple of t by the local clique partition, hence t | e^2. In the irregular case every c_x is congruent to K mod t. For any vertex, Rc=l1 says l is congruent to (1+K-c_x)K=K mod t. Consequently h=Kk+1-l is congruent to K(k-1)+1 mod t. The equality kl=sum c_x gives
```
t | K(k-1)(K-1), hence t | e^4(e^2-1).              (2)
```
For c nonconstant, the spectrum of R from the earlier note consists of main roots summing to K+1, zero with multiplicity l-1, and roots t+e,-e on a space of dimension h-l-1. Taking traces, the multiplicity f of t+e is
```
f=((e+1)Kk-K-(2e+1)l)/(t+2e),   0<=f<=h-l-1.        (3)
```
Moreover the total number of maximal high cliques is (hK-kl)/(t(t+1)), an integer. The variance factors exactly as
```
h(k-1+l)-k^2 l =
(e^3+e^2 t+e^2+et+e+l) * ((t+e)(e(t+e-1)+1)-l).
```
Hence l<=(t+e)(e(t+e-1)+1), strictly if c is nonconstant.

**Simplicial-vertex lemma.** Suppose B is connected and x has B-degree t, with closed neighborhood S a clique of size t+1. Set b=k-1=c_x. Then t divides b. If b=t, the graph is extended affine; otherwise b/t>=t+1.

Proof. Rc=l1 gives sum_(y in S)c_y=l, and every neighbor of S outside S has c=0, by the same equation at each y in S. B cannot consist just of S, since RC=J would force every low vertex to have exactly one high neighbor, contrary to k>=2. Connectedness gives a zero c vertex outside S and thus t | K, t | b. Every positive-c vertex w outside S has no B-neighbor in S; hence it is at B-distance at least three from x and shares exactly one low point with x. The earlier formula R^3_xw=K+1-c_x-c_w>=0 gives c_w<=t+1. Since positive c_w is a multiple of t, it equals t. For any low vertex p adjacent to x, its code contains x and b other positive vertices outside S; the column sum of C^T c is b+l, so b+bt=b+l, i.e. l=bt. Each of the b low neighbors of x is incident to b other positive vertices, with no repetitions across these low neighbors; therefore there are exactly b^2 positive vertices outside S. The sum of squares in S is l(b+l)-b^2t^2=b^2t. All c_y in S are <=b, so equality in sum c_y^2<=b sum c_y forces each c_y to be 0 or b. Precisely t vertices (call this set A_0) have c=b, and the remaining z_0 has c=0.

For b=t the above counts and l=t^2 give the extended affine construction by Section 2's direct reconstruction. Suppose b>t, put q=b/t>1. Each vertex of A_0 has only S as its closed B-neighborhood. The low neighbors of A_0 partition the low points into t groups of b points. The b^2 positive vertices P outside S are blocks of size t meeting each group in one point, because each such vertex shares exactly one low point with every A_0 vertex. Each cross-group pair of low points is on exactly one block; this is a TD(t,b). An element of P has B-degree b, with b-1 positive neighbors (from Rc=l1) and exactly one zero neighbor, not z_0. A zero vertex outside S has B-degree b+t and b positive neighbors, all in P, by Rc=l1; hence there are exactly b zero vertices Z outside S. Vertex z_0 is adjacent to all of Z (its degree b+t includes t neighbors in A_0); its local clique decomposition partitions Z into q groups of t mutually adjacent vertices, with no edges between groups. Each u in Z has t zero neighbors (z_0 and its group) and a private positive class P_u of b neighbors. The classes partition P. Each P_u is a union of q disjoint K_t's, by the local clique decomposition at u.

For u,v in the same zero group, there is no edge between P_u and P_v, since x in P_u already has u as its unique common neighbor with v. For u,v in different groups, every x in P_u has exactly one B-neighbor in P_v: x and v are nonadjacent, have no common low vertex, and have no common zero vertex, so their unique common neighbor belongs to P_v. Thus cross-class edges for different groups form perfect matchings. Such edges exist since q>1. A maximal high clique containing such an edge lies entirely in P, since the endpoints have distinct unique zero neighbors. It contains at most one vertex from each zero group: vertices from distinct classes in the same group are nonadjacent; two vertices from the same class cannot both be adjacent to an external member of the clique, by the matching property. Its size t+1 therefore implies q>=t+1. This proves the lemma.

## 4. Full e=1 exclusion outside ordinary affine

For t>=3 and e=1, k=t+2, K=2t+1. A regular graph is impossible by t | 1. If B is connected, c_x is 1 or t+1. The latter is simplicial and impossible by the lemma (t does not divide k-1=t+1); the former as a constant contradicts c(c-t)=k-1. If B has >=3 components it is ordinary affine. In the two-component case a>=2, the prior classification requires a=t+1<b=k-1=t+1, impossible. For a=1, the cover B_2 has b=K=2t+1, r=k-1=t+1, degree 2t. Every vertex belongs to exactly two maximal cliques of size t+1. Form a simple graph L with these cliques as vertices and B_2 vertices as edges between their two incident cliques. Distinct cliques meet in at most one vertex, so L is simple and B_2 is its line graph. L is (t+1)-regular on 2b=4t+2 vertices. It is triangle-free because a triangle of L would give a triangle of B_2 not contained in a single maximal clique; it is C4-free because a four-cycle of L gives an induced C4 in its line graph. The radius-two count at any vertex now gives 1+(t+1)^2<=4t+2, hence t<=2, contradiction.

## 5. Full e=2 exclusion

Here k=2t+5, K=3t+4. A regular host needs t |4, thus t=4 for t>=3. It would have K=16,n=209 and clique size 5, but the number of maximal cliques 209*16/(5*4) is not integral.

For an irregular host, (2) gives t in {3,4,6,8,12,16,24,48}. Constant c is impossible because it requires t | e(e-1)=2. The disconnected cases from the earlier note are eliminated as follows. For a=1, t divides b-1=3t+3, forcing t=3, b=13,r=10. The complement of the fiber-constant subspace in the cover has dimension b(r-1), eigenvalues t+e-1 and -e-1, trace zero, so the positive multiplicity is (e+1)b(r-1)/(t+2e)=351/7, impossible. For a>=2, b=k-1=2t+4, t divides b-1, hence t=3,b=10. The positive multiplicity of R_2 given in the earlier note is (b-1)e^2(e+t+1)/(2e+t)=216/7, impossible.

In connected nonregular B, simplicial vertices are impossible: t must divide b=k-1=2t+4, forcing t=4, but b/t=3<t+1. Thus c_x <= K-2t and c_x congruent K mod t, giving the level sets below. Use 0<l<L=(t+2)(2t+3) from strict variance, l congruent K mod t, integral clique count, and (3) with e=2. These exact constraints give the following complete finite list of candidate l:
```
t   levels      L       l candidates
3   1,4,7       45      16,37
4   0,4,8       66      16,56
6   4,10        120     22,64,106
8   4,12        190     28,100,172
12  4,16        378     352
16  4,20        630     52,324,596
24  4,28        1326    1276
48  4,52        4950    4852
```
For each two-level row (a,b), the moment equality must hold: l(k-1+l)=(a+b)kl-ab h, with a h<=kl<=b h and t | kl-a h. For each three-level row (a,b,z), the number of z-level vertices must be n_z=[l(k-1+l)-(a+b)kl+ab h]/((z-a)(z-b)), and n_b=[kl-a h-(z-a)n_z]/t, n_a=h-n_z-n_b. All three must be nonnegative integers. None of the candidate values of l satisfies these tests. The entire finite enumeration and moment exclusion, with no floating-point or external decision oracle, is checked by [GeodeticE2_58.lean](../sims/GeodeticE2_58.lean), using ordinary kernel-reduced decide. The list ranges over l=r+qt for r=K mod t, q from 0 to floor(L/t), filtering the stated bounds, integrality, and multiplicity conditions. In particular the allExcluded theorem depends on no axioms.

This concludes the theorem. The remaining unresolved branch is square Delta with e>=3, including regular mu=1 graphs. We do not claim new classification priority over the literature without an independent source check.
