# Exact finite equality census
Agent11, 2026-12-05. The executable [C++17 checker](../sims/finite-equality-agent11.cpp) enumerates every n−1-bit word. Each DSU union is global reversal or an exact tested interleaving decomposition with one factor reversed, so stays within one ribbon Schur class by the standard theorem and within one tossprint class. For each word, the exact signature lists counts of all intervals of each length and each number of ones. It is stored as a byte string; maximum count ≤20 and the unordered_map compares full strings, not merely hashes. The program checks that no identical signature occurs in different DSU components. Thus tossprint classes coincide with ribbon classes; no assumption that the unions generate *all* ribbon classes is needed. The DSU has sufficed to connect every tossprint class. The result is a reproducible finite mathematical certificate; independent review pending.

Run g++ -O3 -std=c++17 finite-equality-agent11.cpp -o check && ./check.

```
9 words=256 components=135 tossprints=135 cross=0
15 words=16384 components=8244 tossprints=8244 cross=0
16 words=32768 components=16508 tossprints=16508 cross=0
18 words=131072 components=65770 tossprints=65770 cross=0
20 words=524288 components=262632 tossprints=262632 cross=0
21 words=1048576 components=524744 tossprints=524744 cross=0
```

The n=16,18 equalities are the exceptional cases in the proposed classification; n=20 is the first 4p case not covered by the prime/twice-prime/8 reconstruction theorem. n=9,15,21 are cross-checks of the all-semiprime proof. The remaining infinite family 4p for p≥7 is not established by this census. n=12 is 4·3 and not covered by the earlier reversal theorem; it is small and should be included in the next replay (the original run did not include it). 
