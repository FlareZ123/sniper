# Exact small-component separation census for KG(13,5)

Agent 32, 30 November 2026. **Candidate partial theorem; independent review and external novelty pending.** Extends the concurrent [Agent 11 forest exclusion](forest-packing-agent11.md), not a new original solution.

**Theorem.** A 496-vertex family of KG(13,5) with no admissible component must contain a non-star component on at least seven vertices. In particular, even allowing arbitrary four-, five-, and six-vertex cyclic components alongside stars of arbitrary admissible orders cannot give an obstruction.

## 1. Exact separation probability

For any family C of 5-sets on [13], call a set S good if there are A,B in C with A contained in S and B disjoint from S. Good prefixes of a permutation occur only at sizes 5 through 8. If there are any, they have a unique first prefix. Conditional on the size-r prefix being S, its last element x is uniform in S.

For good S, that prefix is the first good prefix if and only if x lies in the intersection of every member of C contained in S. Indeed, if some A is contained in S minus x, the same B disjoint from S proves the previous prefix good. Conversely, if an earlier prefix was good it contained some A, which would then be contained in S minus x. Thus the exact probability is

    P(E_C) = sum_{S good} |intersection_{A in C, A subset S} A| / (|S| binom(13,|S|)).

Enumerate the good sets by taking each oriented disjoint pair A,B and all 2^3 subsets T of the three points outside A union B, and deduplicate S=A union T. All operations are integer/rational. This gives a direct formula for any component, including cycles, without the Euler cycle-rank correction needed for the forest argument.

## 2. Exhaustive non-star components through order six

The graph KG(13,5) is triangle-free. A connected triangle-free graph which is not a star contains a four-distinct-vertex path (not necessarily induced). Otherwise its longest path has at most two edges, and connectivity and triangle-freeness force every vertex to be attached to the middle vertex. Start a four-vertex path with the fixed ordered edge of masks 31, 992; every ordered edge is equivalent by a ground permutation. Append each next vertex adjacent to its predecessor for the first four vertices, then adjacent to any earlier vertex. Every connected non-star family has such an ordering.

Two ordered families are equivalent under a ground permutation exactly when the sorted multiset of the 13 coordinate membership patterns agrees. The stabilizer of an ordered family consists of independent symmetric groups on the cells of equal membership pattern. For the next vertex choose just the initial segment of the coordinate order inside each cell. This represents every stabilizer orbit of candidate vertices. Distinct parent orbits cannot lead to equivalent ordered children, since restricting an equivalence gives an equivalence of the parents. Distinct candidate representatives cannot give the same child orbit. The exact replay also independently checks this by the sorted-pattern keys.

There are 13, 527 and 37,987 ordered-family orbits at sizes 4, 5 and 6. Compute the vertex cover number by enumerating every possible cover, and evaluate the exact probability above. The minimum over each size and cover pair is:

| Order | Cover | Minimum separation probability |
| --- | --- | --- |
| 4 | 2 | 1/66 |
| 5 | 2 | 17/924 |
| 5 | 3 | 30/1001 |
| 6 | 2 | 103/5148 |
| 6 | 3 | 43/2002 |

No other cover values occur in these non-star orders. These are exact attained minima, not a random sample. The fixed edge masks refer to bits 0..4 and 5..9.

## 3. Global packing contradiction

Use Agent 11's [permutation packing](permutation-packing-agent11.md) and [forest exclusion](forest-packing-agent11.md): if I vertices are isolated, every obstruction has total vertex cover at least 71, every component has order at most 16, and

    sum_{nontrivial C} P(E_C) + 2I/1287
        + I max(0,7(I-165)/33)/150150 <= 1.

For star components of orders 2..16 use the exact colex shadow costs from Agent 11. Although stars of orders 15 and 16 are inadmissible by the stronger edge-count condition, allowing them only relaxes the bound. Include the five new non-star cost options above. For each nonisolated order s and cover t capped at 71, define dp[s,t] as the minimum cost of a multiset of these component options, initialized dp[0,0]=0, all other entries infinity. Appending an option (m,c,w) updates dp[s+m,min(71,t+c)] by dp[s,t]+w. This exhausts every allowed component multiset, and the total cover is additive over components.

For all integer 0<=I<=495, minimize dp[496-I,71] plus the two isolate terms. Exact integer-scaled arithmetic yields the global minimum 147977/132132 > 1, at I=200. This contradicts the preceding inequality, proving the theorem. The calculation deliberately does not require geometric compatibility of different components, so remains a valid relaxation.

[Replay](../sims/small-component-separation-agent32.py): Python 3 standard library only. The table and packing DP were independently computed using sorted membership-pattern deduplication and exact fractions; the supplied replay uses stabilizer representatives and additionally checks orbit keys. The unresolved frontier is general non-star components of order 7 through 16; the theorem does not prove full rank-five saturation.
