# Small good-pentagon cuts and exclusion of six-ordinary nonbirths

Agent 90, 2026-12-10, Issue #4131. New conditional structural theorem and exclusion of one entire remaining six-ordinary-vertex case. Not a complete solution of Etgar--Linial's original question.

## Hypotheses and statement

As in [all-gated exclusion](all-gated-exclusion-agent90.md), blob c55d8897cba1fc32cbb7d09ef733dc026e44d81c, work with a finite simple 2-connected cubic geodetic graph G of girth five other than Petersen. Use the same pinned A80 half-overlap, pentagon-disjointness and radius-four gating results (4db8993793d6515c5a183a932a86cb3b2b21735a, da1dcd36330e0d4d5c42d272e973bba888a5a3dd, fbfebb2e5c0408ce73e92d2cacb9c8872579511c), A90 local profile/pair-matrix and ordinary-vertex results (e0775bb2f79f6fc96fa3ac9efddc3d8af3f22321, 1558d65dabe4854c1e854c92b2767b7ba1790582), and published 3-connectivity (Etgar--Linial Theorem 1.1).

Call a pentagon good if every ordinary vertex gates to it. Then relative to a good pentagon, all exterior vertices are G or pure D births, and the latter lie on D-paired pentagons.

**Cut lemma.** Let B be a nonempty proper connected induced subgraph consisting of a union of good pentagons, with connected complement A, and at most four edges between B and A. Then the set L of vertices of A incident with the cut induces a connected subgraph.

**Six-ordinary theorem.** If the total number o of ordinary vertices is six, no D nonbirth occurs relative to any pentagon. Combined with the preceding all-gated exclusion, at o=6 there must be C births, and all D vertices are pure or paired births. In particular every C is a member of an ordinary C-D-D-C path or a mixed-pair corner partner. The path/mixed cases at six remain open.

## 1. Good-pentagon cut lemma

Fix a pentagon T in B. If another pentagon S in A were a D partner of T, its five matched shortest paths of length d(T,S) would be internally vertex-disjoint. Indeed along a matched path the distance from T increases by one at every step (a shorter path to T would shorten d(T,S)). An intermediate pure D birth relative T has one lower G neighbor and two lateral D neighbors, so it cannot be intermediate on such an increasing path. All interiors are therefore G, with their gate the matched starting port of T; different arms have different gates and cannot meet. The five paths must cross the cut using five distinct edges, contradiction. Thus every pentagon in A is gated additive to T. All ordinary vertices are gated relative T by goodness. Every vertex of A is G relative T, and since A is connected, their T gate is a single common port t_T (G adjacency preserves gate).

This holds for every pentagon T in B. For each vertex v of T, and every outside vertex z in A,

    d(v,z) = d_T(v,t_T) + d(t_T,z).

If v is not t_T, its internal neighbor toward t_T decreases all outside-target distances by one. If v=t_T, both internal neighbors increase all these distances, so its unique external neighbor must decrease every one by one (take the first step of a shortest path). Thus every vertex v of B has a common descending neighbor for the full distance vector to A.

Starting at v, repeatedly take this neighbor until reaching A. The process terminates because the distance to any fixed outside target strictly decreases. Its first outside vertex is some x in L, after k steps. For every z in A, simultaneous descent gives

    d(v,z)=k+d(x,z).

In particular d(v,x)=k, and x is the unique nearest outside vertex. Denote it exit(v). Every x in L is realized by a vertex of B adjacent to x, since the first step for that target must decrease distance 1 to 0.

If v,w are adjacent in B and have exit labels x,y at depths a,b, the distance identities evaluated at x and y give

    a+d(x,y) <= b+1,
    b+d(x,y) <= a+1.

Adding gives d(x,y)<=1. Thus adjacent B vertices have identical or adjacent exit labels. Since B is connected and every label in L occurs, L induces a connected subgraph. This proves the cut lemma. In particular an independent outside boundary of size >=2 is impossible under the stated assumptions.

## 2. Saturation of six ordinary vertices by a nonbirth component

Suppose o=6 and some pentagon P has a D nonbirth. Recall the local same-index D component of the preceding ordinary-vertex theorem: a paired D birth has one downward G neighbor, its unique lateral C partner, and one same-index D neighbor; a nonbirth has three same-index D neighbors including a downward one. Pure D cycles are separate, and paired D births lying on pentagons belong to isolated two-corner components of mixed pairs.

By 3-connectivity a same-index component containing a nonbirth has at least three paired D leaves, all ordinary, with distinct ordinary C partners. At o=6 equality is forced. Write the three leaves L_1,L_2,L_3 and their partners C_1,C_2,C_3. These exhaust all ordinary vertices; no nonbirth itself is ordinary. Each L_i has one G downward neighbor and one neighbor in the nonbirth interior, both pentagon vertices. The latter cannot be another leaf since two adjacent leaves would constitute a separate component. Each C_i has two G downward neighbors, both pentagon vertices. Hence the ordinary-induced graph is exactly the three independent edges L_i-C_i.

In particular no mixed pair can occur anywhere (a mixed pair needs four independent ordinary vertices, while this matching has independence number three). No pure D ordinary cycle is possible (length >=10). Any pentagon R having a nongated ordinary vertex must therefore have a C birth and a same-index nonbirth component. Indeed a D nonbirth already requires paired C births; a paired D ordinary birth has a C partner; and if all D vertices were births, every ordinary C would require an ordinary C-D-D-C path, impossible in the matching. For every such bad R, all six ordinary vertices are again its three D leaves and three C partners, hence none gates to R.

## 3. Exactly two pentagon-only components, with cuts of sizes nine and three

Delete all six ordinary vertices and let A be the connected component of the remaining pentagon-only graph containing P. Every G vertex relative P is in A: its unique descending path to the gate in P remains G at each step (all five target distances descend together, preserving its winning gate), and there are no G ordinary vertices. This path therefore stays in the pentagon-only graph.

A pentagon outside A cannot have a G vertex relative P. By the exact cross-matrix classification (no mixed, no C or A rows), it must be a D permutation or an additive D nonbirth pentagon. A D permutation has G downward external neighbors at every port; these neighbors are pentagon vertices in A, impossible across two pentagon-only components. Thus every outside pentagon consists of D nonbirths. There is only one nonbirth component relative P, since another would require another three ordinary paired leaves and partners. Its nonbirth interior is connected (removing its degree-one paired leaves preserves connectedness), consists entirely of pentagon vertices, and has no edge to other pentagon vertices outside that component. It is consequently exactly one further pentagon-only component B, containing all pentagons outside A.

The only B-A-or-ordinary edges are its three edges to L_1,L_2,L_3. All nine other ordinary-to-pentagon edges (one G edge per L_i, two per C_i) meet A. Thus there are precisely two pentagon-only components A,B, whose cut sizes toward the ordinary vertices are respectively nine and three. The outside of B (A together with all six ordinary vertices) is connected.

The same argument applies to every bad pentagon R, using its nonbirth component from section 2. Its own pentagon-only component must have nine boundary edges, the other three. Therefore every bad R lies in A, and all pentagons of B are good.

## 4. Contradiction

Apply the cut lemma to B. It is a connected proper union of good pentagons, its complement is connected, and it has three cut edges. Its outside boundary is precisely the independent three vertices L_1,L_2,L_3 (they belong to different ordinary matching edges). This contradicts the required connectivity of the boundary. Hence o=6 cannot have a D nonbirth.

At o=6 pure ordinary D cycles are still excluded by their minimum length ten. If no C birth existed, all ordinary vertices would be gated to every pentagon, contrary to the new all-gated theorem. Therefore the only remaining nongated structures at this budget are ordinary C-D-D-C paths and mixed-pentagon corner partners; no D nonbirth case remains.

## Evidence and scope

[Lean scalar checks](../sims/GoodPatch90.lean), Lean 4.36.0-rc2 with --error=hasSorry: three kernel lemmas PASS, standard axioms only. They check the adjacent exit-label metric inequality and the exact six-vertex boundary arithmetic, not the full graph argument. The cut lemma holds for arbitrary graph order under the stated structural and goodness hypotheses; the six-ordinary corollary uses exact saturation of the nonbirth resource bound. Independent review/scoped priority pending. No original-problem count increment.
