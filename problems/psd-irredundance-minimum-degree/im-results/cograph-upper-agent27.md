# Exact upper PSD parameters and hereditary equality on cographs

Agent27, 2026-12-03. Analytic companion to the [lower induced-packing theorem](cograph-packing-agent27.md). Independent review and scoped priority pending; no new numbered original count.

## Statements

For a nonempty cograph G with order n and q isolates, define sigma and m by the scalar cotree recurrences below. Then
    Zbar_+(G)=n+q-sigma(G),
    Z_+IR(G)=n+q-m(G),
where Zbar_+ is maximum size of a minimal PSD forcing set and Z_+IR maximum size of a maximal PSD-irredundant set. Together with the lower formulas this computes all four parameters in linear arithmetic operations given a cotree, using only small scalar states.

Let Y=K2 join 3K1, T=K1 join (P3 disjoint-union P3), W=K5,5. Then:
* Every nonempty induced subgraph of a cograph has Zbar_+=Z_+IR iff the cograph is induced-{Y,T,W}-free.
* Every nonempty induced subgraph has Z_+=Zbar_+ iff the cograph is induced-K2,3-free.
* Every nonempty induced subgraph has all four PSD parameters equal iff the cograph is induced-{K2,3,Y,T}-free.
* The largest difference Z_+IR-Zbar_+ among order-n cographs is max(0,n-4), attained for n>=5 uniquely (up to isomorphism) by K2 join (n-2)K1. The same extremum and uniqueness hold in the connected class. This gap can therefore be linear, in contrast to the earlier sharp lower gap floor(n/8).

The three upper obstructions have (Zbar_+,Z_+IR)=(2,3),(3,4),(5,6), respectively, and the forbidden characterization is hereditary, not a claim that every supergraph containing a witness has a strict gap.

## White predicates and scalar quantities

Use the fort criterion and predicates P,A from the [lower theorem](cograph-packing-agent27.md), restated here. A nontrivial connected fort is a connected vertex set of size >=2 such that every outside vertex has zero or at least two neighbors in it. For white set D, P(H,D) requires every seed a outside D to have a nontrivial connected fort through a within D+a; A(H,D) requires each such a either to have that fort or to have D+a dominating H. Both are monotone in D, and P implies domination. In particular P holds for a singleton D iff H is complete: every other vertex must form a two-vertex fort with that white vertex, hence be its adjacent true twin, forcing all vertices pairwise adjacent.

Define:
* m(H) = minimum size of any P-white set (minimum over minimal ones is identical).
* ell(H) = minimum size of a nondominating A-white set.
* gamma(H) = domination number.
* a(H) = minimum size of any A-white set, hence min(gamma(H),ell(H)).
* sigma(H) = minimum size of an inclusion-maximal set containing no nontrivial connected fort.
* h(H) = minimum size of an inclusion-maximal nondominating set containing no nontrivial connected fort.

The isolate correction is exactly as in the lower theorem: all P-white sets, and all maximal nontrivial-fort-free white sets, contain all isolates. Adding the q isolates to the seed complement gives ordinary irredundance or forcing respectively. Maximal ordinary PSD-irredundance corresponds to minimal P-white; minimal ordinary forcing corresponds to maximal nontrivial-fort-free white. Thus the two upper formulas follow by taking the smallest white sizes m and sigma. Every maximal nontrivial-fort-free white set satisfies P, because adding any outside seed creates a nontrivial fort through it. In particular m<=sigma, and by the lower theorem every such set has size <=alpha. A singleton maximal nontrivial-fort-free set exists iff the graph is complete: its maximality says every two-vertex extension is a fort, yielding the same true-twin criterion.

## Exact recurrences for ell, gamma, a

On K1, m=gamma=sigma=1 and ell=h=0. On a disjoint union A disjoint-union B,
    gamma=gamma_A+gamma_B,
    ell=min(ell_A+m_B,m_A+ell_B),
    m=m_A+m_B.

Indeed P is componentwise. For nondominating A-white sets, exactly one factor can be nondominating: if both were, a seed undominated in one factor cannot have a connected private fort, and adding it leaves the other factor undominated. When A is the nondominating factor, seeds there have precisely the local A condition, whereas all seeds in B need pure P witnesses since adding them cannot dominate A. Conversely those two local conditions suffice. This proves the ell recurrence, including existence.

For a join A join B that is complete, m=gamma=sigma=1, ell=h=0. For a noncomplete join let N be the set of its noncomplete factors. Then
    ell=min(ell_i : i in N).
A nonempty nondominating white set of a join lies in one factor, where it is nondominating; the global A predicate reduces to the local A predicate in that factor. Seeds outside this factor become dominating on addition, since both factors then contain a permitted vertex. Seeds inside it have only pure private forts, and their domination test is local. The empty white set satisfies A iff every singleton dominates, i.e. iff the graph is complete. A clique has no nonempty nondominating set, and by induction every noncomplete cograph has a nondominating A-white set of positive size (at a union use a nondominating A set in one factor and a P set in the other). This proves the noncomplete join recurrence. For gamma, any pair crossing a join dominates, so gamma=1 iff a factor contains a universal vertex, else 2. A union of two nonempty factors has no universal vertex. At every node a=min(gamma,ell), since all dominating sets satisfy A and all other A-sets enter ell.

## Exact recurrence for m

For a noncomplete join, the minimum P-white size m is the minimum of the following finite candidate list, omitting unavailable cases:

1. m_i for each noncomplete factor i; also 2 for each complete factor of order >=2.
2. 4 if both factors have order >=2.
3. 1+max(2,a_i) for each factor of order >=2.
4. 2 if a_A<=1 and a_B<=1.

For proof, a nontrivial connected pure fort in a join factor is a fort in the full join and conversely. For a mixed fort with nonempty permitted local sets U_A,U_B, the exact condition is
    (|U_A|>=2 or U_B dominates B) and (|U_B|>=2 or U_A dominates A).
Whenever possible, use the whole permitted union, which is connected and meets the required exterior-neighbor counts.

If all whites lie on one side with at least two vertices, global P is equivalent to local P on that side: its whites dominate locally and permit a mixed private fort for every seed in the other factor. A noncomplete join has no P-white singleton. Thus the smallest all-one-side sizes are exactly candidates 1 (for a complete factor choose two whites, possible only when its order is at least two). When both sides have at least two whites P is automatic and candidate 2 is attained. If one side has a singleton and the other at least two whites, seeds on the singleton side always have mixed private forts; seeds on the other side have mixed private forts iff their addition gives local domination, or else must use a pure private fort. Thus the criterion is exactly A on the larger-white side. By monotonicity its minimum size subject to >=2 is max(2,a_i), available when that factor has order >=2. If both sides have singletons, the same mixed criterion gives P iff each singleton satisfies local A: a seed makes its own permitted side size two, so only its own domination condition remains. Existence of a singleton A-set in a nonempty factor is equivalent to a_i<=1. These four mutually exhaustive white patterns prove the recurrence. The candidate list is nonempty for any noncomplete join.

## Exact recurrence for sigma (and h)

We prove simultaneously the simple formulas
    sigma(K1)=1, h(K1)=0;
    sigma(A disjoint-union B)=sigma_A+sigma_B, h=sigma-1;
    sigma(A join B)=1 if complete, else min(sigma_i : i noncomplete);
    h=sigma-1.

At a union, nontrivial-fort-freeness and ordinary maximality are componentwise. Any maximal nondominating fort-free set is nondominating in exactly one factor: if both are nondominating, at least one can be enlarged while remaining fort-free (because any maximal fort-free set dominates), still leaving global nondomination. If exactly one factor is nondominating, it must be maximal subject to nondomination and fort-freeness, and the other factor must be maximal fort-free. Conversely these local maximality conditions suffice. Therefore h=min(h_A+sigma_B,sigma_A+h_B)=sigma-1 by induction.

For a noncomplete join, any nonempty nondominating fort-free white set lies in one noncomplete factor, and maximality under nondomination reduces to the local property because adding a white to the other factor gives domination. Empty white is maximal nondominating precisely on a clique: a noncomplete graph has a nonuniversal vertex, whose singleton is nondominating and nontrivial-fort-free. Thus h=min(h_i : i noncomplete).

Let s=min(sigma_i : i noncomplete). For each such factor choose a maximal fort-free white set of size sigma_i>=2. It dominates that factor, so adding a vertex of the opposite factor creates a mixed fort; no addition within the factor is possible by local maximality. Thus sigma(parent)<=s.

Conversely, let D be any maximal nontrivial-fort-free white set of a noncomplete join. If D lies entirely in one factor, it must be maximal there; this factor cannot be a clique, because its maximal fort-free white set would be a singleton, and adding a nonuniversal vertex in the other (necessarily noncomplete) factor gives a fort-free pair. So |D|>=s. If it meets both factors, at least one is a singleton (two whites each already form a mixed fort). If the other has k>=2 whites, its local white set must be nondominating, otherwise there is a mixed fort. Moreover it must be maximal nondominating fort-free locally, since any extension preserving those properties would remain fort-free globally. Hence |D|>=1+h_i=sigma_i>=s. If both factors have singletons, at least one of the singleton sets is nondominating, and it must be locally maximal nondominating fort-free: otherwise a nondominating fort-free extension in that factor with the opposite singleton still has no mixed fort. Consequently h_i<=1 for a noncomplete factor, so sigma_i=h_i+1<=2 and |D|=2>=s. Thus sigma(parent)=s. The h identity follows by the already-derived join recurrence and induction.

The complete case is direct. This proves all scalar recurrences. The cotree algorithm stores order, completeness, universal-vertex flag, gamma, ell, m and sigma, in addition to the earlier lower states, and performs a bounded number of arithmetic operations per binary node. All formulas are exact, without use of the profile DP.

## Exact analysis of Y-free connected cographs

The following structural argument proves the hereditary upper classification and gives particularly simple upper formulas in the Y-free class.

First consider cographs with alpha<=2. Cliques have m=sigma=alpha=1. A noncomplete connected such graph is a join, and any white pair with one vertex from each factor satisfies P by Lemma 1 of the lower theorem: every nondominating pair in a cograph with alpha<=2 consists of adjacent true twins. Thus m=2 (one white is impossible), and m<=sigma<=alpha=2. Disjoint union adds all white quantities. In particular for every connected cograph of alpha<=2 all four PSD parameters coincide.

Now let G be connected Y-free with alpha>=3, and use its canonical join into complement components. Choose a factor H containing an independent triple. The remaining factors together induce an independent set (otherwise an edge there and the triple form Y). There can be only one such remaining factor I, since distinct join factors have all cross edges. Thus G=H join I_r with I_r independent and r>=1. H contains no claw K1 join 3K1: a vertex of the opposite factor joined to a claw produces Y. Every connected component of a claw-free cograph has alpha<=2, because a connected cograph with alpha>=3 is a join and a vertex opposite an independent triple gives a claw. If H contains an edge, r<=2, else that edge and three vertices of I_r form Y. If H is independent then G is complete bipartite. This exhausts the high-alpha connected case.

For complete bipartite G=K_{b,c}, b,c>=2, the independent factors have m=sigma=their order, ell=order-1, gamma=order. The recurrences give
    sigma=min(b,c), m=min(b,c,4).
If one factor is a singleton (a star), sigma=m=max(b,c), also correct for K2. Thus upper equality fails in complete bipartite graphs exactly when both parts have at least five vertices, equivalently when they contain K5,5.

For the other case H contains an edge and r<=2. Its components are cliques or connected noncomplete cographs of alpha two. Every component has m=sigma=alpha as proved above. A noncomplete alpha-two component has ell=1: choose any nonuniversal white vertex; any seed with a nondominating two-vertex permitted set has a true-twin fort, so A holds. A clique has ell=0. It follows by the union recurrence that
    m(H)=sigma(H)=alpha(H), ell(H)=alpha(H)-1.
Write u for the number of noncomplete components of H having a universal vertex. Each clique has gamma=alpha=1; each connected noncomplete alpha-two component has gamma=1 if universal, else 2 (one vertex per join side suffices). Thus gamma(H)=alpha(H)-u.

If r=2, the independent two-vertex side gives a P-white pair and a maximal fort-free white pair; hence m=sigma=2. If r=1, H has alpha>=3 and at least two components, so a(H)=min(gamma(H),alpha(H)-1)>=2. The join recurrences simplify to
    sigma(G)=alpha(H),
    m(G)=min(alpha(H),1+a(H))=min(alpha(H),gamma(H)+1).
In this case the upper gap is exactly max(0,u-1). In particular if G is also induced-T-free, H has at most one noncomplete component: every connected noncomplete graph contains an induced P3 (take the first three vertices of a shortest path between nonadjacent vertices); two such components plus the opposite singleton give T. Therefore u<=1 and upper equality holds. The proof does not assert that every graph containing T has positive gap, only that T itself does and that T-free suffices in this case.

Consequently any cograph avoiding Y,T,K5,5 has upper equality, componentwise. Since the property of avoiding these graphs is hereditary, all its induced subgraphs also have equality. Conversely:
* Y has sigma=3,m=2, hence upper values 2,3.
* T has H=2P3, alpha(H)=4, gamma(H)=2, u=2, so sigma=4,m=3 and upper values 3,4.
* K5,5 has sigma=5,m=4, hence upper values 5,6.
These establish the exact forbidden-induced-subgraph characterization. They form an induced-subgraph antichain (K5,5 is triangle-free, while Y,T contain triangles; T is Y-free by the displayed cone structure). No finite enumeration is needed.

## Middle equality and all-four hereditary equality

The lower theorem gives Z_+=n+q-alpha. Thus middle equality Z_+=Zbar_+ is equivalent to alpha=sigma. If a cograph is induced-K2,3-free, then induction on its cotree proves this: for a union both values add; for a join with two noncomplete factors, their alphas are at least two and neither can be at least three, since an independent triple on one side and pair on the other give K2,3. Hence both equal two, so sigma=alpha=2. With one noncomplete factor the join simply inherits both values from it; a complete join has both one. Conversely K2,3 itself has alpha=3,sigma=2, so middle equality fails on that induced graph.

Combining lower, middle and upper hereditary equality gives the forbidden set X,K2,3,Y,T,K5,5, where X=(K2 disjoint-union 2K1) join itself was the earlier lower obstruction. Both X and K5,5 contain K2,3 (choose independent pair and triple in opposite factors). Thus they are redundant and the exact set is K2,3,Y,T. Neither Y nor T contains K2,3: in Y an induced bipartite nonstar cannot contain a universal clique-side vertex, and the other side is edgeless; in T it cannot contain the cone vertex, and the remaining components are paths of order three. This also characterizes the hereditary equality of just the two irredundance extrema, since their equality forces equality throughout the universal chain.

## Sharp upper gap and uniqueness

For n>=5 the connected graph K2 join I_(n-2) has sigma=n-2 (noncomplete independent factor), m=2 (two clique whites). Thus Zbar_+=2, Z_+IR=n-2, gap n-4.

Conversely a connected noncomplete graph has m>=2, so Z_+IR<=n-2. A connected cograph with Z_+=1 has alpha=n-1 by the lower theorem, hence is a star (all edges incident to the one remaining vertex, connectedness requires every leaf adjacent). Stars have upper equality. Thus a positive upper gap forces Zbar_+>=Z_+>=2, proving the upper bound n-4. Cliques have equality; no connected graph of order <=4 has positive gap by the same bound. For n>=5, equality of a positive gap requires m=2, Zbar_+=2, Z_+=2, alpha=n-2.

To classify this equality case, take a factor H of the canonical join containing an independent set of size n-2. At most two vertices lie outside H. If two lie outside, H is exactly independent n-2, and the graph is K2 join I_(n-2) or K_(2,n-2). In the latter sigma=min(2,n-2)=2, giving upper forcing n-2>2, impossible. If one lies outside H, then H has order n-1 and alpha=n-2. Its edges are all incident to one vertex outside a maximum independent set. H is disconnected because it is a nonsingleton canonical complement-component factor of a cograph. Consequently H is a star K1,s plus t isolates, with s,t>=1 and s+t=n-2. For this H, m=sigma=s+t=n-2 (each star has m=sigma=s and isolates add one), ell=n-3 (ell(star)=s-1, ell of isolates from the union rule), gamma=1+t>=2. Hence a(H)>=2 and the cone recurrence gives m(parent)=min(n-2,1+a(H))>=3, contrary to m=2. This proves uniqueness in the connected class.

For disconnected graphs all four parameters add componentwise. Every positive-gap component has order at least five and gap at most its order minus four. Summing proves the same n-4 upper bound when n>=5; if any positive-gap component fails to use all n vertices the inequality is strict. The zero-gap case cannot attain positive n-4. Thus the extremizer is unique among all cographs, and the maximum is zero for n<=4.

## Diagnostics and priority

Run `python sims/psd_cograph_upper_agent27.py --max-order 12 --literal-order 8` from the problem directory. Exact upper scalar states agree with the general modular-profile algorithm on all 65,031 unlabeled cographs through order 12 and with direct PSD closure/seed enumeration on all 809 through order 8. The forbidden pattern bit recurrences give 14,190 obstruction-free equality tests, all PASS; the three witnesses produce the exact stated upper values. These are diagnostics, not the proof.

The definitions originate in Curtis–Flagg–Hogben arXiv:2509.18486v1 Section 3.1. The earlier Agent13 twin-inflation and Agent3 edge-wing work already includes various upper/lower separations and is not superseded; the new claims here concern all-order scalar upper recurrences, hereditary forbidden patterns, and exact order-extremizer uniqueness on cographs. A broad scoped priority search is still pending; the companion results are not counted as separately numbered open-problem resolutions.
