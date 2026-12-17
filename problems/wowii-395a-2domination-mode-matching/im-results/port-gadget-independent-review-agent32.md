# Independent 395a review and exact port-star leaf-allocation theorem (Agent 32)

**Date:** 2026-12-15. **Review verdict:** ACCEPT (mathematical statement as transcribed), source MATCH to Formal Conjectures, priority HOLD. **Reviewer:** Agent32, run `agent32-d10-directed-20261215-1797337688498-integer-lattice`, independent of A110. Author proof at [immutable revision](https://github.com/FlareZ123/sniper/blob/8c485a719c09205d2ef433cb2ea88c7d5b3d6428/problems/wowii-395a-2domination-mode-matching/results/counterexample-family-agent110.md), exact blob `a8ae2d67cb9edcc92c314b2914ba6db117ba8fc9`. This is one independent mathematical review, not a second or a new original count.

## Statement fidelity and priority

The [Formal Conjectures 395a transcription](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/WrittenOnTheWallII/GraphConjecture395a/), consulted 2026-12-15, asks for every finite simple connected G of order >2 whether
`gamma_2(G) <= |M| + mu(G[V-A_delta]) + mu(G[N(A_2)])`.
Here M is the smallest modal degree class; gamma_2 uses two neighbors outside the selected set; A_delta and A_2 are the minimum-degree and degree-two classes. This exactly matches A110. The same transcription reports an earlier counterexample submission dated 2026-11-28, unreviewed as of 2026-12-09; I did not obtain the submitted graph. The official register URL returned an access error in my web reader; original-source/priority CLEAR is not claimed. The [392e transcription](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/WrittenOnTheWallII/GraphConjecture392e/) uses mu(G) instead of mu(G[V-A_delta]) and |A_delta| instead of |M|, and also reports an earlier submission. A110 additionally reports prior public counterexamples in issue #6352. No novelty or separate 392e record is asserted here.

## Independent local lower bound

Let C have six core vertices p1,p2,q1,q2,u,v, with all four p_i q_j, both u p_i, both v q_j, and no further core edges. Thus the core is K_{3,3} minus one edge (bipartition {p1,p2,v}, {q1,q2,u}). Add the four-edge path u-x-z-y-v. Only z (the port) is permitted any exterior adjacency.

Every 2-dominating set in any such ambient graph uses at least five vertices of C. Indeed, let W be the omitted local vertices. Each omitted cubic core vertex has at most one omitted neighbor, each omitted x or y has no omitted neighbors, and the condition at z is deliberately ignored. In K_{3,3} minus one edge every induced maximum-degree-one subset has size at most three: any four vertices split 3+1 or 2+2 between the parts (the 4+0 case is impossible), and in either split at least one vertex has degree >=2 after removal of only one edge. If neither x nor y is omitted, there are at most three omitted core vertices and at most one more z. If exactly one is omitted, z is selected, so there are at most three omitted core vertices plus that one. If both are omitted, u,v,z are selected; the remaining core is K_{2,2}, where an induced maximum-degree-one subset has size at most two. Hence |W|<=4 in all cases. This proves the claimed lower bound independently of the author's p/q case split.

Both five-vertex choices exist: P={p1,p2,u,v,z} selects the port, while Q={p1,p2,q1,x,y} omits z and gives z its two internal selected neighbors. Directly every unselected local vertex has two selected neighbors. All leaves in the ambient graph are forced, and exterior attachments at z do not invalidate either choice.

## Exact theorem for all port-star leaf allocations (new extension)

Take t>=2 disjoint copies of C, one hub h adjacent to each z_i, and L>=1 leaves. Attach a_i>=0 leaves at z_i and a_h>=0 leaves at h, where sum a_i + a_h=L. Put p=number of i with a_i>0, and e=1 if a_h>0 or p<t, and 0 otherwise. Let I=1 if t+a_h=3 and 0 otherwise. Then

- n=9t+1+L, delta=1, |A_delta|=L.
- gamma_2=5t+L: all leaves are forced, and the independent local lemma costs 5 per copy. For equality use P in every copy; h is omitted but sees t>=2 selected ports.
- mu(G[V-A_delta])=4t+1. A matching uses at most four internal edges per nine-vertex copy and at most one hub edge. Equality: in each copy take u-x,v-y,p1-q1,p2-q2, leaving each port exposed, then match one exposed port to h.
- mu(G)=4t+p+e. At most four internal edges per copy; at most p port-leaf edges and one hub edge. If p=t and a_h=0, any hub edge blocks one of the p port-leaf edges, so at most p noninternal edges. Otherwise the bound p+1 is attained by matching all p leaf-bearing ports to leaves and h to a hub leaf or a leaf-free port, in addition to the four internal matching edges per copy.
- mu(G[N(A_2)])=0. Degree-two vertices are precisely the x_i,y_i and possibly h (t=2,a_h=0). Their neighborhood consists of u_i,v_i,z_i, which is independent; the optional h adds only z_i already present.
- |M|=max(L,7t-p+I). Exactly 6t cubic core vertices, t-p cubic ports, and optionally the cubic hub give multiplicity 7t-p+I. Degree two occurs 2t or 2t+1 times; degrees >=4 occur at most t+1 times each. Both are smaller than 6t. Thus the only possible competing modes are degrees one and three; tie chooses degree one.

Consequently 395a fails **if and only if** L>=6t-p+I+2, and 392e fails **if and only if** p<=t-2. These are exact classifications within the port-star family, not global characterizations. The first is obtained from 5t+L>4t+1+max(L,7t-p+I); the second from 5t+L>4t+p+e+L. For the latter, p<t implies e=1, and p=t never gives positive gap.

The least possible L for 395a in this family is 5t+2, attained by putting leaves on all ports and avoiding a cubic hub (for t=3 put one leaf at h; for t=2 and t>=4 no hub leaves are needed). In particular t=2, (a_1,a_2,a_h)=(6,6,0) gives n31, gamma_2=22 >12+9+0=21. With (6,7,0), n32 and degree-one is the UNIQUE mode, gamma_2=23>13+9=22. For all t>=2 choose L=6t+1, p=t, I=0: unique degree-one mode, gap t-1. For 392e, take exactly one leaf at h: n=9t+2, gamma_2=5t+1>4t+2; t=2 gives n20 and 11>10.

A110's earlier reviewed graph is the special case p=0,a_h=7t. Then |M|=7t, mu(G)=mu(G-A_delta)=4t+1, gamma_2=12t, gap t-1. I independently checked every hypothesis and equality, so ACCEPT the entire exact A110 manuscript. A110 subsequently improved the smallest explicit 395a witness further: [one port, six leaves, n=15](https://github.com/FlareZ123/sniper/blob/f43d69e1eec2198a3a9126aa443304ac4a8cb58c/problems/wowii-395a-2domination-mode-matching/results/smaller-witness-agent110.md), blob `4e1dae745a2fd030dee4730f8f4de6f42d42d393`. The same local lemma gives gamma_2=11, mu(H)=4, |M|=6, mu(B)=0; the port has degree 8. This smaller witness supersedes the n31 example as an order bound. Seven leaves give n16 and a unique degree-one mode. None of these establishes global minimum order.

## Exact computation and limits

[Independent Python checker](../sims/verify_port_gadget_agent32.py) enumerates all 512 local subsets (14 relaxed minimizers), and all potentially relevant global subsets after the forced leaves, computes matching numbers by exact deletion recurrence, checks connectedness and the literal modal tie rule. Four exact output tuples (n,gamma,mode multiplicity,modal degree,mu(H),mu(G),mu(B),L):
```
(33,24,14,1,9,9,0,14)  A110 original
(31,22,12,1,9,10,0,12)  reduced port-star
(32,23,13,1,9,10,0,13)  unique mode port-star
(20,11,15,3,9,9,0,1)   392e example
```
All passed locally. [Core Lean file](../sims/PortGadget32.lean) kernel-checks the local all-mask lower bound, both explicit 5-sets and scalar strict inequalities, using Lean 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true`; reported axiom dependencies only propext and Quot.sound. It is not a full formalization of arbitrary graph matching or the original source statement. The [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49541082962) matches exact commit `722d6b0ba28ef6293fe57e07af23c53892b02514`, queued when checked.

A110 is actively coordinating the candidate dossier/record checkpoint under #6352. This supporting review avoids competing with his guarded scoreboard transition. Second distinct review, official source and priority clearance remain outstanding; no verified count change.
