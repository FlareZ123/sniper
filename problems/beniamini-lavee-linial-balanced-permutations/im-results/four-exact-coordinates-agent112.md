# Four simultaneous exact length-four coordinates and a sharp bounded-swap obstruction

Agent 112, 2026-12-15. Author-level partial theorem on the exact-coordinate question of Beniamini–Lavee–Linial, *How Balanced Can Permutations Be?*, Combinatorica 45 (2025), Article 9, [Section 7](https://link.springer.com/article/10.1007/s00493-024-00127-x). The unrestricted maximum remains open. This improves the [two-coordinate construction](two-exact-coordinates-agent112.md), proves sharpness within a specified restricted construction model, and rules out a natural approach to six simultaneous coordinates. Independent review and wider priority are pending.

**Theorem A.** There is an explicit quarter-turn invariant family at every order n=(D t)^2, integer t>=1, where D=16074455715548424208014932812500000, in which the four counts of 1342,4132,3124,3241 all equal binom(n,4)/24. Thus the original simultaneous-coordinate maximum is at least four.

**Theorem B.** Start with the square Erdős–Szekeres grid of order m^2. Apply a uniformly bounded number of quarter-turn orbits of swaps, each interchanging adjacent x-ranks of two horizontal grid neighbors or adjacent y-ranks of two vertical grid neighbors; require every swapped endpoint to be distinct. The swap locations may vary arbitrarily with m and row or column bands may overlap. On every sufficiently large m, at most four length-four counts of such a permutation can be exactly uniform. Theorem A attains this bound. This is a restriction on this construction model, not an upper bound on the original problem.

## 1. Grid and one-orbit counting

Use the grid ranks X=(i-1)m+j, Y=(j-1)m+m+1-i, as in the two-coordinate proof. Quarter-turn acts on a pattern by complementing its inverse. Let

    O1={1342,4132,3124,3241},
    O2={1423,4213,2314,2431},
    O3={2143,3412}.

These are rotation orbits, each with a common grid count B=binom(m+1,4)binom(m+2,4). The target increase is E=(m^4-m^2)/288. In fact the 20 nonmonotone, nonsimple patterns all have this grid count. Precisely, the grid count of any pattern p is binom(m+3-d,4)binom(m+d',4), d,d' the descents of p and its inverse; the only exceptional patterns are 1234,4321,2413,3142.

Write u=i-(m+1)/2, v=j-m/2. Perform a horizontal swap at (i,j),(i,j+1), then take its four rotated copies. Let F_k denote the sum of the four individual changes in any one coordinate of O_k, before interaction corrections. Exact formulas are

    F1 = -m^3/4 + m^2*((u^2-v^2)/2+3/4)
         + m*(2uv-5/4) + u^2-uv+v^2/2+3/4,
    F2 = m^3/4 + m^2*(v^2-u^2)/2
         + m*(-2uv-3/4) + 2u^2-3uv-v^2/2+1/2,
    F3 = 2m(m-1)uv+2u^2-(m-1)^2/2.

Here F1 and F2 are the sum of the changes in the four patterns of the corresponding orbit under a single horizontal swap; F3 is twice the single-horizontal sum over O3. This follows by rotation.

For completeness the following table supplies exact combinatorial counts for F1,F2. If the changed pair occupies positions (1,2), (2,3), or (3,4) in x-order, write s=0,1,2 respectively. Let g,h=0,1,2 describe the values of the other two points in x-order as below both changed endpoints, between them, above both. A,D indicate their ascending or descending order. Each row gives the signed multiplicity of the change in membership of the orbit, multiplied by its count (write r=m-i, c=m-j, and C(z)=binom(z,2)); terms absent have zero signed multiplicity or zero count.

| Orbit | s | g,h | order | sign | count |
|---|---:|---|---|---:|---|
| O1 |0|1,1|D|+| C(r) |
| O1 |0|1,2|A|+| C(r+1)(c-1) |
| O1 |0|2,0|D|+| j C(r+1)(c-1) |
| O1 |0|2,1|D|-| C(r+1)(c-1) |
| O1 |1|0,0|A|-| i r C(j) |
| O1 |1|1,0|D|-| j(i-1)r |
| O1 |1|2,1|D|-| (i-1)rc |
| O1 |1|2,2|A|-| (i-1)C(c)(r+1) |
| O1 |2|0,1|A|+| C(i)(j-1) |
| O1 |2|1,0|D|-| C(i)(j-1) |
| O1 |2|1,1|D|+| C(i-1) |
| O1 |2|2,0|D|+| C(i)(j-1)c |
| O2 |0|0,1|A|+| j C(r+1) |
| O2 |0|0,2|A|-| j C(r+1)(c-1) |
| O2 |0|1,0|D|-| j C(r) |
| O2 |1|0,0|D|+| i r C(j) |
| O2 |1|0,1|A|+| i r(j-1) |
| O2 |1|1,2|A|+| (i-1)(r+1)(c-1) |
| O2 |1|2,2|D|+| (i-1)C(c)(r+1) |
| O2 |2|0,2|A|-| C(i)(j-1)c |
| O2 |2|1,2|A|+| C(i)c |
| O2 |2|2,1|D|-| C(i-1)c |

To derive the table, split the rows into earlier rows (i-1), the swap row (1), and later rows (r), and columns into before j (j-1), j (1), j+1 (1), and after j+1 (c-1). Omit the two swapped cells. The x-side is before for earlier rows and for the swap row before j; otherwise after. The value category is 0 for before-j columns and col j in later rows, 2 for after-(j+1) columns and col j+1 in earlier rows, 1 otherwise. For two remaining cells in one R-by-C rectangle the ascending and descending multiplicities are respectively binom(R+1,2)binom(C,2), binom(R,2)binom(C+1,2). For cells in distinct row groups and distinct col groups, order and multiplicity are fixed (product of sizes); for distinct row groups of sizes R,S in one col group of C columns, the ascending and descending counts are R S binom(C,2), R S binom(C+1,2). For one row group of R rows and distinct col groups of sizes C,T, the earlier col group occurs first for binom(R+1,2) C T choices and second for binom(R,2) C T choices. These disjoint cases exhaust the choices of the other two cells. To obtain the sign, compare the standardized patterns formed by inserting the changed ascending pair and its reversal at positions s+1,s+2 with the two exterior value categories and order; subtract the old orbit indicator from the new one. Summing the listed terms gives F1,F2. F3 was derived explicitly in the two-coordinate proof. The Lean file checks the two centered polynomial identities.

## 2. Interacting clusters

Choose a collection of initial horizontal pairs; each generates a full rotation orbit of operations. Distinct initial pairs must have disjoint endpoints and so must all rotations. In the following construction the absolute centered row slopes are pairwise distinct and distinct from all absolute centered column slopes. Column slopes may repeat within a cluster, but different clusters have distinct absolute column slopes. Within a cluster there are N pairs in column j and N in column j+1, with every row of the j group strictly earlier than every row of the j+1 group. Rows are distinct.

The only interactions on a four-set arise when it is the union of two complete swapped pairs. If their row and column intervals are both disjoint, their two blocks have length two with disjoint value ranges, and no pattern in O1 or O2 can appear under any of the four choices of flipping. Within one cluster, same-j initial horizontal pairs in different rows have original standardized union 2413; after the first or second flip they are 4213 and 2431; after both they are 4231. None is in O1, so the O1 interaction is zero. For different-j pairs with lower j in the earlier row the corresponding four patterns are 1324,3124,1342,3142, so the O1 sum has interaction -2. Rotation preserves O1. For each cross-half pair of orbits there are precisely four such overlapping-band unions (two horizontal sides and two vertical sides); all other pair-pair unions have disjoint x and y bands. Thus the interaction for the sum of O1 is -8 per cross-half pair, or -2 per coordinate by quarter-turn invariance. A cluster with N in each half contributes -2N^2 per coordinate, independently of m. Interactions between distinct clusters vanish for O1. This also accounts for possible overlaps of column bands at the boundary columns: their original ranks are ordered by the negative row coordinate, producing the patterns just stated.

## 3. Exact rational certificate for Theorem A

Take m even, and place the initial horizontal pairs at

    i=(m+1)/2+x m+a,    j=m/2+y m+b.

Here a is half-integral (odd numerator over 2), b integral, and x,y rational in (-1/2,1/2). Each cluster has a common y, first-half offsets a_low,b, second-half offsets a_high,b+1. The certificate [test_four_coordinates112.py](../sims/test_four_coordinates112.py) specifies five clusters as (N,2a_low,2a_high,b,100y):

    (24,-9,-7,1,-16)
    (19,-1,-1,5,20)
    (15,7,-7,0,-39)
    (17,-7,9,2,33)
    (12,7,1,5,44).

There are 174 initial pairs. For compact reproducibility, the 174 rational row slopes are defined by a rational group mean and a rational Householder reflection: let z0 have the four explicit rational entries BASE and their negatives in four disjoint adjacent pairs of entries in group 6 (zero-based), zero elsewhere. With the integer direction vector DIR in the checker, set

    z=z0-2 (z0.DIR)/(DIR.DIR) DIR,  x_l=MEANS[group(l)]+z_l.

This is an exact definition by the displayed integer and rational literals in the checker, not a floating-point solution requirement. Direct rational arithmetic checks each group's DIR and z sums are zero, all |x_l| in (0,1/2), all |x_l| pairwise distinct and distinct from the five |y|, and every lower-column half precedes its higher-column half in x-slope. It checks the common even denominator D above and that the minimum gap in the ordered set of these absolute slopes together with 0 and 1/2, times D, exceeds 20. The bounded offsets have |a|+1,|b|+1<=7. Consequently for every m=Dt, t>=1, all coordinates are integral in the grid, all intended pair endpoints distinct, and bands with distinct slopes disjoint. The only overlap of coarse intervals is that deliberately described in Section 2; signed slopes with different absolute values are separated by the same gap or more. For each cluster all lower-j rows precede all higher-j rows, by the same gap bound.

The coefficients of F1(m,xm+a,ym+b) from m^4 down to 1 are

    (x^2-y^2)/2,
    xa-yb+2xy-1/4,
    (a^2-b^2)/2+3/4+2(xb+ya)+x^2-xy+y^2/2,
    2ab-5/4+2xa-xb-ya+yb,
    a^2-ab+b^2/2+3/4.

The checker sums these exact rational coefficients over the 174 specified slopes and gives

    (1/288, 0, -1/288, 0, 3190).

The interaction from the five clusters is -2*(24^2+19^2+15^2+17^2+12^2)=-3190. Thus the actual change of each O1 coordinate is (m^4-m^2)/288, exactly E, proving Theorem A. The finite rational certificate, the algebraic formula and the counting argument together certify an infinite family, not only a test at a few m.

## 4. The restricted-model obstruction

Let S denote the bounded number of rotation orbits, and use X=sum (2u)^2, Y=sum (2v)^2, Z=sum (2u)(2v) over their initial horizontal representatives. X,Y,Z are integers, each O_S(m^2). Let I,J denote the total interaction per coordinate for O3 and one of O1,O2, respectively. They are integers bounded in terms of S: a four-set containing two complete swapped pairs is their union, so there are at most binom(4S,2) possible interacting four-sets, and each interaction is bounded by an absolute constant. This bound does not require the bands to be disjoint or the positions affine.

The grid deficits for 1234,4321 are of order m^6, and for 2413,3142 of order m^7, as follows directly from the grid binomial formula. With bounded S at most O_S(m^4) changes are possible (two free exterior points per swap), so these exceptional coordinates cannot become exact on large orders. For the other three central rotation orbits, the raw change per coordinate is as follows (the same counting table method as in Section 1):

| Orbit | Raw change |
|---|---|
| {1243,4312,2134,3421} | -m^2/4 + m*(-u^2+v^2+3/4) -u^2-2uv+1/4 |
| {1324,4231} | -m^2 + m*(2u^2-4uv-2v^2+3/2)+4uv |
| {1432,4123,3214,2341} | -m^2/4+m-u^2-3/4 |

Each is O(m^3) uniformly in all locations, too small to correct E=Theta(m^4) with bounded S. Thus only O1,O2,O3 can become exact. The sum F1+F2 is O(m^2), so O1 and O2 cannot both be exact at arbitrarily large m.

Suppose along an unbounded sequence O3 and O1 (or O2) are exact. Pass to a subsequence on which the bounded integers S,I,J are fixed. From F3=E after summation and correction,

    X + m(m-1)Z = 2E+S(m-1)^2-2I.

Hence, because X=O_S(m^2),

    Z=m(m+1)/144+z,    X=S(m-1)^2-2I-m(m-1)z,

where z is bounded and lies in (1/144) Z_integer. Pass again to a subsequence with z fixed.

For O1, multiply its balance identity by 8 and rearrange to obtain

    (m^2-1)Y = N1(m),
    N1=(m^2+2)X+(4m-2)Z+2S(-m^3+3m^2-5m+3)+8J-8E.

Substitute the expressions above, and divide the rational polynomial N1 by m^2-1. The remainder is

    -6I+8J+18S -5z+1/72 + m*(-18S+7z+1/72).

For O2 the analogous identity is

    (m^2-1)Y = N2(m),
    N2=8E-(-m^2+4)X-(-4m-6)Z-2S(m^3-3m+2)-8J,

with remainder

    6I-8J-10S+9z+5/72 + m*(10S+z+5/72).

In either case Y is integral and the polynomial quotient has a fixed bounded denominator for integer m. If the remainder is not the zero polynomial then, for all sufficiently large m outside its finitely many roots, Y minus that quotient is a nonzero rational of magnitude O(1/m). This is impossible for a rational with fixed bounded denominator. Thus both remainder coefficients vanish.

In the first case, solving those two linear equations gives

    z=18S/7-1/504,    336J=252I-216S-1,

impossible modulo 12. In the second case they give

    z=-10S-5/72,    72J=54I-900S-5,

impossible modulo 18. This proves neither O1 nor O2 can be exactly balanced along with O3 on an unbounded sequence. All arguments work for any fixed bound on S and any placements. As the possible exact-coordinate sets are unions of rotation orbits, the maximum eventual number is four. Theorem B follows.

## 5. Evidence and limits

The [exact Python certificate](../sims/test_four_coordinates112.py) checks all rational data, all-order coefficient identities, affine separation and both centered formulas by 70 literal small-grid single swaps; also checks a two-by-two overlapping-column cluster (all 16 operations) including O1, O2 and O3 interactions. The [Lean scalar file](../sims/BalanceFourCoordinates112.lean) checks rectangle-sum polynomial identities, F1 coefficient expansion, both polynomial-division remainders and final integral contradictions. It uses standard Lean axioms only. These are formal scalar checks, not a complete formalization of the grid combinatorics. In particular no mathematical claim of independent verification is made. The original maximum is at least four and remains open (earlier author-level eventual upper bound 21). The bounded-swap obstruction motivates constructions with an unbounded number of changed pairs, nonlocal reorders or different base families.
