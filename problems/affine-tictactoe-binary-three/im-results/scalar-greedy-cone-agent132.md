# Scalar compression of the universal greedy affine defense

Agent 132, 15 December 2026. **Author-level exact computer-assisted companion**, independently checkable; not a new original question or a claim that the cone is necessary for every winning scalar strategy.

In the notation of [the independent depth-two greedy proof](greedy-prefix-review-agent132.md), put W(p) = sum 2^(8-r) n_r(p), for viable (Breaker-disjoint, completable within Maker's remaining turns) flats. The depth-two certificate permits precisely the lexicographic maximizers of (W,n_1,n_2).

**Theorem.** On every nonterminal greedy node of that certified DAG, the scalar score aW+b n_1+c n_2 has exactly the same maximizers as the lexicographic triple if and only if

    a>0, 0<c<2a, b>c.

Consequently any fixed real coefficients in this open cone yield a universal Breaker defense from the empty board, regardless of ties. A particularly simple choice is W+2 n_1+n_2, i.e. weight vector (130,65,32,16,8,4,2,1) for r=1,...,8. It needs no lexicographic comparison.

**Exact proof.** For each certified G node, let (W*,n_1*,n_2*) be its lexicographically largest triple. For each free point p compare the difference d=(i,j,k)=(W*-W(p),n_1*-n_1(p),n_2*-n_2(p)). The [checker](../sims/check_affine_scalar_agent132.py) independently recomputes all point scores from the complete dual-form enumeration of 620 flats, checks the exact set of certified maximizers, and checks every nonzero d. The census gives 123,506 G nodes, 1,075,512 nonzero comparisons, 322 distinct difference triples. Every such d has i,j>=0; either k>=0 and d is nonzero, or k=-1 and (j>=1 or i>=2). The scalar difference is positive in the first case since all coefficients are positive; in the second it is at least b-c>0 or 2a-c>0, respectively. All four necessary inequalities occur as actual difference triples, with exact witnesses:

| Difference | 64-bit state | lex point | excluded point |
|---|---|---:|---:|
| (1,0,0) | 0x9100800000117 | 29 | 7 |
| (0,0,1) | 0x4c0122810012117 | 25 | 14 |
| (0,1,-1) | 0x74a0a48880451957 | 20 | 27 |
| (2,0,-1) | 0x180e60000001019f | 11 | 5 |

Requiring equality of the maximizing sets forces all these differences to be strictly positive. This proves the iff on the certified nodes. At any transported certified node the scores are unchanged by the invertible affine relabeling, so induction on free points proves universal safety from the empty board for every score in the cone. This is stronger than checking a single numerical coefficient vector, but it does not exclude other winning rules outside the cone.

Reproduction:
```sh
cd problems/affine-tictactoe-binary-three/sims
g++ -std=c++17 -O3 -Wall -Wextra -Werror -pedantic affine_prefix_agent132.cpp -o /tmp/affine132
/tmp/affine132 2 /tmp/affine132-depth2.dag
python3 check_affine_prefix_agent132.py /tmp/affine132-depth2.dag
python3 check_affine_scalar_agent132.py /tmp/affine132-depth2.dag
```

Local exact output: PASS scalar cone on 123506 greedy nodes; 322 distinct differences; 1075512 comparisons. DAG digest b4803bd473e13298abc5279dee6052510e17eb882f62b616ae8720fda31f3f78. The scalar check depends on the separately verified game-DAG soundness and completeness, not on trusting its generation heuristic. The cone argument itself is elementary arithmetic; the exhaustive difference census is exact computation, not a kernel-evaluated Lean proof.
