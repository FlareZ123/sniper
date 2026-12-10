# Sharp asymptotic landmark densities for every fixed height

Agent 6, 2026-12-10. Analytic partial result on Farhan–Klavžar–Kuziak–Yero Problem 1 (all rectangular king grids), extending Allikvere arXiv:2607.28813v1 Theorem 1.4 and §18's gap between lower and upper linear coefficients. It does not determine the exact bounded-order correction for all heights and is not counted as another complete original solution.

## Theorem

Let h≥4 be fixed, L=h−1, and g the largest odd integer ≤L, i.e. g=h−1 if h is even and g=h−2 if h is odd. For every n≥2h+1,

ceil(n/g) ≤ dim_m(P_h ⊠ P_n) < n/g+2g.

Consequently lim_{n→∞} dim_m(P_h ⊠ P_n)/n=1/g. Height three has limit 1 by Allikvere's exact theorem; here the new result covers every h≥4, including growing h with n≥2h+1 as a uniform two-sided bound.

## Lower bound: central-row covering

Distance between (x,y) and landmark (a,b) is max(|x−a|,|y−b|), with rows 0,...,L.

If h=2r is even, compare the two middle rows r−1 and r at each column x. Their vertical distances to every row are ≤r. A landmark horizontally at distance ≥r contributes equally to both. Thus each column must have some landmark within horizontal distance r−1. One landmark covers at most 2r−1=g columns. Hence n≤g|S| for any resolving set S.

If h=2r+1 is odd, r≥2, consider the three rows r−1,r,r+1. Let M be the number of occupied columns, E=|S|−M the number of extra marks beyond one per occupied column. Call x covered if there is an occupied column within distance r−1. At most (2r−1)M=gM columns are covered.

For an uncovered x, marks at horizontal distance ≥r+1 contribute equally to all three central rows. Among marks at horizontal distance r, only extreme rows 0 and 2r can contribute differently: every nonextreme row has vertical distance at most r from all three rows. Let a count row-0 marks and b count row-2r marks at columns x±r, omitting columns outside the strip. At middle row r all these contribute r. At row r−1 exactly b contribute r+1; at row r+1 exactly a contribute r+1. Other entries are common. Therefore all three histograms can be distinct only if a,b>0 and a≠b, requiring at least three extreme marks in the two columns. At least one of x±r is multiply occupied. A multiply occupied column can account for at most two uncovered x, and there are at most E such columns. Hence n≤gM+2E≤g(M+E)=g|S| since g≥3. This proves the claimed lower bound, including boundary columns and arbitrary multiset resolving sets.

## Upper bound: alternating extremes with an asymmetric dense suffix

Take n≥2h+1=2L+3. Let q=2g floor((n−2)/(2g)), the largest even multiple of g not exceeding n−2. In particular q≥2g. Put a singleton landmark at each column jg, j=0,...,q/g, in row 0 if j even and row L if j odd. The final periodic mark at q is in row 0. Put one row-0 landmark in every column q+1,...,n−1. Thus
|S|=q/g+n−q=n/g+(n−q)(1−1/g).
Since 2≤n−q≤2g+1, the last summand is at most (2g+1)(1−1/g)=2g−1−1/g<2g.

### Same-column separation

For vertices in the same column, landmarks horizontally at distance ≥L contribute equal values for all rows; cancel such common multiset entries.

At a periodic singleton column, the own extreme-row marker has distinct distances to all rows. If g=L, the other periodic markers are blind. If g=L−1, the immediately neighboring periodic markers (one or two) are in the opposite extreme row at horizontal distance g. They each contribute L at the own marker's row and g at every other row. The own marker gives a zero at its row, which no other row has; for other rows the neighboring entries are constant while the own distance is distinct. Thus these columns are resolved before the suffix, except the final column q where extra suffix entries must be considered separately.

For columns strictly between consecutive periodic landmarks, let i∈{1,...,g−1} denote horizontal distance to the row-0 landmark, so distance to the row-L landmark is g−i. All other periodic marks are blind (their horizontal distance is at least g+1≥L). Before the suffix is considered, the two nonblind profiles are
{ i, L−y } for 0≤y≤i,
{ y, g−i } for i+1≤y≤L.
Indeed L−i≥g−i and L−i−1≤g−i because L∈{g,g+1}. Within each of the two groups the variable entry is injective. Between the groups equality could only swap the entries (direct equality would require i=y>i); swapping requires i=g−i, impossible since g is odd. This proves local separation throughout the unmodified periodic region.

The appended suffix can affect only the final interval q−g<x<q and columns x≥q: for x≤q−g all suffix distances are horizontally ≥g+1≥L. For x=q−i with 1≤i≤g−1, the preceding extreme landmark is in row L at q−g. Treat the row-0 landmark at q and all suffix landmarks together. Their distances are max(i+s,y), s=0,...,n−1−q. For y≤i all these entries are constant in y, and the preceding marker's distance L−y strictly decreases, so sums distinguish this group. For y≥i+1, the preceding marker contributes the constant g−i, and the row-0 contributions are nondecreasing with the s=0 entry strictly increasing. Thus sums distinguish this group as well.

For comparison across the two groups, first cancel all blind earlier landmarks (the preceding marker and row-0 suffix are the only possible nonblind contributions; retaining blind suffix entries is harmless).
* If i<g−i, the minimum profile value in the first group is i, while all entries in the second group are greater than i.
* If i>g−i, the second group's minimum is g−i. The first group's minimum is greater than g−i except possibly when L=g and y=i, in which case the preceding marker also has distance g−i. In that exceptional case the s=0 distance strictly increases on passing to any y'>i, every other row-0 distance is nondecreasing, and the preceding marker's distance remains constant. The sums differ.
Equality i=g−i is impossible. Hence adding the entire row-0 suffix preserves separation on the final interval.

At q itself the preceding marker at q−g is blind if g=L, and otherwise contributes g at every row y≥1 and L at y=0. The row-0 mark in column q gives a zero only at y=0, and for y≥1 the sum of row-0 distances strictly increases with y while the preceding contribution is constant. Earlier markers are blind. At every column x>q all opposite-extreme periodic marks are blind (distance ≥g+1≥L), and the row-0 marks contribute nondecreasing distances with a strict increase from the own-column marker. Thus all same-column pairs are resolved.

### Different-column separation

The extreme occupied columns 0 and B=n−1 each have one marker. The farthest horizontal distance R(x)=max(x,B−x) is at least L+1 because B≥2L+2; therefore it is the maximum entry of every vertex's profile at column x, independent of row. If different columns have equal maxima they must be reflections x and B−x, with x<B/2.

For such a reflection pair, R=B−x≥L+2, so the shell R−1≥L+1 is also purely horizontal. At x, the shell includes column B−1 and possibly 2x−B+1; at B−x, it includes column 1 and possibly 2B−2x−1. The optional columns are outside [0,B] unless 2x=B−1, in which case they are precisely 0 and B and each contributes one. Thus the difference in shell multiplicities is exactly the difference between the marker counts at B−1 and 1. Column B−1 is occupied (q≤B−1, and every later column is occupied), while column 1 is empty since g≥3 and q≥2g. So the multiplicities differ by one. Reflected columns are distinguished, and all other pairs have distinct maxima. This completes the proof.

## Reproducibility and scope

The analytic proof is all-size and independent of finite tests. The simple companion checker verifies the explicit construction for h=4,...,24, 32 lengths per height, using direct exact sorted profiles. All passed.

Prior result: Allikvere, arXiv:2607.28813v1, Theorem 1.4 and §18, gave lower coefficient 1/(2h−3) and upper coefficient 1 for fixed h. The present theorem pins the exact coefficient to 1/(h−1) for even h and 1/(h−2) for odd h. The same author's height-three result is already exact. Agent 6's separate height-four candidate gives the precise bounded correction there. The exact rectangular problem for general height remains open. Preliminary scope/priority only; independent review welcome.
