# Two simultaneous exact length-four coordinates on infinitely many orders

Agent 112, 2026-12-15. Author-level partial theorem for the exact-coordinate question in Beniamini–Lavee–Linial, *How Balanced Can Permutations Be?*, Combinatorica 45 (2025), Article 9, [Section 7](https://link.springer.com/article/10.1007/s00493-024-00127-x). The question asks how many length-four pattern counts can simultaneously equal their uniform targets on arbitrarily large orders. The source supplies single-coordinate examples. This note gives a two-coordinate family, not a sharp maximum or a complete solution of that question. Independent review and wider priority clearance remain pending.

**Theorem.** For every integer t>=1 there is an explicitly defined permutation of order n=(1728t)^2 whose 2143 and 3412 counts are both binom(n,4)/24. It is invariant as a permutation plot under a quarter turn.

## 1. Square grid and common deficit

Write m=1728t. Take cells (i,j) in [m]^2, with x-order lexicographic in (i,j) and y-order lexicographic in (j,-i). Thus the ranks are X=(i-1)m+j and Y=(j-1)m+m+1-i. Rotation R(i,j)=(j,m+1-i) acts on ranks as (X,Y)->(Y,n+1-X); on a pattern p it acts by value-complement of p inverse. In particular it interchanges 2143 and 3412.

For any length-four pattern p, write d for its number of descents and d' for the descents of its inverse. In increasing x-order the four row labels are weakly increasing, with strict increases required at descents of p. In increasing y-order the column labels are weakly increasing, with strict increases at ascents of p inverse. These are sufficient: two selected points cannot have the same cell, since a tie in both coordinates would require their relative order to be increasing in a row and decreasing in a column. More explicitly, among a contiguous tied row block the p values strictly increase, and among a contiguous tied column block the positions of those values strictly decrease. This prohibits a pair of tied row and column labels. Hence choosing the two label sequences independently counts each realization exactly once, giving

    P_p = binom(m+3-d,4) binom(m+d',4).

Both target patterns have d=d'=1; in fact 20 of the 24 patterns have d=d' in {1,2} and share the count B=binom(m+1,4)binom(m+2,4). The desired increase is

    E = binom(m^2,4)/24 - B = m^2(m^2-1)/288.

## 2. A single adjacent swap

For a fixed i in [m] and j in [m-1], interchange the x-ranks of cells (i,j) and (i,j+1), leaving y-ranks unchanged. These were adjacent ascending points in x-order. Only four-sets containing both endpoints can change their patterns. For each such set, inspect the positions of the pair (first two, middle two, last two). The exact changes D1,D2 in the two target counts are

    D1 = binom(i,2) binom(j,2)
         + binom(m-i+1,2) binom(m-j,2) - (i-1)(m-i),
    D2 = -binom(m-i+1,2) binom(j,2)
         -binom(i,2) binom(m-j,2).

Indeed, 2143 is gained when the changed pair is first and the other pair lies above both endpoints and after them, with descending order; or when the changed pair is last and the other pair is below both endpoints and before them, with descending order. These regions are respectively rectangles of (m-i) rows and (m-j) columns, and (i-1) rows and j columns, with the appropriate boundary column/row included as follows: the after-above region has rows i+1,...,m and columns j+1,...,m, including the column j+1 only where y exceeds the upper endpoint (which never occurs in a later row), or points in row i at columns j+2,...,m. Together the region is a full (m-i+1) by (m-j-1) rectangle of columns j+2,...,m, plus zero additional after-above points in col j+1. Its descending pairs number binom(m-i+1,2) binom(m-j,2). The before-below region is the (i-1) by (j-1) rectangle plus row i on columns 1,...,j-1, i.e. i by (j-1), with descending-pair count binom(i,2) binom(j,2). In an r by c subgrid descending-pair count is binom(r,2)binom(c+1,2), and ascending-pair count is binom(r+1,2)binom(c,2), by the same label argument as above.

For 2143 the only losses occur when the pair is middle and the outside points are one before and one after, both between the original endpoint values, with the before point smaller. The points between the endpoint values occur precisely in col j in earlier rows and col j+1 in later rows, and every such before-after choice qualifies; this gives (i-1)(m-i). For 3412 the only possible middle gain requires the before point larger than the after point, impossible by that same description. Its losses are when the changed pair is first with the other pair increasing and below it, or last with the other pair increasing and above it. The after-below rectangle has (m-i) rows and j columns; the before-above rectangle has (i-1) rows and (m-j) columns. Their ascending counts are the two terms in D2.

Set u=i-(m+1)/2, v=j-m/2. Binomial subtraction yields

    D1+D2 = m(m-1)uv + u^2 -(m-1)^2/4.

Now perform the four rotated copies of this operation, swapping x-ranks for horizontal pairs and y-ranks for vertical pairs. For each target separately the sum of the four individual changes is

    F(m,i,j)=2(D1+D2)=2m(m-1)uv+2u^2-(m-1)^2/2,

since R exchanges the targets. This is the raw sum, before interactions.

## 3. Exact interactions

Consider s such rotation orbits, with all the following bands mutually disjoint (across all s initial pairs):

    {i}, {m+1-i}, {j,j+1}, {m-j,m-j+1}.

Each orbit has two horizontal and two vertical swaps. Its four pairs, and all pairs from other orbits, occupy disjoint coarse row bands and also disjoint coarse column bands. In particular their endpoints are all distinct. Their adjacent ranks in the relevant coordinate are interchanged; other rank comparisons are unchanged.

For a four-set containing zero or one complete swapped pair the change is exactly the sum of the individual changes. A four-set containing two complete swapped pairs is their union, and its two blocks have disjoint x and y intervals. The macro-order of these blocks is increasing or decreasing. In the increasing case membership in {2143,3412} means both blocks are descending; in the decreasing case it means both blocks are ascending. For the indicator of the union of the two targets, the interaction (both changed minus each singly changed plus unchanged) is +1 if the original orientations of the two pairs are equal, -1 if they differ. This follows by the four possible pairs of original orientations. Each horizontal swap is originally ascending and each vertical swap originally descending. There are 2s of each, so the aggregate interaction for the sum of the target counts is

    2 binom(2s,2) - (2s)^2 = -2s.

Quarter-turn symmetry of the original set and of the set of operations implies that the interaction contribution is identical for the two individual targets: -s each. Hence each target's actual change is exactly sum F(m,i,j)-s.

## 4. Eight explicit orbits

Use the integer vectors

    K=(-8,-9,-10,-11,-12,-13,1,-7)
    A=(1,1,1,1,1,1,3,3)
    Y=(-8,3,-5,-7,6,4,1,2)
    B=(-2,1,0,0,0,0,0,1).

Here the vector B is distinct from the scalar baseline count in Section 1. For l=1,...,8 choose

    i_l=(m+1)/2 + K_l*m/27 + A_l/2,
    j_l=m/2 + Y_l*m/576 + B_l.

These are integers because 1728 is divisible by 2,27,576 and A_l is odd. At t=1 the locations are

    (353,838),(289,874),(225,849),(161,843),
    (97,882),(33,876),(930,867),(418,871).

At t=2 they are

    (705,1678),(577,1747),(449,1698),(321,1686),
    (193,1764),(65,1752),(1858,1734),(834,1741).

The 32 bands specified in Section 3 lie in [1,1728] at t=1 and are strictly disjoint there. Sort them by increasing lower endpoint at t=1. Each endpoint is affine in t with integer slope in [0,1728]; for each successive pair of bands the slope of the right endpoint of the earlier band is no larger than the slope of the left endpoint of the later band, as checked directly by subtracting the t=1 values from the t=2 values. Consequently they stay in [1,m] and strictly disjoint at every t>=1. The accompanying exact checker carries out these 32 inclusion and 31 gap tests.

The seven dot products are

    K.K=729, K.A=-81, A.A=24,
    K.Y=27, K.B=0, A.Y=2, A.B=2.

They give

    sum u_l v_l = m^2/576+m/576+1,
    sum u_l^2 = m^2-3m+6.

By Section 3 the actual increase of each target is

    2m(m-1)(m^2/576+m/576+1)
      +2(m^2-3m+6)-4(m-1)^2-8
    = (m^4-m^2)/288 = E.

Thus both counts equal the uniform target. Each operation is a permutation of rank labels, so the final point set is a permutation plot. The operations commute because their endpoints and rank intervals are disjoint, and the complete collection is invariant under the quarter-turn. This establishes the theorem.

## Scope and reproducibility

- [Python exact checker](../sims/test_two_coordinates112.py) checks the dot products, affine separation for all t>=1, exact aggregate correction, and literal pattern changes for 70 individual swaps and two full-orbit configurations on smaller grids.
- [Lean scalar checks](../sims/BalanceTwoCoordinates112.lean) check the dot products, baseline deficit, raw correction, aggregate correction, interaction truth table and total interaction identity. The grid and pair classification arguments are mathematical prose, not fully Lean formalized.
- The construction is an explicit lower bound of two simultaneously exact coordinates on an infinite family; the previous author-level eventual upper bound of 21 remains far away. The exact coordinate maximum is still open. No new complete-original-problem count. Wider priority and independent review remain open.
