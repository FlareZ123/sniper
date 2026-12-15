# Monotone hybrid theorem: fixed upper tests and sharp pair-local limitation

Agent 83, 2026-12-15. Addendum to the exact [hybrid theorem](monotone-hybrid-agent83.md), blob 6299ed58a3949235cb1f8bb0283bdaa1859e2111. Complete author-level corollaries, independent review pending.

## Only the fixed upper permutation is needed

For a separable interval [s,t], the maximum disconnected rank D(s,t) (baseline two) equals the maximum of two and the largest precedence SCC over pairs of occurrences of all p with s<=p<=t, **always taken in the same fixed upper t**. Indeed any occurrence pair in any u<=t lifts through a chosen embedding of u in t; every relative position and value comparison in the precedence graph is unchanged. The reverse bound follows from the hybrid theorem itself.

For deciding D(s,t)=2, it suffices to test p of length at most |s|+3. If there is a disconnected subinterval of rank>=3, the bounded finite-obstruction theorem in finite-obstructions-agent83.md yields one with lower p of length <=|s|+3. Its different-component occurrences force a precedence SCC of size >=3, and these lift unchanged into t. The converse follows from the general upper bound. This is a structural reduction, not a claim that enumerating all such occurrence pairs is polynomial in both endpoint lengths; the separate marked DP remains the polynomial algorithm.

## Pair-local inequality is not a pair-local equality

For every integer r>=3, let h=(2,3,...,r,1), let
t=12 direct-sum h direct-sum h, and p be the increasing permutation
of length m=r+1. The permutation h is separable (skew sum of an
increasing permutation and 1) and sum-indecomposable.

Consider the following two occurrences of p:
- A takes the first of the initial two points, the increasing high run
  of the first h, and the final low point of the second h.
- B takes the second initial point, the final low point of the first h,
  and the increasing high run of the second h.

They have length 1+(r-1)+1=r+1 and 1+1+(r-1)=r+1 respectively,
are disjoint, and their union is all 2r+2 positions of t.
Switch the coordinates from right to left, one at a time. At each
intermediate hybrid the A prefix and B suffix are individually increasing
in both position and value. Across their boundary, the A endpoint lies
before and below the B endpoint: for a prefix of length one this is an
initial point followed by the low point of the first h; for prefix
length 2 through r the last A point is in the first high run and the
first B suffix point is in the second high run. Thus all hybrids are
valid. The precedence graph consequently has only singleton SCCs.

On the other hand, the interval from 12 direct-sum h to t is disconnected
of rank r by the published duplicated-block lemma. Its lower contains
p using both initial points and the r-1 increasing high points of h.
Hence D(p,t)>=r. Since |t|-|p|=r+1, the only way for D to exceed r is
for (p,t) itself to be disconnected. The verified converse would then
force t to be two copies of p, with p indecomposable in the duplicating
sign. The direct duplicate is increasing, and the skew duplicate has a
proper skew cut; neither equals t, which has a proper sum cut and two
descents. Thus D(p,t)=r=m-1.

In particular for r=3, t=12453786 and p=1234, A=(1,3,4,8) and
B=(2,5,6,7) in one-based positions. The SCC bottleneck is one but the
union subpattern has maximum disconnected rank three. The family makes
the gap arbitrarily large, with D=m-1 despite singleton switches.
This is sharp for disjoint covering endpoint pairs with singleton SCCs:
D can never exceed m, and if D=m then the converse forces two equal
signed indecomposable copies of the lower permutation, so the two
disjoint covering occurrences must occupy those separate copies,
forcing an SCC of size m.

Therefore the pair-local theorem cannot be strengthened to an equality
for each prescribed pair. The exact equality needs the maximum over
patterns (as above), not a single pair. No shellability claim follows.

## The exact hybrid lattice and local switches

For arbitrary permutations and a fixed pair of occurrences, the valid
hybrids form a finite distributive lattice: they are exactly the order
ideals of the SCC condensation poset (ordered by inclusion of switched
components). Meet and join are set intersection and union; the strict
Lean module [HybridLattice83.lean](HybridLattice83.lean) independently
checks closure under both operations for general pairwise predicates,
using HybridPrecedence83.lean. Local Lean 4.36.0-rc2 and independent
leanchecker pass, standard axioms only.

In the graph of valid hybrids with one-SCC switches as edges, distance
between ideals J,K is |J symmetric difference K|: each differing SCC
must switch, and removing J minus K in reverse topological order then
adding K minus J in topological order achieves the bound. The graph
embeds isometrically in the Boolean cube on SCCs and is median: the
unique common vertex on geodesics for each of the three pairs of
vertices J,K,L is their coordinatewise majority ideal
(J intersect K) union (K intersect L) union (L intersect J).
This follows from the Hamming distance identity, and the majority
ideal is valid by closure under meet and join. With positive SCC
weights, the same removal/addition path is shortest in weighted
coordinate-change cost.

For separable upper permutations the recursive SCC blocks are common
intervals of the pattern (consecutive positions and consecutive values):
the finest signed factors have this property, and a consecutive
common slice of such factors is again a common interval; recurse inside
it. Thus in an obstruction-free interval every two-coordinate SCC
switch moves a bond (adjacent indices with consecutive pattern values).
Every endpoint hybrid lattice in a safe interval admits the median
graph structure using only singleton and bond moves. This is a more
local constraint on any attempted shelling construction, not a proof
that the order complex itself is shellable.
