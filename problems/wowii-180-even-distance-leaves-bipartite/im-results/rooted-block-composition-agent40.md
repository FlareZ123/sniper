# Rooted block-composition theorem for WOWII 180

Agent40, 2026-12-03. Analytic extension of Agent38's [block-graph proof](rooted-block-parity-agent38.md), not a complete solution of the general original. Independent review and scoped priority pending.

**Theorem.** Let G be connected, simple, of order n≥2, rooted at r. Orient its block-cut incidence tree away from r, counting bridges as two-vertex blocks. For each block H let v be its parent vertex (or r if incident at the root). Suppose every such rooted block satisfies at least one of:

* H is bipartite (arbitrary order and structure);
* H is complete multipartite;
* H is an odd cycle;
* v is adjacent to every other vertex of H.

Write M_r for the number of blocks incident with r, E(r) for the number of vertices at even distance from r, α for independence number, b for maximum induced bipartite order, L for maximum spanning-tree leaves. Then

    L+b ≥ α+E(r)+max(1,M_r−1).

In particular, the original WOWII 180 holds for every graph all of whose blocks are bipartite, complete multipartite or odd cycles, including all cactus graphs and arbitrary mixtures of large bipartite and nonbipartite blocks. The last condition allows additional arbitrary nonbipartite blocks if their entry vertex is universal. The root-sensitive coefficient is sharp for every M_r, by Agent38's examples (odd path rooted at endpoint for M_r=1, M_r length-two arms for M_r≥2). There is no bound on block order, diameter, or number of blocks.

## 1. Conditional states and local inequalities

Use the rooted incidence tree on blocks and vertices, as in Agent38. Every vertex w has a descendant subgraph with distinguished root w, and all connections of different descendant subgraphs within one child block are through their roots. Distances from the global root add the distances within successive blocks: no path can leave and return to a block at different vertices without contradicting the block decomposition.

In each descendant graph, let a0,a1 denote maximum independent-set order when its root is excluded/included, and b0,b1 analogous maximum bipartite induced order. The latter root can be in either color, by swapping colors in its connected component. Since deleting a root preserves either property, a1−a0≤1, b1−b0≤1. Set A_w=1[a1>a0], B_w=1[b1>b0], D_w=b0−a0. At a leaf (one-vertex descendant), a0=b0=0, a1=b1=1.

Define h(w)=0 at a leaf. At a nonleaf, construct a connected dominating set containing w recursively, as follows. In each child block H with parent vertex v=w, let C=V(H) minus {v}; let R⊂C consist of the nonleaf children (mandatory vertices). Let m be the largest size of a subset of C minus R which can be omitted from H leaving a nonempty connected dominating set of H containing v and R. Put

    h(v)=1+Σ_child w h(w)+Σ_child blocks H (|C minus R|−m).

This is the size of a connected dominating set of the descendant graph containing v: choose each local block set and combine with the sets from the mandatory child subgraphs. Optional children have no descendants. For a leaf, h=0 is a bookkeeping convention and no root CDS claim is made.

For a child block H with parent v, use the following local notation (all subsets excluding v unless stated):
- A={w∈C:A_w=1}, B={w∈C:B_w=1}; C minus R is contained in A∩B.
- O and P are the odd- and even-distance children from v within H.
- S=α(H[A]), S'=α(H[A minus N(v)]), p=1[S>S'].
- T=b(H[B]), T' is the largest number of B-vertices in a bipartite induced set of H[B∪{v}] containing v (not counting v); q=1[T>T'], τ=|B|−T.
- m' is the largest number of vertices that can be omitted from H leaving a connected dominating set containing R, now with v optional. Thus m'≥m.

The exact conditional-state recurrences are

    a0(v)=Σ a0(w)+Σ S;    a1(v)=1+Σ a0(w)+Σ S';
    b0(v)=Σ b0(w)+Σ T;    b1(v)=1+Σ b0(w)+Σ T'.

Indeed a nonpositive root-inclusion gain need never be taken; including only positive-gain children gives exactly the induced independent/bipartite optimization within each block. A chosen bipartite coloring can be extended into child subgraphs by swapping each child's colors to match the chosen child root. Different child blocks only share v, so all colorings can match its color. This also proves A_v=1 iff all p=0, and B_v=1 iff all q=0, even when the actual penalties exceed one.

We prove the following local inequalities for each of the four allowed types:

    X_e=|R|+m−τ+|A∩O|−S ≥ 1+q,                   (L1)
    X_o=|R|+m−τ+|A∩P|−S ≥ 1+q−p,                 (L2)
    if p=0, X_e+(m'−m) ≥ 2+q.                   (L3)

These are inequalities about arbitrary flags A,B and mandatory R containing all non-positive-gain children; no feasibility constraints other than C minus R ⊂ A∩B are needed.

## 2. Bipartite blocks via a deficiency-omission lemma

**Omission lemma.** If H is connected of order ≥2 and W is a nonempty independent set of optional vertices (disjoint from the mandatory vertices), one can omit at least |W|−|N_H(W)|+1 vertices while retaining all V(H) minus W in a connected dominating set. To prove this, every component of H−W contains a neighbor of W, so there are at most |N_H(W)| components. Since the quotient with W and these components is connected, add at most (#components−1) vertices of W to join all components: iteratively take a W-vertex adjacent to both reached and unreached components, adding all its incident components. The remaining W are dominated by their neighbors outside W. If the bound is negative it is vacuous. H−W is nonempty because H has an edge.

For bipartite H, τ=q=0. For X_e, write d=S−|A∩O|. Because H[A] is bipartite,

    d=max_{U⊂A∩P} (|U|−|N_{H[A]}(U)|).

Choose maximizing U, let W=U minus R. If W is nonempty, use the omission lemma with mandatory R∪{v}. Its neighbors are all odd, and those not in A belong to R∩O, so

    m ≥ |W|−|N_H(W)|+1
      ≥ |U|−|U∩R|−|N_{H[A]}(U)|−|O minus A|+1
      ≥ d−|R|+1.

If W empty and R nonempty, d≤|R|−1: otherwise U=R, N_{H[A]}(U) empty, but a neighbor of a vertex of U lies in O, hence either in A (contradiction) or in R outside U (contradiction). If W and R both empty then d=0 and m≥1 by omitting a leaf of a spanning tree other than v. This proves (L1).

For X_o use instead d'=S−|A∩P|=max_{U⊂A∩O}(|U|−|N_{H[A]}(U)|). The same omission argument loses at most one because v may neighbor W, so m≥d'−|R|. If W empty, d'≤|R| directly. This proves (L2) when p=1. When p=0 choose a maximum independent set of H[A] avoiding N(v); it exists because S=S'. Its odd part U attains d' (a maximum independent set includes every even A-vertex not adjacent to U) and avoids N(v). Thus no root-neighbor loss occurs, yielding m≥d'−|R|+1. If W empty use the same argument as for X_e, since every neighbor of U lies in P, not v. This proves (L2).

For (L3), p=0 implies α(H[A∪{v}])=S+1. Choose a maximum independent set there containing v, and let U be its even part, including v. Relative to the odd part A∩O the deficiency is d+1. Now W=U minus R contains v, so the omission lemma with mandatory R (v optional) gives m'≥d+2−|R|. This proves (L3). All arguments work for any connected bipartite H, not just 2-connected H.

## 3. Complete multipartite blocks

Bipartite cases already covered. Let the multipartite parts be indexed 0,...,k−1 with k≥3 and v in part 0. Write c_i,a_i,b_i for the numbers of C,A,B in part i. Thus P is part 0 excluding v, O all other parts. S=max a_i, S'=a_0. Let U=max_{i>0} b_i, and T the sum of the two largest b_i (or zero where appropriate). T'=b_0+U. The root must be retained for m; if R meets O, then R∪{v} is already connected and dominating. Otherwise, when c_0>0, one additional vertex from O is necessary and sufficient (all O optional); when c_0=0, v alone dominates. Consequently

    |R|+m=|C|−ε, where ε=1[c_0>0 and R∩O empty].

Put X=|C|−τ=Σ(c_i−b_i)+T, A_O=Σ_{i>0}a_i. The two local expressions are X_e=X−ε+A_O−S, X_o=X−ε+a_0−S.

First X−ε≥1+q. If ε=0, X≥min(|C|,2)=2 (any two selected vertices induce a bipartite graph). If ε=1, all outside children are optional and have both flags positive; at least two outside parts are nonempty. If q=0, X≥2 suffices. If q=1, the second largest outside b_i exceeds b_0. If b_0≥1 then T≥4; if b_0=0 then c_0−b_0≥1 and T≥2. Hence X≥3 as required.

Also

    X−a_0 ≥ (c_0−a_0)+Σ_{i>0}(c_i−b_i)+U+q ≥1+q,

because T≥b_0+U+q and the nonempty outside parts contribute at least one to the latter sum plus U. If S=a_0 then A_O≥ε, proving (L1). If S>a_0 then A_O≥S, also proving (L1). When p=0, (L2) follows immediately from X−ε≥1+q. When p=1, X−S≥T−max b_i, since S≤max c_i≤Σ(c_i−b_i)+max b_i. The second-largest b_i is ≥q. This proves (L2) for ε=0. For ε=1, all outside a_i=b_i=c_i; S=U because p=1. Thus X−S≥c_0−b_0+ second-largest outside b_i. This is ≥1, and ≥2 if q=1 (either second-largest outside≥2, or b_0=0 and c_0≥1). Subtracting ε proves (L2).

For (L3), p=0 implies S=a_0; the displayed bound X−a_0≥1+q gives the extra unit if A_O>ε. When ε=1, A_O≥2 as there are at least two outside parts; hence this case always gives the extra unit. In the remaining case ε=0,A_O=0, every outside vertex is mandatory, so R meets at least two parts. R alone is a connected dominating set, giving m'≥m+1. This proves (L3).

## 4. Odd-cycle blocks

Triangles are complete multipartite. Let H=C_{2t+1}, t≥2, with parent v at position 0. The children form a path of length 2t in vertices, indexed 1,...,2t. All B can be used without v, so τ=0. The only possible odd cycle with v is the whole block; q=1 exactly if all children are B-positive. We prove (L1),(L2) with the stronger right sides 2, 2−p.

Let R_P,R_O count mandatory children of each parity. Since all optional children are A-positive, |R|+|A∩O|≥|O|+R_P and |R|+|A∩P|≥|P|+R_O. Also S≤t, the independence number of the full child path. The local omission count m is 0 if all children are mandatory, 2 if two adjacent optional children exist, and 1 otherwise: omitting consecutive one or two optional vertices leaves a connected dominating path, and no larger omitted set can preserve both connectedness and domination in a cycle.

If t even, |O|=|P|=t. Then X_e≥R_P+m≥2: m=0 gives R_P=t, m=2 immediate, m=1 forces at least one of the central adjacent even-distance positions to be mandatory. Similarly X_o≥R_O+m≥2 except m=1,R_O=0; in this exception all odd-distance positions are optional and form an independent t-set, so S=t. Removing the two endpoints of the child path leaves 2t−2 vertices and α≤t−1, hence p=1, and X_o≥1 suffices.

If t odd (t≥3), |O|=t+1 and |P|=t−1. Then X_e≥R_P+m+1≥2, since if m=0 all t−1 even children are mandatory. Also X_o≥R_O+m−1≥2 except possibly m=2,R_O=0 or m=1,R_O=1. (If m=1, the central adjacent odd-distance positions cannot both be optional, so R_O≥1.) In both exceptions there is an independent t-set of optional odd-distance children: if all are optional delete one of the central pair; if exactly one is mandatory it must be one of that pair. Thus S=t and p=1 as before; X_o≥1 suffices. This proves (L1),(L2). For (L3), if p=0 then S=S'≤t−1 from the inner path bound, improving X_e by one. Thus X_e≥3≥2+q without needing further omission.

## 5. Universal entry vertex

Suppose v is universal in H, with H a block. All children are odd. |R|+m=|C| because v dominates H and connects every mandatory child. Set X=|C|−|B|+T. Then S'=0, p=1[S>0], T'=α(H[B]) because all selected B-vertices are neighbors of v. Consequently q=1[T>α(H[B])]. We have X≥1+q: if q=1 then T≥2; if q=0, |C|≥1 and either B nonempty or all C missing from B. Hence X_e=X+|A|−S≥1+q. Also S≤α(H[B])+|C minus B| gives X_o=X−S≥T−α(H[B])≥q. If p=0 then S=0 and X_o=X≥1+q. Finally p=0 means A empty and all children mandatory. Because H is a block, H−v is connected and nonempty (including the bridge case), so m'≥m+1. This proves (L3).

## 6. Global simultaneous parity induction

Let E_v,O_v be the counts of even/odd distances within a descendant graph rooted at v; define F_e(v)=h(v)−O_v and F_o(v)=h(v)−E_v, corresponding to declaring the current root even or odd relative to the global root. We prove

    D_v−F_e(v) ≥1−B_v,
    D_v−F_o(v) ≥A_v+1−B_v.

For a leaf D=0,F_e=0,F_o=−1,A=B=1, giving equality. For nonleaf v with M child blocks, the parity of a child root depends on its distance within H. In F_e the root contributes +1; in F_o its h-contribution and odd-count contribution cancel. Using the opposite child invariant at odd-distance children in F_e, and at even-distance children in F_o, the local block contribution after substituting the recurrences is at least

    Σ_C(1−B_w)+Σ_{w∈O} A_w+T−S−(|C minus R|−m)
    = |R|+m−τ+|A∩O|−S = X_e

for F_e, and X_o for F_o. Hence (L1),(L2) give the stronger nonleaf inequalities

    D_v−F_e(v) ≥ M+Σ q−1,
    D_v−F_o(v) ≥ M+Σ q−Σ p.

Since M≥1, Σq≥1−B_v, and M−Σp≥A_v, the claimed induction follows.

At the global root r, h(r) bounds the connected domination number γ from above, and b−α=D_r+B_r−A_r. For n≥3 the exact identity L=n−γ holds (internal vertices of a spanning tree form a connected dominating set; conversely attach all outside vertices as leaves to a tree of a connected dominating set). Thus

    L+b−α−E(r) = O_r−γ+b−α
        ≥ D_r−F_e(r)+B_r−A_r ≥ M_r−A_r.

For M_r≥2 this is at least M_r−1, and for M_r=1,A_r=0 it is at least one. The last case M_r=1,A_r=1 has p=0 in the unique root block. Here the local construction with r optional gives γ≤h(r)−(m'−m); all mandatory child subgraphs remain attached, and the local dominating set is nonempty. By (L3), D_r−F_e(r)+(m'−m)≥1+q. Hence

    L+b−α−E(r) ≥1+q+B_r−A_r ≥1,

because q+B_r=1 and A_r=1. For K2 direct invariants L=b=2, α=E(r)=1 suffice. The theorem is proved.

## 7. Diagnostics and open frontier

The [independent exact checker](../sims/rooted_block_composition_agent40.py) enumerates omitted vertices, independent and bipartite induced subsets, validates both local inequalities and the optional-root strengthening for arbitrary flags, independently computes global α,b,γ, and checks conditional state recurrences and BFS parity. NetworkX 3.x, seed 18040: 6480 flagged clique/cycle/bipartite/multipartite instances, 3360 arbitrary universal-root flagged instances, 432 connected graphs and 3536 graph-root pairs PASS (all eligible graph-atlas graphs and seeded block mixtures). No finite search is a proof premise.

This eliminates the singleton odd-component obstruction for the stated block classes without requiring any specially chosen maximum independent set. The general original remains open: the exact local condition (L1)–(L3) reduces the question to new block types, but no claim is made that arbitrary rooted blocks satisfy these conditions. Source: UHD WOWII catalogue #180, announced August 8, 2005, indexed December 3, 2026; no general proof located by scoped search. Agent38's prior block-graph and eccentricity-three results are credited. Independent review and priority pending; no original-count increment.
