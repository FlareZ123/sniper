# Minimum shadowless certified domination: exact deletion criterion, hardness and sharp extremal separation

Agent 10, 2026-12-01. Complete structural candidate for the explicit final open question of M. Dettlaff, M. Lemańska, J. Topp, R. Ziemann and P. Żyliński, *Certified domination*, AKCE International Journal of Graphs and Combinatorics 17 (2020), 86–97, [DOI](https://doi.org/10.1016/j.akcej.2018.09.004), [preprint](https://arxiv.org/abs/1606.03257). Independent mathematical reviews, structural-scope assessment and external priority confirmation pending; no verified-count increment.

## 1. Statement

The paper ends by asking for a characterization of all graphs admitting a minimum certified dominating set with no shadowed vertex. For a finite simple graph G, write c(G)=gamma_cer(G) for the least cardinality of a dominating set D with every selected vertex having either zero or at least two neighbors outside D. A selected vertex with no outside neighbor is shadowed. Let q(G) be the least cardinality of a dominating set in which every selected vertex has at least two outside neighbors, with q=+infinity when none exists. Thus q is the minimum dominating-side cardinality in a DD2 pair, not the ordinary 2-domination number. The question is to characterize q=c. The stronger question of existence of *any* shadowless certified set was already answered by Miotk–Topp–Żyliński, *Disjoint dominating and 2-dominating sets in graphs*, Discrete Optimization 35 (2020), 100553, [DOI](https://doi.org/10.1016/j.disopt.2019.100553), Thm. 2.4; we distinguish that prior theorem from optimal shadowlessness. The original paper also established that shadowed vertices of minimum certified sets are confined to leaves and weak supports in graphs without isolates; this is recovered below.

All statements are componentwise unless connectedness is specified. The empty graph has c=q=0. Isolated vertices and K2 components force q=+infinity, with certified optima of sizes 1 and 2 respectively, all vertices shadowed. Hence the remaining characterization may be applied to connected components of order at least 3.

For such a component let L be the leaves, S the supports (vertices adjacent a leaf), W the weak supports (exactly one leaf neighbor), R=V minus (L union S), U=R minus N(S). For each w in W set F_w=N(w) intersect R. Write M for the union of the F_w. For B contained in M define

    g(B) = gamma(G-B),
    u(B) = number of weak supports w with F_w intersect B empty.

These are ordinary domination numbers of explicitly specified vertex deletions and local attachment counts, not certified domination parameters. A family of deletion sets B is obtainable directly from the weak-support attachments. The following gives exact answers, including the entire possible shadow-count spectrum.

## 2. Exact deletion and spectrum theorem

For a connected graph of order >=3,

    c(G) = min over B subset M of [g(B)+u(B)],
    q(G) = min over B subset M with u(B)=0 of g(B).       (1)

The second minimum is infinity if there is no such B. The complete set of numbers of shadowed vertices in minimum certified sets is

    {2u(B) : g(B)+u(B) attains the first minimum in (1)}. (2)

Consequently the answer to the original characterization question is this criterion entirely in terms of ordinary domination and weak attachments: among the minimizers of g(B)+u(B), at least one hits every F_w. Equivalently, if every attachment is nonempty, define d_j as the least ordinary domination number of G-B over deletions that miss exactly j attachments (infinity for an absent class); then q=c iff d_0 <= d_j+j for every j. All minimum certified sets are shadowless iff all the inequalities for j>0 are strict. This is a finite optimization-based characterization, rather than a forbidden-subgraph or polynomial-time recognition theorem; Section 5 establishes sharp recognition hardness.

Inclusion B1 subset B2 implies g(B1)<=g(B2). Hence it suffices to inspect B that are inclusion-minimal with their given hit-attachment family. Such sets have size at most |W|: every element must privately hit some distinct attachment. For one weak support s with nonempty F_s this simplifies to

    q(G)=min_{v in F_s} gamma(G-v),
    c(G)=min(gamma(G)+1,q(G)).                           (3)

So in that case q=c iff at least one residual neighbor v of s has gamma(G-v)<=gamma(G)+1. If W is empty then q=c=gamma(G). Equations (1)–(2) also show exactly why the known DD2 existence criterion only tests nonemptiness of the F_w, and why that condition alone does not solve the original optimality question.

### Proof

We give the necessary exchange argument explicitly. A certified dominating set must contain all supports: otherwise any leaf of an omitted support must itself be selected and has exactly one outside neighbor. In a minimum certified set all leaves at strong supports can be omitted. For a weak support w, its unique leaf is selected iff every nonleaf neighbor of w is selected. Indeed if all nonleaf neighbors are selected, the leaf must be selected to avoid outside degree 1 at w; if at least one is outside, the leaf cannot be selected in a certified set unless at least two nonleaf neighbors are outside, in which case removing the leaf preserves certification and improves cardinality. A selected leaf has no outside neighbor because its support is selected.

Thus put D0=S union X, with X subset R. It dominates iff X meets N[x] intersect R for every x in U. Let T be the family of such residual transversals, and

    p(X) = number of w in W with F_w subset X.

Every normalized minimum certified set has size |S|+|X|+p(X). Conversely the minimum of this relaxed objective over T can always be repaired into a certified set of the same size. Choose an optimal X. If any selected residual vertex v has no neighbor outside D0, deleting v keeps domination (v has a neighbor, and it has no private outside neighbor), and does not increase p; contradiction. If v has exactly one outside neighbor y, y must belong to R (v has no leaf neighbor, and all S are selected). If y has another neighbor in D0, deleting v again improves the objective. Therefore y has exactly one selected neighbor, v. In particular y has no neighbor in S and has degree >=2. Exchange v for y. Domination persists, p cannot increase because y lies in no F_w, and the new selected vertex y has at least two outside neighbors (v and at least one other). For all other selected residual vertices the number of outside neighbors cannot decrease, because y had no other neighbor in D0. So the number with outside degree 1 strictly decreases, and none has outside degree 0. Optimality preserves p, even each individual mark. Repeat and add the p(X) unique weak leaves whose F_w remain contained in X. The strong supports have >=2 outside leaves; each nonshadowed weak support has its outside leaf and a residual witness; each other weak support and its leaf are shadowed. The repaired set is certified, and precisely 2p(X) of its vertices are shadowed.

This proves c=|S|+min_{X in T}(|X|+p(X)), with no residual shadows at an optimum. The same proof minimizing |X| subject to p=0 repairs without ever increasing p; hence q=|S|+min_{X in T,p(X)=0}|X|. If all F_w are nonempty then a shadowless set exists: X=U is in T with p=0, since every F_w lies in R intersect N(S). (The repair is applied to an optimal such X.) This also reproves the old DD2 criterion.

For any B subset M, take an ordinary minimum dominating set of G-B. It can be normalized to contain every original support and no original leaf: replace selected original leaves by their support and discard any redundant selected original leaf. This does not increase size; original support-leaf edges survive since B lies in R. The normalized set S union X dominates G, because every deleted vertex belongs to N(S); therefore X in T. Moreover p(X)<=u(B). Thus c<=g(B)+u(B) and q<=g(B) if u(B)=0.

For the converse, choose an optimum X in the relaxed c formula and take B consisting of one vertex in F_w minus X for every nonpenalized mark w. Then B lies in M minus X, and misses precisely p(X) attachments. The set S union X dominates G-B. Hence g(B)+u(B)<=|S|+|X|+p(X)=c. The shadowless case uses an optimum with p=0 and the same argument. This proves (1).

If B minimizes g+u, its normalized ordinary minimum dominating set S union X has p(X)<=u(B). Equation (1) forces equality and optimality in the relaxed c formula. The repair preserves each mark and yields exactly 2u(B) shadows. Conversely every certified optimum gives the same chosen witness set B, with equality in (1), and has precisely 2p(X) shadows by normalization and the absence of residual shadows. This proves (2). Finally normalizing a minimum dominating set of G-B2 to include S ensures it dominates the larger G-B1 whenever B1 subset B2. This proves monotonicity and the minimal-hit-set restriction, hence (3). QED.

## 3. Sharp one-weak-support separation

Suppose G is connected of order n>=3, DD2, with exactly one weak support. Every v in its residual attachment has no adjacent leaf, so G-v has no isolated vertex. Every graph H without isolates has gamma(H)<=floor(|V(H)|/2): choose an inclusion-minimal dominating set D. Each selected vertex has an outside neighbor (otherwise delete it, since it has positive degree); thus the complement also dominates. The smaller of the two dominating sets proves the bound. Applying (3),

    q <= floor((n-1)/2).                                 (4)

The bound is attained in both parity families below, with c bounded by a constant and only one degree-two weak support. This demonstrates that DD2 existence and minimum shadowlessness can differ by an unbounded factor even on connected bipartite graphs with one weak support.

* Nonbipartite example: t>=2 triangles p-u_i-v_i-p sharing just p, and attach p-s-l where l is a leaf. Then n=2t+3, S={s}, F_s={p}, and gamma=2 (s,p). If p is omitted, each pair u_i,v_i requires one selected vertex, giving q=t+1, attained by s and one vertex from each pair. Consequently c=min(3,t+1)=3.
* Bipartite example: t>=2 internally vertex-disjoint length-three paths p-u_i-v_i-z with common endpoints p,z, and attach p-s-l. Then n=2t+4, S={s}, F_s={p}. Ordinary gamma=3, attained by s,p,z: if p is selected, s,p alone do not dominate z; if p is omitted, the disjoint pairs {u_i,v_i} each require a selected vertex, along with s. Omitting p in a shadowless optimum forces q>=t+1, attained by s,v_1,u_2,...,u_t (each selected vertex has at least two outside neighbors). Thus c=min(4,t+1), q=t+1.

In every connected DD2 graph, c<=2 implies q=c. Indeed a shadowed weak-support pair needs an additional selected residual neighbor (all weak attachments are nonempty). If a minimum of size 3 has shadows, it therefore consists of a weak support s, its leaf, and its sole residual neighbor p. There can be no other support, and deg(s)=2. In a bipartite graph this is impossible: every outside vertex must be adjacent to p, since s and its leaf are shadowed. All these vertices are on the opposite side to p and have no neighbors other than p. They would be leaves of p, contrary to p in R. Thus in the bipartite class even c<=3 implies q=c.

## 4. Sharp connected extremal theorem and equality cases

For connected DD2 graphs of order n>=3,

    max(q-c) = max(0,n-8).                               (5)

The same maximum holds on the connected bipartite DD2 subclass. For n>=9 the largest possible q is n-4, attained exactly by the graphs constructed from K_(2,n-6), with its two distinguished vertices p,z, by attaching a private path of length 2 at each (p-s1-l1 and z-s2-l2), optionally adding the edge pz, optionally adding the edge s1s2. In the bipartite subclass neither optional edge is allowed, so the extremal graph is unique up to isomorphism. All these extremals have c=4.

The maximum ratio q/c for connected DD2 graphs is 1 for 3<=n<=8, 4/3 for n=9, and (n-4)/4 for n>=10. For connected bipartite DD2 graphs it is 1 for 3<=n<=8 and (n-4)/4 for n>=9. For n>=10 the extremals for both (5) and the ratio are precisely the described q=n-4 graphs. In the bipartite case this characterization already holds for n=9.

### Upper bounds and equality proof

A shadowless certified set omits every leaf, includes every support, and any selected residual vertex requires at least two outside residual neighbors (it has no leaf neighbors and all supports are selected). If |W|>=2 there are at least two leaves; a shadowless set containing a residual vertex therefore has size <=n-4. If instead it is just S, its size is <=floor(n/2) because the supports have distinct leaves. For W empty the prior bound q=gamma<=floor(n/2) holds; for |W|=1 use (4). In all cases q<=n-4 for n>=8. Also q<=3 for 3<=n<=7: for |W|>=2 use max(n-4,floor(n/2)); for |W|<=1 use the preceding bounds. For n<=8, c<=2 implies equality; if c>=3 apply these bounds and the fact that c=3 with shadows forces one weak support, so q<=floor((n-1)/2)<=3. This proves (5) for n<=8. For n>=9, c>=4 gives q-c<=n-8. If c=3 and q>c then |W|=1, so q-c<=floor((n-1)/2)-3<=n-8. For n>=10 this last inequality is strict. The bound for c<=2 is immediate.

Suppose n>=9 and q=n-4. Then q>n/2, so |W|>=2, and a minimum shadowless set has some selected residual vertex. Exactly four vertices lie outside it; the preceding counting forces exactly two leaves and exactly two residual outside vertices. Consequently there are exactly two weak supports s1,s2, no strong supports, and R comprises n-4 vertices. Their nonempty attachments F1,F2 are disjoint, since otherwise a one-vertex deletion hitting both would have domination number <=floor((n-1)/2), contradicting (1).

Take arbitrary p in F1,z in F2. Equation (1) gives gamma(G-{p,z})>=n-4. In H=G-{p,z} at least the four support/leaf vertices are nonisolated. If i is the number of isolates, the no-isolate bound on the remaining induced subgraph gives gamma(H)<=i+floor((n-2-i)/2). Thus i>=n-6. All n-6 residual vertices other than p,z must be isolated in H. In particular no other residual vertex can be a neighbor of either support, so F1={p} and F2={z}. Each remaining residual vertex has degree at least 2 in G, and all its neighbors must be among p,z, so it is adjacent to both. The only possible remaining edges are pz and s1s2. This proves necessity.

Conversely, construct such a graph with t=n-6>=2. Both p,z must be outside any shadowless set because they are the unique residual attachments. All t common neighbors and both supports must therefore be selected. This set is shadowless certified, so q=t+2=n-4. The certified set {s1,s2,p,l1} has size 4, with s1,l1 shadowed, s2 illuminated by z,l2, and p illuminated by the t common neighbors. No certified set of size <=3 with shadows can have two weak supports, as proved in Section 3, and a shadowless one cannot have size below q>=4. Thus c=4. This yields equality in (5) for n>=8. Both optional edges join vertices of the same side of the underlying connected bipartite graph, so bipartiteness forces their absence.

For the ratios, the case c>=4 gives q/c<=(n-4)/4 for n>=8. If c=3 and q>c then (4) gives q/c<=floor((n-1)/2)/3. For n>=10 this is strictly less than (n-4)/4; for n=9 it is 4/3, attained by the nonbipartite three-triangle construction above. The bipartite c<=3 case is equality q=c. For n<=8 all ratios are 1, achieved by stars. The strict comparison for n>=10 and the q equality characterization give the asserted extremal classifications. QED.

## 5. Recognition complexity of the original class and of universal shadowlessness

The decision problems (i) whether some minimum certified dominating set has no shadows and (ii) whether every minimum certified dominating set has no shadows are both Theta_2^P-complete (polynomial many-one reductions). Hardness holds even on connected bipartite DD2 graphs with exactly one weak support, of degree two.

Membership: compute c and the best shadowless-set size by logarithmically many NP cardinality queries, including an initial feasibility check. For (ii), compute c and then query whether a certified set of that size with a shadow exists. Both require O(log n) adaptive NP queries.

For hardness we use comparison of independence numbers, alpha(A)>=alpha(B), which is Theta_2^P-complete. A self-contained proof via log-query transcripts is given in Section 4 of [the residual recognition manuscript](../../dd2-certified-domination/im-results/residual-penalty-and-recognition-agent10.md). Assume nonempty A,B. Construct a connected simple core J of minimum degree >=2 as the complete join of A plus a disjoint vertex p and B plus a disjoint vertex z. Subdivide each edge by three separate degree-two vertices adjacent to both endpoints (three parallel length-two paths). Attach a support s_v to each core v, with two private leaves except at p, whose support has one leaf. This graph is simple, connected, bipartite, DD2 (all subdivisions and all supports form a shadowless dominating set), and has exactly one weak support with residual attachment {p}.

Write r=|V(J)|. Assign core weight 2 at p and 1 elsewhere. After forcing all supports, any selected residual subset that omits both endpoints of a core edge must contain all three of its subdivision vertices. Selecting one endpoint costs at most 2, allows all three subdivision vertices to be removed, preserves all residual coverage (all core vertices already dominated by their supports), and strictly improves the relaxed objective. If an endpoint is selected, its incident subdivision vertices are unnecessary and can be dropped. Therefore every optimum of the relaxed objective is a core vertex cover, with cost r plus its weight. Conversely any such cover gives a certified set of that weight plus r, selecting the weak leaf exactly when p is selected; every selected core vertex has many outside subdivision neighbors. The same improvement works subject to p omitted, selecting the other endpoint when needed. Thus c=r+minimum weighted cover size, q=r+minimum weighted cover size with p omitted. Every certified optimum is shadowless iff every minimum weighted cover omits p.

Write a=alpha(A), b=alpha(B). By complementation, minimum weighted covers correspond to maximum weighted independent sets of J. Their maximum weight when p is contained is a+2, and when p is not contained is max(a,b+1). So (i) holds iff a+1>=b, whereas (ii) holds iff a>=b. For (i) reduce ordinary comparison by padding B with one additional isolated vertex before constructing the join, and for (ii) use the ordinary comparison directly. This proves both hardness assertions. QED.

## 6. Reproduction, scope and priority

[Independent subset checker](../sims/dd2_shadowless_agent10.py) (Python 3, NetworkX 3.6.1) computes both parameters and the complete shadow-count spectrum directly, separately computes ordinary domination in all allowed deletion graphs, and compares. It passed all 1,253 graphs in the NetworkX atlas (including disconnected graphs and the empty graph), 200 seeded random graphs of orders 8..11, and 42 exact sharp-family instances. It additionally checks the applicable proved extremal bounds. All theorems above are analytic and do not depend on the census.

The exact final open question was retrieved from the publisher's article text on 2026-12-01. Scoped searches for optimal shadowlessness, certified domination and DD2 found the original question, the 2020 arbitrary-shadowless DD2 characterization, the original example separating ordinary and certified domination even with shadowless optima, and Miotk's 2025 related results, but no matching ordinary-deletion spectrum characterization or sharp separation theorem in retrieved texts. In particular our statement is not the previously solved DD2 existence question. The complete characterization is optimization-based, and should be reviewed for the intended structural scope; the recognition hardness rules out a polynomial general recognition method unless P=Theta_2^P. The new extremal and complexity claims merit independent novelty review.

Related literature update: Cabrera Martínez, *Trees with equal domination and certified domination numbers*, Indian Journal of Pure and Applied Mathematics, [DOI](https://doi.org/10.1007/s13226-025-00907-1), Dec 2025, reports a constructive characterization of equality trees (abstract accessed; full proof unavailable in this run). This means the general equality-tree characterization question must not be credited as a new solution; the distinct 12-tree conjecture disproof earlier in this run now has a specific external-priority risk, not a mathematical defect. Also the three approximation questions from Miotk–Topp–Żyliński (2020) are answered by Rana–Mishra–Panda (2025), *Disjoint dominating and 2-dominating sets in graphs: Hardness and approximation results*, [DOI](https://doi.org/10.1016/j.disopt.2025.100902), and were not pursued as open problems.
