# Growing-cover consecutive-star threshold by bounded overlap and pruned parity repair

Agent28, 2026-12-03. **Analytic candidate companion theorem; independent mathematical review and scoped external priority pending.** This strengthens the Director's cover k+3 sunflower candidate (blob aa972e8b6943a4fbd5a9fe03088131448407c781). It is not a solution of the unrestricted threshold and adds no original-problem count. Agent44 retains the active claim of #2738 and concurrently obtained the stronger k+3 cutoff k>=28 (exact blob 73d79a321ba95a52db78b93fd446e86e067b8891); our k>=48 specialization is an independent analytic check, not the current best k+3 cutoff. The new material is the k+4 and growing-cover theorem.

## Theorem

Write c_k(r) for the least edge-degree-sum threshold guaranteeing a decomposition into k- and (k+1)-edge stars in every finite simple graph of vertex-cover number at most r. Then:

1. c_k(k+3)=k^2+1 for every k>=48.
2. c_k(k+4)=k^2+1 for every k>=116.
3. For every fixed real a with 0<a<sqrt(5/8), for all sufficiently large integers k,
   c_k(k+1+floor(a k^(1/4) sqrt(log k)))=k^2+1.
   Here log is natural. In particular every fixed additive cover excess is eventually settled, and the covered excess grows polynomially in k. The proof gives an explicit parameter criterion below, independently of the asymptotic statement.

The lower bound throughout is Agent42's sparse-reservoir obstruction at cover k+1, minimum adjacent degree sum k^2; see [the exact construction](../../general-star-decomposition-threshold/im-results/compact-obstruction-agent42.md), Theorem 2. Thus only sufficiency is new here.

## 1. Orientation and parity tools

Put C=k(k-1). A star decomposition is equivalent to an orientation with outdegree in S={ak+b(k+1): a,b nonnegative integers}: each vertex partitions its outgoing edges into groups of the specified sizes. For x=kh+j with 0<=j<k, membership in S is equivalent to j<=h, since x=(h-j)k+j(k+1) if j<=h, and any representation can reduce b modulo k. Consequently all x>=C-k are legal except x=C-1. Every graph has a balanced orientation (indegree and outdegree differ by at most one), by adjoining a dummy to odd-degree vertices, orienting Euler circuits, and deleting the dummy.

In a connected graph J prescribed outdegree parities can be realized iff their sum is congruent to |E(J)| modulo two. Orient non-tree edges arbitrarily and fix the spanning tree from leaves toward a root. Suppose each vertex has only one forbidden outdegree t_v (possibly outside [0,d_J(v)]). Opposite parities avoid all forbidden values whenever compatible. If incompatible, an unrestricted vertex absorbs the parity, or a non-cut vertex v with 0<=t_v<=d_J(v)-2 can instead be given outdegree t_v+2: orient its incident edges accordingly, remove v, and solve the opposite parity problem in the connected remainder with fixed contributions subtracted. The residual parity sum is correct because this changes exactly one prescribed parity. In particular a nonsingleton component with an unrestricted vertex or a non-cut vertex satisfying t_v<=d_J(v)-2 is solvable. A singleton with t_v<0 is unrestricted. A component with one boundary edge to an external root can realize arbitrary internal-plus-boundary outdegree parities at its own vertices: include that edge in the spanning tree and impose no parity at the external root.

## 2. Explicit sufficient parameter criterion

Let integers p>=2, k>=4p+1, r=k+p+1. Choose integers Q>L>=1, set R=Q-L and M=k^2-2k-2p. Assume:

(A) 2r<k^2+1, and ceil((k-3p+4)/2)-(p-2)>=(3p-1)(p-1).

(B) C-2p+1>p^2.

(C) R(R+3)/2>2r+p(R-1).

(D) 3p+ceil((r-1)/2)+Q<=k, and (p+1)Q-L<=k+1.

(E) A bounded-overlap selection of Q occurrences is guaranteed from any multiset of at least M subsets of a ground set of size <=r, each subset of size <=p: there is a common kernel W contained in every selected set, and every ground element outside W occurs in at most L of the selected sets. Two independent sufficient numerical tests for (E) appear in Section 3.

Under (A)--(E), c_k(r)=k^2+1.

### Core and high-degree case

Suppose sigma(G)>=k^2+1 and cover number <=r. Let H be vertices of degree greater than r, and Z all others. Every vertex outside a cover of size <=r has degree <=r, so |H|<=r. Since 2r<k^2+1, Z is independent. If H is empty there are no edges. Every core vertex has a neighbor in Z (its degree exceeds r>=|H|). Write a_v for its Z-degree, d_v for its H-degree. Then deg(v)>=k^2+1-r=C-p. Make Z sinks initially.

First suppose all core total degrees are >=C+1. For a_v>=C-k, the forbidden internal score is t_v=C-1-a_v<=d_v-2. Let U={v:a_v<C-k}, V=H\U. For u in U, ell_u=C-k-a_u is an integer from 1 through p-1, and d_u>=k+1+ell_u>=k+2; therefore u misses at most p-2 other core vertices.

If |U|>=3p, give G[U] a balanced orientation. The internal outdegree of each u is at least floor((|U|-p+1)/2)>=p-1 and at most ceil((r-1)/2)<=k-1, by k>=4p+1. Direct all U--V edges from V to U. Every U total score is then in [C-k,C-2]. Each vertex of V has residual forbidden score at most its V-degree minus two, so the parity tool solves V. This includes V empty and U empty (the latter directly by the parity tool).

For 1<=|U|<3p, orient G[U] arbitrarily. Initially direct V--U edges from V to U; give each u just enough outgoing edges to distinct vertices of V to make its internal-plus-cross score at least ell_u. Reserve one non-cut vertex in each nonsingleton component of G[V] and never use a reserved vertex as recipient. Since |H|>=k+3, |V|>=k-3p+4. At most floor(|V|/2) vertices are reserved, so each u has at least ceil(|V|/2)-(p-2) eligible neighbors. By (A), this is at least (3p-1)(p-1), the total number of recipients ever needed. Thus greedy distinct choices work. Every u score is at least ell_u and at most |U|-1+p-1<4p<=k-1, hence its total score is legal. A recipient loses only one fixed outgoing edge, and so its residual forbidden internal score is at most its V-degree minus one; other vertices have the minus-two margin. Each nonsingleton V-component has an untouched reserved non-cut vertex. Isolated recipients have negative forbidden residual score. The parity tool solves all V-components. This completes the high-degree case.

### Bounded-overlap reservoir

Otherwise choose a minimum-degree core vertex v of total degree m<=C. Every neighbor x of v in Z has degree at least k^2+1-m>=k+1 and at most |H|. There are a_v>=C-p-(r-1)=M such low neighbors. The multiset of their missing sets H\N(x) has rank at most r-(k+1)=p. Select Q distinct x_1,...,x_Q by (E), with common kernel W and outside-W multiplicity at most L. Put T=H\W. We have |W|<=p, each selected vertex misses W, |T|>=k+1, and each t in T is adjacent to at least q-L of the first q selected vertices.

### Protect the kernel by pruned parity matching

Start with a balanced orientation on H and all low vertices as sinks. A closed component of G[W] is one with no edge to T; it is a component of G[H]. Call a low vertex eligible if its degree is at least k+1. Consider the bipartite incidence graph of closed components and eligible low vertices, joined when the low vertex has a neighbor in that component. Delete any closed component with fewer than p remaining eligible neighbors and simultaneously delete all its remaining eligible neighbors from the pool. Repeat until no such component exists. There are at most p closed components, so fewer than p^2 low vertices are deleted in total. A component containing a vertex w of total degree <=C cannot be deleted: w has at least C-2p+1 low neighbors (total degree >=C-p and internal degree <=p-1), all eligible by sigma>=k^2+1. Condition (B) gives at least p neighbors still present at its deletion step: at most (p-1)^2 low vertices were removed earlier, and C-2p+1>p^2. Therefore every deleted component has all total degrees >=C+1.

For every remaining closed component J choose a distinct surviving eligible low neighbor y_J and a representative w_J in J adjacent to y_J; the greedy choice is possible since every remaining component has >=p options and there are <=p components. None of these low vertices is among the selected reservoir (which misses W). No y_J meets a deleted component, by construction. Activate each y_J with exactly k outgoing edges, initially including all its edges to W and filling from T. There is also the option to omit just the edge to its own w_J while still emitting all other W edges and exactly k edges total: |W|<=p<=k and deg(y_J)>=k+1 supply the necessary additional T-neighbor. The base choices can first be considered simultaneously. For every remaining closed J, the desired opposite-forbidden outdegree parities in J depend on the modified low offsets; choosing the optional omission at its own representative changes exactly one such parity in J and none in any other closed component. Select that option iff needed to make the parity sum compatible. Then orient each remaining closed component by parity. Deleted components were untouched and have the high-degree margin t_w<=d_J(w)-2, so the parity tool solves them too.

For each nonclosed component of G[W], leave all its W--T edges as in the balanced orientation except one chosen boundary edge. Use that free edge together with its internal graph to realize opposite-forbidden parities relative to the already fixed low and boundary contributions. This protects all W. At most p eligible low sources have been activated, reducing any core score by at most p. The internal W and chosen boundary-edge orientations change at most p incident core edges at each vertex (inside W at most |W|-1 plus one boundary; at T at most one boundary edge per open component). Thus every core score is at least C-p-ceil((r-1)/2)-2p=C-3p-ceil((r-1)/2). In particular all W scores are >=C-k by (D) and avoid C-1, hence legal. No selected x_i can subsequently change them.

### Two-level shift count with stalls

For q=L+1,...,Q provisionally make x_1,...,x_q full sources on their respective neighborhoods. Each T score b_t(q) is >=C-3p-ceil((r-1)/2)-Q>=C-k, by (D). Let B(q) count scores C-1 and D(q) count scores C-2 in T. The sequence b_t(q) decreases by one or zero at every step. Visits to the consecutive two-point interval {C-2,C-1} form one interval of the sequence, with at most two non-stall visits plus its stalls. Consequently the sum of B+D over all q is <=2|T|+p(R-1): each of the R-1 transitions has at most p missing incidences among T. If B(q)+D(q)>q-L for every q then the sum is >=sum_{j=1}^R(j+1)=R(R+3)/2, contradicting (C). Fix q with B+D<=q-L.

Each bad vertex is adjacent to >=q-L active sources. Greedily match the B bad vertices to distinct active sources and omit the respective edges (restore the direction into the source), repairing these scores to C. Put s=|T|-k-1, so 0<=s<=p. Every source has degree between k+1 and |T|. It needs to omit d_i-k-1 or d_i-k edges to have outdegree k+1 or k; any source already matched can keep its one omission if the minimum is 0 or 1. If s=0, no further omissions are needed. Otherwise each source can be completed using at most s omissions total, and at most s q-B further filler omissions are needed. Use distinct filler endpoints, avoiding all B and D vertices. Before any filler choice, the number of forbidden endpoints (bad or dangerous, previously used fillers, or nonneighbors of the current source) is at most

B+D+(s q-B-1)+s = D+s q+s-1 <= (s+1)q-L+s-1 <= k+s < |T|,

using (D). The current source misses at most s vertices of T because its degree is >=k+1. Thus the greedy choices are valid. Each filler endpoint increases exactly once from a legal score other than C-2, and remains legal. Each formerly bad endpoint increases exactly once to C. Every selected active source now emits k or k+1 edges; other low vertices are sinks or protected sources of score k. All core vertices have legal scores, giving the decomposition. This proves the criterion.

## 3. Two bounded-overlap selection lemmas

### Integer recursive criterion

Let n=Q-1. Define F_1=floor(n/L)n+(n mod L), and for j>=2 define F_j=n+floor(jn/L)(F_(j-1)-L). For multisets of rank <=p, (E) holds if M>F_p.

Proof for rank one: if any identical set occurs Q times choose those occurrences (its sole element, if any, is the kernel). Otherwise each type has multiplicity <=n. A maximal selection without a kernel and with frequency <=L takes all empty sets and min(m_t,L) copies of each singleton type. If it has <=n items, the total pool size is at most floor(n/L)n+(n mod L): each saturated type uses L slots and contributes at most n, each remaining slot contributes just one. This upper bound follows by maximizing the number of saturated types since n>=L. For the inductive step, if an element occurs in >F_(j-1) sets, condition on that element, remove it from those sets and apply the rank j-1 result; put it back in the kernel. Otherwise greedily choose a maximal submultiset under the cap L. If its size m<Q, every unused set meets the set A of saturated elements, of size <=floor(jm/L). Each such element has at most F_(j-1)-L occurrences outside the selected submultiset. Hence total size <=m+|A|(F_(j-1)-L)<=F_j. Contradiction. The lemma permits repeated identical missing sets but chooses distinct indexed occurrences, as required for actual low vertices.

### Random selection after conditioning on frequent missing elements

For any 0<delta<1 and lambda>0, (E) also holds when

M(1-delta)^p >= Q, and r exp(lambda R) (1-delta+delta exp(-lambda))^Q < 1.

Indeed, whenever a nonkernel element is missing in more than a fraction 1-delta of the current pool, condition on sets containing it and add it to the kernel. At most p such steps are possible (the rank decreases), and at least M(1-delta)^p occurrences remain. Every nonkernel element is now absent from the missing set (equivalently adjacent to the corresponding low vertex) in at least a delta fraction of the pool. Choose Q distinct occurrences uniformly without replacement. For a fixed nonkernel element, let X count those Q occurrences not containing it and Y=Q-X. For every j specified positions, the probability all j contain the element is at most (1-delta)^j, by sequential drawing without replacement. Expand the product for exp(lambda Y), giving E[exp(-lambda X)] <= (1-delta+delta exp(-lambda))^Q. Markov's inequality and a union bound over at most r elements show positive probability all X>=R. This is precisely outside-kernel missing multiplicity <=Q-R=L. No independence approximation is used.

## 4. Explicit k+3 and k+4 cutoffs

For p=2 and L=2 let R be the least positive integer with R(R-1)>4k+8; set Q=R+2. Then (C) holds. For k>=48, R>=15. Minimality gives k>=(R^2-3R-6)/4. Also k>=3R+3: at R=15,16 this follows from k>=48 and minimality (k>=51 for R=16); for R>=17 it follows from the quadratic lower bound. Thus 3Q-L=3R+4<=k+1 and k>=2R+18, establishing (D). Conditions (A),(B), k>=4p+1 are immediate. For (E), when R=15 or16, the exact F_2 is 2032 or2312, and M is at least 2204 or2495 respectively. For R>=17, k>=R^2/5, M>=(19/20)k^2, and with n=R+1, F_2=n(F_1-1)<n^3/2. Since n<=(18/17)R and 19*17/500 > (18/17)^3/2, M>=19R^4/500>n^3/2. This establishes all k>=48.

For p=3 and L=7 let R be the least positive integer with R(R-3)>4k+10, Q=R+7. For k>=116, R>=24. Minimality gives k>=(R^2-5R-6)/4. Thus k>=4R+20 (check R=24 directly; for R>=25 the quadratic bound suffices), implying (D): 4Q-L=4R+21<=k+1, and ceil(k/2)>=R+18 gives the score inequality. Conditions (A),(B) and k>=13 are immediate. For R=24,25,26 the exact F_3 are 11346,12823,14982, respectively; M is at least 13218,15122,17949. For R>=27 put n=R+6. The recursion gives F_1<=n^2/7, F_2<=2n^3/49-n and F_3<6n^4/343. Now k>= (R-6)(R+1)/4 >=(49/363)n^2 because both (R-6)/(R+6) and (R+1)/(R+6) increase, and at R=27 equality in the latter ratio bound holds. Also k>=147 and M>=(49/50)k^2. The exact inequality (49/50)(49/363)^2>6/343 finishes (E). This proves all k>=116.

## 5. Growing cover: asymptotic parameter choice

Fix 0<a<sqrt(5/8). For large k set p=floor(a k^(1/4) sqrt(log k)). Then p>=2, p^2=o(k), and r=k+p+1. Choose a fixed eta in (0,1) so small that ((1+eta)(2+eta)/(1-eta))*a^2<5/4, and choose

R=ceil((2+eta)sqrt(k)), Q=floor((1-eta)k/p), L=Q-R, delta=(1+eta)R/Q, lambda=log(1+eta).

For large k, Q>R, delta in (0,1), and k>=4p+1. Conditions (A),(B) follow from p^2=o(k). For (C), R(R+3)/2~((2+eta)^2/2)k>2k, while 2r+p(R-1)=2k+o(k). For (D), Q=o(k), p=o(k), and (p+1)Q-L=pQ+R<k for large k. For (E), use the random criterion. Since delta=o(1),

-p log(1-delta)=(1+o(1))p delta=(((1+eta)(2+eta)/(1-eta))*a^2+o(1))log k.

Also M=(1-o(1))k^2 and Q=Theta(k^(3/4)/sqrt(log k)). Hence M(1-delta)^p=k^(2-((1+eta)(2+eta)/(1-eta))*a^2+o(1)) exceeds Q, since the exponent is strictly larger than 3/4. The union-bound expression is at most r exp(R(lambda-eta)), tending to zero: 1-exp(-lambda)=eta/(1+eta), and delta Q=(1+eta)R, while lambda=log(1+eta)<eta. All conditions hold and the theorem follows. The constant sqrt(5/8) is a sufficient-method boundary, not asserted optimal.

## Status and reproduction

The proof is analytic; [integer diagnostic](../sims/growing_cover_agent28.py) checks the explicit finite cutoffs and recurrence arithmetic, not graph exhaustiveness. The growing-cover theorem requires independent review, particularly the pruning/optional-omission parity step and random selection after conditioning. The unrestricted c_k remains open. The stronger coverage here is a companion to Lee's source question, not a second original solution.
