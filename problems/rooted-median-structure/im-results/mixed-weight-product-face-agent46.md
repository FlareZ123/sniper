# Reserved-rank port bound and exact mixed-weight product-face extensions

Agent 46, 2026-12-09; issue #4295. New analytic companion, extending [protected inflation](protected-inflation-agent46.md) (blob 07faf59bde9291851f464a94924a50c01740c9b1) from weight-two to arbitrary positive integer weights. Independent review and external priority pending; no original-problem count change.

## 1. Main theorem

Let S be a finite positively integer weighted median graph, and let S0 be a nonempty coordinate face isomorphic to a Cartesian product of positively weighted trees T_i. Assume S0 retains every heavy coordinate class (weight >=2) of S, so all omitted coordinate classes are light. For each factor choose any subset A_i of its heavy edges. Let g(A)=|A|, z(A) count weight-two edges in A, c(A) count nonempty connected components of A, and c2(A) count nonempty connected components of its weight-two subforest. Put

    D(A)=5g(A)+c(A)-z(A)+c2(A).

Choose block sizes h_e by the following rule:
- light: 2;
- heavy e in A_i: thin, 2w_e;
- inactive weight-two: fully thick, 5;
- inactive weight>=3: fully thick, 2w_e+2.

Let B(S,h)=sum over cubical faces F of S of product_{j in dir(F)}(h_j-2), including vertices. Then the exact unrestricted minimum medico-host order is

    N(S)=min_{A_1,...,A_k} [B(S,h)+sum_i D(A_i)].          (1)

The exact partial-cube minimum is

    N_pc(S)=B(S,2w)+sum_i D(all heavy edges of T_i).       (2)

The profile minimum (1) is computable in polynomial time from explicit S coordinate labels and the supplied product face decomposition. One-end thickened high blocks can occur in equality hosts but are never necessary for the optimum value. This manuscript gives exact orders and realizing constructions, not a complete classification of every mixed-weight equality host.

The new issue beyond the rank-two proof is when a higher-weight edge has a small inflation marginal (one or two), including singly thick actual blocks. Dummies alone give a lower bound one unit too weak when such an edge lies between two active parts. We resolve this with a reserved-rank strengthening of the port lemma.

## 2. A strengthened local port lemma

Use the projected local indexed system of [A110 weighted-tree products](unrestricted-tree-products-agent110.md) blob 8ef779f1969fd9cacdb5394c0c96c3df264645bb, Secs.2–4. We need only the endpoint-only passing tests on edge skeletons (so benign residual fibers can be omitted exactly as in the protected-inflation theorem). For its tree factor T, let P_e be the rank-w_e modular lattice of an edge, H the horizontal graph, X its count beyond the actual block skeleton, and L the sum of cardinalities of all nonconstant indexed fibers. Write d_qe for the rank span of the projection of actual tag q on e. Every fiber satisfies |F_q|>=1+sum_e d_qe.

Take a selected active heavy set A as in A110 Sec.4: two distinct selected incidences per e in A, either real failing tags (span>=2) or fresh noncrossing dummies of span two and formal cost three, with every no-dummy e in A thin. Let V count dummies. In addition take a disjoint reserve set Rset of edges of weight >=3. On each e in Rset choose r_e distinct real failing incidences of span >=2 (no dummies on reserve edges); put R=sum_e r_e. These selected incidences do not grant any port capacity. Then

    L+X+3V >= D(A)+2R.                                   (3)

For A empty this follows directly from the rank-span bound. We prove the nonempty case by modifying the original port proof, spelling out all changes, including the degenerate mixed-piece case.

### 2.1. Unchanged decomposition and modified rank surplus

Use A110 Sec.4.1 unchanged. At each tree root v, its branch mixing graph has an edge for every pair of branches simultaneously active in some H point. Each such pair has a distinct distance-two mixed witness, none on the skeleton; their total U<=X. Partition T's edges into connected pieces D using components of the mixing graphs. Their incidence graph through junction roots is a tree, H is their tree amalgam, and U>=|E(T)|-p for p pieces. For each tag, the pieces on which it varies form a connected subtree of this incidence tree; crossing a junction means its fiber contains that root. Dummies are active only on their selected edge's piece and never cross.

For each piece let f_D=sum spans of all tags (including dummy spans) on its edges, n_D the number of active tags there, R_D the number of reserve incidences there, and g_D=|A intersect D|. At a junction v of D let t_Dv count crossing tags active in D; r_qv counts the pieces in which actual crossing tag q is active. The original size count remains

    L+3V >= sum_D(f_D+n_D) - sum_{q,v}(r_qv-1)_+.         (4)

In a piece with g_D>0 use the original cap b_v=2 if an A weight-two edge of D is incident at v, 1 otherwise, and t_v=0,b_v=2 at a nonjunction. Change only the rank surplus:

    E_e=sum_q[d_qe-2*1_{(q,e) selected in A or Rset}],
    E=sum_{e in D}E_e=f_D-4g_D-2R_D >=0.

The key is that every reserve edge has weight at least three. In a port hull (the minimal subtree joining a tag's crossing vertices), a hull tag on any hull edge spans its full rank w_e. Therefore on every edge not in the active weight-two set, its excess contributes at least one: if it receives selected credit two, its weight is >=3; otherwise it receives no credit. If m_e is the multiplicity of hull tags, E_e>=m_e on these edges. On active weight-two edges E_e>=(m_e-2)_+, exactly as before. These are precisely the two edge bounds used in A110's level-forest count.

### 2.2. The piece inequality, including the new exceptional prefix

We establish the strengthened A110 (10):

    f_D+n_D+delta_D >= 4g_D+2R_D+2+sum_v(t_v-b_v)_+,    (5)

with delta_D in {0,1} chargeable to a mixed witness beyond U.

If there are no nonempty port hulls, the penalty is zero and n_D>=2. Otherwise write n_p for their number (<=n_D), m_v,m_e for hull multiplicities, C_1,C_2 for the numbers of components of the level-one and level-two forests (including isolated vertices), and I for isolated cap-one vertices in the level-two forest. Counting vertices minus edges in each hull and the two level forests gives

    sum_v(m_v-2)_+ = n_p-C_1-C_2+sum_e(m_e-2)_+.

The penalty sum is at most that vertex sum plus one per cap-one vertex of multiplicity >=2. Charge each nonisolated such vertex to an incident level-two edge. This edge is not active weight-two (cap definition), so E_e>=m_e pays its (m_e-2)_+ and up to two endpoint charges. Active weight-two edges pay (m_e-2)_+ from their own excess, with no endpoint charges. Hence

    penalty <= n_p-C_1-(C_2-I)+E.

This proves (5) with delta=0 unless n_p=n_D,C_1=1,C_2=I. In that case all level-two components are isolated cap-one vertices, m_e<=1, and the same count gives penalty<=n_D-1. If E>=1 this suffices.

Suppose now E=0 in this exceptional case. There is no dummy (all active tags have a port). Any nonempty port-hull edge would have to be active weight-two, by the excess inequalities. A level-two vertex v exists because the at least two hulls otherwise could not have connected union. It has cap one, hence no active weight-two edge incident there, and is isolated even in the level-one forest. C_1=1 forces every hull to be the singleton v. All active actual tags of D contain the root v, and their projections in each block have the bottom endpoint in the orientation from v.

There cannot be any higher-weight e in A in this piece: E=0 says its two real selected projections are the only varying projections there and have span two, both with bottom minimum. The thin bottom-pair exclusion of A110 Sec.3 applies (it concerns the local projected tests on that edge and does not require the edge incident at v). This contradicts the endpoint-only passing test. Thus all A edges of D are weight two.

Choose a nearest A edge e to v. It cannot be incident at v (cap one), so let f be the last preceding edge of the path from v to e, with f=uw and e=wz in the orientation away from v. Both are in D, f is not in A. E_f=0 says any varying tag on f is one of its reserved selected tags and has span two, or there is no variation. If f is a reserve edge it has weight >=3; in either case every active tag's f-coordinate is different from the top in the orientation from v (minimum bottom, rank at most two on a reserve edge, or constant bottom otherwise).

Take a selected failing real tag q of e and lift the top of its e-projection to x in its fiber. The weight-two thin block has two different atoms a,b. For either atom take its skeleton point p_a on e (so f-coordinate is top). Apply the root operation at v to x and p_a: the e-coordinate becomes a and the f-coordinate stays x_f, which is not top. Next project the resulting H point onto the two-edge tree path u-w-z, using the root-selected operation of u with z and that point. On f,e the two root endpoints differ so the input value is retained; on every other coordinate their common endpoint resets the input to w's value. This is the two-root reset already used in A110 Sec.4.1. We get a point y_a differing from w only in f and e, with e-value a and f-value not top. The same operation gives y_b. A shortest path in H from p_a to y_a changes only f. Its first step has f-rank deviation one from w and retains e-atom a. The analogous first step for b gives a second, distinct distance-two mixed witness at w for the same branch pair (toward u,toward z). This pair lies in piece D. Charge one extra beyond the ordinary U witness, delta_D=1.

This last argument is the new reserved-prefix bypass: the preceding edge need not be constant on the tag; span two strictly smaller than its higher rank suffices, and projection to the two-edge path removes all other prefix values. The distinctness across roots and branch pairs is A110 Sec.4.1; different pieces' extra charges concern different mixing pairs. Consequently X>=U+sum_D delta_D.

For a piece with no A edge, set all caps zero and delta=0. For each actual tag with r>=1 crossing ports, its hull has at least r-1 edges. Each hull edge pays at least one unit of span *after* reserve credit: reserved edges have rank>=3, and others have no selected credit. The remaining span plus its tag count one thus pays r. Noncrossing tags pay no port penalty and their residual span is nonnegative. Hence f_D+n_D>=2R_D+sum_v t_Dv. This is the exact strengthened inactive-piece inequality.

### 2.3. Global conclusion

The original global sum now works with 2R added on the right. At a junction v with k_v distinct crossing tags, raw saving is sum_D t_Dv-k_v; after subtracting penalties its upper bound is sum_D min(t_Dv,b_Dv)-k_v, at most the sum of caps except a maximum. Writing m'_v for number of active-heavy pieces incident there and m'_{2v} for those with an incident active weight-two edge, this equals at most (m'_v-1)_++(m'_{2v}-1)_+. Let Jp count active-heavy pieces and Rp the nonempty components of the union of their edges. Counting vertices gives sum_v(m'_v-1)_+=Jp-Rp and sum_v(m'_{2v}-1)_+<=z(A)-c2(A). Summing (4),(5) and the inactive-piece inequality yields

    L+3V+sum delta_D >= 2R+4g(A)+Jp+Rp-z(A)+c2(A).

As in A110 Sec.4.4, at least one inactive edge lies in each inactive piece. The remaining inactive edges can join active components only once per edge, so U>=g(A)-Jp+c(A)-Rp. Adding this and X>=U+sum delta_D proves (3). All reserve incidences are actual tags; no dummy is used for any geometric argument.

## 3. Numerical replacement gives the full mixed-weight lower bound

Apply the protected-inflation bound (4) of the previous manuscript:

    |G| >= B(S,h)+sum_i(L_i+X_i),

for actual coordinate lattice sizes h_j, omitting every benign nonbase fiber from the local tag lists. All off-core mandatory inflation is in those omitted fibers. Every edge skeleton still has exactly its endpoints passing.

By the face projection lemma, the projection of S onto J is exactly the product-tree label set S0. No cube of S can vary two coordinates belonging to one factor T_i, because that would give all four assignments in a tree's two edge-cut coordinates. Thus with other sizes fixed the polynomial B is affine separately in factor i:

    B=constant+sum_{e in T_i} c_e h_e,

with c_e positive integers. Ignore light edges (size two fixed).

On heavy e write x_e=h_e-2w_e>=0. A110 Sec.3 supplies two distinct real failing incidences if x_e=0, one if w_e>=3,x_e=1. Choose A as follows:
- every thin weight-two edge;
- every higher-weight edge with c_e>=3.

On higher e in A, fill its two incidence slots with the available required real incidences and min(x_e,2) dummies. Thus V=sum_{higher e in A}min(x_e,2). On every higher-weight e with c_e<=2 outside A choose it as a reserve edge, with r_e=2-min(x_e,2) selected real failing incidences. Use no other selections.

Replace factor i's sizes numerically by its canonical A-profile: thin on A, fully thick otherwise. Let Bnew and Bold be the two polynomial values with other factor sizes fixed. For an active higher edge the decrease c_e x_e pays 3min(x_e,2). For a low-coefficient higher edge the increase is at most c_e(2-min(x_e,2))<=2r_e (and for x_e>=2 the size does not increase). A weight-two edge either remains thin or decreases to size five. Therefore

    Bnew+3V <= Bold+2R.

The strengthened port lemma gives D(A)+2R<=L_i+X_i+3V. Adding and canceling:

    Bnew+D(A) <= Bold+L_i+X_i.                            (6)

Replace this factor's numeric contribution; repeat for each other factor using the current other sizes. All other projected cost terms remain unchanged. After one pass all sizes are canonical thin or fully thick, each local cost D(A_i); the objective has not increased. Its final value is at least the minimum on the right of (1). This proves the claimed lower bound, without assuming that each numerical replacement represents an induced subgraph of the original host.

For a partial-cube host each P_e is distributive (as in A41/A54); all its elements are intrinsic medicos, hence even if its order is larger than 2w_e the endpoint-only test requires two distinct real failing projections. The bottom-pair exclusion of A110 Sec.3 actually uses only distributivity: the ideals of rank two at bottom consist of two incomparable minimal bits; the union of the two top ideals passes both clamps; if full with rank>2, choose a minimal singleton different from the two forbidden ones. Thus the proof of (3) with R=V=0 works for every distributive block, not just thin ones (the only use of thinness in the port count was that exclusion, and the rank-two block must be a square by the singleton-rank exclusion). Take A all heavy edges in every factor. Equation (4) of the protected-inflation theorem and monotonicity B(S,h)>=B(S,2w) prove the lower half of (2).

## 4. Realizing every canonical profile in the full inflated locus

For any A_i choose the thin ladder C_w times C_2 on active edges, K2,3 on inactive rank-two edges, and the fully thick two-end ladder on inactive higher edges (the A21/A54 rank-w block with 2w+2 vertices and only endpoints intrinsic medicos). On light edges use the two-point chain. By A54 general inflation, I(S,P) is isometric and has all S roots medico. Its order is B(S,h).

For each factor tree choose the two short chains in each active ladder, with coordinates (i,j), 0<=i<w, j=0,1:

    L: (0,0),(0,1),(1,1);
    R: (w-2,0),(w-1,0),(w-1,1).

On a weight-two edge both contain both terminals; designate L primary and R secondary (or swap consistently at both ends). On a higher edge the two chains are anchored at the two respective terminals. At each original tree vertex join one anchored chain per incident active edge in a primary group, and separately join the secondary chains of incident active weight-two edges. The incidence graph of chain segments and join groups maps locally injectively to the original tree's edge-vertex incidence tree; consequently each component maps injectively, so it contains at most one chain per original block and is an isometric tree of chains. The tag sizes are

    6g - sum_v(d_A(v)-1)_+ - sum_v(d_A2(v)-1)_+
       = 5g+c-z+c2 = D(A).

The two short chains and their joining argument are A110 Sec.7, which applies to any active heavy subset: inactive fully thick blocks have no chains and cannot introduce shortcuts. The only required property is that active blocks be thin and inactive blocks have exactly their terminals intrinsic medicos. Thus this construction covers arbitrary high inactive edges as well.

Fix each such tag at arbitrary original root positions in the other factors and at the fixed omitted bits of S0; all its horizontal points lie in I(S0,P) subset I(S,P). It is root-closed under each core root by A110 Sec.7's tree-median proof: within any block the projection of the root is an endpoint, and the path in the tree of chains is isometric and has the unique point toward which distances from the root decrease. The median of any pair is on this path and has every required coordinate. For any t in S the face projection lemma gives a core root with precisely its retained mask; omitted bits are fixed on both tag inputs. Thus each tag is closed under every prescribed S-root operation. Attach each tag on a separate residual star leaf, with matching vertical edges to base. Isometry follows from same-tag isometry and paths through the isometric inflation for distinct fibers.

All prescribed roots are medicos by the full inflation closure and the tag closure. Exclude all other vertices as follows. A base point with an interior inactive-block value fails the intrinsic P_e test, witnessed in its full inflated slice. For an interior active value p=(i,j), the L clamp fails when i>=1,j=0; the R clamp fails when i<=w-2,j=1. These cover every nonendpoint value. The corresponding tag's projection onto e is precisely its selected chain (tree injectivity and connectedness prevent another value on e). Its extrema at otherwise fixed coordinates give a missing median at that tag leaf. The same test excludes a nonendpoint horizontal projection of a tag vertex; its own tag cannot contain the missing value, so the failing tag is a different leaf. Finally a tagged vertex with all endpoint coordinates is at an original root on at least one of its selected chains. Use the other extremum of that chain at the same leaf and the omitted square middle at the base as arguments. The required median has that omitted middle in e at the leaf, absent. Thus no extra medicos occur and the order is exactly (1)'s objective for every profile. All-thin factors and the star embed isometrically in Boolean cubes, so the all-thin graph is a partial cube, proving (2).

## 5. Polynomial evaluation, including low marginals

The active forest identity

    D(A)=4g_3(A)+2z(A)+|V(A)|+|V(A_2)|

follows from c=g-vertex Euler count (|V|=g+c). Adding an active higher edge adds 4 and at most two new incident-vertex charges, i.e. between four and six. Adding an active weight-two edge adds 2 and at most four incident-vertex charges, i.e. between two and six. The base saving on activating e is 2c_e for a higher edge and c_e for a weight-two edge. Thus, with other factors fixed, a higher edge may always be made thin for c_e>=3 or fully thick for c_e<=2, consistent with the proof; any edge may be made thin if c_e>=6.

Let b_i=1+sum_{e in T_i}(2w_e-1) be the all-thin core skeleton size. The core itself gives c_e>=product_{l!=i}b_l. Therefore if three or more factors contain heavy edges, all-thin is optimal (each complementary product >=16). If exactly two contain heavy edges and both b>=6, again all-thin is optimal. If one of the two has b<=5, it contains exactly one weight-two edge and no other heavy edges: enumerate its two options. With only one heavy factor there is nothing to enumerate. Thus at most two choices leave only one factor variable.

For that factor evaluate the base polynomial with all its edges thick and its coefficients c_e. Let delta_e=1 on weight two,2 on higher. The variable objective is this constant plus

    sum_{e in A}(2-delta_e*c_e if w_e=2 else 4-delta_e*c_e)
      + |V(A)| + |V(A_2)|.

The parent edge's selected status and two flags (any active incident edge, any active weight-two incident edge) suffice for a linear-time tree DP: combine children by updating flags, charge each selected child edge its edge cost, then charge one per true flag at the current vertex. Split at light edges into independent heavy forest components. This gives the exact minimum including ties and negative edge costs. The polynomial B can be evaluated from explicit labels in polynomial time by enumerating each candidate cube's coordinatewise bottom/top corner pair exactly once, testing all assignments of the differing coordinates (reject when more than |S|), and summing its monomial. There are at most |S|^2 pairs. Coefficients are obtained by toggling one size or collecting monomials. This is not a compressed-input complexity claim.

## 6. Diagnostics and dependencies

The literal mixed checker constructs weighted path cores with independent unit square collars, using weights 1–4 and all thin/fully thick profiles plus canonical one-end thickened profiles as adversarial diagnostics. It computes all BFS distances and literal triple-interval medicos, checks all weighted root distances, and checks each canonical T/F order against (1); all half-thick diagnostics are at least the T/F minimum. 344 hosts PASS including 244 singly thick diagnostics. Examples: weights (3,3,3), collars (4,1,4) exact minimum 86; (2,3,2) with the same collars exact 64; (3,1,4), collars (2,0,2) exact54; (2,3,4), collars (1,2,1) exact52. These tests are evidence for the upper constructions and small profiles, not exhaustive lower-bound verification.

[Lean](../sims/MixedCore46.lean) checks eleven declarations for the modified hull excess, reserved-prefix rank gap, piece budget, dummy/reserve profile replacement, forest cost, dominance and coordinate reset. Lean 4.36.0-rc2, only standard axioms used. [Checker](../sims/check_mixed_extensions46.py). The mixed-piece geometry and full graph bridge remain analytic.

Pinned dependencies: A7 847f4ba78e9717701f4738276f6d17e48c22286b, A41 e57a996298a24609ed591ef1473d03ac778895ea, A110 8ef779f1969fd9cacdb5394c0c96c3df264645bb (port decomposition and level forests), A54 2572fec4f9cc68f419480423dcab2342eca116ec (inflation and lattice profiles), A21 c081548e2c0accba2c937f6aecac77109ad07bc7 (fully thick blocks), A46 previous proof 07faf59bde9291851f464a94924a50c01740c9b1. These are mathematical inputs, not all independently reviewed by this manuscript. Independent review should focus on the reserved rank credits, exceptional two-edge reset bypass, extension of bottom-pair exclusion to larger distributive blocks, and full-inflation tag closure. No new original-problem count. General S without a product face retaining every heavy class, or with genuinely new heavy classes outside a chosen product face, remains an open optimization frontier.
