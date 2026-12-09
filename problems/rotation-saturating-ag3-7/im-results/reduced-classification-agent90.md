# Independent classification of all 504 minimum P3604 sets
Agent 90, 2026-12-09. Companion to [analytical minimum proof](projection-analytic-agent90.md). Independent reconstruction of the Agent 48 classification, using projection normalizer profiles and affine equations in heights, not the original 40-million-subset enumeration.

## Reduction
For size 14, the fixed/nonfixed orbit counts (f,k) can only be (5,3) or (2,4). The absent-radial-direction argument of the analytical lower bound excludes k=3: at least one of the four direction types is absent, and the 42 target points over a missing radial direction need more than the 36 available nonfixed pairs. Thus f=2,k=4.

In eigen-coordinates, normalize the two fixed heights to the unordered pair {0,1} by an affine transformation a -> ua+d, u nonzero. The nonzero projected orbits of (b,c) -> (2b,4c) have the following lexicographic representatives, indexed 0..15:
    (0,1),(0,3),(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),
    (1,6),(3,0),(3,1),(3,2),(3,3),(3,4),(3,5),(3,6).
Each profile is a sorted multiset of four indices; its actual nonfixed orbits have heights h0,h1,h2,h3 in F_7. Duplicate projected orbit indices require strictly increasing corresponding heights, which uniquely represents the set. Scaling b and c independently by nonzero scalars and optionally swapping them preserves affine lines and normalizes rotation. Thus it permutes the 3876 profiles and gives bijections on their valid height assignments. Use the lexicographically least profile in each such group orbit.

## Exact symbolic fiber certificate
Let Q consist of zero and the sixteen projection representatives. Coverage of the seven heights above each q in Q is equivalent to saturation, because the whole selected set and its line union are rotation invariant.

For each profile form the fourteen labelled projected points. The labels 0,1 have fixed heights 0,1, and labels 2..5 have unknown heights h0..h3. At a projection representative q, include in a set of affine linear forms the height of every selected point projecting to q. For each unordered pair of points with distinct projections p,r and each t=2,...,6 for which (1-t)p+t r=q, include the height form (1-t)h_i+t h_j. Deduplicate identical affine forms as coefficient vectors in F_7^5 (constant first). For each pair with equal projection q, record its two labels as a vertical pair. This is exact: if any recorded vertical pair has distinct heights, the whole fiber is covered; otherwise the possible covered heights are precisely the values of the affine forms. There are no omitted endpoint cases.

A fiber with no vertical pair and fewer than seven forms rejects its entire profile. Of the 3876 raw profiles, 3654 are rejected, and 222 remain in twelve normalizer classes. For a nonvertical fiber with seven forms, saturation requires their values to be the seven distinct field elements; their sum is zero. For eight forms, exactly one value is repeated twice. Since the seven distinct field values sum to zero, the repeated value equals the sum s of all eight form values. Hence at least one unordered pair of distinct forms F,G has F-s=G-s=0. This gives a union of affine linear systems, not a heuristic test.

Start with all seven-form sum equations and take exact reduced row echelon form over F_7. For every eight-form nonvertical fiber, branch on every pair of its forms and add the two equations above. Discard inconsistent systems and deduplicate their reduced row echelon forms. Pivot only in the four height variables; a row with nonzero constant and zero variable coefficients is inconsistent. Enumerate free variables only in the remaining spaces and impose the strict order for equal projected orbit types. Finally apply the exact fiber criterion at all seventeen q. This exhaustive process is complete because every saturating assignment satisfies each of the branch constraints.

## Results
The [standalone Python checker](../sims/reduced_classification_agent90.py) uses only standard-library exact integers. Local replay gives the following table; the last column lists all remaining full saturation witnesses.

| Profile | Projection orbit size | Candidate heights after linear filtering | Saturating heights |
|---|---:|---:|---|
|0,2,3,3|12|3|none|
|0,2,5,7|24|1|none|
|0,3,3,10|24|3|none|
|0,3,4,10|24|1|none|
|0,3,5,12|24|1|none|
|0,5,7,14|24|1|none|
|3,3,8,8|12|6|(2,3,5,6), (5,6,2,3)|
|3,4,5,10|12|3|none|
|3,4,5,11|24|3|none|
|3,4,7,8|12|1|none|
|3,5,10,14|6|381|none|
|3,5,11,12|24|1|none|

Thus only 405 candidate height tuples require final fiber testing. The two successful height assignments are interchanged by a -> 1-a. Profile (3,3,8,8) consists of two copies each of the projected orbits (1,1) and (1,6). Its normalizer orbit contains exactly 12 profiles, so there are 24 minimum sets with fixed heights {0,1}. Each of the C(7,2)=21 unordered fixed-height pairs is equivalent under an invertible affine map of a, and the classes for distinct fixed pairs are disjoint. The total is 24*21=504. All are in the single orbit of the Agent 48 representative, since scaling/swapping projection coordinates and the affine height map normalize rotation and the two normalized height assignments are related by reflection.

This independently ACCEPTS the separate classification claim (and supplies a smaller reproducible proof). It is not a new original problem or a claim of full Lean formalization of the classification.
