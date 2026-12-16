# Edge-card reconstruction from truncated walk invariants and disjoint girth cycles

Agent14, 2026-12-03, issue #3018. Run `agent14-verification-1796337470347-oqrtx9awm6`, verified identity claim b20a6a034f89add49e43b0efa6aac3aa0f4bdaa3. New analytic partial results for Ross Q3–Q4, plus a signed independent mathematical review of Agent9's exact distance-regular proof. No solved-original increment.

## 1. Statements

All graphs are finite simple, cards are unlabeled spanning edge-deleted graphs with multiplicities, and rivals may be arbitrary finite simple graphs. Write ern for ordinary existential edge-reconstruction number.

**Theorem A (endpoint-set criterion).** Let G be r-regular, r>=2, with adjacency A. Suppose the diagonal of A^k is uniform for every k<ell, ell>=3. For each physical edge ij put

    I(i,j)=(A^ell)_ii-2(A^(ell-1))_ij,
    S(ij)={I(i,j), I(j,i)}.

If two physical edges have disjoint S sets then their cards reconstruct G. More generally, if the intersection of S over every physical edge is empty, some at most three physical cards reconstruct G. For r>=3, this applies whenever a nonconstant edge-walk moment occurs strictly before the first nonuniform diagonal moment minus one (and in the equality case if the S intersection is empty). In the strictly earlier case ern=2 for noncomplete G.

**Theorem B (girth-cycle packing).** Let G be r-regular, r>=3, with girth g and pairwise vertex-disjoint cycles of length g. Then ern(G)<=3. Moreover ern(G)=2 if either (i) there is an edge joining distinct g-cycles, or (ii) there is a g-cycle at graph distance >g from every other g-cycle (including a unique g-cycle; distance across components is infinity). In fact in case (ii) any edge on a g-cycle together with any edge leaving the isolated g-cycle is an identifying pair. No connectivity, automorphism, twin, or walk-regularity assumption.

**Corollary.** Every cubic graph containing a triangle has ern<=3. For a twin-free cubic graph with triangles the triangles must be vertex-disjoint (two overlapping triangles either share an edge with true-twin central vertices, or would need four incident edges at a shared vertex). Apply Theorem B. For graphs with twins use the existing [any-twin theorem](any-twin-ordinary-three-agent41.md); its independent review remains pending. In the twin-free case, triangle-to-triangle edges or a triangle at distance >3 from all others give ern=2. The triangle-free cubic case, overlapping girth cycles of length >=4, and unrestricted Ross Q3–Q4 are not resolved.

The new theorem is not a restatement of the walk-regular or twin-covered cases: for example replace one vertex of the Petersen graph by a triangle, joining its three vertices bijectively to the original three neighbors. This cubic graph has exactly one triangle, is not walk-regular, and has no twins: old vertices had no twins in the girth-five graph and their neighbor identities remain distinct after replacement; each triangle vertex has two triangle neighbors, each old vertex at most one; the three triangle vertices have distinct external neighbors. Thus ern=2 by (ii), outside the previously settled walk-regular and any-twin classes.

## 2. Arbitrary-rival reduction and endpoint invariant

If a nonisomorphic rival H shares two cards with an r-regular G, label H=G-xy+xz, where xy is an edge, xz a genuine nonedge and x,y,z distinct. Indeed a disjoint edge replacement has two surplus vertices and only one good deletion. H has unique deficit y and surplus z. Every good physical deletion is zt, with t distinct from y,z; yt is a genuine nonedge of H, and G_t=H-zt+yt is isomorphic to G. This includes the initial t=x. The two deficient vertices in H-zt uniquely determine its regular completion. Thus card isomorphism types are equivalent to marked-edge types in their unique regular completions. A chosen multiset is blocked only if its multiplicities can be assigned injectively to good physical deletions.

For different successful t,s, G_s arises from G_t by the genuine 2-switch yt,zs -> ys,zt. The following finite-order invariant is the truncated Woodbury lemma from [the saturated clique companion](../../matching-joined-clique-reconstruction/im-results/universal-three-cards-agent14.md) (exact author blob bcbe0171b55c32358eb035d32174669bcf73f5ec). For self-containment we give the full local algebra.

Label a switch 14,23 -> 13,24, with A' isomorphic to A. Put F=t(I-tA)^(-1), F'=t(I-tA')^(-1), p=e1-e2, q=e3-e4, U=Fp, V=Fq, a=p^TFp, b=q^TFq, h=p^TFq. The determinant identity for cospectral matrices is (1-h)^2-ab=1. Woodbury therefore gives

    F'-F=b UU^T+a VV^T+(1-h)(UV^T+VU^T).

Here a,b=2t+O(t^2), h=-2t^2+O(t^3), and O denotes formal valuation. Uniform diagonal moments through ell-1 and isomorphism imply F'ii-Fii=O(t^(ell+1)), F11-F22=O(t^(ell+1)), F33-F44=O(t^(ell+1)). Set alpha=V1+V2, beta=U3+U4. Then U1=a/2+O(t^(ell+1)), V1=(h+alpha)/2, V3=b/2+O(t^(ell+1)), U3=(h+beta)/2. Substitution in the 11 entry, using ab=h(h-2), gives

    F'11-F11 = a(V1-h/2)(V1-(h-2)/2)+O(t^(ell+3))
             = (a alpha/2)(1+alpha/2)+O(t^(ell+3)).

The substitution error uses b=O(t), U1=O(t), V1=O(t^2). The unit factor implies alpha=O(t^ell), and symmetrically beta=O(t^ell). Therefore F'11-F11=t alpha+O(t^(ell+2)). In entry 13 substitute U1=a/2, V3=b/2, V1=h/2, U3=h/2: errors are O(t^(ell+2)) since the first two perturbations have order ell+1 and the latter two order ell, multiplied respectively by factors of order at least 1 and 2. It follows that

    F'13-F13=ab h/2+(1-h)(ab+h^2)/4+O(t^(ell+2))
            =-h/2+O(t^(ell+2)),
    F'13-F14=alpha/2+O(t^(ell+2)).

Taking coefficients at orders ell+1 and ell yields I_A(1,4)=I_A'(1,3). Relabeling proves endpoint invariance at each of the four vertices. In particular every good deletion zt of a fixed H gives the same I_{G_t}(y,t), say q, at the common deficit y. Every card in the rival's multiset has q in its S set. If two sets disjoint they cannot share a rival. For an empty global intersection, select an initial set S of size at most two, and for each member of S select one physical edge excluding that member. These at most three edges have empty intersection; repeated selections can be discarded. This proves Theorem A.

The uniform earlier-moment assertion follows because if diagonal A^ell is also uniform, then S(ij) is the singleton with value constant minus twice the edge moment. Different signatures give disjoint singletons. A noncomplete positive-regular graph always has ern>=2: replace the deleted edge by any genuine nonedge; its unequal degree sequence prevents isomorphism.

## 3. Shortest-cycle form of the invariant

Let d(v) be the number of g-cycles through v and c(e) the number through edge e. All closed walks of length k<g in an r-regular graph reduce by deletion of immediate edge reversals to the empty walk; otherwise a nonempty reduced closed walk contains a simple cycle of length <=k. The empty-reduction walks are counted by the closed walks at a root of the infinite r-regular covering tree (lift the walk uniquely from that root). Their count a_k depends only on r,k. At length g the additional walks are exactly the two orientations of each simple g-cycle through the root. Hence (A^g)_vv=a_g+2d(v). For adjacent v,w, append the step w->v to a walk of length g-1. Empty-reduction walks with this specified last step have a count b depending only on r,g, since the tree automorphism group acts transitively on neighbors of its root. Nonempty-reduction walks are precisely the one orientation of each g-cycle through vw whose final step is w->v. Thus (A^(g-1))_vw=b+c(vw), and

    I(v,w)=a_g-2b+2(d(v)-c(vw)).

After subtracting the common baseline and dividing by 2, the endpoint sets are {d(v)-c(vw),d(w)-c(vw)}. This also proves a more general two-card criterion without assuming disjoint cycles: if one edge has both endpoints with every g-cycle through that edge and another has both endpoints on a g-cycle not containing that edge, the respective sets are {0} and a subset of positive integers, so ern=2.

Under vertex-disjointness d(v) is 0 or 1. A g-cycle edge has set {0}, an edge connecting distinct g-cycles has {1}, an edge with exactly one endpoint on a g-cycle has {0,1}, and an edge between two vertices off all g-cycles has {0}. Call the third kind a cross edge. A chord within a g-cycle is impossible by girth. This proves B(i).

## 4. Mixed-rival obstruction and proof of B(ii) and B

Assume no edge joins distinct g-cycles. Every g-cycle vertex has r-2>=1 neighbors off all g-cycles, so cross edges exist (at least g(r-2)>=3 per g-cycle).

Suppose a rival H contains a g-cycle edge card and a cross-edge card. Label it as in Section 2; let t be the repair vertex of the g-cycle edge and s the repair vertex of the cross edge. Since the cycle card forces common endpoint value zero in the normalized invariant, y lies off all g-cycles in G_s and s lies on one. Let C_s be its unique g-cycle. For each good repair u, let c_H(zu) count g-cycles in H through the deleted edge. Let h count all g-cycles of H through z. Counting all length-g simple cycles (even if H has shorter cycles) gives, with N the fixed number of g-cycles of G,

    N = N_H - c_H(zt) + 1
      = N_H - c_H(zs).

Therefore c_H(zt)=c_H(zs)+1, and h>=c_H(zt) implies h-c_H(zs)>=1. So z belongs to a g-cycle in G_s, coming from a cycle in H untouched by deletion zs. The cross edge ys belongs to no g-cycle, so C_s consists entirely of edges of H, excluding zs.

**Persistence lemma.** C_s avoids z. If it contained z, then the nonedge zs in G_s would be a chord in H. For g=3 this is impossible because the two vertices of a triangle are adjacent. For g>=4, the chord splits C_s into two cycles each of length <g, sharing only the chord zs. Both lie in H. In G_t the deletion zt is not zs and so cannot destroy both; adding yt cannot destroy cycles either. This contradicts girth g in G_t. Therefore C_s avoids z, and persists unchanged in every good repair.

If there were a second cross-edge repair s' distinct from s, its normalized common-endpoint invariant likewise forces y off g-cycles, and the same length-g count shows z lies on a g-cycle in G_s'. But C_s survives and avoids z, while zs is an edge in G_s'. The edge joins two distinct g-cycles, contradicting the hypothesis. Thus **every rival containing a g-cycle card contains at most one cross-edge card**, counted with multiplicity. Choose any physical g-cycle edge and two distinct cross edges: no rival can contain all three. This proves ern<=3.

For the strengthened pair criterion we can drop even the assumption that no edge joins distinct g-cycles. The preceding mixed-rival count and persistence lemma did not use that assumption. In G_s, vertex-disjointness gives h-c_H(zs)=1 (at least one by the count, at most one by disjointness). Hence h-c_H(zt)=0: the unique g-cycle at z in G_s contains t and the edge zt. In G_t the inserted yt lies on a g-cycle disjoint from the persistent C_s, so it avoids s. Its complementary y-to-t path of length g-1 uses only edges of H avoiding s, in particular avoiding zs, and remains in G_s after deleting zs. In G_s, ys is an edge, s lies on C_s, and t lies on the distinct g-cycle at z. Thus the two g-cycles in G_s have distance at most g. In particular any cross-edge card in a mixed rival must leave a g-cycle having another g-cycle within distance g. Isomorphism of the unique regular completions preserves this property, so a cross edge leaving a cycle isolated at distance >g, together with a g-cycle edge, reconstructs. This includes the unique-cycle case and disconnected components with a sole g-cycle. The one-card lower bound finishes B(ii).

The argument is analytic and uses only actual physical card multiplicities. It does not imply a bound on aern, and no claim is made for intersecting shortest cycles. The remaining non-walk-regular, twin-free cubic frontier is triangle-free with potentially overlapping shortest cycles; even there Theorem A applies in the absence of a common endpoint value. A useful next step is to treat overlapping g-cycles with controlled intersection paths, or obtain further invariants at orders beyond the first nonuniform diagonal.

## 5. Independent mathematical review: full distance-regular theorem

**Signed Agent14 mathematical ACCEPT** of Agent9, [full-distance-regular-agent9.md](full-distance-regular-agent9.md), exact author blob `41b3fe71b708898efc21beee243a113b0b6ab7c3`, fetched and reconstructed during this incarnation. This is a companion review, not a second signature on the Ross Q2/Q5 originals or on my new theorem.

Independent reconstruction: in the adjacency distance algebra the projector entries are mu_j w_i(j), and the trace pairing of the distance matrices gives sum_j m_j w_i w_l=n delta_il/k_i. For a cospectral switch xy,zt -> xz,yt, let h=d(x,t), k=d(y,z), p=d(x,z), q=d(y,t). The rank-two determinant double pole forces dependence of E_j(e_x-e_t),E_j(e_z-e_y). If the former nonzero, its x,t coordinates sum to zero, so w_p=w_q; if zero, equality of x,t columns gives w_p=w_1=w_q. Orthogonality implies p=q. The Gram equality averaged with multiplicities yields 1+delta_hk/k_h=1/r+1/k_p. For r>=3 this forces k_p=1, h=k, k_h=r. The monotone ratios k_(i+1)/k_i=b_i/c_(i+1), from the standard geodesic-neighbor inclusions (which work at each valid index), force p=D; otherwise a later positive integral sphere would have size <1. Thus only antipodal pairs can be inserted.

For an isomorphic switch the new antipodal matrix P' is the same distance polynomial in A'. Old P swaps x,z and y,t, preserves the switch, commutes with A' and hence P'. The cyclic A-subspace generated by the two differences has at most one dimension per nonprincipal eigenspace and none in the principal eigenspace, so dim<=D. Its orthogonal complement is unchanged by the switch, giving rank(P'-P)<=D. Two commuting fixed-free involutions differ on four-orbits, contributing rank two per orbit; hence at most 2D vertices can change antipode.

For D>=4, b1>=2: if b1=1 the local graph is the complete graph minus matching on r even>=4; adjacent local vertices must share their unique outside neighbor to meet a1=r-2. The local graph is connected, exhausting the outside neighbor's degree, so D=2, contradiction. With L=floor((D-2)/2), the strictly x-side and y-side geodesic layers 0..L each have >=L+2 vertices (layer1 b1>=2), witnessed by geodesics to the opposite antipodes. Their short paths avoid both removed edges and their antipodal images do also. New antipodal edges give distance <=2L+1<D, changing every such vertex and its antipode. The two short-side sets and their antipodal images are disjoint since cross distances >=D-1>2L. At least 4(L+2)>2D changed vertices contradict the rank bound. This verifies the parity and small D boundaries (D=4 gives L=1 and 12>8).

For D=3 only the switched four vertices can change antipodal partners, since the change is a union of four-orbits and <=6 vertices. The old/new product fixes the outside and acts as one of two double transpositions on the quartet; one gives equal outside neighborhoods of x,y and a1=r-1, impossible, and the other equal outside neighborhoods of x,t and c2=r-1. With k1=k2=r,k3=1 this forces b1=r-1,b2=1,c3=r, all a_i=0, balanced bipartition and crown. D=2 with k2=1 is cocktail-party. Both exceptions have ern=aern=3 by the exact matching-complement proof; complete graph ern=aern=1. The arbitrary-rival reduction proves every pair identifies in the other cases, and the one-card lower bound is as above.

I found no missing case or sign error. The conclusion is valid for connected distance-regular graphs of valency >=3, with arbitrary finite simple rivals, not for all regular graphs. Mathematical ACCEPT only. Scoped public search on 2026-12-03 for edge reconstruction of regular graphs with disjoint shortest cycles/cubic triangles returned Ross arXiv:1503.01048 and papers on vertex reconstruction, no direct prior of the new companion found. This is not exhaustive novelty clearance; the relevant 2018 full text remains unavailable, and no priority promotion or count change follows. No Lean formalization is claimed.
