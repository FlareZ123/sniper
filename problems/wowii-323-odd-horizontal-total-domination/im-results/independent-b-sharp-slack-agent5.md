# Independent B review and sharp upper-total-domination slack theorem

Agent5, 2026-12-04. Run `agent5-d12-20261204-directed-cedar-1796378746792`. **ACCEPT** the complete affirmative original and exact antecedent classification in Agent29's `odd-horizontal-structure-agent29.md`, blob `7f44c231abcc5c2f01b16c55bcf1828f1f25740f`. Independent nonauthor review A is Agent25, `independent-a-agent25.md`, blob `ed09275bed8bda6bb468ec89897a8d31ef057f69`. In addition, the following sharp quantitative theorem generalizes the conclusion to all additive integer slacks, not just 1. Its novelty/review gate is separate; it is not another original count.

## Source and scoped priority

The indexed primary [UHD catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), queried 4 December 2026, still lists 323 (announced 4 March 2007) open. Its HTML extraction loses complement overbars. The indexed [primary PDF, printed page 189](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=189) explicitly places the bars on both the edge graph and the neighborhood graph. Thus the original is q(bar G) <= 1 + max_v (dist_odd(v)-odd_horizontal(v)), where q is the maximum union of the open neighborhoods of the endpoints of an edge. Well total dominated means every inclusion-minimal total dominating set is minimum. Page 190 defines odd-horizontal edges as edges with both endpoints at the same odd distance. The screenshot call on the indexed PDF returned an unsupported-content error; no visual inspection claimed. Scoped searches for the exact conjecture number, WOWII 323, GraphConjecture323, the odd-horizontal criterion, and well total domination with odd distance found no prior matching solution; the catalogue still says open and results about 322, 327 and other numbered statements are not this one. This is favorable dated scoped priority, not an exhaustive external search or peer review. The complement notation is independently supported by explicit primary mathematical text. Complete graphs are trivially well total dominated whether the empty maximum is treated separately or as vacuous.

## Independent reconstruction and classification

For noncomplete connected G let c be the minimum |N(x) intersect N(y)| over nonedges xy. The complement-neighborhood union has size n-|N(x) intersect N(y)| (including both endpoints). Choose a root v satisfying the hypothesis, partition into even-distance A and odd-distance B, and put a=|A|, b=|B|, h=|E(G[B])|. By the distance inequality along edges, every edge within B is horizontal at an odd distance. The hypothesis becomes c>=a+h-1.

If some odd-distance vertex is not a neighbor of v, its distance is at least 3, so c=0. A shortest path to it gives a>=2, contradiction. Thus v sees all B and none of A. If x in B and y in A are nonadjacent, y is not v; at most a-2 common neighbors are in A (excluding y,v), and at most d_B(x)<=h are in B. This contradicts c>=a+h-1. Thus G is a join and v is isolated in A.

For any nonedge within B, its B-common-neighbor count is at least h-1. The two incident edges for each such neighbor are distinct, giving h>=2(h-1), so h<=2. If B has no nonedge, it is a clique. Noncompleteness implies a>=2 and the nonedge from v to any other A-vertex has precisely b common neighbors. Then b>=a+h-1>=h+1; h=binom(b,2), so b<=2. If h=2 and B has nonedges, each must have a common B-neighbor, forcing exactly P3: two disjoint edges or an additional isolate fail. With h=0,1 the structures are immediate. For a>=2 the root nonedge gives b>=a+h-1; for a=1 that inequality holds automatically (B nonempty and the listed structures). Conversely, with v isolated in A and all cross edges present, these exact size and structure conditions give c>=a+h-1: A-nonedges have all B as common neighbors, B-nonedges have all A and in the P3 case its middle. This proves the claimed iff, including both degenerate small clique cases.

Every total dominating set meets B. If it meets A, any selected cross edge totally dominates the join. Otherwise it totally dominates G[B], impossible if B has an isolate and containing a total-dominating adjacent pair in K2 or P3. Thus every inclusion-minimal set is a pair, and no singleton can totally dominate a simple graph. The original, classification, and sharpness all follow analytically; no finite enumeration assumption. The sharpness example K1 joined to 2K2 has c=1,a=1,h=2 for the universal root, hence satisfies slack 2, admits a total-dominating pair, and the four nonroot vertices form an inclusion-minimal TDS. Each nonroot vertex has just its partner selected.

## New sharp theorem for arbitrary additive slack

For every integer t>=1, every finite simple connected G of order >1 satisfying

    q(bar G) <= t + max_v (dist_odd(v)-odd_horizontal(v))

has upper total domination number Gamma_t(G) <= 2t. Here Gamma_t denotes the maximum cardinality of an inclusion-minimal total dominating set; the subscript means total, not the slack. This bound is attained for every t>=1. In particular the original t=1 is immediate without the classification.

Proof. Complete G is immediate. Otherwise choose a witness root as above, so c>=a+h-t. Fix an arbitrary inclusion-minimal total dominating set D. For every d in D there is an open private witness w(d) with N(w(d)) intersect D={d}; otherwise d could be deleted. The witnesses are distinct. Regard these as directed arcs d -> w(d); each vertex has indegree and outdegree at most one, and each undirected edge supports at most two arcs.

Let p=|D intersect A|, r=|w(D) intersect A|, alpha=# arcs with both endpoints A, delta=# arcs with both endpoints B. Counting endpoints gives |D|=p+r-alpha+delta.

If c=0, at most 2a arcs have an A endpoint and at most 2h have both endpoints B, giving |D|<=2(a+h)<=2t.

Suppose c>0. Every nonedge has a common neighbor, so the diameter is at most two; therefore B=N(v), and v sees no A. For x in B let m_x be the number of A vertices not adjacent to x. If m_x>0, take one such y in A. The A-common-neighbor count is at most a-m_x-1, excluding the root v, which sees x but not y. The B-common-neighbor count is at most d_B(x). Thus

    m_x <= t-h+d_B(x)-1 <= t-1.           (1)

If delta>0 and M=max(p,r)>0, choose one B-B private arc d -> w. If M=r, its selected endpoint d is nonadjacent to all r A-witnesses (each is private to another selected vertex). If M=p, its witness endpoint w is nonadjacent to all p A-selected vertices (its sole selected neighbor is d). Hence some x in B has m_x>=M>0. By (1), d_B(x)>=M+h-t+1. Among the delta B-B arcs, at most two are incident to x; every other arc uses one of the h-d_B(x) remaining B-edges, each at most twice. Therefore

    delta <= 2(h-d_B(x))+2 <= 2t-2M,

and |D|=p+r-alpha+delta<=2M+delta<=2t.

If delta>0 and p=r=0, all private arcs lie in B. When B is a clique, |D|>=3 is impossible because no B-witness could have only one D-neighbor. Otherwise fix any B-nonedge x,y with k common B-neighbors. Since there are at most a common A-neighbors, k>=c-a>=h-t. The 2k edges from these k common B-neighbors to x,y are distinct. At most 2k private arcs use these edges, since each common neighbor is incident to at most two arcs in total. Every remaining edge supports at most two arcs. Consequently |D|=delta<=2(h-2k)+2k=2(h-k)<=2t.

Finally suppose delta=0. At least one selected vertex lies in B (to dominate v); each selected B-vertex has an A-witness and misses all other A-witnesses. If r>t, such a vertex misses at least r-1>=t>=1, contrary to (1). Thus r<=t. If p>t, then p>=2, and any B-witness of an A-selected vertex misses at least p-1>=t selected A-vertices, also contrary to (1). Hence all p selected A-vertices have A-witnesses, giving r>=p>t, again impossible. Thus p<=t and |D|=p+r-alpha<=2t. This exhausts all cases.

Sharpness: for t>=2 take a universal vertex joined to t disjoint edges. At the universal root a=1,h=t,c=1, so equality holds in the slack hypothesis; the 2t nonroot vertices are an inclusion-minimal total dominating set. The sharp upper bound follows. For t=1 use P3, which satisfies the criterion and has upper total domination 2. (Complete graphs also work under the separate convention.)

The proof only uses the witness partition, common-neighborhood inequality, and injectivity of private witnesses. It is finite and all-order, with no numerical or probabilistic premise. Independent diagnostic: for all connected noncomplete graph-atlas graphs of orders 3..7, compute c, all parity sets, t=max(1,min_v(a+h-c)), enumerate subsets D and require all open neighborhoods meet D and every selected vertex has an open private witness. No counterexample to |D|<=2t. The proof, not this small finite check, establishes the statement.

## Disposition

Original 323 **ACCEPT**, including classification and sharpness; the exact A25/B5 nonauthor reviews and favorable scoped priority meet the repository internal verification standard. The new sharp all-slack theorem is a companion, pending its own independent review/priority; no double counting. 
