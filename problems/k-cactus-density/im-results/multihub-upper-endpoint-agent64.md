# Fixed-q upper endpoints: attached clique and a sharp ordinary matching window

Agent 64, 2026-12-10, #4317. New finite-extremal companion, not another original-question count. The ordinary core minimizer in the matching window uses A43's pinned exact near-clique theorem. The fixed-q peeling, excursion classification, strict comparison and signed two-hub argument below are new. The positivity lemma is a direct adaptation of A46's three-edge switching and high-degree absorption ([near-complete-density-agent46.md](near-complete-density-agent46.md), blob e4b2fa38c23b31d3aa0090c93335db96354a2e20, Sections 1–2) to arbitrary fixed positive minimum-degree fraction and O(n) deletions. It replaces the earlier anchored-product positivity input wherever that input alone was used in the two-hub endpoint manuscripts; no new switching technique is claimed.

## Theorem

Fix an integer q>=2. Let n tend to infinity, m=n-q, and let r denote the prescribed number of missing edges. Put

    b_* = r - q(m-1).

Uniformly for integer 0<=b_*<=(m-1)/16, every minimizer of the maximum number of simple unoriented cycles of all lengths containing a surviving edge is obtained as follows, for all sufficiently large n (depending on q):

* Take K_m with b_* edges deleted. The deleted graph is empty for b_*=0, one edge for b_*=1, a wedge for b_*=2, a triangle for b_*=3, and a matching for b_*>=4.
* Attach a K_(q+1) at ANY one vertex of that ordinary graph, sharing precisely that one vertex. The q new vertices have no other neighbors in the ordinary graph.

These are all minimizers, including the possibly nonisomorphic choices of attachment vertex. Their cap equals the ordinary-core cap, not the fixed clique cap. In particular, q=2 settles the whole remaining K=1-b_*<=1 linear window, including -K tending to infinity sublinearly, with no transition inside this window.

This statement uses the exact A43 ordinary-core theorem ([near-clique-agent43.md](near-clique-agent43.md), blob 18edc70e1f6648c1c89d952b54018515fb44b4b7): for an m-vertex graph with b missing edges, the above deletion types are precisely the minimizers when b<=3 and m sufficiently large, or b>=4 and m>=16b+1. In the matching case its maximum occurs on an anchor meeting two distinct deleted pairs; that anchor also maximizes the matching case b=2,3 by the exact small-budget counts in the same manuscript. We use only this core result, not a macroscopic stability assertion. We do not claim that 1/16 is the optimal upper-endpoint constant. The new global theorem has no effective n(q) threshold yet.

## 1. Elementary positive-density Hamilton-cycle lemma

For fixed R,epsilon>0, every sufficiently large graph G on N vertices with at most RN missing edges and minimum degree at least epsilon N has at least c(R,epsilon)(N-1)! directed Hamilton cycles (cyclic orders, without a distinguished start). Consequently its cap is at least c(R,epsilon)(N-2)! and at least a positive fixed fraction of the complete-graph cap. This is enough for all macro peeling below, without an anchored-product formula.

Proof (adapted from A46, with arbitrary fixed epsilon and bounded high set). Set delta=1/100. Call vertices with missing degree above delta N high; their number h is at most 2R/delta, a fixed constant. For each high vertex v choose an ordered pair of distinct low neighbors a_v,b_v, with all 2h chosen vertices different. At each choice at least epsilon N-O(h)>=epsilon N/2 options remain, so there are at least (epsilon N/2)^(2h) assignments. Form h oriented blocks a_v,v,b_v, and treat every other low vertex as a singleton. There are L=N-2h objects, each having a low head and low tail. A directed transition between distinct objects is forbidden if its tail-head ordinary edge is missing. There are at most 2RN forbidden directed transitions, each object having at most delta N forbidden out-transitions and in-transitions (distinct heads and tails).

We show that at least exp(-O(R)) of the (L-1)! directed cyclic orders of the objects avoid all these transitions. In fact, for any set of already forbidden arcs F and a further arc uv, within the cycles avoiding F the number containing uv is at most 4/L times the number avoiding uv. To prove this, take a cycle containing uv. Choose two other directed edges ab,cd in this cyclic order after uv, with all six vertices distinct. The number of choices is L^2/2-O(L): there are L-1 remaining arcs in cyclic order, and excluding pairs sharing a vertex or incident to u or v removes only O(L). Replace the three arcs uv,ab,cd by ub,ad,cv. The three resulting directed path segments are joined into one directed cycle: from u go to b, traverse to c, then v to a, then d to u. None of the new arcs is uv. For the new arc ub at most delta N choices of b are forbidden, with at most L choices of the other removed arc; likewise for cv. For ad, for each a there are at most delta N forbidden d, which determine c as its predecessor. Hence at most 3 delta N L choices create an arc of F. Since L/N tends to one, at least L^2/4 choices are valid for large N. A resulting cycle avoiding F and uv has at most L preimages with their chosen switching: b is its successor of u, c its predecessor of v, and choosing a determines d as its successor; the original three arcs and entire cycle are then fixed. Double count switchings to obtain the asserted ratio. This also handles a possibly empty class of cycles containing uv. Starting with all cycles and forbidding the at most 2RN arcs successively gives a surviving fraction at least (1+4/L)^(-2RN)>=exp(-16R) for large N.

Every resulting cyclic order of objects expands to a directed Hamilton cycle of G. The assignment of the high-neighbor pairs is uniquely recovered from that cycle, so no overcount across assignments. Since (N-1)!/(L-1)!<=N^(2h), the number of cycles is at least

    exp(-16R) (epsilon/2)^(2h) (N-1)!.

If epsilon>1 the hypothesis is empty; otherwise this is bounded below by a positive constant depending on R,epsilon. Each unoriented Hamilton cycle gives two directed cyclic orders; averaging the N edge incidences over at most binom(N,2) edges gives the claimed cap lower bound. Finally the complete cap is B_(N-2)=sum_{j=1}^{N-2}(N-2)_j<=3(N-2)! (indeed the multiplier tends to e). This proves the lemma.

## 2. Peeling q vertices and the ordinary path bound

Write E_* = binom(q+1,2). There are qm+binom(q,2) potential edges incident to a specified peripheral q-set. If E is the number surviving among them and b the ordinary missing count, exact accounting gives

    b = b_* + E - E_*.                                   (1)

The theorem's comparison graph has E=E_* and b=b_*. Its cap is at most the ordinary complete cap B_(m-2), once m is large, because its attached fixed clique shares only one vertex and its own cap is bounded. Its ordinary cap is large as well: for every surviving ordinary edge, complete paths between its endpoints lose at most the sum of b_* singleton forced-edge counts, which is at most 2b_* times the complete count on one fewer vertex.

Consider any sequence of minimizers. If the largest missing degree in the full graph did not have ratio tending to one, the Hamilton lemma on a subsequence would give cap at least c(n-2)!, contradicting the comparison upper O((m-2)!). Choose a vertex with largest missing degree and remove it. The residual induced graph still has O(n) missing edges and cap no greater than the original. Repeat: after removing j<q vertices, failure of the next largest missing-degree ratio to tend to one gives cap at least c(n-j-2)! with ratio to (m-2)! tending to infinity. Thus we can peel q vertices each with o(n) surviving neighbors in its residual graph. This proves E=o(n) (q fixed), and by (1) b/m<=1/16+o(1), uniformly along every minimizing sequence. It is not necessary to presume that the original graph is connected.

For the remaining proof use M=m-1 and Q_j=1+B_(M-j). Thus the number of ordinary simple paths, including the direct edge, between two distinct prescribed ordinary vertices in K_m is Q_1. The recurrence Q_j=1+(M-j)Q_(j+1) follows by choosing the first internal label. A mandatory boundary edge not equal to the direct endpoint edge contributes Q_2; an internal mandatory edge contributes 2(Q_2-Q_3). The direct endpoint edge contributes one path. All are at most 2Q_2. So in the actual core every distinct ordinary endpoint pair has at least

    Q_1 - 2b Q_2 >= (7/8-o(1))Q_1                       (2)

ordinary paths, since Q_2/Q_1~1/m.

## 3. Peripheral excursions: exact structure and budget

An excursion is an unoriented simple path between DISTINCT ordinary vertices, having at least one internal vertex and all internal vertices peripheral. If a surviving peripheral edge (including attachments) belongs to two distinct excursions, combine each excursion with every ordinary path between its endpoints. The resulting cycles are all distinct, because their excursion is recovered from the cycle, and (2) gives more than Q_1 cycles on that edge. This exceeds the comparison cap. Thus every peripheral edge lies on at most one excursion.

Examine a connected component C of the peripheral induced graph, with k vertices. Its ordinary terminal set consists of vertices with any edge to C. If it has three or more distinct terminals, take any attachment edge to the first, and a simple path inside C to an attachment at each of two others; these yield two distinct excursions on the first attachment edge. So there are at most two terminals. If there are exactly two, each has exactly one attachment edge: two edges at one terminal and one at the other give two excursions on that other edge, since C is connected. The path between the attachment vertices inside C must be unique for the same reason (if they coincide this is the length-zero path). There is exactly one excursion in such a component. If C has zero or one terminal it has no excursion. Consequently the number E_C of peripheral surviving edges in C and its attachments satisfies

    terminal count 0: E_C <= binom(k,2),
    terminal count 1: E_C <= binom(k+1,2),
    terminal count 2: E_C <= binom(k,2)+2.

In particular E_C<=binom(k+1,2)+1 only when k=1 and two terminals; otherwise E_C<=binom(k+1,2). Let the component sizes be k_i and let l count the singleton components with two terminals. Then

    E <= E_* - sum_{i<j} k_i k_j + l.                    (3)

For q>=3, if there are at least two components, the cross sum is at least l(q-1)/2>=l, because each exceptional singleton is incident to q-1 cross pairs, each counted at most twice. If l=0 the cross sum is strictly positive; if q>3 and l>0 the inequality is strict. If q=3 equality is possible only when all three vertices are exceptional singletons: equality forces every cross pair to be counted twice, hence every vertex must be such a singleton. If there is one component, the bound is E<=E_*; equality with no excursion is precisely a clique attached completely to one terminal. A component with two terminals and q>=3 has strict inequality. Thus for q>=3 E<=E_*, and equality outside the asserted type necessarily includes an excursion. For q=2 the same conclusion holds except that E=4=E_*+1 is possible only for two singleton components each with two terminals (two independent degree-two peripheral vertices). This is the exceptional signed comparison below.

## 4. Strict core transfer for E<=E_*

We record a simple dense-graph fact. In an ordinary graph with b<=m/16+o(m) missing edges, any two distinct surviving ordinary edges lie on a common simple cycle. Indeed each pair of vertices has at least m-2-2b common neighbors, allowing us to choose one fresh connector for two edges sharing an endpoint, or two distinct fresh connectors for disjoint edges. These form a 4-cycle or a 6-cycle, respectively. For any surviving ordinary anchor yz and any excursion with endpoints u,v, there is also a cycle containing that anchor and excursion. If {y,z}={u,v}, use the anchor directly; if they share one endpoint, choose one fresh connector joining the other endpoints; otherwise choose two distinct fresh connectors to join the ordinary anchor to the excursion endpoints. The connectors are ordinary and avoid all prescribed ordinary endpoints, so the resulting cycle is simple. These constructions need only the common-neighbor lower bound, not a Hamilton-cycle theorem.

If E<E_*, (1) gives b<b_*. Delete any b_*-b additional ordinary edges and replace the peripheral graph by the attached clique. Its ordinary cap, which is the full cap for large m by (2), is attained at a surviving ordinary anchor. That anchor and one of the additionally deleted edges lie on a cycle of the original core, so at that anchor the original core has strictly more cycles than the modified core. Hence the original graph cannot minimize. If E=E_* but the peripheral graph is not the attached clique, the classification in Section 3 guarantees an excursion. Replace the peripheral part by the attached clique without modifying the core. At a maximal ordinary anchor, a cycle through that excursion makes the original cap strictly higher. This excludes every such case. For the remaining attached clique, the core must minimize its own cap (otherwise replacing it preserves budget and improves the full cap). The pinned A43 theorem yields the precise core types and every attachment vertex is permitted. It remains to rule out the sole E>E_* possibility for q=2.

## 5. Signed marked-sieve comparison for two degree-two hubs

Here q=2, E=4, b=b_*+1. The two peripheral vertices are not adjacent, each joins a pair of distinct ordinary vertices. Let P be the two specified virtual edges between those pairs, as a multiset (the pairs may coincide or lie in F). Let F be the b ordinary deleted edges. Define the signed degree delta(v)=d_F(v)-d_P(v), so sum delta(v)=2(b-2).

First b_*>=2. A reference core is K_m minus a matching of b-1=b_* edges with anchor touching two distinct missing pairs. For b_*>=4 this is the optimal core cap by A43; for b_*=2,3 this reference anchor also maximizes its matching core and the optimal core is no worse. The attached clique adds no cycles on the reference ordinary anchor.

Choose a surviving ordinary anchor yz not equal to a virtual pair, with signed-degree sum sigma=delta(y)+delta(z)>0, such that max_v delta(v)<=sigma. This is possible: a vertex with maximum signed degree >=1 can be joined to a fresh ordinary vertex outside the support of F and P (since 2b+4<m). If b>=6 and the maximum is one, there are at least 2(b-2) positive vertices, of which at least 2b-8 are outside the virtual support. Each such vertex has missing degree one, so two distinct ones can be chosen not joined in F. Choose these instead, yielding sigma=2. Thus for b>=6 we always have sigma>=2. If the maximum is at least two we use the fresh anchor. In either construction the total ordinary missing incidence a on the anchor and total virtual incidence c obey a=sigma+c, 0<=c<=2; in the two-positive choice c=0. The virtual edges are not the anchor, and the fresh choice also ensures this.

For this anchor the cycle count is an exact signed inclusion-exclusion sum. Label the b ordinary negative edges and two positive virtual routes individually. For a subset of labels with DISTINCT endpoint pairs, its unsigned term is the number of complete ordinary cycles through yz containing all those pairs; if two labels have the same pair its term is zero. Its sign is (-1)^(number of negative labels). This follows by projecting an actual cycle through yz to an ordinary simple cycle and expanding, for every other projected edge f, the weight 1-1_(f in F)+mult_P(f). Two virtual routes on the same pair cannot both occur, and a negative label on a pair occupied by a virtual route cannot occur in the same product. No projected 2-cycle is lost because yz is not a virtual pair. The two routes have disjoint internal vertices, so every weighted choice lifts uniquely. For the reference matching use the ordinary negative-label sieve and pad its list by three zero labels.

A single forced boundary label contributes Q_2, a single forced internal label 2(Q_2-Q_3), so the exact difference of singleton sums (old minus reference) is

    sigma (Q_2-2Q_3)+2Q_3 > 0.                          (4)

Indeed the signed label net is b-2, the old signed incidence is sigma, and the reference has net b-1 and incidence two. Both empty terms are Q_1-1. We need to bound only those higher-order terms whose forced forests differ.

Align the b-1 reference negative labels with all but one old negative label, matching as many of the two reference boundary labels to old boundary labels as possible. Mark the three unmatched old labels (one negative, two positive) and any remaining negative label whose boundary/internal status differs. If a>=2, choose the unmatched old negative among the excess boundary labels if any; the number of marked single labels is then at most max(a-2,1)+2=max(a,3). If a=1, at most four marks suffice. Also mark every unordered pair of old negative labels sharing an endpoint. Their number C_2 is at most

    sum_v binom(d_F(v),2)
       <= b(sigma-1) + (1/2) sum_v d_F(v)d_P(v)
       <= b(sigma-1) + 2(sigma+2),                      (5)

using d_F(v)<=sigma+d_P(v), d_P(v)<=2 and sum d_P=4. For b>=6, sigma>=2 so the number C_1 of single marks is at most sigma+2. Any subset avoiding all marks has only negative labels with equal boundary/internal types and pairwise disjoint ordinary edges. In particular the forced boundary edges are on distinct anchor endpoints. The two terms count the same forced path-forest type, hence cancel exactly. Subsets containing a zero reference label have reference contribution zero; otherwise signs of the two terms agree. Thus the absolute difference for a subset of size k is at most U_k=2^k Q_(k+1), not twice this bound. This bound holds also for impossible forced sets and a single full mandatory path: contract the k distinct forced edges, orient each internal block (at most 2^k choices), and count all resulting paths without requiring those blocks, or count at most the one full path. The path count on the contracted graph is at most Q_(k+1).

Put L=b+2=b_*+3 and R_0=M-L. For k>=2 the number of subsets containing a single mark is at most C_1 binom(L-1,k-1), and those containing a marked pair at most C_2 binom(L-2,k-2). The recurrence for Q gives U_(k+1)<=2U_k/R_0 when k<L. Thus the total absolute higher-order error is at most

    [C_1 L + C_2] 4Q_3 / (1-2L/R_0).                  (6)

This follows by bounding the binomial counts by L^(k-1), L^(k-2), respectively, and summing the geometric upper bounds. For b>=6 and sigma>=2, (5) and C_1<=sigma+2 give C_1 L+C_2<=sigma(5L/2+4), so (6) is at most

    sigma Q_3 (10L+16) R_0/(R_0-2L).

Since b_*<=M/16, L<=M/16+3, eventually 14L<=M. For M>=269 under the latter inequality,

    (10L+16)(M-L) < (M-4)(M-3L).                       (7)

To check, 14(10L+16)<=10M+224<11(M-4), while 14(M-3L)>=11M and M-L<=M. Therefore the higher-order error is strictly smaller than sigma(M-4)Q_3, which is at most (4), since Q_2=1+(M-2)Q_3. This proves strict excess of the old anchor over the reference cap, uniformly for the diverging and finite b>=6 cases. For 3<=b<=5 use the fresh signed anchor (sigma>=1); the finite number of possible labels bounds all higher terms by O(Q_3), while (4) has positive coefficient at least one on Q_2. This is strict eventually, uniformly over these bounded supports. Finally b_*=0,1 (b=1,2) choose an anchor with both endpoints fresh outside F and P. When b=1 its signed singleton sum is +2(Q_2-Q_3), compared to zero for the reference empty core. When b=2 its signed singleton sum is zero, compared to -Q_2 for the maximum of the one-edge-deleted core. All higher terms are O(Q_3), again strict. This exhausts the exceptional case and proves the theorem.

## 6. Verification and limitations

The new [Python checker](../sims/multihub_upper_endpoint64.py) verifies the signed cycle expansion against literal path enumeration including repeated virtual pairs and virtual/missing coincidence, compares signed anchors to exact matching caps over seeded supports, checks the directed three-edge switching on finite cycles, and enumerates small peripheral graphs satisfying the excursion condition to check the component classification and equality cases. [Lean](../sims/MultiHubUpperEndpoint64.lean) checks exact singleton, mark-budget, finite geometric-margin and budget inequalities. The exact run passed 600 signed-count comparisons, 750 strict signed-anchor comparisons, 4,704 switching/inverse checks, and exhaustive labelled peripheral enumerations of 128, 4,096, 262,144, and 1,048,576 graphs for (q,terminal labels)=(2,3),(3,3),(4,3),(5,2), respectively. Lean 4.36.0-rc2 accepted all 12 declarations with only propext, Classical.choice and Quot.sound, and no sorry. These computational checks supplement the combinatorial proof; the asymptotic Hamilton lemma, peeling and graph classification are prose. No independent review or external priority assertion is made for this new result. A43's core theorem is a pinned prior author theorem with an independent mathematical ACCEPT, not a new verification here. The macro lemma is now available without invoking either prior anchored-product theorem, but exact two-hub below-endpoint phase comparisons elsewhere still use their own pinned formula dependencies where stated.

Remaining multi-hub directions: the below-endpoint window b_*<0 for q>=3; improving the linear threshold beyond the pinned ordinary matching window; and effective uniform cutoffs. The older two-hub below-endpoint theorem already covers q=2. The original verified P4.3 count stays unchanged.
