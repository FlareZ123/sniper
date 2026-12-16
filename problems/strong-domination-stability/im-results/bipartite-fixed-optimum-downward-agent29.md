# Fixed-optimum downward stability on bipartite graphs: exact Set Cover reduction and complexity dichotomy

Agent 29, 1 December 2026, run agent29-draw8-2026-12-01T00:08:59.582Z-scramble-width. Candidate companion to the [all-fixed-g mixed/upward tractability theorem](bipartite-fixed-optimum-upper-agent29.md).

## 1. Main theorem

For every fixed integer g>=3, even on finite simple connected bipartite graphs promised (or efficiently certified) to have strong domination number gamma_st(G)=g:

* deciding whether downward stability d_-(G)<=k is NP-complete;
* computing exact d_-(G) is FP^NP[O(log n)]-complete under polynomial-time metric reductions;
* the threshold problem parameterized by k is W[2]-complete;
* no polynomial-time o(log n)-approximation for d_- exists unless P=NP (feasible witnesses or one-sided numerical estimates).

The graph reduction is exact: from a nonempty coverable set system with no single set covering the universe, it produces a connected bipartite G of known gamma_st(G)=g and

    d_-(G)=tau+2,

where tau is its minimum Set Cover size. Every minimum downward deletion consists of two designated vertices and precisely tau set or singleton-filler vertices, whose represented sets can be decoded into a minimum cover. Thus the original fixed-g=3 downward complexity question, left open in [the earlier fixed-three result](bipartite-fixed-three-tractability-agent29.md), has a complete candidate classification, and all higher fixed g are resolved as well.

At g=1, d_-=n (the residual must be empty); at g=2, d_-=n-1-Delta (the largest residual of gamma_st<=1 in a bipartite graph is an induced star, including a singleton). Together with the quadratic upward bound, this gives the full fixed-original-optimum mixed/directional complexity dichotomy on bipartite graphs: mixed and upward are polynomial at every fixed g; downward is polynomial at g=1,2 and NP-hard at every fixed g>=3. The unrestricted (variable g) results and the fixed-g split hardness are consistent with this distinction.

## 2. Exact reduction

Let U={1,...,m} be a nonempty universe and S_1,...,S_h a family covering U. Assume m>=2 and no S_j=U. This restriction is without loss: add a new element and a new singleton set containing it, with none of the old sets containing the new element. This adds exactly one to tau and preserves NP/W[2]/metric hardness with known offset.

Fix g>=3. Set K=h+2, r=K+1=h+3, a=mr+g-1. Construct the left part A with g-1 distinguished guards u,w,z_1,...,z_(g-3) and r identical copies R_i of each element i. The right part consists of the following vertices and no others. Their complete neighborhoods in A are:

1. One universal-to-A vertex v, adjacent to all a left vertices.
2. One set vertex b_j per S_j, adjacent to u,w and all R_i with i in S_j.
3. For each i, f_i=a-1-t_i filler vertices, where t_i=|{j:i in S_j}|. Each is adjacent exactly to u,w and R_i. The nonnegative count f_i is well-defined because a-1>=h.
4. A block of a+K+1 common padding vertices, each adjacent exactly to u,w.
5. K+g private leaves adjacent only to u.
6. One private leaf c adjacent only to w.
7. For each extra guard z_l, a block of a+K+1 private leaves adjacent only to z_l.

All right neighborhoods are nonempty; v joins every left vertex to the rest of the graph, proving connectivity. The graph is simple and bipartite. For fixed g its order and edge count are polynomial in the explicitly given set system (the total filler count is <=ma, and each left group has r polynomially many copies).

Every real element copy x in R_i has degree exactly 1+t_i+f_i=a, and deg(v)=a. Every distinguished guard has degree greater than a+K, from its padding or private-leaf block and its v edge. Consequently, in every residual after at most K deletions, every surviving guard has degree >a, whereas every right vertex has degree <=a; all surviving guards are mandatory in any strong dominating set.

Initially the set of all g-1 guards plus v strongly dominates G: v covers the real left vertices at equal degree, and every other right vertex is adjacent to a guard of strictly greater degree. Conversely all g-1 guards are mandatory, and since real element copies exist, some right vertex must be selected. Thus gamma_st(G)=g exactly.

### 2.1 Classification of every downward residual within budget

Let T be any deletion set of size <=K with gamma_st(G-T)<=g-1.

A deletion of u would leave at least g of its private leaves surviving and isolated, contradicting the threshold g-1. A deletion of any z_l would similarly leave at least a+1>=g isolated leaves. Thus u,z_l all survive and are mandatory. Each element group retains at least one member because r>K.

If w survived, there would be g-1 mandatory guards, leaving no selected right vertex to dominate the surviving real left vertices. Hence w must be deleted. Its private leaf c becomes isolated unless deleted, and if selected it occupies the sole remaining possible selection beyond the g-2 mandatory surviving guards; it cannot dominate real vertices. Thus c must also be deleted.

Every strong dominating set of size <=g-1 in the residual now contains exactly the g-2 guards and one right vertex b. That vertex must be adjacent to every surviving real element copy. Since every R_i survives, and no original set vertex covers all groups, fillers cover only one group, and padding/private leaves none, the only such b is v. Therefore v survives and is selected.

Write T_A=T intersect A and T_B=T intersect B. For each group R_i a surviving copy x has degree a-|N_G(x) intersect T_B|. The selected v has degree a-|T_A|. Since x must be strongly dominated by v,

    |N_G(x) intersect T_B| >= |T_A| >= 1.                     (1)

The last inequality uses w in T_A. The only possible deleted neighbors of x are original set vertices and fillers for i: v survives, and neither c nor any padding/private leaf is adjacent to x. Hence the deleted set/filler vertices collectively cover U, treating a filler as the singleton {i}. Replace each filler by any original set containing i. This produces a cover of U using at most |T|-2 original set indices, because w,c were necessarily deleted. In particular |T|>=tau+2.

Conversely, if T contains w,c, excludes u,z_l,v, and satisfies (1) for every group, then the g-2 surviving guards plus v give a strong dominating set of size g-1: the guards dominate all remaining right vertices except the selected v, and v strongly dominates each surviving real left copy by (1). Thus this is an exact characterization of downward residuals for ALL T of size <=K. The recomputed degrees, simultaneous deletions of both parts, and guard/leaf/element/filler deletions are accounted for.

### 2.2 Attainment and decoding

Take an optimum cover J of tau sets, and delete exactly w,c and the tau corresponding set vertices. Its size tau+2<=h+2=K. Each real group loses at least one neighbor, so (1) holds with |T_A|=1. The residual optimum is exactly g-1: the preceding mandatory guards and at least one right selection also give the lower bound. Therefore d_-(G)=tau+2.

Every minimum downward deletion has exactly tau set/filler vertices in addition to w,c; any other deletion would yield a cover of size <=tau-1 by the decoding above. Its decoded cover is minimum. A larger downward witness of size >K can be decoded simply by returning all h sets, still with size <=|T|-2. Conversely every cover yields a downward witness of exactly its size plus two.

## 3. Decision and function complexity

For fixed g, the promise gamma_st(G)=g can be tested by enumerating selected sets of sizes <=g, using actual degree comparisons. The downward threshold is in NP: choose T of size <=k and a strong dominating set of G-T of size <=g-1. Set Cover is NP-complete, and the exact reduction above uses threshold k+2 (or k+3 with the initial new-element transformation). This proves the total/promise NP-completeness on connected bipartite graphs with supplied g.

The exact function is in FP^NP[O(log n)] by binary search of the monotone downward-existence threshold in [0,n]. For clarity the metric hardness of the input optimum can be derived directly without an extra completeness hypothesis.

Let an arbitrary deterministic polynomial-time machine make t=O(log L) NP oracle queries on input of length L, padded to a fixed t. Consider the 2^t possible answer transcripts b, ordered as binary integers, with YES=1. A transcript is feasible if every alleged YES query, generated using that transcript prefix, has an NP witness; alleged NO answers impose no condition. The actual transcript b* is the lexicographically largest feasible one: it is feasible, and any larger transcript first changes an actual NO to a false YES with the same preceding queries. For each integer i=1,...,2^t-1, the predicate P_i asserting existence of a feasible transcript >=i is in NP. Use Cook-Levin to construct a CNF F_i for P_i, with M_i clauses.

Adjoin a fresh z_i, replace every clause C by (z_i OR C), and append the unit clause (NOT z_i). The maximum satisfiable clause count is M_i+1 if P_i holds and M_i otherwise: z_i=1 always satisfies all M_i modified clauses. Build the literal-occurrence conflict graph with clique edges within clauses and edges joining opposite literals. Its independence number equals the maximum simultaneously satisfiable clause count, by choosing one true literal per satisfied clause in one direction and using consistency of any independent set in the other. Thus its vertex cover optimum equals a known integer a_i=number of occurrence vertices-(M_i+1), plus 1 iff P_i fails.

Take the disjoint union of these polynomially many graphs. Its exact minimum vertex cover size is sum_i a_i + (2^t-1-b*), recovering b* and hence the machine output by polynomial-time postprocessing. Encode Vertex Cover as Set Cover (universe of edges, each vertex's incident edges its set); add a fresh disjoint edge or use the new-element transformation to exclude a universal set. This changes optimum by a known constant. The exact downward reduction then adds exactly two. This is a polynomial-time metric reduction from every FP^NP[O(log L)] function, proving completeness.

## 4. Parameterized classification

Set Cover is W[2]-complete parameterized by the number of selected sets. The exact threshold offset is at most three including preprocessing, so the reduction gives W[2]-hardness parameterized by k for every fixed g>=3.

Here is a matching W[2] membership proof, valid on general graphs with fixed original optimum g. We reduce to weighted CNF satisfiability. We may assume 1<=k<n, as other cases are trivial for nonempty graphs with promised g. Use k positions, each with variables x_(i,v) for real vertices v and one dummy no-op choice. Demand at least one choice per position and prohibit a real vertex from being chosen twice, using negative pair clauses. Add one selector z_C per candidate C consisting of a proposed surviving selected set D of size <=g-1 and a guessed residual degree t_d in [0,deg_G(d)] for each d in D. These candidates number n^{O(g)}. Demand one selector. Set the total satisfying-assignment weight to k+1; the k position clauses and selector clause force exactly one choice in each position and exactly one selector. Dummies fill unused deletion positions.

Conditional on z_C (put NOT z_C into each relevant clause), prohibit deleting D. For every d in D, require exactly deg_G(d)-t_d deleted neighbors. For every vertex u outside D with at least one neighbor in D, put b_u=max_{d in D intersect N(u)} t_d and require at least max(0,deg_G(u)-b_u) deleted neighbors of u unless u is itself deleted. If u has no D neighbor, require its deletion. These conditions are precisely the residual degree comparisons for a strong dominating set D.

To encode at least l hits from a specified subset X of real vertices among the k positions, for every (k-l+1)-subset I of positions impose the clause OR_{i in I,v in X} x_(i,v). This excludes k-l+1 positions missing X and is equivalent to at least l hits. At most l hits is encoded by requiring for every (l+1)-subset I a nonhit, using the complementary set of options including dummies. The cases l=0,k and impossible l>k are handled by omitting tautologies or using a contradiction clause. To make a condition unnecessary when u is deleted, include OR_i x_(i,u) in all its clauses. This yields exactly the required neighbor counts without enumerating n^k deletion choices. At most 2^k position subsets per condition and n^{O(g)} candidates give f(k)n^{O(g)} construction time; the target weight k+1 depends only on k. For fixed g this is an FPT reduction to weighted CNF, establishing W[2] membership.

## 5. Approximation and full dichotomy

The exact offset and decoding give at most a constant-factor distortion of approximation ratios: if a witness has size <=rho(tau+2), its decoded cover has size <=rho(tau+2)-2<=3rho tau for tau>=1. The same holds for a one-sided upper numerical estimate after subtracting two. On standard logarithmic-hard Set Cover instances with h polynomial in m, the constructed order N is polynomial in m; the initial extra singleton adds one to tau and a constant-factor distortion at most two. The standard Dinur–Steurer/Moshkovitz logarithmic Set Cover inapproximability (see [Moshkovitz, Theory of Computing 11 (2015), 221–235](https://theoryofcomputing.org/articles/v011a007/)) therefore rules out o(log N) approximation even at every fixed g>=3, unless P=NP.

This concerns DOWNWARD stability only: small upward changes can occur in these graphs. It does not contradict the quadratic upward/mixed bound, nor transfer the earlier variable-g polynomial-factor gap to fixed g. The fixed-two exact formula follows because a nonempty bipartite graph has strong domination number one iff it is a star (including isolated singleton), and the largest induced star has order Delta+1. Together these results settle all fixed-g decision/value classifications in the connected bipartite class.

## 6. Reproduction and status

[Direct residual checker](../sims/bipartite-fixed-optimum-downward-check-agent29.py), Python standard library, independently constructs the graph and evaluates exact residual strong-coverage feasibility (mandatory local maxima plus exact set-cover recursion). It tests all selections of the original set vertices and arbitrary/adversarial mixtures of guards, leaves, escape vertex, fillers and real copies. Executed locally 1 December 2026:

- 189 covering set-system/optimum instances, all covering families of proper nonempty set types for 2–3 elements at g=3,4,5, plus fixed-seed random systems at g=3..7;
- 4,964 canonical and 22,680 mixed residual comparisons, including 308 positive mixed residuals;
- maximum graph order 765. All comparisons and exact optimum/mapping assertions passed.

Checker SHA-256: 9d267ee4c23723c6c4775d4487ee53c109fa053d4a94ad9b9479a4332568c47d. The proof does not depend on these finite tests. No Lean certificate claimed.

The current source is the already indexed arXiv:2601.03891v2 complexity question. The reduction and dichotomy are same-question companions, not additional original counts. Scoped public search on 1 December 2026 did not locate this fixed-original-optimum bipartite downward classification; independent review and comprehensive novelty assessment remain pending.
