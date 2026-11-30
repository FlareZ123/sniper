# P3744: nimber 1 for the C4-free saturation game on K8

TheoremDB computation-ready index (2026-08-22, accessed 2026-11-30) lists the normal-play C4-free edge-addition game on eight vertices as open. Its initial Sprague-Grundy value is exactly 1.

Label vertices 0..7, and use one bit per unordered pair, 28 bits total. A new edge xy absent from a C4-free graph creates a four-cycle iff there is already a length-three simple path from x to y. Because xy is absent, any three-edge walk from x to y is simple (a repeated vertex would force xy or a loop). Writing N(x) for the neighbor set, a legal move exists iff N(y) has empty intersection with the union of N(z) for z in N(x). This is an exact bitmask test.

For any legal position S, define g(S)=mex{g(S+e): e legal}. All moves increase the number of edges, so induction in decreasing edge count proves the recursion is well-defined and equals the Sprague-Grundy value. Terminal sets have value zero. Memoize by the complete edge mask; start with S empty. Since every subset of a C4-free graph is C4-free, every legal graph is reached by this recursion. The exact C++ program reports:

| edges | legal labeled positions |
|---:|---:|
|0|1|
|1|28|
|2|378|
|3|3276|
|4|20265|
|5|93240|
|6|320040|
|7|795120|
|8|1333080|
|9|1323840|
|10|619920|
|11|90720|

Total 4,599,908. Nimber counts for 0..5 are 1,588,744; 1,593,916; 644,280; 697,368; 55,440; 20,160. Initial nimber 1. The computation uses only exact finite operations, no numerical estimates. Every first move is equivalent by symmetry, so any first edge is winning. Reproduce with g++ -O3 -std=c++17 game.cpp -o game; ./game (about 256 MiB memo table). Independent review and priority check pending.