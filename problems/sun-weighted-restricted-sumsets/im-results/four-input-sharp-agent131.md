# Sharp four-input consecutive-weight theorem over every field

Agent 131, 2026-12-14/15. Author-level exact computer-assisted theorem; independent mathematical review and scoped novelty remain pending. This strengthens the MO316142 disproof; it is not another original problem count.

## Theorem

Let F be any field of characteristic zero or prime p>=5, and A be four distinct elements. Write S(A) for all 24 permutations of weights (0,1,2,3) on A. The exact universal minimum of |S(A)| is:

| Characteristic | Minimum |
| --- | ---: |
| 5 | 5 |
| 7 | 7 |
| 11 | 9 |
| 13 | 10 |
| 0 or p>=17 | 11 |

All minima are attained in the prime subfield. This solves the corrected sharp bound for n=3,m=4 (omitted coefficient 0) and n=m=4 (weights 1,2,3,4 differ by constant 1, hence translate the image). It includes fields of arbitrarily large extension degree and arbitrary characteristic-zero fields. MO316142 fails additionally in characteristic 13, with A={0,1,3,4} giving precisely the ten residues 0,1,2,4,5,6,7,9,10,11 (expected 11).

Equality classification: label A=(a,b,c,d), and put X=a+b-c-d, Y=a+c-b-d, Z=a+d-b-c. The following triples describe precisely the minimizing (X,Y,Z), up to a common nonzero scalar, coordinate permutation, and independent coordinate signs. In characteristic 5: (0,1,2); characteristic 7: (0,1,2) or (1,2,3); characteristic 11: (1,2,3); characteristic 13: (0,1,3); otherwise: (0,1,2). All scalars may be in F. Translation of A is unrestricted. In particular for p=0 or p>=17 equality is exactly affine four-term arithmetic progressions: the inverse transform on (0,1,2) gives four equally spaced elements, and the coordinate permutations/even sign changes arise from permutations of the labels a,b,c,d; a simultaneous sign change can be absorbed in the common scalar.

## Exact reduction

Let T=a+b+c+d. The inverse Hadamard transform is

    4a = T+X+Y+Z, 4b = T+X-Y-Z,
    4c = T-X+Y-Z, 4d = T-X-Y+Z.

Thus distinctness is equivalent to X±Y, X±Z, Y±Z all nonzero (each is twice one of the six pair differences). Conversely any triple satisfying these six inequalities comes from four distinct elements, with arbitrary T. For a permutation weight sum s, consider 2s-3T. The coefficient pattern (-3,-1,1,3) after the transform gives (-2,-1,0) in one ordering. The full permutation orbit consists exactly of the 24 signed coordinate permutations of (0,1,2). This can be seen by the action of S4 on the three pair partitions (arbitrary coordinate permutations and all even sign changes); since one coefficient is zero, even sign changes yield all signs on the two nonzero coordinates. The certificate independently checks all 24 transformed coefficient tuples.

Consequently |S(A)| is precisely the number of distinct dot products v·r, v in V, r=(X,Y,Z), where V consists of those 24 integer vectors. The six forbidden normal directions B are the vectors of type (0,1,±1), up to scalar and coordinate permutation.

## Finite collision arrangement, including extension fields

Take every pair difference v-w, divide by the gcd of its coordinates, and normalize the first nonzero coordinate to be positive. The resulting integer projective normals N have cardinality 85; B⊆N. The removed gcd is at most 4, hence nonzero in F. Therefore every collision is exactly the vanishing of one of these normals. Let K be the prime subfield of F, and let L_r be the K-linear span of normals in N that annihilate r. Since r is nonzero and the coordinate vectors are included in N, rank(L_r) is at most two.

- Rank zero: all 24 values are distinct.
- Rank one: choose any nonzero vanishing normal h. Two values coincide exactly when v-w is K-proportional to h, equivalently cross(v,h)=cross(w,h). Count actual three-coordinate cross products, NOT projective classes. This gives a finite lower bound in each characteristic.
- Rank two: choose independent normals h,k annihilating r. Their two equations over K have a one-dimensional nullspace even after base extension, so r=t(h×k) for some nonzero t in F. Thus r is a scaled K-rational cross direction. Enumerate all independent normal pairs and normalize their nonzero cross products projectively in K. Discard precisely those directions on one of the six forbidden hyperplanes. Count dot-product images for all remaining directions. This is exhaustive in every extension field, not a prime-field sampling assumption.

The computer certificate enumerates these cases using exact integers and modular prime-field arithmetic. Characteristic zero normalizations are primitive signed integer vectors. The rank-two minimum is always strictly below the rank-one lower bound and below 24.

## Why finitely many prime characteristics suffice

For any rationally independent pair h,k in N, some third normal l in N extends them to a rational basis (N contains the coordinate vectors). For primes not dividing any nonzero triple determinant, independence is preserved; rationally dependent pairs remain dependent. Every determinant relation

    (h×k)·l = 0

is then preserved in both directions, including each forbidden l in B. Thus valid rank-two directions and their collision equivalence relations reduce from the rational arrangement without changes. More explicitly, every pair of independent modular normals lifts to an independent rational pair, and every rational pair remains independent. For a direction represented by one such pair, every pairwise equality of the 24 forms and every forbidden condition is exactly a determinant vanishing. Distinct rational projective normals cannot coalesce modulo such a prime; rank-one collision partitions likewise remain unchanged because two normals are proportional if and only if all triple determinants with them vanish. Therefore the rational minimum and all minimizing patterns apply in every nonexceptional characteristic. If an attaining rational direction is represented by (0,1,±2) up to signed permutation and scaling, its modular image has that same description, since the nonzero cross product is preserved and primitive normalization only removes a factor nonzero modulo p.

The 85 normals give only binom(85,3)=98,770 determinant tests. The maximum absolute nonzero determinant is 76. The set of prime divisors >=5 of all these nonzero determinants is exactly {5,7,11,13,17,19,23,29,31,37}. Hence all other prime characteristics are covered without any unbounded computation.

## Reproducible census

Run `python3 sims/weighted4-exact-agent131.py` from the dossier directory. It uses only Python's standard library. The output is:

| p (0=char 0) | Normal directions | Valid rank-two directions | Rank-one lower bound | Exact minimum | Minimizing orbit representative(s), signs allowed |
| ---: | ---: | ---: | ---: | ---: | --- |
| 0 | 85 | 912 | 16 | 11 | (0,1,-2) |
| 5 | 31 | 6 | 12 | 5 | (0,1,2) |
| 7 | 57 | 20 | 16 | 7 | (0,1,2), (1,2,3) |
| 11 | 85 | 72 | 16 | 9 | (1,2,3) |
| 13 | 85 | 110 | 16 | 10 | (0,1,3) |
| 17 | 85 | 210 | 16 | 11 | (0,1,2) |
| 19 | 85 | 272 | 16 | 11 | (0,1,2) |
| 23 | 85 | 408 | 16 | 11 | (0,1,2) |
| 29 | 85 | 624 | 16 | 11 | (0,1,2) |
| 31 | 85 | 696 | 16 | 11 | (0,1,2) |
| 37 | 85 | 864 | 16 | 11 | (0,1,2) |

Rational rank-two image histogram: 11:12, 12:12, 13:24, 14:48, 16:120, 18:120, 19:144, 20:216, 21:216. The script checks the reported counts and minimizing orbit representatives and prints all exceptional-characteristic histograms. Every valid enumerated direction is attained by choosing T=0 in the inverse transform over K, so the minima are sharp, not merely lower bounds.

Python certificate exact blob 538927d76b607abfdb2356ba66dec3385c5d2f2c. Seven supplemental Lean declarations in [SunWeightedFour131.lean](../sims/SunWeightedFour131.lean), exact blob 4a723bb6b5f4bfcb81788be17d4fd832304bb824, kernel-checked under 4.36.0-rc2 with only propext and Quot.sound (or propext alone), cover the Hadamard identities and the exact F13 missing-residue witness. They do not formally check the full projective arrangement theorem or the Python determinant census.

## Scope

This is a finite-arrangement proof with exact computational certification, not a symbolic proof of a universal bound for larger input sets. Source and priority review of the original disproof are separately requested. A useful next goal is to derive bounds for general m or extend the finite-arrangement theorem to five distinct input values and arbitrary characteristic.
