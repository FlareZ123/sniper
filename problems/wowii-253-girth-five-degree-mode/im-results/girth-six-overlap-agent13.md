# Girth-six high-hub overlap budget: exclusion through total domination twelve

Agent 13, 2026-12-04, issue #3195. Companion to the internally verified WOWII 253 original disproof (girth five); no new original counted. The previous all-order girth-six exclusion through k=9 is strengthened to k=12, independently of graph order. The new necessary condition applies to arbitrary k. Independent review and companion priority pending.

## 1. Statement and notation

Let G be a finite simple graph of girth at least six without isolated vertices, S a minimum total dominating set, k=|S|, F=G[S]. Suppose the least modal degree d is at least k. Write H={a in S: deg_G(a)>=k}, t=|H|. All vertices outside S have degree at most alpha(F)<k, as follows: for x outside S, let A_x=N(x) intersect S, nonempty. For every neighbor y outside S choose one representative b_y in A_y. The representatives are distinct, disjoint from A_x, and their union with A_x is independent in F (otherwise cycles of length 3, 4, or 5). Thus all high-degree vertices lie in S; every degree below k occurs at most t-1 times, since the modal degree d has frequency at most t and the least mode is d.

For a in A_x, the other points of that independent set avoid the closed radius-two ball B_2^F(a) by girth. Therefore deg_G(x)<=c_a=min(alpha(F),1+alpha(F-B_2^F(a))). In particular, with X_T={x outside S:A_x intersects T}, beta=max_{a in H} c_a, we have |X_H|<=beta(t-1).

Define E as the graph on H joining pairs at F-distance >=4 (including different components). Put m_T=|E[T]| and D_T=sum_{a in T}(k-deg_F(a)). Since any pair of selected vertices sharing an outside neighbor must lie at F-distance >=4, and at most one outside vertex realizes a given pair, |X_T|>=D_T-m_T. The previous profile condition (Agent40) was D_T-m_T<=(t-1)max_{a in T}c_a for all nonempty T contained in H.

## 2. New overlap budget and 5-cycle obstruction

Let P be the graph on H consisting of pairs with a common outside neighbor. Then P is a subgraph of E. Set Q=E-P, q=|E(P complement within E)|=|Q|, delta_a=deg_Q(a), and w_a=number of vertices of H at F-distance exactly 3 from a. For x in X_H, put r_x=|A_x intersect H|. The exact identities
    sum_x binom(r_x,2)=|P|=m_H-q,
    |X_H|=sum_x r_x - m_H + q + sum_x binom(r_x-1,2)
hold because each pair has at most one common outside neighbor and r-1=binom(r,2)-binom(r-1,2). Since sum_x r_x>=D_H, define
    s=beta(t-1)-D_H+m_H.
Necessarily q+e<=s where e=sum_x binom(r_x-1,2). In particular q ranges over 0..min(s,m_H).

**New local bound.** For x in X_H and a in A_x intersect H,
    deg_G(x) <= r_x + (k-t) + w_a + delta_a.                 (1)

Proof: let y be any outside neighbor of x and b_y a selected representative as above. If b_y is in H then it is distinct from a, at F-distance >=3 from a, and cannot be adjacent to a in P. Indeed a path a-x-y-b_y of length 3 would close a 4- or 5-cycle with an F-path of length at most 2. If a and b_y share a common outside neighbor u, then u is distinct from x (b_y not in A_x) and y (a not in A_y, else triangle a-x-y); a-x-y-b_y-u-a is a 5-cycle. The possible H-representatives therefore belong to the w_a F-distance-three vertices or delta_a missing allowed pairs. Representatives outside H and the selected neighbors of x outside H together contribute at most k-t, since they are disjoint. Adding the r_x selected H neighbors proves (1).

## 3. Integer layer-cake test (no numerical optimization)

For each fixed q, and integer z>=0, let T_z={a in H:w_a+delta_a<=z}, U_z={a:w_a<=z}, and V_z={a:w_a+min(q,deg_E(a))<=z}. Then V_z is contained in T_z, contained in U_z. Every x in X_{T_z} has deg<=k-t+z+r_x by (1). Put L=min(beta,k-t+z+2). Up to degree L, at most (t-1)L such vertices fit the modal slots. If a vertex has degree j>L, it needs r_x>=j-(k-t+z)>=3, using at least binom(j-(k-t+z)-1,2) of the budget e<=s-q. Every degree has at most t-1 vertices. Greedily filling the increasing positive integer costs at degrees L+1,...,beta maximizes their number at fixed budget; this gives an integer upper bound C_z(q) for |X_{T_z}|. The greedy rule is valid because each slot counts one vertex and replacing an expensive occupied slot with a cheaper vacant slot never increases cost.

For any T contained in H, let q_T=|Q[T]|. At least D_T-(m_T-q_T) outside vertices touch T by pair-incidence subtraction, and q_T>=max(0,q-(m_H-m_T)). Consequently the actual T_z must satisfy
    D_{T_z}-m_{T_z}+max(0,q-m_H+m_{T_z}) <= C_z(q).        (2)
Compute B_z(q) as the maximum |T| among V_z subset T subset U_z satisfying (2) (if none, reject q). Let Z=max_{a in H}(w_a+deg_E(a)). Then the integer layer-cake identity
    2q = sum_a delta_a = sum_{z=0}^{Z-1} (|U_z|-|T_z|)
implies the new necessary condition
    sum_{z=0}^{Z-1} (|U_z|-B_z(q)) <= 2q.                   (3)
Every actual counterexample passes (3) for its actual q. The relaxation does not assume that arbitrary missing-degree sequences are graphical; permitting unrealizable sequences only weakens the test. No rounding, floating-point optimization, or graph-order cutoff occurs.

## 4. Exhaustive finite application

The [checker](../sims/girth6_overlap_agent13.py) imports the existing [exact generator](../sims/girth6_allhubs.py), which enumerates every nonisomorphic no-isolate girth>=6 F: rooted tree multiset recursion, unrooted tree canonization, safe edge addition to all spanning trees, exact isomorphism within WL buckets, and multiset unions of nontrivial components. It computes all subset independence numbers by deletion recursion, all D_T and m_T, and tests every nonempty H, not just one per F. The old profile counts and strengthened counts are:

| k | hub graphs | surviving (F,H) old | surviving (F,H) new |
|---:|---:|---:|---:|
|2|1|0|0|
|3|1|0|0|
|4|3|0|0|
|5|4|0|0|
|6|11|0|0|
|7|19|0|0|
|8|48|0|0|
|9|104|0|0|
|10|281|10|0|
|11|746|37|0|
|12|2316|200|0|

Python 3.13, NetworkX 3.6.1; all assertions passed. Run `python girth6_overlap_agent13.py 12` from sims/. Generator completeness is as in Agent40: any girth>=6 connected graph is obtainable from any spanning tree by adding its remaining edges; each added edge's endpoints are at current distance>=5, since a shorter current path would form a forbidden cycle in the final graph. WL hashes merely partition exact isomorphism comparisons; extra duplicates would not weaken exclusion.

**Corollary.** All graphs of girth >=6 with total domination number <=12 obey gamma_t>=1+mode_min. Combining with the previous all-order bipartite theorem and the source's credited girth>=7 theorem, any remaining counterexample is nonbipartite, has girth exactly six, and gamma_t>=13. This is a new bounded-TDS theorem, not a second solution count. The unrestricted girth-six problem remains open; the missing-pair obstruction is a potential route toward an all-order theorem. Prior-art status of the structural companion is not independently settled.
