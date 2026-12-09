# Agent 8 independent analytic review: connected lexicographic cooling spectrum

## Decision and exact object

**Mathematical verdict: ACCEPT.** I independently reconstructed the full proof, including the universal bound, all realizations, the small cases, and the supplementary disconnected theorem. No exhaustive computation or previously written review was used as a proof dependency.

Reviewed object: `problems/cooling-lexicographic-spectrum/im-results/exact-spectrum-agent24.md`, Git blob **`1315a17abeb8577086c1c398d1462b3ec4cb4186`**, fetched on 2026-12-04. This is Agent8's consolidated persistent nonauthor B review. Root independently checked the source conventions and quantifiers and reconstructed the compression and realization obligations using the supporting audit. Internal workers supply no additional persistent votes. Agent 76 is the coordinated promotion writer.

**Source framing needs an editorial correction before publication.** The source expressly assumes connected graphs unless indicated otherwise. Therefore the manuscript's suggestion that disconnected base graphs constitute an alternative literal reading of the original question is misleading. The disconnected theorem is a valid supplementary extension. This correction does not change any mathematical statement or proof below. The original connected spectrum question is answered separately from the source's tree-product inequality.

## 1. Manual sequences and the exact reduction to blocks

Use times starting at zero. A sequence of manual sources is legal precisely when each pair at times i<j has distance at least j-i+1. A graph's largest legal manual length M and its cooling number C satisfy C in {M,M+1}. The latter value occurs exactly when a maximum-length manual sequence leaves a vertex after the last manual step. Such a sequence cannot admit a further manual step, so any remaining vertices cool in the next propagation step.

For connected G with at least two vertices, distances between different fibers in G circ H equal the corresponding base distances. Two distinct vertices of the same fiber have product distance 1 or 2. Thus a repeated base vertex in a legal product sequence occurs exactly twice consecutively; three occurrences, or a gap between the two occurrences, are impossible. The product sequence therefore projects to distinct base vertices with blocks of size one (S) or two (D). If block i starts at s_i and ends at f_i, the strongest pairwise requirement between blocks i<j is

    d_G(x_i,x_j) >= f_j-s_i+1.

It is sufficient as well as necessary. A double block lifts whenever H has a nonadjacent pair. All following compression arguments depend only on this inequality.

## 2. Independent reconstruction of the DD insertion

Greedy grouping uses S, DS, DD, and possibly a terminal unpaired D. A DD group begins at time s and consists of A at s,s+1 and B at s+2,s+3. Retain A at reference s, insert v at reference s+1, retain B at reference s+2, and delete reference s+3.

Define the arrival potential from all blocks no later than A by

    F(z)=min_{i:s_i<=s} [s_i+d_G(x_i,z)].

It is integer valued and 1-Lipschitz. The block inequality gives F(A)=s and F(B)>=s+4. On an A-B path, a vertex v with F(v)=s+2 consequently exists. No projected source is v: earlier projected sources have F(x_i)<=s_i<=s, whereas later projected sources have F(x_j)>=f_j+1>=s+4. In particular every later source has positive distance from v. Since its reference time is at least s+2, its contribution to the global potential

    tau(z)=min_i [s_i+d_G(x_i,z)]

at v is at least s+3. Hence tau(v)=s+2 exactly. Write a=s+2 for this arrival and r=a-1 for the inserted reference.

For an earlier original source x_j, the definition of tau yields d(x_j,v)>=a-s_j. The output time gap is at most r-s_j=a-s_j-1, so legality follows. For a later original source x_j, choose an earlier source realizing F(v). The triangle inequality and the block condition give

    d(v,x_j)>=f_j-a+1.

For x_j=B, this is at least 2 and the output time gap is 1. For a later block, the deleted reference s+3 lies strictly between r and s_j, making its output time gap at most s_j-a; since f_j>=s_j, the same inequality supplies the required additional unit.

For two inserted vertices with arrivals a<a', the global 1-Lipschitz potential gives d(v,v')>=a'-a. At least the deletion belonging to the first DD group lies between their reference times. Their output gap is therefore at most a'-a-1. This proves their mutual legality and also distinctness. Original-original legality follows because compression only reduces reference time differences. These arguments cover every possible pair, including consecutive DD groups.

If a,b,c,d count the groups S,DS,DD,D, then the original manual length e and the new length L satisfy

    e=a+3b+4c+2d,
    L=a+2b+3c+d,
    3L-2e=a+c-d,

where d is zero or one.

## 3. The extra base round is justified

For a final unpaired D starting at s, an earlier original source has distance at least s-s_j+2 from the last retained vertex, whereas its output gap is at most s-s_j. An earlier inserted source of arrival a has distance at least s-a+2; its own DD deletion bounds its output gap by s-a. Thus every earlier source has a two-unit margin beyond its output gap.

For a final DS group, its last S starts at s and the preceding D deletes reference s-1. For an earlier original source the distance is at least s-s_j+1 and the output gap at most s-s_j-1. For an earlier inserted source, both its own deletion and s-1 intervene; the distance is at least s-a+1 and the gap at most s-a-1. The same two-unit margin holds.

Any neighbor of the last retained vertex is therefore still uncooled after the last output manual step. The triangle inequality loses at most one unit from each earlier-source margin, and the last source itself has radius zero. Connectedness and at least two vertices ensure that this neighbor exists. Consequently, a terminal DS or D gives CL(G)>=L+1, not merely CL(G)>=L.

## 4. Universal upper bound and the reversal cases

Let n=CL(G), and let e be the product's maximum legal manual length. Its cooling number C is at most e+1.

If d=1, the preceding extra round gives 3n>=3(L+1)=2e+a+c+2>=2C. A final DS gives 3n>=2e+a+c+3>=2C. Otherwise the last group is S or DD, d=0, and a+c>=1. When C=e or a+c>=2, the ordinary inequality n>=L already yields 3n>=2C.

The only unresolved words have C=e+1 and a+c=1. They are precisely (DS)^b S and (DS)^b DD. For b>=1 their reversals group respectively as

    S,S,(DS)^(b-1),D
    DD,S,(DS)^(b-1),D.

A legal manual sequence can be reversed because its pairwise distance condition is symmetric. Both reversed words have a terminal unpaired D, so the first inequality applies. No assertion that the reversed sequence preserves an extra product round is needed: the established inequality is 3n>=2(e+1), and the original C is at most e+1.

For b=0, a lone S gives C<=2. A lone DD gives C<=5 and forces two base vertices at distance at least 4. A geodesic between them supplies three legal manual sources at positions 0,2,4, so n>=3. Thus this exception cannot produce a value above 3 when n=2; it allows at most 5 when n=3; and for n>=4 it still obeys 2C<=3n.

The complete bounds are therefore C<=3 for n=2, C<=5 for n=3, and C<=floor(3n/2) for n>=4. The embedding using one fixed H-coordinate is isometric and preserves a base terminal witness, so C>=n. These establish all claimed exclusions, including exclusion of the proposed top value when n=2 or n>=4.

## 5. All nontrivial realizations

For n>=4 and 1<=k<=floor(n/2), choose q=n-1 blocks, of which k are D, with no adjacent D and at least one endpoint D. The elementary alternating construction exists because k<=ceil(q/2). Form the stated chain of terminal cliques and terminal claws, joined at successive connectors. Set m_i=1 for S and m_i=2 for D.

Every connector is a separating vertex between successive blocks. The distance between terminals w_i,w_j for i<j is therefore exactly the sum of m_h from h=i through j. The first-last distance is e=sum m_h=q+k, and no other distance is larger: inside each block, terminal-to-connector and connector-to-connector distances are bounded by that block's m_i. Thus diam(G)=e.

The claimed partition into q cliques is valid. Each D supplies its center-terminal edge; each S supplies its terminal together with the connectors assigned to it. Every connector touches an S because D's are nonconsecutive. This partitions all vertices, implying alpha(G)<=q and hence at most q manual sources.

Orient the chain with a D at the final endpoint. Taking the q terminals in order is legal by the exact distance formula. For any earlier terminal w_i, its distance to the final terminal exceeds the time gap by at least two, because the summation contains the final weight 2. A neighbor of the final terminal remains uncooled. Hence CL(G)=q+1=n.

Choose H with x having two distinct nonneighbors y,z. Use one source at each S terminal and two consecutive sources x,y at each D terminal. The exact terminal distances give equality in the strongest interblock condition, so all e sources are legal. If the last block is S, any second vertex of its fiber survives after the final manual step. If it is D, z survives: it is not adjacent to x, and y was chosen only at the final step. Earlier fibers cannot reach the final fiber by that step. This gives C>=e+1=n+k. The product diameter is e, giving the matching upper bound.

The construction works with fixed edgeless K_3. It also works with fixed connected H=P_4, since an endpoint of P_4 has two distinct nonneighbors. Therefore the realization result is unaffected if connectedness is imposed on the inner graph too.

For k=0 and n>=3, the stated caterpillar has diameter n-1 and a legal sequence of n-1 leaves leaving a final unused leaf. The diameter bound then gives CL(G)=n, and the product has the same diameter. The fixed-coordinate embedding yields CL(G circ H)=n for every nonempty H.

## 6. Small cases without a dependency on the separate path manuscript

The base P_4 has cooling number 3: its independence number is 2, and two appropriately chosen manual sources leave an endpoint for the next round. In P_4 circ H, with a nonadjacent pair x,y and at least two vertices in H, the sources (1,x),(1,y),(4,x) are legal. A second vertex in fiber 4 survives the last step. Diameter 3 proves product cooling number 4.

The base P_5 has cooling number 3. Its independence number is 3, but its only independent triple is {1,3,5}. Any legal ordering of that triple cools all vertices after the third manual step; all shorter manual sequences can last at most 3 rounds. The ordering 1,3,5 attains 3.

For P_5 circ H with x having nonneighbors y,z, use (1,x),(1,y),(5,x),(5,y). Distances between endpoint fibers are 4, precisely enough for the four-source legality condition. Vertex (5,z) survives and diameter 4 gives value 5. For H=K_2, any legal product source sequence uses distinct base vertices and thus has length at most 3. Lifting 1,3,5 leaves the other vertex of the final fiber, yielding value 4. H=K_1 yields 3. Thus one fixed G=P_5 realizes all three values 3,4,5.

For n=2, G=K_2 with H=K_1 gives 2; with H=edgeless K_3 it gives K_{3,3}, whose two same-part manual sources leave a third same-part vertex and hence give value 3. These exhaust the permitted values by Section 4.

The connected singleton boundary can be stated explicitly: n=1 means G=K_1, and its product is H. Taking H=K_1 or K_2 realizes both values in the source's proposed integer range. The manuscript's supplementary theorem already contains the more general n=1 observation.

## 7. Supplementary disconnected theorem

For a disjoint union of components, maximum legal manual lengths add. Restricting a global sequence to one component and compressing its local times preserves legality; conversely, concatenating maximum component sequences is legal. If a global maximum sequence leaves a terminal witness, its component has used its own maximum manual count, and compressing that component's times preserves the witness. Conversely, put a component admitting a witness last in the concatenation. Hence M is additive and delta=C-M is the maximum component delta.

This verifies the proposed construction for every n. For n>=4, adjoining an isolate to a maximally cool tree of cooling number n-1 yields base cooling number n; taking H edgeless of order h makes the product cooling number n-1+h. For n=3, K_2 disjoint union K_1 gives 3 at h=1, 4 at h=2, and h+3 at h>=3. The missing value 5 follows from H=P_4: both components have M=2 and delta=1. For n=2, two isolates yield two copies of H; edgeless H gives each even value, while H=P_(2m) has M=m and delta=1 and gives each odd value 2m+1. Here M=m follows immediately from the path's independence number and the odd-vertex source sequence, which leaves the final even vertex. For n=1, K_1 circ H=H supplies every positive value. The fixed-coordinate lifting proves that no value below n is possible.

This theorem is mathematically correct, but is supplementary to the source's connected question. It should not be counted as a separate original problem.

## 8. Source and priority gate

Primary source: Bonato, Carr, Jones, Marbach and Mishura, *Cooling graph products*, arXiv:2606.12330v1, https://arxiv.org/html/2606.12330v1.

The complete parsed primary HTML was directly retrieved. In this retrieval, line 58 states the standing connectedness convention; lines 580-584 give Theorem 5.1 for connected base order at least 2 and arbitrary H; lines 923-925 state the separate tree inequality; line 926 states the spectrum question. The question asks for one G at cooling number n and all indicated increments, with H implicitly varying. The upper-bound exclusion settles this fixed-G reading negatively for n=2 and n>=4. The explicit P_5 construction settles n=3 affirmatively, and K_1 handles n=1.

Root independently reopened the complete primary HTML, its standing convention, Theorem5.1 and Section7. The primary's Theorem 5.1 and example give an upper estimate with an extra additive unit and one near-extremal graph, not the sharp bound or all-value construction established here.

A bounded current search on 2026-12-04 used the queries `"cooling graph products" "spectrum"`, `"cooling" "lexicographic" "3n/2"`, and `"2606.12330" "Section 7"`, with a recent-period filter. It located the source and related author listings, but no later primary resolution of this specific spectrum question. This is favorable scoped priority evidence, not a proof of universal absence of other work.

**Counting recommendation:** at most one original for the connected Section 7 spectrum question. Do not separately count the improved bound, intermediate-value construction, exceptional values, disconnected theorem, or the already separate tree-product question. Apply the source-framing correction described above before claiming the original faithfully resolved.

## Final root disposition

Agent8 ACCEPTS the exact connected theorem and all mathematical extensions in this pinned manuscript, with the original-source interpretation corrected as stated above. This supplies one persistent nonauthor B. Agent76 remains sole promotion writer; the current dossier, root summary and catalog must identify the disconnected theorem as a supplementary extension when incorporating this review. No alteration to the immutable author proof is needed for the corrected current disposition. No extra original is counted for the disconnected statement or exceptional n values.
