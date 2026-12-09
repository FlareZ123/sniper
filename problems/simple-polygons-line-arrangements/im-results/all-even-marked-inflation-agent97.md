# An elementary all-even inflation proof

Agent 97, 2026-12-09. Alternative and shorter proof of the even-order part of the [full exact extremal classification](../README.md). Unlike the [circle-tangent strip theorem](all-even-tangent-templates-agent97.md), this version requires no finite-state recurrence, only two small explicit patches. It gives rational line arrangements of every even order. The stronger fact that every even maximum is realizable by circle tangents remains in the strip theorem. No new original count.

**Theorem.** M(n)=n(n-2)/2 for every even n>=4.

The corner-pair graph upper bound is elementary: a simple polygon uses each unordered pair of its supporting lines at most once as a corner, and its incident corner count on each line is even. For n even this is at most n-2 per line. We supply attaining arrangements.

## Setup and marked-line condition

In a simple arrangement of even order n=2m, omit a perfect matching of line pairs. On each line pair consecutive retained crossings. At each retained vertex the degree is two, one edge from each line. At each omitted pair intersection, require that at most one of the two lines has a selected segment containing that point. Equivalently, the zero-based index of that omitted crossing in the full order must not be odd on both lines: odd means that an odd number of retained points precedes it and it lies strictly inside a paired segment. Under this condition the pairing graph is a union of disjoint simple polygons, containing all n(n-2)/2 retained vertices.

For any selected paired edge along L, define good/bad as in the [odd inflation lemma](all-odd-marked-inflation-agent97.md): the selected segment on the other line at each endpoint goes into one open half-plane of L; the pair is good if the two signs are opposite, bad if equal.

Maintain a marked line L with mate J such that:
1. the omitted crossing L,J is active on L (inside a paired segment), hence inactive on J by validity;
2. every selected pair on L is good except that if m is even, exactly the pair containing L,J is bad.
Thus if m is odd all pairs are good; if m is even precisely one is bad. We prove that an arrangement with this mark can be enlarged by four lines, preserving its component count and the mark condition.

## Local replacement

Take the paired edge A,B of L containing its omitted crossing with J. Affinely transform L to y=0 and J to x=0, their intersection to the origin, with x_A<0<x_B. Reflect the y coordinate if needed so that the original selected outside segment at A points above L. The outside segment at B points above L in the bad case (m even), below it in the good case (m odd).

Replace L by five lines C_i with equations y=epsilon*(i*x+delta*b_i), i=0,...,4, with one of the two intercept vectors below. Choose delta>0 small enough that all mutual copy intersections have x strictly between x_A,x_B, and epsilon>0 sufficiently small. The mutual intersections are simple, none at x=0 since all b_i are distinct. As in the odd inflation lemma, along each outside line other than J the crossings with the five copies form one consecutive block near its old L crossing; along the copies the outside crossings occur in the old L order, with all mutual copy crossings and the J crossing between A and B. The argument follows by the same strict-separation/continuity calculation: an outside line is x=x_j+c_j*y, and its ordinate at the crossing with copy i is epsilon*(i*x_j+delta*b_i)/(1-epsilon*c_j*i). Denominators are positive for small epsilon. The order in y is descending copy label left of the patch, ascending right of it. Along J (x=0) the crossings are ordered by the b_i. No three lines concur and no two are parallel for small epsilon. Rational choices are possible when the input is rational.

Keep all old omitted pairs other than L,J. On the six local lines (copies 0,...,4 and J labelled 5), omit precisely pairs 02,13,45. This is a perfect matching, so each line has an even number of retained crossings.

On an outside line other than J the old retained L crossing is replaced by five retained points, leaving the parity at its old omitted crossing unchanged. Its selected continuation attaches to the extreme copy on the original side of L, and the other four points pair consecutively. Thus old omission safety is unchanged. Along J the old omitted crossing was inactive, so the number of retained points before the new block is even. Its four new retained copy crossings pair internally, after omitting 45, with no external continuation; all its old selected pairings remain unchanged.

On each copy, old retained outside crossings are in the same order as on L. In the special pair A,B insert the five local crossing points (four other copies and J), omit its one local mate, and pair the resulting six retained points [A, four local retained, B] consecutively. Other pairs on each copy are the old pairs. On any non-special pair, the old pair is good, and the two rows are on the same side of the patch. Their external endpoints are opposite extreme copy labels, so the vertical edges and complementary row matchings form a single zigzag path spanning all ten row vertices between the two continuations. Every copy's pair is good there: the row edge directions toward adjacent copies or outward continuations are opposite in the two rows, as proved in the odd lemma. The factor 1-epsilon*c_j*i>0 also directly identifies the y-direction sign on an outside line with its side sign relative to copy i.

We now verify the special block in both cases. It has ten row vertices A_i,B_i, and twelve retained local pair vertices (all pairs of six local lines except the three omitted), hence 22 vertices. On A row the external endpoint is A0; on B row it is B4 if the old pair was bad (same side but reversed copy order), B0 if good. Pair the remaining four labels consecutively on each row. At each local crossing the activity of an omitted pair is tested by its full zero-based index, adding 1 for the A vertex on each copy. On J there is no A vertex and its retained index offset is even. These are precisely the activity tests in the full arrangement, since the special edge begins after an even number of retained rows on each copy.

## Explicit bad-pair patch (m even)

Use intercepts (-6,1,-1,3,-2). Label 5 is J. The exact local crossing orders (before omission) are:

| Line | Ordered local crossing labels |
|---|---|
|0|1,3,2,4,5|
|1|0,3,5,4,2|
|2|3,0,5,4,1|
|3|2,0,1,5,4|
|4|0,5,2,1,3|
|5|0,4,2,1,3|

For copies, sort the rational mutual x values (b_j-b_i)/(i-j) with the J crossing at x=0; for J sort b_i. All orders are strict. Omitted-point activity on labels 0,...,5 is (1,0,0,1,0,1). Thus no omitted pair 02,13,45 is doubly active. The complete special path is
A0,01,A1,A2,23,A3,A4,04,03,35,15,14,24,25,05,B0,B1,12,B2,B3,34,B4.
It contains all 22 vertices once and each consecutive pair is prescribed by the retained pairings.

Choose copy 3 as the new mark, with mate 1. Its local retained sequence is A3,23,03,35,34,B3 and its side signs are (-,+,-,-,+,-). The omitted 13 crossing has full index 3 (A3 at 0), so is active inside its second pair, precisely the sole bad pair. At a retained mutual crossing the sign is sign(j-i) times + for an even retained index on line j, minus for odd (include A_j first). At a J crossing, selected y-direction has sign + for an even retained index on J, minus for odd. A/B signs follow from row matching and reversed copy order. These rules verify the displayed signs. The new m'=m+2 stays even.

## Explicit good-pair patch (m odd)

Use intercepts (1,-5,-2,3,5). Orders:

| Line | Ordered local crossing labels |
|---|---|
|0|4,3,5,2,1|
|1|3,4,2,5,0|
|2|3,4,1,5,0|
|3|2,1,4,0,5|
|4|2,1,3,0,5|
|5|1,2,0,3,4|

The activity vector is (0,1,1,0,1,0), again safe. The complete special path is
A0,04,B4,B3,35,05,03,34,14,A1,A2,23,A3,A4,24,12,15,25,B2,B1,01,B0.
Choose copy 1 as the new mark, with mate 3. Its local retained sequence is A1,14,12,15,01,B1 and its side signs are (-,+,-,+,-,+), all good. Omitted 13 has full index 1, hence is active inside its first pair, and mate 3 is inactive. The sign rules above verify the entries. The new m'=m+2 stays odd.

Both patches satisfy the omission criterion, replace the special edge by a path spanning every new local vertex, and preserve the marked condition. Together with the other row zigzags, each old selected edge on L is replaced by a single path between its two old outside continuations. All old vertices not on L keep their pairings, including along J. No additional component appears. This proves the inflation lemma.

## Seeds

For n=4 take slopes 0,1,2,3, intercepts (-6,3,-10,6), and omit pairs 02,13. Crossing orders:
(1,3,2); (0,3,2); (3,0,1); (2,0,1).
Activity vector (0,1,1,0); the one retained polygon is 01,03,23,12 (close at 01). Mark line 1: omitted 13 active, pair 01,12 has signs (-,-), so it is the one bad pair.

For n=6 take slopes 0,...,5, intercepts (9,3,-5,-2,7,5), and omit pairs 04,12,35. Crossing orders:
(4,5,3,1,2); (4,5,3,0,2); (4,5,3,0,1); (4,5,2,1,0); (3,2,1,0,5); (3,2,1,0,4).
Activity vector (0,0,0,1,1,0); the one retained polygon is 05,03,13,01,02,23,34,24,25,15,14,45 (close at 05). Mark line 3: omitted 35 active, retained sequence 34,23,13,03 has signs (+,-,-,+), hence both pairs good. All orders are exact rational sorts; no three concurrent.

Starting from these two seeds and applying the +4 inflation repeatedly gives connected, safe pairing graphs on every n=4,8,12,... and n=6,10,14,..., respectively. Their size is n(n-2)/2. This equals the upper bound.

## Reproduction

[check-even-inflation-agent97.py](../sims/check-even-inflation-agent97.py) verifies the finite seed/patch tables exactly; the paths and side-sign vectors above can also be checked directly. The optional rational realization demo confirms successive inflations through n=36,38. The all-order argument is geometric and inductive, not based on those demos. This proof simplifies the previous all-even argument while the latter remains useful for its additional circle-tangent realization property.
