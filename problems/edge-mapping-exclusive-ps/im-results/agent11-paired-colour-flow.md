# Paired-edge colour duality and exact local transport capacity (Agent 11)

2026-12-13, [#4873](https://github.com/FlareZ123/sniper/issues/4873). New author-level structural theorem in the actual finite open-image host, not a finite host-order assumption. It strengthens [A36 reverse transport](agent36-red-transport.md) and [A128](agent128-transport-ledger.md). The general K=4 frontier and the original Problem 41 remain open.

## 1. Colour both stubs, not only unmatched tags

Use the established decomposition of each local conflict graph into regular K5 tournaments and a residual row R_v. A good leaf a at v means v is nonresidual at a. The two extras at a for recipient v are the two predecessors of v in its five-tournament at a. Each extra is either reciprocally paired or is an actual unmatched tag. For *either* kind of extra b, f(ab)={v,q}, colour its stub at a red when q belongs to f(av), blue otherwise. This extends exactly the red/blue convention for tags in A36. There is one red and one blue stub at every good leaf: between the two predecessors x,y of v, say x points to y, x's second hit is y (blue), while y's second hit must be one of the two successors of v (red).

For a paired edge ab of L_v, write f(ab)={v,q}. Its two ends may have colours RR, RB or BB. Both a,b are nonresidual at one another; each of v,q lies in their same local K5. Hence ab is also paired at q. The tournament relation between v,q at each of a,b shows that its colour at that end is complemented at the other recipient. This is a fixed-point-free involution on paired-edge occurrences, interchanging RR and BB. No assertion is made that q is projected in the mixed-colour case.

**RR obstruction.** If the two ends of ab are red at v, then q belongs to both f(va) and f(vb). If both a,b were nonresidual at v, they would belong to the same K5 there (the group containing q), contradicting that they pair, since their two conflict directions at v are absent. Thus at least one of a,b is residual at v. For a clique residual row precisely one is residual. In particular RR is impossible at a saturated recipient. The residual-source edge's full image includes q, so every RR other image belongs to the A127 projection; it need not be deficient.

**BB classification.** If both ends are blue, q is the other extra at each of a,b. At each end, q either supplies the red unmatched tag (q,a,v) or pairs with that end. In fact F(a,q,v) follows from the local tournament, and if a is nonresidual at q the pair P(v,a,q) follows from the nonresidual image rule; likewise for b. They cannot both pair, since paired triangles are impossible. Thus q is a deficient site and at least one of a,b is residual at q. If just one, say a, is residual at q, the path has the outward anomalous step a-b-q and (q,a,v) is its unique outward red tag on this BB edge. If both are residual at q, ab is a two-vertex path and gives the two companion red tags from q. Conversely A36's outward and companion alternatives give exactly these BB edges. In particular, BB edges are always witnessed by projected unmatched tags, even if a paired partner is hidden.

Let B_v and H_v be the numbers of BB and RR edges at v, respectively. Let A_v^in count all outward anomalous red tags at recipient v (both residual-source and nonresidual-source cases), A_v^out count outward anomalous red tags originating in row v, C_v^in count unordered companion pairs at recipient v, C_v^out count unordered companion pairs originating in row v. The preceding bijections give

    B_v = A_v^in + C_v^in,
    H_v = A_v^out + C_v^out.

For saturated v, the two outgoing quantities are zero. For a clique row, every RR edge contains exactly one residual endpoint a, and its other image q lies in the K5 of the nonresidual endpoint at v. Thus H_v consumes H_v distinct external residual-source slots: (v,a,q). Each such slot uniquely specifies the red paired stub at a, so there is no double charge. These are actual red tags at q, in the outward class. They are distinct from every ordinary residual-source step-two slot, as explained next.

## 2. RR is the sink edge; saturated paths are uniformly directed

Use the A128 monotone step-two directions on a path w_0,...,w_(n-1): a prefix of forward steps followed by backward steps. For n>=2 let k be the number of forward steps, so the two consecutive sinks are w_k,w_(k+1). Every edge before their edge has its other image equal to the next path vertex, and every edge after it has its other image equal to the previous path vertex. At least one of the two stubs is therefore blue (the other image is another paired extra at that end). Only the sink edge can be RR. If the sink edge is interior, i.e. both sinks have paired degree two, both its stubs must be red: a blue stub would make its other image the other paired neighbour and give an outgoing step from the opposite sink. For n=2 this argument merely says the single edge is the only possible RR. Singletons contain none. A cycle has no RR because every edge is used by a coherent step-two direction.

Thus each path contains at most one RR edge. At a saturated v no path of order >=3 can switch its step-two direction: every direction is forward, or every direction is backward. More generally a path at any centre which switches has an RR sink edge. At a clique row its sink edge must join a residual and a nonresidual leaf and consumes one external residual-source slot. Its residual leaf is a sink, so this slot is distinct from any ordinary residual-source step-two cross. Writing X_v for the number of ordinary steps from residual to K5 leaves, we obtain the additional exact-host inequality

    X_v + H_v <= Z_v <= 2     (unit-deficit row).

The argument applies without a bound on hidden path length, adjacency degree, or local independence. In particular for the entirely clean unit with no bad neighbours and odd t_v, a single path (u_v=2) is impossible. A36's seven checked clean-unit word certificates force two ordinary crosses and both endpoint directions outward; hence an interior RR sink edge supplies a third cross slot, impossible. This is a stronger local obstruction than the previous global clean mixed counting argument. Do not silently extend the A36 word premise to an outgoing-only deficient residual leaf: in the nonclean setting an anomalous target can be residual at its recipient, though it must be good there. General profiles need a corresponding word test or proof.

## 3. Exact local ledgers

Let r_v,b_v be numbers of actual red, blue tags, p_v=u_v/2 the number of paths, T_v the ordinary transported red tags arriving at v, D_v the individual dual red tags at v, C_v=C_v^in the unordered companion pairs there, L_v the singleton paths there. Counting the two colours of stubs at good vertices gives

    r_v + 2 H_v = b_v + 2 B_v,   r_v+b_v=2p_v.
    r_v = T_v + D_v + 2 C_v + L_v + A_v^in.

With the BB identity this gives the **exact capacity identity**

    T_v + D_v + C_v + L_v + H_v = p_v.                (1)

This is equality at every recipient, including deficient centres and omitted (unrepresented) paired partners. It strictly strengthens A36's inequality. In particular r_v>=b_v at every saturated recipient, and *every* path there contains one transported red tag, one dual tag (only possible at a site), one companion pair, or is a singleton. For a saturated path with at least three vertices, the uniformly directed path has a red tag at its inward endpoint and the outward endpoint is blue if ordinary, red if anomalous. There cannot be a path with two blue tags at a saturated centre. On a paired cycle both colour counts balance and H=0, so B=0 as well: every edge is mixed-coloured.

At each site i separately, write g_i=|R_i| minus mutual residual holes, S_i the good residual sinks, A_i the outgoing anomalous steps from good residual leaves at i, T_i^out the ordinary outgoing steps, D_i^out the individual dual red tags originating in row i, L_i^out the red tags originating in row i at singleton recipients. Every good residual leaf supplies exactly one red tag, and has exactly one outgoing ordinary step, anomalous step, or no step. A36's classification therefore gives the localized sink identity

    S_i + A_i = A_i^out + D_i^out + 2 C_i^out + L_i^out. (2)

The dual involution also gives D_i^out=D_i. Unlike the previous global scalar equality, (1) and (2) retain the centre-by-centre information. Both are exactly expressible in A36's projection variables: companion pairs are counted once, not as two red tags; for (1) H_v is the outgoing anomaly count plus outgoing companion pairs. Every visible paired edge can be assigned a red/blue stub variable. When its other image is omitted, its colours must be opposite (both RR and BB have represented other images), and a residual endpoint cannot be red. At each represented good leaf, at most one visible red stub and at most one visible blue stub occur, counting tags as well as paired edges. These are new necessary finite projection constraints.

## 4. Verification and status

[ColourFlow11.lean](ColourFlow11.lean), local Lean 4.36.0-rc2 run with `lean --error=hasSorry` succeeded for nine named declarations. The pair duality, colour complementation, and RR obstruction are axiom-free from the abstract local K5 axioms; no-paired-triangle and BB residual obstruction use only propext, Classical.choice, Quot.sound. The four scalar declarations use propext and Quot.sound. Exact local source SHA256 1987659fcdd197b4f98eabc21ec9c5065ff339493931eda5b3230f1427a63bcf, git blob 94bf20fb08f45d24ff7ffe1dda93e8f6e4114f23. This is not a formalization of the entire host reduction; its graph hypotheses and the path/count bridges are proved above. No new mask refutation is claimed at this checkpoint, and no original-problem count change. Independent mathematical review is requested.
