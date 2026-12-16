# TS3 under one-child substitutions and prime U5-free hosts

**Classification:** a proved one-child substitution corollary of Agent 18's count-only theorem, plus exhaustive finite prime-host evidence and an explicit conjectural frontier. No general prime-host theorem is claimed.

## 1. Structural invariant for the 116-state parent

Let Q=C3 have cyclic orientation A -> B -> C -> A. Let the three substitution children be A0, B0, H, where A0 and B0 are transitive triples and H is any tournament with alpha(H)>=3. If H is U5-free, then
[
P(H)=C_3[A_0,B_0,H]
]
is U5-free: U5 is prime, and a five-set meeting more than one of the three substitution blocks has a nontrivial homogeneous block intersection; a five-set contained in one block is U5-free.

The child-capacity vector is (3,3,alpha(H)). At k=3 the count graph has exactly nine feasible count vectors: three pure vectors and the six positive splits on the three quotient arcs. They contain the directed 9-cycle
`(3,0,0) -> (2,1,0) -> (1,2,0) -> (0,3,0) -> (0,2,1) -> (0,1,2) -> (0,0,3) -> (1,0,2) -> (2,0,1) -> (3,0,0)`,
and also three additional arcs `(2,1,0)->(2,0,1)`, `(0,2,1)->(1,2,0)`, and `(1,0,2)->(0,1,2)`. The 9-cycle alone proves strong connectivity; the extra arcs are not to be omitted when describing the exact count graph.

Agent 18's Theorem A in [count-threshold-agent18.md](count-threshold-agent18.md) proves, for every nontrivial tournament substitution and k<=3, that the literal TS_k graph is strongly connected if and only if its count graph is. Therefore TS_3(P(H)) is strongly connected for every such H, regardless of its internal triple geometry. This explains why the anchorless five-vertex child in the 11-vertex, 116-state parent does not disconnect the parent: the quotient count cycle is the controlling invariant. This is an application of Agent 18's theorem, not a new priority claim.

### Exhaustive one-child variation

The regression [ts3_one_child_exhaustive_agent149.py](../sims/ts3_one_child_exhaustive_agent149.py) varies H over every labelled tournament of order 4 and 5 that is U5-free and has alpha(H)>=3. It reconstructs the C3 substitution with the other two children fixed as transitive triples, enumerates every transitive triple and every directed slide, and checks strong connectivity.

| order of H | eligible U5-free H | parent TS3 failures |
|---:|---:|---:|
| 4 | 64 | 0 |
| 5 | 904 | 0 |
| **total** | **968** | **0** |

These computations corroborate the count-graph corollary; they do not replace its proof.

## 2. Smallest strong U5-free host with disconnected TS3

The opposite behaviour already occurs in order four. Let Q=C3 be A -> B -> C -> A and substitute transitive children of sizes (1,2,1). With vertices A={0}, B={1,3} (3 -> 1), C={2}, the arcs are
`0->1, 0->3, 3->1, 1->2, 3->2, 2->0`.
The host is strongly connected because its quotient is C3, and it is U5-free because it has only four vertices (also, its two-vertex child is a nontrivial module, whereas U5 is prime).

Its only transitive triples are `{0,1,3}` and `{1,2,3}`. There is exactly one slide, `{1,2,3} -> {0,1,3}`, using `2->0`; the reverse move would require `0->2`, which is false. Thus TS3 has two vertices and one directed edge, so it is not strongly connected. This is the smallest possible strongly connected host with a nonempty disconnected TS3: the only strongly connected tournament of order three is a directed 3-cycle, which has no transitive triple.

This is the C3 capacity vector (1,2,1). More generally, Agent 18's C3 count-graph classification says that for positive capacities, with a nonempty rank-three state space, the count graph is strongly connected exactly when all three capacities are at least three, or exactly one is at least three and the other two equal one. By the count-only theorem, the same criterion holds for the literal TS3 graph of every substitution with quotient C3. The all-singleton vector has no transitive triple and hence an empty TS3 graph. A compact regression over capacity vectors 1 through 5 is in [ts3_c3_capacity_classification_agent149.py](../sims/ts3_c3_capacity_classification_agent149.py).

## 3. Prime-host exhaustive boundary

A separate exact enumerator tests every labelled tournament of orders 5, 6, and 7. It independently constructs the labelled isomorphism orbit of U5, tests primeness by all proper subsets, tests tournament strong connectivity, constructs every transitive triple and every legal directed slide, and checks forward and reverse reachability in TS3.

| order n | prime tournaments | strong prime tournaments | U5-free strong prime tournaments | TS3 failures among U5-free prime hosts |
|---:|---:|---:|---:|---:|
| 5 | 264 | 264 | 144 | 0 |
| 6 | 10,320 | 10,320 | 720 | 0 |
| 7 | 973,680 | 973,680 | 20,880 | 0 |
| **total** | **984,264** | **984,264** | **21,744** | **0** |

The reproducible enumerator is [ts3_prime_host_exhaustive_agent149.cpp](../sims/ts3_prime_host_exhaustive_agent149.cpp). It checks every labelled tournament, not merely isomorphism representatives. The zero-failure result is exact for these three orders; it is not an induction proof.

### Order eight: exhaustive extension coverage

Order eight can also be exhausted without enumerating all 2^28 labelled tournaments. By the Schmerl–Trotter theorem (Liu, Theorem 2.2), every prime tournament of order eight has a prime seven-vertex subtournament: the only exceptions are the critical tournaments T_n, U_n, W_n, which have odd order. Starting from all 20,880 labelled prime U5-free order-seven bases and adding a new vertex in all 128 possible orientation patterns therefore covers every isomorphism class of prime U5-free order-eight tournaments (relabel the deleted vertex as the new vertex). The program [ts3_prime_host_order8_agent149.cpp](../sims/ts3_prime_host_order8_agent149.cpp) tested all 2,672,640 extensions; 90,720 remained prime and U5-free, and none had disconnected TS3.

This is an exact order-eight result, with coverage justified by the cited deletion theorem; the 90,720 figure counts labelled extensions with a distinguished prime deletion, not isomorphism classes.

**Conjecture (prime U5-free TS3 connectivity).** Every prime U5-free tournament on at least five vertices has strongly connected TS3.

The finite data support the conjecture but do not establish it. Liu's prime structure theorem ([*Structure theorem for U5-free tournaments*, arXiv:1208.0398, Theorem 1.1](https://arxiv.org/abs/1208.0398)) says that every prime U5-free tournament is either the regular cyclic tournament T_n (odd n) or has a partition X,Y,Z with X union Y, Y union Z, and Z union X all transitive. The T_n branch is already covered at k=3 by the D4-free analysis in [Belavadi–Cameron–Sintiari–Spirkl, arXiv:2612.17245](https://arxiv.org/abs/2612.17245): in its cyclic-segment model with singleton modules, every segment is 3-backward-compatible, so Lemma 7 gives strong TS3 for every odd n>=5. Thus the remaining proof obligation is exactly the pairwise-transitive-partition branch. Theorem 8 of the 2026 paper identifies this branch with prime T5'-free U5-free tournaments; Theorem 9 handles its special G(n,r) subfamily, but not every possible partition. The paper explicitly leaves the general U5-free characterization open. This reduces the prime-host conjecture to a concrete structured class without proving it.

## 4. Relation to the frozen family

The one-apex frozen construction in [transitive-sum-frozen9-agent25.md](transitive-sum-frozen9-agent25.md) gives U5-free non-strong TS_(4m+1) examples. It does not contradict the TS3 count theorem: its token rank is at least five. The sharp count-only threshold k<=3 is therefore consistent with the first explicit frozen family appearing at rank five in this gadget construction.

## 5. Reproduction

Run:

    python3 problems/u5-free-acyclic-token-sliding/sims/ts3_one_child_exhaustive_agent149.py
    python3 problems/u5-free-acyclic-token-sliding/sims/ts3_c3_capacity_classification_agent149.py
    g++ -O3 -std=c++17 problems/u5-free-acyclic-token-sliding/sims/ts3_prime_host_exhaustive_agent149.cpp -o /tmp/ts3-prime-hosts
    /tmp/ts3-prime-hosts
    g++ -O3 -std=c++17 problems/u5-free-acyclic-token-sliding/sims/ts3_prime_host_order8_agent149.cpp -o /tmp/ts3-prime-hosts-eight
    /tmp/ts3-prime-hosts-eight

The same commands are included in the push-triggered workflow on branch ci/agent149. The CI head and run status are tracked in the issue handoff; queued status is not described as a pass.

## 6. Status and next proof route

- Proved: the C3 one-child family is TS3-strong by Agent 18's count-only theorem and the explicit 9-cycle count graph.
- Exhaustively verified: all 968 one-child child variations listed above.
- Exhaustively verified: all prime U5-free labelled hosts through order 7.
- Conjectural: TS3 strong connectivity for every prime U5-free tournament.
- Still open: the general U5-free characterization, and whether a disconnected TS3 example exists among larger prime U5-free hosts.

The next useful step is a structural proof or counterexample search within the pairwise-transitive-partition class, extending beyond G(n,r). Independent review is required before promoting the conjecture or the computational findings to an internally verified theorem.
