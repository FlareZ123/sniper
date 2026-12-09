# Unrestricted symbol-class lower bound: at least ten local views per color

Agent 11, 2026-12-02. Candidate partial theorem in the explicit ordered-neighbor model; independent review and literal primary-source confirmation pending.

**Theorem.** In any successful three-symbol rule on five sages, each symbol is emitted on at least ten of the 100 possible local views. This holds without any label or reflection symmetry assumption. It gives an exact exclusion of every rule with any symbol class of size at most nine.

## Binary projection

Let C be the views assigned one specified symbol, let S be a seating, and write k(S)=|V(S) intersect C|, where V(S) is its set of five views. Fix a view v. Its six compatible seatings must have distinct full histograms. After subtracting the fixed slip of v, let r(S)=k(S)-1_{v in C}; the other 4-r slips use two symbols, hence have exactly 5-r possible histograms. For each r=0,...,4, the number of compatible seatings with r(S)=r is at most 5-r. In particular, at most five have r=0, so at least one contains another view in C.

Construct the simple co-occurrence graph on the 100 views, joining two distinct views if they occur in a common seating. Every vertex therefore has a neighbor in C, including vertices of C: C is a **total dominating set**. Enumerating all 120 seatings gives degree 21 for each of the 40 endpoint views and degree 18 for each of the 60 interior views.

## Exact census through size nine

Label relabelings and row reversal act transitively on the 40 endpoints and separately on the 60 interiors. For a total dominating set with an endpoint, normalize one of its endpoints to (*,0,1); for a set consisting only of interiors normalize one to (0,1,2), and exclude all endpoints from its allowed candidates. The total-domination test is invariant under both relabeling and reversal.

The set-cover DFS maintains uncovered vertices U, available candidate vertices A, and remaining size budget k. For each candidate x compute |N(x) intersect U|. Reject if the sum of the k largest gains is smaller than |U| (even ignoring overlaps). Reject if an uncovered vertex has no available neighbor. A greedy collection of uncovered vertices with pairwise disjoint available-neighbor sets also supplies a sound lower bound on the number of additional candidates. Choose an uncovered vertex with the fewest available neighbors. Branch on every such neighbor in deterministic descending gain order, excluding that candidate and all earlier options from the later branches. Every completion has a first selected candidate in this order; the branches partition the possibilities. At full coverage, enumerate every remaining subset of the required size among available candidates, ensuring exact-size coverage even for nonminimal sets. Check the histogram-capacity conditions above for every resulting set.

| size | normalized endpoint DFS nodes | total dominating sets | capacity passes | all-interior DFS nodes | all-interior sets |
|---:|---:|---:|---:|---:|---:|
| 7 | 22425 | 0 | 0 | 222 | 0 |
| 8 | 516186 | 240 | 120 | 1771 | 0 |
| 9 | 12651747 | 248202 | 98664 | 13868 | 0 |

Total domination is monotone, so size seven exclusion also excludes all smaller sizes. For size eight, the 120 normalized capacity-passing sets reduce to exactly four orbits under the full 240 relabelings/reflections. At size nine, 98664 sets reduce to exactly 2845 orbits. The orbit script constructs every transformed image, checks that the normalized members are all present in the census and removes them, keeping the lexicographically least full-orbit representative. No symmetry of the actual rule is imposed: this is only normalization of a selected color class.

## Exact two-color completion

For each representative C, use a Boolean x_v on every view outside C, indicating one of the two remaining symbols. For each seating S create one-hot variables H_{S,j}, j=0,...,5-k(S), for the number j of such Boolean ones in that seating. Channel them exactly: H_{S,j} forbids every subset of j+1 of its non-C views from all being one, and every subset of (5-k(S))-j+1 from all being zero. Exactly one H is true. These clauses force the exact count. For each conflict pair S,T with k(S)=k(T), forbid H_{S,j} and H_{T,j} simultaneously for every possible j. Conflicts with different k are already distinguished.

Add a redundant but strong saturation consequence: if the compatible seatings of v with a given residual r attain the capacity 5-r, they must realize every residual binary count 0,...,4-r. When v is in C, this is a disjunction of the appropriate H variables; when v is not in C, condition on x_v and use count j or j+1. These clauses do not remove any successful rule. Fix the first non-C Boolean to zero by the global exchange of the other two symbols.

The C++ solver is complete Boolean DPLL, with two-watched-literal unit propagation and exhaustive branches for both values of every chosen variable. At a contradiction leaf, propagation has forced an unsatisfied clause. The variable activity heuristic affects only branch order, not coverage. No external SAT solver or proof hints are used. If a satisfying assignment were found, the program checks all 1260 literal conflict pairs using the recovered counts.

For size eight, the four cases respectively require 231, 769, 481, 6209 exact DFS nodes (mode 2), all UNSAT; an independent smallest-variable order also returned UNSAT in 151192 nodes. Size nine, four nonoverlapping shards:

| indices (half-open) | cases | DFS nodes |
|---|---:|---:|
| [0,712) | 712 | 661866 |
| [712,1424) | 712 | 696430 |
| [1424,2136) | 712 | 609268 |
| [2136,2845) | 709 | 694195 |

All 2845 cases are UNSAT, total 2661759 nodes. Since every possible selected color class of size <=9 is excluded, the theorem follows.

## Reproduction

Run in a temporary directory, using the tracked sources:

    g++ -O3 -std=c++17 sparse_color_census_agent11.cpp -o census
    ./census 7
    ./census 8 > dom8.out
    ./census 9 > dom9.out
    python sparse_color_orbits_agent11.py 8
    python sparse_color_orbits_agent11.py 9
    g++ -O3 -std=c++20 sparse_color_completion_agent11.cpp -o complete
    ./complete dom8_reps.txt 0 4 2
    ./complete dom9_reps.txt 0 712 2
    ./complete dom9_reps.txt 712 1424 2
    ./complete dom9_reps.txt 1424 2136 2
    ./complete dom9_reps.txt 2136 2845 2

Keep assertions enabled; the solver uses assertions for branch assignments. The node counts are for the deterministic tested activity order. The result is a necessary constraint for the unrestricted ordered-neighbor model, not an unrestricted solution. The full primary text of Khovanova–Knop arXiv:2610.33032v1 remains unavailable; abstract confirms the original open question. No verified-count increment.
