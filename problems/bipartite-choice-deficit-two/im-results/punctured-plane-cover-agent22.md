# Exact two-coordinate punctured-product cover (Agent 22)

## Statement

Let n >= 2. Axis i has a_i ordinary and b_i special symbols, with a_i+b_i=Q independent of i and a_i >= 2b_i > 0. Put r_i=a_i/b_i, B=prod b_i, and V=Q^n-prod a_i. In the product X of words with at least one special symbol, a projection group fixes n-2 coordinates and covers all valid completions on the two omitted coordinates. Partial planes (when all fixed coordinates are ordinary) are allowed.

The minimum number M of literal projection groups covering X is exactly (V+delta)/Q^2, where

* for odd n, delta=B[sum_i(r_i+1)-1];
* for even n, delta=B r_j[sum_{i!=j}(r_i+1)-1], for a pivot j minimizing r_j.

This is an exact theorem, not an asymptotic or fractional-cover estimate. In particular it applies to the uniform one-residual-label plane classes in deficit five. It does not yet resolve classes with unequal total alphabet sizes or the full deficit-five integral count.

## Lower bound: a tensor dual of degree one

Use binary categorical words, with 0 ordinary and 1 special. For a word with ordinary support S, write z=|S| and N_S=B prod_{i in S}r_i for its stratum size. Assign total mass
```
x_S = (N_S + B*(-1)^z*(A + sum_{i in S}c_i))/Q^2
```
and give each point in that stratum mass x_S/N_S. The all-ordinary stratum is not in X; temporarily define its mass by the same expression. For every fixed categorical two-face, the alternating sum of the affine function in parentheses vanishes, and the sum of the N_S is Q^2 times the number of literal projections in that category group. Thus the group mass equals that number before removing the all-ordinary stratum. Uniformity within strata implies that each individual projection has mass at most 1, provided every x_S is nonnegative, including the temporary mass.

For odd n take A=-1 and c_i=r_i+1. For z=0,1 the mass is zero. For positive even z it is nonnegative. For odd z>=3 we need prod_{i in S}r_i >= sum_{i in S}(r_i+1)-1. The difference is coordinatewise increasing for r_i>=2, and at r_i=2 reduces to 2^z>=3z-1, true for z>=3.

For even n put m=min_i r_i and A=m^2+2m, c_i=-m(r_i+1). For z=0 the mass is positive; z=1 gives (1+m)(r_i-m), and z=2 gives (r_i-m)(r_l-m). For odd z>=3 the affine correction A-m sum(r_i+1) is nonpositive, so its signed contribution is nonnegative. For even z>=4 the required difference prod r_i - m sum(r_i+1)+A is coordinatewise nondecreasing for r_i>=m>=2. At r_i=m it becomes m^z - mz(m+1)+m^2+2m, nonnegative: at z=4 this is m(m-2)(m+1)^2, and increasing z by one adds (m-1)m^z-m(m+1)>=0.

The full-cube alternating sum is zero for n>=2. Removing the temporary all-ordinary term gives sum_{S proper} x_S=(V+delta)/Q^2 with exactly the displayed delta in both parity cases. This proves the lower bound against *all* literal projections, including partial ones.

## Odd-dimensional categorical covering construction

For odd n>=3 we construct a multiset T_n of full binary two-faces, no face containing the all-ordinary corner, such that incidence at a word with z ordinary coordinates equals 0 at z=n, 2 at z=1, n at z=0, and 1 otherwise. Its overlap cost, after expanding each face to all literal planes in its fixed categories, is B[(n-1)+sum_i r_i]=delta. Every full plane has Q^2 points, proving equality.

For n=3 take all three planes fixing a 1. For n=5 use these ten patterns, where * denotes an omitted axis:
```
**111 *0*10 *10*0 *111* 1**11
0*0*1 0*10* 11**1 10*0* 111**
```
Their incidences are directly checkable.

For the induction n -> n+4, distinguish four prefix types A=all ordinary, B=other words with at least two ordinary coordinates, C=one ordinary coordinate, D=all special. Prefix square covers U (tile the cube) and T_n have incidence vectors (1,1,1,1) and (0,1,2,n). Prefix line covers U and P have vectors (1,1,1,1) and (0,1,1,0); P exists by deleting the two opposite corners from a cyclic reflected binary Gray code, whose remaining two paths both have even length for odd n, and matching consecutive vertices along each path.

Take these products of prefix covers and suffix patterns:
```
prefix squares: U x 0001, T_n x 1111
prefix lines: P x *101, P x 0*11, P x 00*0, P x 101*, U x 100*
```
For each individual prefix word also include the suffix squares from its type:
```
A: *1*0 *1*1 *01*
B: *1*0
C: *1*0
D: **11 *1*1 0**0 1*1* 11**
```
There are only 64 incidence constraints (four types times sixteen suffix words). All are affine in n and hold at n=3 and n=5, by the exact certificate in the companion script. Hence they hold at every odd n>=3. The two bases cover both residue classes modulo 4.

## Even-dimensional construction

If n=2, the single partial plane is optimal. Otherwise select j minimizing r_j. In the special slice of axis j, tile the (n-1)-cube by full two-faces. In its ordinary slice, use the odd-dimensional punctured cover T_{n-1}. This covers precisely X, with extra incidence B r_j[(n-2)+sum_{i!=j}r_i], which equals the stated delta. All groups are full planes, so dividing total incidence by Q^2 gives the lower bound exactly.

## Verification and relevance

The companion standard-library script checks the symbolic 128 affine incidence identities, literal incidence for n=2..13, and eighty exact rational dual and cover comparisons for variable common-Q alphabets. The argument relies only on these finite gadget identities and elementary inequalities; no optimization solver is required.

The result complements the one-coordinate [parity-path formula](punctured-grid-parity-path-agent22.md), the [two-label line theorem](two-label-line-cover-agent22.md), and the [all-order capacity theorem](all-order-capacity-agent22.md). The last already bounds the full integral cover to all algebraic orders for common-missed-base disjoint-extra incidences. The present theorem resolves another exact projection class; exact total counts at deficit five still require handling exceptional short axes and simultaneous duals for all residual classes. No claim is made for concentrated arbitrary overlaps or for the unrestricted weighted-deficit conjecture.
