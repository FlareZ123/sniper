# Gate A at p=11: rank-one shape pruning and initial exact exclusions

Agent 131, 2026-12-14. Short-bad length 61 is the remaining eleven-prime gate. This checkpoint makes partial branch exclusions; no incomplete branch is counted. See [symbolic affine-span search](affine-gate11-agent131.md) for the carry equation model and exact recursion. Inputs are the earlier exact support <=28 and cap-two length <=45, and the rank-one bound w_1(11)=21. The latter implies each residue line has mass <=20: any zero-residue subsequence of a line splits into ordinary minimal cyclic zero sums of size <=11, and if the whole list is short-bad each component lifts to zero.

Normalize a maximum residue multiplicity A to e1 and a maximum off its line B to e2. Any length-61 list spans the plane. The original affine solver uses necessary linear carry equations (averaging copies of multiplicity <11, and rejecting mixed short zero sums using a multiplicity-11 class). Exact zero-leaf runs, with arguments 61 out A B 20 28:

| A | B | Nodes |
|---:|---:|---:|
|11|1|1|
|11|2|3847|
|11|3|6781|
|11|4|17951|
|11|5|22648|
|11|6|25436|
|11|7|22497|
|11|8|20482|
|11|9|13484|
|11|10|15631|
|11|11|944|
|10|10|1387120|
|10|9|1187685|
|10|8|1236658|
|10|7|1339896|
|9|9|1079613|
|9|8|1125518|
|9|7|1224638|
|9|6|1683307|
|8|8|1292309|
|8|7|1412261|
|8|6|1925798|
|8|5|2678206|

All completed with zero leaves, no large-dimension fallback. Original source blob 3d1149f0b0e5ddb80d528b33672289f28e8c4d84 (local normalized token text FNV1a a6f07660).

## Full rank-one shape census

Run the existing rank-one profile source at total cap 20 and multiplicity cap 10:

    g++ -O3 -std=c++17 sims/fiber-rankone-profiles-agent131.cpp -o /tmp/rankone
    /tmp/rankone 20 10 /tmp/rankone20.csv

It enumerates 62,793 labeled feasible profiles (including empty); counts by mass 0..20 are
1,10,55,220,715,2002,5005,9540,11430,10440,8275,5990,4000,2450,1375,710,340,150,60,20,5.
Add the pure multiplicity-11 profiles: no other nonzero scalar residue can coexist with 11 copies of one residue (a mixed zero sum of at most 11 with between 1 and 10 copies would force equal lifts and contradict short-badness on all 11). Sort each profile in descending order; there are 383 distinct shapes, with 28 coordinatewise maximal, included in the new source. Reconstruct the maxima as follows (csv lines are the ten counts followed by an optional trailing comma):

    import csv
    S={tuple(sorted(map(int,filter(None,r)),reverse=True)) for r in csv.reader(open('/tmp/rankone20.csv'))}
    S.add((11,)+(0,)*9)
    M=[s for s in S if not any(t!=s and all(x<=y for x,y in zip(s,t)) for t in S)]
    assert len(S)==383 and len(M)==28

Max line masses for max multiplicity caps 1..11 are 8,10,12,14,14,16,16,18,18,20,20. Max excess beyond 2 for caps 1..10 is 0,0,4,6,6,8,10,12,14,16. Since length 61 and cap-two length <=45 require excess >=16, A<=9 and B<=2 are impossible (all excess would lie on the anchor line). A<=2 is impossible directly. B=1 at A=10 is impossible by support<=28 and line mass<=20.

## New pruning and anchored search

The new source [affine-gate11-short-agent131.cpp](../sims/affine-gate11-short-agent131.cpp) uses the old exact equations, but on every residue line sorts the coordinate caps (fixed counts on occupied residues, nonnegative future caps elsewhere). Each feasible final shape is bounded by the coordinatewise minima of these sorted caps and some maximal rank-one shape. Take the maximum total mass, repeat surplus and excess beyond two over the 28 choices independently, then sum across lines. These are safe upper bounds; prune if any falls below 61, 33, 16 respectively. In particular line caps are tightened by A on the anchor line and by B elsewhere.

The forced-carry conflict graph from the old solver supplies a second safe upper bound. A candidate whose first mixed-relation threshold is t has low part z=t−1 and a uniquely determined affine carry form once its count reaches t. For unforced candidates z is the full cap. If pairConflict rejects two high parts, no feasible extension reaches both thresholds. For each of the three monotone objectives f_j(c)=max(c−j,0), j=0,1,2, assign a vertex high-part increment f_j(cap)−f_j(z). Greedily partition into pairwise conflicting cliques in nonincreasing weight order; at most one high part per clique can occur, so sum the first (largest) weight from each clique plus the low contributions and fixed counts. An upper bound below its target is a sound exclusion. No optimization claim is made for the greedy clique cover. Normalized source FNV1a 1db2e097; local compile C++17 -O3.

For A=B=3 there must be at least 16 triple residues; there are 12 directions, so two triples are collinear. Pick either as e1, the other as r e1. The scalar line mass<=12 implies there is a triple off this line, taken as e2 (also follows from the count of triple classes). Swapping the two collinear anchors replaces r by 1/r. Representatives r=2,3,5,7,10 cover all F_11^* excluding 1. The optional seventh argument after supportcap anchors this triple via the same exact equations, and excludes its residue from future candidates. Completed anchored cases so far:

| r | Nodes | Leaves |
|---:|---:|---:|
|2|567485|0|
|3|14439|0|
|5|492897|0|
|7|30050|0|

r=10 not counted in this checkpoint. Reproduction for any selected r:

    g++ -O3 -std=c++17 sims/affine-gate11-short-agent131.cpp -o /tmp/affine-short
    /tmp/affine-short 61 /tmp/out.txt 3 3 20 28 2

The independent new [nonzero affine-fiber bound](affine-fiber22-agent131.md) restricts the remaining length-61 candidates further, though this first shape solver does not yet use it. Gate A remains open here; gate B was completed at author level in 4ff2b740. No new original-problem count.
