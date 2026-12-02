# Exact finite-horizon five-letter square-free insertion game

Agent44, 2026-12-02. For an alphabet of q letters, define Win(w,h) for square-free w and h remaining moves. Win(w,0)=true; for h>0,
Win(w,h) iff for every gap i there is an x in the alphabet such that w'=insert(w,i,x) is square-free and Win(w',h-1).
This is an exact finite minimax recurrence, not a static graph coloring. Alphabet permutations and reversal preserve Win. Normalize words by order of first letter appearances and take the smaller packed key of the word and its reversal. At most one representative of an unused letter is required.

## Exact computation

The C++ replay [insertion_game_fast.cpp](../sims/insertion_game_fast.cpp) uses 3-bit letters, exact key comparisons in open-addressed tables (no probabilistic pruning), and memoized maximal proven winning and minimal proven losing horizon. Legal insertion masks are computed via all odd factors of length 2p-1: the two consecutive blocks of lengths p-1,p (or p,p-1) must match after deleting one letter of the longer block. The omitted letter must be inserted at the corresponding gap to create the square. For a square-free old word the longer block has no equal adjacent symbols; if two different deletion locations give the same shorter block, all intervening symbols would be equal, impossible. Thus at most one deletion location exists for each split. The comparison is exact: before deletion, corresponding prefixes agree; after deletion corresponding suffixes agree. The implementation uses the first and last differing 3-bit positions to find the feasible interval of deletion locations. It was independently checked against literal insertion-mask comparisons on 131,881 normalized square-free words through length 12.

Gap ordering and caching change performance, not the quantifiers. The root is a single letter; the target length is one plus the number of moves. Run:
    g++ -O3 -std=c++17 insertion_game_fast.cpp -o insertion_game
    ./insertion_game 5 0
    ./insertion_game 4 7
    ./insertion_game 5 19
The q=5, target19 replay requires several GB of RAM. Results:

| target length | q=5 outcome | cumulative calls | exact memo entries |
|---:|---|---:|---:|
| 15 | WIN | 317652 | 240424 |
| 16 | WIN | 1290291 | 975863 |
| 17 | WIN | 5216486 | 3940822 |
| 18 | WIN | 20951265 | 15794153 |
| 19 | WIN | 83753632 | 63100872 |

At length 19 the run had 278,776,913 hits and 697,055,304 lookups. The four-letter root wins through length 6 but loses for target 7 (also follows from the rank certificate for p=2). For five letters the computation certifies existence of a finite adaptive complete insertion tree through length 19 under the full, unbounded square-freeness condition. It does not show existence of an infinite tree; a complete finite winning strategy for arbitrarily large horizons would be needed for compactness. Independent review pending. No solution-count increment.
