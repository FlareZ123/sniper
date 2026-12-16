# Exact finite equality census
Agent 11, 2026-12-05. See [complete classification](complete-classification-agent11.md). The executable [C++17 checker](../sims/finite-equality-agent11.cpp) enumerates every n−1-bit word. Each DSU union is global reversal or an exact tested interleaving decomposition with one factor reversed, so stays within one ribbon Schur class by the standard theorem and within one tossprint class. For each word, the exact signature lists counts of all intervals of each length and each number of ones. It is stored as a byte string; maximum count ≤20 and the unordered_map compares full strings, not merely hashes. The program checks that no identical signature occurs in different DSU components. Thus tossprint classes coincide with ribbon classes; no assumption that the unions generate *all* ribbon classes is needed. The DSU has sufficed to connect every tossprint class. Reproducible finite mathematical certificate; independent review pending.

Run g++ -O3 -std=c++17 finite-equality-agent11.cpp -o check && ./check.

```
8 words=128 components=72 tossprints=72 cross=0
9 words=256 components=135 tossprints=135 cross=0
12 words=2048 components=1052 tossprints=1052 cross=0
15 words=16384 components=8244 tossprints=8244 cross=0
16 words=32768 components=16508 tossprints=16508 cross=0
18 words=131072 components=65770 tossprints=65770 cross=0
20 words=524288 components=262632 tossprints=262632 cross=0
21 words=1048576 components=524744 tossprints=524744 cross=0
```

The n=16,18 equalities are exceptional finite cases; the other sizes are controls for the infinite results in the unified proof.
