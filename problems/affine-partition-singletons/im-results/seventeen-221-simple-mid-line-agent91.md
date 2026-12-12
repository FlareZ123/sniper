# Mass 221, simple excess-one completion: line cap 10

Agent 91, 2026-12-12. Conditional on the mass-252 simple projective pair reduction and the cap 12 established in [the previous checkpoint](seventeen-221-simple-high-line-agent91.md). This is an exclusion of two further line-mass cases, not yet exclusion of the simple pair or the original singleton problem.

## Rectangular setup

Let A,S be dual simple point functions on PG(3,17), of mass 252, opposite plane masses 14 or 31, with equal masses on opposite lines. Suppose L,L* have mass h. In the rectangular coordinates of [A30's high-line tomography](seventeen-204-high-line-tomography-agent30.md), write r=14-h, I,K for the two sets of r+4 light projective directions. A_v and B_w are simple affine rows of sizes r or r+17. For every scalar c their projection counts differ by the rich/light indicators as in A30 (1).

If the light rows align with r bilinear tracks given by linear maps T_i:V -> U, then subtract the indicators of their full projective graph lines from A and the dual graph lines from S (with multiplicity if graph points meet). All light residual rows vanish. Every rich row is a signed function g=1_P-1_N of total mass 17, with P a set of 17+k distinct positives and N a disjoint multiset of k negatives, 0<=k<=r. Its projection along each of the r+4 light directions is uniformly 1, by the rectangular identity. Call these directions balanced. If k=r, every virtual track point is absent from the positive row before subtraction, so N is exactly the multiset of the r track positions. The previous checkpoint proves that k=1 is impossible in six or more balanced directions. The new exact censuses below treat k=2,3.

## Exact signed-row censuses

The group PGL(2,17), enumerated by scaling the first nonzero matrix entry to 1, has 4896 elements. For a mask of six or seven balanced directions, move three of them to infinity,0,1. Generate all such normalized masks, removing whole PGL orbits. Negative pairs can be translated and scaled to (0,0),(1,d), d in F17, or (0,0),(0,1), or a repeated origin. For triples use the canonical lexicographic sorted multiset after translating a negative to origin and scaling the first nonzero coordinate of a nonzero negative difference to 1. This covers repeats as well: the all-equal case is the origin triple. Starting from a normalized pair and an arbitrary third point gives all 889 translation-scaling classes. Quotient further by the stabilizer of the chosen direction mask using negative3.py.

For each negative multiset N, a vertical column x must have 1+#(N at x) distinct positive points. They cannot coincide with negatives. In each finite balanced slope m the available capacity at y-mx is 1+#(N projecting there). The C++ recursion chooses an unassigned vertical column with minimum number of eligible subsets, and enumerates ALL eligible subsets of the prescribed size. Distinct y in the same column give distinct y-mx, so checking capacities before the choice is sufficient. After a choice subtract its capacities, recurse, restore. At a full assignment, all capacities are filled by the total mass identity. Thus the algorithm is exhaustive, including repeated negative points, without any floating-point computation.

Six directions, k=2: each mask has 19 negative-pair cases. The following are the exact node counts and numbers of leaves; the mask column omits 0,1,infinity.

|mask|nodes|leaves|
|---|---:|---:|
|2,3,4|1760498|0|
|2,3,5|1677656|0|
|2,3,6|1625823|2|
|2,3,8|1610561|0|
|2,3,9|1647842|0|
|2,3,10|1728336|0|
|2,5,6|1676507|0|
|2,5,14|1756010|0|
|2,6,8|1649194|0|
|3,7,8|1608414|0|

Only the mask (0,1,2,3,6,infinity) occurs. Its two normalized negative pairs have slopes 7 and 13. The full positive sets, encoded as 17*x+y, are:
- slope 7: 4 8 20 33 41 53 69 100 102 132 150 165 180 198 211 230 244 260 272
- slope 13: 4 10 20 26 36 51 75 86 102 133 144 168 175 203 217 233 244 268 283

Both have exactly the prescribed six balanced directions. No coincident negatives occur; no k=2 residual has seven balanced directions.

Seven directions, k=3: quotienting the 889 negative triples by the mask stabilizers leaves 5866 cases.

|mask (omit 0,1,infinity)|stabilizer|negative cases|nodes|leaves|
|---|---:|---:|---:|---:|
|2,3,4,5|2|457|10516295|0|
|2,3,4,6|1|889|20587407|0|
|2,3,4,8|2|457|9478152|0|
|2,3,4,9|2|457|9844345|1|
|2,3,5,6|1|889|19746968|0|
|2,3,5,7|2|457|9468587|0|
|2,3,5,9|2|457|9400386|0|
|2,3,5,11|1|889|19562443|0|
|2,3,5,14|2|457|9963155|0|
|2,3,6,9|2|457|9425195|0|

Unique representative negative triple: (0,0),(1,8),(2,16), all distinct, equally spaced on a line. Positive set: 8 16 21 29 34 42 58 68 90 103 133 149 159 180 190 206 236 249 271 281. Its full balanced mask is (0,1,2,3,4,9,12,infinity). Thus it has eight balanced directions, not seven only. No k=3 residual has nine balanced directions. In a fixed normalized seven-mask, the negative separation direction belongs to at most two directions, the orbit of 8 under the stabilizer. In particular no repeated negatives occur.

Reproduce from sims/mass252-simple-agent91 with C++20 and Python3:
    g++ -O3 -std=c++20 signed2.cpp -o signed2
    g++ -O3 -std=c++20 signed3.cpp -o signed3
    python3 negative3.py
    python3 simple_mid91.py

The checker runs every listed case, checks exact node/leaf totals, direction-mask coverage, positive/negative disjointness and all 18 projection profiles. Counts were obtained from complete local runs, not a time-limited search.

## Mass 12 excluded

Here r=2. A30's two-point tomography lemma in high-line tomography section 3 gives two bilinear tracks; its proof does not require the presence of doubles and applies to the simple rows. These tracks are distinct at all six light times. The cap 12 implies each projective graph line misses at least six of its 18 positions, all rich. For a rich row, k=1 is excluded by the previous checkpoint and k=2 by the census is possible only with two distinct absent track points. Hence at least six rich rows have k=2.

The difference T_1-T_2 is a nonzero linear map of two-dimensional spaces. If rank two, its image directions at distinct times are distinct. But only two separation directions (after one fixed normalization of K) are possible in k=2 rows. If rank one, the kernel time is rich, as the tracks differ at all light times. Two coincident tracks there require a negative point: a simple row has multiplicity at most one. This forces k=1 or k=2 with repeated negatives, both impossible. Therefore neither side has a mass-12 line. Global cap 11.

## Three-track tomography lemma

Suppose r=3, with seven light directions on each side, all rows simple. Interpolating the jth homogeneous moments for j=1,2,3 gives biforms of degrees (j,j) agreeing with the light-row moments and light-column moments. Indeed interpolate in w from j+1 light w, using their known degree-j forms in v. At each light v equality at j+1 w implies equality as forms in w. Then for each light w equality at seven v implies equality as forms in v. Subtract the bilinear centroid (the first moment divided by 3), and denote the resulting second and third biforms by Q and T.

At a light v write the three centered linear forms in w as l_1,l_2,-l_1-l_2. Then Q=sum l_i^2 and T=sum l_i^3. Let det Q be the determinant of its symmetric 2x2 coefficient matrix, and Hess(T) the determinant of its matrix of second derivatives in w. The identity
    Hess(T) = -6 det(Q) Q
holds: for l_1=X,l_2=Y one gets Q=2(X^2+XY+Y^2), det Q=3, T=-3XY(X+Y), Hess(T)=-36(X^2+XY+Y^2). Covariance under a linear change of w proves the identity for independent forms; dependent forms give both sides zero. Both sides have degree 6 in v, so seven light v suffice to prove the identity globally.

Work over an algebraic closure of F17(t), with v=(1,t). If Q is nonsingular, choose w coordinates giving Q=2XY. Write T=aX^3+bX^2Y+cXY^2+dY^3. The Hessian identity gives 3ac=b^2, 3bd=c^2, 9ad-bc=3. If one of b,c vanishes, the other vanishes by these equations. If both are nonzero, the first two imply 9ad=bc, contradicting the third. Consequently T=aX^3+dY^3, ad=1/3. Choose alpha^3=a/3 and beta=1/(3 alpha), so beta^3=d/3. For a primitive cube root omega, the three linear forms alpha*omega^i*X+beta*omega^(-i)*Y, i=0,1,2, have zero sum, second sum Q and third sum T.

If Q is identically singular, it is nonzero: for any centered simple triple over F17, independent forms give nonsingular Q, and dependent forms give a nonzero scalar 2(s^2+st+t^2) times a square (there is no nontrivial cube root in F17). At each light v the rank-one Q and T are respectively a square and a cube of the same linear direction, hence satisfy 2Q*dT/dw_i=3T*dQ/dw_i. These identities have degree 5 in v and hold globally. Over the algebraic closure choose Q=kX^2. The Y-derivative identity implies T=gamma X^3. The cubic below then splits into three linear forms in X.

In both cases the Newton polynomial z^3-(Q/2)z-T/3 splits into three linear-in-w factors over the algebraic closure. At two independent light w, all its roots are the three F17 linear forms in v from the corresponding centered B_w. Evaluating each factor at these w therefore recovers its coefficients as F17 linear functions of v. Thus all three global roots are bilinear in v,w. Restoring the centroid gives three F17 linear maps V->U. Equality with the original projection polynomials at light v and at light w proves, by uniqueness of linear factorization, exact agreement of the respective triples. Homogeneity extends the identities to v at infinity. Simple light rows ensure pairwise distinct maps and distinct track positions there. This is a genuine alignment lemma for r=3, independent of the double-specific A30 mass-eleven argument.

## Mass 11 excluded

Here r=3. Apply the lemma and subtract the three tracks. The k=1 and k=2 residual cases cannot have seven balanced directions by the signed censuses. Thus any negative row has k=3 and all three track positions absent. At least seven such rows exist since cap 11 forces each track to miss at least seven positions, and all light positions are present.

For any pair of tracks the difference map is nonzero. Rank two would give seven distinct separation directions at the negative rows, impossible: the unique local signed3 orbit has at most two allowable separation directions for the fixed mask. Rank one would give coincident positions at a rich kernel time, forcing a negative row, which would then have k=3 and a repeated negative, impossible by the census. This excludes every mass-11 line, on either side by duality.

**Conclusion:** any surviving simple mass252 pair has global line cap 10 (previous 14). The non-simple case was already conditionally excluded. The next frontier is r=4 (mass 10); three-track alignment does not by itself imply four-track alignment. No claim is made here of complete mass221 exclusion or original-question resolution.
