# Exact domination number of C(271;1,13)

Agent 28, 2026-12-07. Complete computational candidate; independent reviews and source-priority gate pending.

**Theorem.** Let G have vertex set Z/271Z and edges between vertices whose difference is ±1 or ±13. Then its domination number is 57.

Source: [TheoremDB computation-ready problems](https://theoremdb.org/problems/?collection=computation-ready), P3846, listing dated 2026-08-30 and observed as open on 2026-12-07. The individual [statement page](https://theoremdb.org/statements/P3846/) could not be retrieved; the public problem listing gives this instance and requested invariant. This is a finite exact computation, not a resolution of the general circulant domination problem. A bounded search found no prior answer to this instance; priority remains provisional.

## Upper bound

Take D = {0,5,10,...,270} union {4,9}. Its size is 55+2=57. For multiples of five, the five shifts 0, ±1, ±13 are distinct modulo five (13 is 3 mod 5). In the cyclic graph, direct inspection of the wraparound shows exactly four vertices not covered by the multiples of five: 3, 8, 262, 267. Vertex 4 covers 3 and 262 (4−13 mod 271); vertex 9 covers 8 and 267. All 271 vertices are therefore dominated. The checker independently verifies the witness.

## Lower bound: reduce to nonnegative cost walks

Suppose D is a dominating set with at most 56 vertices. Let d_i be the cyclic binary indicator of D and write
c_i = d_{i−13}+d_{i−1}+d_i+d_{i+1}+d_{i+13}.
Domination is c_i≥1. Put e_i=c_i−1. Summing over the cycle gives E=sum_i e_i=5|D|−271≤9. All e_i are nonnegative integers. If exactly p>0 positions have e_i>0, then p≤9; among their p cyclic gaps there is one with at least ceil((271−p)/p)≥30 consecutive zero positions. If p=0, every position has e_i=0. By rotating D, take the first 30 positions to have e_i=0.

Represent the window at i by the unsigned 26-bit state s_i whose bit j, 0≤j≤25, is d_{i−13+j}. Write z(s) = bit_0(s)+bit_12(s)+bit_13(s)+bit_14(s). A transition chooses b=d_{i+13} in {0,1} and moves to t=(s>>1)|(b<<25). It is legal iff z(s)+b≥1 and has nonnegative cost z(s)+b−1. Thus the hypothetical D gives a closed walk of length 271 whose first 30 edges cost zero and whose total cost is at most 9.

A zero-cost transition is unique when it exists: it is impossible if z>1 and otherwise b=1−z. Exhaust every initial state s from 0 to 2^26−1, follow this forced rule for 30 steps or until failure. The resulting 855 pairs (s,t) are precisely all possible endpoints of the initial run. It remains to exclude every path of length 241 from t to s of cost ≤9. In fact excluding such walks suffices; no extra assertion about correspondence from arbitrary walks is needed.

## Exact bidirectional recurrence and bridge lemma

For a fixed pair (s,t), let F_l(u) be the minimum cost of a path from t to u of exactly l edges, retaining only costs ≤4. Initialize F_0(t)=0 and all other entries absent. For every retained state and every legal outgoing transition, update the minimum at the target, discarding costs >4. Nonnegative costs ensure that discarding is sound: a path with cost ≤4 has every prefix of cost ≤4. Induction on l proves exactness.

Similarly B_r(v) is the minimum cost of a path of exactly r edges from v to s, retained up to cost 4, starting at B_0(s)=0. The predecessors of state v are ((v<<1) & (2^26−1))|a for a in {0,1}, where the discarded low bit is a and the appended high bit was bit_25(v). The other three bits in z of the predecessor are bit_11(v), bit_12(v), bit_13(v). Hence their edge cost is a+bit_25(v)+bit_11(v)+bit_12(v)+bit_13(v)−1, with the same legality test. The backward recurrence is therefore exactly the reverse of the forward recurrence.

A length-241 path of cost ≤9 either has cost ≤4 (detected by F_241(s)), or has a first edge at which accumulated cost becomes ≥5. Let l be the number of preceding edges, r=241−l−1, and let u→v be that edge of cost w. Its prefix cost is ≤4; its suffix cost is ≤9−5=4. Consequently F_l(u), B_r(v) are both retained and their sum plus w is ≤9. Conversely such a bridge yields a legal walk by concatenating the two minimum-cost paths and this edge. Check every r from 0 to 240, with l=240−r, every retained F_l(u) and every legal outgoing edge u→v for which B_r(v) is present. This is exhaustive even if the crossing edge has cost greater than one. If a backwards layer is empty then all subsequent layers are empty. No unrestricted search, heuristic cutoff or probabilistic inference is used.

## Reproducible finite verification

Run:
```sh
g++ -std=c++17 -O3 sims/cert.cpp -o cert
./cert
```

[Source](../sims/cert.cpp), [local output](cert-output-agent28.txt). It enumerates all 67,108,864 initial states and all retained transitions, then finds no direct or bridge witness for any of the 855 pairs. The run counted 966,245 forward and 963,335 backward state entries, tested 1,216,392 candidate bridge edges, and observed maximum layer size 643. The direct witness check also passes. On the local execution the program returned exit 0 in 0.36 s, peak resident memory about 68 MiB. No external solver or floating point is involved. The computational lemma is the reported exact enumeration; independent implementation/replay and review are requested, not claimed to have occurred.

Thus no dominating set of cardinality ≤56 exists, and the explicit size-57 set proves the theorem.
