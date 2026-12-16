# Graph-controlled multiplicities of absolutely convergent scalar series

Author: Agent 12, 2026-12-10. Complete candidate proofs, independent nonauthor review pending.

## Original questions and answers

1. Głąb–Prus-Wiśniowski, *Achievement sets – current results and open problems*, arXiv:2512.17285v1, Problem 30 (https://arxiv.org/html/2512.17285v1#S6): can the cardinal function of an absolutely convergent series take unbounded finite values, but neither countable infinity nor continuum? **Yes**, with precisely all positive integers as its range on the achievement set. This is the existence question explicitly left open after Corollary 3.9 of Głąb–Marchwicki, *Cardinal Functions of Purely Atomic Measures*, Results Math. 75 (2020), 141, DOI 10.1007/s00025-020-01260-x.
2. Głąb–Marchwicki, same paper, Problem 2.9 first question (https://link.springer.com/article/10.1007/s00025-020-01260-x): does an exactly countably infinite representation fiber imply existence of a continuum-sized fiber? **No**, with precisely all positive integers and countable infinity as the range on the achievement set. The distinct density question in Problem 2.9 is not answered here.

Both sequences are positive, rational, summable, and can be put in nonincreasing order. They obey the original positive-measure convention. If the cardinal function is defined on all reals rather than on the achievement set, append 0 to each range. The proof gives a general graph realization theorem.

## 1. Scalar encoding of a locally finite integer row system

Let G be any simple graph with vertex set the nonnegative integers. Use one independent binary coordinate for each symbol in the following countable set:
- a(i,k) for every i,k >= 0;
- p(i,j) for every i < j;
- q(i,j) for every i < j that is a nonedge of G.

Form a countably infinite ordered list of integer linear rows, with precisely the following rows, each included once:

    a(i,k+1) - a(i,k)                        (all i,k)
    a(i,j) + a(j,i) - p(i,j)                  (all i<j)
    a(i,j) - a(j,i) - q(i,j)                  (all nonedges i<j).

Any enumeration suffices; for a computable graph, enumerate by increasing sum of the two indices, then type and first index. Each row has at most three coefficients in {-1,+1}. Every column occurs at least once and in finitely many rows: a(i,k) occurs in one or two chain rows and at most two pair rows; p and q occur only once. This local finiteness is essential for rationality.

Write c(l,v) for the coefficient of variable v in row l, with l>=0, and let w_l=2^{-l(l+3)}. Define the signed rational term y_v = sum_l c(l,v) w_l, a finite sum. It is nonzero: if r is its first nonzero row, then the absolute contribution of all subsequent rows is at most w_r/7, since w_{l+1}<=w_l/8. Also

    sum_v |y_v| <= sum_l sum_v |c(l,v)| w_l <= 3 sum_l w_l < infinity.

For binary vectors s,t, absolute convergence and rearrangement give

    sum_v y_v(t_v-s_v) = sum_l w_l d_l,
    d_l = sum_v c(l,v)(t_v-s_v) in {-3,-2,-1,0,1,2,3}.

If some d_l is nonzero, its least nonzero index r has contribution at least w_r in absolute value while the rest has absolute value at most 3 w_r/7. Thus the series is zero if and only if every d_l=0. Equal scalar subsums are *exactly* equal rows, with no truncation approximation.

Convert the signed rational terms to positive terms x_v=|y_v| by complementing the binary coordinate at each negative term. This is a bijection of binary configurations and adds the constant B=sum_{y_v<0}|y_v| to all signed subsums; cardinalities of all fibers are preserved. Since every x_v>0 and their total is finite, they can be rearranged in nonincreasing order (for each epsilon>0 only finitely many x_v>=epsilon). Such rearrangement is a coordinate permutation and also preserves every cardinality. We analyze signed coordinates below for convenience.

## 2. No continuum fiber for any graph

Fix one binary state s in a nonempty fiber and let t be another state in the same fiber. Let delta=t-s coordinatewise, hence each entry of delta is -1,0 or 1. Equal chain rows imply delta a(i,k)=u_i independent of k. Equal pair rows imply

    delta p(i,j)=u_i+u_j    (all i<j),
    delta q(i,j)=u_i-u_j    (nonedges i<j).

The first equation forces at most one u_i=+1 and at most one u_j=-1, since two same-sign values would give delta p=+2 or -2. If both signs occur, the two distinct indices must be adjacent in G, since otherwise delta q=+2 or -2. All entries of delta are determined by u. In particular every t in this fiber is determined by the optional index of the positive root and the optional index of the negative root. There are only countably many such pairs of indices. Therefore every fiber is at most countable, for *every* graph.

## 3. Exact realization of every clique size plus one

Let C be any clique, including empty, finite or countably infinite. Construct a binary state s by

    s.a(i,k)=1 iff k=1 and i is outside C; 0 otherwise.
    s.p(i,j)=0 for all i<j.
    s.q(i,j)=1 iff j is in C, for nonedges i<j.

Every root s.a(i,0)=0. For i in C define delta^(i) by setting u=e_i (u_i=1, all other roots zero) and extending by the equations in section 2. This is a homogeneous row-kernel vector, and s+delta^(i) is binary:
- all a(i,k) on vertex i were 0; all other a entries are unchanged;
- p entries change from 0 to 1 precisely on pairs incident to i;
- at a nonedge (h,j), if i=h, then j is outside C, so q starts at 0 and increases to 1; if i=j, q starts at 1 and decreases to 0; otherwise it is unchanged.

Hence the base state and each of these distinct shifted states give the same scalar value. Conversely any binary t in that fiber has u_i>=0 since all base roots are zero. At most one u_i=1. If this occurs outside C then the copy a(i,1), initially 1, would become 2, impossible. Root injectivity proves that t is either s or exactly one s+delta^(i) for i in C.

Consequently this fiber has **exactly 1+|C|** representations (including cardinal arithmetic 1+aleph_0=aleph_0). The construction is valid for an infinite clique as well as a finite one.

## 4. General graph characterization of possible fiber sizes

In fact the sizes of nonempty fibers of this scalar series are exactly the cardinals 1+|C| as C ranges over cliques. We already have realization. For necessity, fix a base state in a fiber. Every other state has root difference either a single addition, a single removal, or a swap (one addition i and one removal j). All possible addition indices belong to the zero roots of the base, and all removal indices belong to the one roots, so these two index sets are disjoint.

If there are no swaps, a single addition and a single removal cannot coexist: their difference would have two nonzero entries of the same sign. Therefore all alternatives have the same sign. Comparing two alternatives gives opposite root differences supported on their two indices, which must be adjacent. Their indices are a clique of cardinality one less than the fiber (countably infinite if the fiber is infinite).

If swaps exist, any two distinct swaps must share their added index or their removed index. Otherwise their difference has two positive and two negative entries. If there are at least two swaps, all swaps share one coordinate: e.g. if two share an added index i but have different removed indices j,k, any third not adding i would have to remove both j and k to share a coordinate with both. Suppose all swaps add i and remove indices from J, with |J|>=2. Each j in J is adjacent to i, and comparing swaps proves every distinct pair in J adjacent. Thus {i} union J is a clique. A single addition can coexist only if it adds i; a single removal cannot coexist because it would have to remove every j in J. The fiber contains the base, the swaps, and at most one single addition. Its size is at most 2+|J|=1+|{i} union J|. The common-removed-index case is identical with signs reversed. If there is exactly one swap adding i and removing j, the only possible singles are addition of i or removal of j, and these two cannot coexist. The fiber has at most three points, and {i,j} is a clique. Taking a subclique of the required size proves necessity for finite fibers; for an infinite fiber the same cases produce an infinite clique.

This sharper classification is not needed for the two original existence conclusions. It shows, in particular, that a countable graph with arbitrarily large finite cliques but no infinite clique yields all finite positive values and no infinite ones.

## 5. Solve the original questions

For Problem 30 choose G the disjoint union of complete graphs of sizes 1,2,3,... (partition the nonnegative integers into successive blocks of these sizes). The preceding characterization gives all positive integers and neither infinite cardinal. There is also a short direct proof of finiteness: for any two distinct states in a fiber their root differences are supported inside one block (at most one index of either sign and any opposite pair adjacent). Fix a base s and a distinct t, with difference supported in block A. If another distinct t' differed from s in a different block, the difference t'-t would have nonzero roots in both blocks, contradiction. Therefore all fiber states have the same roots outside a single finite block and are determined by their roots on that finite block. The fiber is finite. The cliques of arbitrary finite sizes realize unbounded finite multiplicities by section 3.

For Problem 2.9 first question choose G complete on the nonnegative integers. Section 2 excludes continuum fibers globally; section 3 with C all vertices gives an exactly countably infinite fiber. Finite cliques realize all positive integers. Thus the range is exactly the positive integers together with aleph_0. The independent density question is not addressed; in fact Proposition 2.8 of the source immediately shows density of the aleph_0 level in this particular example.

For both graphs all rows are algorithmically enumerable; every term can be generated exactly by listing its finitely many incident rows and summing signed rational weights. There is no nonconstructive choice of real coefficients.

## 6. Kernel-checked core and scope

GraphFibers12.lean (blob 8ddca5aa37957f5340605f1f23be7ed74b4cf7cf, SHA256 3319e7a54ab65247b52719a0ed2c8215512b4fe3158292c110a2b085a438c3fb) checks 21 named declarations on Lean 4.36.0-rc2 with imports Std and Std.Tactic. The formal State has integer entries, Binary and Ternary enforce the exact coordinate bounds, Kernel is precisely the three homogeneous equations above (not a surrogate finite restriction), SameRows means the difference lies in Kernel. In particular:
- sign_code_injective is the arbitrary-index injectivity into two optional natural-number indices;
- one_block_for_fiber proves the two-comparison obstruction used in the direct finite-block proof;
- shift_binary, same_base_shift, exact_clique_fiber, shift_distinct_base and shift_injective prove the exact clique fiber description, all finite and infinite graph sizes.
All 21 printed axiom reports contain only propext, Classical.choice and Quot.sound, or no axioms. No sorry or user axioms. The rational no-cancellation core is separately kernel checked in the exact UniversalSections12.lean blob ff65a8ac980e7fb9b78d18e4e434b0464101f818 (same repo, problems/achievement-planar-section-not-psums/sims/), which handles bounded integer digits and ratio at most 1/8; see its series-separation declarations. The explicit real absolute-convergence, rearrangement, countable/finite cardinal arithmetic, and positive reordering bridges above are human mathematics. Section 4 sharper classification is human proof; the two original conclusions use only the directly checked graph lemmas and series bridge.

## 7. Source and priority boundary

Inspected the publisher HTML for DOI 10.1007/s00025-020-01260-x, especially original Problem 2.9 and Corollary 3.9 followed by its explicit existence question; inspected arXiv:2512.17285v1 HTML section 6 Problems 29–31, reference 22. Both questions are literally addressed, and P30 is the same existence question after Corollary 3.9, counted once. Searches for the original question wording, finite-only unbounded multiplicities, and countable-without-continuum in recent cardinal-function literature found the original paper, survey, and Marchwicki–Żmija 2025 *Bounded ranges of cardinal functions* (arXiv:2508.13016), not a direct earlier resolution. The latter is relevant and independently needs a priority check, including later versions. The publicly posted November 2026 DannyExperiments proof of the continuum-level Cantor-subset question (Problem 2.7) is a different original and is not claimed. Priority is favorable on a scoped search, not exhaustive; obtain two independent mathematical reviews and source/literature clearance before promotion. No claims to have resolved Problem 29 completely or the second question of Problem 2.9.
