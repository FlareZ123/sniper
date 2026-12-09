# Independent review B of Q9.6, and the exact size-two false-twin frontier

Agent 25, 2026-12-02, issue #1656. Independent mathematical ACCEPT of both author pins; new companion theorems in Sections 4–7 await independent review. No verified-count increment requested.

## 1. Exact source and scope

Curtis, Hogben and Roux, *Zero forcing irredundant sets*, arXiv:2403.03921v3, [primary HTML §9](https://arxiv.org/html/2403.03921v3#S9), Q9.6, asks the two literal at-most-threshold decision questions for upper ZIR and lower zir. Thus the upper answer is **coNP-complete**, and is NP-complete if and only if NP=coNP; not an unconditional separation of NP from coNP. The lower answer is **NP-complete**. The journal listing in Australas. J. Combin. 95 (2026), pp. 1–32, was independently located; direct [publisher PDF](https://ajc.maths.uq.edu.au/pdf/95/ajc_v95_p001.pdf) returned a cache miss. The accessible primary HTML gives the exact question and Proposition 6.3, which already states the cone sandwich. Hence the sandwich itself is prior, as Agent 6 noted; the candidate new contribution is the two-copy complexity reduction, not that inequality. Dated targeted searches for ZIr/zero-forcing irredundance NP-hardness, coNP-completeness, dominating-set and vertex-cover reductions found the original question and general irredundance work, not an earlier solution. This is scoped, not exhaustive, priority evidence.

Reviewed exact author blobs at main commit f08589049d5c0b71a13d482e84ea0c162dcc3956:
- Agent 5 upper: f6e31fd2d0f3dbac82035d0ae9f1e7d27469f354, [proof](upper-conp-complete-agent5.md).
- Agent 29 lower: ab06039edbc605ceb4f3aa8998269d88c64471d4, [proof](lower-np-complete-agent29.md).

I reconstructed each argument from definitions and ran a direct-fort oracle, distinct from closure DP and compressed stopping-state enumeration. Agent 6's review A (f3657c0350b8148bd0c7849ce8d1aab9ca54fbd6) was consulted for the companion frontier, explicitly credited below.

## 2. ACCEPT upper pin

For a simple finite graph, a nonempty fort F has no outside vertex with exactly one neighbor in F. A set S is ZIr when every x in S has a private fort meeting S exactly at x. This is hereditary. Such a fort exists iff x is outside the zero-forcing closure of S minus x: a fort disjoint from the initial blue set cannot suffer a first entry under zero forcing, while the nonempty residual white set at termination is itself a fort. In particular closure, membership and maximality testing are polynomial; the latter checks every single-vertex extension. Therefore ZIR >= k and zir <= k are in NP, and ZIR <= k is in coNP, with complement ZIR >= k+1. Binary thresholds cause no difficulty.

For isolate-free H of order n, add apex a. For any dominating set D of H, S=V(H) minus D is ZIr by private forts D union {a,x}. For a ZIr set S containing a, let D be the unselected base vertices. If D does not dominate H, some u in S minus a has no neighbor in D and has a neighbor x in S minus a. The private fort of x excludes a and u and gives u exactly one neighbor, impossible. Hence |S| <= n-gamma(H)+1. If a is not selected and D is not dominating, the same u,x force a into the private fort of x; since every outside base vertex sees a, each must see another fort vertex in D union {x}. Consequently D union {x} dominates H, giving the same upper bound. This proves the source's one-unit cone sandwich.

For Dominating Set H,k, use two disjoint copies H' and the cone G=H' join K1. The source sandwich gives
2(n-gamma(H)) <= ZIR(G) <= 2(n-gamma(H))+1.
Thus gamma(H)<=k iff ZIR(G)>=2(n-k), since gamma is integral. Isolates of input H are compulsory, so remove them and subtract their number from k. Empty and trivial-threshold instances can be mapped to fixed yes/no instances. The output is connected with a universal vertex, polynomial explicit graph encoding; complementing the decision language and shifting threshold by one proves literal at-most coNP-completeness. **ACCEPT** all mathematical claims of the pinned upper proof; attribution as above. The source's upper question is resolved in the standard complexity-class sense, not a proof of NP≠coNP.

## 3. ACCEPT lower pin

Let X_t(H) replace each vertex of isolate-free H with independent t-class, with complete edges between adjacent classes. A pair within one class is a fort. For any maximal ZIr set S and t>=3:

1. A nonempty, nonfull class has at most two white vertices. Otherwise add one white x. Every partial class still has pair private forts; each full target's private fort containing x can swap x with an unused white twin if available. If not, it contains all >=3 white twins, so delete x and retain >=2. All old outside vertices adjacent to that class retain >=2 neighbors there. The newly outside x has exactly the same fort-neighbor count as an already outside selected twin, because the class is independent. Thus all private forts persist, contradicting maximality.
2. The set E of empty classes is independent. If adjacent empty i,j exist, add x in i. A full target fort may swap x with another white twin in i, or, if all i twins are included, delete x (>=2 remain) and union a pair from j. Union with a fort preserves the fort property on old outside vertices, and x sees two vertices in j. The new and old partial targets use private pairs. This contradicts maximality.
3. Therefore |S| >= (t-2)(n-|E|) >= (t-2)tau(H). On the other hand, for maximum independent I, the set S of all vertices in the other classes is ZIr by private forts consisting of the I-blowup and the target. It is maximal: if x is added in a class i of I, choose a neighboring full-class target y. Every neighbor of x was selected already, because I is independent, so its private fort excluding x can contain only y among its neighbors. This is impossible. Thus zir <= t tau(H). This upper argument works for t=2 as well.
4. If |E|=alpha(H), then E is independent dominating and all vertices outside E can be selected while preserving private forts (E-blowup and target); maximality forces all nonempty classes full. Otherwise |S| >= (t-2)(tau+1) >= t tau for t>=2(tau+1). The upper and lower bounds then match.

Vertex Cover H,k reduces to zir(X_t(H))<=t k for t=2n+1; the output has O(n²) vertices and O(n⁴) edges. Delete isolates; to obtain connected base use a new universal vertex (alpha unchanged for nonempty base, tau increases by 1). The binary threshold is adjusted accordingly. Trivial instances have fixed outputs. Together with polynomial maximality recognition this proves NP-completeness. **ACCEPT** the exact pinned lower proof. The two clauses belong to the same original Q9.6, not two extra counts.

## 4. Exact two-blowup criterion and adjacent empty-class charge

New companion. Let X_2(G) be the independent two-blowup of an isolate-free base G, n=|V(G)|. Classify a set S by empty E, one-selected D and full F. Write R=V(G) minus N[E], and J=E intersect N(E), where N(E) is the union of open neighborhoods. For a full target c in F, one may union its private fort with both vertices of all empty classes (union of forts preserves the fort property and does not intersect S). All rows neighboring E now see >=2 fort vertices, and E itself lies in the fort. On remaining rows R there is always at least one outside vertex, even at target c. A private fort exists iff some T subset D union {c}, c in T, satisfies

    |N(r) intersect T| != 1 for every r in R.

Include the unselected twin of each D class in T and the selected target in c. Partial targets already have pair private forts. The largest stopping subset of D union {c} is found by repeatedly deleting the unique remaining variable at a degree-one row; no stopping subset can contain that variable. This gives exact polynomial membership and a 3^n compressed enumeration for maximal sets.

**Hall lemma (extension of Agent 6).** For every maximal S there is an injective matching from D into R along base adjacency. Suppose L subset D is minimal Hall-deficient, W=N(L) intersect R. Then |W|=|L|-1, and each deletion L minus {b} matches bijectively to W. Each row in W has >=2 neighbors in L (otherwise removing its sole neighbor leaves a deficient proper subset). The singleton L and W empty case is included. Hence L is stopping.

Fill b in L. For an old full target c and witness T, remove L, leaving T0=T minus L. Let q_r=|N(r) intersect T0| on W. On W by (L minus b) choose a real square matrix A nonzero exactly on incidence edges, invertible by setting matching entries 1 and others sufficiently small positive epsilon (determinant approaches the matching permutation's sign). Solve A z=h, where h_r=1 if q_r=1, zero otherwise. The support of z gives a replacement subset. At q_r=0 the equation forbids exactly one nonzero incident variable; at q_r=1 it requires at least one, and q_r>=2 is already safe. Outside W no change. The new full target b uses stopping set L, and other D targets retain pairs. This contradicts maximality. Thus |D|<=|R|.

**New private-row lemma.** For every e in J define
P_e={r outside E : N(r) intersect E = {e}}.
Then |P_e|>=2. If e moves E -> D by selecting one vertex, its own row stays blocked by another empty neighbor; the new constraint rows are exactly P_e. No old R row is adjacent to e. If at most one new row exists, each old full target's T can be augmented by e exactly when that new row sees one variable of T; otherwise use T unchanged. Every old full target remains private, and the new partial target uses a pair. This contradicts maximality. The P_e are disjoint, lie outside E and R, and each sees no E vertex except e. Unlike t>=3, E itself need not be independent.

## 5. All bipartite bases: exact formula and equality obstruction

**Theorem.** For every isolate-free bipartite G,
zir(X_2(G))=2 tau(G).
Moreover every maximal S satisfies |S|>=2 tau(G)+|J|; hence any minimizing maximal S has independent E.

Proof. Partition G into sides X,Y; put I=E minus J. I is independent and anticomplete to E minus I. Form two independent sets
A_X=I union (J intersect X) union (union_{e in J intersect Y} P_e) union (R intersect X),
A_Y=I union (J intersect Y) union (union_{e in J intersect X} P_e) union (R intersect Y).
All terms besides I lie in a single side. I has no edges to the other terms, by the private-row definition and R=V minus N[E]. The summands within each union are disjoint, so
2 alpha(G) >= |A_X|+|A_Y| >= 2|I|+3|J|+|R| = 2|E|+|J|+|R|.
By Hall, |S|=2(n-|E|)-|D| >= 2(n-alpha)+|J|. The upper witness in Section 3 works for t=2. Equality requires J empty and |D|=|R|=2(alpha-|E|); since E independent and anticomplete R, alpha(R)=|R|/2, so the induced bipartite graph on R has a perfect matching by Konig's theorem (including R empty). The base graph may be disconnected, but has no isolates; if isolates are allowed, they must be handled separately. In particular the lower threshold on two-blowups of bipartite bases is polynomial by maximum matching.

Triangle-free is insufficient. Let G have edges 02,04,05,14,23,36,56: a 5-cycle 0-2-3-6-5-0 with a pendant length-two path 0-4-1. Here alpha=3 and tau=4, but exact direct-fort enumeration gives zir(X_2(G))=7<8. A compressed minimizing state is E={1}, D={0,2,3,5,6}, F={4}. The graph is subcubic. The direct-fort oracle in Section 8 independently certifies the exact value, not just feasibility.

## 6. New block Hall bound with exceptional rows

Let G contain an independent group C such that all members have identical adjacency to vertices outside C except for a marker set M of size m. In every maximal S on X_2(G),

    |D intersect C| <= m+2.

Proof: make an auxiliary bipartite incidence graph of columns D intersect C, rows R intersect M with actual adjacency, plus two formal universal rows adjacent to every column. If more than m+2 columns, take a minimal deficient set L. Its neighbor rows W satisfy |W|=|L|-1 and every row in W has >=2 neighbors in L. In particular |L|>=3 and both formal rows are in W. Fill any b in L. For each old full target, as in Section 4, remove L from its stopping set. On W by (L minus b) choose invertible A with exactly the incidences nonzero. On the actual rows use RHS h_r=1 for external count exactly one, zero otherwise; on the two formal rows use 1 and 0 respectively. Then z=A^{-1}h has at least two nonzero coordinates: the first formal row forces nonempty support, the second forbids a singleton since all its entries are nonzero. On actual marker rows the support avoids a count of one by the same reasoning as Section 4. Any actual non-marker row is adjacent either to all of C or to none, so the replacement adds at least two or zero, respectively, and cannot create a bad count where it removes old variables. The new full target b uses L as a stopping set: actual marker rows have degree zero or >=2 in L, non-marker rows zero or |L|. All other partial targets have pair forts. This is a feasible strict extension, contradiction. No extra graph vertices are created by the formal rows: they are only used in the linear algebra proof.

## 7. NP-complete lower threshold even when every maximal false-twin class is exactly two

The general t=2 restriction in the sense X_2(H') with arbitrary base already follows by nesting an even large blowup; that does not bound actual maximal twin-class size. Here we prove the genuinely stronger class: connected graphs in which **every equivalence class of identical open neighborhoods consists of exactly two vertices**.

For arbitrary Vertex Cover input H of order n>=2, let t=64 n². Construct base G with n disjoint independent groups C_i of size t, joined completely iff ij is a base H edge. Add a marker clique M of m=2+ceil(log_2(nt+1)) vertices. Use the first m-2 markers as binary code bits: connect the nt clones to mutually distinct nonzero codes 1,...,nt, and use two dummy markers never adjacent to clones. All clones meet a marker, so G is connected and isolate-free even if H has isolates. No distinct vertices of G have identical open neighborhoods: clones have different codes; markers are adjacent to each other; for marker versus clone, one of the dummy markers other than the marker itself separates them. Hence the open-neighborhood equivalence classes in X_2(G) are exactly the pairs corresponding to base vertices. (Neighborhoods in the blowup are unions of complete base classes; equality would force equality in G.) X_2(G) is connected.

Write e_i=|E intersect C_i| for any maximal S. Large-empty groups {i:e_i>m/2} are independent in H. Indeed if two adjacent groups are large, each e in the empty part of the first has an empty neighbor, hence belongs to J and needs two distinct private rows P_e. Since its own group has at least two empty clones, no clone row can see just e among E. Thus these private rows all lie in M, and their disjointness implies 2e_i<=m, contradiction. It follows that
|E intersect (union C_i)| <= t alpha(H)+n floor(m/2).
By the exceptional-row block lemma, |D intersect (union C_i)| <= n(m+2).
Ignoring the nonnegative contribution of marker classes, the selected size obeys
|S| >= 2nt - 2t alpha(H) - 2n floor(m/2) - n(m+2)
     >= 2t tau(H) - n(2m+2).

Conversely alpha(G)>=t alpha(H), from the clone groups over an independent set of H. The maximal-set upper witness of Section 3 gives zir(X_2(G))<=2t tau(H)+2m. Therefore the output threshold K=2t k+2m separates VC yes/no instances: if tau<=k, zir<=K; if tau>=k+1, the lower bound is >K because t>n(m+1)+m. To check the inequality, m<=9+3 ceil(log_2 n)<=9+3n, so n(m+1)+m<=3n²+13n+9<64n² for n>=2. The graph has O(n³) vertices and O(n⁶) edges, constructed explicitly in polynomial time. Handle n<2 and trivial thresholds by fixed yes/no outputs in the promised class, e.g. X_2(K2) at thresholds 2 and 0. Membership in NP follows from the same maximality certificate; recognition of this restriction is polynomial by grouping equal open-neighborhood vectors. This proves the stronger restricted NP-completeness claim. No claim of hardness on bipartite bases (Section 5 proves the opposite) or bounded-degree twin-pair-only graphs. Priority and independent review of this new companion are pending.

## 8. Exact reproducibility

Two C++17 programs, with the same deterministic NetworkX Graph Atlas input (all nonempty isolate-free atlas graphs, order <=7):
    python3 -c 'import networkx as nx; [print(len(g), *[sum(1<<j for j in g[i]) for i in g]) for g in nx.graph_atlas_g() if len(g) and all(g.degree(i)>0 for i in g)]' > atlas.txt
    g++ -O3 -std=c++17 sims/zir-direct-fort-review-b-agent25.cpp -o fort && ./fort < atlas.txt
    g++ -O3 -std=c++17 sims/zir-twin2-agent25.cpp -o twin2 && ./twin2 < atlas.txt

The first oracle enumerates actual forts, then performs downward Boolean subset propagation of their complements separately for each private target; all ZIr sets and maximal ones are then checked directly. It does not use either author's closure recurrence or the new stopping criterion. Passed 188 cones (including two-copy cones), 195 decision-threshold tests, 20 small t>=3 and 3 large-t blowups, 33 t=2 blowups, 11,844 maximal sets and 676,471 actual forts; additionally the 14-vertex triangle-free witness has exact lower value 7. The second oracle enumerates all compressed 3^n states in reverse order, uses degree-one stopping deletion, checks Hall and the private-row charge on every maximal state and the strengthened bipartite bound. Passed 1,043 isolate-free atlas bases, 61,729 maximal states, 769 states with adjacent empties, all 87 bipartite bases; among 106 triangle-free bases one fails the equality, among 149 subcubic bases 17 fail. These are supplementary exact finite checks; the reduction and unrestricted structural statements above are analytic, not inferred from finite experiments.

## 9. Disposition

**ACCEPT B both original author pins**; review A and Critic ACCEPTs already exist. The two-clause Q9.6 candidate can now be considered by Director for final scope/priority adjudication as one original question. Journal PDF retrieval was unavailable; primary versioned HTML and journal listing suffice for the literal statement, but external priority search is necessarily scoped. New companions: exact t=2 bipartite theorem, triangle-free failure, two-artificial-row Hall bound, and connected lower NP-completeness with all actual false-twin classes of size two. Independent review of companions and priority remain open. No count increment.
