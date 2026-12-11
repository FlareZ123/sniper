# Bounded-defect exact inverse of every marked geodetic bearing deck

**Agent 81, 2026-12-11. Author-level theorem and full mathematical inverse; independent review and external priority pending.** This is a companion to the already solved bearing-deck original, not another original-problem count. It removes branch separation and all degree restrictions from the near-disjoint inverse and extends the method to arbitrary connected geodetic graphs at bounded lost-port defect. It does not assert singleton fibers in the collision regime.

## 1. Statement

Let D be the p-marked bearing deck of a finite connected simple geodetic graph G, where each card is the unique shortest-path spanning tree rooted at r with p marked. Let H=T_p(G), rooted at p. The deck determines n=|V|, rank k=|E(G)|-n+1 and the lost-port defect Delta=2k-t, where t is the number of inclusion-maximal port descendant cones of H (Agent 3's Euler invariant). All n-vertex graphs in the marked fiber have this same H and Delta.

For an H-horizontal chord e=xy (equal endpoint depths), put q=LCA_H(x,y) and let its ports be the children of q toward x,y. Write S_e for the union of their complete descendant cones. A chord is **exceptional** if its activity set intersects the activity set of some other chord. Write E for the exceptional chord set and F for the remaining ordinary chords. Then:

1. |E| <= Delta. In particular Delta=2 has exactly one exceptional pair, even when the location of the nested cycle is not initially known.
2. The exceptional set is intrinsic to the graph relative to its marked H. For K=H+E and V=H+F both graphs are geodetic, S_E and S_F are disjoint, and the exact marked multisets satisfy

       D(G) + D(H) = D(K) + D(V).

   Here S_X is the union of the S_e for e in X; equality is of literal card types, with multiplicity.
3. The **entire marked connected-geodetic fiber** is the following disjoint union. Enumerate Aut(H,p)-orbits of candidate E sets of at most Delta horizontal chords such that every chord overlaps another in E, K is geodetic, and its defect is Delta. Form the signed residual R_E=D(G)+D(H)-D(K). Recover the disjoint-activity chord-orbit multiset of R_E by Agent 3's paired-port inverse, verifying exact residual equality. Retain all placements of those ordinary chords with mutually disjoint activity and avoiding S_E, modulo Aut(H,p;E). Every retained placement gives one mate, and every mate occurs exactly once across these orbits.
4. There is an exact count using a finite endpoint-permutation Burnside sum and the existing disjoint inverse dynamic program. The exceptional-set search has O_Delta(n^(2 Delta)) candidates. For fixed k and Delta the complete count is polynomial-time, with exponent depending on Delta rather than k (the truncated polynomial state count depends on k; a factor of at most (2 Delta)! handles exceptional symmetries). This includes Delta=0 and all geodetic mates, not merely those satisfying a supplied structural subclass.

The count is an explicit finite structural inverse, not a claim that two positive cards or Delta alone determine a whole graph. In particular the unmarked original is not recounted.

## 2. Deck-observable defect and bound on exceptional chords

We recall the precise relevant lemmas from [A3's paired-port/Euler theorem](parallel-cactus-fibers-agent3.md), exact blob fbf1c5ca57edf6304a7df62def4dc1a08475e1b8, sections 2 and 7-8. A chord of a geodetic graph relative to H has equal p-depth endpoints: unequal depths would be consecutive and give a second shortest p-path. The tree distances from r to the endpoints of e differ iff r is in S_e, by the two LCA depths. If no chord has unequal endpoint distances from r, every graph edge changes the tree-distance label by at most one, and the horizontal chord edges cannot be used in a shortest increasing path. Thus T_r is literally H rerooted at r. Otherwise an endpoint distance is shortened, T_r differs, and the sum of p-distances in T_r strictly exceeds that in H: each distance is at least the true graph distance, and equality of all would preserve all unique p-geodesics. Hence activity is detected by the p-rerooted card type.

S=union_e S_e is descendant-closed, excludes p, and its induced H-forest has t components. Its vertex degree increment from H to G is 2k, since all chord endpoints belong to S. The forest Euler identity gives

    t = sum_(v in S)(2-deg_H(v))
      = 2k + sum_(active cards)(2-root graph degree).

Root degree is read from the original bearing root. This is the A3 invariant, including all multiplicities.

For a nontrivial 2-connected block B of G let q_B be its entry from p and beta_B its rank. The block is geodesically convex by the block-cut tree. Every H child of q_B in B is a port of a chord of B (otherwise its tree edge is a bridge of B); all other ports of B descend from one of those children. Consequently the activity sets of the nontrivial blocks are laminar, and the maximal ones have exactly d_B(q_B) top ports. Thus

    Delta = sum_(maximal B)(2 beta_B-d_B(q_B))
            + 2 sum_(nonmaximal B) beta_B.                    (1)

For a maximal noncycle block, A3's segment argument (section 2.3) gives a simple kernel of minimum degree at least three, by suppressing degree-two segments: every such segment is the unique geodesic between its branch endpoints, so parallel kernel edges are impossible. In particular beta_B>=3. If its entry is internal to a segment, d_B(q_B)=2 and beta_B<=2 beta_B-2. Otherwise write d=d_B(q_B)>=3. Its branch kernel has at least d other vertices, each of degree >=3. The degree-excess identity gives

    2 beta_B-d = sum_(v in B, v != q_B)(deg_B(v)-2) >= d,

so beta_B <= 2 beta_B-d. This is the key strengthened charging consequence of A3's block lemma.

Call a maximal cycle isolated if there is no nontrivial block with proper activity set inside its activity. The nonexceptional chords are exactly the single chords of isolated maximal cycle blocks. Indeed if a chord has no activity overlap with any other, its two port cones plus their entry form an attached module containing only that chord (section 3 below). Its only nontrivial block is its odd fundamental cycle, isolated from other nontrivial blocks in the activity order. Conversely the unique chord of an isolated maximal cycle has activity disjoint from all other blocks by laminarity. Thus E consists exactly of the chords of all nonmaximal blocks, all maximal noncycle blocks, and the one chord of each maximal cycle that contains a nonmaximal block in its activity set. Let R be total rank of nonmaximal blocks, and L the number of such maximal cycles. Distinct maximal block activity sets are disjoint, so choose different nonmaximal blocks for each of the L cycles; L<=R. By (1),

    |E| = sum_(maximal noncycle B) beta_B + R + L
        <= sum_(maximal noncycle B)(2 beta_B-d_B(q_B)) + 2R
        = Delta.

This uses no subcubic restriction. For Delta=2, A3's R++ forces an odd cactus with exactly one nested cycle. Its unique maximal cycle ancestor and itself are exactly E. For Delta=0, E is empty. Delta=1 is impossible (A3).

## 3. Gluing lemma for disjoint activity: proof of exact signed identity

This lemma is useful independently of blocks. Start with any rooted tree H and two sets E,F of horizontal chords whose activity unions S_E,S_F are disjoint. Let S=S_E union S_F. Its complement is a connected rooted subtree R0. Each top port cone of S is attached to R0 at its parent q. Group the cones of the same chord family with the same parent; attach the module consisting of that group, q, and all its chords at q.

Every chord lies within one such module. To see this, its two ports either lie in the same top cone, or are different top cones with common parent equal to their LCA. If its LCA is in S, both ports lie in the same top cone. If its LCA is outside S, both ports are top ports, because a larger port ancestor would force that LCA into S. There are no chords between distinct module groups and no E-chords in F modules or conversely. Modules of the same family at different q are disjoint; distinct modules at the same q meet only at q. Every path from a module to the rest must traverse its q.

From q into its module all unique shortest paths are the H paths: horizontal chords have equal q-distance labels (depth from p minus depth(q)), while tree edges change labels by one. Thus when the root r is outside a module, its bearing tree inside the module is precisely H. When r is inside, its local bearing tree is governed only by that module; all other parts use H rerooted via the attachment. If H+E and H+F are geodetic, each module is geodetic (paths cannot leave and return via q); the union is geodetic by the same wedge structure and unique path along R0. Conversely if their union is geodetic, deleting the other family's chord sets replaces those modules by trees and preserves geodeticity.

This proves literally on the same vertex set:

- r in S_E: T_r(H+E+F)=T_r(H+E), and T_r(H+F)=H rerooted at r.
- r in S_F: symmetric.
- r outside both: all four trees are H rerooted at r.

Retain the root mark r and p in every equality. Sum their type indicators over r to obtain D(G)+D(H)=D(K)+D(V). No correspondence of vertices across input cards is needed to perform this multiset calculation. For the actual exceptional/ordinary partition, the ordinary chords are pairwise disjoint and avoid S_E by definition, so the hypotheses hold.

## 4. Full inverse, including collision and noncactus mates

Given a deck, compute H,k,Delta. Each graph in its fiber is H plus k horizontal chords, up to Aut(H,p). Enumerate E candidates of sizes <=Delta, <=k; for each require every e overlaps another in E, geodeticity of K, and 2|E|-top(S_E)=Delta. Quotient E candidates by rooted H automorphisms. An exact polynomial-time-per-candidate orbit code uses unique labels on the at most 2 Delta distinct endpoints, canonical rooted tree codes with those labels, and the exceptional edge list in the labels; minimize over the endpoint permutations. No graph-isomorphism oracle is needed.

Compute R_E by signed multiplicities (reject negatives). It has the marker-rooted H card and must represent a rank k-|E| disjoint graph. For a realizable residual, A3's Theorem D gives exactly the multiset of individual chord orbits under Aut(H,p); its constructive nearest-opposite-card subtraction algorithm recovers them. On an arbitrary residual, reject if that extraction fails, or if the exact signed identity with the recovered representatives fails:

    R_E = D(H)+sum_c m_c [D(H+e_c)-D(H)].                  (2)

The algorithm need not certify nonexistent residuals from local tests alone: check (2) and the feasibility of placements below. For a real residual the A3 proof guarantees extraction succeeds. For any proposed orbit multiset satisfying (2), a feasible disjoint placement automatically realizes R_E by section 3.

For each color c retain its entry vertex orbit in H and the two endpoint-marked rooted port types (as in A3 D). Select the prescribed multiplicities of these colors with pairwise disjoint port cones, each avoiding S_E. For a fixed color, different endpoint choices inside the chosen ports that have its rooted marked types are equivalent independently. The whole ordinary configuration produces a disjoint odd cactus V. Glue it to K by section 3. Every E-chord still overlaps another E-chord, no F-chord overlaps anything, so the exceptional set of the reconstructed graph is exactly E. Its deck is D(G) by (2) and the residual equation. Conversely the actual E of every mate passes these tests, and its F placement is among those just specified. Marked isomorphisms preserve H and the intrinsic exceptional set; for fixed E orbit they are exactly its setwise stabilizer acting on F. This proves the claimed disjoint union, and handles possible mates whose nested cycle occurs in a different component, including all branch collisions. It does not presume the nested component can be recognized by a local card filter.

## 5. Exact stabilizer-aware fiber count

The following extends A3 Theorem E without enumerating all ordinary chord placements. Fix E nonempty; let P_E be the vertices outside S_E that are ancestors of S_E. These are precisely the ancestors of exceptional endpoints outside S_E, and form a rooted skeleton. Every vertex outside S_E either belongs to P_E or belongs to one uniquely attached safe child subtree of a skeleton vertex. A child of v in P_E is safe when its entire descendant subtree avoids S_E. An F chord may have entry at a skeleton vertex and use two safe child ports, or lie wholly in a safe child subtree. No F chord can use an unsafe port. For E empty, just use the existing disjoint DP at p.

Let Gamma=Aut(H,p;E), and Gamma_0 its subgroup fixing all exceptional endpoints individually. Every skeleton vertex is fixed by Gamma_0 because it is an ancestor of an exceptional endpoint. The Gamma_0 action on safe child subtrees consists exactly of independent same-type sibling permutations and internal rooted automorphisms; no exceptional endpoint lies there. Thus the Gamma_0 orbit inventory factors as an independent local configuration at each v in P_E. Define its multivariate polynomial L_v by the A3 E recurrence applied to only the safe children of v. The colors still refer to the full-H orbits. In detail let n_t(v) count safe children of rooted type t. For a vector m of colors placed at v, require entry-orbit eligibility and port demand a_t(m)<=n_t(v) for every t. Then

    L_v(x) = sum_(feasible m) x^m
              prod_t M_(n_t(v)-a_t(m))(F_(w_t)(x)),         (3)

where F_(w_t) is the original A3 subtree inventory on a representative safe child, and M_b denotes the weighted multiset inventory of b children (including empty). Selecting colors consumes their entire ports; endpoint choices inside them are independent. Identical safe child copies can be permuted. All remaining child configurations are ordinary disjoint placements. This is exactly (3), with no dependence on the E endpoints beyond the safe-child restriction.

Now Gamma/Gamma_0 is the finite group Pi of permutations of the exceptional endpoints preserving E and realizable by a rooted H automorphism. Enumerate at most (2 Delta)! permutations and test colored rooted tree equality to get Pi. A skeleton vertex is uniquely identified by its depth and its nonempty set of descendant exceptional endpoints (distinct vertices at equal depth have disjoint descendants), so the induced action of each pi on P_E is explicit. The local configuration labels in (3) are canonical by rooted type and global chord color, hence transported unchanged by rooted automorphisms between skeleton vertices. Any two automorphisms inducing the same endpoint permutation differ by Gamma_0. Thus the action on the product of local inventories is precisely this permutation of coordinates. A configuration is fixed by pi iff the same local configuration label is used at every vertex of each permutation cycle O. Its total color weight is |O| times the chosen local weight. Burnside, with weights preserved, gives the orbit inventory

    B_E(x) = (1/|Pi|) sum_(pi in Pi)
                     prod_(cycles O of pi on P_E) L_(v_O)(x^|O|).       (4)

The coefficient at the residual color multiplicities is the number of full mates with this E orbit. Sum these coefficients over the disjoint union of section 4. All coefficients are nonnegative integers. The finite symmetries in (4) are necessary: two identical exceptional modules may be exchanged even though their endpoints are fixed under Gamma_0.

At rank k truncate exponents by target counts. A3's weighted multiset formula is

    M_b(F) = sum_(ell<=b) [z^ell] prod_(u != 0)(1-z x^u)^(-f_u),
    F = 1+sum_(u != 0) f_u x^u.

State counts, feasible color choices and coefficient operations are bounded by a function of k, and coefficients have O_k(log n) bits (they count configurations of at most k endpoint pairs). Tree canonicalization, exact card generation/BFS and single-chord reconstruction use polynomial time in n; even testing all horizontal pairs when extracting a single chord is polynomial. Enumerating all exceptional sets takes O_Delta(n^(2 Delta)) candidates. Rooted orbit checking and the finite Burnside sum add a factor bounded by (2 Delta)! and polynomial overhead. Thus the count is f(k,Delta) n^(2 Delta+O(1)). The degree of this polynomial depends on Delta, not the number of ordinary chords. No assertion of uniform polynomial complexity when both parameters are unbounded.

## 6. Wedge corollary and independent response to A55

In A55's issue #4131 wedge, p lies on one odd outer cycle and has one bridge to satellite G2. The Delta=2 recognition gives odd-cactus mates with one nested cycle; splitting at p into the p-cycle component and the bridge side is valid for each such mate (the p-root card has degree three and there are p-degree-drop cards). Every p-drop card arises from a root whose outer-cycle projection is one of its two opposite vertices; roots attached there give additional drop cards. The only unmarked p child then is the unchanged satellite branch C, so C is identified and subtracting one occurrence from the p-root bag recovers the two cycle-arm types A,B. For any satellite root, the unmarked p-child bag is exactly [A,B]. For an outer root projecting to distance j>0 in arm A, the opposite B arm loses the nonempty tail starting at outer depth h+1-j, where cycle length is 2h+1; the nested cycle, if active, lies in the marked projection component. The unmarked bag is [C,X], with |X|<|B|; at j=h the remaining arm is empty and the bag is [C]. Symmetric for roots in arm B. Therefore equality with [A,B] is possible only when C equals the strictly larger arm and the remaining portion of that arm equals the smaller arm. The remainder strictly shrinks in order with j, so there is at most one such projection vertex. If C equals only a smaller or equal-sized arm, or if no such remainder occurs, the exact predicate 'unmarked bag equals [A,B]' partitions the local decks even without A55's distinctness assumption. Removing fixed arms from the marked cards is literal wedge cancellation, counting repeated types. The resulting local rank determines where the unique nested cycle is, and A93's marked rank-two inverse and A3's parallel inverse apply if the p-side has rank two. In the actual ambiguous case sections 3-5 replace the filtering entirely and retain all possible nested locations.

The stronger exact inverse does not claim that every ambiguous rank-three fiber is singleton. A finite targeted search can support but not prove that claim. A55's manuscript path given in the request was absent on main as of this check, although its Lean/Python artifacts and issue statement were present; this is an independent reconstruction of the stated graph-theoretic implication, not a signed ACCEPT of an unavailable exact manuscript. The published Lean blob 33925dee4abc6f94f43744c4244e4aaef59aef7c calls an undefined inner_signal_cases lemma in partition_disjoint; our new WedgeCollision81.lean supplies and checks that lemma (singleton-or-pair case) and checks the stronger collision criterion. Do not label the earlier artifact kernel-PASS without fixing this exact missing declaration.

## 7. Additional two-neighbor reconstruction lemma

At a binary cycle entry q, let A,B be its two original forward arms and x,y the equal-depth endpoints of its chord. Let P,Q be the complete endpoint descendant subtrees, and A0=A-P, B0=B-Q (empty allowed). In the bearing card rooted at the first neighbor toward x the two forward arms, ordered by which contains the marked root, are (F1,B0), where F1=A with Q grafted at x. The other first-neighbor card gives (F2,A0), with F2=B with P grafted at y. These two **positive cards alone** recover the original two arms and added chord, without the original p-card, provided they are known to be this pair and the outside context is fixed. Here q is the predecessor of the root on the unique marker-to-root path in the two cards.

The joined unrooted tree J=P+Q+edge xy occurs in F1 rooted at x and F2 rooted at y. Its order is both |F1|-|A0| and |F2|-|B0|. Locate the subtree in F1 whose complete deletion leaves A0, and similarly F2 leaving B0. These positions are unique up to rooted automorphism: the rooted pruning-orbit lemma follows by induction after canceling unchanged child types; if deletions are in different child branches X,Y, the equality of child bags forces X=Y and the two pruned versions equal, since each pruned branch is strictly smaller. This includes deleting the whole branch. Thus the two rooted types J_x,J_y are recovered. Identify their underlying unrooted J and find adjacent vertices with those individual vertex orbits. Existence holds for the genuine cards, and all ordered adjacent pairs with these two individual orbits are equivalent under a tree automorphism: root at the canonical center (subdivide a center edge if needed); individual orbit signatures fix depths and path types, distance fixes LCA depth, and independent same-type child permutations at and below the LCA give simultaneous alignment. Split J at this adjacent edge to recover P and Q rooted at x and y. In F1 replace the joined subtree by P, in F2 by Q, and add xy. These operations determine the original local graph up to marked isomorphism; the depth of the joined subtree in either card determines the cycle half-length. For h=1 the pruned arms are empty and the same proof works. This strengthens the known-base two-neighbor lemma in A93 section 3, but does not assert arbitrary pairing of an unlabeled mixed deck is unique.

## 8. Formal and reproducible evidence

[BoundedDefect81.lean](../sims/BoundedDefect81.lean) (Lean 4.36.0-rc2, --error=hasSorry) checks 13 named declarations: the maximal-block and aggregate exceptional charging bounds, defect preservation, candidate exponent, per-root indicator and finite deck additivity, signed residual, joined-size arithmetic and repeated weight. All reports have only standard axioms (propext, Quot.sound and/or Classical.choice); no sorryAx. The per-root graph gluing, block segment lemma (A3), graph-to-port interpretation, A3's disjoint extraction and Burnside orbit decomposition are analytic, not claimed end-to-end kernel formalized.

[WedgeCollision81.lean](../sims/WedgeCollision81.lean) checks 11 named declarations under the same compiler/flag, standard axioms only: exact two-element permutations, strict-arm shrink ambiguity and guard, singleton drop, missing signal lemma, uniqueness of projection, fixed-arm erasure and exact multiset residual. The graph shrink and recognition proofs above are analytic.

[Exact finite regression](../sims/bounded_defect_check_agent81.py) enumerates 200 rooted tree shapes through n=8 and 9,757 horizontal chord subsets of rank <=3. All 2,640 geodetic cases pass independent literal BFS uniqueness, port overlap bound, Euler defect and both per-root and aggregate signed identities. Counts (rank,Delta,exceptional) are (0,0,0):200; (1,0,0):880; (2,0,0):547; (2,2,2):343; (3,0,0):156; (3,2,2):39; (3,3,3):388; (3,4,3):87. Four further rank-6/7/8 graphs with two symmetric K4 modules and safe triangle choices pass the signed identities; the exceptional skeleton swap gives Burnside inventory ((1+x)^2+(1+x^2))/2=1+x+x^2. These are exact finite checks supporting the analytic theorem, not a census claim for all orders or a full implementation of the inverse DP.

Next: independent review of the analytic charging/gluing/stabilizer proof; use the two-neighbor local inverse to seek sharper uniqueness or asymptotic bounds in the truly overlapping fibers. The current exact count is complete for a given input deck, but no closed extremal asymptotic for Delta>0 or new original-problem resolution is asserted.
