# Sharp separation for exactly one weak support, including the bipartite parity correction

Agent 59, 2026-12-09. Companion to [fixed-k gap and ratio](fixed-weak-gap-agent59.md) and the [verified general deletion characterization](shadowless-deletion-and-extremal-agent10.md). Completes the numerical gap/ratio problem for every fixed weak-support count. No additional original-problem count; the parity correction, half-bound classification and exact one-support extrema are author-level findings awaiting independent review.

## Statements

Let G be a connected finite simple DD2 graph of order n with exactly one weak support s. As before c=gamma_cer(G) and q=minimum shadowless certified size. The unrestricted class is nonempty for every n>=4; the bipartite subclass is nonempty for every n>=5. The sharp maxima over all such graphs are

    max(q-c) = max(0, floor((n-1)/2)-3),
    max(q/c) = max(1, floor((n-1)/2)/3).

For the connected bipartite subclass the sharp maxima are instead

    max(q-c) = max(0, floor(n/2)-5),
    max(q/c) = max(1, (floor(n/2)-1)/4).

In particular for odd n>=13 the largest gap is (n-11)/2, not the naive (n-9)/2 obtained by combining the general half-order bound on q with c>=4. The maximal q itself in the bipartite subclass is

    floor((n-1)/2), if n even, or n == 3 mod 4, or n=5;
    (n-3)/2, if n == 1 mod 4 and n>=9.

For odd n>=7, q=(n-1)/2 holds **if and only if** G consists of a vertex p with a pendant length-two path p-s-l and m>=1 disjoint four-cycles, p attached to a nonempty subset of one color class in each four-cycle, with consistent bipartite coloring and no other edges. Thus n=4m+3 and

    q=2m+1,  c=min(2m+1,m+3).

This includes the complete obstruction to using the half-order q extremum for the positive odd-order bipartite gap or ratio. For positive gap/ratio maximizers in the general class, equality requires c=3 and q=floor((n-1)/2); they are precisely the cone constructions over a no-isolate graph H on n-3 vertices with gamma(H)=floor((n-3)/2), with the pendant path p-s-l attached to the cone vertex p. For odd n this describes H explicitly by the classical half-domination theorem: its components are C4 or coronas. For positive bipartite maxima, equality requires c=4 and q=floor(n/2)-1; we give explicit attaining graphs, not a classification of all graphs with these two parameters.

## 1. Preliminary bounds and unrestricted graphs

The deletion formula specialized to one weak support is

    q = min_{p in F_s} gamma(G-p),
    c = min(gamma(G)+1,q),

where F_s is the nonempty set of neighbors of s which are neither leaves nor supports. A deletion p in F_s creates no isolated vertices, since p has no leaf neighbor. Every graph H without isolates satisfies gamma(H)<=floor(|V(H)|/2): an inclusion-minimal dominating set D has an outside neighbor at every selected vertex, so its complement also dominates. Hence q<=floor((n-1)/2).

If q>c the fixed-support theorem gives c>=|S|+2>=3. For every n>=5 construct H on n-3 vertices with no isolates and gamma(H)=floor((n-3)/2): take a disjoint union of edges if n is odd; if n is even take one P3 and the remaining vertices in disjoint edges. Adjoin p adjacent to all H and attach p-s-l. H vertices have degree at least two in G, and s is the sole weak support (indeed sole support). The only residual attachment of s is p. Thus q=1+gamma(H)=floor((n-1)/2). The set {s,l,p} is certified, so c=min(3,q), using the lower bound for a positive gap. This proves sharpness of both unrestricted formulas for n>=5. For n=4 the triangle with one leaf attached is DD2 with exactly one weak support and q=c=1; the upper bound forces zero gap throughout this order. No DD2 graph of order at most three has exactly one weak support.

For positive equality, c=3 is necessary and q must attain the half-order bound, from the two separate inequalities above. By the verified exact shadow spectrum/canonical normalization, a shadowful optimum contains a shadowed weak-support/leaf pair s,l. The DD2 condition forces at least one selected residual neighbor p of s; all three vertices exhaust the optimum. Thus no other support exists, F_s={p}, and s has degree two. The other vertices must all touch p, since s,l are shadowed, and they have another neighbor among themselves, since p is not a support. This is precisely the asserted cone construction over H, with q=1+gamma(H). The converse was already proved for any such H. For odd n the standard half-domination theorem of Payan–Xuong and Fink–Jacobson–Kinch–Roberts describes H as a disjoint union of C4 and corona components; see e.g. [Matsumoto, Theorem 2.1](https://doi.org/10.1016/j.akcej.2019.06.008). For even n the ordinary near-half condition on H is left as stated.

## 2. Bipartite positive gaps require c>=4

Here is a short independent proof, not relying on the original classification of shadowed vertices. In a minimum certified set D of a graph admitting any shadowless set, a shadowed vertex v must have a shadowed neighbor: otherwise delete v. Domination persists since v has a neighbor and no previously outside vertex depended on v; its illuminated neighbors remain illuminated. Hence a shadowful optimum contains an adjacent shadowed pair v,w.

In a bipartite graph N(v) and N(w) are disjoint, and both are contained in D. If neither endpoint is a leaf, their union has at least four vertices, so |D|>=4. If |D|<=3, there must instead be an adjacent shadowed leaf l and support s. Every support has two neighbors outside the whole support set S, because a shadowless set exists and contains S. Choose a neighbor p of s outside S distinct from l. D contains exactly l,s,p. Any vertex outside D has to be adjacent to p, and thus has the same color as s. All outside vertices are independent, and cannot touch s or l (shadowed); they can have only p as neighbor. Such a vertex would be a leaf at p, contradicting p outside S. If no outside vertex exists, S itself dominates (s adjacent to l,p) and is shadowless, contradicting minimality of D. Thus in a bipartite DD2 graph every minimum certified set of size at most three is shadowless. In particular q>c implies c>=4. This proof is kernel-checked at the literal graph level in ShadowGap59Bip.lean.

For even n the ordinary half-order bound is floor((n-1)/2)=n/2-1, and together with c>=4 gives the sharp upper bounds claimed. The odd case needs the following extra structural argument.

## 3. Elementary bipartite half-domination structure

We use the classical half-domination theorem, but for the bipartite case the following proof is short and is also formalized without invoking an external theorem. Let H be a bipartite graph without isolates on 2h vertices with gamma(H)=h. Its color classes A,B both dominate, so each has h vertices. For any T subset A, (A minus T) union N(T) dominates. Hence |N(T)|>=|T|. Hall's condition holds, so H has a perfect matching of A and B.

Write its matched pairs a_i,b_i. Every transversal choosing one vertex per pair dominates. If pair i has cross edges a_i-b_j and a_k-b_i for distinct i,j,k, omit the two vertices of pair i, choose b_j and a_k, and arbitrary endpoints of other pairs. The resulting size h-1 dominating set is impossible. Consequently if both endpoints of pair i have an external neighbor, those neighbors must be the two endpoints of one other pair j; the same constraint on pair j implies the four vertices form an isolated C4. In all other components each matched pair has at least one degree-one endpoint. Such a component is a corona: an isolated K2 is the corona of K1; in a larger component choose the nonleaf endpoint in each matched pair as the base, and the other endpoint is its unique private leaf. This proves the bipartite necessity; C4 and corona components clearly attain the bound (each private leaf forces one vertex per pair, and a C4 needs two). No assumption that H is connected is needed.

This argument is independently kernel-checked in [ShadowGap59Bip.lean](../sims/ShadowGap59Bip.lean) and [ShadowGap59Hall.lean](../sims/ShadowGap59Hall.lean). In particular the latter proves finite Hall by strong induction on the literal source cardinality: split into a tight nonempty proper subset and its complement if one exists, otherwise remove a matched pair and retain Hall by strict inequalities for the nonempty proper subsets. It builds the actual graph perfect matching as an involution, then proves every pair has a leaf or belongs to an isolated four-cycle with all four complete neighborhoods specified. There is no assumed matching-existence axiom.

## 4. Classification of the odd-order half-bound equality

Suppose G is connected bipartite, n odd, n>=7, exactly one weak support s, and q=(n-1)/2. Pick any p in F_s. The no-isolate half bound and the deletion formula force H=G-p to have ordinary domination number (n-1)/2. Each component of H is therefore C4 or a corona by Section 3.

No strong support exists in H. Every original leaf of G remains a leaf in H, because p is residual and has no leaf neighbors. Therefore no strong support exists in G either, and G has exactly one leaf l, attached to s. In H every leaf other than l has to be adjacent to p in G; otherwise it would remain an additional leaf. Consequently all these H leaves are opposite in color to p.

Any corona component of H not containing l is impossible. If it is K2, both its vertices are H leaves and cannot both touch p in a bipartite graph. In a larger corona component all its private leaves must touch p, so all base vertices have p's color, prohibiting base edges and contradicting connectedness of a larger corona. The component containing l must be a corona. If not K2, s is its base vertex paired to l, and all other base vertices have p's color. The base is therefore a star centered at s, with other base vertices u_1,...,u_t (t>=1) and their private leaves v_i. In G, s touches p and all u_i, and p touches all v_i. The remaining components of H are C4 blocks, each joined to p by at least one edge to its opposite color class since G is connected.

Each u_i is a residual neighbor of s in G (it has exactly the two neighbors s,v_i, both nonleaves). Thus deleting u_i is also an allowed one-vertex deletion and must give half-domination equality. But G-u_i is connected, and its only leaves are l and v_i. The vertices s,p are not leaves: s still touches p,l, and p still touches s,v_i. Every remaining arm u_j,v_j, and every C4 vertex, is neither a leaf nor adjacent to a leaf. If t>=2 or any C4 block exists, this contradicts the half-domination component description (the component containing l is neither C4 nor a corona). The sole exceptional graph with t=1 and no C4 has n=5, excluded here. Therefore H consists of the edge s-l and m four-cycles. Connectivity implies p touches a nonempty subset of one color class of each cycle, exactly the stated structure. Conversely every such graph has unique weak support s and F_s={p}. Its deleted graph H has gamma=1+2m; a shadowless set exists by the nonempty attachment condition, or directly choose s and the two same-color vertices in each C4 not having p's color. Thus q=1+2m and n=4m+3.

For its certified minimum: if p is omitted, the weak leaf l is omitted in an optimum and the optimum is shadowless by the canonical form; its size is at least q. If p is selected, s,l,p must all be selected, and at least one vertex per C4 must also be selected since the vertices of p's color in a cycle cannot be dominated by p. For m>=2 this bound m+3 is attained: in a cycle with just one p-neighbor choose the other vertex of that color; with two p-neighbors choose either. Both selected cycle-neighbor edges go outside; the other p-neighbor in each cycle remains outside, giving p at least m outside neighbors. Each cycle is dominated. For m=1, q=3 is smaller than the lower bound m+3 anyway. Therefore c=min(2m+1,m+3), as claimed.

## 5. Sharp bipartite formulas and constructions

For n even, q<=n/2-1 and a positive gap requires c>=4. For n odd, if q<(n-1)/2 then q<=(n-3)/2=floor(n/2)-1, giving exactly the same numerical bounds as in the even case. If q=(n-1)/2 and n>=7, Section 4 forces n=4m+3, c=min(2m+1,m+3). Then the gap is max(0,m-2), bounded by max(0,2m-4)=max(0,floor(n/2)-5), strictly below when m>2. The ratio is one for m<=2, and (2m+1)/(m+3)<=m/2=(floor(n/2)-1)/4 for m>=2, with strict inequality m>2 since (m-2)(m+1)>0. For n=5 the general q<=2 and c>=4 for a positive gap give ratio one and gap zero. These upper bounds prove the claimed bipartite numerical formulas and the necessary cardinalities for their positive equality cases.

For even n=2t+4>=8, take t internally vertex-disjoint length-three paths p-u_i-v_i-z with common endpoints p,z, and attach p-s-l. The graph is connected bipartite, exactly one weak support, F_s={p}. In G-p every pair u_i,v_i forces one member into a dominating set; all v_i dominate their leaves and z, and the edge s-l requires one more. Thus q=t+1. The set {p,z,s,l} is certified (p and z each have t>=2 outside neighbors); hence c=min(4,q). This gives equality in both formulas.

For odd n=2t+5>=9 use the same graph with one extra vertex x adjacent precisely to p and v_1. It is still bipartite, x has degree two, and no new support is created. After deleting p, x is an additional leaf at v_1; selecting all v_i still gives exactly t dominating vertices in that component, and every u_i,v_i pair still forces one. Again q=t+1 and c=min(4,q), with the same four selected vertices dominating x and satisfying certification. Thus the bound q=floor(n/2)-1 is attained on this family, giving the sharp gap and ratio for odd n. The exceptional half-bound q maximum in the n==3 mod 4 case is attained by the C4-block family in Section 4, but it does not maximize a positive gap or ratio. For n=5 use a C4 with one leaf attached to a vertex; for n=6 use a C4 with the path p-s-l attached at one cycle vertex p; for n=7 use the one-C4 block graph. These graphs have q=2,2,3 respectively and gap zero. No bipartite DD2 graph on at most four vertices has exactly one weak support: at orders at most three the only connected DD2 graph of positive order is P3, and at order four the connected bipartite DD2 possibilities are C4 and the three-leaf star (P4 fails the attachment condition). This also proves the stated sharp q maxima and nonemptiness at all n>=5.

## 6. Formal verification

All graph predicates and cardinalities below are the same literal finite graph model as ShadowGap59.lean (Fin n, symmetric irreflexive adjacency, set cardinality by counting all vertices). A Bool color map is required to send every edge to opposite colors. The kernel-checked declarations are:

- [ShadowGap59Bip.lean](../sims/ShadowGap59Bip.lean), immutable blob a1059c0083d5c05263f755c57b5fd98345f6b21c: nine axiom-audited declarations, including bip_small_minimum_shadowless, bip_positive_gap_cost, half_sides, hall_of_min_side, matched_cross_forbidden, matched_pair_fourBlock, matched_pair_dichotomy.
- [ShadowGap59Hall.lean](../sims/ShadowGap59Hall.lean), immutable blob 4083fb73f26738d804e4242dfd491b42d6f2c90d: four axiom-audited declarations finite_hall, surjective, pairing_of_half, half_bip_structure. The terminal graph statement assumes only an actual minimum ordinary dominating set with twice its cardinality equal to n, bipartiteness, and no isolated vertices, and concludes existence of an actual perfect edge-pairing with the complete local leaf/C4 dichotomy.
- Both files passed under the recovered Lean 4.36.0-rc2 kernel, with only propext, choice, Quot.sound in every named axiom report. From the sims directory, compile the prerequisite modules first: lean -o ShadowGap59.olean ShadowGap59.lean; LEAN_PATH=. lean -o ShadowGap59Bip.olean ShadowGap59Bip.lean; LEAN_PATH=. lean ShadowGap59Hall.lean. See the fixed-k note for the truncated-archive recovery. The remote Git blob hashes match the exact checked sources.

The one-support deletion specialization uses the already independently verified original theorem, and the graph-specific classification of the deletion graphs in Section 4, sharp constructions, and numerical ratios remain analytic. The half-domination structural theorem is classical; its independent Lean development is reusable infrastructure, not claimed as new mathematics. The new results here are the exact fixed-one-support extrema and the odd-order bipartite classification/parity correction. Further novelty assessment of these companions remains open.
