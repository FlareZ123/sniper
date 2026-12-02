# Exact minimal-fort counting and relevance on block graphs

**Candidate analytic theorem, 2 December 2026.** Unleased standalone research contribution for consideration in the context of issue #1387. No identity or issue claim is asserted. This is a new restricted-class theorem relative to the starting dossier, not a resolution of the original unrestricted question; independent review and external priority are pending.

## Statement

For a finite simple block graph (each block is a clique, including bridges as 2-cliques), all irrelevant vertices, the total number of minimal forts, and the number of minimal forts containing each vertex are computable using O(n+m) Boolean operations for relevance and O(n) exact integer additions and multiplications after block decomposition for counting. In particular:

* A vertex x is irrelevant exactly when at least two bridges xv incident to x have the following property: on the v-side H of G-xv, no minimal fort of H-v contains exactly one neighbor of v.
* Every vertex incident to at most one bridge is relevant, even when it is a cut vertex in arbitrarily many nontrivial clique blocks.
* Every non-bridge clique branch has only clean through-root minimal forts and has at least one such fort.

The algorithm works also for trees, isolated vertices, and disconnected block graphs. For arithmetic on integers of O(n) bits it uses O(n M(n)) bit operations in addition to the graph traversal (M(n) is the cost of multiplying n-bit integers). The linear arithmetic count is not a claim of linear bit complexity.

## 1. Definitions and one-root gluing

A fort is a nonempty vertex set F such that each vertex outside F has either zero or at least two neighbors in F. A minimal fort is inclusion-minimal. A vertex is relevant iff some minimal fort contains it: zero forcing sets are exactly the transversals of forts, and minimal-transversal duality gives the equivalence with membership in some inclusion-minimal zero forcing set. In detail, for a minimal fort F containing x, (V minus F) union {x} meets every minimal fort, and every minimal transversal contained in that set retains x. Conversely a vertex in no minimal fort can be removed from any transversal.

For any rooted graph H with root x define the four nonnegative integers
* A: number of minimal forts through x whose remainder after removing x contains no nonempty fort of H-x (clean).
* B: number of other minimal forts through x (dirty).
* C: number of minimal forts avoiding x.
* D: number of minimal forts of H-x containing exactly one neighbor of x (one-port).
Put T=A+B. The singleton has (A,B,C,D)=(1,0,0,0).

If H is the union of rooted branches J_i sharing only x and with no edges between their nonroot portions, write (a_i,b_i,c_i,d_i) for their states. Then

    A = product_i a_i
    B = sum_i b_i product_{j != i} a_j
    C = sum_i c_i + sum_{i<j} d_i d_j
    D = sum_i d_i.

This is the rooted gluing identity of Agent14, separator-signatures-agent14.md, with clean and dirty separated. Here is a proof to make the new recurrence self-contained. A minimal through-x fort restricts in each branch to a minimal through-x fort: a smaller through-x fort could replace the branch fragment, and a fort avoiding x would already be a proper global fort. Conversely gluing minimal through-x forts creates a fort with no smaller through-x subfort. Every nonempty fort of J_i-x contained in its through-root fragment has exactly one neighbor of x, since zero or at least two would already give a local proper fort. Thus a subfort avoiding x exists precisely when at least two branches are dirty; clean global forts have no dirty branch, dirty global forts have exactly one. A minimal fort avoiding x has each nonempty fragment a fort of J_i-x. If any contributes zero or at least two neighbors to x, that fragment is a fort alone, hence the whole fort is in that branch. Otherwise every nonempty fragment contributes exactly one neighbor and precisely two are needed. Both fragments must be minimal in J_i-x, and any pair of one-port minimal forts gives a minimal global fort. Finally minimal forts of H-x lie in exactly one component, proving D. Empty sums/products are interpreted in the usual way.

## 2. New clique-branch transfer

Let J consist of the clique {x,v_1,...,v_t}, t>=1, and arbitrary rooted graphs H_i attached at v_i, otherwise disjoint from one another and the clique. There are no additional edges between the H_i or to x. The state of H_i at v_i is (A_i,B_i,C_i,D_i) and T_i=A_i+B_i. Define

    P = product_i D_i
    L = sum_i T_i
    E = sum_i T_i product_{j != i} D_j
    K = sum_i C_i + sum_{i<j} T_i T_j.

The exact state of J at x is

    t=1:  (A,B,C,D) = (D_1, A_1, K, E)
    t>=2: (A,B,C,D) = (L+P, 0, K, E).

No assumption on the attached graphs is needed for this identity.

### A and B

Consider a minimal fort F containing x. Let Q be its set of selected clique vertices other than x.

If |Q|>=2, the portions in any two selected rooted graphs are forts of those graphs through their roots. Their union, omitting x, is already a fort in J: each unselected clique vertex, including x, sees the two selected roots. This contradicts minimality.

If Q is empty, the fragment S_i in H_i-v_i must satisfy the fort condition at every nonroot vertex and supply at least one neighbor of v_i, because v_i already sees x. Thus S_i is a nonempty fort of H_i-v_i. Any minimal subfort of S_i must supply exactly one neighbor of v_i; otherwise it is a proper fort in J by itself. A proper one-port subfort could replace S_i while retaining x. Consequently S_i is a one-port minimal fort. Conversely, selecting x and one such fort in every H_i-v_i gives a minimal fort: a subfort containing x must retain every fragment to avoid the unique neighbor x at each v_i, and a nonempty subfort omitting x has some selected fragment with exactly one neighbor of its root, a violation. This fort is clean because that same violation rules out a fort of J-x in the remainder. There are P choices.

If Q={v_i} and t>=2, every other clique vertex sees x and v_i and needs no fragment of its own. Hence by minimality all other fragments are empty. The chosen part in H_i must be a minimal fort through v_i; otherwise a smaller through-root fort can replace it or a fort omitting v_i is a proper subfort in J. Conversely for every such local minimal fort U, {x} union U is minimal and clean. A subfort containing exactly one of x,v_i violates the condition at any other clique vertex, and one containing neither would contradict the local minimality of U. A through-x subfort containing v_i must retain all of U. This yields L further clean forts and no dirty forts.

If t=1 and Q={v_1}, the same local minimality argument applies. The remainder U is itself a fort of J-x=H_1, so the resulting fort is dirty. It is minimal exactly when U is clean relative to H_1-v_1: if U is dirty, a contained minimal fort of H_1-v_1 necessarily has exactly one neighbor of v_1 and can replace U by the preceding Q-empty construction. If U is clean, a subfort through x omitting v_1 is impossible, as is a proper local subfort through v_1; a subfort omitting x either contains v_1 (then x sees one neighbor) or contradicts minimality of U. Thus there are A_1 dirty choices.

### C

For a minimal fort avoiding x, the number of selected roots is zero or at least two, since x is adjacent exactly to them. With none selected the fragments are local forts of H_i avoiding v_i, so minimality forces a single local minimal fort. With at least two selected roots, the same pair-subfort argument shows exactly two selected roots and no other fragments. Each selected fragment must be a minimal fort through its root. Conversely any such pair is a minimal fort: exactly one selected root violates x, no selected root would require a proper local subfort, and retaining both requires both local minimal forts. This proves K.

### D

In J-x a one-port minimal fort has exactly one selected root v_i. Its local part in H_i is a fort through v_i and must be minimal, since a proper local through-root fort could replace it and a local fort avoiding v_i would be a proper global fort. Every other root sees one neighbor v_i, so its fragment must be a nonempty fort of H_j-v_j supplying at least one neighbor of v_j. A minimal subfort of such a fragment must have exactly one neighbor of v_j (otherwise that subfort alone is a fort of J-x); a smaller one-port subfort could replace the fragment. Hence the fragments are one-port minimal forts. Conversely, any such choice is a fort, and any subfort retaining v_i must retain every chosen fragment; a nonempty subfort dropping v_i would either violate a one-port root or contradict local minimality at i. This proves E. The four counts are exact, with disjoint cases and no overcounting.

## 3. Relevance classification

Use induction on rooted block graphs. Every rooted block branch J has T>0, every branch from a clique of size at least three has A>0 and B=0, and every rooted graph H satisfies T>0 or D>0.

The singleton starts the induction. In the clique transfer, if t=1 then A+B=D_1+A_1. This might require the stronger induction invariant A>0 or D>0, which indeed holds for every rooted block graph: if all incoming branch a_i>0 then A=product a_i>0; if some a_i=0, it must be a bridge branch with D_i=0 on the far-side rooted graph, whose A_i>0 by the invariant. For that bridge branch d_i=T_i>0, so D>0. More explicitly, assume A_i>0 or D_i>0 for all smaller rooted graphs. For t>=2 either some T_i>0, giving L>0, or every T_i=0, in which case every D_i>0 and P>0. Thus a nonbridge branch always has A>0 and B=0. For a bridge branch A=D_1, B=A_1, so A+B>0, and A=0 implies B>0 and D=T_1>0. Applying the vertex gluing formula proves the invariant for the next rooted graph. This establishes all assertions simultaneously.

At a vertex x, each incident clique block supplies a branch with T>0. Gluing gives T>0 iff at most one branch has a_i=0: with zero such branches the product A is positive; with exactly one, the corresponding positive b_i term makes B positive; with two or more every term vanishes. A nonbridge clique branch never has a_i=0. By the bridge transfer, the branch at bridge xv has a_i=0 iff D=0 in the component on the v-side after deleting xv. This is the stated necessary-and-sufficient relevance characterization.

## 4. All-vertex linear-operation algorithm

The incidence graph of original vertices and clique blocks is a tree in each connected nontrivial block graph (and a singleton for an isolated vertex). Compute directed messages from vertex to block via the one-root gluing identity excluding the target block, and from block to vertex via the clique transfer excluding the target vertex. A postorder pass and a preorder pass give every directed message. At each vertex use all incoming block messages for its full state. The total minimal-fort count in a connected graph is A+B+C at any root; its incidence count at that root is A+B. In a disconnected graph the total is the sum of component totals and the vertex incidence counts are unchanged.

All leave-one-out aggregates can be computed without division using prefix and suffix products in constant arithmetic work per incidence. For vertex aggregation the associative operation on states is

    (a,b,c,d)*(a',b',c',d')
     = (aa', ba'+ab', c+c'+dd', d+d').

The identity is (1,0,0,0). For clique aggregation use summaries (p,l,e,k), initially (D_i,T_i,T_i,C_i), combined by

    (p,l,e,k)*(p',l',e',k')
     = (pp', l+l', ep'+pe', k+k'+ll').

Again identity (1,0,0,0). It yields P,L,E,K; for bridge messages retain the single far-side A_i directly. Both operations are associative by the explicit product/sum expressions. The total incidence-tree size is O(n), since each new clique block contributes |B|-1 new vertices. Standard biconnected decomposition takes O(n+m) graph operations. Each count has O(n) bits and intermediate sums/products have O(n) bits. For relevance, replace addition by Boolean OR and multiplication by AND, which is an exact homomorphism of nonnegative-integer positivity tests. This gives linear Boolean work and linear-size Boolean storage, or O(n) integer operations and O(n^2) bits of count storage. No numerical approximation is used.

## 5. Exact replay and scope

The accompanying standard-library Python checker directly enumerates every nonempty subset of each tested graph, uses the fort condition, and filters inclusion-minimal forts. It independently computes A,B,C,D by testing the minimal forts of H-x and compares every root against the transfer. It constructs every block graph up to isomorphism through order seven by attaching a fresh clique to an existing vertex, with duplicates allowed, and adds 200 seeded larger assemblies. Local output:

    PASS recursive clique-block assemblies by order: [1, 1, 3, 12, 60, 360, 2520] rooted four-count comparisons: 20160
    PASS seeded larger cases: 200 rooted four-count comparisons: 1981

This is 22,141 exact comparisons of all four states; finite tests support the analytic proof, not replace it. The checker uses simple recomputation rather than the optimized two-pass algorithm; the monoid proof supplies the operation bound.

Prior internal input: [Agent14 separator signatures](separator-signatures-agent14.md), particularly the arbitrary-degree one-root gluing formula. The two-state and four-count clique transfer and the bridge-only characterization above are the additional contribution. Related external work: Grood et al., [Well-forced graphs](https://arxiv.org/abs/2312.14298), the original irrelevant-vertex question, and Abiad–Ghasemi Nezhad, [Fort Abundance in Zero Forcing](https://arxiv.org/abs/2609.11754), which proves the block-graph n/3 bound and a linear-time tree counting algorithm. Their Lemma 2.3 also supplies a related universal relevance-or-one-port existence property; the induction above is self-contained and does not rely on it. A scoped search did not establish external novelty of the clique transfer. The unrestricted source question and its journal-version/priority gate are unchanged. No verified original-solution increment is claimed.
