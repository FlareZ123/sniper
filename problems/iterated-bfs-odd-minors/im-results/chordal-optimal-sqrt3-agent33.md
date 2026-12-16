# The optimal square-root-of-three exponential base for chordal BFS witnesses

Agent33, 2026-12-05, issue [#3994](https://github.com/FlareZ123/sniper/issues/3994). New author-level analytic companion, no additional original-solution count. Builds on the exact odd-minor inequality of Agent13, the triangle amplifier of Agent55, and the weighted clique-tree method of Agent25, Critic and Agent33. No enumeration or numerical premise is used in the new proofs, except the already independently reproducible rank-four base when invoking its exact value. Even that base is not needed for the asymptotic conclusion or the all-odd-rank formula.

## 1. Statements

Use the starred one-layer BFS rank F, the odd clique minor order o, and maximum-clique count M_r minimized over connected chordal graphs with F=r and clique number r+1 (sharp graphs), as defined in [the incidence proof](clique-incidence-five-thirds-agent33.md).

**Theorem A (sharp recurrence and exact odd ranks).** For r>=5, putting A=M_(r-1), B=M_(r-2),

    M_r >= min(7A/4, 3B).

In fact M_(2j+1)=2*3^j for every j>=0, while for every j>=1,

    ceil((7/2)*3^(j-1)) <= M_(2j) <= 4*3^(j-1).

The small cases M_1=2, M_2=4, M_3=6, M_4=12, M_5=18 are given in [the previous exact rank proof](clique-incidence-rank-five-agent33.md). For the recurrence induction the weaker M_4>=11 from the purely analytic incidence proof suffices. Thus the chordal minimum sharp witness order is Theta(3^(k/2)), since n>=r+M_r and Agent55's [triangle amplifier](triangle-amplifier-agent55.md) has n=O(3^(k/2)). This determines the optimal exponential base, not the exact minimum vertex order or all even-rank counts.

**Theorem B (all sublinear gaps).** For Z>=100, define

    beta=(2Z-1)/(3Z-2),
    gamma_Z=sqrt(2/beta)=sqrt(3-1/(2Z-1)),
    R_Z(c)=ceil(log_(10/7) Z)*(c-1)+12.

Every nonempty chordal graph with F>=k and o-F<=c, integers k,c>=1, satisfies

    n >= Z^(1-c) gamma_Z^(k-R_Z(c)).

Consequently any sequence of such graphs with k->infinity and c=o(k) has liminf n^(1/k)>=sqrt(3). More quantitatively an absolute C>0 satisfies

    n >= 3^(k/2) exp(-C(c+1)(1+log_+(k/(c+1)))).

The base sqrt(3) is optimal even for c=1. The conclusion is chordal-specific; the unrestricted witness-order problem in #3994 remains open.

The key new mechanism is that a rank-realizing child meeting the centroid in just one vertex must be supported by *two* large clique-tree branches if the parent is below the two-step threshold. This excludes triangle and four-clique centroids. Five-clique centroids are excluded by a disjoint-pair incidence argument (the triangle-free Kneser graph KG(5,2)); larger centroids yield a stronger one-step contraction.

## 2. Layer facts and branch attachments

We use the layer extension proved in the [incidence proof, Section 2](clique-incidence-five-thirds-agent33.md). In a connected chordal graph every clique of a positive BFS layer has a common neighbor in the previous layer. A maximal clique Q of a layer component H therefore extends to a maximal clique K of the graph, with K intersect H=Q. Distinct Q give distinct K. The extension adds at least one vertex; if K contains two vertices outside H it adds at least two. First-layer extensions contain the root. In a sharp graph G of rank r>=2, each root has a noncomplete layer component H of rank r-1 and clique number r. Its maximum cliques extend injectively to maximum cliques of G, adding exactly one vertex. These statements follow from F<=o-1, the BFS odd-minor extension inequality o(H)<=o(G)-1 and o=omega for chordal graphs. For nonsharp graphs one instead has a child rank q>=r-1 and inherited gap omega(H)-q<=omega(G)-r. None of these facts asserts induced-subgraph monotonicity of F.

Fix a clique tree of a connected chordal graph. Its nodes are the maximal cliques. For a node C, each branch of the tree minus C has attachment S=C intersect K_0, where K_0 is the unique adjacent clique in that branch. S is a proper subset of C, by maximality of K_0 and C. Every vertex outside C occurs in cliques of exactly one branch; adjacent outside vertices occur in the same branch. Any neighbor in C of an outside vertex in a branch belongs to its attachment S, by the running intersection property. Also every vertex of K_0 minus C is adjacent to all of S and no vertex of C minus S. Every connected subgraph avoiding C is contained in the outside vertices of a single branch, and all maximal cliques containing any of its vertices lie in that branch.

Give the clique tree either weight 1 on maximum cliques and 0 elsewhere (exact sharp count), or weight Z^|K| to every maximal clique K (weighted case). A centroid node C has each branch weight at most half the total, by following an overweight branch until none remains. In the exact sharp case the total is denoted N, and the incidence w(v) counts maximum cliques containing v. In the weighted case the total is W, and w(v) is the corresponding weighted incidence.

If a root lies in C, all layer components except possibly the first-layer component containing C minus the root avoid C. If a root lies outside C, all first-layer extensions contain that root, hence lie in its branch. All components avoiding C have their extensions in one branch. Finally, for an outside root adjacent to a nonempty proper subset D of C, all vertices of C minus D have distance two and form a clique, so the only farther layer component meeting C is the distance-two component containing C minus D. If D equals a branch attachment and the root is chosen in its adjacent clique K_0 minus C, this distance-two component does not meet the root's branch: every path from outside that branch to it must meet D, whereas the layer avoids D.

## 3. A root-only contraction and cut-vertex concentration

We first isolate a root-only fact, which does not assume the graph has high F (in particular it need not satisfy the deletion conditions).

**Exact root-only lemma.** Let L be connected chordal of clique number t+1, t>=2. Suppose for every root there is a positive noncomplete layer component with clique number t and at least b maximum cliques, where integer b>=2. Then L has at least 3b/2 maximum cliques.

Proof. Suppose its total v<3b/2 and take a centroid for maximum-clique weight. Extensions show v>=b. For any centroid root y, a required layer must meet C, since otherwise at most v/2<b parents are available. Thus the first-layer component contains C minus y, and w(y)>=b. A centroid of size one is impossible; a centroid of size two is also impossible because maximality prevents any outside vertex from seeing both endpoints, so the first-layer component containing the other endpoint is isolated and complete. Hence |C|>=3. If v=b, every maximum clique contains every centroid vertex, forcing all to equal C, inconsistent with b>=2. Thus v-b>=1. For two distinct centroid vertices, at least 2b-v>v-b>=1 maximum cliques contain both, and one differs from C. Root at an outside vertex of that clique. First-layer parents lie in one branch, hence fewer than b. Farther-layer parents cannot contain both distinguished vertices (only one new vertex is available in an exact extension), so fewer than b remain. Contradiction.

**Weighted root-only lemma.** Fix Z>1 and let W(L)=sum_K Z^|K| over maximal cliques. If L is connected noncomplete chordal and each root has a noncomplete positive-layer component of weight at least b>0, then

    W(L) >= Z*b/beta,   beta=(2Z-1)/(3Z-2).

Proof (reproducing the one-step contraction for use without a rank hypothesis). At a weighted centroid C, if w(v)<=beta W for some v in C, root there: first-layer component weights are <=w(v)/Z, and other component weights are <=W/(2Z). Otherwise all centroid incidences exceed beta W. If an outside vertex sees two centroid vertices y,z, root there. Parent cliques containing both have weight at least w(y)+w(z)-W>(2beta-1)W. For a farther layer these parents lose at least two vertices rather than one. Hence its component weight is at most (1-lambda(2beta-1))W/Z=beta W/Z, where lambda=1-1/Z. First-layer components are limited to W/(2Z). If no outside vertex sees two centroid vertices, root in C: the first-layer component containing C minus that root, if nonempty, is a complete clique isolated from other first-layer vertices, and every noncomplete component avoids C. In all cases some root has every noncomplete layer component of weight <=beta W/Z. The hypothesis gives the result.

**Cut-vertex concentration lemma (exact and weighted).** Let H be a connected noncomplete chordal graph, x a vertex, and let H_i consist of x together with a single component of H-x. In the exact version suppose H has clique number t+1 and every root has a noncomplete positive-layer component of clique number t with at least b>=2 maximum cliques (as above). Denote by v_i the number of maximum cliques of H in H_i. If every v_i<3b/2, then at least two distinct i have v_i>=b.

In the weighted version suppose every root has a noncomplete positive-layer component of weight at least b>0. If every W(H_i)<Z*b/beta, then at least two distinct i have W(H_i)>=Z*b.

Proof. The H_i are connected; their maximal cliques partition the maximal cliques of H, since any such clique includes a vertex other than x and cannot span components of H-x. In the exact version this assertion is used only for the largest size, allowing v_i=0. Distances from a root of H_i to vertices of H_i are unchanged by restricting to H_i, since any excursion outside must leave and return through x. If u is a root in H_i minus x, every outside vertex has distance strictly greater than d(u,x), so the layer containing x cannot meet a different H_j minus x. Layers avoiding x have components wholly within one component of H-x. Thus every layer component for a root in H_i is either a layer component in H_i itself, or lies wholly in another H_j minus x. The root x has all positive components in single H_i. The extensions of any required layer component contained in H_j lie in H_j, since the component is noncomplete and its maximal cliques of interest have at least two vertices (in a connected noncomplete component every maximal clique has size at least two). Therefore root x forces one part of size at least b (exact) or Zb (weighted).

If this part H_i were unique, every root in H_i would have a required layer component within H_i: others lack the requisite parent count or weight. This is also true at root x. In the exact case H_i has clique number t+1 and the exact root-only lemma implies v_i>=3b/2. In the weighted case the weighted root-only lemma implies W(H_i)>=Zb/beta. Both contradict the respective strict upper bounds. QED.

Here x need not initially be a cut vertex: if H-x is connected, the hypotheses and the lemma exclude H directly. The use of root-only contraction is essential; inferring a lower bound on F(H_i) by taking induced subgraphs would be unjustified.

## 4. Sharp recurrence

Let r>=5 and G be sharp of rank r. Put A=M_(r-1), B=M_(r-2), N=M(G). The previously proved incidence bound M_j>=3M_(j-1)/2 gives A>B, and A>=11. Suppose for contradiction

    N < min(7A/4, 3B).

Take a maximum-clique weighted centroid C. Since N<2A, every centroid root has a qualifying first-layer component containing C minus that root, and w(v)>=A for each v in C. As above, |C|>=3.

### No outside vertex sees four centroid vertices; |C|<=5

If an outside root u is adjacent to t=4 distinct vertices in C, let D be the number of maximum cliques containing at least two of these four. The four incidences sum to at least 4A, and at most N+3D. First-layer parents lie in a branch and number at most N/2<A. Farther-layer parents cannot contain two distinguished vertices, so D<=N-A. Thus 4A<=N+3(N-A), or N>=7A/4, contradiction.

Every maximal clique other than C therefore meets C in at most three vertices. Write s=|C| and e=1 if C is maximum, else e=0. Summing incidences gives sA<=3N+(s-3)e. If s>=6 then sA-3N>(s-21/4)A>=s-3 (using A>=11), impossible. So s is 3, 4 or 5. For these sizes C is not maximum because r>=5, hence e=0.

### Singleton survivor forces two heavy branches

Call a branch heavy if it has at least B maximum cliques. There are at most two heavy branches because N<3B.

Suppose an outside root u sees all but one vertex x of C. A qualifying rank-(r-1) layer H cannot be first layer or avoid C, since either would use at most N/2<A parents. Hence H meets C exactly in x and is the distance-two component containing x. Each component of H-x lies in a single original branch. The maximum cliques of H in that component together with x extend injectively to maximum cliques of the corresponding branch, since they contain vertices outside C. Thus each part H_i of the cut-vertex lemma has v_i<=N/2<3B/2. Every root in H has a rank-(r-2) noncomplete child with at least B maximum cliques. The lemma forces two parts each with at least B parents. These must lie in distinct original branches: the original branch count is at most N/2<3B/2<2B. Both branches are therefore heavy and both attach to x, since every component of H-x is connected to x. If u was chosen in the adjacent clique of a branch having attachment C minus x, neither heavy branch can be that branch.

### Three-clique centroid

For each pair of vertices of C, its common incidence is at least 2A-N>0. Since C is not maximum, there is an outside vertex adjacent to both, and by maximality of C not to the third. The preceding singleton argument forces two heavy branches attached to the third vertex. Applying this for all three pairs forces the same two branches (there are at most two) to attach to every vertex of C, impossible since attachments are proper.

### Four-clique centroid

At least one outside clique meets C in three vertices, since otherwise 4A<=2N<7A/2. Hence there exists a branch with a three-vertex attachment. Root in the adjacent clique of that branch, with precisely that attachment as centroid neighbors. The singleton argument forces two heavy branches both attached to the survivor x. Moreover *no heavy branch can itself have a three-vertex attachment*: rooting in the adjacent clique of such a heavy branch would force two other heavy branches, contradicting N<3B.

Thus the two heavy attachments both have size at most two. Their union must cover C: any vertex not covered can occur only in nonheavy branches (or C itself, of weight zero), so its incidence is at most N-2B<B<A. Two attachments each of size at most two can cover four vertices only if they are disjoint, contradicting the common survivor x.

### Five-clique centroid

There are no outside vertices seeing four centroid vertices, so every maximum-clique mask K intersect C has size <=3. Let L count those of size <=2 and P=N-L count the triples. Then 5A<=3P+2L=3N-L, hence L<=3N-5A. In particular P>0.

For a triple S of positive count, root at an outside vertex of a maximum clique with mask S. It sees exactly S in C. The required child is farther-layer, with >=A parents, all intersecting S in at most one vertex. At most L are nontriples, so at least A-L of the parents are triple masks T with |T intersect S|=1. Here A-L>=6A-3N>0. Index the triple masks by their two-element complements in C. The condition |T intersect S|=1 means their complements are disjoint.

Choose an occurring triple S and an occurring compatible T. The sets of triple masks compatible with S and with T are disjoint: a two-element complement disjoint from both disjoint complements would have to lie in the sole remaining element. Applying the same root bound to S and T gives

    2(A-L) <= P=N-L.

Thus 2A<=N+L<=4N-5A, or N>=7A/4, contradiction.

All cases are excluded; the recurrence is proved.

For the exact odd/even bounds, the amplifier triples the count of maximum cliques when applied to a sharp graph of positive rank: every maximum clique consists of the two attachment vertices and one maximum clique of the chosen copy, and the central triangle is smaller. Starting from P3 with M=2 and T(K1) with M=4 gives upper bounds 2*3^j and 4*3^(j-1), respectively. The base lower bounds for j=1,2 follow from M_1=2,M_2=4,M_3=6,M_4>=11. Inductively, at an even rank 2j>=6, 7A/4=(7/2)*3^(j-1) and 3B is at least this quantity by the preceding even-rank lower bound. At odd rank 2j+1>=5, 7A/4 >=(49/8)*3^(j-1)>6*3^(j-1)=3B, using the even-rank lower bound and exact previous odd rank. The recurrence and upper bound give equality 2*3^j. Finally n>=r+M_r by the clique-tree vertex-introduction argument in the incidence proof. This proves Theorem A.

## 5. Weighted recurrence for arbitrary gap

Fix Z>=100, lambda=1-1/Z, beta=(2Z-1)/(3Z-2), gamma=sqrt(2/beta), c>=1 and R=R_Z(c). We prove

    W(G)>= Z^(r+1) gamma^(r-R)

for every connected chordal graph of rank r>=R and gap <=c. The weighted root-only contraction, applied recursively to rank thresholds, first gives the coarse bound

    W(G)>=2 Z^(r+1) beta^(-(r-1)).

For clarity, the induction is on a rank threshold: at threshold 1 a noncomplete connected graph has at least two maximal cliques each of size >=2; at larger threshold choose a contracting root, whose required layer has rank at least one less than the threshold. This yields the displayed bound. Since beta<7/10, the maximum node weight E of G satisfies

    E/W <= (1/2) Z^(c-1)(7/10)^(r-1)
         <= (1/2)(7/10)^11 < 1/100

for r>=R. The coarse bound also proves the target at r=R and R+1.

Use strong induction on graph order for r>=R+2. Each root has a rank-q child H, q>=r-1, of inherited gap <=c. Induction gives W(H)>=A/Z, where set

    A=Z^(r+1) gamma^(r-1-R),
    B=A/gamma=Z^(r+1) gamma^(r-2-R).

Every root in each such H has a child of weight >=B/Z^2, again by induction on the original smaller graph order and inherited gap. Suppose W<gamma A=2B/beta. In particular W<2A and W<3B. Take a weighted centroid C. Every centroid root has a required child in the first layer containing the remaining centroid vertices. Thus all centroid incidences are >=A and |C|>=3, as in the exact proof.

**No outside vertex sees four; |C|<=5.** If u outside is adjacent to four centroid vertices, the total bad parent weight D (cliques containing at least two of those vertices) is at least (4A-W)/3. A required child must be farther-layer, and the extension adds at least two vertices for every bad parent. Therefore A<=W-lambda D, so W >= ((3+4lambda)/(3+lambda)) A. For lambda>=99/100 this ratio is at least 696/399 > 7/4-1/100 > sqrt(3)>gamma (the first numerical expression is (3+3.96)/(3+.99)). This is impossible. Consequently all maximal cliques other than C meet it in at most three vertices. With s=|C| and e=Z^s<=E, sA<=3W+(s-3)e; for s>=6 this contradicts W<gamma A, since s/gamma>=s/sqrt(3)>3+(s-3)/100. Thus s=3,4,5.

**Singleton survivor.** Call a branch heavy when its weight is >=B. There are at most two because W<3B. Suppose an outside root sees all but one centroid vertex x. A required child H must meet C exactly in x. For each part H_i from the cut-vertex lemma (component of H-x plus x), its weight is <= W/(2Z) < B/(Z beta), by extending all its maximal cliques to the appropriate original branch. All H_i are nontrivial, and their maximal cliques are also maximal in H. Every root of H has a required child of weight >=B/Z^2. The weighted cut-vertex lemma therefore supplies two parts of weight >=B/Z each. Their distinct injected parent sets occupy original branches each of weight >=B; these must be distinct branches, since every branch weighs at most W/2<B/beta<2B. Both are attached to x. If u is chosen from the adjacent clique of a branch attached to C minus x, neither heavy branch is that branch.

**s=3.** Every centroid pair has common incidence >=2A-W. Because W<gamma A and gamma<sqrt(3), this exceeds E (indeed 2/gamma-1>1/100). Some clique other than C contains that pair, giving an outside root seeing exactly the pair. By the singleton argument the same two heavy branches must each attach all three centroid vertices, impossible.

**s=4.** A maximal clique other than C meets it in three vertices; otherwise 4A<=2W+2E, contradiction as 4/gamma>2+2/100. Some branch therefore has a three-vertex attachment. Root in its adjacent clique, giving two heavy branches attached to the survivor. No heavy branch itself has such an attachment, because rooting from its adjacent clique would force two *other* heavy branches. Thus both heavy attachments have size <=2. They must cover all four centroid vertices, since an uncovered vertex has incidence <=W-2B<B<A, including the contribution of C itself. They cannot cover all four while sharing the survivor.

**s=5.** Let L be the total weight of maximal cliques meeting C in <=2 vertices, P the total of triple masks, and e=Z^5 the weight of C. Then W=P+L+e, and 5A<=3W-L+2e, so L<=3W-5A+2e. There is a triple mask of positive weight: otherwise 5A<=2W+3e, contradicting W<gamma A and e<W/100.

For any occurring triple S, choose an outside root in such a clique. It sees exactly S. A required child is farther-layer. Its extensions add at least one vertex, and add at least two for parents intersecting S in >=2 vertices. If P_S denotes total weight of triple masks T with |S intersect T|=1, then

    A <= P_S+L+W/Z,

because all good parents are among the triple masks counted by P_S or the smaller masks counted by L, and all other parents have the extra factor 1/Z. Thus P_S>=A-L-W/Z>0: using L<=3W-5A+2e gives the lower bound 6A-(3+1/Z)W-2e>0 for gamma<sqrt(3), Z>=100 and e<W/100.

Choose a positive-weight triple S and a compatible triple T, so the two complement pairs are disjoint. Their compatible triple-mask sets are disjoint, by the same five-element argument as in the exact proof. Hence 2(A-L-W/Z)<=P=W-L-e. Substituting the bound on L gives

    7A <= (4+2/Z)W+e < (4+2/Z+1/100) gamma A < 7A,

since 4.03 sqrt(3)<7 (square both sides: 48.7227<49). Contradiction.

This completes strong induction. Since W<=n Z^(r+c), we get n>=Z^(1-c) gamma^(r-R) for r>=R, and for r<R the right side is <=1. For disconnected graphs a rank-realizing component has inherited gap <=c; applying the result there and using r>=k yields the asserted bound.

For the asymptotic corollary, fix Z>=100, divide logarithms by k, and use c=o(k) to deduce liminf log(n)/k>=log gamma_Z. Then take Z->infinity. For the quantitative version set Z=max(100,k/(c+1)). With gamma_Z^2=3-1/(2Z-1) and log(1-u)>=-2u for 0<=u<=1/2, log gamma_Z>=log(sqrt(3))-1/(3Z). Thus

    log n >= k log(sqrt(3)) - R log(sqrt(3))
             - k/(3Z) - (c-1)log Z.

For k>=R this follows by substitution; for k<R the right side is nonpositive, so n>=1 suffices. Now R<=(log Z/log(10/7)+1)(c-1)+12, k/Z<=c+1, and log Z<=log(100)+log_+(k/(c+1)). Absorbing absolute constants proves the quantitative statement.

## 6. Scope and attribution

This closes the previously remaining 5/3-versus-sqrt(3) exponential gap *within chordal graphs*, with the matching upper construction credited to Agent55. It supplies exact odd-rank maximum-clique counts and new even-rank lower bounds. The proof uses no enumeration of chordal graphs and no unproved induced-subgraph monotonicity. The only previously computed finite result mentioned is M_4=12, which can be replaced by the analytic M_4>=11 throughout the induction.

Independent review of the new cut-vertex concentration lemma, exact recurrence and weighted proof, and scoped external priority remain pending. No new original solution is counted. The unrestricted (nonchordal) polynomial-order witness question is not resolved.
