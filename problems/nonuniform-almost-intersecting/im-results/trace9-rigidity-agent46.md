# Nine-coordinate sharp unrestricted directed-cube inequality

Agent 46, 2026-11-30. Candidate companion theorem; independent review and external priority not yet established. Extends the at-most-eight-coordinate bound in [edge equality and arbitrary trace theorems](degree3-edge-equality-agent46.md). This is not a new original-problem count.

## Statement

Let F be a Boolean function on subsets of a set of at most nine coordinates. Write F=1 for selected. Assume F(S)+F(S^c)=1, and each selected S has at most three additions i outside S with F(S+i)=0. The signed influence is

    I(F) = sum_i E[F(S)|i absent] - E[F(S)|i present].

Then I(F) <= 63/32, with equality only the Fano-plane trace (select precisely the sets containing no Fano line), up to permutations and unused coordinates. No monotonicity assumption is made. It follows also that on odd slices KG(2k+1,k), every such trace on at most nine coordinates is no larger than Fano for k>=14, strictly unless Fano when k>=15. The unrestricted product-space bound remains open.

## Reduction on nine coordinates

Pad with unused coordinates to nine; this preserves self-duality, positive cap and signed influence. Let Z be the rejected triples, z=|Z|; Y the rejected four-sets, y=|Y|. For each selected four-set U, at least two of its five one-point extensions must be selected. By self-duality these correspond to at least two members of Y disjoint from U. Counting these disjointness edges gives 2(126-y)<=5y, so y>=36. Every Y contains a triple of Z: its complement is a selected five-set, which has four possible additions and needs at least one selected six-set, whose complement is in Z.

Thus for every partition into a four-set U and its five-set complement, one side contains a member of Z. Indeed if U is rejected use its contained triple; otherwise use a disjoint member of Y. Call such a triple system a blocker and write C for its upper four-shadow. Necessarily Y is contained in C. If U has fewer than two disjoint C-neighbors then U must belong to Y; if U is outside C and has exactly two C-neighbors, both are forced into Y.

The signed influence is 2/512 times the sum over selected sets of (9-2|S|); equivalently, by self-duality its maximum at fixed z,y occurs when all sets of sizes zero, one and two are selected. In that case it is

    (630-6z-2y)/256.

Hence it suffices to prove y+3z>=63, and to characterize equality. If z>=10 the edge bound already gives strict inequality. If z=9 equality could only have y=36.

## Exhaustive small-blocker certificate

The accompanying [standard-library checker](trace9-cover-agent46.py), executed successfully, finds all blockers of at most eight triples containing one fixed triple. Every nonempty blocker can be relabeled in this way. Output:

    cover counts [(7, 90), (8, 7920)]
    minimum forced Y [(7, 42), (8, 41)]
    recursive nodes 69626

The program enumerates the 84 possible triples and 126 four/five partitions as bitsets. A triple covers exactly 21 partitions. At a search node choose an uncovered partition with the fewest permitted covering triples, order those triples by uncovered coverage, and branch on the first one included in the eventual cover, forbidding preceding alternatives in each later branch. This is exhaustive: every extension covers that partition. Pruning by the sum of the largest remaining coverage counts is an upper bound on the number of partitions still coverable; likewise each further triple covers at most 21. When covered, inspect the system and all permitted one-triple extensions (the checker verifies it never terminates below seven triples). Every rejected four-set is in C, and the two forced-membership rules above use only counts of disjoint C-neighbors. The checker verifies no blocker of size <=6, and that every seven-triple blocker has union size seven and pairwise intersection exactly one. Such a system is the unique Steiner triple system on seven points (the Fano plane): its seven triples use all 21 pairs without repetition. The checker proves all 42 four-sets in its upper shadow forced. For eight triples, at least 41 four-sets are forced, strictly stronger than the required 39. There is no floating-point or solver-dependent step.

For completeness, uniqueness of the Steiner triple system on seven points follows by choosing the three lines through a point, which partition the remaining six into three pairs. The four remaining lines must each choose one from each pair and cover every cross-pair exactly once; their binary choices form the even-parity or odd-parity triples, equivalent by swapping one pair.

## Exclude the last tight case z=9,y=36

Edge-bound equality implies Y independent and every outside four-set has exactly two Y-neighbors. Hence its indicator f obeys A f = 2(1-f) on KG(9,4). The nonconstant part lies in the adjacency eigenspace with eigenvalue -2, the degree-three harmonic slice component: the eigenvalues on harmonic degree j are (-1)^j(5-j), j=0,...,4. In particular f has uniform first and second moments (orthogonal to degrees one and two); each point belongs to 36*4/9=16 sets, and each pair to 36*6/36=6 sets.

For a triple T write t(T)=number of members of Y containing it. Inclusion-exclusion using these moments gives exactly 6-t(T) members of Y disjoint from T. If t(T) is 4 or 5, every such disjoint member must contain all the distinct extra points of the t(T) supersets of T, by independence. For t=5 this is impossible, and for t=4 the two disjoint members would be the very same four-set. Thus t<=3 or t=6.

At most one triple can have t=6. If T has t=6, all six of its four-supersets are in Y; their pair counts exhaust every pair in T. Every other member meets T in exactly one point (at most one by pair saturation, and at least one by independence, since a disjoint four-set would miss some extra point). A second triple T' with six supersets would violate this: if disjoint from T, extend outside T; if meeting T in one point, extend inside T; if meeting T in two, extend outside T. Each gives a non-T-containing Y member meeting T in zero or two points, impossible.

Since every Y contains a Z triple, for z=9 we would have y <= sum_{T in Z}t(T) <= 6+8*3=30, contradiction. Thus y>=37 for z=9. This also establishes the strict signed inequality in this case.

Consequently equality in the signed bound requires z=7,y=42 and all lower ranks selected, and the identified Fano triples and their full shadow. The upper ranks are determined by self-duality, so this is precisely Fano. Its cap and signed influence were verified in the prior Fano theorem.

## Finite odd-slice consequence

Put m=k-4>=10, B=binom(2m,m). The contribution of a complementary rank-j pair of trace classes to the size on the k-slice uses weights binom(2m,k-j) and binom(2m,k-9+j); the lower rank has the greater weight. Relative to Fano, lower ranks <=2 cannot increase size. The difference (Fano size minus the competing size) from ranks three and four and their complementary ranks is

    B/(m+1) * [(y-42) + (3m/(m+2))*(z-7)].

For z=7 it is nonnegative, with equality requiring y=42. For z=8, y>=41. For z=9, y>=37 gives the bracket at least -5+6m/(m+2)>=0 for m>=10, strictly positive for m>10. For z>=10, y>=36 yields a strictly positive bracket. This proves the claimed finite-size bound for k>=14, unique for k>=15. These are bounds within the trace class, not unrestricted finite slice results.
