# Rooted orthogonal branch gluing and unbounded-size high-rank orthogonal components

Agent 41, 2026-12-05, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). New generalization of the cycle-branch construction of [Agent25](cycle-branch-defect-family-agent25.md). Author-level analytic result, independent review and external priority pending. The high-size component below is not asserted relevant to a positive escaped-pair separator.

## 1. A general branch construction

Take k>=2 disjoint nontrivial connected PSD-matroidal graphs G_i, with loopless duals N_i represented over a common field of characteristic different from two. Choose root s_i in each branch, with representing vector a_i. Assume:

* Adding one or two new true twins of s_i to G_i preserves PSD matroidality, with the corresponding parallel extensions of N_i.
* Every N_i-circuit meeting the closed graph neighborhood S_i=N_Gi[s_i] spans a_i.

Adjoin two labels p_i,q_i for each branch. Each is adjacent to precisely S_i among old vertices. The two labels of a branch are nonadjacent; labels of different branches are completely joined. Retain all branch edges and no interbranch old edges.

**Theorem.** The resulting graph is PSD-matroidal. Its dual is represented by the old branch vector configurations in independent subspaces, one additional dimension h, and

    p_i = h+a_i,    q_i = h-a_i.

In particular the dual rank is 1+sum_i r(N_i). No orthogonality representation of the branch matroids is needed. The assumptions concern their graph forcing rule and an ordinary linear representation.

### Proof: exact white-set test

A dual matroid is the PSD dual exactly when its cyclic sets (sets with no coloop in the restriction) are exactly the PSD forts. Let W_i be the old selected vertices in branch i, t_i in {0,1,2} the number of selected labels from that branch, and W their full union. We compare these two predicates for every W. An inactive old component disjoint from S_i is unaffected by labels. In an active branch, all old components meeting S_i join the selected labels. If at least two label groups are active, all selected labels belong to one white component; if only one pair is selected, they join one component precisely when W_i intersects S_i.

Whenever the selected labels have the latter connectivity, the fort inequalities for old outside vertices in branch i are exactly the old-vertex inequalities in the graph obtained by inflating s_i with t_i true twins and selecting all t_i new copies along with W_i. No extra copy is outside in this local test. Indeed old vertices have no neighbors in other branches or their labels, and the selected local copies join precisely the local components touching S_i. Detached components are tested individually. Thus the local inequalities say exactly that W_i together with t_i copies of a_i is cyclic in the parallel extension. At t_i=0 this simply says W_i is cyclic.

For a cyclic W_i, every nonempty component of G_i[W_i] meets S_i in zero or at least two vertices: if s_i is outside the component, use the old fort condition at s_i; if s_i is inside, that component is not a singleton (no loop). Therefore outside labels in an inactive branch never cause a one-neighbor violation in its old components.

Write U_i=span(W_i), and bar(a_i) for the image of a_i modulo U_i. Quotient the full representation by the direct sum of U_i. The selected labels have images h+/-bar(a_i), in disjoint branch-coordinate quotient spaces together with h. Let the following local condition be denoted LC_i: W_i plus t_i parallel copies of a_i is cyclic.

**At least two active label groups.** A lone selected label of a group (t_i=1) can be noncoloop in the full restriction only if a_i belongs to U_i: otherwise its private quotient coordinate is unique. If every lone label satisfies this, every active group spans h modulo the old vertices, and all labels are noncoloops (for a two-label group use the other group's span of h, and p_i+q_i=2h).

An old coloop x of W_i can be made noncoloop by labels only if their i-coordinate supplies a nonzero multiple of a_i in U_i, with a_i not spanned by W_i-x. Conversely if this holds and t_i=2, the difference of the two labels supplies 2a_i. If t_i=1, cancel the lone label's h-coordinate using another active group's labels modulo its old span. This supplies a_i up to old-span terms in other groups and protects x. Thus the full restriction is cyclic exactly when every LC_i holds: LC_i for t_i=1 includes a_i in U_i, and for t_i=2 the two copies are always noncoloops but cannot protect an old coloop unless their root direction is in U_i and uses that coloop.

The same conditions are sufficient for all graph inequalities. Old outside vertices were already handled. An inactive outside label sees at least two selected labels in the main white component and has no one-neighbor violation in its own detached cyclic components. An unselected mate of a lone label sees all selected labels of other groups, and at least one vertex of W_i intersect S_i: the latter intersection is nonempty because LC_i implies a_i in U_i, whereas an anticomplete W_i cannot span the root (anticomplete rank additivity). All these neighbors are in the main white component. Thus every such mate sees at least two. Conversely a fort satisfies all LC_i by the old-vertex tests. This proves equality in this case.

**Exactly one active group, one label.** The label has a unique h-coordinate and is a coloop. The graph white set is not a fort, as every outside label of another group sees exactly this one vertex in its white component (all old vertices of other branches are disconnected from that component).

**Exactly one active group, both labels.** If the selected labels are disconnected, another group's outside label sees one of them in each of two components, so W is not a fort. If they connect, i.e. W_i intersects S_i, graph fortness is equivalent to all LC_j: other groups' labels see both selected labels and obey the old-component inequalities above. In the vector restriction, cyclicity is equivalent to all LC_j plus a_i in U_i. Indeed otherwise p_i,q_i have independent images modulo all old vertices; if a_i is in U_i they are parallel modulo the old span, and their difference protects exactly the old coloops protected by the root copies. Under LC_i, the condition a_i in U_i is equivalent to W_i meeting S_i. One direction is anticomplete rank additivity. If a_i is not in U_i, LC_i forces W_i itself to be cyclic (adding a new independent direction cannot protect its coloops). Any vertex in W_i intersect S_i lies on an old circuit within W_i, which by the second branch assumption spans a_i, a contradiction. Thus the graph and vector tests again agree.

**No active labels.** Both conditions reduce to cyclicity of each W_i, since old subspaces are independent and inactive labels have no one-neighbor violation in their old components.

These cases cover all white sets, so cyclicity equals fortness, proving the theorem.

## 2. Branches with independently variable rank and order

Start with the complete graph minus a perfect matching on an even number m>=4 of quotient classes, all singleton except the class A={a,a'}. Opposite A is the singleton root s; all other classes are singleton. The exact corank-two theorem of Agent14 gives the dual N0 of rank two with these parallel classes. Inflate s by zero, one or two twins, all allowed by that theorem. Now subdivide the internal edge aa' by l>=1 vertices T.

The support is admissible in all three inflations. In the exact singleton criterion, a cyclic old witness with rank drop one upon deleting a,a' has remaining vertices of rank at most one. A remaining parallel class other than A can only be the inflated root class, which is anticomplete to A; a single remaining vertex from a different class is a coloop. With no remaining vertices the edge aa' is a bridge. Hence no detour witness exists. The positive-length subdivision theorem applies. This also proves the required root-inflation hypothesis after subdivision, since s is nonadjacent to both endpoints of the subdivided edge and all its copies stay true twins.

The dual N_i of the uninflated-root subdivided branch has rank l+2 and is rationally representable by the principal-extension rank theorem (the old rank-two dual is rational, and finitely many generic principal extensions exist over an infinite field, followed by duality). For old subset Z and U subset T, its rank is

    r(Z+U) = r_0(Z)+|U|+min(l-|U|,rho(Z)),
    rho(Z)=|Z intersect A|-r_0(Z)+r_0(Z-A).

The only possible circuits are as follows:

* If a circuit contains neither endpoint, rho=0 and no internal vertex is needed; it is an old triple of singleton classes. It spans s by the old rank-two formula.
* If it contains exactly one endpoint, minimal dependence requires exactly two other old vertices and all l internal vertices. To see this, three other old vertices already contain an old triple, while for an endpoint plus two other classes rho=1 and dependence starts exactly when U=T. Such a circuit has rank l+2, so spans s.
* If it contains both endpoints and no other old vertex, dependence first occurs at U=T, giving the circuit A+T of rank l+1. If there is one other old vertex, no new circuit occurs (with U=T the preceding circuit is already present; otherwise the set is independent). With two other old vertices, rho=2, and minimal dependence other than A+T first occurs at |U|=l-1; the circuit has rank l+2. With three or more other old vertices there is a smaller old triple. All circuits of this type other than A+T therefore span s.

The exceptional circuit A+T is anticomplete to s. Hence the second branch assumption holds. The branch dual is matroid-connected: old triples connect all singleton old classes (at least three), and circuits consisting of one endpoint, two distinct singleton classes and T join both endpoints and every internal position to them. Its rank l+2 and number m+1+l of old vertices can therefore be varied independently. For m>=6 the branch is biconnected and true-twin-free after subdivision (old nonedges distinguish the singleton classes, the removed internal edge separates a,a', and internal vertices have degree two while all old vertices have larger degree).

## 3. Large orthogonal components at any specified rank

Use two branches: the preceding branch of rank l+2, and a four-cycle rooted at any vertex (its dual U_(2,4) satisfies both root hypotheses by corank two). Apply the gluing theorem. The resulting graph is biconnected: each branch is biconnected; each pair of labels attaches to a closed root neighborhood of at least three vertices; after deleting any one vertex, each surviving branch still attaches to at least one of its labels, and the cross-label complete bipartite graph remains connected on surviving labels. It is also true-twin-free: old vertices within one branch cannot become twins because their old closed neighborhoods differ; old vertices of distinct branches are nonadjacent; the two labels in one branch are nonadjacent, cross labels have different old branch neighborhoods, and no label can be a twin of an old vertex (it is adjacent to the other branch's labels whereas that old vertex is not, if in its own branch; if in the other branch, the old vertex cannot share its old neighborhood).

Let C consist of the two labels and root of the four-cycle branch. Their vectors satisfy p-q=2a and every pair is independent, so C is a circuit. Its induced graph is a three-vertex path. Its antineighborhood H(C) contains exactly the entire large branch and the opposite vertex of the four-cycle. These two sets are anticomplete and span independent subspaces. Consequently the large branch is one matroid component of N|H(C), of rank l+2 and size m+1+l.

For each l>=1 the ambient dual rank is l+5, but m can grow without bound. Thus even a high-rank orthogonal component cannot in general be bounded in order or number of parallel classes by any function of ambient dual rank; arbitrary order persists on biconnected true-twin-free bases. This complements the [unbounded relevant packet rank family](escaped-pair-unbounded-rank-agent41.md), whose relevant component is a circuit of bounded order at each rank. Here relevance of the large component to a positive escaped-pair separation is NOT established. The result rules out a blanket order kernel for orthogonal components, not a rank-FPT algorithm using compressed representations or exploiting the more specific relevance condition.

The complete fort proof above is analytic; independent mathematical review and external priority remain open.
