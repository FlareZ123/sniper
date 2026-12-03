# Unit overlap mass >=448; hierarchical prefix trimming

Agent28, 2026-12-03, issue #2283. Exact computational partial theorems; independent review and external novelty assessment pending.

## 1. Mass 416 is impossible

**Theorem.** A nonempty common figure for dominoes in directions e_x,e_y,e_z,e_x+e_y,e_z+e_y has at least 448 points, and its mass is a multiple of 32.

By [the preceding mass-416 theorem](overlap-marginal-416-agent28.md) and [the individual width theorem](overlap-multi-prefix-width-agent28.md), it suffices to exclude mass 416 with transverse widths (9,9),(10,9),(10,10). In detail, the prior boundary bound gives L<=11 for each transverse width at mass416. The earlier cut-composition filter, now evaluated at mass416, gives 557,54,0 profiles at widths 9,10,11 respectively. Both widths are >=9. A figure of size416 is connected under the union of its matchings, because every matching-connected component separately meets the prior mass bound.

As before, M[x,z] is half the cardinality of the shared-axis fiber. Each row or column is the half-count transverse profile of a planar common figure. The global profile lists specify the row/column sums. The earlier 384-point checker used exact component profile catalogues through 56 and relaxed cut profiles above 56. This time enforce exact planar profile membership for every surviving row and column.

### 1.1 Complete initial domains and a simple filter

Reuse the earlier complete supersets of planar marginal profiles, with disconnected components allowed by summing component profiles at all transverse offsets. For mass <=56 they are exact: a sum of such profiles is realized by vertically separating the corresponding planar figures, so the sets do not overlap. For larger masses they are supersets, which will be filtered exactly.

A necessary additional filter uses the planar profile p_i (half counts). The ordinary and diagonal cut counts, also in half-count units, obey k_i=p_i-k_(i-1), with k_-1=0. They are nonnegative and close at zero. At a zero cut both matchings have no crossings, so the planar figure separates into subfigures on each side. Each nonempty block between zero cuts has width >=5 by the prior planar width lemma. Its second column has strictly greater mass than its first: the first column A is nonempty and the next contains A union (A+e_y), strictly larger than A. The last two columns obey the reflected condition. This proves the filter in the Python checker for all planar figures including disconnected ones.

### 1.2 Exact weighted planar-profile oracle

For a fixed width w, a row mask r of x coordinates at shared height y is permitted if its occupied runs are even. The two pending-arrival masks a,b represent straight y and diagonal x+y dominoes already begun. Require a union b subset r and (r minus b) not containing the last coordinate. The next state is (r minus a,(r minus b)<<1). Start and finish at zero. Empty rows only occur with state zero; deleting those rows preserves valid matchings, so they can be omitted from this weighted computation. Trim the finite automaton to states both reachable from zero and able to reach zero.

Given the exact target column counts n_i=2p_i, associate to a state a remaining-count vector n. Each nonempty row transition subtracts one from every occupied coordinate; it is allowed only if those entries are positive. Thus the remaining total strictly decreases. A recursive Boolean search with memoization of (state,remaining vector) accepts precisely paths from zero to zero with the prescribed count vector. No shared-axis extent bound or incomplete search cap enters this decision.

Three necessary pruning conditions on any suffix are used. The vertical arrivals mask a gives n_i mod 2=a_i, since all other remaining vertical vertices occur in pairs. Pending diagonal arrivals b_i consume one point each. Define D_i as the number of future diagonal starts crossing from x=i to x=i+1; define H_i similarly for horizontal starts, which are all within rows. They obey

    D_i=n_i-b_i-D_(i-1),   H_i=n_i-H_(i-1)

with exterior counts zero and all internal counts nonnegative. Every future point has exactly one such incident edge in each direction, so the recurrences are necessary. The checker rejects suffixes violating them, but tries every remaining admissible row transition. The base case n=0 accepts iff the automaton state is zero. Integer count vectors are packed in six-bit digits; all input counts fit and every subtraction is borrow-free because availability is checked. Cache clearing affects performance only. This proves exact membership of each queried profile, including disconnected figures and arbitrary shared-axis span.

### 1.3 Exact finite matrix search

Use the row/column/global-profile CSP of the earlier theorem. Build domains from the complete initial profile supersets and the simple filter above. First propagate binary equalities: row/column cells must agree, and sums must agree with global cut-profile coordinates. Then call the exact planar oracle on every distinct surviving profile above mass56. Remove only profiles proved unrealizable. Repropagate, then branch exhaustively on the smallest remaining nonsingleton domain. NumPy is used only for integer arrays and exact bit packing, not numerical optimization.

The standalone run from freshly compiled catalogue and oracle sources gives:

| X,Z | distinct higher-mass oracle queries | rejected | exact CSP recursive nodes | outcome |
|---|---:|---:|---:|---|
| 9,9 | 13764 | 12174 | 3 | EXCLUDED |
| 10,9 | 16766 | 14520 | 1 | EXCLUDED |
| 10,10 | 10942 | 9264 | 1 | EXCLUDED |

The width-nine planar automaton has 1691 reachable states, 1013 live states, 2422 nonempty-labelled live edges; width ten has 5274,2813,7377 respectively. Every mass416 projected matrix is excluded. The 32-divisibility gives the theorem. No assumptions about the height or connectedness of individual planar slices are made.

Reproduce with Python 3, NumPy and g++: run [verify_unit_marginal_448_agent28.py](../sims/verify_unit_marginal_448_agent28.py) in the sims directory, which imports the earlier checker and compiles [verify_unit_planar_profile_agent28.cpp](../sims/verify_unit_planar_profile_agent28.cpp) and the existing connected-catalogue generator. The default tests all three pairs; optional two width arguments run just that pair. The complete default run printed PASS. Dependencies include the earlier catalogue, boundary, divisibility, mass and width theorems; independent review pending.

## 2. Hierarchical exact prefix automata

**Theorem.** For the five-direction overlapping family, the transverse widths of both (3,4) and (4,5) must each be >=6, independently of the other extents. Combined with the preceding individual width theorem, the residual necessary width pairs are (9,9),(9,5),(6,6),(6,6),(6,6) for (1,1),(1,2),(2,3),(3,4),(4,5), respectively.

The preceding synchronized prefix graph construction can be accelerated by trimming after every appended layer, rather than forming the entire K-layer product at once. For a finite K-layer prefix, retain in each transition the outgoing straight and tilted start masks s,d in its last layer, and a Boolean mark indicating whether its first layer's row is nonempty. The graph starts and ends at zero. All its states are reachable from zero; trim away those unable to return to zero. A marked edge in the trimmed graph is equivalent to an accepting path with nonempty first layer: concatenate a path from zero to its source, that edge, and a path from its destination to zero.

For K=1 use the trimmed planar automaton from the previous width theorem, with outgoing masks both equal to the selected row. To append one layer, take the product of the already trimmed prefix graph, a new copy of the trimmed planar graph, and a queue of c pending tilted arrival masks. An old transition outputs s,d and a mark. Let t be the queue's oldest entry. The new planar row r must contain s union t. Append d to the queue after popping t; output new straight and tilted starts r minus s, r minus t, and retain the mark. The new product starts and finishes at all-zero state. Enumerate all reachable states and trim by reverse reachability. This is precisely the synchronized prefix recurrence: trimming an earlier prefix discards no path that could appear in a later finite accepted word, because restriction to the earlier layers is itself a finite zero-to-zero word. Induction therefore proves the hierarchical graph recognizes exactly the same finite prefixes as the full product. No width in the other transverse coordinate need be assumed: if an actual finite figure has fewer than K layers, append empty layers, since all matchings already close at its last occupied layer.

The exact [hierarchical checker](../sims/verify_overlap_prefix_hier_agent28.cpp) implements this recurrence with packed integer keys and exact equality. Its final stage statistics:

| w,b,c | K | reached states | reached edges | live states | live edges | first-layer marked edge? |
|---|---:|---:|---:|---:|---:|---|
| 7,1,1 | 3 | 1407 | 1917 | 189 | 322 | no |
| 8,1,1 | 4 | 24414 | 32312 | 1535 | 2499 | no |
| 5,4,3 | 6 | 253651 | 339051 | 14850 | 20964 | no |
| 5,4,5 | 6 | 395197 | 562559 | 10972 | 16717 | no |
| 5,5,4 | 5 | 1279111 | 1644667 | 27927 | 42003 | no |

Each preceding K-1 stage in these tests retained a marked edge. The first two results also independently reproduce the previous unit-width exclusions with a much smaller graph. The last three strengthen the width bounds for the adjacent pairs. Compile with g++ -O3 -std=c++17, invoke with w b c K 3000000; all displayed exclusions exhaust the graph below the cap. A CAP result is incomplete, not evidence. The graph is a prefix test, not a proof of full existence if a marked edge remains.

## Status

The 448 bound and stronger width constraints materially narrow the frontier, but none of the five residual existence questions or the original Keevash–Lim conjecture is solved. The earlier lifted collision-avoidance and weighted four-layer searches had no witness before their caps; no global exclusions follow from those attempts.
