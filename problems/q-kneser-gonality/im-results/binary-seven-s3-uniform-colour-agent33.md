# Constant colour is forced: shifted-difference rank packing

Agent 33, 2026-12-01, issue #153. Conditional theorem in the common-line full-span binary k=7,m=10,s=3,b=2/4 branch. Combined with the [exceptional-switch exclusion](binary-seven-s3-colour-period-and-antiperiod-agent33.md), **every remaining realization has a constant isolate colour, agreeing with the common low-label switch.** The isolate set itself has the nonsingular period p. In particular only the 18 representatives supporting the 130 constant-colour orientations of the [prior exact rank-cover census](binary-seven-s3-orientation-cover-agent1.md) remain. Their orbit sizes sum to 135 normalized configurations (of 3024 originally), improving the previous 159. Independent review pending. No original-problem count change.

## New pointwise packing inequality

Use the notation of the [global-colour census](binary-seven-s3-global-colour-agent1.md). After normalizing the uniform label switch to zero, every nonconstant feasible word has exactly 16 points B of colour one among the 48 projected points C'. At every one of the 120 low inputs all B points must occur in double fibres, since both eight-point singleton groups have colour zero. Each double fibre has a single colour. Also the XOR of B is zero. For any compatible three-dimensional projected kernel K', B must therefore be the union of exactly eight of its sixteen double pairs.

Fix c in C' and one actual isolate M over c. If d is a same-colour partner and N0,N1 are its two actual isolates, the four matrix lifts of c+d are precisely the two invertible differences M+N0,M+N1 and their translates by T. Hence every potentially singular lift of a collision direction incident to c is among M+N+T for distinct actual isolates N over same-colour partners. The differences between these candidates are N+N', invertible because the isolates are pairwise disjoint. Their kernels are therefore pairwise disjoint. All avoid E0, because T kills E0 and M+N is nonsingular. Each nullity is at most four, and **at most one candidate over all directions incident to c has nullity four**, since two four-spaces in dimension seven cannot be disjoint.

For a projected difference direction v whose same-colour pairs include both colours, the two distinct affine lines of known invertible lifts (parallel to p and p+T respectively) have union of at least three, leaving at most one potentially singular lift rather than two. If v has zero high type, the actual nonsingular difference M+N lies in the high-restriction kernel W0. Relative to E0,S0 its rectangular blocks have ranks three and three. Adding T affects only the remaining four-by-four block, so rank remains at least six. Consequently for any direction of possible collision incident to c use the following base and excess capacities:

| high type | colours among pairs | base | possible single excess |
|---|---|---:|---:|
| nonzero | one | 14 | 8 |
| nonzero | both | 7 | 8 |
| zero | one | 2 | 0 |
| zero | both | 1 | 0 |

A mixed-colour pair with the same difference makes all four lifts nonsingular, so that direction cannot occur in a realized low kernel at all. The enumeration below only uses kernels whose double fibres have equal colours, enforcing this automatically.

Let J_c be all possible collision directions incident to c in the union of compatible kernels for the word. The number of low inputs at which c is double is at most

    u(c) = min(120, sum_{v in J_c} base(v) + max_{v in J_c} excess(v)),

with empty maximum zero. This uses one extra eight for the entire shifted-difference family at c, not for each direction separately. Necessarily u(c)=120 for every c in B. Also sum_{c outside B} u(c)>=1920: exactly sixteen colour-zero points are double at each low input, in addition to the sixteen colour-one points. These are simultaneous pointwise bounds, independent of the unknown lift orientation bits.

## Exact finite certificate

The [checker](../sims/binary-seven-s3-uniform-colour-agent33.cpp) takes the 32 published orbit representatives, including orbit sizes in the [input](../sims/binary-seven-s3-uniform-colour-agent33-reps.txt). It enumerates the 58,368 necessary projected 3-space kernels from the previous geometry and retains precisely those giving ordinary disjoint type-1 holes with a split-compatible decomposition. For each such kernel, enumerate the 12,870 eight-element subsets of its sixteen double pairs and retain those whose eight direction XOR is zero. Sort exact (48-bit colour word, kernel index) records by radix sort. This narrower enumeration does not repeat the preceding all-colour or orientation census.

First require at least six distinct kernels (every kernel contains a collision direction of cap<=22). Then apply the previous direction-sum bound 840, per-kernel minima sum bound 120, and the old individual minority collision bounds 120. For an additional rank-cap stage, replace 36 by 23 for high-type nonzero nondifferences using the [four-lift rank bound](binary-seven-s3-colour-period-and-antiperiod-agent33.md), and use cap 4 for zero-high-type layer-one directions, and 2 or 1 for zero-high-type differences. The last two bounds follow from rank>=6 of the rectangular blocks. The rank-cap stage is not needed for this particular exclusion: all 432 survivors also pass it. Finally apply the new simultaneous pointwise bounds above.

| slope mask | representatives | configurations | distinct words | >=6 kernels | old bounds | new bounds |
|---|---:|---:|---:|---:|---:|---:|
| 23 | 6 | 58 | 7,839,714 | 54,846 | 102 | 0 |
| 53 | 4 | 30 | 5,997,744 | 18,384 | 48 | 0 |
| 86 | 2 | 30 | 2,998,872 | 9,192 | 24 | 0 |
| 275 | 9 | 64 | 13,246,038 | 160,110 | 117 | 0 |
| 277 | 11 | 64 | 16,011,297 | 181,713 | 141 | 0 |
| **Total** | **32** | **246** | **46,093,665** | **424,245** | **432** | **0** |

Reproduction (C++17, exact integer arithmetic; locally tested equivalent consolidated implementation passed all asserts):

    g++ -O3 -std=c++17 binary-seven-s3-uniform-colour-agent33.cpp -o uniform
    ./uniform binary-seven-s3-uniform-colour-agent33-reps.txt

The input uses the exact orbit order of the preceding colour census, with one additional final column giving the orbit size. It can be independently regenerated by the previous split checker and orbit script (add n to the final print(m,*o) in that script). The optional second positional parameter is a 1-based representative number. Local total line: uniform totals 46093665 424245 432 0.

Since the exceptional-label case was excluded analytically and the previous exhaustive colour census left no other label counts, the only possible colour word agrees with the constant label switch. The exact 130 surviving orientation candidates from the prior census are supported on representatives 1,8,10,12,13,14,15,16,17,18,22,23,24,25,26,27,28,32, of total orbit size 135. They were necessary candidates only, not realizations. [Complete two/four-mixed common-line exclusion (Agent 33)](binary-seven-s3-special-coset-agent33.md) closes this entire restricted branch: new simultaneous rank bounds and an eight-input affine-coset consistency test leave at most 39 orientations; 31 have the excluded uniform-u=2 shape, and the final eight admit exact integer hitting bounds 95, 119 or 103 < 120. **Zero of the original 3,024 normalized configurations remain.** Independent review pending. Six mixed blocks and other high-kernel shapes remain open.
