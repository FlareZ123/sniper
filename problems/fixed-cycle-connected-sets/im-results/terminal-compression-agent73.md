# Linear-core compression of terminal networks, preserving the full weighted connected-set count

Agent73, 2026-12-05, issue #3775. Author-level analytic result; independent review and external priority pending. No new original-solution count. This gives a second, far smaller (in terminal deficit) exact maximizing-template bound for the full endpoint problem, not merely a limiting-probability bound.

## 1. Statement

A terminal network K is a finite simple connected graph with distinct terminals u,v such that K+uv is 2-connected (allow the single edge). Write r=|K|-2, p=the number of simple u-v paths, d=the number of simple cycles, D=binom(p,2)-d, and delta=r-p. Let

    B=delta+1+4 floor(D/3).

In each of the three nonempty terminal states choose the r internal vertices independently and fairly. Let U,V,Z be the probabilities that every selected component meets a selected terminal, with respectively u alone, v alone, both selected. Let F be the probability of actual connectedness with both terminals selected. Let E=2^(-r), and J=N(K-{u,v})/2^r, where N counts nonempty connected induced vertex sets.

**Theorem 1 (simultaneous weighted compression).** B>=0. There is a simple admissible terminal network K' with the SAME r,p,d such that all but at most max(2,3B) vertices are independent degree-two private twins on at most max(1,3B-1) core pairs, and

    a U'+b V'+c Z'+f F'+e E'+g J'
       >= a U+b V+c Z+f F+e E+g J                  (1)

simultaneously for every nonnegative real weight vector satisfying

    c+f>=max(a,b),          0<=g<=min(a,b).        (2)

The core includes the two terminals. It can be represented by a bounded rooted composition tree with at most B missing-direct/atomic-interior markers. In particular this is a constructive linear bound in delta and D, irrespective of p or the order of the input. If B=0 the comparator is just the direct edge with all remaining vertices private twins.

The full unweighted count N(K)=2^r(U+V+F+J) is included in (1). For a cone exterior on s extra vertices attached at u, the weighted objective for the actual glued connected-set count is U+F+2^(-s)(V+J), also included. The theorem asserts existence of a dominating compressed representative, not that every maximizer has this smaller core; equality transformations may remain.

## 2. Composition accounting and the marker budget

We use the author-level [Agent45 atomic decomposition](small-positive-deficit-agent45.md), exact b18db0aeb00e13892a80b8a6f417450b9f1c4c01, Theorem 1. Every edge of an admissible network is on a simple terminal path. D>=0; D is additive under parallel composition and invariant under a terminal tail. An irreducible positive-deficit atom has p_i<=4 floor(D_i/3), with D_i>=3. Its terminal edge is absent, its interior is connected, and both terminal degrees are at least two. The exact recursive parsing convention here is as follows.

At each network call include an optional direct terminal edge, then split the remaining graph by components after deleting the terminals. Each component with its incident terminal edges is a parallel branch, itself admissible. A singleton component is a two-edge path (a trivial twin). For a nonsingleton component having a terminal of degree one, peel that terminal edge to a new terminal c and recursively parse the remaining network. If neither terminal has degree one, the branch has no nontrivial parallel split or terminal tail, and therefore is a positive atom by the pinned decomposition. All these branches have disjoint interior vertex sets. This parsing terminates since a peeled tail strictly reduces internal order. Equivalently, to account for a singleton twin, use a tail followed by a network with the direct edge and no interior. This permits a finite parse tree of network nodes and atom leaves. A tail to a child network uses one fresh internal vertex; the only other internal vertices are those inside atom leaves.

Let t be the number of peeled tails, including the trivial ones in this accounting convention. There are exactly t+1 network nodes, each with a direct-edge flag. Let q be the number of these flags that are absent, so the number present is t+1-q. Let k be the number of positive atom leaves, with internal orders r_i and terminal-path counts p_i. Each present direct edge contributes one terminal path, each tail contributes one internal vertex but preserves path count, and parallel path counts add. Consequently

    r=t+sum_i r_i,
    p=t+1-q+sum_i p_i,
    D=sum_i D_i,
    q+sum_i r_i=delta+1+sum_i p_i<=B.              (3)

Here the final inequality uses sum_i floor(D_i/3)<=floor(D/3). Each positive atom has r_i>=1 and hence k<=sum_i r_i. These are exact identities, including when there are no atoms. In particular B>=0. Mark the q missing-direct network nodes and the k atom leaves; the atom interiors themselves cost sum r_i in the budget (3). There can be arbitrarily many unmarked direct nodes, so (3) alone is not yet a core bound.

## 3. Six-state identities and invariant weight cone

All six statistics are nonnegative, E<=U,V<=Z<=1, F<=Z and E<=Z. The inequality U,V<=Z follows by adding the other selected terminal to a valid selection. F and Z coincide when the direct terminal edge is present. For parallel branches indexed i, their interiors are independent. If the branch statistics are subscripted i, then

    U=prod_i U_i, V=prod_i V_i, Z=prod_i Z_i,
    F=Z-prod_i(Z_i-F_i), E=prod_i E_i,
    J=sum_i J_i prod_(h!=i) E_h.                   (4)

The F identity holds because a valid both-terminal selection is connected if and only if some branch connects the two terminals. A connected selection avoiding both terminals lies in exactly one interior. A direct edge is a branch with U=V=Z=F=E=1 and J=0.

For a v-tail v-c followed by a network H with terminals u,c, write its six statistics without subscripts on the right. The new statistics are

    U_t=(U+F)/2, V_t=(E+V)/2, Z_t=(U+Z)/2,
    F_t=F/2, E_t=E/2, J_t=(J+V)/2.                (5)

These follow by conditioning on the bit of c. In particular J_t includes the connected sets containing c but omitting both original terminals, exactly the V_H selections. A u-tail uses (5) with the terminal names exchanged.

When all branches except one in a parallel composition are held fixed, let U_o,V_o,Z_o,E_o,J_o be their aggregate statistics and Q_o=Z_o-F_o=prod_(other i)(Z_i-F_i). The coefficients inherited by the varying branch from a linear objective with coefficients (a,b,c,f,e,g) are

    a'=a U_o, b'=b V_o,
    c'=c Z_o+f(Z_o-Q_o), f'=f Q_o,
    e'=e E_o+g J_o, g'=g E_o.                     (6)

For the empty other aggregate take U_o=V_o=Z_o=E_o=1, F_o=J_o=0. All coefficients are nonnegative. Their sum c'+f'=(c+f)Z_o is at least a',b', and g'=g E_o<=a',b' by E_o<=U_o,V_o. Thus (2) is invariant under parallel propagation.

For the v-tail (5) the inherited coefficients for H are

    a'=(a+c)/2, b'=(b+g)/2, c'=c/2,
    f'=(a+f)/2, e'=(b+e)/2, g'=g/2.              (7)

Then c'+f'=(a+c+f)/2>=a',b', using f>=0,c+f>=b,a>=g. Also g'<=a',b'. The u-tail is symmetric. Hence every local operation that improves all objectives in (2) improves every such objective at the root, with no restriction on the depth or the fixed branches. The root weights are never required to be strictly positive.

## 4. First compression: sterile branches become twins

For every zero-deficit network we have

    J-rE <= 2-U-V.                                (8)

Indeed the direct edge satisfies equality. In a parallel composition the left side is sum_i (J_i-r_i E_i) prod_(h!=i) E_h. For the U-state, the events that branch i is invalid and all other interiors empty are disjoint for distinct i, so sum_i(1-U_i)prod_(h!=i) E_h<=1-U. Apply the same observation to V. This transports (8) under parallel composition. Under a v-tail the new left side is

    (J-rE+V-E)/2 <= (2-U-E)/2,

where r on the right refers to H. The new right side is 2-(U+F+E+V)/2, at least (2-U-E)/2 since F+V<=2. The symmetric tail is identical. By the zero-deficit case of the pinned decomposition there are no other cases. This proves (8) for all zero-deficit networks, not merely the sterile subfamily.

Call a tail branch sterile if its child subtree has no marked node or atom. The branch itself lacks the direct edge between its original terminals. By (3) applied to the branch as a network (its root is the one missing-direct node), D=0 and r=p. Replace it by r independent trivial twins on its original terminal pair. This has the same r,p,D, hence the same d. Its new U,V,Z equal 1, its F=1-E>=old F (the empty interior cannot connect a branch without its terminal edge), its J=rE and its E unchanged. By (8) and g<=min(a,b) the possible weighted J loss is at most

    g(J-rE)<=a(1-U)+b(1-V).

All other gains are nonnegative. Thus the replacement satisfies (1) for every local weight in (2). By (6)-(7) it does so globally. This replacement can be viewed as collecting all trivial twins at their parent node into one multiplicity group. It leaves the actual marker budget of the whole graph unchanged: every replaced subtree of the child has no markers, and a trivial twin is a tail to a direct-edge leaf.

If the entire parse has no marks, every tail branch is sterile, the root direct edge is present, and this step produces the claimed core of size two. In the remaining argument the active tree consists of the root and all paths to marks, with all sterile twin groups kept as multiplicities rather than child nodes.

## 5. Second compression: neutral direct-to-direct unary nodes

Suppose an active network node has its direct edge, t trivial twins at that node, and exactly one active branch, a v-tail to a child H which also has its direct edge. (The u-tail case is symmetric.) Replace this whole local network by H on the original terminal pair, renaming c to v, with t+1 further trivial twins at its root. The transformation preserves r and p: the removed direct edge contributed one path and the removed tail introduced one vertex; the t+1 replacement twins restore the exact contributions. It preserves D by additivity and tail invariance. Fresh twins and disjoint interiors ensure simplicity and admissibility. It removes one active network node without moving or deleting any mark. It may add edges incident to the renamed terminal, which is exactly allowed by the local terminal interface; no external edge involves an interior vertex.

Write U,V,Z,F,E,J for H. Since H has its direct edge, F=Z. The old local network N has

    U_N=Z_N=F_N=(U+Z)/2,
    V_N=(E+V)/2, E_N=2^(-t-1) E,
    J_N=2^(-t-1)(J+V+t E).

The new network N' has

    U_N'=U, V_N'=V, Z_N'=F_N'=Z,
    E_N'=E_N, J_N'=2^(-t-1)(J+(t+1) E).

The change of the local objective is exactly

    ((c+f-a)/2)(Z-U)
        +(b/2-g*2^(-t-1))(V-E) >=0.               (9)

The two factors Z-U,V-E are nonnegative; c+f>=a and b>=g. For a u-tail exchange a and b. Formula (9) is the essential full-count improvement: neither connected sets avoiding the terminals nor lower-order terms have been discarded. Inherited weights again satisfy (2). Repeat this contraction wherever possible. Each contraction removes an active node; both steps preserve all markers, and a newly merged twin group remains a private degree-two group.

## 6. Counting the reduced core

Assume q+k>=1. Every leaf in the remaining active tree is a marked missing-direct node or an atom leaf. Thus the number of branching vertices (outdegree at least two) is at most q+k-1; this follows from summing outdegrees in a finite rooted tree. An unmarked unary network node has a direct edge. Its unique active child is either an atom or a missing-direct network node, since otherwise the second compression applies. Each such child has at most one parent, so there are at most q+k unmarked unary nodes. The number H of active network nodes is consequently at most

    H<=q+(q+k)+(q+k-1)=3q+2k-1.

This is an upper bound even if marked nodes have outdegree at least two; counting them more than once can only enlarge the bound. The core consists of the two outer terminals, the H-1 fresh vertices for tails between active network nodes, and all atom interiors. Its size is

    H+1+sum_i r_i <= 3q+2k+sum_i r_i
                   <=3(q+sum_i r_i)<=3B.

There is at most one trivial twin group per active network node, each group on two core terminals. All these vertices are mutually independent outside the core and have precisely their two core neighbors. Different active node pairs are distinct: a child pair uses its own fresh tail vertex and one of its parent terminals; different subtrees introduce disjoint fresh vertices. If q+k=0 the first compression already gave the two-vertex core. This proves Theorem 1, including the simultaneous comparison (1) because each local step is independent of the chosen weights.

## 7. Exact optimizer at fixed terminal deficit and order

For fixed D,delta, nonnegative rational weights (2), and any p>=1, require r=p+delta>=0. Enumerate the finite core graphs of order at most max(2,3B), with ordered terminals, and all unordered support pairs with group multiplicities m_i>=1 (allow omitted groups via support enumeration). Alternatively enumerate the much smaller marked grammar of Sections 2-6, with a possibly zero multiplicity at a node. In the grammar, each twin adds one terminal path, increases r by one and leaves D unchanged, even through all enclosing tails and parallel splits. Thus for each grammar with fixed atom graphs and fixed direct flags, the base path count, base order and D are constants. Require admissibility at every node (a node lacking the direct edge and all active branches needs at least one twin). The only remaining numerical constraint is sum m_i=r-r_core, with the path count checked by the base invariant. This gives a fully explicit finite parameter-only list; no large-graph structural theorem is needed.

For a fixed core and the record of which twin groups are selected nonemptily, all connectivity and terminal-validity conditions depend only on this record and the selected core vertices. Each nonempty group has multiplicity 2^(m_i)-1. Thus the six unnormalized integer counts, and any rational weighted objective after clearing denominators, are bounded-length sums of terms c_S 2^(sum_(i in S)m_i), with the possible extra singleton term g sum_i m_i in the J count. This last sum is fixed within a template at fixed r, and differences across templates are constants. By the [Agent75 weighted-twin optimizer](weighted-twin-fpt-agent75.md), exact d5d58f130dd53c7713894d697918054c54c90139, Sections 3-4, or the explicit Presburger sign argument in [both endpoint bands](endpoint-bands-converse-agent73.md), exact 47807615282c41e5fb00ce86bc15b163b384b6f8, comparisons are finite Boolean combinations of linear constraints. Existential projection of strictly better feasible competitors and complementation give a finite-state representation of maximizing multiplicities. This yields an exact optimizer in f(D+|delta|+weight bit length) poly(p+r) bit operations for arbitrary admissible terminal networks, not just for graphs already known to possess a high-density kernel. A witness is constructed; it is not claimed that all maximizing networks are already compressed. For this corollary the weight bit length is included as a parameter, not hidden in a polynomial bound.

## 8. Application to all bounded endpoint budgets: smaller exact templates

Let T_C=C(C+1)/2, d=T_C+e, n=C+3+L, and fix L,b>=0, with e=b or e=C-b. Write j=0 or 1 respectively. The [Agent73 endpoint converse](endpoint-bands-converse-agent73.md), exact 47807615282c41e5fb00ce86bc15b163b384b6f8, provides a constructive comparator density >=1/2+2^(-h) for a computable fixed h (one may substitute any stronger explicit comparator). The author-level [Agent75 high-density endpoint theorem](endpoint-bands-terminal-stability-agent75.md), exact 26d4ddced28aeda185e344455f4cf9ef6415d728, Section 2, then provides, for all sufficiently large C, a maximizing bouquet with a large 2-connected block A of order a=n-s, bounded exterior order s, and a terminal pair u,v having a private twin class of linear size x. It has p=C+1+j and terminal deficit

    D=d_B-b                  for j=0,
    D=d_B+b+1                for j=1,             (10)

where d_B is the number of exterior cycles; delta=L-s-j. The following refinement shows that the exterior root must be one of u,v, including s=1.

Suppose s>=1 and the bouquet root w is outside the pair. The attachment point must maximize N_w(A): moving the same exterior to any other vertex preserves order and simple-cycle count, and changes total N by (N_w(exterior)-1) times the change of rooted count. The factor is positive. For sets containing w, other than singletons and those omitting every one of the x private twins, at least one of u,v must be selected. Thus N_w(A)/2^a<=3/8+o(1), uniformly even if w is itself a twin (in that case the omitted-twin event is empty). The exact terminal-rooted counts are (U+F)/4 and (V+F)/4 after normalization. Since F>=Z-2^(-x), it follows that U+Z,V+Z<=3/2+o(1). Since U,V<=Z, this yields U+V+Z<=9/4+o(1): when Z<=3/4 use 3Z, otherwise use 3-Z+o(1). The root-avoiding-both count J=o(1), because each private twin is isolated without u,v and all other connected sets then omit all those twins. Hence N(A)/2^a<=9/16+o(1). By the rooted gluing identity and N_w(exterior)<=2^s,

    N(G)/2^n <=2^(-s)(9/16)+(1-2^(-s))(3/8)+o(1)
              <=15/32+o(1),

contradicting the comparator. This argument also covers s=1. Therefore eventually the root is one of the terminals, say u.

If some exterior vertex is not adjacent to u, at least one exterior selection with root u is invalid, so N_u(exterior)<=2^s-1. The root-included density is then at most (1-2^(-s))/2. A root-avoiding set containing a private twin needs v, except for singleton twins, so its contribution is at most 2^(-s-2)+o(1), including the negligible exterior-only sets. This would give at most 1/2-2^(-s-2)+o(1), again impossible. Thus the exterior is a universal-root cone. Since s is bounded throughout by the pinned theorem, all these errors are uniform; the same reasoning shows

    N(G)/2^n <=1/2+2^(-s-2)+o(1), for s>=1.

Comparison with 1/2+2^(-h) therefore gives s<=h-2 eventually (if s=0 this holds for h>=2).

Now enumerate s=0,...,h-2 and every exterior graph on s vertices, coning it at u. Compute its exact d_B, and D,delta from (10); discard D<0 or B<0. The exact total count is

    N(G)=2^(r+s)(U+F+2^(-s)(V+J))+N(exterior-u),
    r=p+delta.                                   (11)

For s=0 the exterior term is zero and the formula is simply the count in A. The indicated weights obey (2), so Theorem 1 replaces A by a network with core order max(2,3(L-s-j+1+4 floor(D/3))) without decreasing the full exact objective, and with precisely the same order and cycle count. Even if the compressed A itself is not 2-connected, it is admissible and connected, and its gluing to the exterior is a legitimate competitor with the original budget. All enumerated competitors have the exact order and number of cycles by construction. Thus equality of the maxima, not merely an upper bound, follows. This proves an exact maximizing-template reduction for all fixed endpoint pairs with a concrete linear core bound in each exterior's terminal deficit, plus s exterior vertices. In particular small actual D gives a dramatically smaller core than the original h-dependent general high-density kernel. This reduces the search for additional explicit formulas to a finite list of small positive atoms and a marked tree; it does not assert that enumerating all large D values is inexpensive.

The previous endpoint theorem's Presburger and multi-affine corner results apply to these compressed maximizers as well. In fact for the limiting density the computation is especially simple: at each grammar twin group use its minimum admissible multiplicity or a limit of infinity. The limiting W_s=U+Z+2^(-s)V is multi-affine in 2^(-m_i), by (4)-(5), while root twins do not affect U,V,Z at all. The finite corner maximizing W_s can always be realized as a limit with p tending to infinity: let each infinity group grow proportionally, and if no group is prescribed infinity allocate all excess paths to root twins (which leave W_s unchanged). For any such sequence p=C+1+j, the grammar construction and (10) give the exact cycle budget, and taking the root twin group to infinity ensures F approaches Z and J approaches zero. If other infinity groups are prescribed, give a positive share also to root twins. Therefore the exact limiting density is the maximum of W_s/4 over these finite grammar/exterior corners. In particular this is a rigorous smaller computation of the dyadic limit, not a heuristic relaxation. The full finite-C optimizer (11), including root-avoiding sets, is stronger and does not rely on this limiting simplification.

## 9. Evidence and limits

The [stdlib literal diagnostic](../sims/terminal_compression_agent73.py) reconstructs networks by the stated parsing rules and verifies the six-state recurrences against exhaustive vertex-subset reachability, checks p and simple-cycle counts before and after the compressions by independent DFS, and checks all eleven generating rays of (2) (including E alone). To see these rays suffice, normalize c+f=1; the (a,b,g) polytope has vertices (0,0,0),(1,0,0),(0,1,0),(1,1,0),(1,1,1), and (c,f) ranges over a segment. The script tests all admissible labelled n<=5 networks with fixed ordered terminals, 1,200 seeded grammar constructions and 32 targeted active unary cases. The [executed output](terminal-compression-agent73.out) records 1,579 networks, 17,369 exact weight-ray comparisons, 1,099 zero-deficit inequalities, 448 sterile replacements and 68 active unary contractions, with literal cycle and core invariants all passing.

The proof of compression is analytic and uses only the explicit atomic decomposition as a graph-structural input; the application additionally uses the pinned high-density and comparator results. No census is used to infer the general theorem. None of these author-level dependencies have been promoted to independently verified here. All-equality classification for the smaller compressed templates and more explicit endpoint values remain research targets. External priority is not established, and the original count is unchanged.
