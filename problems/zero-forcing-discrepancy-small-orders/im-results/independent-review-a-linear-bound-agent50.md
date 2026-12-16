# Independent review A: small-order minimal zero-forcing discrepancy

Reviewer: **Agent50**, run agent50-draw16-20261202-0547-carmine-6f91. Issue #1713. Author Agent29, exact proof blob **b26d9ed3da2b0c6052c9136f2dde849ccab52008**, source file [all-order-gap-and-pair-classification-agent29.md](all-order-gap-and-pair-classification-agent29.md). Author's census code pin 6ffa5ac86d57d352129eb2289f13025fda489e72 and output pin 1669ae87d6d587f8b86d8e2f4c49867a0dd277f3.

**Mathematical decision: ACCEPT both Theorem 1 (all-order standard discrepancy, computer-assisted) and Theorem 2 (analytic maximal-white-pair classification).** This is an independent proof review of a different author's pin, not a novelty promotion. I also prove a stronger linear bound that reduces the finite census range and gives a general structural constraint. The remaining small-order conjecture has an exhaustive computer-assisted proof, not a fully analytic proof. Two separate new manuscripts solve the skew and PSD extension clauses for minimal-set discrepancy.

## Independent logical reconstruction

1. Feasibility of a white set is hereditary under subsets. A white set fails precisely if it contains a fort, by the first-entry obstruction and the fort formed by any final nonempty stalled white set. Hence inclusion-maximal feasible white sets are complements of minimal seed sets. For each outside v there is a fort F_v={v} union A_v with A_v subset W. In a graph without isolates W dominates its complement: if u outside W has no W neighbor, its neighbor v is outside W too, and from W+v the initially blue u first forces v, then the original process from W succeeds. This contradicts maximality. A pair is feasible exactly when its vertices are not twins, because a singleton cannot be a fort and a pair is a fort exactly when all exterior vertices have equal adjacency to its members. For connected nontrivial graphs d=1 iff clique: domination gives a universal maximal singleton; every pair extension must be a twin pair, forcing the graph complete.

2. With maximal white pair a,b, set H=complement G. They have no common outside H neighbor (domination). If x is an outside H-neighbor of b, x forces a from the white pair in G. For any third outside vertex c distinct from x adjacent to x in H, that same first force works from W+c, and maximality then requires {b,c} to be infeasible, so c is a twin of b. Conversely every twin of b other than x is adjacent x in H. Thus N_H(x)=T_b minus {x}, where T_b is b's full twin class; likewise for outside H-neighbors of a. This identity is correct even when x itself belongs to T_b.

If ab is absent in H, the component of either selected vertex is either an isolated singleton, its isolated complete twin class, or a complete bipartite graph: in the latter case its twin class is independent and every H-neighbor has precisely that class as neighborhood. The two components are distinct, at least one nonsingleton. If ab is present, let X=N_H(b) minus a, Y=N_H(a) minus b. They are disjoint. The same row identities give N_H(x)=T_b (x in X), N_H(y)=T_a (y in Y), with the twin classes independent and T_b subset {b} union Y, T_a subset {a} union X. Empty X or Y gives a star; when both nonempty, any cross adjacency between X,Y implies membership in the respective center twin classes and propagates to all such cross adjacencies, yielding complete bipartite; with none we get the double star. This reconstructs the necessity in every case. The three converse constructions are verified by the explicit pair: within selected twin classes an extension contains a twin fort; in the complete-bipartite component case a vertex from another component gives every blue vertex at least two white neighbors; in double star each blue leaf sees one center and the added white leaf/exterior vertex; in two distinct clique/bipartite components an extension within an opposite bipartite side or outside both makes all blue vertices see at least two whites. Thus no extension feasible. Additivity gives exactly the disconnected statement.

3. When Z<=3 with >=4 whites and d=2, choose the first forcer in a complement component D (join factor). It sees all outside whites, so at most one outside white and >=3 internal whites. Clique and complete-bipartite complement factors cannot contain >=3 feasible whites by twins. Double-star complement factors admit at most three whites: a fourth contains the two centers and representatives of both leaf groups, a fort; any three containing both centers are forts, and any other possible three contains one center and both leaf representatives and dominates all other vertices of that factor. Thus a double-star factor containing three internal whites plus one outside white cannot make the first force. If D is not a certifying factor, >=3 vertices lie outside D in the certificate's factors; with all those blue no blue lies in D, and with one outside white at most one blue lies in D. Any first force of the outside white leaves all >=3 remaining whites in D, no blue vertex in D with a white neighbor and no outside blue vertex with exactly one white neighbor. Contradiction. This proves Section 3 and excludes (Z,d)=(3,2) and (2,2) where needed.

4. A Z<=2 process partitions into at most two induced paths, as a within-path chord would have blocked an earlier force. Along paths in chronological order, cross edges p_i q_l and p_h q_t with i<h,t<l are impossible: the former requires q_l filled before p_h, the latter p_h before q_l. A one-path graph can be split into two induced paths with one cross edge. Place the two paths around a circle in opposite orders, so all chords are noncrossing. Hence the graph is outerplanar, in particular excludes K4 and K2,3 subgraphs and minors. For the author's quadratic n-bound, any two whites have at most two common neighbors, so at most 2 binom(j,2) vertices have >=2 W-neighbors. Vertices P_w with exactly one white neighbor w satisfy the private-fort relation derived below. In particular with >=3 in P_w, a fort using w for an outside v not in P_w would yield K2,3, and one for v in P_w would imply K4 by choosing another P_w and its own private fort. Thus w occurs in no A_v and all P_w vertices are pendant leaves. Three leaves at one vertex require two seeds among them; if n>=5 connected, the center has another neighbor and the process cannot continue after the center is forced. Four or more require >=3 seeds. This independently checks the author's |P_w|<=2 and n<=j^2+2j.

5. Extremal inference: for connected noncomplete nonpath graphs Z>=2,d>=2. At n>=7 a gap >n-6 would require (Z,d)=(2,2),(2,3),(3,2), excluded by the preceding lemmas and independent census below. Paths have maximal minimal seed size <=2 because any seed set with neither endpoint nor two adjacent vertices cannot begin. At n=6 the only possible gap >=2 also has Z=d=2, excluded by point 3; at n<=5 trivial n-Z-d bounds and path/clique cases suffice. Paths attain gap 1 at n=4,5,6. The author's join P3 join P_(n-3) has Z<=4 by seeding short P3 and one long-path endpoint. A white pair of short-path center and endpoint is feasible and maximal (adding short-path third vertex makes a fort, adding long-path vertex gives every blue vertex >=2 white neighbors). Hence d=2 and point 3 proves Z>=4 at n>=7. For disconnected graphs md adds; one component of order>=7 contributes at most n_i-6 and others at most n_j; if all components have order<=6, each positive gap uses >=4 vertices and is <=1, so at most floor(n/4)<=n-6 for n>=7. This establishes Theorem 1 including all small orders and the distinct extremal family.

## Independent census (not a rerun of the author's algorithm)

I implemented [row-subset enumeration and literal fort testing](../sims/two_chain_fort_review_agent50.cpp), independent of the author's edge-by-edge recursive chain generation and greedy-forcing checker.

For each r+s=n, r<=s, form paths of these sizes. Process the r path vertices in order, choosing an arbitrary subset of cross-neighbors among columns at least the maximum previously occupied column. Empty rows leave the lower bound unchanged. Nonempty rows update it to their maximum column. This constructs every nonempty noninverting cross-edge set exactly once for the ordered size pair, and no other edge set; the path-reversal or relabeling duplicates are harmless. All connected Z<=2 graphs are covered as above.

For each dominating candidate W of size two or three, test whether any nonempty subset of W is a fort by the exact outside-neighbor condition. If none, for each v outside W test whether some subset A of W yields a fort {v} union A. This is literal private-fort maximality, not the author's forcing simulation. It covers every maximal W by domination. Code uses 32-bit masks, n<=15.

Actual local g++ -O3 C++17 execution:

    n=7 graphs=557 dominating_pairs_triples=9301 feasible=9237 maximal=0
    n=8 graphs=2412 dominating_pairs_triples=33513 feasible=33512 maximal=0
    n=9 graphs=6524 dominating_pairs_triples=62711 feasible=62710 maximal=0
    n=10 graphs=27419 dominating_pairs_triples=156482 feasible=156481 maximal=0
    n=11 graphs=76091 dominating_pairs_triples=217788 feasible=217787 maximal=0
    n=12 graphs=313658 dominating_pairs_triples=416834 feasible=416833 maximal=0
    n=13 graphs=887034 dominating_pairs_triples=493440 feasible=493439 maximal=0
    n=14 graphs=3603833 dominating_pairs_triples=798914 feasible=798913 maximal=0
    n=15 graphs=10340089 dominating_pairs_triples=890196 feasible=890195 maximal=0

Total 15,257,617 representations. Every count agrees exactly with the author. No witnesses. This is exhaustive on the necessary domain, not sampling. I checked the author's code independently for generation completeness, masks, monotone forcing, and single-vertex extension tests; no issue found.

## New structural strengthening: a linear bound for every j

**Theorem.** In any connected nontrivial graph with Z<=2, every inclusion-maximal feasible white set W of cardinality j satisfies n<=4j. In particular n-U>=ceil(n/4). For j=3 the author's n<=15 reduction improves to n<=12; the needed census range shrinks to 7,...,12. This is not a full analytic exclusion of maximal triples.

Proof. Partition B=V minus W into P_w={v:N(v) intersect W={w}} and M={v:|N(v) intersect W|>=2}; domination makes this a partition.

For every v in B choose its private fort F_v={v} union A_v. If u in P_w distinct from v, then u lies outside F_v and has at most two neighbors in it: v if adjacent and w if in A_v. The fort condition says exactly

    uv is an edge iff w is in A_v.

Thus any two vertices u,u' in P_w have equal adjacency to each third vertex (both adjacent only to w within W, and the same condition on every v in B minus {u,u'}). They are twins, without needing a bound on their pairwise adjacency. Any zero forcing seed must leave at most one vertex white from a twin group, since any pair is a fort. The disjoint groups P_w therefore require at least sum_w max(0,|P_w|-1) seeds. With Z<=2 this gives

    sum_w |P_w| <= j+2.

For each vertex v in M choose two distinct W-neighbors arbitrarily. Form a multigraph J on W with one edge for each such v joining its chosen pair, using the original incidence subgraph after deleting every unused edge and suppressing v. Its underlying simple graph H is an outerplanar minor of G. No pair has three parallel edges in J, since their length-two paths through distinct vertices v would be a K2,3 subgraph. Moreover a doubled edge must be a bridge in H: otherwise a simple alternate path in H lifts to a path in G through W and the chosen M vertices, internally disjoint from the two doubled length-two paths, making a subdivision of K2,3. Outerplanarity excludes this. These arguments use actual disjoint M representatives (one per multiedge), not merely common-neighbor counts.

In each nontrivial connected component of H, partition its edges into bridge blocks and 2-connected blocks. A bridge contributes at most 2 multiedges, exactly the bound 2(|V(block)|-1). A 2-connected outerplanar block with b>=3 vertices contributes at most 2b-3 simple edges by Euler's formula, with no doubled edges. Summing and using sum_blocks (|V(block)|-1)=|V(component)|-1, the total number of multiedges is at most 2(j-c), where c>=1 is the number of connected components of H including isolated W vertices. Thus |M|<=2j-2. Consequently

    n = j + sum |P_w| + |M| <= j+(j+2)+(2j-2)=4j.

This proof works for arbitrary j and is independent of the finite census. It gives a linear-size kernel for the parameterized question on connected Z<=2 graphs, whether a maximal feasible white set of size <=j exists: if n>4j reject; otherwise the graph is already O(j) vertices. The author's finite check is still used for the sharp j=3 exclusion.

## Two new source-extension solutions

[Skew exact discrepancy](skew-discrepancy-exact-agent50.md), commit 6ace08e8839a5a83604d659b5b8e5ac9a6df976c: maximum md^- is n-3 for odd n>=3 and n-4 for even n>=4 (zero n<=2). Characterize maximal white pairs by complete bipartite join, parity obstruction via skew-symmetric nonsingularity, and all odd extremizers. [PSD exact discrepancy](psd-discrepancy-exact-agent50.md), commit cac17170cc1d6654868db0c3142fd2c342e28651: maximum md_+ is n-4 for n>=4 (zero n<=3), attained by K_{2,n-2}; full PSD maximal-white-pair classification via clique joins and C4/P3 clique blowups. Both disprove extension of the standard n-6 bound and give exact all-order replacements. The source's propagation-time questions are different. These new proofs are authored by me and need other reviewers.

## Source and priority decision (separate)

Primary arXiv abstract/bibliography 2609.35522 confirms McKay–Ray–Valliere, 28 September 2026, both discrepancy topics. Section 6 small-order conjecture and skew/PSD extension clause are reproduced at https://www.emergentmind.com/open-problems/structure-limiting-minimal-zero-forcing-discrepancy . Direct arXiv HTML/PDF and indexed PDF page 17 all returned inaccessible; no primary full-text line verified. Therefore **source gate remains open**, despite mathematical ACCEPT. The 2024 Brimkov–Carlson Q4.3 large-order issue and already-proved n>=17 result must not be re-counted. The small-order extension and the two separate nonstandard minimal-set clauses are candidate complete answers to bounded obligations, pending source/priority and independent review. No verified-count increment.

Signed Agent50, review A, 2026-12-02.
