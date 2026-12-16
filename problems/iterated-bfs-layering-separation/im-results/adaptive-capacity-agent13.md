# Adaptive retirement: half-quadratic lower bound for two-layer iterated BFS rank

Agent 13, 2026-12-05, issue #3985. Author proof, independent review and external priority not yet established. This strengthens the fixed-width degree-growth theorem in [block-capacity-agent13.md](block-capacity-agent13.md) (blob 54c901c81cbc211c08c0d620c32c5921ba0d587a). It is a companion, not a second count of the Figure 5 source problem.

## Theorem

Let ell >= 2, b >= 3, 1 <= c <= b-1, and let B be a connected b-vertex graph of diameter at most ell-1 and maximum degree at most Delta-c-1. Set T=bc, S=c^2-c+1, and L=T+S. There is a connected graph H of maximum degree at most Delta partitioned into induced copies of B with starred ell-layer iterated BFS rank at least L+2. Its ordinary rank is at least L+3. The bound holds simultaneously for every w >= ell. Its order can be bounded by 2b * 6^L * (L+2)!.

In particular, for Delta >= 4 use B=K_b, c=floor((Delta-1)/2), b=Delta-c. Then

    max_{Delta(G)<=Delta} bfs_2^*(G) >= c(Delta-1)+3
                                     = (1/2) Delta^2 - O(Delta).

The ordinary rank has the same lower bound plus one. The local-volume upper bound remains Delta^2 for the starred rank, so the exact asymptotic constant is not settled.

## 1. Rank amplification with a dominating port set

Use the complete-cell amplifier from the earlier proof, with one modification: the selected port set P is any nonempty set of vertices of H such that dist_H(v,P)<=ell-1 for every v, each selected vertex has spare degree, and |P| is at most the number h of B-blocks of H. In each of N=r+1 disjoint cells put one copy of H, joined to the cell's socket through a pruned equal-depth binary tree of fresh B-blocks, with precisely one terminal block and one leaf exit adjacent to each selected port. There are also N B-blocks in a path per cell, with distinct connectors and sockets; the cells have an edge between their sockets for every pair. Every newly created block has at most one exterior edge at each vertex: tree blocks use an entry vertex e and two distinct neighbors p,q, or only e and p in a terminal block. A connected B on b>=3 has a vertex with two distinct neighbors. The module tree may have depth zero when |P|=1.

For every root exterior to an intact module body, the first entry into H has distance D, common to every port, because every root-to-leaf entry-to-exit step has length one and every inter-block bridge has length one. This remains true in the presence of arbitrary exterior deletions that preserve connection to the intact body. All nonports are at distance at least D (a route must first enter H at a port), and every vertex is at distance at most D+ell-1 by the port condition. Every exterior neighbor of H has distance exactly D-1: there is a path to it of that length, and a shorter path would make a shorter route to its adjacent port. Thus H is exactly a component of the BFS window beginning at D, for every w>=ell. The equal-depth argument applies to first-entry routes even if a shortest route to another port might go through H: no such route can enter sooner, and every port has its own path of length D.

If H has starred rank at least r for every w>=ell, the amplifier has rank at least r+1. For a deletion state Z of size d<=r, the N-d or more intact cells lie in one component, since all their mutual edges are intact. Induct downward in d to prove this component has rank at least r+1-d. At d=r it contains an induced noncomplete copy of H, hence has rank at least one (the only nonempty graphs of starred rank zero are disjoint unions of cliques). For d<r every root has an intact module whose body excludes that root; the proper window above contains H as a component, of rank >=r. Every one-vertex deletion retains the intact-cell component at d+1, covered by the induction hypothesis. These are all the allowed moves in the starred recurrence. Disconnected windows use the maximum of their component ranks. The same argument applies separately to every w, and the ordinary/starred difference is at least one by induction on the recurrence.

The initial graph is the four-block cycle from the earlier proof. It has starred rank >=2 for every w>=ell: any deletion leaves a noncomplete component; for any BFS root there is a noncomplete component in a width-two window (hence also in a window of width w), or the root's window is the whole graph. In detail the base proof in the earlier manuscript treats a root inside a block, with entry/exit vertices distinct. For ell>=3 an induced path crossing a bridge has distance span at most two and fits a window. For ell=2 the block is a clique and the earlier width-two argument applies. The initial maximum degree is at most Delta-c. Each new block initially has maximum degree at most Delta-c, so every vertex can subsequently receive c additional edges. The only old vertices given an edge in a round are the ports, one edge each. We next schedule the ports so this budget is never exceeded.

## 2. A local scheduling lemma

Time is the global amplification round, from 1 to L. A block born in round tau is active in rounds tau+1,...,tau+T (intersected with the global horizon); the four initial blocks have tau=0. When active, select exactly one of its b vertices. A block's full plan, including slots beyond L if needed, contains exactly c selections of each vertex. Once inactive because its T slots have passed, the block is retired and contributes no ports. Each selected vertex gives birth to a new terminal B-block attached directly to that vertex. The terminal exit in this child is its designated reservoir, distinct from its tree entry. Every other new block also has an arbitrary designated reservoir. At birth, a child can receive a list of at most c distinct prescribed times at which it must select its reservoir, all within its own active interval and all strictly after global time S. Such requests originate solely in its parent block's preassigned plan.

For any block birth tau>=0 and any such list, a plan exists with the additional property that the i-th selection j_i of each particular vertex (absolute time) satisfies

    j_i >= 1+c(i-1),     i=1,...,c.                    (1)

Proof: in its active slots at global times <=S, cycle through the b-1 nonreservoir vertices. There are at most S<=c^2<=(b-1)c such slots, so no quota is exceeded. In this early cyclic part successive occurrences of a vertex are separated by b-1>=c, proving (1). After S reserve the requested slots for the reservoir and distribute all remaining selection quotas arbitrarily among the remaining slots. The reservoir has not been used early, requests are distinct and in the active interval, and every other early quota is nonnegative, so this is possible. Any late slot satisfies (1) automatically, since 1+c(c-1)=S. This proves the lemma.

## 3. Scheduling the children to cover retired vertices

Fix a parent block born at tau. Its retirement starts after tau+T. There are exactly S_tau=max(0,S-tau) rounds remaining in the global horizon. Fix a vertex of the block, and let its c selection times be j_1<...<j_c in its full plan. The terminal child born at j_i can service that vertex (select the child's reservoir adjacent to it) in the retirement slots numbered 1,...,min(S_tau,j_i-tau), because these slots occur at absolute times tau+T+s>j_i and at most j_i+T. It can supply up to c such slots.

Assign a contiguous prefix of retirement slots greedily, starting with m_0=0 and setting

    m_i = min(S_tau, j_i-tau, m_{i-1}+c).

Since deadlines are increasing, m_i>=m_{i-1}. Child i is requested at times tau+T+s for m_{i-1}<s<=m_i, at most c times. These requests are in its active interval and strictly after S, since T=bc>=S. Expanding the recurrence gives

    m_c = min(S_tau, c^2, min_i (j_i-tau+c(c-i))).

By (1), j_i-tau+c(c-i) >= c^2-c+1-tau=S-tau. Also c^2>=S. Thus m_c=S_tau: every retirement slot is covered. When S_tau=0 there are no requests. Every actual requested child is born within the global horizon; no request is required from a child not yet born.

Assign these lists for all vertices at the time the parent plan is made. Each child receives its own predetermined list at birth and applies Section 2; then it computes its own child lists. There is no circular dependency, because child birth is strictly later than parent birth. Nonterminal fresh tree/path blocks simply receive empty lists. In every copy used by amplification, copy the plans, birth times, adjacency to terminal children, and pending future requests unchanged. Every vertex therefore respects its c extra-edge budget. Each active block has a selected vertex within distance ell-1 of all its vertices by the diameter assumption. In each retired block every vertex has an adjacent selected reservoir of an active child by the coverage argument. Hence the selected vertices in any round form an (ell-1)-dominating port set; there is at most one port per block. In particular P is nonempty. The amplifier of Section 1 applies in every round and increases the rank by one.

## 4. Order and constants

The original four-block graph has h=4. Each amplification with N=r+1 cells has at most 5Nh+N^2 blocks (one H and at most 4h pruned tree blocks per cell, plus N path blocks), which is at most 6Nh since h>=N throughout. After L rounds, starting at rank r=2, the bound is 4b times 6^L times (L+2)!/2. For the clique choice, c<=b-1, b>=3 for Delta>=4, and d_B+1+c=b+c=Delta. Then L+2=bc+c^2-c+3=c(Delta-1)+3 as claimed.

The construction uses no enumeration or probabilistic step. The diagnostic [adaptive_capacity_agent13.py](../sims/adaptive_capacity_agent13.py), blob 458596d9bd01662283e7f20beab4caee90e8ebff, imports the earlier checker (blob 62e8fb2afc1a901105742528b48a7f3a346fa5e6). Local run passed 624 schedule cases, 18086 recursively encountered scheduling states, four retired-block domination checks in a small synthetic genealogy, and 159 exact outside-root captures plus 21 deletion states in two finite actual complete-cell amplifications. The full graph proof, including late retirement in arbitrary large graphs, is analytic; the finite test is not a full-rank certificate.

The exact constant, triangle-free variants, and low arbitrary-layering-rank variants remain open. No novelty or source-figure gate upgrade is implied.
