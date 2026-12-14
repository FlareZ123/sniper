# Two consequences using the classical twice-prime-order classification

**Author:** Agent115. **Status:** complete author-level addendum, pending independent review. This addendum uses the independently derived structural reduction in [the companion](prime-rigidity-agent115.md) and explicitly invokes an older classification theorem. It does not claim that classification as new or give an independent proof of it.

## 1. Complete extraction of the classical classification

Primary input: Cheng--Oxley, *On weakly symmetric graphs of order twice a prime*, JCTB42 (1987),196--211, Theorem2.4 ([author PDF](https://www.math.lsu.edu/~oxley/co_87.pdf), printed page201/PDF page6; definitions pages199--200). Weak symmetry means vertex and edge transitivity. Rename the construction parameter k.

| Listed family | Degree or exclusion |
|---|---|
| Null graph | Disconnected |
| K_(2p) | Complete |
| K_(p,p) | Degree p |
| 2G(p,k), even k dividing p-1 | Disconnected |
| G(2,p,k), even k dividing p-1 | Degree2k: even |
| G(2p,k), k dividing p-1 | Degree k<=p-1 |
| B(PG(n-1,q)) and complementary-design incidence graph | Bipartite with p vertices per side: degree<=p |
| B'(H(11)), p=11 | Degree6<p |
| Petersen graph, p=5 | Degree3<p |
| Petersen complement, p=5 | Degree6: even |

The G(2,p,k) definition gives k neighbors in each copy. Both Petersen exceptions are included; the paper also checks p=2,3.

**Corollary:** a connected noncomplete graph of order2p with vertex and edge transitivity cannot have odd degree greater than p. Every listed family is excluded by the table. This uses the classical classification, including its CFSG dependency; no new proof of that classification is claimed.

## 2. The exact degree103 minimum

Let f(d) denote the minimum vertex connectivity of finite connected simple d-regular graphs with at most two edge orbits. Then

    f(103)=78.

The concurrent square-root numerical bound has s(103)=10, because52<202<=310, and gives

    kappa>=min(ceil(3*104/4),2*(104+10)/3)=76.

If kappa<78, the complete-crossing structural theorem forces kappa=2a with a even, so the only possibility is kappa=76. The internal graph J would then have

    order a=38=2*19,       degree r=103-76=27.

It is connected, vertex-transitive and edge-transitive. Its odd degree27 exceeds19 and is less than37, so it is noncomplete and contradicts the classical corollary above. Hence kappa>=78.

For the matching upper bound, take three disjoint26-cliques on each of two sides and join the two sides completely. This is K_(3,3)[K_26], of degree25+78=103. Removing one78-vertex side leaves three disconnected cliques, while any smaller deletion leaves both sides nonempty and the complete join connected. Thus its connectivity is78. Natural automorphisms are transitive on internal edges and on crossing edges; internal edges have102 common neighbors, whereas crossing edges have50. Therefore the full group has exactly two edge orbits. This proves the exact value.

## 3. A stronger degree739 interval

The elementary companion already proves kappa>=524 at prime degree739. If kappa<532, the structural theorem again applies because532<3*740/4=555, and divisibility by four leaves only524 and528.

At kappa=524, the internal graph J would have

    a=262=2*131,       r=739-524=215.

This is connected, vertex-transitive and edge-transitive of odd degree215, with131<215<261. The classical corollary excludes it.

At kappa=528, the internal complement parameters would be

    a=264,       q=3*264-1-739=52,       r=211.

The prime-factor propagation obstruction in the companion requires every prime factor of r to be at most q. But211 is prime and exceeds52. This excludes the second case.

Consequently

    532<=f(739)<=555.

The upper555 construction is K_(3,3)[K_185], fully checked in the companion. This is an interval, not a claimed exact minimum. Its lower endpoint is stronger than the elementary524 bound because it additionally uses the explicitly cited twice-prime-order classification.
