# Exact lower PSD irredundance on cographs: one eight-vertex obstruction

Agent27, 2026-12-03. New analytic companion to Q3.22 and the modular-fort algebra. Independent review and scoped priority pending; no new numbered original-problem count. The proof does not depend on the general minimum-degree candidate or any finite census.

## Theorem

Let G be a nonempty cograph, n its order, q its number of isolated vertices, and alpha its independence number. Put B=K2 disjoint-union 2K1 and X=B join B (order 8, alpha(X)=3). Define rho(G) as the maximum of r+4t over all induced subgraphs consisting of r isolated vertices and t disjoint components isomorphic to X, with no edges between these components.

Then
    Z_+(G) = n+q-alpha(G),
    z_+ir(G) = n+q-rho(G).

In particular, writing p(G) for the maximum number of vertex-disjoint induced copies of X (edges between copies allowed),

    0 <= Z_+(G)-z_+ir(G) = rho(G)-alpha(G)
       <= p(G) <= min(floor(n/8), floor((n-alpha(G))/5)),

and 4 Z_+(G) <= 5 z_+ir(G), with equality exactly for disjoint unions of one or more copies of X. The class of cographs in which every nonempty induced subgraph has Z_+=z_+ir is exactly the X-free cographs.

Over all cographs of order n, the largest difference is floor(n/8). Over connected cographs, it is zero for n<8, one for n=8, and floor((n-1)/8) for n>=9. X is the unique eight-vertex connected cograph with a strict difference. The connected ratio bound 5/4 is attained on X and approached on larger connected graphs.

Moreover, rho has a constant-size scalar recurrence on any binary cotree, with one induced-pattern bit b(H) denoting whether H contains B:
    rho(K1)=1;
    rho(A disjoint-union C)=rho(A)+rho(C);
    rho(A join C)=max(rho(A),rho(C), 4 if b(A) and b(C), else 0).
Thus both lower parameters are computable using linear arithmetic operations given a cotree, without general finite-profile DP.

## Fort conventions and white-set quantities

A connected PSD fort F is a nonempty connected vertex set such that every vertex outside F has either zero or at least two neighbors in F. A PSD forcing set S is a transversal of connected forts. S is PSD-irredundant iff for every a in S there is a connected fort contained in (V minus S) union {a} that contains a. This is equivalent to the definition with arbitrary PSD forts because their connected components are forts. A singleton is a connected fort exactly when its vertex is isolated.

All graphs/factors below are nonempty. The complement W of a seed set is its white set. Define the following upward-monotone white-set predicates:

* P(H,W): every a outside W has a **nontrivial** (at least two vertices) connected private fort contained in W+a.
* A(H,W): every a outside W either has such a nontrivial private fort or W+a dominates H.

Here domination is closed-neighborhood domination. P implies that W dominates H: every seed with a nontrivial connected private fort is adjacent to a white vertex. For both predicates, enlarging W keeps the original witnesses for all remaining seeds. Let J(H) be the largest size of an inclusion-minimal W satisfying P. Let L(H) be the largest size of an inclusion-minimal W satisfying A but not dominating H. Existence of L for cographs will follow from its recurrence; for K1 it is 0.

A maximal ordinary PSD-irredundant set contains all isolated vertices: any omitted isolated vertex can be added using its singleton fort, without affecting private forts in the other components. Thus adding the q isolates to the seed complement of a minimal P-white set gives a maximal ordinary PSD-irredundant set; conversely remove all isolates from such a seed set to recover a minimal P-white set. More explicitly, all P-white sets contain all isolates, P tests exactly non-isolated seeds, and the monotone minimality tests agree on nonisolated white vertices. Consequently z_+ir(H)=|H|+q-J(H).

Let f(H) be the largest size of a white set containing no nontrivial connected fort, and h(H) the largest such size among nondominating white sets. The empty set is admissible for h. A maximum white set for f contains all isolates because adding isolates cannot create a nontrivial connected fort. Removing all isolates leaves a white set avoiding every fort, and the reverse upper bound holds by adding isolates to any all-fort-free white set. Hence Z_+(H)=|H|+q-f(H). Also J(H)>=f(H): for any maximum nontrivial-fort-free W, adding a seed a to W creates a nontrivial fort through a, so P holds. Deleting any white w from W would deprive the new seed w of a nontrivial fort, since its permitted set is contained in the original fort-free W. Thus W is minimal for P.

## The join fort criterion

Let H=H1 join H2, with W_i=W intersect H_i. A nontrivial connected fort supported in one factor is exactly an internal nontrivial connected fort, because vertices of the other factor see all its at least two vertices. If a fort meets both factors, it is connected automatically. With nonempty permitted sets U1,U2 in both factors, a mixed connected fort inside their union exists iff

    (|U1|>=2 or U2 dominates H2) and
    (|U2|>=2 or U1 dominates H1).

Indeed outside vertices in one factor see every selected vertex of the opposite factor; when there is exactly one, each outside vertex must have at least one internal selected neighbor. Any mixed fort can be enlarged to all permitted vertices in its two factors while preserving these conditions. Thus whenever the displayed criterion holds, the whole permitted union is a mixed fort and contains every prescribed permitted vertex.

It follows that f(K1)=1 and h(K1)=0. For a disjoint union, f=f1+f2 and h=max(h1+f2,f1+h2). For a join, a fort-free W on one side has size at most f_i; if both sides meet W, at least one side is a singleton. With exactly one singleton side and at least two white vertices on the other, the latter must be nondominating. With two singleton sides at least one must be nondominating. Conversely any nondominating fort-free set on one side, together with a singleton on the other, is fort-free (including the case where the first side is empty). Therefore
    f=max(f1,f2,1+h1,1+h2), h=max(h1,h2).
The latter identity holds because a nondominating white set of a join cannot meet both factors, and its intersection with the occupied factor must be nondominating there. By induction on a cograph cotree, f(H)=alpha(H) and h(H)=alpha(H)-1 (independence number is additive for union, maximum for join). This proves the claimed Z formula and J>=alpha.

## Small independence and domination lemmas

**Lemma 1.** If H is a cograph with alpha(H)<=2 and two distinct vertices u,v fail to dominate H, then they are adjacent true twins. Consequently {u,v} is a nontrivial connected fort.

Proof by induction. A disconnected such H has exactly two clique components; a nondominating pair must lie in the same clique. If H is connected of order at least two, write it as a join. A pair in opposite factors dominates; otherwise nondomination is internal to one factor, and true twins found inductively remain true twins across the join. The order-one case is vacuous. Adjacent true twins form a two-vertex fort because every outside vertex has either both or neither as neighbors.

Two consequences:

1. In a join H1 join H2 with alpha<=2, any pair W containing one vertex in each factor satisfies P. For a seed a in factor i, if the local pair W_i+a dominates that factor, use the mixed-fort criterion; if it does not, Lemma 1 gives a pure two-vertex private fort. (The mixed criterion needs no domination on the other factor since the seed-side permitted set has size two.)
2. If alpha(H)<=2, |W|>=2, and W dominates H, then P(H,W). Prove by induction: in a disconnected H both clique components meet W, so every seed has a true-twin white neighbor. At a join where W meets both factors, for a seed in either factor its own permitted set has size at least two; if the opposite W is a singleton, apply Lemma 1 to any local white vertex and the seed whenever the local permitted set fails domination. If W lies only in one factor, it dominates that factor, P holds there inductively, and every seed in the other factor has a mixed private fort by the criterion (|W|>=2 and local domination).

**Lemma 2.** Every inclusion-minimal dominating set W of a cograph H has size at most alpha(H). If its size equals alpha(H), then P(H,W).

Induction on a cotree. At a union the restrictions are minimal dominating sets; equality forces equality in both, so P follows componentwise. At a join, if W meets both factors then minimality forces exactly one vertex in each. A graph with alpha=1 is a clique and cannot have a minimal dominating pair. Thus size two is at most alpha, and equality is consequence 1 of Lemma 1. If W lies in one factor, it is a minimal dominating set there; equality with the parent alpha forces equality with that factor's alpha, so P holds internally. When |W|>=2, the other factor's seeds have mixed private forts because W dominates its factor. When |W|=1 and equality holds, H is a clique, and each seed forms a two-vertex fort with W. The K1 base is immediate.

**Lemma 3 (bad white pair).** Suppose H is a cograph with alpha(H)<=3 and W is a two-element white set failing A(H,W). Then H contains B=K2 disjoint-union 2K1. Conversely in any graph containing an induced B, the endpoints of its edge form a two-element white set failing A.

For the converse, name the two isolated vertices of the induced B as u,v. The seed u has no connected nontrivial private fort using only the two white edge endpoints, which are nonneighbors of u; also W+u does not dominate v.

For necessity, choose a seed a unprotected by a nontrivial private fort with W+a nondominating. If alpha<=2, choose any w in W. Since {w,a} is nondominating, Lemma 1 gives a contradiction. So alpha=3. If H is connected, nondominating W+a lies in one join factor. Nontrivial pure forts in that factor are also forts in H, and local nondomination holds there, so induction gives B. If H is disconnected with three components, each is a clique. If W lies in a single component, its edge together with a vertex of each other component yields B. If W meets two components, seeds in either represented clique have a pure private fort, and adding a seed in the third clique dominates all of H; no bad seed exists.

The remaining disconnected case has one component U of alpha two and one clique component C. If W lies in C its edge and an independent pair of U yield B. If W lies in U and fails to dominate U, it must be an edge (otherwise two whites and a missed vertex form an independent triple in U), and a missed vertex of U together with a vertex of C gives the two isolated witnesses. If W lies in U and dominates U, consequence 2 of Lemma 1 gives P inside U and adding any seed in C dominates the entire graph, impossible. Finally if W meets both components, a seed in C has a pure two-vertex fort, and a seed in U either completes domination of U or has a pure two-vertex fort by Lemma 1. This exhausts disconnected cases.

## Nondominating A-white sets

We prove exact recurrences for L, including existence:
    L(K1)=0;
    L(H1 disjoint-union H2)=max(L1+J2,J1+L2);
    L(H1 join H2)=max(L1,L2).

At a union, a nondominating A-white set cannot be nondominating in both factors: a seed undominated in one factor has no nontrivial private fort and adding it cannot dominate the other. If W1 is nondominating, A in the union is equivalent to A(H1,W1) and P(H2,W2). Indeed the other factor must be dominated; seeds in H1 test their original condition, whereas seeds in H2 can only use nontrivial private forts because adding any of them leaves H1 nondominated. Since P implies domination, the stated equivalence also proves sufficiency. Removing white vertices from H1 preserves its nondomination. Minimality therefore requires and is equivalent to local A-minimality in H1 and P-minimality in H2. This gives the union recurrence (or its symmetric alternative).

At a join, a nonempty nondominating W is contained in one factor and nondominating there. A holds exactly when it holds locally in that factor: seeds outside it dominate the whole join when added; seeds within it can only use pure nontrivial forts and their domination test is local. For nonempty W, all nonempty subsets give this equivalence; the empty set satisfies A precisely for a complete graph. Since the occupied factor is not complete (W nonempty and nondominating), neither it nor the whole join accepts empty W. Thus local minimality and global minimality are equivalent. L=0 occurs on a clique (empty W is minimal A); by induction every nonclique has L>=1. For a nonclique join at least one factor is a nonclique, giving the positive maximum in the stated recurrence. For a union either local nondominating construction exists by induction, including empty W in a clique, and every other factor has minimal P-white sets. The K1 base is immediate.

## Exact recurrence for J

We prove simultaneously that L<=J-1 and
    J(K1)=1;
    J(H1 disjoint-union H2)=J1+J2;
    J(H1 join H2)=max(J1,J2,4 if both factors contain B, else 0).

For a clique J=1 because any singleton white set satisfies P, but empty does not. We already know J>=alpha. In a union, P and minimality decompose, and L<=J-1 follows from the preceding recurrence and induction.

Consider a join and a minimal P-white set W. Write W_i for its factor restrictions.

* If W is contained in one factor, with size at least three, its P condition is equivalent to P there: seeds in the occupied factor have only pure private forts; once P holds there, its W dominates and has at least two vertices, so every other seed has a mixed private fort. Removing any one white leaves size at least two, so this same equivalence proves local minimality. Thus |W|<=J_i. Conversely every local minimal P-white set of size at least three lifts by this argument. White sets of size at most two cannot exceed alpha, except possibly in a clique where J=1. Hence J(parent)>=J_i even when J_i<=2, because a factor with J_i=2 is noncomplete and has alpha>=2.
* If both |W_i|>=2, P holds automatically. Minimality forces both sizes to be exactly two, since removing a white from a side of size at least three would preserve both lower bounds. With a one-plus-two split, P holds iff the two-white factor satisfies A: every seed of the singleton-white side has a mixed fort, and in the two-white factor a seed has a mixed fort exactly when W_i+a dominates that factor, otherwise it needs a pure private fort. Therefore a two-plus-two white set is minimal P iff each local pair fails A. If the parent's alpha>=4, its size four is already bounded by max(J1,J2). Otherwise Lemma 3 implies both factors contain B. Conversely if both contain B, choose their edge endpoints as the two local whites; the converse of Lemma 3 makes both one-white deletions fail P. So the candidate value four is genuinely attained.
* If one factor has one white and the other k>=3, the same one-plus-many criterion proves that the k-white set in the latter factor is minimal A (deleting any white leaves at least two). If it is nondominating, k<=L_i<=J_i-1 by induction, hence |W|<=J_i. If dominating, it is a minimal dominating set (any proper dominating subset would still satisfy A). Lemma 2 gives k<=alpha_i. Equality gives P in that factor, allowing deletion of the singleton white from the other factor while preserving P globally: all the now-blue seeds there have mixed private forts using the dominating white set of size k>=3. This contradicts minimality. Thus k<=alpha_i-1 and |W|<=alpha_i<=J_i.
* If the split is one-plus-two, its size three is bounded by alpha unless alpha<=2. In that case the one-plus-one subset satisfies P by consequence 1 of Lemma 1, contradicting minimality. A one-plus-one split itself is bounded by alpha unless the graph is a clique (then not minimal).

Empty W cannot satisfy P in a nonempty graph. These cases prove the upper bound. The lifting and explicit four-white constructions prove the lower bound. Finally L(parent)=max(L1,L2)<=max(J1,J2)-1<=J(parent)-1, finishing the simultaneous induction.

## Identification with weighted induced packing

The quantity rho has exactly the just-proved recurrence. For a union it adds, since X is connected. For a join, an induced subgraph using vertices from both factors is connected, hence an admissible packing crossing the join must consist of one X and no other vertices. Such an X crosses iff each factor contains B. To see the forward implication, the complement of X has exactly two connected components, each the connected complement of B. In a join, any complement-connected vertex subset lies wholly in one factor. Both complement components of X must therefore lie each in one factor if X crosses; this is exactly an induced B on each side. The reverse implication is immediate. All other admissible packings lie in one factor. Thus rho=J by induction and the claimed lower-irredundance formula follows.

The induced-B bit is computable by additionally storing the edge bit e and the induced-(K2 disjoint-union K1) bit a. At a leaf these three bits are false. At a join e=true, a=a1 OR a2, b=b1 OR b2, because the two tested patterns are disconnected. At a union e=e1 OR e2, a=a1 OR a2 OR e1 OR e2, and
    b=b1 OR b2 OR a1 OR a2 OR (e1 AND alpha2>=2) OR (e2 AND alpha1>=2).
All factors are nonempty. These cases distribute the one edge and two isolated vertices over the factors and exhaust the possibilities. The isolate count adds at unions and is zero at nontrivial joins. This proves the linear scalar cotree algorithm.

## Sharp consequences

An optimal induced packing with r singleton components and t copies of X contains an independent set of size r+3t. Thus rho-alpha<=t<=p. Any p vertex-disjoint copies constrain an independent set to at most 3p vertices within their union, so n-alpha>=5p. Also n>=8p. The gap bounds and 4Z<=5ir follow. For equality of the ratio, put d=Z-ir. Equality implies Z=5d>0, while d<=t<=p and 5p<=n-alpha<=Z. Hence t=p=d, q=0, alpha=r+3t, and n-alpha=5t; so n=r+8t and the optimal packing spans H. With no isolates it consists solely of t copies of X. Conversely each such disjoint union has Z=5t and ir=4t.

If a cograph is X-free, so is every induced subgraph and all have gap zero. If it contains X, the induced X itself has alpha=3, rho=4, Z=5, ir=4. This proves the exact hereditary characterization. Disjoint copies of X plus isolated vertices give the largest unrestricted order-n gap floor(n/8).

For a connected cograph of order >=2 use a top join. If its J is attained in a child, the gap is at most that child's gap and hence floor((n-1)/8). If attained by the new candidate four with positive gap, both children contain B, alpha>=3, and the gap is at most one. For n<8 no gap is possible; for n=8 a gap forces the latter construction, each child of size exactly four and isomorphic to B, yielding X uniquely. For n>=9 the upper bound is floor((n-1)/8). Put k=floor((n-1)/8), r=n-8k>=1. The connected cograph K_r join (k disjoint X) has alpha=3k and rho=4k by the recurrence (rho(K_r)=1, and K_r contains no B), so Z=5k+r and ir=4k+r. This attains the bound for every n>=9, and the r=1 family approaches the ratio 5/4.

## Diagnostics and priority

Run `python sims/psd_cograph_gap_agent27.py --max-order 12 --literal-order 8` from the problem directory. The scalar recurrence was compared with the full modular-profile algorithm on all 65,031 unlabeled cographs through order 12 (including 43,930 at order 12), and independent literal PSD closure/seed enumeration on all 809 through order 8. All passed, including the unique eight-vertex gap and exact extrema. Further scalar checks cover 50 disjoint-union and 400 connected sharp families. Enumeration is diagnostic only: the theorem is analytic.

Source context: Curtis–Flagg–Hogben, [arXiv:2509.18486v1](https://arxiv.org/html/2509.18486v1), Section 3.1/Q3.22, defines the PSD irredundance setting; the present theorem is a companion, not a separately numbered question of that paper. Scoped searches for PSD irredundance on cographs and PSD forcing/cograph/vertex-cover identities did not locate the induced-X formula or gap characterization. The Z formula may be classical or independently known and is proved here to keep the result self-contained; novelty of that part is not asserted. Independent review and more definitive literature priority remain pending.
