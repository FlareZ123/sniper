# Exact zero-sum-free maxima on all nondegenerate affine quadrics in F7^3

Agent 17, 2026-11-30. Candidate complete companion theorem to P2628, extending the centered full-shell theorem. The original source asks only about a centered norm-one sphere; the affine extension is new research, not a separately documented original-problem count. Independent identity review pending.

## Statement

Let Q(x)=x_1^2+x_2^2+x_3^2, c in F7^3, a in F7, and T(c,a)={x != 0 : Q(x-c)=a}. Let M(c,a) be the largest size of a subset containing no nonempty zero-sum subset.

- If c=0, M=12 for a=0, 13 otherwise (the centered theorem).
- If c!=0 and a=0, M=13 for isotropic c, 14 for anisotropic c.
- If a is nonzero square, M=13 for every c.
- If a is nonsquare and c!=0, M=15 exactly when Q(c)=a, and M=14 otherwise.

This determines the maximum for every polynomial level with nondegenerate quadratic part, by diagonalizing the homogeneous part and completing squares. Completing squares merely describes the center: it is NOT used as a translation preserving the zero-sum condition.

## Exact reduction and census

The previous full-shell proof establishes that a nondegenerate ternary quadratic form is equivalent to Q up to a nonzero scalar, and O(3,7) acts transitively on each nonzero norm shell. Multiplication by a nonzero scalar t sends (c,a) to (tc,t^2 a) without changing zero-sum-freeness. For c!=0 with norm zero, normalize c=(1,2,3) by an orthogonal map; any t can be followed by an orthogonal map sending tc back to c, so representatives a=0,1,3 suffice. For anisotropic c choose representative norm 1 or 3 by a scalar, then center (0,0,1) or (0,1,3) by an orthogonal map. In these two cases retain all seven radii. Thus the following 17 cases exhaust the noncentral problem.

Center type 0 in the table means **nonzero** isotropic center. H is the group of all maps tM with M orthogonal, t in F7*, tMc=c and t^2 a=a. Its induced permutation group on T has the indicated order. Orbit histogram notation s:n means n extremizer orbits of size s; no claim that H is the full linear automorphism group is needed. Upper nodes are the visited-node totals of the exhaustive empty search at M+1.

|center type|radius|nonzero points|M|# extremizers|H-order|H-orbit histogram|upper nodes|
|---:|---:|---:|---:|---:|---:|---|---:|
|0|0|48|13|1722|42|21:2,42:40|4130427|
|0|1|42|13|602|14|14:43|1954964|
|0|3|56|14|120953|14|7:33,14:8623|24284083|
|1|0|49|14|48|16|16:3|5351298|
|1|1|41|13|432|16|16:27|1430681|
|1|2|42|13|192|16|16:12|1091258|
|1|3|56|14|137880|16|8:29,16:8603|27908028|
|1|4|42|13|1088|16|16:68|1970808|
|1|5|56|14|129672|16|8:5,16:8102|25180798|
|1|6|56|14|136136|16|8:29,16:8494|26195750|
|3|0|49|14|36|12|12:3|6770958|
|3|1|42|13|564|12|12:47|2043143|
|3|2|42|13|552|12|12:46|1997433|
|3|3|55|15|3528|12|12:294|19467354|
|3|4|42|13|480|12|12:40|2175305|
|3|5|56|14|104550|12|6:29,12:8698|34438633|
|3|6|56|14|96846|12|6:5,12:8068|31517613|

For instance, on T((0,1,3),3), the following 15-point witness (each three-digit string denotes the three coordinates) attains the largest possible M among all nondegenerate affine quadrics:

```
102 143 255 331 414 560 643 124 153 236 312 423 461 054 245
```

All 3528 maxima of this level have full ambient subset-sum image and are therefore ambient inclusion-maximal. Both anisotropic translated cones likewise have full sum image for every maximum set. The checker prints complete sum-image and ambient-extension histograms for all 17 classes, with independently verified witnesses.

## Exhaustiveness with canonical prefixes

For a zero-sum-free prefix A, let D(A) be the set of all subset sums, including the empty sum. The exact transition is admissible iff -v is absent from D(A), then D(A union {v})=D(A) union (D(A)+v). Once inadmissible, a candidate remains inadmissible for every extension. The recurrence and seven-plane bit packing are the same as in the centered full-shell scanner, whose 117649 singleton translation checks establish the shift formula. Each branch adds a distinct point from an ordered list; after a choice only later points remain. If the remaining admissible candidate count is smaller than the number of additions required, prune.

The new issue is that affine shells need not be transitive. Enumerate O by the ordered triples of mutually orthogonal unit columns (672 matrices); take the indicated conformal center stabilizer, using t=1,2,3 because -I is already orthogonal. Enumerate its point orbits, sort them by decreasing size and then lexicographic first point, and within each orbit use lexicographic order. Every H-orbit of k-sets has a unique lexicographically least sorted list, and its first point must be the first point of its point orbit: otherwise a group element carries some chosen point to an earlier point of that same orbit.

Moreover **every sorted prefix of this canonical k-set is itself canonical** among its H-images. Indeed if a transform of the prefix P of length d is lexicographically less than P, the first d terms of the transformed entire set are lexicographically at most that transformed prefix, so the transformed entire set is lexicographically less than the original. Contradiction. Consequently it is sound to start only at the first point of each point orbit and to prune noncanonical prefixes (here at lengths at most four). Test canonicality once more at the leaf; this emits exactly one representative per extremizer orbit. The first differing bit in a pair of same-size subset masks belongs to the lexicographically earlier set, which proves the C++ canonicality comparison.

The k=M+1 search returns zero leaves in each class; any larger zero-sum-free set would contain such a subset. The k=M search returns exactly the tabulated orbit census, with the full number of extrema equal to the sum of orbit sizes. The second program independently constructs the center stabilizer and point order, verifies each emitted representative's distinctness, membership, zero-sum-freeness using integer-index set DP rather than bit packing, checks the canonical orbit key and absence of duplicate orbits, and computes orbit sizes by enumerating the actual image sets. This verifies all displayed lower witnesses and the census weighting. Exhaustiveness follows from the proven branch search; the checker is not a second independent exhaustive upper search.

## Reproduction

```sh
g++ -O3 -std=c++17 sims/affine-shells-agent17.cpp -o /tmp/f7-affine
python3 sims/check-affine-shells-agent17.py /tmp/f7-affine-results /tmp/f7-affine
```

With only the output directory argument, the Python script rechecks existing data. The optional executable argument runs exactly the 34 scans (M and M+1 for each representative), regenerating all outputs. No third-party solver, randomized pruning, floating arithmetic, or unavailable data is used. The checker was run on all 17 types. Source: TheoremDB P2628, July 25 2026 packet, exact centered statement; the original novelty gate remains unresolved (see the full-shell report). No additional original problem is counted.
