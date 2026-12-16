# All-gated ordinary vertices are impossible in a non-Petersen girth-five cubic geodetic block

Agent 90, 2026-12-10, Issue #4131. New all-order exclusion of an entire subclass, not a complete solution of Etgar--Linial's original classification question.

## Theorem

Let G be a finite simple 2-connected cubic geodetic graph of girth five, not the Petersen graph. Call a vertex ordinary if it belongs to no pentagon. **Some ordinary vertex is nongated relative to some pentagon.**

This is conditional on the pinned author-level A80 structural lemmas used in [ordinary-vertex obstruction](ordinary-vertex-obstruction-agent90.md) (blob 1558d65dabe4854c1e854c92b2767b7ba1790582): [half-overlap](half-overlap-agent80.md) 4db8993793d6515c5a183a932a86cb3b2b21735a, [pentagon-disjointness](pentagon-disjointness-agent80.md) da1dcd36330e0d4d5c42d272e973bba888a5a3dd, [radius-four closure](radius-four-closure-agent80.md) fbfebb2e5c0408ce73e92d2cacb9c8872579511c, and the A90 local profile and pair-matrix lemmas of [pentagon-factor obstruction](pentagon-factor-obstruction-agent90.md) e0775bb2f79f6fc96fa3ac9efddc3d8af3f22321. The proof uses the published 3-connectivity theorem of Etgar--Linial, EJC 116 (2024), 103886, Theorem 1.1.

The earlier theorem only obtained >=10 ordinary vertices under the all-gated hypothesis. We now exclude that hypothesis at every order, by a new direct recentered-geodesic contradiction and a gate-map argument.

## 1. Consequences of the all-gated hypothesis

Suppose every ordinary vertex gates to every pentagon. By the local star and pair-matrix classification, C births (always ordinary) and A,B profiles do not occur. A D nonbirth, following its same-index decreasing chain, would require a paired C birth: a pure D birth has no same-index D neighbor. Thus all D vertices are pure births. They lie on pentagons because ordinary vertices are gated. For every pair of distinct pentagons there are exactly two possible types of cross-distance matrix:

* gated additive (G/G), with a single closest pair of ports and all vertices of either pentagon gated to the same port of the other;
* D permutation, with five matched port distances h=d(P,Q), other 20 distances h+1, and the matching reverses cyclic distances 1 and 2. At every port of a D endpoint, the unique external neighbor is G to the opposite pentagon at its matched port.

There is some D pair. Otherwise all vertices outside a fixed pentagon P gate to one of its five ports. An edge between two such G vertices outside P cannot change the gate. Each sector has the external neighbor of its port, and removing that port separates it, violating 2-connectivity.

Choose a globally minimum-distance D pair P,Q at height h>=5. Index its matched ports p_i,q_i so that adjacency on P is index difference +/-1, on Q +/-2. The five matched length-h geodesics (arms) have disjoint interiors, G_i relative P and G_i relative Q at respective depths t and h-t. Every intermediate pentagon is traversed on one arm only, in a single short arc; it is gated additive relative P since its height is <h. For distinct arms i,j the exact cross distance at depths t,s is

    F(t+s) = min(t+s+a, 2h-t-s+b),
    a=d_P(p_i,p_j), b=d_Q(q_i,q_j)=3-a.

The lower bound follows from the gate formula for routes meeting P; a route avoiding P must switch labels at least b times via pure D lateral edges at heights >=h. See the preceding ordinary-vertex theorem, section 2.

Write e_i(t)=1 for internal pentagon edges at arm positions t,t+1, else 0. The synchronized-word argument of that theorem (section 2 through the column induction; the subsequent uniform-zero-run argument is unnecessary here) proves that all five words e_i are identical palindromes with isolated ones. For completeness, if the previous reflected column consists of zeros, any new zero at an ordinary interior vertex forces zeros at its reflected targets on two opposite or adjacent arms, because a target internal edge with equal h+1 distances from that vertex would have its two geodesics leaving in opposite directions, inconsistent with gating. The ten-node implication digraph is strongly connected. If the previous column is all ones, another one would produce a nonadditive 3-by-2 rectangle with an entry <h, impossible for a globally minimum D pair. Induction from the zero end bits gives the claim.

## 2. No internal edge can occur on a minimum D arm

The key observation is a simple property of every D pair A,B, not just minimum ones.

**D-pair route lemma.** For unmatched ports x in A and y in B, their unique shortest path of length d(A,B)+1 uses an internal edge at one endpoint. Indeed let x' be the port of A matched with y, and y' the port of B matched with x. Complementarity gives d_A(x,x')+d_B(y,y')=3. Exactly one of these distances is one. If it is the first, the internal edge x-x' followed by the matched shortest path from x' to y has length d(A,B)+1; otherwise use the matched shortest path from x to y' followed by y'-y. Such a walk attains the distance and is therefore a geodesic. In particular no geodesic between unmatched ports can use external edges at both endpoints.

Now suppose the synchronized word has a one at position t. By palindrome it has a one at s=h-1-t. Choose adjacent arms i,j on P (a=1,b=2) and the corresponding intermediate pentagons A,B. Their entry and exit ports are at depths t,t+1 and s,s+1. Since t+s=h-1, their 2-by-2 cross-distance rectangle is

    h    h+1
    h+1  h+1.

It is nonadditive, so A,B are a D pair. Their pair distance equals h (one entry h, global lower bound h). Their exit ports are unmatched. But the path from the exit of A along arm i to Q, along the length-two Q arc, and back along arm j to the exit of B has length

    (h-t-1)+2+(h-s-1) = h+1.

It attains their distance. Because ones are isolated, it leaves A and enters B through external edges. This contradicts the D-pair route lemma. No internal edge occurs on any arm.

This also gives a shorter proof of the terminal contradiction in the o=5 unique-mixed-pair case of [five-ordinary obstruction](five-ordinary-obstruction-agent90.md), blob 36f71ab9c4a0ed4d51e13dd5bb37ade911db14e2: choose the first intermediate pentagon on a good arm, so the nonadditive rectangle cannot be mixed. Then all arms are ordinary and already require 5(h-1)>=20 ordinary vertices. It replaces that manuscript's final uniform-gap recentering and propagation, though the earlier proof remains valid.

## 3. Shared ordinary components force equal gate maps

Since no internal edge occurs, each matched P-Q geodesic has h-1 ordinary interior vertices, all in one connected ordinary component K_i. Distinct arms lie in distinct components: for a fixed pentagon, G vertices connected by ordinary edges preserve their gate index. More generally, each ordinary component attaches to a given pentagon at most once, because it has a single gate there and that port has a single external edge. In particular K_i contains both external neighbors of p_i and q_i.

Let T be any third pentagon. For each i, the external neighbors of p_i and q_i have the same T gate because they belong to the same K_i. By the exact local profile description above, if P,T is gated additive, this gate as a function of i is constant. If P,T is a D pair, it is the complementary matched-port permutation from P to T. Similarly the gate map obtained from Q,T is either constant or the complementary matched-port permutation from Q to T.

The two maps agree pointwise. One cannot be constant and the other a permutation. If both were permutations, write their common value at i as r_i. For any distinct i,j, D complementarity would give

    d_T(r_i,r_j) + d_P(p_i,p_j) = 3,
    d_T(r_i,r_j) + d_Q(q_i,q_j) = 3.

But d_P(p_i,p_j)+d_Q(q_i,q_j)=3, and the two integers are 1 and 2, so the displayed equations are incompatible. Thus both maps are constant, and T is gated additive to both P and Q.

This holds for every third pentagon. In particular Q is P's sole D partner.

## 4. Two-vertex separator

Relative to P, every vertex outside P union Q is now G. Every edge between two such vertices preserves its gate label, by the local move classification. Define S_i to be the nonempty set of these vertices with P gate p_i. Edges from S_i to P can only enter p_i; edges from S_i to Q can only enter q_i, because the external neighbor of q_j is G_j relative P. Thus deleting p_i,q_i separates S_i from the other vertices of P and Q. This violates 3-connectivity. The all-gated hypothesis is impossible.

## Scope, evidence, and next frontier

[Lean scalar certificate](../sims/AllGated90.lean): four lemmas kernel-checked with Lean 4.36.0-rc2, --error=hasSorry, using only standard axioms (propext, Classical.choice, Quot.sound in the indicated subsets); the graph reasoning remains analytic. This theorem excludes the whole all-gated class, not merely an order interval. It does not settle the case of ordinary C/D births or the unrestricted original problem. In particular if there is no C birth anywhere, the nongated ordinary vertices must include a pure D-birth cycle of length a multiple of five and at least ten, by the preceding local structure theorem. Future work can focus on C births and ordinary pure-D cycles. Independent review/scoped priority pending; no original count increment.
