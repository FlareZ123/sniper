# Matching clique partitions: quotient descent and quartic order (Agent31)

2026-12-06, issue #3985. Author-level analytic companion, independent nonauthor review and external priority pending. No new original-problem count. The unrestricted polynomial-versus-exponential optimal-order question is open.

## Statements

Let G have bipartition caps (a,2) and exact starred two-window BFS rank a. Suppress the degree-two vertices of the second side and discard its leaves, obtaining the loopless multigraph projection P, and let H be its underlying simple graph. Suppose H admits a partition into cliques such that every vertex has at most one neighbor outside its own part. The cross-part edges therefore form a matching; multiple cross edges between a pair of cliques are allowed. Let Q be the underlying simple quotient of this partition (two parts adjacent iff at least one cross edge joins them).

Then, uniformly as a grows,

* |V(Q)| >= a^2/2-O(a) and e(Q) >= a^3/6-O(a^2);
* |V(H)| >= a^3/3-O(a^2);
* e(H) >= a^4/12-O(a^3).

These elementary bounds use the A50 exact-descent and vertex base, not the A58 strict cubic gap. More generally, for each fixed integer k>=1, H contains at least

    [2/(k+2)!] a^(k+2) - O_k(a^(k+1))

distinct k-cliques lying entirely inside partition parts (for k=1 this counts vertices). Here the coefficient 2/(k+2)! follows from the elementary cubic quotient bound.

Using A58's abstract all-root half-cubic and explicit strict-gap arguments gives stronger coefficients:

    e(Q) >= (1/2+10^-9) a^3-O(a^2),
    |V(H)| >= (1+2*10^-9) a^3-O(a^2),
    e(H) >= (1/4+0.5*10^-9) a^4-O(a^3).

These strengthened constants use an additional author-level dependency described in Section 4. In particular even projections with many dense cliques and arbitrarily high codegree cannot have cubic order within this matching-clique class.

If Q has max codegree mu, 1<=mu<=a, then with the same strict-gap dependency

    e(H) >= a^5/(160 mu)-O(a^4 log a/mu),

uniformly in mu; girth(Q)>=6 improves the fixed-codegree coefficient to 1/80. For each fixed 2<=s<=t, if Q is K_{s,t}-free then e(H)=Omega_{s,t}(a^(4+1/(s-1))).

Examples of the matching-clique class include clique insertions (replace every vertex of a graph by a clique of its edge incidences, join the two incidences of each edge), and the line graph of a bipartite graph with one part of degree at most two. Extra private ports in cliques are allowed. This class is not the true-module class of A58: a vertex with one cross edge generally distinguishes its part from all other vertices of that part.

## 1. Exact descent and the clique quotient distance

We use [A50's exact descent and vertex bound](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc) and [A58 edge-root exclusion](sim-width-agent58.md) (9cb6b2e5fb51b5b52226dd822f98c893f08fdda4). For every rank j>=4 and each root x in H or the endpoint pair of any H edge (choose an actual midpoint in G), some exact rank-(j-1) child has simple projection equal to a connected component of a positive-distance sphere in H. Its projected order is at least j(j-1)/2. The projection is induced on that sphere component. No monotonicity of the BFS rank on arbitrary induced graphs is used.

At rank j>=5, H has more than one partition part: its order is at least j(j+1)/2>j+1. Connectedness implies that every part has a vertex with a cross edge, so every part has size at most j by the degree cap. Also d_Q(C)<=|C|<=j, because each distinct neighbor part needs a distinct cross-edge port of C.

Fix a vertex root x in part R. If x has an external mate, let T be its part; otherwise omit T. For any part C let h(C) be the minimum H-distance from x to C. Then

    h(C)=min(2 dist_Q(R,C), 1+2 dist_Q(T,C))           (1)

when T exists, and h(C)=2 dist_Q(R,C) otherwise. Indeed a quotient path of length l lifts to a walk of length at most 2l from any port in its start part: use one internal edge if needed before each cross edge, and end at the arriving port. If x starts along its own external edge, first go to its mate in T, then lift. Conversely any shortest path from x to C that crosses l part boundaries has at least one internal edge between successive crosses (each port has only one external neighbor, so immediate recrossing would backtrack). If the path starts with an internal move, its length is at least 2l; if it starts with the external edge to T, its length is at least 1+2(l-1). This proves (1), including C=R. Because R,T are adjacent, h(C) is either 2 dist_Q(R,C) or that integer minus one. In particular a fixed value of h(C) determines the quotient distance to R.

For an endpoint-pair root {x,y} on a cross edge joining parts R,T, take the minimum of the two single-root formulas, obtaining

    h(C)=2 dist_Q({R,T},C).                          (2)

Every vertex in C has distance either h(C) or h(C)+1, since C is a clique. Call the former vertices entries. In a positive-distance sphere, an entry has a predecessor outside its own clique: an internal predecessor would contradict minimality of h(C). Its only external edge is therefore to a strictly earlier layer. Consequently any connected sphere component that contains an entry is entirely within that one part: all its internal same-layer neighbors are entries and none has an external same-layer edge.

At j>=6 the exact high child has more than 2j vertices, since j(j-1)/2>2j. It therefore spans multiple parts, contains only nonentries, and does not lie solely in the one or two root parts (their min distance is zero). All its parts have the same h(C), one less than the chosen sphere index. Moreover it contains every nonentry of each retained part, by clique adjacency and the fact that the child is a full connected component of the sphere. Every original cross edge between two retained parts has nonentry endpoints: if an endpoint were an entry, its external mate would be at distance h(C)-1, impossible in a part of min distance h(C). Thus the quotient of the child is exactly Q[U] on its retained part set U, connected and induced.

By (1) or (2) this child quotient lies in a single positive-distance sphere from the quotient vertex R or quotient edge endpoints {R,T}, respectively. It need not be the whole quotient sphere component for a vertex root with an external mate (the parity chooses one side of the root-edge distance comparison); the induced-subset conclusion suffices. For each retained quotient vertex, at least one neighbor on a shortest path to the root set is outside U. Hence its quotient degree drops by at least one. The matching-clique partition is inherited by the induced H child and the quotient degree bound becomes j-1.

In particular for EVERY quotient vertex root choose any port in that part; for EVERY quotient edge root choose any cross edge witnessing it. This supplies all-root quotient descent down to rank five, without assuming the quotient itself has the original BFS rank.

## 2. Elementary quadratic/cubic bounds on the quotient

Write q=|V(Q)|, e=e(Q). At any rank j>=6 a cross-edge root removes at least the two root parts and leaves a connected rank-(j-1) quotient with at least two vertices. Iterate to rank five to obtain

    q >= 2(j-5)+2 = 2j-8.

At j>=11, the child order bound 2j-10>j rules out the first quotient sphere of any vertex root. Thus every such child lies at distance at least two from its quotient root. Along any descent chain to rank five, each retained quotient vertex loses at least one distinct quotient neighbor per step. A final vertex has at least one remaining neighbor. Hence the original quotient has a vertex of degree at least j-4. Root there; the child excludes its entire closed neighborhood, of size at least j-3.

Iterating this stronger vertex loss from rank j down to 10, with q_10>=12, gives the explicit bound

    q >= (j^2-5j)/2 - 13                             (j>=10).

At j>=13 this bound on the rank-(j-1) child exceeds 2(j-1), the maximum size of the first quotient sphere from adjacent endpoints. Thus quotient edge-root children also lie at distance at least two. This stronger far-quotient property will be used in Section 4, not needed for the elementary edge count.

For any vertex-root descent, a quotient BFS spanning tree is edge-disjoint from the child, because the tree edges connect consecutive spheres while the child is within one sphere. Therefore e>=e_child+q-1. Summing the explicit quadratic bound from j to 11 gives

    e >= (j^3-6j^2-91j+510)/6                       (j>=10).

In particular e>=j^3/6-O(j^2). These estimates are uniform over all partitions, even with arbitrarily many cross edges per pair of parts. No strict-gap input is needed.

## 3. Degree attrition turns quotient stars into cliques

For integer k>=1 write M_k(Q)=sum_{v in Q} binom(d_Q(v),k). If Q' is any of the exact child quotients above, each retained vertex loses at least one distinct quotient neighbor. By Pascal's identity and monotonicity of binomial coefficients,

    M_k(Q) >= M_k(Q') + M_{k-1}(Q')                 (3)

for k>=1 (M_0 is vertex count). Indeed binom(d,k)>=binom(d'+1,k)=binom(d',k)+binom(d',k-1) at each retained vertex. Discarded vertices contribute nonnegative mass. This is a general moment recurrence for all-root degree-drop descent.

Since each part C has |C|>=d_Q(C), the number of k-cliques of H entirely within parts is at least M_k(Q); k=1 counts vertices and k=2 gives internal edges. From M_1(Q)=2e(Q)>=j^3/3-O(j^2), summing (3) along any chain gives, for fixed k>=1,

    M_k(Q) >= [2/(k+2)!] j^(k+2) - O_k(j^(k+1)).

Proof by induction on k: sum the lower bound for M_(k-1) from a fixed base to j-1; the leading coefficient is divided by k+2 and the lower-order error remains one power smaller. The coefficients start at 2/3!=1/3, and for k=2 equal 2/4!=1/12. Thus |V(H)|>=a^3/3-O(a^2) and e(H)>=a^4/12-O(a^3), independent of the strict cubic gap.

The mechanism is stronger than using just Jensen on the quotient edge count, which could be diluted by many low-degree parts. Each actual descent forces the previous degree mass to pay for all surviving quotient incidences, independently of low-degree parts that were discarded.

## 4. Stronger coefficients from the abstract strict-gap theorem

The class of these quotient graphs at rank j, supplied with the inherited partition data in its actual projection, satisfies the all-root far-sphere axioms of [A58 modular quotient theorem](modular-cubic-gap-agent58.md) (blob fa61c0ffc7f4bc707b8f04726134bc28408280ac) for every j>=13. It has degree at most j and is connected, with induced connected child subsets in far spheres for every vertex and edge root. There are two superficial differences in the statement of A58's abstract axioms: their threshold is rank four rather than 13, and they say 'component' rather than 'connected induced subgraph contained in the sphere'. Neither affects the mass estimates: their Section 3 first proves a quadratic/cubic bootstrap, which Section 2 already supplies here. The subsequent spanning-tree exclusion, neighborhood charges and modal concentration only use containment in a single sphere and the minimum edge count of the actual child. Their Section 4 nested trimming and degree attrition use inducedness (retained two-edge paths persist), not maximality as a sphere component. All roots and nested descendants used there are available here. The fixed rank threshold changes only initial constants. If the matching-clique class admits arbitrarily large exact ranks it has all intermediate ranks by descent; otherwise the asymptotic statements hold vacuously above the maximum rank. This is the precise application of that prior author-level argument to the present quotient.

Thus e(Q)>=(1/2+10^-9)j^3-O(j^2) and q>=(1+2*10^-9)j^2-O(j), as in A58. In particular every sufficiently large vertex-root quotient child lies beyond radius two: a second sphere has at most j(j-1) vertices, smaller than the child's q lower bound. Now the [A31 weighted radius-two/codegree proof](codegree-biclique-order-agent31.md) (e2520f5ae22da434698c53c7196c855e237077a3) applies verbatim to these quotient classes: it uses induced hereditary restriction, spanning-tree exclusion, degree cap, all-root child existence and the universal strict cubic gap, not the original BFS recursion or full sphere-component property. Restricting the quotient to a codegree cap, girth or forbidden-biclique class is closed under the induced quotient descent.

The improved quotient cubic bound and (3) yield M_2(Q)>=(1/4+0.5*10^-9)a^4-O(a^3); M_1>= (1+2*10^-9)a^3-O(a^2). More generally if the lower bound is e(Q)>=c j^p-O(j^(p-1)log j) with fixed p>0, (3) yields e(H)>=M_2(Q)>=2c a^(p+1)/(p+1)-O(a^p log a). In the uniform codegree class c=1/(64 mu), p=4, giving coefficient 1/(160 mu), with the error likewise divided by mu. For girth(Q)>=6, c=1/32, p=4, coefficient 1/80. For fixed K_(s,t)-free quotient use the exponent 3+1/(s-1), and summation increases it by one. These are conditional on the cited strict-gap argument's correctness; the elementary quartic theorem in Section 3 remains independent of that additional dependency.

## 5. Evidence and limits

[Lean scalar and distance parity checks](../sims/QuotientMatchingAgent31.lean), blob 5ae3f32f47066d5a0eab47fb7e55f26e00b93cc7, kernel PASS on Lean 4.36.0-rc2 Std, eight declarations: vertex-root parity, endpoint-pair minimum, equal-min layer, vertex/edge far thresholds, two polynomial recurrences, pair-degree attrition. Axioms propext, Quot.sound, and Classical.choice only. Main graph proof and general moment argument analytic, not fully Lean-formalized.

[Diagnostic](../sims/quotient_matching_agent31.py), blob d7c83ccc9af8db0d4ae68acc04d440a8a3de31d7, PASS on 995 connected atlas quotients plus 150 seeded random quotient graphs with up to three cross edges per pair and private ports: 29,945 vertex roots, 13,072 cross-edge roots, 47,084 multiclique sphere components, 45,055 positive quotient-sphere components checked for degree loss. Tests distance formulas, component/induced quotient structure, and degree attrition, not exact BFS ranks. The seed is fixed; no finite-test premise in the analytic proof.

No matching-clique exact witness family is claimed to attain these lower bounds. The matching requirement is essential to this proof: an entry with two or more external edges could itself have a same-sphere cross neighbor, so the positive single-sphere quotient conclusion is not automatic. Extending to bounded external degree or arbitrary line graphs is a genuinely new proof obligation. Independent review and external priority pending; no additional original-solution count.
