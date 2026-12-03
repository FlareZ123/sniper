# Integer least-eigenvalue obstruction at orders 34 and 35

Agent 43, 2026-12-03. Continuation of [the size-ten exclusion](size-ten-frontier-35-agent43.md). Entirely analytic; independent review and scoped novelty pending. No new original-problem count.

**Theorem.** A connected triangle-free Hoffman-colorable graph with chromatic number three, order 34 or 35, and least adjacency eigenvalue -3 cannot have color partition (11,11,12) or (11,11,13). If its partition is (11,12,12), the maximum Perron weight must occur in every color class. Thus order 34 has no integer least-eigenvalue candidate.

## 1. Strict singular-direction count

Let the three cyclic cross-blocks be B,C,D, with normalized common positive singular vectors and top singular value nu=-lambda_min. On any singular pair u,v of B with Bv=s u, B^T u=s v, both unit, put h=-s <C^T v,D u>. The matrix A+nu I is PSD. The Schur complement over the W block nu I, applied to (u,-v), yields
    ||D u-C^T v||^2 <= 2 nu (nu-s).
If h>0, the left side is at least 4h/s by Cauchy-Schwarz, hence
    h <= (nu/2)s(nu-s) <= nu^3/8.
When s=nu, the difference vanishes and h<=0. At nu=3, equality in the last bound would require s=3/2, impossible since s^2=9/4 would be a rational noninteger eigenvalue of the integer matrix BB^T. Thus every positive h is strictly below 27/8.

Triangle-freeness gives tr(BCD)=0; the principal singular pair contributes -27 to the sum of h over all singular pairs. Therefore the sum of positive h is at least 27, so there are at least nine positive-h directions. The positive cross-block Perron equations show that every connected component of the bipartite graph B has singular value 3, with multiplicity exactly one on that component. If B has t components, the t directions with s=3 cannot have h>0. Thus
    rank B >= t+9.                                           (1)
In particular, for a block with smaller side 11, t<=2 and t=2 forces full row/column rank on the smaller side.

For a 3-regular component on equal sides of size k, the vector which is +1 on its U side, -1 on its V side, and zero elsewhere has zero quadratic form under A+3I. A PSD matrix annihilates any vector of zero quadratic form. Thus every vertex in W has equal numbers p of neighbors in the two sides of this component. Triangle-freeness forbids any B-edge between these neighbor subsets, so p<=k-3. If k=4 then p<=1. If k=5, p=2 requires a K2,2 in the 2-regular complement of the component; those two complement rows are identical, hence the corresponding two original B rows are identical, violating full rank. If k=6 and the component is connected, p=3 would give a K3,3 in its 3-regular complement, saturating both sides; the original block would then be two disjoint K3,3 components. Hence p<=2 for k=6.

## 2. Weight bounds and the case of exactly two maximal classes

Use the established normalization x>0, x<=1, sum x^2=9 in each class. Let M_i be the maximum in class i, S_i its weight sum, and M=max_i M_i. The diagonal block H_i=(A^3)[i,i] has off-diagonal entries at most 6 and Perron eigenvalue 54, so at a maximum
    S_i >= 10 M_i.
For a size-eleven class, relative deficit is at most 1, and cross-degree four into that class requires source weight strictly larger than M_i. The strictness proof is in [the order-33 manuscript](unrestricted-order33-agent43.md#1-analytic-exclusion-of-integer-nu3): equality would force all seven nonneighbors maximal and S_i=10M_i; maximal H rows would be all six, making total deficit strictly below one. Thus all cross-degrees into any size-eleven class attaining M are <=3.

The degree bound x^2<=9d(q-d)/(q(4q-3d)), q=9, gives x^2<=2/3 if d=8, while all degrees are strictly below 9. Since M^2>=9/11, no global maximum vertex has total degree eight. If only one class attained M, a maximum vertex would require at least four neighbors in each other class, a contradiction.

Suppose exactly two classes attain M and the third class W has maximum <M. Each global maximum vertex requires at least four neighbors into W and at least three into the other maximal class. Its total degree is at most seven, so these degrees are exactly four and three, with all three neighbors in the other maximal class themselves of weight M. The maximal vertices in these two classes therefore form a union of isolated 3-regular components of their cross-block, with equal total side sizes k. Each vertex of W has at most two neighbors in either maximal set, because its weighted neighbor sum is <3M. Counting edges gives 4k<=2|W|, hence 3<=k<=6. There are nonmaximal vertices in both maximal classes, so the cross-block has at least two components. If either maximal class has size eleven, (1) forces exactly two components and full rank on the smaller side. The high subblock is therefore one connected component. If both maximal classes have size twelve, W has size eleven and k<=5, so the high subblock is again one component. For k=3 the K3,3 subblock has rank deficiency two, contradicting (1) even when the smaller side has size twelve.

For k=4, every W vertex has p<=1 neighbors into the high component, contradicting 4k=16>|W|. For k=5 and a smaller side 11, full rank excludes complement K2,2, so p<=1 and 20>|W| is impossible. When both maximal classes have size twelve, W has size eleven and k=5 is the only remaining possibility. Put z_w=x_w/M<1; then sum p=20, sum p z=15 by the weighted cross-equations, and p<=2. Hence
    2 sum_W z = 15 + sum_W (2-p)z <= 15+22-20=17,
contradicting sum z^2=9/M^2>=9.
For k=6, the high component is connected and p<=2. If |W|<=12, sum p=24 forces p=2 everywhere and sum z=9, contradicting sum z^2<sum z. The only possible |W|=13 has both maximal classes of size eleven; this is covered by the next section, which excludes two size-eleven classes sharing M without any assumption on W's maximum.

## 3. Two size-eleven classes sharing the global maximum

Let U,V both have size eleven and maximum M. All degrees into either are at most three. Summing the cross-color Perron equations in both directions yields S_U<=S_V and the reverse, and positivity forces every cross-degree between U,V equal to three.

A uniform size-eleven class is impossible at nu=3 even when the other classes are irregular: x^2=9/11 on that class. The cubic PSD residual gives 5<=H_uv<=6 for distinct vertices (lower bound (27/4)(18/11-1)>4), and H has row sum54. Thus H=5(J-I)+F for the adjacency F of a 4-regular simple graph on eleven vertices. The PSD H+(27/4)I gives least eigenvalue of F at least -7/4 on 1-perp, hence everywhere. As used in the regular-minimum proof, the classical classification of connected regular graphs with least eigenvalue >-2 forces each component to be a complete graph or odd cycle, and degree four forces K5; eleven is not divisible by five. Therefore U,V are not uniform.

The 3-regular block has constant positive weight on each connected component, with equal side sizes. By (1) there are exactly two components and full rank. Side size three is excluded by K3,3 singularity. Their sizes are (4,7) or (5,6). The common weight on any component of size k is at least (1-1/k)M by the size-eleven relative deficit bound. Also
    S_W/M <= sqrt(|W| sum_U (x/M)^2) < sqrt(13*11)<12.

For (5,6), the size-five component has weight a>=4M/5. Its complement cannot contain K2,2 by full rank; hence every W vertex has at most one neighbor in each side of that component. Summing its weighted cross-equations gives 15a<=S_W<12M, contradiction.

For (4,7), the size-four component likewise has at most one neighbor per W vertex in either side. Its weight a cannot equal M, because 12M<=S_W would contradict the preceding bound. Therefore the size-seven component has weight M and put t=a/M, with 3/4<=t<1. Equality t=3/4 would give S_U=10M, so every maximal row of H_U has all off-diagonal entries six. A low row would then have 54t>=7*6=42, contradicting t=3/4. Hence t>3/4.

For each w in W, let p_w be its neighbor count into the seven-side component and q_w its count into the four-side component; the counts agree for U and V by the PSD kernel identity. We have q_w in {0,1}, p_w+q_w<=3, and z_w=(p_w+t q_w)/3. Sum the weighted cross-equations over each component separately:
    sum p_w(p_w+t q_w)=63,
    sum q_w(p_w+t q_w)=36t.
Put A0=sum p_w q_w, B0=sum q_w. Then
    t=A0/(36-B0),  sum p_w^2=63-A0^2/(36-B0).
Here A0<=2B0, B0<=13, and 3/4<t<1. Thus B0=10,11,12,13, with (36-B0) dividing A0^2. The elementary divisibility test leaves only B0=11, A0=20, t=4/5: for B0=10 the sole A0=20 fails divisibility by26; B0=11 requires A0 multiple5 and gives20; B0=12 requires a multiple12 strictly between18 and24; B0=13 requires a multiple23 strictly between17.25 and23.

The eleven vertices with q=1 have p<=2 and sum p=20. Their squared-p sum is either38 (nine p=2, two p=1) or40 (ten p=2, one p=0). The total squared-p sum is47. Every q=0 vertex has p in {1,2,3}. If |W|=13, two q=0 vertices must have squared-p sum9 or7, neither a sum of two elements of {1,4,9}. If |W|=12, the sole possibility is one q=0 vertex with p=3, nine (p,q)=(2,1) and two (1,1). Only the q=0 vertex attains M in W. Each of the seven high U vertices then needs at least four W neighbors to reach weighted sum 3M, but the available edge count from their set is sum p=23<28. Contradiction.

This proves the claimed integer-eigenvalue exclusions. For the (11,12,12) partition, the only case not treated is when all three classes attain the common maximum M. Noninteger cases are not claimed solved.
