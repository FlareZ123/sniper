# Equality structure of unrestricted weighted-tree product hosts in the thin regime

Agent 110, 2026-12-09. Author-level theorem; independent review and external priority pending; no new original-problem count. Uses the [unrestricted weighted-tree product order theorem](unrestricted-tree-products-agent110.md) (immutable blob 8ef779f1969fd9cacdb5394c0c96c3df264645bb), [weighted-cube rigidity](unrestricted-product-hosts-agent110.md) (cfe2fb22c695da103d4c4a70a71955cdfc947b37), and A41's [modular clamps](nested-modular-fibers-agent41.md) (e57a996298a24609ed591ef1473d03ac778895ea). We prove the new equality arguments without assuming partial-cube ambient geometry.

## 1. Statement

Let the entire medico locus (vertices p for which every triple p,x,y has a unique median) have weighted metric equal to a Cartesian product of nontrivial positively integer-weighted trees T_i. Set B_i=1+sum_e(2w_e-1), g_i=#heavy edges (weight >=2), c_i=#nonempty heavy-forest components, z_i=#weight-two edges, c2_i=#nonempty weight-two forest components, and D_i=5g_i+c_i-z_i+c2_i. Suppose product_{j!=i} B_j>6 for every i (in particular any product of at least four nontrivial factors). Then the exact minimum order is product_i B_i+sum_i D_i and **every minimum host is a partial cube**. The following recipe describes every minimum host up to graph isomorphism. It also describes all hosts of this order with canonical base sizes B_i in regimes where this order is minimum; the strict hypothesis ensures those sizes automatically.

For each tree build a base by replacing each light edge by a unit edge and each heavy edge of weight w by the thin ladder lattice C_w times C_2 (rank w, 2w vertices), gluing at original tree endpoints. The total base H is their product.

Choose local chain occurrences. A ladder is the ideal lattice of a chain a_1<...<a_{w-1} and an incomparable singleton b.

* Weight two: two full chains with opposite middle points.
* Weight w>=4: two short length-two chains L and R, at the bottom square (add b then a_1 starting at empty) and the top square (add a_{w-1} then b starting at {a_1,...,a_{w-2}}).
* Weight three: the same two short chains; or one full chain (a_1,a_2,b) and complementary bottom short chain (b,a_1), or the dual at the top; or the two full chains (a_1,a_2,b) and (b,a_1,a_2).
* Light edge: zero, one or two occurrences of its entire unit edge.

Partition occurrences into nonempty labeled fibers, each with at most one occurrence per block and connected union. For each endpoint v of edge e let t_ev count labels using e and also another incident edge at v. Let k_v count all distinct crossing labels there. Put b_e=0 for light, 2 for weight two, 1 for weight>=3; b_v*=max_{e incident v} b_e (zero for empty). Require:

    Each light occurrence crosses at both ends.
    Each heavy e=uv has two lengths d_1,d_2 satisfying
      d_1+d_2 = 4+(t_eu-b_e)_+ +(t_ev-b_e)_+.                 (1)
    At each tree vertex v,
      sum_e min(t_ev,b_e)-k_v = sum_e b_e-b_v*.               (2)

The full-plus-short rank-three type requires double crossing at the common terminal and the two-full type double crossing at both. Every crossing label at v touches a common maximum-cap heavy block whenever any label crosses; at most two labels cross at v, none at a purely light junction.

For each local fiber attach one new residual leaf, choosing arbitrary fixed horizontal points in the other base factors. New vertices are a copy of the fiber at that leaf, with induced horizontal edges and corresponding vertical edges to base. Distinct leaf copies have no edges between them. The recipe gives exact minimum order and entire prescribed medico locus. Conversely every minimum host under the strict hypothesis has this representation. This is classification by finite local chain and incidence data, not an enumeration of unlabelled types.

## 2. Equality forces minimal thin bases and saturates local charging

The unrestricted order theorem yields h_i>=B_i and local linear objective lower bounds for every positive complementary weight P. When P>6 its proof (virtual tag payment and component optimization) is strict if any |P_e|>2w_e or if the local base has extra points outside the skeleton. At the stated hypothesis each actual complementary product is >6, hence h_i=B_i and the base is the tree amalgamation of thin modular lattices having two elements at every strict rank. These are distributive by the intrinsic thick-clamp theorem. Thus each local base H_i is median and all its vertices are intrinsic medicos. Each actual projected residual family has exact cost L_i=D_i: product fiber charging gives |G|>=product_i B_i+sum_i L_i, while the rank-port lemma with all heavy edges active and no virtual tags gives L_i>=D_i separately.

Fix a local factor. There are no mixed base points, so pieces in the rank-port proof are individual edges. A nonconstant projected fiber F_q is connected and isometric. Its active edges (positive projection rank span d_qe) form a connected subtree with necessary junctions. For active e its projected K_qe equals its intersection with the actual skeleton block (under the block-coordinate identification): outside points project to endpoints, and a connected fiber reaching such a point from a different projection contains the endpoint. These intersections are isometric sublattices by the projected clamp criterion of the order theorem. Counting gluing at junction roots gives

    |F_q|=1+sum_{e active}(|K_qe|-1)>=1+sum_e d_qe.

Write f_e=sum_q d_qe, n_e=#active tags at e. The rank-port proof gives

    L >= sum_e(f_e+n_e)-sum_v(sum_e t_ev-k_v)
      >= 6g-sum_v(sum_e min(t_ev,b_e)-k_v)
      >= 6g-sum_v(sum_e b_e-max_e b_e)
       = 5g+c-z+c2 = D.

The heavy local bound in the second line is f_e+n_e>=6+sum_{v endpoint}(t_ev-b_e)_+, and a light edge contributes f_e+n_e>=sum_{v endpoint}t_ev. These are exactly the single-edge pieces of the proved port lemma. All inequalities are equalities since L=D. In particular every active intersection has |K_qe|=d_qe+1; a shortest path from its minimum to maximum is saturated and includes every point, hence K_qe is a chain. Every fiber is therefore an isometric tree of chain-segments glued at terminals along a subtree of T. Equality gives (2) at every junction and the exact heavy and light per-edge bounds.

## 3. No redundant rank-one tails; two chains per heavy block

A rank-one heavy-block intersection is a convex unit edge containing at most one original terminal. If its fiber has no other active block it obstructs no skeleton point by projected clamps and can be dropped. Otherwise it is a pendant tail at its sole terminal, and deleting the nonterminal vertex leaves an isometric tree of saturated chain-segments: the unique block route between any two points uses the same block distances as in the base, and the included chain distances are those block distances. The smaller fiber is closed under every original tree-root median, since on each traversed block the root projects to an endpoint and the relevant chain pair's median is their minimum or maximum (or an intervening terminal). Its projection on every other block is unchanged, and the modified projection is singleton, hence still never fails a clamp. All local passing roots and obstructions are unchanged. The rank-port lower bound applies to arbitrary indexed families with the isometric/root-closure properties, not just nested residual quotients. The strictly smaller L contradicts L=D. Thus every active heavy intersection has span>=2.

On each heavy edge two distinct failed-clamp tags are necessary (thin local rank lemma). Choose two, and consider adding any other active tags. For weight two the selected pair costs at least six and its cap-two excess is zero. Each extra tag of span d>=2 costs d+1, but adds at most two to the excess, so gives strict inequality. For weight>=3 let t in {0,1,2} count endpoints crossed by both selected tags. Their span costs total at least six and underpay 6+t by at most one: if t=2 both contain both terminals, both spans are w>=3 and cost at least eight; if t<=1 the assertion is immediate. Each extra tag contributes d+1, and its addition increases the excess by at most the number p of crossed endpoints. If p<=1 this pays at least two net units; if p=2 the tag spans w>=3 and again pays at least two net units. Thus any extra tag would make the heavy inequality strict. Exactly two tags remain on each heavy edge, both failing, and equality is (1).

For a light edge each active span is one, so equality 2n_e=t_eu+t_ev forces t_eu=t_ev=n_e. At v choose any maximum-cap edge e. Since min(t_ev,b_e)<=k_v and all other terms are bounded by their caps, (2) implies min(t_ev,b_e)=k_v and the other terms saturate their caps. Hence k_v<=b_e and t_ev=k_v. This applies to every choice of maximum cap. Thus if any label crosses, all crossing labels touch that common heavy edge and k_v<=2. At most two occurrences on any light edge, and every such tag touches a heavy segment at each endpoint. Each nonconstant fiber has some heavy occurrence (otherwise this property contradicts its nonempty edge support).

## 4. Thin lattice and chain rigidity

Weight two: (1) gives spans two and two, and the thin lattice is a square. The chains have opposite middles, since a shared middle passes both clamps and every other test.

For weight w>=3 let t be the number of endpoints crossed by both tags. Then (1) gives d_1+d_2=4+t. If t=2 both span w, so w=3 and d_1=d_2=3. If t=1 spans two and three share the crossed terminal. If t=0 both spans are two.

### Two span-two chains

Represent the thin distributive lattice by ideals of its finite poset P of join-irreducibles. Rank is ideal cardinality, |P|=w, and exactly two ideals occur at each strict rank. There are exactly two minima and two maxima. Width is at most two: any antichain of three, added individually to the union of their strict predecessor ideals, produces three distinct ideals of the same strict rank.

A failing saturated span-two chain with extrema l,u has two incomparable free bits a,b in u minus l. The chain takes one order; its clamp passes precisely when the candidate ideal does not contain its second bit b without first bit a. Thus each of the two chains adds one order requirement a<=b between previously incomparable bits. Write them a<=b and c<=d. The endpoints are the only passing ideals. Each minimal bit must be a target of one of these requirements, else its singleton ideal passes both. Each maximal bit must be a source of one of them, else its complement singleton ideal passes both. Hence b,d are the distinct minima, a,c the distinct maxima. Because b is incomparable with a and d with c, d<=a and b<=c in the original order. Any element lies above some minimum and below some maximum; it cannot lie above both minima because its chosen maximum would then be comparable to the minimum excluded by one requirement. Thus P splits into the two incomparable groups above b and above d, with no cross comparabilities. Each group is a chain by width at most two. If lengths are u,v positive, u+v=w and (u+1)(v+1)=2w force (u-1)(v-1)=0. One chain is a singleton, the other length w-1. The added requirements connect the long chain's maximal bit to singleton and singleton to the long chain's minimal bit. The first free pair lies at the top square and the second at the bottom: all earlier long-chain bits must be in l for maximal bit to be free, whereas none can be in l for minimal bit to be free. Their orders are exactly R and L specified in Section 1.

### Span three plus span two with shared terminal

Orient terminal as bottom (dualizing if needed). Chain tops U,V are ideals of ranks 3,2. Their union passes both clamps, so must be full; w<=5. If w=5, U,V disjoint and proper ideal U itself passes both (clamps U and empty), contradiction. If w=4, intersection is singleton {a}, and the failing span-two chain has top V={a,d} consisting of two incomparable minima. Since P has exactly two minima and d is outside U, a is sole minimum of U and first in its chain. If V's chain first takes a, {a} passes both; if V's chain first takes d, {d} passes both (U-clamp empty). Contradiction. Thus w=3.

A thin rank-three poset has exactly two minima and maxima on three bits, hence a two-element chain a_1<a_2 and singleton b. Full saturated chains have orders (a_1,a_2,b), (a_1,b,a_2), (b,a_1,a_2). The bottom span-two failing chain has top {a_1,b}. If it takes a_1 first, any full chain starting at a_1 shares its first interior ideal, and the other full chain (b,a_1,a_2) shares its second. If it takes b first, the only full chain whose interior ideals both fail its clamp is (a_1,a_2,b). This proves the claimed pattern, and duality gives its top variant.

### Two span-three chains

As noted w=3. In the same three-bit poset the two full chains must have disjoint interior ideals, because their extrema are global bottom/top, so passing is simply chain membership. Only (a_1,a_2,b) and (b,a_1,a_2) have this property. This proves the entire list, including ordinary ladder rigidity.

## 5. Residual localization and star rigidity

Every nonconstant projected local fiber has a heavy occurrence and span>=2, hence at least three vertices. Global equality in product-fiber charging implies exactly one nonconstant factor for each nonbase residual class: zero would cost one with no corresponding local cost; two or more sizes >=3 give a product strictly larger than their sum (induct using ab>=a+b for a,b>=2 and strictness when both>=3). All other projections are singletons.

Suppose distinct nonbase residual vertices q,r have r<=_o q. A41's nesting gives F_q subset F_r. Active factors must coincide and their fixed other labels coincide. Choose a heavy occurrence in q's fiber. Its nonconstant chain projection K_q is contained in varying K_r. There are exactly two active chains on this heavy block, both failing. A strict intermediate-rank vertex of K_q (span>=2) lies in both chains and hence passes both clamps; all other projections singleton and block distributive. Projected clamp criterion gives an extra local passing point, contradiction. No distinct nonbase vertices comparable. Every nonbase vertex of connected residual Q has distance one from o, since a longer shortest path gives a comparable nonbase predecessor. Q is a star: the o-rooted medico property forbids an edge with endpoints at equal o-distance (triple with o and the two endpoints has no median). Thus no edges join leaves. Canonical isometry is induced in H times Q. The base H is a product of tree amalgamations of distributive ladder graphs; these are median and partial cubes (use disjoint block coordinate embeddings). A star is a partial cube, their Cartesian product is a partial cube, and an isometric subgraph is a partial cube. This proves unrestricted-to-partial-cube rigidity.

## 6. Sufficiency and exact entire locus

For any local recipe satisfying the chain and crossing conditions, fibers are isometric trees in base since their connected chain-segments use at most one per block. They are closed under every tree-root median by Section 3's block projection argument. Projected clamp test (or direct interval splitting) shows precisely prescribed tree roots pass: every interior of a heavy block fails one listed chain constraint, roots pass all. Equations (1),(2) and light crossings substituted into exact gluing count |F_q|=1+sum_e d_qe give L=D by reversing Section 2's equalities.

Assemble product base and localized leaf fibers with arbitrary fixed other labels. Graph is isometric in H times star, by paths within a fiber for equal leaves and paths via base for different leaves. Coordinatewise median splitting shows base medicos exactly desired locus. If tagged point (p,q) were medico, p must be intrinsic medico of H. If p fails a base fiber test, that test cannot be its own (own fiber is an isometric tree containing p, so its internal median is unique base median). A witnessing pair in another leaf gives required residual median at that other leaf and missing horizontal median there. Thus p must project to locus root.

In active factor, if tree root belongs to heavy occurrence it is a terminal of that chain. Otherwise it belongs to light occurrence, which crosses at endpoint; maximum-cap equality of Section 3 puts same label on heavy occurrence at that endpoint. So it is again a terminal of heavy chain. Each listed heavy chain fails a clamp and is nonconvex in its lattice: some vertex z of its extrema interval is absent. Choose opposite extremum x of heavy chain from this terminal p (fix other factor labels). Then z lies in I_H(p,x), unique horizontal median of p,x,z is z. Triple ((p,q),(x,q),(z,o)) requires residual median q but (z,q) absent (label has just that chain in this block). Contradiction. No tagged medicos. Total order exact, proving sufficiency and converse.

## 7. Evidence and limits

[Lean arithmetic](../sims/MedicoTreeRigidity110.lean): nine theorems, standard axioms only, no sorry. These formalize strict extra-tag charging, span cases, light-port and cap saturation, thin two-chain count and product strictness; the graph/lattice structure is proved analytically above. [Thin chain diagnostic](../sims/check_thin_chain_rigidity110.py) exhausts naturally ordered posets through rank 10 with safe layer-width pruning: 9,841 thin posets, 53 compatible short-pair instances, 6 full-plus-short and 3 two-full; every compatible pair on a ladder, longer types only rank three. [Literal equality diagnostic](../sims/check_tree_equality_hosts110.py): 420 recursive weighted trees through four vertices with weights 1-4, all 1,258 generated incidence recipes (33,432 graph vertices) checked by BFS weighted root distances and literal triple-interval intersections; 424 rank-three full-plus-short occurrences, 16 two-full, 64 one-label and 16 two-label light bridges. These diagnostics test constructions and finite chain patterns, not exhaust arbitrary host graphs. The classification is analytic. Additional thick/mixed-base equality at low complementary weights and general nonproduct median-locus order remain open. No count.
