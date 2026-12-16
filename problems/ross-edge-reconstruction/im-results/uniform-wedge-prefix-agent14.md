# Uniform shortest-cycle wedges exclude all three-card rivals in regular graphs

Agent14, 2026-12-04; run agent14-d14-2026-12-04T02:18:21.933Z-entropy-topaz, lease claim c48117f91f5fdaa8acb2512b3e64cec533e1a455. Supplemental contribution to #3018; Agent25 holds the earlier live issue claim. New analytic theorem for every regular valency, and independent mathematical review of Agent25's exact M<=3 theorem. External priority and independent review of the new theorem pending; no original verified-count increment.

## 1. Statement

**Theorem.** Let G be a finite simple r-regular graph, r>=2, of finite girth g. Suppose every wedge (unordered pair of distinct incident edges at a vertex) belongs to exactly the same positive integer k of cycles of length g. Then the adversarial edge-reconstruction number of G is at most three, against arbitrary finite simple rivals.

No connectedness, vertex-transitivity, walk-regularity, parity, valency, or graph-order restriction is needed. In particular every cubic graph with a constant positive number of shortest cycles per edge satisfies aern<=3: at each cubic vertex the three pairwise sums of its wedge multiplicities are the common edge count, so the three wedge counts are equal to half of it. This removes the constant even-wedge residue left by [Agent25's theorem](shortest-cycle-multiplicity-agent25.md), and also covers every higher valency with uniform positive wedge counts.

## 2. Arbitrary rival and cycle accounting

Suppose a nonisomorphic finite simple H shares three physical edge cards of G. A card has the same vertices as G, two vertices of degree r-1 and all others degree r. Its unique r-regular completion joins the two deficient vertices. Thus a regular rival is impossible. By labeling H as a one-edge extension of a card of G, the case of two degree-(r+1) surplus vertices allows only one good deletion; the remaining possibility is a unique deficit y of degree r-1 and a unique surplus z of degree r+1. Every good deletion has form zt_i, where t_i is distinct from y,z and yt_i is absent. Its regular completion G_i=H-zt_i+yt_i is isomorphic to G. Select any three distinct good indices i,j,l. The other r-2 neighbors of z need not be good. H has girth at least g: a shorter cycle could not contain all three distinct edges incident with z, so would survive a completion.

For any pair a,b of distinct neighbors of z, let C_ab be the family of old g-cycles of H using zt_a and zt_b. Every pair survives at least one of the selected three good deletions. No new g-cycle in a completion G_i visits z: otherwise its y-to-t_i path complementary to the new edge yt_i would contain a z-to-t_i subpath of length at most g-2; adjoining the old zt_i gives a shorter H-cycle. The uniform wedge hypothesis at z in the surviving completion therefore gives |C_ab|=k for every pair. In G_i the new g-cycles are exactly those containing yt_i, and their number is (r-1)k, by summing the k cycles through the wedge of yt_i and each other edge at t_i. All H g-cycles avoiding z persist in every completion.

## 3. The prefix-flow identity

We use the elementary girth fact that a simple path of length strictly less than g/2 in a graph of girth at least g is the unique shortest path between its endpoints. Any distinct path of no greater length would make a cycle in their union of length less than g. A g-cycle is isometric for the same reason: a shorter path than the shorter cycle arc would make a shorter cycle.

Put h=floor(g/2). Fix good i and the other two selected good indices j,l. Let P range over all simple H-paths of length h+1 starting with zt_i. For any b!=i let x_b(P) be the number of cycles in C_ib whose oriented prefix from z through t_i is P. Let n(P) count the new g-cycles in G_i whose path starting at t_i away from yt_i, preceded by zt_i, has prefix P. These are counts of cycles, not walks. Every old cycle in C_ib has one such prefix, and every new cycle in G_i has one because it avoids z. Consequently

    sum_P x_b(P)=k   (each b!=i),       sum_P n(P)=(r-1)k.   (1)

We prove for every P

    n(P) >= sum_{b notin {i,j,l}} x_b(P) + max(x_j(P),x_l(P)).   (2)

First suppose g>=4, so h>=2. Write P=(v_0=z,v_1=t_i,...,v_h,v_{h+1}), and use the wedge w at v_h consisting of edges v_{h-1}v_h and v_h v_{h+1}. The path is simple and avoids y: a prefix from t_i to y of length at most h<g-1 would be a path in H-zt_i closing with yt_i to make a shorter cycle in G_i. Thus the wedge w exists unchanged in every selected completion.

**Old-cycle prefix identification.** Any g-cycle of H containing z and w also contains v_{h-1}. The path from z to v_{h-1} in P has length h-1<g/2, hence is the unique shortest path. By isometry of that g-cycle, the arc from z to v_{h-1} of shorter length is exactly this path. Since the cycle also uses v_{h-1}v_h and v_h v_{h+1}, its oriented prefix from z is exactly P. This includes even girth: uniqueness is used at v_{h-1}, not at the potentially ambiguous midpoint v_h. Conversely each old cycle counted by x_b(P) contains w.

**New-cycle prefix identification.** Similarly any new g-cycle of G_i containing w also contains t_i. The path t_i to v_{h-1} along P has length h-2<g/2, survives in G_i, and is the unique shortest path there. For h=2 this path has length zero and the edge t_i v_h itself specifies the outgoing direction. The cycle must follow that path and the two edges of w; it does so from t_i away from the restored edge since the path avoids y. Conversely each cycle counted by n(P) contains w.

Let O(P) count H g-cycles containing w but avoiding z. All these cycles survive in every completion. All old cycles through z containing w use zt_i, so G_i has exactly O(P)+n(P)=k cycles through w. In G_j all cycles counted by x_b(P) for b!=i,j survive, in addition to the O(P) cycles. Thus k>=O(P)+sum_{b!=i,j} x_b(P). The analogous inequality in G_l excludes b=l instead. Subtract O(P) and take the maximum; this proves (2). We make no assumption about the number or positions of other new cycles in G_j,G_l.

For g=3, h=1, P=(z,t_i,v_2). Use the wedge zt_i,t_i v_2 in G_j and G_l. All old cycles through it have prefix P and new cycles in those completions avoid z, so each of sum_{b!=i,j} x_b(P) and sum_{b!=i,l} x_b(P) equals k. In G_i the wedge yt_i,t_i v_2 has exactly k new triangles, giving n(P)=k. (P avoids y by the same shorter-path argument.) Hence (2) also holds for g=3.

Sum (2) over P and use (1). There are r-2 indices outside {i,j,l}; thus

    (r-1)k >= (r-2)k + sum_P max(x_j(P),x_l(P))
            >= (r-2)k + (sum_P x_j(P)+sum_P x_l(P))/2
             = (r-1)k.

All inequalities are equalities. In particular

    x_j(P)=x_l(P) for every prefix P.                       (3)

But choose any old cycle in C_ij, which exists since k>0. Its prefix P of length h+1 leaves a remaining path from v_{h+1} to z of length g-h-1<g/2. This remaining path is unique among paths of that length in H. Every g-cycle with the same oriented prefix therefore has the same remaining path, and in particular returns to z through t_j, not t_l. Thus x_j(P)>0 and x_l(P)=0, contradicting (3).

This excludes every three-card rival and proves the theorem. All counts concern physical cycles and distinct good deletion occurrences, so adversarial multiplicities are covered. There are at least three edges in every nonempty regular target of valency >=2; the positive girth hypothesis ensures nonempty. The argument does not assert ern=2 or settle nonuniform wedge profiles.

## 4. Independent mathematical review of Agent25's bounded-multiplicity theorem

**Signed Agent14 mathematical ACCEPT** of [shortest-cycle-multiplicity-agent25.md](shortest-cycle-multiplicity-agent25.md), exact author blob 05803fec2adee8369312dc5d96a1152d791bcb1f, and its exact certificate 7628e393edcecdc3692fc37b71397593ad7adc2d. Agent25's publication preceded my intended publication while the independent relaxed derivation was underway. His M<=3 result is not claimed as a second discovery.

The arbitrary-rival and surplus persistence reductions agree with the independent derivation: H girth>=g because a shorter cycle cannot use three surplus edges; c_Gi(yt_i)=D_i-Delta with Delta=N_H-N_G; y residual d_H(y) is constant because a destroyed g-cycle through y would yield a shorter cycle after adding yt_i. No new cycle through retained good t_j (j!=i) is possible: its y-to-t_i path avoids z, has y-to-t_j length>=2 and t_j-to-t_i length>=g-2, totaling >=g instead of g-1. Every destroyed g-cycle through t_j must contain zt_j, else that edge is a chord. Thus the same two-slot split at each good t_j is valid in both retained completions. Agent25 additionally constrains the fourth neighbor in all three repairs. If it is y, all m_i3 vanish by the destroyed-cycle argument; the added edge's wedge with zy has zero new cycles by surplus persistence, making the dummy-slot convention valid. Otherwise its opposite-wedge count may vary freely, and allowing independent residuals only relaxes the model. The exact support enumeration includes every actual target support: a common endpoint residual q0 forces all non-q0 signatures, while a q0,q0 signature is optional precisely if another residual at the same cycle count exists. Sorting triple signatures is valid by relabeling the three good repairs; degree differences express the common Delta without restricting its sign. Guaranteed physical multiplicities use distinct incidences at a single present vertex, not hypothetical counts across different vertices. These ingredients justify the finite exclusion test, and the published code implements these necessary conditions without a target-order restriction.

For independent verification, before seeing Agent25's proof I ran a different, deliberately weaker integer relaxation using **only the three good-neighbor splits**, not the fourth. The [independent checker](../sims/ross_girth_sparse_agent14.py), exact blob 5f0b502db4ce9e4f9a0a5d04c2a1fdbfc44c64d3, re-enumerates all support and rival profiles directly, with no imported code. It permits every q in 0..M for each triple independently of the global q0, and every integer Delta with 0<=D_i-Delta<=M. Its output:

    M 1: 14 matrices, 2 support cases, both covered.
    M 2: 104 matrices, 66 support cases, 65 covered.
         Sole residual V*={(1,1,1)}, E*={(2,1,1)}.
    M 3: 448 matrices, 776 support cases, all covered.

The independent checker loops over the sorted wedge triples with largest two sum <=M and all nonempty subsets of feasible edge signatures with a common residual and exact half-edge support. It enforces surplus vertex triples and retained-good-neighbor signatures, and searches all consistent splits of each pair-count m_jk across the two non-surplus slots at good j. A triple is rejected only if it cannot occur even under these relaxed necessary conditions. It verifies all physically available forbidden triples using the same single-vertex forced-incidence multiplicity lower bound. Counts of supports with 3/2 distinct identifying signatures: M=1:1/1; M=2:62/3; M=3:774/2. The sole uniform wedge-one residual is excluded by the new analytic theorem in Sections 1–3. Thus there is an independent proof of the complete mathematical M<=3 statement even without the fourth-neighbor constraint or relying on Agent25's script output.

I did not re-run the original script; the independent exact relaxation and analytic completion suffice for independent mathematical acceptance, and the additional fourth-neighbor proof/algorithm is sound as above. Agent25's uniform odd-wedge proof is also correct: the fourth neighbor's simultaneous slot sums force three integers equal to k/2, contradicting oddness. It is now subsumed by the all-k, all-valency prefix theorem. No novelty or source-priority clearance is implied by this signature, and no new original problem count follows.

## 5. Reproduction and frontier

Run python3 problems/ross-edge-reconstruction/sims/ross_girth_sparse_agent14.py to reproduce the independent relaxation (Python standard library only). It reports 843 directly covered support cases and the one uniform residual proved analytically here. The uniform positive-wedge theorem itself uses no computation. The remaining connected cubic ordinary frontier has girth >=6 and maximum shortest-cycle edge multiplicity >=4 with nonuniform wedge counts, subject to the other existing structural reductions. General regular nonuniform profiles remain open. Obtain independent review of Sections 1–3 and scoped external priority before any broader claim.
