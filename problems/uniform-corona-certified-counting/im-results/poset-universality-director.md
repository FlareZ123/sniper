# Poset universality and exact approximation classification for uniform subdivided coronas

Director, 2026-12-09. Companion strengthening of [Agent 98's candidate](parsimonious-subcubic-agent98.md), frozen blob `8cf1530c5d770bfb398c226ed2200ed802507b1a`. Author-level all-order proof; independent review and scoped priority remain pending. No new original-problem count.

## Theorem

Let H be any finite simple bipartite graph, with specified shores A,B, and let G(H) attach exactly one leaf per base vertex and subdivide every edge once. Write C(H) for its number of minimum certified dominating sets. Then:

1. In polynomial time one can construct a finite poset P(H), with at most |V(H)| elements, whose upsets are in explicit bijection with the literal minimum certified dominating sets of G(H). Under the order specified below this is a distributive lattice isomorphism.
2. Conversely every finite poset P, given by a directed acyclic graph generating its order, has a **connected** finite simple bipartite realization H of degrees 2 or 3 for which the same family, with the specified order, is isomorphic to the upset lattice of P. The base has O(|P|+|arcs|+1) vertices and edges. In particular every finite distributive lattice occurs.
3. Consequently counting C on bipartite bases, including the connected degree-2/3 restriction, is AP-equivalent to #BIS (and is #P-complete under polynomial-time counting reductions). The approximate upper reduction is explicit. No FPRAS impossibility is asserted.

This strengthens the original p.12 uniform-case question (arXiv:2612.01611) in both the exact and approximate interpretations, and strengthens A98's already parsimonious #BIS-hardness to universal poset realization with connected base. The general correspondence of minimum cuts with posets, and the AP-equivalence of #Downsets and #BIS, are known; the claimed contribution is the specialized uniform-corona realization, exact family isomorphism and resulting classification, not those general theorems.

## 1. Tight-set and literal domination bridge

For X subset V(H), put f(X)=2|X|+|E(H-X)|. For any 2-matching M (an ordinary edge subset with d_M(v)<=2) and U=E(H) minus M, expand the endpoint contributions to obtain

    f(X)-|M| = sum_{v in X}(2-d_M(v))
                + #{M-edges with both ends in X}
                + #{U-edges with neither end in X}.

Thus X is tight iff (i) every selected vertex has M-degree 2, (ii) no M-edge has both ends selected, (iii) every U-edge has a selected end.

Here is the literal bridge, to avoid assuming an identification of minimum cuts with minimum certified sets. Denote the arm midpoint and leaf at v by a_v,l_v and the base-edge midpoint at e by b_e. In every certified dominating set D, each a_v is selected: otherwise the leaf must be selected by domination and has exactly one outside neighbor. Certification at a_v forces v and l_v both in D or both out. If neither endpoint of e is selected, domination requires b_e; if one endpoint is selected, certification forbids b_e. If both endpoints are selected, the optional b_e only increases cardinality. Hence |D|>=|V(H)|+f(D intersect V(H))>=|V(H)|+|M|.

For a tight X define Phi(X) to contain all arm midpoints, v and l_v for v in X, and exactly the b_e with neither endpoint in X. It dominates. All selected arm midpoints have zero or two outside neighbors, all selected leaves zero, and all selected edge midpoints two. Every selected base vertex has at least two distinct incident M-edges with unselected midpoints (indeed every incident edge midpoint is unselected), so is certified. Consequently when a tight X exists the minimum size is |V(H)|+|M|, and equality in the preceding lower bound shows the minimum sets are exactly Phi(X) for tight X, with inverse D -> D intersect V(H).

For bipartite H a maximum 2-matching is found by integral max flow in the network s->A (capacity 2), A->B (capacity 1 along H), B->t (capacity 2). A cut with source shore T corresponds to X=(A minus T) union (B intersect T), of capacity f(X). Max-flow/min-cut proves existence of a tight X for maximum M. This also supplies polynomial-time optimum size and hence #P membership.

## 2. Exact poset extraction

Use switched coordinates z_a=1-x_a for a in A and z_b=x_b for b in B, where x_v indicates membership in X. The tight equations become precisely

- M-edge ab: z_b <= z_a;
- U-edge ab: z_a <= z_b;
- d_M(a)<2: z_a=1; d_M(b)<2: z_b=0.

Form the implication digraph with one vertex per base vertex, arcs b->a for M and a->b for U. An arc u->v means z_u<=z_v. Contract strongly connected components (all bits in each must agree). Mark F1 as all components reachable from a forced-1 component, and F0 as all components from which a forced-0 component is reachable, including the forced components themselves. F1 and F0 are disjoint because a tight assignment exists. In the remaining components, let p<=q mean reachability in the condensed digraph (reflexive, including paths in the full condensation). This is a finite poset. A satisfying assignment chooses exactly an upset of those remaining components to set to 1, with F1=1,F0=0. Conversely each upset yields a valid assignment: an arc leaving F1 cannot enter outside F1, an arc entering F0 cannot start outside F0, and a free-to-free arc obeys the upset condition. Other arcs are automatically satisfied. This is a bijection, not merely an equality of counts, computable using max flow, SCCs and reachability in polynomial time.

On literal minimum sets define D <= D' iff z(D) <= z(D') coordinatewise. This is an order because D is determined by X and hence z. Union/intersection of free upsets gives join/meet in this order; the literal vertex sets themselves need not be inclusion comparable. This proves part 1.

## 3. Realize arbitrary posets, retaining degree bounds and connectedness

Let P have n>0 elements and a simple acyclic arc set R generating its order (arc u->v means u<=v). Let k_t=max(2,in(t)+2,out(t)+2). For each t construct distinct vertices A_i(t),B_i(t), i modulo k_t. All A vertices lie on the left shore, B on the right. Put A_i B_i in U and A_{i+1} B_i in M. These form one alternating cycle; since k_t>=2 its edges are distinct. For every arc u->v choose a distinct unused B port of u and A port of v, join them by an M-edge. Allocation can use consecutive port indices starting at zero. There are at least two spare A and two spare B ports at every t.

At every unused A port attach a fresh K_{2,3} with left p,q and right r0,r1,r2. Put pr0,qr0 in U and pr1,pr2,qr1,qr2 in M; join the port to r0 by M. At unused B ports use the mirror gadget. Then every main vertex has one U-edge and two M-edges, degree 3; p,q degree 3 and M-degree 2, r0 degree 3 and M-degree 1, r1,r2 degree 2 and M-degree 2. Each pad is forced: r0=0 by degree, p=q=1 by its U-edges, r1=r2=0 by M. Here and below these are x-bits, not switched coordinates. Pad forcing is compatible with either port bit.

**Neutral switches make the graph connected even for disconnected P.** Order all n blocks arbitrarily. In each block reserve its last two A-side pads; these exist by the extra +2 in k_t. For every consecutive pair t,t+1, take the last A pad of t and penultimate A pad of t+1, with respective labels p,r1 and p',r1'. Delete their M-edges pr1 and p'r1'; add M-edges pr1' and p'r1. All affected endpoints retain both total degree and M-degree, shores remain opposite, and no parallel edge is introduced (different pads and every pad is used in at most one switch). The old forcing proof survives: the U-edges at r0 still force p,q, and r1,r2 still have their original M-edge to q. Thus every pad is forced exactly as before, and new M-edges join a forced 1 to a forced 0. Each internally modified K_{2,3} minus one edge is connected and attached via r0 to its original block. The two crossed edges link consecutive blocks. All blocks and pads therefore lie in a single connected simple base, with every degree 2 or 3. No new logical constraint is imposed by these switches.

Inside any block the tight conditions are x_Ai or x_Bi, and not(x_Bi and x_A(i+1)). If some B_i=1, propagate B_i=1 -> A_(i+1)=0 -> B_(i+1)=1 around the cycle: all B=1 and all A=0. Otherwise all B=0 and every A=1. These two choices obey every internal condition and all selected main vertices have M-degree 2. Write s_t=1 for the B state and 0 for the A state. An arc edge B(u)A(v) forbids exactly (s_u,s_v)=(1,0), i.e. requires s_u<=s_v. Every upset thus determines one and only one tight X and conversely. The all-zero state is tight, ensuring the literal bridge applies. In switched coordinates all main vertices of block t have z=s_t, while pads are constant, so the bijection is an order isomorphism, not only a cardinality result. Birkhoff's representation of finite distributive lattices by order ideals (use the dual poset for upsets) proves the stated universality.

Size: sum k_t <= 2n+2|R| (because k_t=2+max(in,out)), each block uses 2k_t main vertices and at most 2k_t pads of 5 vertices each. All operations, including switches, are linear in this explicit size. For the empty poset, take a single K_{2,3} with the same four M-edges and two U-edges, but no port. Its r0 has M-degree zero, so the same forcing gives exactly one tight X; it is connected with degrees 2 or 3. This handles the one-element lattice.

## 4. Explicit approximation upper reduction and consequences

Let P have n elements, and Z its number of upsets. Construct a bipartite graph with two independent groups L_i,R_i of k twins for every element i. Put all k^2 edges between L_i and R_j whenever i<=j, including i=j; no other edges. Set W=2^k-1. Each independent set induces at every i either a nonempty L_i subset (bit 1), a nonempty R_i subset (bit 0), or neither (unassigned); both are impossible. Full assignments are exactly upsets and contribute Z W^n. There are at most 3^n partial assignments, each with at most W^(n-1) realizations. Thus for n>=1,

    0 <= #IS(B)/W^n - Z <= 3^n/W.

For 0<eps<1, choose k with 2^k-1 >= 12*3^n/eps. Then k=O(n+log(1/eps)); the graph and binary scaling factor are polynomial size. Since Z>=1, a relative eps/4 approximation to #IS(B), divided by W^n, has relative error at most eps for Z: lower >=(1-eps/4)Z, upper <=(1+eps/4)(1+eps/12)Z<=(1+eps)Z. For n=0 return 1 exactly. This is a one-query polynomial AP reduction, using the usual relative-error convention; equivalent exponential conventions follow by constant-factor tolerance adjustment. No sampling or unproved oracle implementation is hidden here.

Conversely, from a bipartite graph Q with shores L,R form a height-two poset by orienting every edge L->R. A selected vertex u in L corresponds to s_u=1 and a selected vertex v in R to s_v=0. The independent-set condition is exactly s_u<=s_v, so #BIS reduces parsimoniously to #upsets, hence by Section 3 to C on connected degree-2/3 bases. The empty graph case is covered above. Exact #P membership in Section 1 plus Provan--Ball #BIS hardness proves exact #P-completeness (counting/Turing reductions). For exact upper reduction to #BIS, the same clone construction gives a polynomial in W of degree n whose leading coefficient is Z; n+1 distinct k values permit exact polynomial-time interpolation if desired.

The poset and #BIS approximation correspondence itself is classical: Dyer, Goldberg, Greenhill and Jerrum, *The relative complexity of approximate counting problems*, Algorithmica 38 (2004), 471--500, DOI 10.1007/s00453-003-1073-y; see also Dyer, Goldberg, Jerrum, arXiv:0710.4272. Our direct proof isolates the corona-specific new structural content.

## 5. Evidence and limits

[Diagnostic](../sims/poset_universality_director.py) checks all 1,099 DAGs with increasing-label arcs on 1..5 elements: simplicity, bipartition, degree bounds, connectivity, forced pad bits by unit propagation, and every main-block state against the input implications. This tests the switched construction; it is not an exhaustive enumeration of all literal corona subsets and does not replace the proof. A98's earlier Lean file checks the unswitched combinatorial reduction; the new neutral-switch construction and AP proof are analytic and not yet kernel checked.

Source: [arXiv:2612.01611](https://arxiv.org/abs/2612.01611), indexed [page 12](https://zga-arxiv.unionpdf.com/pdf/2612.01611#page=12) independently retrieved 2026-12-09. It explicitly leaves uniform multiplicity undecided after discussing both exact and approximate counting. Indexed source supports the statement; direct PDF transport was unavailable. The new exact/AP classification should be independently reviewed, including source and priority; general AP-equivalence and minimum-cut lattice theory are not novelty claims. Preserve the A98 original proof and its pending review gates. No separate original count for this companion.
