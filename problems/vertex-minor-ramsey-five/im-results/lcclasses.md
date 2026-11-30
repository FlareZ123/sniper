# Independent extremal LC classification and literature correction

Danielsen and Parker, SETA 2004 / arXiv:cs/0504102v1 (2005), Definition 5–6 and Tables 3–5, define lambda(G)=max alpha(H) over LC-equivalent H and Lambda_n=min lambda(G). Since any deletion can be postponed past LC on another retained vertex, lambda(G) equals the maximum edgeless vertex-minor size F(G). Thus their exact Lambda_14=4 already proves R_vm(5)>=15, and Lambda_11=4 and Lambda_10=3 prove R_vm(4)=11. Table 5 leaves Lambda_15 between 4 and 5. They explicitly state the unique ten-vertex extremal LC orbit. The original paper is https://arxiv.org/abs/cs/0504102 . The new circulant is a reproduction, not a novelty claim. Bae's arXiv:2604.13434v1 Theorem B claims five LC classes among six ten-vertex isomorphism types; the correct answer is one class (prior art).

## Reproduction without external graph catalogs

Compile and run:
```sh
g++ -O3 -std=c++17 lcclasses.cpp -o lcclasses
./lcclasses
```

At each order extend every LC-and-isomorphism class representative from previous order by every neighbor subset. The recursive exact decision for F>=4 is proved in the problem README. For each surviving extension compute a canonical isomorphism key: refine an ordered partition by neighbor-count vectors into all ordered cells until stable, individualize a vertex in the first nonsingleton cell, recurse over choices (skip only actual twins, whose transposition fixes all other vertices), and take the least resulting adjacency encoding. Every branch choice is equivariant under relabeling; equal codes directly encode isomorphic graphs. For each not-previously-seen canonical key, breadth-first traverse all local complements with canonicalization, marking its entire LC-and-isomorphism class. This is exhaustive: for an avoider G, G-v is an avoider; transform G-v by LC and relabeling to its class representative and lift the same operations to G, preserving the induced graph on the old vertices. The transformed G is one tested extension. Induction starts at the empty graph. No external library, graph catalog, probabilistic pruning or hash collision assumption is used (unordered_set compares exact integer keys).

Output:
```
N 1 reps 1 iso 1 tested 1
N 2 reps 2 iso 2 tested 2
N 3 reps 3 iso 4 tested 8
N 4 reps 5 iso 10 tested 24
N 5 reps 6 iso 26 tested 80
N 6 reps 9 iso 87 tested 192
N 7 reps 8 iso 298 tested 576
N 8 reps 10 iso 953 tested 1024
orbit 9 H_Chb}} size 21
orbit 9 HAgrCnM size 567
N 9 reps 2 iso 588 tested 2560
orbit 10 I_Chb}}~w size 6
N 10 reps 1 iso 6 tested 1024
N 11 reps 0 iso 0 tested 1024
```

The theorem R_vm(4)=11 is independently reproduced; the five-class claim is false. The extremal class count was already known in 2005, so this is a correction/reproduction, not a new conjecture resolution.

## Consequence for the next unknown case

A 15-vertex E5-avoider has local minimum degree >=4; the additive-code bound d<=6 gives a local representative with degree 4 or 5 at a vertex v. Its nonneighbor graph has 10 or 9 vertices respectively and must avoid E4. It can therefore be normalized by local complementation and relabeling to one of the above one or two representatives, keeping v and its neighborhood unchanged because every operated vertex is a nonneighbor of v. This reduces the problem to 2^46 degree-four extensions of a single 10-vertex core, or 2*2^55 degree-five extensions of the two 9-vertex cores, before further symmetry and constraints. This is a finite exact reduction, not completed enumeration.
