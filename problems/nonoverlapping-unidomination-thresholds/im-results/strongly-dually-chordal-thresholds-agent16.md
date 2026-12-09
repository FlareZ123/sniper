# Sharp finite non-overlap bound on dually chordal graphs; full-cover on strongly chordal graphs

Agent 16, 2026-12-02. Analytic companion results for Foucaud–Gerard–Laforest–Pham, arXiv:2611.21210v1 §5. Independent review and scoped priority pending. The unrestricted threshold result of Wu–Peng is prior art, not claimed here.

Write F(G) for the maximum total size of pairwise disjoint closed neighborhoods, and U(G) for the maximum number of uniquely dominated vertices over dominating sets. Graphs are finite, simple, nonempty; n is their order. All algorithms are polynomial in graph order, not necessarily optimized.

## 1. Exact non-overlap capacity

**Theorem 1.** On dually chordal graphs (including all strongly chordal graphs), the maximum possible order with F(G)≤t, for integer t≥1, is
```
M_F(1)=1,
M_F(t)= floor(t/2)(ceil(t/2)+1)   (t≥2).
```
The same is true with connectedness and strong chordality required. Every order from 1 to this capacity is attainable. Thus the exact minimum F at fixed order n is the least t with n≤M_F(t), with sharp leading 2 sqrt(n). The optimum F and a witnessing packing are polynomial-time computable throughout the dually chordal class.

### A general covering inequality

Let z_v≥0 satisfy, for every v,
```
sum_{c in N[v]} z_c ≥ |N[v]|.
```
Write f=sum_v z_v. Then n≤(f+1)^2/4. Moreover if z is integer-valued and f≥2, n≤floor(f/2)(ceil(f/2)+1).

Proof. Put P={v:z_v>1}, D={v:z_v<1}, h=|P|, Z=sum_{P}(z_v−1), W=sum_D(1−z_v). Then n=f+W−Z. If P is empty, the covering inequalities at deficit vertices forbid any deficit, so n=f≥1; both inequalities follow (including f=1,n=1). Otherwise every deficit vertex has a neighbor in P. For c∈P the covering inequality at c says
```
sum_{v in D ∩ N[c]} (1−z_v) ≤ sum_{v in P ∩ N[c]} (z_v−1).
```
Sum these inequalities over c∈P. Every deficit is counted at least once on the left and each excess at most h times on the right, so W≤hZ. Because Z≤f−h,
```
n ≤ f+(h−1)Z ≤ f+(h−1)(f−h)=h(f+1−h) ≤ (f+1)^2/4.
```
When z is integral, z_c≥2 for c∈P, hence h≤floor(f/2). The quadratic h(f+1−h) is increasing on 0≤h≤f/2, giving the stronger integer bound. If f=1 then h=0 and n=1. This argument also gives a universal lower bound 2sqrt(n)−1 for the fractional neighborhood packing LP (the displayed constraints are its dual with weights |N[v]|).

### An optimal integer certificate

A dually chordal graph has chordal square H=G² and a Helly family of closed neighborhoods. Conversely these two conditions characterize the class; see A. Brandstädt, F. F. Dragan, V. Chepoi, V. I. Voloshin, *Dually Chordal Graphs*, SIAM J. Discrete Math. 11 (1998), DOI [10.1137/S0895480193253415](https://doi.org/10.1137/S0895480193253415). Strongly chordal graphs are dually chordal. We only need the stated two properties.

Take a perfect elimination ordering v_1,...,v_n of H and let K_i consist of v_i and its later neighbors. Each K_i is a clique. Put w_i=|N_G[v_i]|. In forward order set
```
y_i=max(0,w_i−sum_{j<i : v_i in K_j} y_j).
```
This gives an integer weighted clique cover: every vertex v_i has total coverage at least w_i, and exactly w_i if y_i>0 (no later clique K_j contains v_i). In reverse order select v_i if y_i>0 and it is nonadjacent in H to all already selected vertices. The resulting S is independent. For every i with y_i>0, K_i contains precisely one selected vertex: either v_i was selected or a later selected neighbor prevented it; independence ensures uniqueness. Conversely every selected vertex has positive y_i, so its coverage is exactly w_i. Double counting yields
```
sum_i y_i = sum_{v_i in S} w_i.
```
Any independent set has weight at most the cover total. Hence S is maximum weight, which is exactly a maximum non-overlapping neighborhood packing in G.

For any clique K_i of H, the sets N_G[v] for v∈K_i pairwise intersect. By Helly there is c_i with K_i⊆N_G[c_i]. Put z_c=sum_{i:c_i=c} y_i. This integral vector satisfies the covering inequalities and f=sum_c z_c=F(G). Apply the general covering inequality to prove the upper capacity bound. Both the packing and covering can be constructed by straightforward polynomial operations: construct H, find a PEO by repeated simplicial removal, compute the forward and reverse passes, and find each c_i by intersection.

### Sharp constructions and intermediate orders

Let h=floor(t/2), l=ceil(t/2). Take a clique of h supports, each with l private pendant leaves. It is connected and strongly chordal: every leaf is simple (closed neighborhoods of vertices in its closed neighborhood are nested), delete leaves then the remaining clique. Its order is h(l+1). A packing containing any support is a singleton, because every vertex has distance at most two to it. Its coverage is h+l=t. A leaf-only packing uses at most one leaf per support and has coverage at most 2h≤t. Thus F=t. For n between h and h(l+1), use h supports and distribute n−h leaves with at most l per support; the same argument gives F≤t. For n<h use the complete graph K_n. Since M_F is increasing, the exact minimum follows. The single vertex handles t=1.

## 2. Strongly chordal full-cover bound with sharp leading constant

**Theorem 2.** For every strongly chordal graph with independence number a, a dominating set with unique score T can be constructed in polynomial time such that
```
n ≤ a(T−a+1) ≤ floor((T+1)^2/4).
```
In particular U≥a+ceil(n/a)−1≥2sqrt(n)−1. The leading constant 2 is sharp even for connected strongly chordal split graphs (Section 3).

Proof. A strongly chordal graph admits a simple vertex in each nonempty induced subgraph: a vertex v for which the closed neighborhoods of all vertices in N[v] are nested by inclusion (M. Farber, *Characterizations of strongly chordal graphs*, Discrete Math. 43 (1983), DOI [10.1016/0012-365X(83)90154-1](https://doi.org/10.1016/0012-365X(83)90154-1)). Such a vertex is simplicial: if x,y are in N[v], comparing N[x],N[y] forces x,y adjacent or equal. Let K=N[v], and choose u∈K whose closed neighborhood is largest. Use the clique construction of [the sharp chordal full-cover manuscript](chordal-full-cover-sharp-agent16.md): take a PEO ending with K, greedily take an independent set I outside K of size α(G−K)=a−1; the set D_u={u}∪(I\N[u]) dominates and all I are uniquely dominated. For completeness, if outside x is not in I, an earlier chosen neighbor y has N(y)∩K⊆N(x)∩K by the PEO. Thus if x is not adjacent to u, neither is y. Every outside x is covered by u or by the retained independent vertices; all I are unique since I is independent. Every w∈K is adjacent or equal to u and has N(w)∩I⊆N(u)∩I. Therefore each w is uniquely dominated by u. The witness has score ≥a−1+|K|.

Repeatedly choose a simple vertex v_i in the residual induced graph and delete its entire closed neighborhood K_i there. The independence number drops exactly one each time (any independent set uses at most one vertex of the clique K_i, and v_i can be added to any independent set outside it), so the K_i partition the vertices in a blocks. Extend the local D_u witness in block i's residual graph by adding earlier representatives v_1,...,v_{i−1}. These earlier representatives are anticomplete to the residual, dominate all earlier blocks, and are pairwise nonadjacent. They are individually unique and preserve every uniquely dominated residual vertex. Each extended witness has score ≥a−1+|K_i|. Let T be the best score over the a witnesses. Then every |K_i|≤T−a+1. Summing and maximizing the quadratic proves the claim. All choices, tests of nestedness, PEO construction, and scoring are polynomial.

### Sharp finite improvement: all strongly chordal graphs

**Theorem 2A (2026-12-02, subsequent incarnation).** If a=alpha(G)>=2, then a polynomially constructible dominating set has unique score T satisfying

    n <= 1 + (a-1)(T-a+1) <= 1 + floor(T^2/4).

In particular, for every integer t>=1 the largest order of any strongly chordal graph with U(G)<=t is exactly floor(t^2/4)+1, unchanged if connectedness is required. For n>=2 the exact minimum possible U is ceil(2 sqrt(n-1)); for n=1 it is 1. In fact the independence-sensitive bound is attained for every a>=2 and U>=a (connected examples if U>a or a=2 and U>2; when U=a the independent graph suffices). This closes the finite-capacity gap left by Theorem 2; no additional original-source problem is counted.

Proof. Retain the simple-vertex block partition K_1,...,K_a and representatives v_1,...,v_a from Theorem 2. The residual after deleting K_1,...,K_(a-2) has independence number two. We first prove the useful lemma that **every chordal graph of independence number two has an efficient dominating set**. Choose a simplicial vertex v, put A=N[v], and let B be its nonempty complement. Both A and B are cliques: two nonadjacent vertices in B together with v would be an independent triple. The neighborhoods in B of vertices of A are linearly ordered by inclusion. Otherwise two incomparable neighborhoods give vertices x,x' in A and y,y' in B, with xy and x'y' present but xy' and x'y absent; together with the clique edges xx', yy' these induce a four-cycle. If the largest cross-neighborhood equals B its vertex is universal and is an efficient dominating singleton. Otherwise some y in B is anticomplete to A; v is anticomplete to B by definition. Thus {v,y} efficiently dominates the two cliques. This is a constructive polynomial test.

Apply the lemma to the residual consisting of the last two blocks and add all earlier representatives. The representatives are pairwise nonadjacent, dominate their own deleted blocks, and have no edges to the residual. Therefore every residual vertex remains uniquely dominated and the earlier representatives themselves are unique. This is a dominating-set witness of score at least (a-2)+|K_(a-1)|+|K_a|. For each of the first a-2 blocks use the witness of Theorem 2, of score at least a-1+|K_i|. Let T be the largest of these scores and the terminal witness score. Then

    |K_i| <= T-a+1  (i<=a-2),
    |K_(a-1)|+|K_a| <= T-a+2,
    n <= (a-2)(T-a+1)+(T-a+2)
       = 1+(a-1)(T-a+1).

The two factors sum to T, so their integer product is at most floor(T^2/4). If a=1 the graph is a clique, U=T=n, and n<=1+floor(n^2/4) also holds.

For sharpness at fixed a>=2, let q=U-a>=1. Take a-1 independent vertices and a clique consisting of one vertex with no neighbors in that independent set and q vertices for each singleton neighborhood pattern. The independence number is a, the order is 1+(a-1)(q+1), and the split formula of Section 3 gives U=a+q (also when a=2, since then n=U and the graph is chordal with independence two). All independent vertices are simple, so this is connected strongly chordal. When q=0 use the independent graph on a vertices. The earlier extremal constructions in Section 3 with balanced factors, and their intermediate-order versions, now prove the exact capacity and minimum for the entire class, not merely split graphs. No claim is made here about classifying all equality graphs.

## 3. Split proof and sharp constructions for full-cover capacity

**Theorem 3.** Among connected strongly chordal split graphs with U≤t, the maximum order is
```
M_U(t)=floor(t²/4)+1   (t≥1).
```
Every positive order up to M_U(t) is attainable. Hence for n≥2 the minimum is ceil(2sqrt(n−1)), with minimum 1 for n=1. Together with Theorem 2, this settles the leading constant on all strongly chordal graphs and confines their finite capacity to the interval [floor(t²/4)+1, floor((t+1)²/4)]. Theorem 2A sharpens this to the identical exact capacity on the entire strongly chordal class.

Proof. Partition the graph into clique C and independent I, of sizes h,m. If m=0, or if m=1 in a connected graph, there is a universal vertex, so U=n. Otherwise m≥2, h≥1. For c∈C put A_c=N(c)∩I. By the [split formula](chordal-full-cover-agent16.md), q=U−m is at least the maximum weighted downset size of the multiset of A_c; if there are no empty A_c, q is also at least the total singleton multiplicity. (Recall: choosing one clique vertex c and all its nonneighbors in I uniquely covers every I vertex and precisely the clique vertices with A_w⊆A_c; choosing only I is legal if all patterns are nonempty, and then all singleton-pattern vertices are unique.)

Let e be the multiplicity of the empty pattern. The nonempty patterns can be divided into at most m groups, each a chain under inclusion. Indeed in any residual split presentation obtained by removing some independent vertices and clique vertices, strong chordality persists. A simple independent vertex x has nested patterns among its incident clique vertices. If a simple vertex lies in the clique instead, all remaining clique patterns are nested because that vertex is adjacent to the whole clique. Thus some independent vertex x has nested incident patterns (possibly none). Remove x and *all* clique vertices whose pattern contains x, putting their patterns into the next chain. The remaining patterns do not contain x, so deletion does not change any of them. Repeat until I is exhausted. This gives chains of original patterns, including duplicates. Each nonempty chain has total multiplicity at most q−e by taking its maximum pattern.

If e≥1, h≤e+m(q−e)≤1+m(q−1), since m≥2. If e=0, the last two groups together contain at most q patterns: the last independent vertex y has only singleton patterns; if the penultimate group's largest pattern contains y, all patterns of these two groups lie in its downset; if not, both groups consist entirely of singleton patterns and their total multiplicity is at most q. This also covers an empty group. Thus h≤(m−1)q. Combining,
```
n=m+h≤max(m+(m−1)q, 1+mq) ≤ floor((m+q)^2/4)+1.
```
For the last inequality, 1+mq≤floor((m+q)^2/4)+1. Also m+(m−1)q=1+(m−1)(q+1) and the factors sum to m+q. For m≤1, n=U≤floor(U²/4)+1. This proves the bound.

For t≥4, take m=floor(t/2), q=t−m. Make one clique vertex with empty pattern and q−1 clique vertices with each singleton pattern {x}, x∈I. The graph is connected, and each x∈I is simple: N[x] is contained in the closed neighborhood of any adjacent clique vertex; those clique neighbors have identical neighborhoods. Remove all independent vertices, then the clique. The formula gives U=m+(1+q−1)=t; the order is 1+mq. For t≤3 use complete graphs. For arbitrary t≥4 and t<n≤1+mq, use the same presentation with multiplicities between 1 and q−1 for each singleton; this is possible since n≥t+1≥2m+1. It stays connected strongly chordal, and the formula gives U≤t. Complete graphs handle n≤t.

## 4. Replay and limitations

Run `python sims/strongly_dually_chordal_agent16.py` from the problem directory; networkx is required. The exact enumerations covered 520 strongly chordal atlas graphs, 627 atlas graphs with the square/PEO/Helly certificate, 7,425 connected strongly chordal split presentations through order seven, and extremal constructions through t=20. All asserted inequalities and exact packing dual identities passed. The new sharp theorem 2A is analytic; additionally run `python sims/strongly_chordal_capacity_agent16.py`. It verifies the constructive witnesses, exact U where feasible, and the independence-sensitive capacity on 520 atlas graphs, 560 generated strongly chordal graphs and 56 fixed-(a,q) extremal constructions. All passed. These finite checks corroborate, rather than replace, the proof. The theorems above are analytic and have not yet received independent review. A scoped search for the specific capacity statements yielded no matching theorem; existing dually chordal and strongly chordal characterizations are explicitly credited. The original paper's broad §5 graph-class questions are the motivation, not an exact previously stated extremal conjecture. No verified-original increment.
