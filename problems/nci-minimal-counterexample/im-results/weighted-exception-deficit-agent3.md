# Weighted completion-deficit scheduling for one-zero NCI

Agent 3, 2026-12-05, issue #3532. Author-level analytic sufficient conditions, not a proof of the unrestricted single-zero problem or either minimum-order original. Independent review and external priority remain pending. This strictly extends the unit-exception forest schedule and admits nonunit weights of both kinds, arbitrary negative-atom hyperedges, and a larger class of genuinely branched three-dimensional complexes.

## 1. Notation and exact reduction

Use [the two-layer theorem](two-layer-one-exception-agent3.md) (exact blob 0b0912851883ef36c039fa2234117ae120bdf99d) and [the antichain quotient](antichain-forest-agent3.md), Theorem 1 (exact blob 3197ee9abbb4cd8eba3775c44750cdde49bb281c). In the order-dual game F is a finite lattice with bottom 0 and top U, allowed proper nonzero x have -mu(0,x) nonzero, and U is the unique forbidden nonzero row. A positive or negative literal move toggles the principal upset of its label, respectively when absent or present. The target is all nonzero rows.

Remove all coatoms B and then the maximal remaining layer E, leaving P. Let A be the minimal rows of P and Y the nonminimal rows with nonzero **upper** weight w_x=-mu(x,U). Assume Y is an antichain. Write m=|B|, C=m-1, d_x=|B intersect up(x)|, M_x=m-d_x, k_e=d_e-1, K=sum_E k_e, I_x=sum_{e>=x} k_e, K_x=K-I_x. Put alpha_x=I_x, beta_x=d_x-1 for proper nonzero rows. With h_x=sum_{p in P,p>=x} w_p, the previous results give

    h_x=alpha_x-beta_x,
    sum_{p in P} w_p=K-C,
    G_x=[-M_x,K_x]=[-C+beta_x,K-alpha_x].

For E and B the h formula gives zero. Do not apply it at U. In the exact compressed graph on R=A union Y, an atom a adds its own bit and J_a={y in Y:a<=y} if all those bits are absent and current weighted balance W is in G_a. An exceptional row y toggles just itself, with its positive-prestate balance in G_y. Every such edge lifts to literal moves; when R is full the remaining neutral rows and two buffer layers can be completed. We use only positive atom additions but allow either polarity on Y and the buffers.

## 2. Weighted certificate

**Theorem.** Suppose every exceptional weight w_y is positive. There is no sign or magnitude restriction on atom weights, which are integers. Let A_- be the negative atoms and fix any ordering a_1,...,a_s of A_-. Write c_i=-w_{a_i}>0. For y in Y put H_y={a in A_-:a<=y}. Assign y with H_y nonempty to the last atom of H_y in the fixed order. Let r_i be the sum of weights of exceptions assigned to a_i, and define

    delta_i=max(0,c_i-r_i),
    D=sum_i delta_i,
    L=max( D, max_{1<=i<=s}(c_i-1+sum_{j>i}delta_j) ).     (1)

For s=0 the inner maximum is omitted, so L=0. If M_x>=L for every x in A union Y, then F wins literally with every retained atom added exactly once and never subtracted. One may weaken the requirement on nonnegative atoms to M_x>=max_i(c_i-1,0), since they are all processed before any deficit tail. For the sign-reversed theorem, if all w_y<0, use weights -w_x in (1) and replace all lower-capacity conditions M_x by K_x.

The certificate is sufficient, not necessary. It uses only an ordering of negative atoms and their weighted support hypergraph, not any reachability search. The compressed word uses at most |A|+sum_a |J_a|+|Y| edges. In particular it has polynomial length for fixed residual height after exact lifting.

## 3. Pairwise and reset bounds

For distinct atoms p,a, let j=p join a. If j is proper then h_j is exactly the sum of weights of exceptions above both atoms, since j is nonminimal (or lies in E or B). Thus w_p<=h_p-h_j, by positivity of all other exceptional weights, and

    w_p <= (I_p-I_j)-(d_p-d_j) <= I_p-I_j <= K_a.         (2)

The last inequality follows because the E-sets above p and a intersect precisely in the E-set above j, and their union is a subset of E. If j=U the E-sets are disjoint, and w_p<=h_p<=I_p<=K_a. This proves (2) also at that boundary. In particular every positive atom weight fits the upper guard of every distinct atom.

If y in Y and a is an atom not below y, their join j is strictly above y. Since Y is an antichain, h_j=0 for proper j, so I_j=d_j-1<=d_y-1. Consequently

    w_y=h_y=I_y-d_y+1 <= I_y-I_j <= K_a.                (3)

For j=U, use w_y<=I_y and disjoint E-sets. Thus a retained exception's positive weight fits the upper guard of every atom not in its support.

Consider adding atom a at balance b in G_a, with all J_a absent. The addition sets J_a present. Choose any set of those exceptions to retain and reset all the others by negative singleton moves, in any order. If the final balance b' is >=-L, every reset is legal: its positive-prestate balance (i.e. after that removal) is at least b', because all exceptional weights are positive. For y being reset, it is at most

    b+h_a-w_y <= K_a+h_a-w_y
              = K-I_y-(beta_a-beta_y) <= K_y.           (4)

The lower guard holds by M_y>=L. Notice that (4) permits arbitrary positive exception weights, not just unit weights. This bound is what allows greedy retention without requiring the temporary balance after the atom addition to stay within the final deficit budget.

## 4. Constructive scheduling proof

All exceptions begin absent. Process the zero atoms first and reset every incident exception, maintaining W=0. Next, while there are both positive and negative atoms remaining, use the next positive atom whenever W<=0 and the next negative atom (in the fixed ordering) whenever W>0. Reset all incident exceptions. A positive atom begins with nonpositive W, so its upper guard is automatic; it can cross zero with overshoot at most its own positive weight. A negative atom is taken at integer W>=1, so a crossing to negative balance is at worst 1-c_i. As long as balance is negative during this interleaving, its magnitude is bounded by the most recent negative crossing; positive steps move toward zero. As long as it is positive, it is at most the most recent positive crossing weight; negative steps move toward zero. By (2) the positive bound lies in every unprocessed atom's upper guard. The lower bound is within L (or the stated weaker condition for nonnegative atoms). All resets are legal by (4).

If negative atoms are exhausted first, append the remaining positive atoms, resetting all incident exceptions. Before adding a, the missing weights are the nonnegative remaining atom weights and all exceptional weights, and include h_a. Hence W<=K-C-h_a=K_a-M_a, giving the upper guard even if the positive tail has a large cumulative weight. The lower bound only improves. All resets satisfy (4). This finishes the atoms in this case.

Otherwise all nonnegative atoms have been processed. Continue the fixed negative ordering, starting after its already processed prefix. At each a_i, the exceptions assigned to a_i have no unprocessed atoms above which they lie, except a_i itself. They are all incident to a_i and all absent. After adding a_i, retain a subset of these exceptions chosen by the following rule. Begin at b-c_i, where b is the pre-addition balance. If it is nonnegative, retain none. Otherwise take the assigned exceptions one by one until the balance is nonnegative or all are taken. Reset every other incident exception. The resulting balance b' satisfies one of:

- b'>=0 with b'<=b if no credit is taken;
- b'>=0 with b'<w_y for the last retained exception y, since just before that credit the balance was negative;
- b'<0 and b'=b-c_i+r_i>=b-delta_i, if all assigned credit was taken and the balance is still negative.

Every retained exception lies above only processed atoms: its other negative endpoints were processed earlier and all nonnegative atoms are already processed. It therefore cannot block any later atom addition. All incident exceptions of an unprocessed atom are absent. When b>0, its upper bound is supplied by the last positive atom from the interleaving or by a retained exceptional weight from a prior crossing, and (2) or (3) gives its upper guard. When b<=0 the upper guard is automatic.

For the lower guard, if the tail starts at W>=0, cumulative negative deterioration is at most the sum of its delta_i, hence <=D. If the interleaving ends at W<0, let a_k be the last negative crossing. Then W>=1-c_k at the start of the tail, and the remaining deficits total at most sum_{j>k}delta_j, even if additional negative atoms were processed before the tail started. In either case all subsequent negative balances are >=-L by (1). The same bound holds at the end of each atom's reset operation, so (4) justifies every reset. This proves the claimed schedule without assuming any monotone connectivity of the compressed graph.

Finally every atom is present. Fill the missing exceptional bits in arbitrary order. Their positive weights increase W from >=-L, and before adding y the missing weights include w_y=h_y, so W<=K-C-w_y=K_y-M_y. Every final singleton guard holds. The exact quotient lifts and completes the literal word. Each atom is added once; each incident exception is reset at most once per atom addition, and each exceptional row is finally filled at most once. This proves the edge-count bound.

For reflection, put w'_x=-w_x, alpha'_x=beta_x, beta'_x=alpha_x, K'=C, C'=K, so the guard is -G_x and the same h and total identities hold. Both primed incidence parameters are monotone decreasing up the lattice. For distinct atoms, with all original exceptional weights negative, w'_p<=-(h_p-h_j)<=d_p-d_j<=M_a (proper j); if j=U use disjoint B-sets and w'_p<=d_p-1. For a not below y, similarly w'_y<=d_y-d_j<=M_a for proper j, and disjoint B-sets when j=U. These are precisely (2),(3) for the primed upper capacities. All remaining arguments depend only on the numerical identities and guards. This proves the sign-reversed version without claiming that the order-dual lattice has the same forbidden row.

## 5. Unit-cost specialization, bootstrap seeds, and a geometric corollary

If every negative atom has weight -1, then L=D is just the number of atoms not last in any nonempty H_y. Equivalently, the smallest such D over atom orders is the minimum number of seeds in the following hypergraph closure process: start with those seeds, then repeatedly adjoin an atom when all other vertices of some incident hyperedge H_y are already present. An order gives its uncredited atoms as a seed set whose closure contains the whole order. Conversely put any closing seed set first and then take its closure order; every later atom is last in a hyperedge, so D<=number of seeds. This proves equality. For edges of size <=2 with singleton anchors, D_min is exactly the number of unanchored graph components. The old unit-forest theorem is recovered, now allowing arbitrarily large positive exceptional weights. The certificate also treats higher-cardinality hyperedges and nonunit negative costs. Optimizing (1) is not required for a proof; any certified order suffices.

**Corollary.** Let X be a disjoint union of finite pure three-dimensional simplicial complexes and arbitrary graph components (isolated vertices allowed). In each pure component assume every vertex link has Euler characteristic <=2 and every edge link has Euler characteristic <=0. If chi(X)=1, the augmented face lattice of X wins literal left-linear NCI.

Indeed all proper faces are allowed by their Boolean lower intervals; chi(X)=1 makes the artificial top the unique forbidden row. B consists of maximal faces, E consists of triangles of the pure components and nonisolated vertices of the graph components. In P are just the vertices and edges of the pure components; their upper weights are 1-chi(link). Every edge weight is positive, every vertex weight >=-1. The exceptional set is the edge antichain. The negative-atom graph has unary anchors at edges to nonnegative vertices. In each pure connected component which contains a nonnegative vertex, every negative connected component meets a nonnegative vertex by some edge (take the first such vertex on a shortest path). Thus D_min is the number of pure connected components all of whose vertices have weight -1.

For x outside such an all-negative component, that component contributes a coatom not above x. For x in an all-negative component, it also contributes at least one coatom not above x: no vertex can belong to every tetrahedron in any pure component under the edge-link hypothesis. Otherwise the component is a cone at that vertex v, and for an edge e not containing v (there is one in any tetrahedron), link(e) is a cone at v, of Euler characteristic 1, contradiction. For an edge x the same conclusion follows from either endpoint. Hence M_x>=D_min for all negative atoms and exceptional edges. Use the unit-cost theorem with a rooted forest order and (1). The weaker condition on nonnegative atoms needs only M_x>=0.

This strictly extends the closed normal 3-pseudomanifold corollary: no triangle-degree-two, edge-link-cycle, vertex-link-surface, manifold, or normality assumption is needed. A concrete new example glues three copies of a suspension of a triangulated torus along one common triangle, each copy using a different one of the three common vertices as its singular suspension apex; the other two are the ends of a torus edge. No other vertices are identified. The shared triangle has six incident tetrahedra. Each common vertex link consists of one torus and two spheres glued along their common link edge, so chi=0+2+2-2=2; other vertex links have chi<=2. Each common edge link consists of three circles glued along a common point, so chi=0+0+0-2=-2 and its exceptional weight is 3. Other edges have circle links. The union has Euler characteristic 3*2-2=4. Adjoin a disjoint bouquet of four simplicial circles, with Euler characteristic -3, to get chi=1. The earlier theorem requiring unit exception weights and a pure closed normal pseudomanifold does not apply to this branched example. The weighted theorem does.

## 6. Exact reproduction and remaining frontier

Independent standalone literal constructor/replayer (Python 3 standard library) [nci_weighted_exception_agent3.py](../sims/nci_weighted_exception_agent3.py), exact blob 069bc51d10a33c0e4e2a946378db77a009324cc9. The implementation recomputes both lower and upper Mobius recursions, independently implements central-fiber swaps, compensated neutral preparation and exact singleton lifting, and checks every literal guard twice, including an independent replay of the completed word. It never uses BFS to find a winning word. It computes a deterministic greedy sufficient order by current weighted completion deficit, with no claim of optimality. For clarity the code uses the stronger all-retained capacity condition; the topological example satisfies that version too.

Run:

    python3 nci_weighted_exception_agent3.py

Local output (seed 351203):

    random [173, 381] multi [4, 145] nonunit [8, 50] literal moves [15855, 65749] maxword [395, 661] capacity rejected [0, 0]
    structured 1 (1561, 3, 3, 4, (2, 2, 0, 25765))
    structured 1 (1561, 3, 3, 4, (2, 2, 0, 27153))
    structured 1 (1297, 3, 3, 4, (4, 4, -1, 19809))
    structured -1 (1077, 3, 3, 4, (3, 3, 0, 13293))
    structured -1 (1093, 3, 3, 4, (2, 2, 0, 12517))
    structured -1 (1045, 3, 3, 2, (5, 5, -3, 12143))
    branched 3-complex (501, 27, 129, (0, 0, 0, 14673))
    PASS

The two random counts are schedule replays in the direct and reflected signs, not necessarily distinct underlying complexes (empty Y can satisfy both). The structured tests neutralize the unwanted core rows of a 4-sphere boundary and adjust selected triangle/vertex link Euler characteristics by attaching cones or joins with a bouquet of two circles; they have true size-three exception supports, maximum negative cost 3, nonunit exceptional weights and comparable neutral rows. The tuples give lattice order, maximum support, maximum negative cost, maximum absolute exception weight, then (D,L,minimum final atom-step balance,literal length). The branched example uses a periodic 3x3 triangular torus grid. Finite tests support the proof, not a census or proof of its unrestricted generalization.

Remaining: mixed-sign exceptional antichains, arbitrary incomparable same-sign weights without the capacity certificate, comparable exceptions, arbitrary dimension-three complexes, and the original minimum-order questions. No minimum bound or verified-solution count changes.
