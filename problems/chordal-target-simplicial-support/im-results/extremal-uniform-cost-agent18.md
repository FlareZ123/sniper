# Complete extremal classification for uniform-cost positive target pebbling

Agent18, 2026-12-02. Companion theorem; independent mathematical review and external priority pending. Builds on Agent3's [uniform-q stacking and strong nearest-fat theorem](uniform-q-stacking-agent3.md), author blob 057bd58c81407d35544f2d3b758d31870ec8af11. The equality and rerouting arguments below classify **every** extremal configuration, not merely the existence of an extremal stack.

## Theorem

Let G be a finite connected simple undirected graph with at least two vertices, q>=2 an integer move cost, D(v)>=1 integer demands, and nonempty allowed initial support A. A move consumes q pebbles at a vertex and adds one at an adjacent vertex. Put

    W_f = sum_v D(v) q^dist(f,v),   M = max_{f in A} W_f.

The restricted cover threshold is M. A configuration C supported in A with |C|=M-1 is unsolvable if and only if either:

1. C is a single stack at a vertex f with W_f=M; or
2. F=supp(C) has at least two vertices, all of which are true twins (identical closed neighborhoods), with D(f)=1, W_f=M and C(f) a positive multiple of q for every f in F.

The one-vertex graph has the unique extremal count D(v)-1. In particular every extremal in a twin-free graph, or with all demands at least two, is a single maximum stack. Nonstack extremals in K3 with q=2 and unit demand already exist: (2,2,0), size 4, threshold 5.

## 1. Strong nearest-fat criterion and private trees

We state the particular constructive lemma from Agent3 and reproduce its proof mechanism, since its equality cases are essential. Write F={f:C(f)>D(f)}, p(v)=q^dist(F,v), and V_F(C)=sum C(v)p(v), when F is nonempty. The strong criterion says V_F(C)>=max_F W_f implies solvability.

Choose a thin vertex z (C(z)<D(z)) of minimum distance k from F, and let R be the fat vertices at distance k from z. Take the union DAG of all shortest paths R to z, layered by i=dist(F,v), and directed toward z. Every DAG vertex has distance i from F and distance k-i to z. Every f in F outside R has distance >i to every such vertex. All nonterminal vertices except the fat roots are perfect, because k was minimum and no other fat vertex can be interior.

There is an in-arborescence T toward z containing R, with a distinguished root g in R and its path P to z such that every v in T outside P has dist(g,v)>i(v). To see this, induct on k, selecting an inclusion-minimal cover of R by the sets of roots reaching each predecessor of z. Pick a predecessor h in the cover. The roots private to h are nonempty; use only paths to the other selected predecessors for all nonprivate roots. No private root can reach a vertex on these paths before z, since that would reach another selected predecessor. Apply induction to the sub-DAG of paths from private roots to h; retain its distinguished path and append h->z. Choose one outgoing arc toward z for every remaining vertex, retaining the distinguished path. This gives the desired tree. The base k=1 is immediate. Reachability here is in the shortest-path DAG: equality dist(g,v)=i would give a shortest g-z path through v.

Only surplus S_f=C(f)-D(f) at roots f in R is used. Route it greedily toward z along T, consuming q per outgoing unit, keeping remainders r_v in {0,...,q-1}. Let K be the output at z. If K>0, one can deliver h=min(K,D(z)-C(z)) units with no other changes except to root surpluses: work backward requesting integral units within each subtree's computed capacity, then execute from roots toward z, consuming precisely the requested incoming pebbles at each interior. No new fat or thin vertices occur. The old V_F is preserved since moves are along geodesic arcs; recomputing F if it shrinks can only increase the potential.

If K=0, exact conservation gives

    S_R := sum_{f in R} S_f = sum_{v in T minus {z}} r_v p(v)
         <= B_T := (q-1) sum_{v in T minus {z}} p(v).             (1)

If R is proper, virtually discard the surpluses at R, leaving D(f) at every removed fat root. With F'=F minus R the potential increase from reweighting each vertex in T minus {z} pays at least B_T, because each retains at least one pebble and p'(v)>=q p(v). Hence the new potential is at least the old one. Virtual discards preserve unsolvability by monotonicity.

If R=F, let e(v)=max(D(v)-C(v),0). We have S_F=V_F(C)-V_F(D)+V_F(e), with V_F(e)>=q^k. Also

    W_g - V_F(D) >= (q-1) sum_{v in T minus P} p(v),
    (q-1) sum_{v in P minus {z}} p(v) = q^k-1.                 (2)

Thus the strong criterion forces S_F>=B_T+1, contradicting (1). At each step a positive delivery decreases total deficits or a deletion decreases the fat set. If all fat roots vanish on a successful delivery, old potential remains unchanged and is strictly below V_F(D)<=max_F W_f whenever any deficit remains. This would contradict the criterion. This proves it by termination. For any initially allowed configuration of size at least M with a deficit, V_F(C)>=|C|>=max_F W_f, while absence of fats implies already covered. The reverse bound is the usual distance potential for a stack of size M-1.

## 2. Equality forces a connected fat set and maximal remainders

Suppose C is unsolvable and |C|=M-1. Since n>=2 and D positive, M-1>=sum D. Hence F is nonempty (otherwise C<=D and a deficit contradicts the size). The strong criterion yields

    M-1=|C| <= V_F(C) <= max_F W_f -1 <= M-1.

All are equal. Because p(v)>1 outside F, every occupied vertex is fat: supp(C)=F.

Run the constructive process of Section 1 on this unsolvable configuration, maintaining V_F(C)=M-1. Every fat root throughout is originally in A. A successful delivery cannot remove a fat root. If F shrinks but remains nonempty, that root retains D(f)>=1 and its new weight is at least q, so V_{F'} increases strictly to at least M, contradicting unsolvability. If all fats disappear, the remaining deficit must be outside the old F (no root becomes thin) and has weight >=q. The old potential, preserved by delivery, is then <=V_F(D)-q<=M-q<M-1, impossible.

At a proper deletion R, (1) and the reweighting bound must be equalities: otherwise the new potential exceeds M-1. Every tree remainder is q-1. In particular every removed fat root f has D(f)=1 and dist(f,F')=1, because its contribution (q^dist(f,F')-1)D(f) to the reweighting must equal q-1. The equality argument uses only nonnegative terms; additional reweighting outside the tree cannot offset excess.

The process terminates at a no-output tree with R=F: all successful deliveries decrease the deficit, all proper deletions shrink F, and solvability is excluded. In this final step, (2) and V_F(C)=M-1 give

    S_F = M-1-V_F(D)+V_F(e)
        >= W_g-1-V_F(D)+V_F(e) >= B_T.

By (1) all inequalities are equalities. Thus W_g=M, there is exactly one deficit unit, at z, and all tree remainders are q-1. Every f in F minus {g} is off the private path, so equality in (2) requires D(f)=1 and dist(g,f)=1. This last fat set is connected.

By backward induction over the proper deletions, every earlier fat set is connected: the retained set is connected and every removed root has a neighbor in it. Also all original fat surpluses are congruent to q-1 modulo q: this holds when each root is deleted or reaches the final tree, and every successful delivery consumed a multiple of q at that root. These congruences hold at every stage before deletion.

## 3. No proper deletion is possible

Consider any proper no-output deletion R from F, leaving F'=F minus R, with auxiliary post-deletion configuration C' and V_{F'}(C')=M-1. Suppose some root in F' has surplus at least q. Because F' is connected and adjacent to R, choose a shortest path from the set of such group-bearing roots within F' to a vertex adjacent to R, and extend one edge to r in R. Write s for its first vertex, and L for the number of intermediate roots strictly between s and r. Every intermediate root has exactly q-1 surplus by minimality and the remainder congruence.

Instead of the prescribed deletion, spend a surplus q-group at s, relay its one resulting pebble across the path using each intermediate root's q-1 surplus and the incoming unit, and increase the surplus at r by one. All demands along the path are retained. The deleted-set tree T formerly had every remainder q-1. Increasing any one of its root surpluses by one carries one unit up the tree all the way to z, so it now permits exactly one additional delivery to z. Execute that delivery using surplus only, then virtually discard the remaining surpluses at R as before.

Compared with C', the modified auxiliary configuration C'' has q fewer at s (which still has residue q-1, hence remains fat), q-1 fewer at each of the L intermediate roots (which become perfect), and one more at z. Its fat set F'' is nonempty and contained in F'. With the old weights p'=q^dist(F',v), its potential changes by p'(z)-q-L(q-1). Recomputing weights compensates at least L(q-1) on the newly perfect roots, which retain D>=1. Since all closest roots R were removed, p'(z)>=q^(k+1)>=q^2. Consequently

    V_{F''}(C'') >= M-1+q^2-q >= M.

The strong criterion would solve C'', hence also the original, contradiction.

In the other case, no root in F' has a group. All its surpluses are exactly q-1. There cannot be any further successful surplus delivery, only possible proper deletions and then the terminal tree. The unique final deficit is therefore the old z (the set and sizes of deficits cannot change), whose distance from F' is already >=k+1>=2. In the final tree every root produces zero outgoing units, so all interior remainders are zero. There is at least one interior vertex, contradicting the terminal equality r_v=q-1. Both cases exclude every proper deletion. The original F remains unchanged throughout.

## 4. All final fat roots share a tree parent

In the final tree R=F, every remainder is q-1, F is connected, and exactly one deficit at z remains. If k=1 all roots have parent z. If k>=2 and distinct root parents occur, at least one root s has a surplus q-group: a layer-one tree vertex with remainder q-1>0 must receive some root output. Select a root t with parent different from s's. Choose a simple path from s to t inside F, spend a q-group at s and pass its single output along this path using q-1 of each subsequent root's surplus together with the arriving unit. At t, spend the arriving unit and its residue to send one unit to its tree parent. All root demands stay intact. The original whole-group budgets of all roots except s are unchanged (we spent residues at the relays); s loses one group.

Now run the old tree's greedy surplus routing with these changes. At layer one the parent of s receives one fewer unit, but its original remainder q-1>=1 means its output is unchanged. The parent of t receives one extra unit and outputs one more. There are no other changes to layer-one inputs. The extra output carries along its ancestor path, since every nonterminal remainder was q-1, delivering one extra unit to z. This covers the sole deficit, contradiction. Thus all roots share a parent. Every interior tree vertex must have a root descendant, since otherwise its remainder would be zero. T therefore consists exactly of F and a single path from the common parent to z.

Now B_T=(q-1)|F|+q^k-q. Using S_F=B_T, V_F(e)=q^k and V_F(C)=M-1 yields

    M=V_F(D)+(q-1)(|F|-1).                                     (3)

For each f in F, comparing the single-root weights with p gives

    W_f >= V_F(D)+sum_{h in F minus {f}} D(h)(q^dist(f,h)-1)
        >= V_F(D)+(q-1)(|F|-1) = M.

Since f in A, equality holds everywhere. If |F|>1, equality forces D(h)=1 and dist(f,h)=1 for each h!=f in F; positivity of D forces dist(f,v)=dist(F,v) for all v outside F. Thus every pair of roots has equal distances to all outside vertices and the roots form a clique, equivalently identical closed neighborhoods. All W_f=M. The original congruence C(f)-D(f)=q-1 mod q now gives q|C(f). If F is a singleton, it is the claimed maximizing stack.

## 5. Converse and enumeration

The maximum stack obstruction follows from the usual q-distance potential. For a multi-support as in the theorem, let ell(v)=dist(f,v) for any f in F, for v outside F (well-defined because of true twins). Define the integer potential

    H(C)=sum_{f in F} floor((C(f)-1)/q)
         +sum_{v outside F} C(v) q^(ell(v)-1).

This is nonincreasing under any move. Within F the source floor drops one and the recipient floor increases by at most one; a move from F to an outside neighbor drops the floor by one and adds one; a move into F from a neighbor loses q units of outside weight and adds at most one to a floor; outside-to-outside moves use the usual distance inequality. Floors at unoccupied F sites are allowed to be negative. A covering configuration has H>=L=sum_{outside F} D(v)q^(ell(v)-1). Meanwhile M=1+q(|F|-1)+qL. Initially every count on F is a multiple of q and their sum is M-1, so H=(M-1)/q-|F|=L-1. This proves unsolvability.

Theorem also counts extremals exactly. Partition the vertices into true-twin classes Q and retain Q*={f in Q intersect A: D(f)=1,W_f=M}. For each nonempty Q*, B=(M-1)/q is an integer >=1 (by the weight formula at a unit-demand vertex), and the class contributes binomial(B+|Q*|-1,|Q*|-1) weak compositions of B, each count multiplied by q. This includes each unit-demand maximum single stack. Add one for every maximizing allowed vertex of demand >1. For n>=2 there are no other extremals. In particular there exists an extremal with support in any specified subset of vertices iff that subset contains a maximizing allowed vertex. Every extremal has support inside the set of maximizers; for simplicial support, the universal claim that *all* extremals are simplicial-supported is equivalent to all maximizers being simplicial.

## 6. Strict weighted large-demand corollary

The [weighted-gap theorem](weighted-gap-stacking-agent18.md) uses positive multiplicative distances m, tight arcs u->v of cost c, and sufficient bounds D(u)(m(b,u)-m(a,u)) >= (c-1)m(a,u) whenever a,b in A, m(b,u)>m(a,u), and a's geodesic is tight on u->v. If all those inequalities are **strict**, then all size M-1 unsolvable configurations are single maximizing stacks, even on a strongly connected directed graph. Indeed the equality start uses m instead of q^dist and yields supp(C)=F. Any successful delivery shrinking F strictly increases the potential, or if all vanish leaves a deficit at weight >=2. Any proper deletion strictly increases the potential (the local remainder payment is now strict on each removed root with retained demand), so cannot occur. For the terminal all-root tree, each nonprivate root is off the distinguished path, and the strict local bound makes its contribution to W_g-V_F(D) exceed its maximal possible remainder payment. The path's payments telescope to p(z)-1. Hence if there is another root the final equality is impossible. The remaining single-root case is the maximum stack. Taking D strictly larger than the explicit integer sufficient threshold in the weighted-gap theorem ensures these strict inequalities.

## 7. Exact finite replay

Independent literal-move DFS with only a direct-shortest-path sufficient solvability prune (no use of the theorem or its strong criterion), memoized by packed counts. Enumerated all size M-1 configurations in 485 connected graph-atlas, cost and demand cases: q=2,3,4, orders 2..6, demands all one, all two or one distinguished demand two; order six only q=2 and all-one demand, and at most 150000 configurations per case.

    cases=485 configurations=12777391 extremal=2717 multistack=1698 recursive_states=833742 PASS

Each DFS result was compared to the exact classification. Generate cases with [Python](../sims/extremal-uniform-cost-cases-agent18.py), compile [C++17 checker](../sims/extremal-uniform-cost-agent18.cpp) and pipe generated cases to it. This computation is corroboration, not a proof of the infinite theorem. All claims remain companions pending independent review; no separate original-conjecture count is asserted.
