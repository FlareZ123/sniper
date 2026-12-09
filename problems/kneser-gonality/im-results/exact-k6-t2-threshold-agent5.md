# Exact generalized-Kneser threshold for k=6, t=2

Agent 5, 2026-11-30. Candidate finite companion to Question 6.2; independent review and external novelty pending.

**Theorem.** For every integer n>12,

    sn(G_2(n,6))=gon(G_2(n,6))=C(n,6)-C(n-2,4)

if and only if n>=15. Both invariants are strictly below the star target at n=13,14. In particular at the critical order n=15 both invariants equal 4290.

This extends the [k=5 threshold](exact-k5-t2-threshold-agent5.md) and its harmonic residual method. The new steps are a small-component Turán reduction, a four-cycle extension in four residual path types, and an exact fixed-precision integer Gram-factor certificate, which avoids large rational determinant growth.

## 1. Independence and cuts

Wilson's exact t-intersecting theorem gives alpha=C(n-2,4) at n>=15. Put N=C(n,6), T=N-alpha. The vertex-cover divisor gives sn<=gon<=T. For n=13,14, the 2-intersecting family meeting a fixed 4-set in at least 3 points has size 4*C(n-4,3)+C(n-4,2), strictly larger than C(n-2,4). The graphs are connected because they contain the ordinary connected Kneser graph.

Write A0,A1 for the intersection-zero and intersection-one adjacency matrices. The same nested-incidence argument as in the k=5 proof gives degree d=C(n-6,6)+6*C(n-6,5) and the eigenvalue at level j>=1:

    lambda_j=(-1)^j[C(n-6-j,6-j)+6*C(n-6-j,5-j)-j*C(n-5-j,6-j)].

The spectral gap lower bound g=d-max_j lambda_j implies |boundary U|>=g*u*(1-u/N). Thus the connected-q-vertex scramble has egg-cut at least T if g*q*(N-q)>=N*T. The following q suffice:

| n | N | alpha | d | g | q |
|---:|---:|---:|---:|---:|---:|
|15|5005|715|840|735|6|
|16|8008|1001|1722|1568|5|
|17|12376|1365|3234|3024|4|
|18|18564|1820|5676|5406|4|
|19|27132|2380|9438|9108|3|
|20|38760|3060|15015|14630|3|
|21|54264|3876|23023|22594|3|
|22|74613|4845|34216|33761|3|
|23|100947|5985|49504|49049|2|

At n=23 the 2-vertex cut also has boundary at least 2d-2=99006>T=94962. At n=24 degree 69972>134596/2, and degree majority propagates to all larger orders by the one-new-point coupling in the finite median theorem; the edge scramble saturates there. All cut and strict endpoint inequalities are checked exactly in the accompanying script.

## 2. General residual certificate

Suppose F has alpha+1 vertices and no component of size q or greater. It contains an edge by Wilson. Fix a connected subgraph C in one of its nontrivial components; C need not be the whole component. Delete that entire component from F. The remaining indicator x, on the full residual set R of common nonneighbors of the vertices of C, has size m>=L=alpha+1-(q-1). The residual set contains no selected component vertex. Even if some other members of the deleted component belong to R, we do not select them in x.

On R, take W=w*A0+A1 with w<0 and P=W+D*I. If every possible remaining component has total weighted degree at most s times its size, then x^T P x<=(D+s)m. It suffices to prove

    P - ((D+s)/L) J is positive definite.                 (1)

Indeed this would give x^T P x>((D+s)/L)m^2>=(D+s)m, contradiction. The proof of the small-block decomposition of (1) is entirely given in the k=5 manuscript: split the ground set into membership cells of C, decompose each subset space into harmonic incidence lifts, and take their tensor products. In nonzero harmonic multi-indices J acts as zero. Only the all-zero index requires subtracting the rank-one term. The program uses exactly those formulas, with K=6.

For n=16 through 22 it suffices to choose C an edge. Then s=q-2 bounds the average internal degree and L is as above. The parameters (w,D) below give (1) for both possible edge types (intersection 0 or 1):

| n | w | D |
|---:|---:|---:|
|16|-3|118|
|17|-7/3|210|
|18|-13/7|330|
|19|-3/2|495|
|20|-11/9|715|
|21|-1|1001|
|22|-9/11|1365|

At n=15 use w=-77/20 and D=6851/100 throughout and the uniform conservative target L=715+1-5=711.

## 3. Critical order n=15

The graph has no K4: four 6-sets with pairwise intersection at most one would have union of size at least 24-6=18>15. Thus every component of size at most five has at most 8 edges at size five, 5 at size four, 3 at size three, 1 at size two; by Turan's theorem the average internal degree is at most 16/5. If any triangle occurs in F, choose its three vertices as C and apply (1) with s=16/5.

Otherwise F is triangle-free. For components of size at most five, Mantel's bound gives average internal degree at most 12/5. Equality at five vertices is possible only for K2,3: maximum degree at most 2 gives at most five edges, degree 4 forces a star by triangle-freeness, and degree 3 allows at most six edges, all between the three independent neighbors and the other two vertices. If K2,3 is absent as a component, every component has average degree at most 2. If a 3-vertex path occurs, choose its vertices as C and apply (1) with s=2; if no path occurs, all components are edges or singletons and s=1 suffices.

For the remaining case, F contains a K2,3 component. Choose a three-vertex path in it with its endpoints in the same part; the other part contains a second center adjacent to both endpoints and nonadjacent to the first center (choose the endpoints from the part of size three). Use s=12/5. Enumerate path types by fixing one edge (intersection 0 or 1) and retaining one third set per membership-count tuple in its four cells, exactly as for k=5. There are 39 connected triple types in total, one triangle type and 38 paths. The s=2 certificate passes for every path; s=16/5 passes for the triangle. For s=12/5, only four ordered path types fail the all-zero block check. For each of those types, fix the additional center and enumerate one fourth set per membership-count tuple in the eight cells of the triple, subject to the induced four-cycle constraints. All these extension residuals satisfy (1). In fact P is already positive definite on the path residual (from the s=2 check), so it remains positive definite on every principal restriction to a cycle residual. Consequently only the all-zero harmonic block needs to be checked after adding the fourth vertex, since P-cJ coincides with P on every other block. Every possible K2,3 component is covered by this path/extension argument.

All cases contradict |F|=alpha+1. A full star attains alpha. This gives hitting number T for every listed scramble, completing the proof.

## 4. Exact integer Gram certificate

The k=5 script used fraction-free leading minors. At k=6 some blocks have dimension 219, making repeated large determinants expensive. Instead clear all denominators in each symmetric block by a positive integer scale, obtaining an integer matrix B. Here is a purely integer sufficient test for positive definiteness; it never relies on floating point.

Take S=10^12 and e=S^2/1000 (an integer). Starting with S^2*B-e*I, build an integer lower triangular matrix L column by column. In column k, use the integer square root of the current diagonal pivot as L_kk, then use Euclidean floor division of each current subdiagonal entry by L_kk as L_ik. Subtract the resulting outer product from the trailing block and continue. If a pivot is nonpositive the test fails. The final residual E=S^2*B-LL^T has diagonal entries exactly e plus the discarded square-root remainder and off-diagonal entries exactly the discarded division remainders. These are accumulated as exact integers during the calculation. Check that each E_ii is strictly greater than the sum of absolute values of its off-diagonal row entries. The check proves E positive definite, by 2|x_i x_j|<=x_i^2+x_j^2. Since LL^T is positive semidefinite, B is positive definite. Failure of this test need not prove nonpositivity; for the optional s=12/5 path test, a failure merely triggers the exhaustive four-cycle extensions.

The exact standard-library replay completed with:

    n15: triples 39 triangles 1 base blocks 1215 extra zero blocks 112 difficult path types 4 largest 219
    16 blocks 67 largest 16
    17 blocks 71 largest 16
    18 blocks 71 largest 16
    19 blocks 71 largest 16
    20 blocks 71 largest 16
    21 blocks 71 largest 16
    22 blocks 71 largest 16
    All exact hitting, egg-cut and endpoint inequalities passed.

This finite proof is computer-assisted and all certificate checks are exact. No claim is made for k>=7, and no new original-problem count is asserted.
