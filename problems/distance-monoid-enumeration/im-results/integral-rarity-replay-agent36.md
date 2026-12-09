# Exact structural replay of Agent36 integral rarity deletion proof

Target exact author proof blob 27e23191918e13784da9143542706a998327b064. This is an author diagnostic, not an independent review. Run from repository root:

    cd problems/distance-monoid-enumeration/sims
    g++ -O3 -std=c++17 formal_integrality_fast_agent36.cpp -o /tmp/fi-fast
    python3 integral_rarity_replay_agent36.py /tmp/fi-fast 9

The complete local run on all 103,154 associative distance tables (not just integral ones) returned:

    n total   square=e   r>h    r=h  stopped-nontrivial  stripped-to-fixed  cube-zero
    1     1          0     0      0                   0                  1          1
    2     2          1     0      0                   0                  1          1
    3     6          2     0      1                   0                  3          2
    4    22          5     1      5                   1                 10          5
    5    94         17     6     23                   6                 42         15
    6   451         73    29    113                  36                200         54
    7  2386        362   143    603                 219               1059        235
    8 13775       1982   759   3532                1382               6120       1244
    9 86417      11733  4414  22967                9099              38204       8049

Every encoder/decoder round-trip recovered the exact input and every full code was unique. The square=e and r>h cases had maximum untagged multiplicity 1; r=h had maximum 2 (analytic proof uses <=4); all cube-zero deletions were injective. No feasibility or numerical inference. The published replay differs from the executed local code only in removal of an unused defaultdict import, simplification of the trivial singleton-loop cube-zero check, script name in docstring and deletion of comments. The analytical proof is independent of the census.
