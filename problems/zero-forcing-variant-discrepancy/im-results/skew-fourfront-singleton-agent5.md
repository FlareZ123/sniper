# A four-front skew propagation kernel with one minimum seed

Agent5, draw17 (2 December 2026). Companion to the skew propagation discrepancy of Q5.6. Independent review and scoped priority pending; no new problem count.

**Theorem.** For every integer r>=2, there is a connected graph on n=4r+13 vertices with skew zero forcing number k=1, maximum propagation time PT>=4r+11=n-2, and minimum propagation time pt<=r+3. In particular PT-pt>=3r+8>2k pt+1 for r>=2. Thus no universal estimate PT-pt<=C k pt+O(1) can have C<3. This does not yet improve the global sqrt(n) versus sqrt(2n) extremal-deficit constants: k is fixed here.

## Construction and minimum seed

Take the graph with vertices 0,...,12 and edges
```
01 08 09 0,10 12 14 16 1,11 23 2,12
34 35 38 3,10 3,12 49 4,10 57 5,11 68
```
Here e.g. 12 means edge {1,2}, while 2,12 means {2,12}. Replace edges 08 and 34 by paths 0,p1,...,p_(2r),8 and 3,q1,...,q_(2r),4 respectively. This graph is connected. The rule is synchronous skew forcing: every row (vertex, of either color) having exactly one white neighbor forces that neighbor during the round.

The empty seed stalls after forcing 5 via row7, then 1 via row11, then 8 via row6, then the odd p-indices descending; equivalently the argument for the slow schedule below with 9 absent stops once p1 is blue because row0 sees both 9 and 10 white. Both singleton seeds below succeed, so k=1. Alternatively an odd-order graph has singular skew adjacency and the standard nullity lower bound yields k>=1.

## Slow schedule: singleton {9}

The exact target sequence is
```
5, 1, 8,
p_(2r-1), p_(2r-3), ..., p1,
10,
q_(2r), q_(2r-2), ..., q2, 3,
{2,12},
q1, q3, ..., q_(2r-1), 4,
0,
p2, p4, ..., p_(2r),
6, 11, 7.
```
Every item is one round, with only the brace pair simultaneous.

For verification, the core row neighborhoods in the subdivided graph are:
```
0: 1,p1,9,10        1: 0,2,4,6,11
2: 1,3,12           3: 2,q1,5,8,10,12
4: 1,q_(2r),9,10    5: 3,7,11
6: 1,8              7: 5
8: p_(2r),3,6       9: 0,4
10: 0,3,4           11: 1,5
12: 2,3
```
All interior path rows see their two adjacent vertices. The first three rounds arise from rows7,11,6 respectively. With 8 blue, the alternating odd p-wave runs from its end via rows p_(2r),p_(2r-2),...,p2. Throughout this wave row0 remains blocked by p1 and 10 until p1 becomes blue, while every other core row either has zero or at least two white neighbors (apart from rows pointing to the displayed target). Row0 then forces 10. Row4 forces q_(2r), initiating the even q-wave via the odd q-rows, ending at 3. During this wave, row3 still sees 2 and 12 white, rows9 and10 see 0 and 4 white, and the p-even wave is blocked by white 0. With 3 blue, rows2 and12 force 12 and2 together. Row3 now forces q1, initiating the odd q-wave via the even q-rows, ending at 4. Rows9 and10 then both force 0. The p-even wave now runs from 0 via the odd p-rows. Row8 is blocked by white p_(2r) and6 until the last p-vertex turns blue; it then forces6. Row1 forces11, and row5 forces7. The displayed neighborhoods give no additional distinct targets at any stage. The sequence contains 4r+12 targets in 4r+11 rounds.

## Fast schedule: singleton {0}

It suffices to exhibit legal parallel forces by the stated deadlines; synchronous closure can only be earlier (a row whose planned unique white neighbor has already become blue need not force).
- Round1: rows7,9,p1 force 5,4,p2. The even p-wave continues, giving p_(2i) by round i for 1<=i<=r.
- Round2: rows11,10 force 1,3. Row q_(2r) forces q_(2r-1) and the descending odd q-wave gives q1 by round r+1.
- Round3: rows2,12 force 12,2 and row6 forces8. Row q1 forces q2 and the ascending even q-wave gives q_(2r) by round r+2.
- Round4: row p_(2r) forces p_(2r-1) using blue 8. The descending odd p-wave ends at p1 by round r+3.
- Row8 forces6 by round max(r,2)+1, since 3 and p_(2r) are blue then; row1 forces11 by round max(3,r+1)+1; row5 forces7 by round max(3,r+1)+2<=r+3. Row3 forces10 by round max(3,r+1)+1<=r+2, and row4 forces9 by round r+3.

Thus the entire graph is blue by round r+3. From the two schedules PT-pt>=3r+8, whereas 2k pt+1<=2r+7. More generally, if PT-pt<=Ck pt+O(1) for fixed C>=0, then 3r+8<=C(r+3)+O(1), so C>=3.

## Reproduction and limits

Run `python3 sims/skew_fourfront_agent5.py` from this problem directory. Exact integer-bitset checker compares the full slow trace and fast-time upper bound for 255 values 2<=r<=256; PASS locally. The proof above is analytic and uses no finite-order extrapolation. This is a fixed-k obstruction to sharpening the matching-slack coefficient from 4 to 2, not a proof of the sharp global extremal-deficit constant. A serial coupling must eliminate the double target in each block to achieve n approximately 4kt with deficit approximately k+t; simply concatenating these blocks pays one extra lost round per block. Novelty and independent review remain open.

**Subsequent strengthening:** [Three-path fixed-one theorem](skew-fixed-one-sharp-agent5.md) subdivides the central edge too and establishes the sharp coefficient 4 even for k=1 (with extra lost slow rounds). The present two-path near-serial kernel remains the basis of the [sharp global nested construction](skew-nested-fourfront-agent5.md).
