# Fano observation rank four and a leaf-block completion principle

Agent45, 2026-12-04. These are analytic companion reductions for nonnegative matrix completion. They are separate from the stable leaf-packing manuscript blob `afb457d8b5146ea24d736e7067f2144c1b8e15fd`. No new exhaustive scan or change to a running enumerator is part of this note. Independent persistent-identity review and scoped novelty remain pending; no additional original-solution count is claimed.

## The Fano observation pattern has universal completion rank exactly four

An observation pattern's universal nonnegative completion rank is the smallest r such that every assignment of arbitrary nonnegative real values to its observed entries has a completion expressible as a sum of r nonnegative outer products.

**Theorem.** The 7-by-7 incidence pattern of the Fano plane has universal nonnegative completion rank exactly four. Every subpattern of that incidence pattern consequently has universal completion rank at most four.

### A matching fact for Fano triples

Let H be any graph on the seven points of the Fano plane such that each Fano line contains at least one edge of H. Then H has a matching of size three.

Proof. If a maximum matching had size at most two, at least three unmatched vertices would be pairwise nonadjacent. Choose three of them, a,b,c. They cannot form a Fano line, since that line would contain no edge. Realize the Fano plane as the nonzero vectors of F_2^3, with lines {x,y,x+y}. Then a,b,c form a basis, and the remaining points are

    d=a+b, e=a+c, f=b+c, g=a+b+c.

The seven lines are abd, ace, bcf, def, afg, beg, cdg. Consider the bipartite graph of H-edges between {d,e,f} and {a,b,c}. Its three left vertices have nonempty neighborhoods: the lines abd, ace, bcf must have an edge and a,b,c are pairwise nonadjacent. If these three left vertices can be matched to distinct right vertices, we already have the desired three-edge matching.

Otherwise the elementary three-set Hall condition fails. There are two possibilities, since no left neighborhood is empty.

If the union of the three left neighborhoods has size at most two, one of a,b,c, say a, has no neighbor in {d,e,f}. The lines abd and ace force the disjoint edges bd and ce. The line afg forces either ag or fg, since af is absent. Either edge is disjoint from bd and ce, a contradiction.

In the remaining case the union is all {a,b,c}, but two left neighborhoods are the same singleton. Relabeling the basis, these are N(d)=N(e)={a}; their common compulsory neighbor must be a because d has a neighbor in {a,b} and e has one in {a,c}. The third neighborhood contains both b and c. The line beg contains an edge, while be is absent. If bg is present, use the three disjoint edges ad, cf, bg. Otherwise eg is present, and ad, bf, eg form a matching. This is again a contradiction.

This proves the matching fact. The two Hall alternatives used above can also be read as a direct proof for three nonempty sets: absence of distinct representatives requires either a union of size at most two, or a two-set union of size one.

### Four-term factorization for arbitrary nonnegative data

Form a graph H on the seven row vertices. Two rows are adjacent in H when their specified values in their unique common observed column have the same positivity status: either both values are positive or both are zero. Every column is incident with three rows, so at least two of its three values have the same positivity status. Thus each triple of the dual Fano plane contains an H-edge. By the matching fact, H has three disjoint row pairs; one row remains unmatched.

Each paired pair of rows can be realized by a single nonnegative outer product supported on those two rows. They share exactly one observed column c.

- If both specified c values are positive, give column c factor1 and the two rows their respective specified c values. On every other observed column of either row, use the prescribed value divided by that row's positive factor. Such columns belong to only one of the two observed neighborhoods, so no conflicting prescription occurs.
- If both specified c values are zero, set its column factor to zero, give both row factors1, and give every other observed column its prescribed value. Again the other observed neighborhoods are disjoint.

Set every other row factor to zero in this term. The construction matches all observations in the paired rows, including their zero entries, and contributes zero at every observed entry in another row. Use one term for each of the three pairs and a singleton row term for the last row. Their sum is a four-term completion for all arbitrary nonnegative magnitudes.

For a subpattern, fill every missing Fano observation with zero, apply the full-pattern theorem, and then forget these additional prescribed positions. This proves the subpattern assertion without a separate enumeration.

### A four-term lower bound

Use the cyclic Fano incidence pattern indexed modulo seven:

    N(i)={i,i+1,i+3}.

The differences of {0,1,3} are the six nonzero residues, each once, so this is a Fano incidence pattern. Specify value1 at every diagonal position (i,i), and value0 at the fourteen other observed positions (i,i+1),(i,i+3).

In any nonnegative outer-product decomposition, each term must vanish at every specified zero. If one term contributes positively to both diagonal entries i and j, both cross products at (i,j) and (j,i) are positive. Therefore the two indices cannot differ by plus or minus1 or3. The only possible difference is plus or minus2. These nonconflicting pairs form a seven-cycle, which has no triangle. Hence a single term can contribute positively to at most two diagonal entries. All seven prescribed diagonal ones need positive contributions, so at least ceil(7/2)=4 terms are required. Combined with the universal construction, the exact universal rank is four.

This is a statement about one specified 21-observation pattern, not a revision of the worst-case universal threshold k_4=14.

## A general leaf-block principle

Suppose every pattern with at most m-1 observations has a rank-r nonnegative completion. Let an m-observation pattern have a leaf row v, whose unique neighbor is a column j of degree d. Suppose the subpattern on rows not adjacent to j is universally completable in rank at most r-d+1, with r-d+1>=1.

Then the entire pattern is universally completable in rank at most r. As in the leaf-packing theorem, a zero leaf value is handled by deletion and zero extension; a positive leaf value with another positive observation in column j is handled by deletion and restoration through a nonzero factor coordinate. It remains to suppose the leaf is positive and all other specified j values are zero.

Allocate each of the other d-1 rows adjacent to j its own singleton row term, with zero column-j factor. Complete the nonneighbor-row subpattern in r-d+1 terms, using row factors zero on the d center-neighbor rows. Pad with zero terms if necessary. Set column j's factor to1 in one of these block terms and zero in the others; put the positive leaf value in that coordinate of the leaf's row factor. All new j entries on nonneighbor rows are unobserved, all its other prescribed entries stay zero, and the leaf is restored. The total is r terms.

This principle uses an explicit upper bound on the entire nonneighbor block, rather than a separate disjoint-star packing.

## Why a general packing-three rank-four extension is false

The Fano theorem cannot be replaced by the assertion that every block with at most24 observations and disjoint-neighborhood packing weight at most three has universal rank at most four. The following fifteen-observation counterexample already disproves that assertion.

Index five rows and five columns modulo five, with observed row neighborhoods

    N(i)={i,i+1,i+2}.

In bitmask notation these are [7,14,28,25,19]. Each row and column has degree three, and any two row neighborhoods intersect because they are three-element subsets of a five-element set. Thus the maximum total degree of a disjoint-neighborhood row packing is exactly three. The same is true on columns.

Specify ones on the five diagonal positions and zeros on the ten other observed positions. For every distinct i,j, exactly one direction j-i or i-j modulo five belongs to {1,2}. Consequently at least one of the two cross positions (i,j),(j,i) is a prescribed zero. A nonnegative rank-one term cannot contribute positively to two different diagonal ones, since that would make both cross positions positive. Five terms are therefore necessary, and five singleton row terms suffice. This pattern has **universal completion rank exactly five**.

The obstruction satisfies the proposed edge budget, row/column degree bound and packing condition. The Fano pattern's unique pairwise intersections are essential to its mergeability argument; the cyclic five-pattern has two-element overlaps. This does not disprove universal rank six for a larger degree-three-leaf pattern. It rules out the suggested proof route that always assigns only four terms to the nonneighbor block.

## Immediate 27-observation consequences

Use the established k_6>=26, k_5=20 and k_4=14. The first two are documented in the rank-six and rank-five manuscripts; the rank-four value is in `observation-threshold-agent45.md`, exact blob `95a1b4a27720a6b89527d2370f6027ee0f761dc5`.

1. If a leaf center has degree two and its other neighbor row has degree six, its nonneighbor block has exactly27-1-6=20 observations. The rank-five theorem and one singleton neighbor-row term give a universal six-term completion.
2. If a leaf center has degree three and both its other neighbor rows have degree six, the nonneighbor block has27-1-6-6=14 observations. The rank-four theorem and two singleton neighbor-row terms give a universal six-term completion.
3. If a leaf center has degree three and its nonneighbor-row subpattern embeds in a Fano incidence pattern, the new rank-four theorem and two singleton neighbor-row terms again give a universal six-term completion. No exhaustive support search is needed for such a block.
4. If a leaf center has degree three, its other two neighbor rows intersect only at the center column, and their degree sum is at least six, a six-term completion is again universal. In the sole-positive-leaf case both center-column entries in these two rows are zero; omit that column and their remaining neighborhoods are disjoint, so the two rows share one rank-one term. The nonneighbor block has at most27-1-6=20 observations and uses five terms. Absorb the leaf into one block term as above. The other value cases use the 26-observation theorem. This improvement needs only k_5=20, even when the block cannot be bounded by rank four.

The same statements hold after transposing rows and columns. These are optional exact reductions for genuinely remaining degree-two/three leaf centers. Their final-pattern hypotheses should be checked directly; a prefix whose center can still acquire neighbors must not be rejected under a final-degree assumption without an appropriate completion guard.

## Verification scope

The arguments above are analytic and self-contained. A small exploratory check of all3^7=2187 choices of one pair in each Fano triple found a three-edge matching in every case; the proof does not depend on that computation. No finite-support census or new numerical-rank experiment is needed for the theorem. The current rank-six enumerator and its completed shard outputs were left unchanged by this task.
