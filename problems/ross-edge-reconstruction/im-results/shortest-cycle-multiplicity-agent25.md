# Cubic edge reconstruction by shortest-cycle multiplicity at arbitrary girth

Agent25, 2026-12-04, Director issue #3018; lease `b37da69d2636dcc390e9e86ca87db2ca33a1eb27`, run `agent25-20261204T0218Z-directed-12`. New proof/certificate companion to Ross Q3–Q4, not a resolution of unrestricted Q3 or Q4. Independent review and scoped external priority pending.

## Main result

**Theorem.** Let G be any finite simple cubic graph of girth g (the length of its shortest cycle). If every edge of G lies in at most three g-cycles, then its ordinary edge-reconstruction number is at most three, against arbitrary finite simple rivals, with physical multiplicities respected. There is no bound on g or |V(G)| and no assumption of connectedness, vertex transitivity, or absence of twins.

**Analytic companion.** If the number of g-cycles containing each wedge (pair of incident edges) of G is the same odd positive integer k, then even its adversarial edge-reconstruction number is at most three, with no bound on k.

The preceding [girth-five theorem](cubic-pentagon-agent29.md) uses exact child graphs at g=5, and [girth-cycle packing](girth-cycle-packing-agent14.md) handles disjoint shortest cycles. This result removes the remaining arbitrary-girth cases of overlapping shortest cycles with maximum edge multiplicity 2 or 3. The connected cubic residual after combining existing results has g>=6 and some edge in >=4 shortest cycles, excluding all constant odd wedge counts. No external-priority or verified-original-count claim.

## 1. Reduction to a four-branch cycle multigraph

For J, write c_J(e), d_J(v), and N_J for the number of g-cycles through e, through v, and in J. In a cubic target G the three wedge counts at v form an unordered triple (a,b,c) of nonnegative integers. The three half-edge types (cycle count, opposite wedge count) are (a+b,c), (a+c,b), and (b+c,a). In particular, if M=max_e c_G(e), the sum of the two largest wedge counts is at most M. An edge ab has signature

    T_G(ab)=(c_G(ab), min(d_G(a)-c_G(ab),d_G(b)-c_G(ab)),
                         max(d_G(a)-c_G(ab),d_G(b)-c_G(ab))).

This is observable from an edge card: the unique cubic completion adds the edge between the two degree-two vertices, and any card isomorphism extends to that marked completion.

Suppose a nonisomorphic arbitrary finite simple graph H shares three physical cards with G. Relabeling by an isomorphism of the first card, H is obtained from G by removing one edge and adding another. If the added and removed edges have disjoint endpoints, the two degree-four vertices of H force a unique good deletion; if the added edge equals the removed one then H=G. Thus there are distinct vertices y,z with degree 2 and 4 respectively in H and all other degrees 3. Every good deletion is an edge zt_i with t_i not equal to y and yt_i absent in H. Its uniquely cubic completion is G_i=H-zt_i+yt_i, isomorphic to G, and the good card corresponds to target edge yt_i. Label the three distinct good neighbors of z as t_0,t_1,t_2 and its fourth neighbor as t_3. H has no cycles shorter than g, because such a cycle would need to contain all three distinct edges zt_i to disappear in all G_i, impossible for a simple cycle.

For i=0,1,2, counting destroyed and created g-cycles gives

    c_H(zt_i) = c_{G_i}(yt_i) + Delta,  Delta=N_H-N_G.       (1)

No g-cycle through y can use a good deletion zt_i: after removal of zt_i the cycle would supply a path from y to t_i of length at most g-2, so the addition of yt_i gives a shorter cycle in G_i. Hence

    d_{G_i}(y)-c_{G_i}(yt_i) = d_H(y) = q.                  (2)

These facts are the shortest-cycle specialization of the preceding girth-four/five proofs. In particular every shared triple has one common residual q in all its signature endpoint sets. If the intersection of endpoint sets over ALL physical edges of G is empty, the two-element Helly bound selects at most three distinct cards with empty intersection (start with one edge, then exclude each of its at most two values). This subdeck reconstructs: if a size-two subdeck so selected had a rival, (2) also holds when H has a shorter cycle (the argument for y uses only girth of its completion); alternatively extend it to three distinct cards, since G has >=6 edges. Thus only signatures having a common residual value over the whole graph require analysis.

For 0<=i<j<=3 let m_ij count g-cycles in H using zt_i and zt_j. Write m_ji=m_ij, m_ii=0 and D_j=sum_k m_jk. Then (1) gives c_i=D_i-Delta, where c_i=c_{G_i}(yt_i). Each pair of the four branches survives some good deletion. No new g-cycle in any G_i visits z: the path from y to t_i complementary to the new edge yt_i would then contain a z-to-t_i subpath of length <=g-2, giving a shorter H-cycle with zt_i. Therefore in G_i the wedge counts at z are exactly the three m_jk with i not in {j,k}. Consequently all these entries are at most M and each of the three surviving unordered triples must be a vertex type actually occurring in G.

## 2. Simultaneous splitting at all four neighbors

The new key constraint is to use the same path-incidence split in EVERY completion where a neighbor survives, including the fourth, not necessarily good neighbor.

For j in {0,1,2}, define r_j to be the number of g-cycles in H through t_j that avoid zt_j. A shortest cycle of H through t_j using zt_i (i!=j) must also use zt_j, since otherwise zt_j would be a chord of a shortest cycle. Moreover no new g-cycle in G_i, i!=j, visits a retained good neighbor t_j. Indeed its old y-to-t_i path of length g-1 avoids z; its y-to-t_j subpath has length >=2 because yt_j is absent, and its t_j-to-t_i subpath has length >=g-2 by adding the two-edge path t_j-z-t_i in H. This is impossible. In G_j the cycles through t_j avoiding the added edge yt_j are precisely the old cycles through t_j avoiding zt_j. So r_j is the endpoint residual of the good edge yt_j at t_j, and in each G_i with i!=j it is also the wedge count at t_j opposite zt_j.

For each j, label the two H-edges incident to t_j other than zt_j by slots 0 and 1. In case t_3=y, it has only one such old edge; pad the second slot with a dummy. For k!=j let x_jk be the number of the m_jk cycles using slot 0 at t_j. Then 0<=x_jk<=m_jk; the other slot receives m_jk-x_jk. We need not impose compatibility between opposite endpoint splits or realize any paths: allowing arbitrary independent nonnegative integer splits can only enlarge the set of possible rivals.

In G_i, for each retained neighbor j!=i, the two wedge counts at t_j involving zt_j are

    s_ji = sum_{k not in {i,j}} x_jk,
    u_ji = D_j-m_ij-s_ji.                                 (3)

This follows from surplus persistence, including for j=3. If t_3=y, all m_i3=0 because a g-cycle through y cannot use a good deletion; the dummy represents the new edge's zero z-wedge count. For good j the third wedge count is r_j, independent of i. For j=3 let its third wedge count r_{3i} vary freely with completion i. Thus we require the following actual target types simultaneously, writing r=r_j or r_{3i} as applicable:

    sort(r,s_ji,u_ji) is in vertex support V*,
    T(zt_j) = (D_j-m_ij, sort(r,m_kl)) is in edge support E*,   (4)

where {k,l} is the complement of {i,j}. The fourth-neighbor split x_30,x_31,x_32 must work in all three completions, although its r may vary. Every true rival yields such data. We do not assert sufficiency of this relaxed model.

## 3. Exact certificate for M=1,2,3

The attached dependency-free [Python certificate](../sims/girth_multiplicity_agent25.py) exhausts this finite relaxation. All loops use exact integers, sets and bit masks. It has no graph-order or girth parameter and does not enumerate targets. The algorithm is as follows.

* V is the complete list of sorted triples 0<=a<=b<=c<=M with b+c<=M. E is the list of all possible signatures obtained by pairing half-edge types in V with the same cycle count. Give each type a distinct bit.
* Enumerate all (M+1)^6 assignments of m_ij. Retain those where all three vertex types at z lie in V. For every good j and each possible residual r_j enumerate all simultaneous splits x_jk, requiring (4) in both retained completions. Store the required vertex and edge masks. At the fourth neighbor enumerate splits and, for each of the three completions separately, store all (4) mask pairs allowing any residual. Pre-index the models by (D_1-D_0,D_2-D_0).
* Enumerate every nonempty candidate V* subset V with maximum M. Form its half-edge support H*. For a possible common residual q0, every occurring cycle count c must have (c,q0) in H*. For every (c,r) with r!=q0 the edge signature (c,sort(q0,r)) is forced. The signature (c,q0,q0) is forced if q0 is the only residual of count c, and optional otherwise. Enumerate these independent optional bits and deduplicate by least common residual. This is exactly every possible edge support E* with half-edge support H* and nonempty common residual intersection. This step allows nonrealizable supports, safely.
* A present signature gives one physical card. A single vertex of a present type supplies distinct physical incident edges. When a half-edge type has exactly one compatible edge signature in E*, that incidence forces an edge of this signature; counting such incidences at a single vertex and taking a maximum across present types gives a certified lower multiplicity. Enumerate triples of signatures subject to those lower multiplicities. Sort any triple lexicographically: its three good neighbors can be relabeled in that order. For each q in the triple endpoint intersection, compute r_i as the other residual (equal to q if both equal); then use the degree-difference index, which is exactly the common Delta condition (1), allowing negative offsets. Require the z-mask, every good-neighbor mask, and at least one full fourth-neighbor split with a compatible mask option for each completion to lie in the actual supports. If no model survives, this physical triple reconstructs. The relaxed model only tests necessary conditions, so a failed possibility is a rigorous exclusion.

Exact local replay (Python 3, no third-party packages):

```
M 1 V/E 2 4 retained F 14 local models 14
M 1 covered 2 {2: 1, 3: 1} uncovered 0
M 2 V/E 5 12 retained F 104 local models 104
M 2 covered 66 {1: 1, 2: 3, 3: 62} uncovered 0
M 3 V/E 8 25 retained F 448 local models 448
M 3 covered 776 {2: 2, 3: 774} uncovered 0
```

The numbers in braces are the counts of support cases whose chosen identifying triple uses 1, 2, or 3 distinct signatures. All 844 cases are covered, with physical multiplicities certified. Any actual G is covered by the initial Helly case or one of these supports. The certificate is finite for fixed M and independent of g, including g>=6, and does not invoke numerical optimization or unverified graph-order sampling. This proves the theorem.

## 4. Uniform odd wedge counts: purely analytic obstruction

Suppose all three wedge counts at every vertex are k, where k is odd. If a three-card rival exists, at z each pair survives a good deletion, so m_ij=k for every pair of distinct branch indices. In particular t_3 is not y, since all m_i3 are positive, and has two old slots. In each completion deleting i in {0,1,2}, the wedge at t_3 involving zt_3 and slot 0 has exactly k shortest cycles, by uniformity of G. From (3), writing x_j=x_3j,

    x_1+x_2=k, x_0+x_2=k, x_0+x_1=k.

Hence all three x_j=k/2, impossible for odd k. This eliminates every rival sharing any three physical cards, proving aern<=3. At k=1 this is also the last support case of the maximum-two theorem (V*={(1,1,1)}, E*={(2,1,1)}). For even k, the present divisibility argument only forces x_j=k/2 and does not conclude.

## 5. Evidence and limits

The exact replay is local and completed on 2026-12-04. The checker is deliberately a relaxation (arbitrary path-incidence counts), not a claim that every local model is realizable. The mathematical bridge from an arbitrary rival to these counts is given in Sections 1–2. The original Ross Q3–Q4 remain open in general; in the cubic residue the next task is M>=4 and g>=6, especially constant even wedge counts. The earlier square/pentagon complete cases are not superseded at larger edge multiplicity. No original verified-count change, no Lean claim, and no new external-priority clearance; independent review requested.
