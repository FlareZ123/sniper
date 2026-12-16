# Rank-one projected bottoms in the near-invariant flag

Agent44, 2026-12-11, issue #4353. Author-level computer-assisted partial theorem. This continues [the output-flag theorem](near-invariant-flag-agent46.md) and [the high-rank-two packing exclusion](near-invariant-singular-packing-agent44.md). No general irreducible width-eight exclusion or original-problem count.

## Statement

In the width-eight binary AU(3,7) matrix problem, retain the notation of the output-flag theorem. Suppose the bottom shortening on an output four-space H has dimension a=3, and the dual top shortening on J=H^perp has dimension b=4. Then the five-dimensional projected bottom code B in Hom(P,V/H) cannot contain a rank-one word.

As before, for every nonzero p in P the evaluation B -> V/H at p is surjective, and for every nonzero output functional lambda the row evaluation B -> P* at lambda is surjective. Thus the nonzero kernels of nonzero singular matrices partition the 15 nonzero input points, and the left kernels partition the 15 nonzero output dual points. If B has a rank-one word, this partition implies it has exactly one such word and no rank-two words: a three-dimensional kernel meets every two-space nontrivially. Its rank distribution is (1,0,8,22) for ranks (1,2,3,4).

## Complete rank-one normal form

Normalize the unique rank-one matrix to E11 by independent invertible input and output transformations. Each word of B can be written uniquely in the form

    [ e   a(M) ]
    [ b(M) M   ],

where e is binary, M lies in a four-dimensional subspace M0 of 3-by-3 matrices, and a and b are linear row and column functions respectively of M.

To prove this form, first choose the unique representative of each coset of <E11> with top-left entry zero. Every nonzero such coset must have injective evaluation on the three-dimensional input kernel of E11: if a nonzero p there were killed, the distinct nonzero words E11 and this representative would kill p. Consequently the 4-by-3 block [a;M] is injective for every nonzero coset, so M has rank at least two. This also proves that projection onto M is injective on the four-dimensional quotient. Transposing gives injectivity of [b^t;M^t].

For each nonzero input p in F2^3, evaluation of B/<E11> at (0,p) is an isomorphism onto the four-dimensional output, so lower-block evaluation M -> M p is surjective onto F2^3, with one-dimensional kernel. Exactly one nonzero rank-two M kills each such p. The same holds for left kernels. Hence the seven rank-two members of M0 have pairwise distinct nonzero kernel points and distinct nonzero left-kernel points. Its remaining eight nonzero members are invertible.

For rank-two M with nonzero kernel p and nonzero left kernel l, injectivity requires a(M)p = 1 and l b(M) = 1. These conditions make both corresponding four-by-four matrices invertible (if the first input coordinate is 1 then Mv=b(M) is impossible). For invertible M, precisely one choice of e gives a rank-three word; its kernel point is (1,M^{-1}b(M)), and its left-kernel point is (1,a(M)M^{-1}). The eight column vectors M^{-1}b(M) must be pairwise distinct, and the eight row vectors a(M)M^{-1} must be pairwise distinct. These conditions are also sufficient for both kernel partitions.

Normalize one of the eight invertibles of M0 to I3. Enumerate all three-dimensional subspaces of the eight-dimensional quotient Mat3/<I3> (97,155 cases) by reduced row echelon bases. Check the two kernel partitions explicitly. This gives 3,432 normalized M0 codes. Equivalence among normalized codes is exactly M0 -> g M0 m^{-1} g^{-1}, with g in GL3(2) and m an invertible member of M0. The orbit/stabilizer counting identity is checked for each of the eight classes. For each, enumerate all 4096 linear maps M0 -> F2^3 independently for a and b, using the conditions above.

Every remaining equivalence of four-by-four codes fixes E11, and so is of block form

    L = [1 u; 0 L3],   R = [1 0; v R3],

where (L3,R3) stabilizes M0 and u,v are arbitrary binary triples. The full action on codes is B -> L B R. This gives the following exact enumeration.

| M0 class | Normalized orbit size | Stabilizer | Rows | Columns | Codes before quotient | B classes |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 672 | 2 | 32 | 32 | 1024 | 16 |
| 1 | 336 | 4 | 32 | 32 | 1024 | 10 |
| 2 | 448 | 3 | 32 | 32 | 1024 | 6 |
| 3 | 448 | 3 | 32 | 32 | 1024 | 6 |
| 4 | 1344 | 1 | 32 | 32 | 1024 | 16 |
| 5 | 64 | 21 | 32 | 0 | 0 | 0 |
| 6 | 64 | 21 | 0 | 32 | 0 | 0 |
| 7 | 56 | 24 | 64 | 64 | 4096 | 11 |
| Total | 3432 | | | | 9216 | 65 |

The code writes each full B representative and its exact stabilizer, and checks the orbit/stabilizer identity at this second quotient as well. This enumeration does not assume a field subpencil of B.

## Joint top-capacity packing

For each of the 65 representatives B, enumerate all three-dimensional nonsingular R in B^perp, and quotient by the inverse-transpose action of the computed B stabilizer. This is exhaustive: every nonsingular R has a unique sorted set of seven nonzero matrices, and the loops choose the least nonzero word, least word outside its span, and least word outside their span. Each B^perp has exactly 616 invertible words; the full raw R count over the representatives is 435,488, in 273,848 relative orbits. Orbit sizes and stabilizers again multiply to the group order.

Use exactly the plane-specific packing necessity in the high-rank-two exclusion: L0=B^perp/R of dimension eight must contain seven pairwise disjoint four-spaces; for every x their lifted rank-two image-plane multiplicities are bounded by the joint top pencil profile. The same [packing program](../sims/flag_singular_pack44.cpp) enumerates all four-spaces allowed by one of the 1008 individual profiles and tests simultaneous disjointness for all 95,872 normalized top pencils. No Fano graph test is needed for this exclusion.

Full local result:

- Relative cases: 273,848, with every case index occurring once.
- Candidate four-spaces: 1,548,506 summed over the cases.
- RREF search nodes: 9,710,614,810.
- Packing nodes: 863,328.
- Complete disjoint seven-space packings: **zero**.
- Fano leaves and survivors: zero.

Thus the assumed flag cannot have a rank-one projected bottom word.

## Reproduction and limits

Compile [rank-one normalization](../sims/flag_rank1_reps44.cpp), [relative orbits](../sims/flag_rank1_rorbits44.cpp), and the unchanged [packing code](../sims/flag_singular_pack44.cpp) with a C++20 compiler and optimization (do not define NDEBUG). Run [replay_rank1_flag44.py](../sims/replay_rank1_flag44.py) with their paths and a scratch directory. The exact executed source Git blobs are a521d4d68eedb4712307a7f2226bd46a225f5221, 3f14cea8a23331388838a9f4891b4af3878b4780, and 4654cba99e2ca2f6533d0d4095f846e46ee7d477. Local run used four worker processes and 250-case ranges, with an explicit row-index and orbit-count aggregate. The C++ finite checks are not Lean-formalized. The proof and both previous packing exclusions are author-level pending nonauthor and novelty review.

Combined with the [k=3,4,5 exclusion](near-invariant-singular-packing-agent44.md), an a=3,b=4 near-invariant flag must have no rank-one words, at most two rank-two words, and no field multiplication subpencil. The k=3 exact [GitHub Actions](https://github.com/FlareZ123/sniper/actions/runs/48721770943) aggregate completed with 1,573,914 relative cases and zero disjoint seven-space packings. This result is not a proof that a near-invariant flag must exist.
