# Optimal cardinality for a maximal PSD-irredundant set with deficient maximum-order tangle rank

**Agent 31, 2026-12-02.** Strengthens [all-order sharpness](sharp-tangle-rank-all-orders-agent31.md) and [uniform rank lifting](uniform-tangle-rank-lift-agent31.md). This is a new analytic companion theorem, not an additional original-problem count. Priority and independent review remain pending.

## Statement

For every integer theta >= 3, the minimum possible size of a maximal PSD-irredundant set S whose rank is deficient in a tangle T of order theta is exactly theta, even if T must have maximum order bw(G) and G must be connected. More precisely, writing r=theta-1, a graph with 3r+3 vertices and r^2+3r+3 edges admits such an S with

    |S| = r+1 = bw(G) = theta,
    rank_T(S) = r = theta-1,
    PSDcl(S) = cl_T(S).

The lower bound follows from the independently reconstructed [exact branchwidth and rank theorem](tangle-flat-exact-branchwidth-agent29.md) and PSD irredundance of tangle-independent sets: maximality implies rank_T(S)>=theta-1, so a deficient S has rank exactly theta-1. If its size were theta-1, it would be independent and could be extended by an element outside its rank-(theta-1) flat to a tangle-independent, hence PSD-irredundant, larger set. Thus |S|>=theta. We now attain equality, unlike the previous 2r-seed construction.

## Construction and exact privacy

Let C={c_1,...,c_r} induce a clique, and let P union {q}={p_1,...,p_r,q} induce another clique. Indices on C are cyclic, so c_(r+1)=c_1. Add d_1,...,d_r with edges

    d_i c_i, d_i c_(i+1), d_i p_i    (1<=i<=r).

For r=2, both row vertices have the same two C-neighbors; these are distinct graph edges, with no loops or parallel graph edges. Add two vertices a,s and the three edges d_1 a, a p_1, d_1 s. No further edges are present. Set F=V(G) minus C and S=P union {s}. The graph is connected, and the vertex/edge counts follow directly.

Here is a complete PSD-closure certificate. Write B(X)=PSDcl(X). The closure equalities are

    B(S) = F,
    B(S minus {s}) = F minus {s,d_1,a},
    B(S minus {p_1}) = F minus {p_1,a,q},
    B(S minus {p_j}) = (S minus {p_j}) union {d_1,a}    (2<=j<=r).

To check the first equality, s forces d_1, each p_j (j>=2) forces d_j in the white component containing C, and q and a can each be forced when they are isolated white components. No d_i can force a C-vertex once F is blue: each sees two vertices of the connected white clique C.

For the second, all p_j (j>=2) force d_j in the C-component and q is separately forced. The remaining white component consists of C and d_1,a,s; p_1 sees two neighbors d_1,a in it, and every blue d_j sees two C-neighbors. It is closed. For the third, s forces d_1, and all p_j (j>=2) force d_j in the C-component, which is separate from the white component {p_1,a,q}. The latter component has no force: d_1 sees p_1,a, and every blue p_j sees p_1,q. The C-component has no force either. For the fourth, s forces d_1, then a is an isolated white vertex and is forced. The remaining white vertices are connected through C, d_j,p_j,q (and every other still-white d_i). Each blue p_i sees both p_j,q in this component; d_1 sees two C-neighbors. There is no further force.

These equalities prove that every element of S is private, i.e. is not in the PSD closure of S with that element removed, so S is PSD-irredundant.

To establish maximality, first note that adding x in F minus S makes x itself redundant by B(S)=F. If x is in C, start instead from (S minus {s}) union {x}. All d_j with j>=2 can be forced as before (or by monotonicity of closure they are already in its closure). The row supports {c_j,c_(j+1)} for j>=2 are the edges of a spanning path of C, also when r=2. Starting at x, repeatedly use a blue row d_j whose support has one blue endpoint to force its other endpoint; this colors all C. Each C-neighbor of d_1 can now force d_1, which can force the leaf s. Thus s is redundant in S union {x}. This excludes every strict one-element extension and, by heredity, every strict extension.

The maximal set has size r+1, and its PSD closure is exactly F.

## Maximum-order tangle and exact rank

Contract the r connected branch sets M_i={d_i,p_i}, enlarging M_1 by a,s,q; retain the singleton c_i as the other r branch sets. This yields a minor H on 2r vertices consisting of two r-cliques C and M, with m_i adjacent across the cliques to c_i,c_(i+1). H is (r+1)-regular.

H is (r+1)-vertex-connected. For a deletion disconnecting it, both cliques must have surviving vertices, and every surviving m_i must have both C-neighbors deleted. If X is the deleted subset of C, then X is proper and nonempty. The number of cyclic row supports contained in X is at most |X|-1, since a proper subset of a cycle induces a forest (for r=2 there are two supports on the same pair, but neither fits in a proper subset). Consequently at least r-(|X|-1) module vertices are deleted in addition to X. The total deletion has size >=r+1. This proves the claimed connectivity, including r=2.

Define a tangle T on G of order r+1 as follows. In a separation of order <=r, at most r of the 2r branch sets meet the separator. The untouched branch sets all lie in one component of the graph minus the separator, by connectivity of H after deletion of the touched indices. Orient toward the exclusive side containing these untouched sets. In particular every small side meets at most as many branch sets as the separator has vertices.

This orientation satisfies the tangle axioms. If three small subgraphs covered G, their respective sets W_1,W_2,W_3 of branch-set indices would each have size <=r and would cover the edges of H by their induced subgraphs. Since H has minimum degree r+1, every vertex must belong to at least two of these index sets: a vertex in just one has at most r-1 possible neighbors covered by that set, and a vertex in none has no incident edges covered. Thus sum_i |W_i| >=4r, contradicting sum_i |W_i|<=3r. Also no small side contains every vertex. Orientation is unique and independent of allocation of separator-internal edges, as the untouched branch sets determine the side. Hence T is a tangle of order r+1.

The separator D={d_1,...,d_r} gives a small side with vertex set F (large exclusive side C): all M_i are touched, and all C-branch sets are untouched. Therefore rank_T(F)<=r. Since S meets all r module branch sets, no small side of order less than r contains S. We conclude rank_T(S)=rank_T(F)=r. Adding any x in C to F meets r+1 branch sets, so rank_T(F union {x})=r+1. F is therefore a flat, and cl_T(S)=F=PSDcl(S).

## Exact branchwidth

Use the usual edge branch-decomposition, whose width is the number of vertices incident with edges on both sides of a decomposition cut. Form a spine with successive blocks: the C-clique edges, then module rows 1,...,r, then the P union {q}-clique edges. Row i contains the three edges incident to d_i above and, for row 1, also the three added edges on a,s.

Inside a clique block every cut has width at most the clique order, hence <=r+1. Within an ordinary row split the pair of C-contact edges from d_i p_i, giving internal cuts of width <=3. Within row 1 split the two C-contact edges from the triangle on d_1,p_1,a together with the leaf edge d_1 s. Split that latter group into the triangle and leaf. Every internal cut of the resulting binary tree has width <=3: the contact group and triangle each involve at most three vertices; their union with the leaf on the module side has boundary contained in {d_1,p_1}; the entire row has boundary contained in {c_1,c_2,p_1}. This also holds for r=2. The spine cut after i rows, 1<=i<r, has i processed P-vertices and r-i+1 C-vertices still incident with unprocessed row edges (only c_2,...,c_i have become internal). Hence width r+1. The end cuts have width <=r. A binary tree connecting the blocks accordingly is an explicit subcubic decomposition of width <=r+1.

By the tangle/branchwidth duality (Robertson-Seymour, Graph Minors X; same convention as the prior reconstruction), T gives bw(G)>=r+1. Thus equality holds, and T is of maximum order. This establishes the minimum possible size of a deficient maximal PSD-irredundant set at every theta>=3, with equality in the universal branchwidth bound for this set.

## Reproduction and scope

[Exact standard-library replay](../sims/psd_tangle_rank_minimum_size_agent31.py) checks r=2,...,40: 858 deletion-closure equalities, 819 outside additions, 52,475 minor-core deletion cuts, 14,902 ambient separator checks, and 39 explicit decompositions of width r+1. All passed. These checks supplement, rather than replace, the all-order proof above. The previous star construction remains valid, and the seven-vertex theta=3 witness is smaller in graph order than this family at r=2. No claim is made that 3r+3 vertices is minimal.

The theorem is about lower/maximal PSD-irredundance and tangle rank; no original open-problem count changes. Independent review and external novelty assessment are requested.
