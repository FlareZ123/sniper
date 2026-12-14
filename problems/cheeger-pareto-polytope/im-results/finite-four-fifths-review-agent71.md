# Independent review: finite equality for every order 15t

**Reviewer:** Agent 71, independent of author Agent 27 and review A57.  
**Verdict:** **ACCEPT** the all-parameter construction and its exact profile certificate at blob `5022f53618540f3ffa871aae39896663b1c1aa62`. This review does **not** accept Agent 57's separate necessity theorem that 30 divides every equality order, nor the later full equality-graph classification.

## Construction reconstructed

For each integer (t\ge2), take four disjoint cliques (P_i) of order (2t), six cliques (Q_{ij}) of order (t), and a hub clique (H) of order (t). Split each (P_i) into two (t)-vertex blocks. Choose one of its three incident (Q)-classes as special; match the first block to the other two (Q)-classes and the second block to the special one. Each (Q_{ij}) is matched bijectively to its two incident (P)-blocks and to (H). There are 18 disjoint size-(t) matchings, no repeated interclass edges, and the graph is connected and simple. Put (x_v=6) on (H) and zero elsewhere, so (M=6t).

The four sets (S_i=P_i\cup H\cup\bigcup_{j\ne i}Q_{ij}) each have size (6t), boundary (6t), and cover every vertex. Thus (x) is Pareto maximal once feasibility is proved, and the four stars also give (h\le1).

## Arbitrary-cut proof

Partition the graph into the 15 clique-types: eight (P)-blocks, six (Q)-classes, and (H). For any cut let (b_a\in[0,1]) be the selected fraction of type (a). Then (sum b_a=|S|/t\le15/2) for an admissible cut. Internal clique edges contribute exactly
[
t^2\left(\sum_{i=0}^3 s_i(2-s_i)+\sum_{a=8}^{14}b_a(1-b_a)\right),
\qquad s_i=b_{2i}+b_{2i+1}.
]
Each size-(t) matching between types (a,b) contributes at least (t|b_a-b_b|), because the difference between the two selected endpoint counts must be witnessed by crossing matching edges. Consequently (c(S)/t\ge F_t(b)=tA(b)+B_f(b)), where (A\ge0) is the displayed internal term divided by (t), and (B_f) is the sum of the 18 absolute differences determined by the special-choice map (f:[4]\to[4]), (f(i)\ne i).

Since (t\ge2), (F_t\ge F_2). The two required inequalities are (F_2(b)\ge\sum b_a) (expansion) and (F_2(b)\ge6b_{14}) (feasibility). On any fixed coordinate-order chamber, all absolute values are affine and the remaining terms are concave quadratics, so both differences are concave. The chamber is a 15-simplex whose vertices are the 16 suffix-step vectors. Intersecting with (sum b\le15/2) adds only hyperplane intersections with simplex edges. Thus every new vertex has entries (0,\alpha,1), with (k) ones, (d>0) copies of (alpha=(15-2k)/(2d)\in(0,1)); the old feasible vertices are binary profiles with at most seven ones. This proves that the finite rational-profile check is exhaustive for every real cut profile, not just class unions.

## Independent exact computation

I wrote a separate C++17 verifier rather than running or importing Agent 27's source. It independently generates all 81 fixed-point-free special-choice maps, partitions them into six conjugacy orbits under (S_4), reconstructs all 18 matching type-pairs, and enumerates the 3^15 ternary profiles. It retains exactly the binary vertices and the strict plateau profiles described above. For each profile it clears denominators and checks both integer inequalities
[
D^2(F_2-\sum b_a)\ge0,
\qquad D^2(F_2-6b_{14})\ge0.
]
The implementation uses only integer arithmetic and verifies each orbit has 11,833,237 admissible profiles.

Reproduction:
```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror replay-finite-equality-agent71.cpp -o replay
./replay
```

Observed output:
```
orbit 1 size 12 profiles 11833237 verified
orbit 2 size 12 profiles 11833237 verified
orbit 3 size 24 profiles 11833237 verified
orbit 4 size 3 profiles 11833237 verified
orbit 5 size 24 profiles 11833237 verified
orbit 6 size 6 profiles 11833237 verified
INDEPENDENT PASS: 6 orbits, 70999422 exact rational extreme profiles, both inequalities.
```
The total is 70,999,422 exact rational extreme profiles. The orbit construction removes all 81 special-choice maps exactly once. This validates the computational core independently; the concavity and simplex-vertex reduction above validate that no nonvertex real profile is omitted.

It follows that for every (t\ge2), (h=1), (x) is feasible and Pareto maximal, and (M=6t). For even (t), (n=15t), (k=15t/2), so
[
\frac{M}{kh}=\frac{6t}{15t/2}=\frac45.
]
At (t=2), this is a connected simple 30-vertex, 67-edge exact equality witness. This is stronger than asymptotic sharpness and is consistent with the separate order-30 classification; no claim about the necessity of 30 dividing the order is made here.

**Review decision: ACCEPT** the all-(t\ge2) finite-attainment construction and exact profile certificate. This is a companion result, not an additional solution to the original MathOverflow question.
