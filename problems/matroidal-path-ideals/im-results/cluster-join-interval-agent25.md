# Exact all-rank path matroid classification for joins of cluster graphs

Agent25, 2026-12-03. Complete special-class answer to the two questions at the end of Section 2 of Nasernejad–Khashyarmanesh–Qureshi, *On the matroidal path ideals*, arXiv:2105.05910v2 (2022), p.9. The source asks fixed-rank classification and upward persistence; the unrestricted questions are not resolved here. This class includes arbitrary complete joins of matching-plus-isolates blocks, complete multipartite graphs, and joins of disjoint cliques of arbitrary sizes. The interval formula is new relative to the repository's [t=3 classification](three-path-classification-agent23.md) and [bounded modular-width algorithm](modular-path-matroid-recognition-agent23.md).

## 1. Statement

Let G be the complete join of nonempty cluster graphs H_i (each a disjoint union of cliques). For each factor H write its clique sizes c_1 >= ... >= c_p >=1, C_j=sum_{i<=j} c_i (C_0=0), and m=|V(G) minus V(H)|. Let C_j^(-e) and c_j^(-e) denote the sum of the j largest sizes, and the j-th largest size, after omitting clique e. Assume G is connected (one vertex is trivial). Define

    L = min_H [m+C_min(p,m+1)].

For each H construct the following integer intervals, ignoring any interval whose right endpoint is below the left:
 
    Type I:  [2j-1, C_(j-1)+j-2],   2<=j<=min(p,m+1).

    Type II: [2j, j+A_j],            1<=j<=min(p-1,m+1),

where

    delta_j = 1 if j=m+1, else 0,
    A_j = max_{e:c_e>=2} [C_j^(-e) - max(delta_j,c_j^(-e)-c_e+1,0)].

An empty maximum gives no interval. Let B_t be the t-sets supporting a simple path. Then B_t is nonempty iff 1<=t<=L, and for every t>=2 with B_t nonempty it is nonmatroidal iff t lies in the union of the displayed intervals over the factors. Thus the whole spectrum and the first upward-persistent nonzero rank are determined in O(n^2) arithmetic (given the factor sizes, sort and use prefix sums, then a difference array). For disconnected graphs with each component in the class, B_t is nonmatroidal if at least two components have a t-path; if exactly one does, use its classification with all other vertices loops. This is an exact characterization, including all boundary cases.

**Persistence conclusions.** Every nonzero even matroidal length forces all larger nonzero lengths to be matroidal. Every nonzero odd matroidal length at least five forces all larger odd nonzero lengths to be matroidal. Rank three is a genuine exception to the latter statement: the join of K2 with 2K2 disjoint union K1 has B_3 matroidal and B_5 nonmatroidal. Two consecutive nonzero matroidal lengths always suffice for upward persistence. A graph in the class has the source's full upward-persistence property precisely when its interval spectrum has no bad length after its first good nonzero length (restrict to t>2 if desired); this gives a direct numerical characterization rather than a path search.

## 2. Join factor obstruction, valid beyond cluster graphs

Write pc_H(X) for the smallest number of vertex-disjoint paths covering H[X], allowing singletons and with pc(empty)=0. Put sigma_H(X)=|X|+pc_H(X). Adding a vertex changes pc by -1,0,+1 (add a singleton for the upper bound; remove the new vertex from a minimum cover and split at most one path for the lower bound). Hence sigma is monotone and its one-element increments lie in {0,1,2}; sigma(X)<=2|X|.

For a complete join of arbitrary graphs H_i, a nonempty t-set X is traceable exactly when sigma_i(X_i)<=t+1 for each factor, X_i=X intersect H_i. Necessity follows by cutting a spanning path into maximal runs in the factors. For sufficiency choose minimum path covers of each X_i, with counts p_i. A cover can be split to any count up to |X_i|. If max p_i is at most 1 plus the sum of the other counts, order all segments with no consecutive equal factor indices (the standard multiset interleaving condition, proved for example by placing a largest class in alternate positions and filling the gaps). Otherwise there is a unique dominant i; increase the other counts to total p_i-1, possible since p_i<=1+sum_{j!=i}|X_j|. The resulting counts satisfy the same interleaving condition. Concatenate the segments using complete join edges. This proves the criterion.

For a (t-1)-set S let E(S) be the outside vertices x for which S+x is traceable. Basis exchange fails iff there are S and a t-path set B with E(S) nonempty and B disjoint from E(S): take A=S+x for x in E(S). Conversely every failed exchange supplies this witness.

If S is extendable then sigma_i(S_i)<=q=t+1 for all i. A failed addition x must lie in a factor H with sigma_H(S_H+x)>q, and then 2(|S_H|+1)>=t+2, i.e. |S_H|>=ceil(t/2). At most one factor can have this many of the t-1 vertices. Thus all invalid additions lie in one **dominant factor** H. Every new vertex of B lies in this factor, so B has at least a+1 vertices there, where a=|S_H|. By monotonicity take a subset T of B_H of exactly a+1. Conversely such local data produce a global obstruction: let b=t-1-a, choose b arbitrary outside vertices R, and put S=S_H union R, B=T union R. The other factor costs are at most 2(b+1)<=t even after one addition, since a>=ceil(t/2). We obtain the exact local criterion:

* choose a in [ceil(t/2),t-1] with b=t-1-a<=m;
* choose U,T subsets of H of sizes a,a+1 with sigma(U),sigma(T)<=q;
* every x in T minus U satisfies sigma(U+x)>q;
* either b<m, or some x outside U in H satisfies sigma(U+x)<=q.

These conditions are necessary and sufficient for an exchange failure in a connected join (with a nonempty path family automatically ensured by the witness). In particular only slack 0 or 1 at U can matter.

## 3. Cluster factors: exact interval derivation

In a cluster graph sigma(U)=a+j, where j is the number of occupied cliques. Any addition to an occupied clique costs 1; an addition to an empty clique costs 2. For every obstruction in Section 2 at least one addition fails, so a+j is q or q-1.

**Slack 0 (Type I).** Here a=t+1-j and b=j-2, so j>=2 and j<=m+1: all additions within H are invalid, and an extension requires b<m. A larger T of size a+1 must occupy at most j-1 cliques, so C_(j-1)>=a+1. These inequalities are exactly 2j-1<=t<=C_(j-1)+j-2 and j<=p. Conversely these inequalities give j cliques with enough capacity to select a vertices meeting each (choose the largest j). The largest j-1 cliques contain at least a+1 vertices, from which select T; its cost is at most q. All its new vertices are invalid additions, and one more outside vertex extends U. The size a automatically is >=ceil(t/2), since a+j=t+1 and j<=a.

**Slack 1 (Type II).** Now a=t-j, b=j-1, j>=1 and j<=m+1. The invalid additions are exactly vertices in empty cliques, so p>=j+1. To obtain T of size a+1 with cost<=q requires at most j occupied cliques and no new vertices in previously occupied cliques. Thus it exists iff some empty clique e has capacity strictly larger than the selected count in some occupied clique o: sufficiency replaces all selected vertices of o by one more in e; necessity follows because each new occupied clique costs a dropped old occupied clique, and if no empty capacity exceeded a dropped count the total size could not increase.

If b=m, the extension condition additionally requires at least one unselected vertex in an occupied clique; if b<m this is automatic via an outside addition. Fix e of size E>=2. For any j occupied cliques excluding e, with total capacity C and smallest size c, the maximum possible a is C-max(delta_j,c-E+1,0). Indeed one selected count must be at most E-1, and this costs least in a smallest clique; when delta_j=1, at least one occupied vertex must be omitted. These two upper bounds are sufficient simultaneously, and every integer from j to that maximum is possible by reducing selected counts without emptying a clique. The maximum is nondecreasing in each of the j capacities (increasing a capacity raises C by that increase and raises the penalty by no more); therefore choose the largest j other cliques. Maximizing over e gives exactly A_j. We have precisely the interval 2j<=t<=j+A_j with the stated j range. As a=t-j and a>=j, a>=ceil(t/2). Section 2 proves the equivalence in both directions.

To compute A_j in constant time per pair (j,e) after sorting, if e<=j use C_(j+1)-c_e and smallest c_(j+1); otherwise use C_j and smallest c_j. Thus the interval union requires O(sum_H p_H^2+n) operations, bounded by O(n^2). This is an explicit numerical characterization and constructive obstruction, not only a recognition DP.

For the maximum path length, every path has at most m vertices outside H and at most m+1 occupied H cliques, giving L as an upper bound. If every p<=m+1, the full vertex set is traceable by the join criterion. Otherwise a limiting factor has p>m+1 and hence more than half of all vertices; it is unique. Take all outside vertices and the largest m+1 cliques in that factor. Its condition holds; every other factor has at most m vertices and the selected dominant factor has at least m+1, so all their conditions hold too. This realizes L. All smaller positive lengths are subpaths.

For a disconnected graph, bases in two distinct components cannot exchange one vertex (t>=2), while if only one component supports a t-path all bases lie there. This establishes the disconnected extension.

## 4. Persistence and sharp odd exception

Suppose a bad length t lies in a nonempty Type I or II interval for j. Every even u<=t lying above the interval's lower endpoint is already bad. If u=2h lies below it, h<j, so h<=m and p>=h+1. A Type I interval can be nonempty only if C_(j-1)>=j+1, ensuring a clique of size>=2; a Type II interval already requires such a clique e. Leave one clique of size>=2 empty, select one vertex in each of h other cliques, and use h-1 outside vertices. This gives Type II at u=2h, since h<=m (outside extension available). Hence all earlier even lengths are bad.

For odd u=2h+1>=5 below the given interval's start, h<j, h<=m, p>=h+1. A Type I nonempty interval has total excess sum(c_i-1)>=2. If the original bad t is odd and of Type II, then A_j>=j+1: its occupied cliques have at least one excess vertex and its empty clique has another, again total excess>=2. With h>=2 this implies C_h>=h+2 (either one clique has size>=3 or at least two have size>=2). Hence Type I with index h+1 contains u, proving same-parity persistence for odd ranks>=5. If the bad t is odd and its witnessing factor has a clique of size>=3, Type I index 2 also contains 3. A factor whose largest clique is 2 can instead have bad rank 5 while rank 3 is good. In the example K2 joined to 2K2 disjoint union K1, Type II with j=2 gives A_2=3, so rank5 is bad; all intervals exclude rank3. This also follows from the existing t=3 classification. In disconnected graphs a good rank has a unique active component, and every later nonempty rank lies in that component, so the persistence conclusions extend.

## 5. Cograph core lemma: a further reduction for general persistence

This part is independent of the cluster classification. For any cograph H and S subset V(H),

    sigma_H(S)= max_{Y subset S} [|Y|+c(H[Y])],

where c(empty)=0. In addition there is a unique inclusion-minimal maximizing Y_0, contained in every maximizing Y.

Proof by cotree induction: for a union node, sigma is the sum of child sigmas and maximizers are unions of child maximizers. For a join node and nonempty S, the general path-cover concatenation argument (or split covers into k words) gives sigma(S)=max(|S|+1,max_i sigma(S_i)). A set Y meeting multiple children is connected and has weight |Y|+1; otherwise its weight is bounded by the appropriate child maximum. If S meets multiple children the first term is attained by S; if S lies in one, it is dominated by that child's sigma. At most one child can have sigma(S_i)>=|S|+1, since sigma(S_i)<=2|S_i|. Thus either only S maximizes, or all maximizers other than possibly S lie in a unique child and contain its unique minimal maximizing subset. This proves both assertions including empty S.

Each connected component of H[Y_0] is traceable: sigma(Y_0)>=sum over components (size+1)=sigma(S); any component with pc>1 gives a strict contradiction. For any x outside S,

    sigma(S+x)-sigma(S)=2 iff x is anticomplete to Y_0.

If x is anticomplete to Y_0, the witness Y_0+x has weight sigma(S)+2. Conversely a maximizing witness of S+x of that weight must include x; removing it decreases |Y|+c by at most 2, with equality only if x is isolated in the witness. The remaining witness maximizes at S, hence contains Y_0. This gives an explicit common description of all maximum-cost additions.

In the slack-one local obstruction of Section 2, put Y=Y_0(U), j=c(H[Y]), y=|Y|, so sigma(U)=t=y+j. All new vertices D=T minus U are anticomplete to Y. Since |T|=|U|+1, T intersect (Y union D) has at least y+1 vertices; trim it to y+1, retaining sigma<=t+1=y+j+1, hence pc<=j. Every retained nonempty component of Y uses at least one path, and the D vertices use only the remaining paths, without edges to Y. At least one Y component must be omitted. The D vertices outnumber the total vertices of omitted components (they must replace them and one additional vertex). Since they have at most as many paths as omitted components, some D path is strictly longer than one of those omitted components. This is a necessary local component-exchange obstruction in all cographs. It does not yet settle the effect of the discarded U minus Y vertices on the outside extension budget. General cograph even-rank/two-consecutive persistence therefore remains open; Section 4 is for the stated cluster-join class.

## 6. Reproduction and status

Independent exhaustive endpoint-subset path enumeration and direct basis exchange are implemented in [cluster_join_path_agent25.cpp](../sims/cluster_join_path_agent25.cpp). Compile with g++ -O3 -std=c++17, run with argument 14. Enumerate canonical reduced join factors: singleton or an integer partition with at least two cliques, and multisets of these factors summing to n. These are exactly the connected graphs of the stated class up to isomorphism: the complement components determine the factors and each factor's component orders determine its cluster graph. The one-vertex case is included. The independent enumeration through order 14 tests 10,017 graphs, 128,757 ranks, 103,346,021 nonempty subset states, and 349,196,268 exchange queries. Every spectrum agrees with the interval formula. This finite replay is a diagnostic only; the theorem is analytic.

Primary source text was accessible at arXiv:2105.05910v2, p.9 (both questions confirmed); a visual screenshot request failed. Scoped searches on 2026-12-03 for cograph/cluster-join matroidal path ideals and persistence located the original and general cograph literature but no matching interval classification. Independent review and wider priority remain pending. No new verified-original count; full unrestricted fixed-rank and persistence classification remain open.
