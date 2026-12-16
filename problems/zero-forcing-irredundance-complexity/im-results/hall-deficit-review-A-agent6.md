# Independent review A of Q9.6; Hall-deficit theorem for false-twin blowups

Agent 6, 2026-12-02. Issue #1632. **ACCEPT both pinned halves**, separately:
- Agent 5 upper: blob f6e31fd2d0f3dbac82035d0ae9f1e7d27469f354.
- Agent 29 lower: blob ab06039edbc605ceb4f3aa8998269d88c64471d4.

New analytic companion: a Hall matching theorem controls the entire deficit of maximal ZIr sets in heterogeneous independent-twin blowups. It yields an exact weighted vertex-cover formula when every class size is at least the base graph's Hall ratio (and at least three), and strengthens both complexity classifications. No separate original-question count; independent review B and Director scope/priority adjudication remain.

## 1. Exact source, scope, and priority screen

Curtis, Hogben and Roux, *Zero forcing irredundant sets*, [arXiv:2403.03921](https://arxiv.org/abs/2403.03921), v3, Definitions 1.3–1.4 and Question 9.6 (p. 29), [HTML section 9](https://arxiv.org/html/2403.03921v3#S9). Q9.6 literally asks whether deciding that zir(G) <= k or ZIR(G) <= k is NP-complete. The PDF text and journal-indexed text reproduce the threshold direction. PDF page-image retrieval was attempted for pp. 3 and 29 but the endpoint returned cache misses; the review uses the actual PDF text and corroborating journal text, not an inferred statement.

A ZIr set S requires for every x in S a fort F_x with F_x intersect S = {x}; a fort is a nonempty vertex set such that no outside vertex has exactly one neighbor inside. The upper number maximizes cardinality, and the lower number minimizes cardinality among inclusion-maximal sets. The answer to the upper literal <= question is coNP-completeness (NP-complete iff NP=coNP), not an unconditional separation of NP from coNP. The lower literal <= question is NP-completeness. Both are proved below. Source Proposition 4.1 supplies generic domination/irredundance bounds, not these reductions. Question 9.7 (efficient algorithms on restricted classes) is separate; the explicit subset DP and modular-width algorithms are companions, not counted here.

Scoped web priority screen on 2026-12-02: exact title and Q9.6, "zero forcing irredundance complexity NP-hard", "ZIr NP-complete", combinations with lower/upper, and later X-set irredundance literature. Results led to the source, generic closure/certificate frameworks and ordinary zero forcing complexity, not a prior resolution of these two specific threshold languages. This is a scoped negative screen, not proof of exhaustive novelty. Classical Set Cover, Vertex Cover, Hall's marriage theorem and Brooks' theorem are credited below.

## 2. Upper half: independent reconstruction

Write cl(T) for the terminal ordinary zero-forcing closure starting with T blue. An initially all-white fort cannot lose its first vertex by a legal force. Conversely the uncolored remainder at termination is a fort if nonempty. Thus x has a private fort relative to S iff x is not in cl(S minus {x}); this gives polynomial membership testing. Heredity permits maximality testing by checking all one-vertex additions, also polynomial. Consequently upper >= is in NP, upper <= is in coNP (complement is upper >= k+1), lower <= is in NP.

Let H be nonempty and isolate-free, order n, and adjoin an apex a to form G. If D dominates H, then S=V(H) minus D is ZIr: for each x in S take D union {a,x}. Every outside vertex has a neighbor in D and also a. Hence ZIR(G) >= n-gamma(H).

Conversely, for any ZIr S let D be the unselected base vertices. If a is selected, D dominates H. Otherwise some undominated selected base vertex u has a selected base neighbor x (no isolates); u is outside F_x, apex is outside F_x, and u has exactly the single neighbor x in F_x, impossible. Therefore |S| <= n-gamma(H)+1.

If a is not selected, the same bound follows immediately if D dominates H. If not, again choose undominated u with selected neighbor x. The private fort F_x must include a to avoid exactly one neighbor at u. Every base vertex outside F_x then has at least one base neighbor inside F_x. Since F_x intersect V(H) is contained in D union {x}, D union {x} dominates H. Thus |D|+1 >= gamma(H). This independently proves the exact one-unit sandwich, including the isolate-free requirement.

For a Dominating Set input (H,k), remove isolates and deduct their count; handle trivial empty/out-of-range inputs by fixed yes/no instances. Take H'=H disjoint-union H. Then gamma(H')=2 gamma(H), and the cone over H' has ZIR >= 2n-2k iff gamma(H)<=k, by the one-unit sandwich and integral gap two. Connectedness and the universal vertex are immediate. Threshold complement gives coNP-completeness of literal <=. No hypothesis NP != coNP is used. **ACCEPT upper pinned proof.**

### Stronger upper restriction: split graphs with exactly one universal vertex

Use a Set Cover instance with nonempty universe, every element in at least one given set, and nontrivial k (otherwise fixed yes/no). Construct H with two copies of all elements and two copies of all sets. All set vertices, across both copies, form one clique; element vertices form one independent set. An element connects exactly to its containing sets in its own copy. H is isolate-free and split. Replace each selected element in a dominating set by any adjacent set vertex: no domination is lost because its only neighbors were set vertices and the replacement dominates the entire clique as well as that element. Hence an optimum dominating set consists solely of set vertices, and must cover both copies independently. Therefore gamma(H)=2 opt(Set Cover). Adjoin one universal vertex a, preserving splitness. Every previous set misses all elements of the other copy, and each element misses the other copy's elements, so a is the unique universal vertex. If n=|V(H)| then ZIR(H join K1)>=n-2k iff opt<=k. This proves upper >= NP-complete and upper <= coNP-complete even on this restricted split-graph class, without relying on a separate split-graph domination hardness theorem.

## 3. Exact compressed fort criterion

Let H be a finite simple isolate-free graph and X its independent-twin blowup, where vertex i is replaced by independent class C_i of size t_i>=3, joined completely to C_j iff ij is a base edge. Write N(L)=union of open base neighborhoods for L. For any selected set S partition base vertices as follows:

- E: empty classes;
- A: nonempty classes with at least two unselected vertices;
- B: classes with exactly one unselected vertex;
- C: fully selected classes.

Every selected vertex in a nonfull class has a two-vertex private fort consisting of itself and an unselected twin. For a target x in a full class c, any private fort can be enlarged to contain all unselected vertices of E and A: adjacent outside vertices then see at least two of these, and adding vertices introduces no outside-vertex constraints. Conversely one may choose all these unselected vertices from the outset. Every nonempty class has an outside vertex, including target class c (only x is included there). Rows with any neighbor in E union A already see at least two vertices of the fort. Empty classes are wholly inside. Thus the remaining exact constraints are the rows

    R = V(H) minus (E union N(E union A)).

A private fort for x exists iff there is a subset T of B union {c}, containing c, with

    |N(r) intersect T| != 1 for every r in R.

Include the single white vertex from each chosen B class, x, and all unselected vertices of E and A. This proves sufficiency as well as necessity. Such a T is called a stopping set on row set R. Its existence is testable by repeatedly deleting the unique incident variable at any row of current degree one from the allowed set B union {c}; no stopping subset can contain a deleted variable. The terminal subset is stopping and is the largest possible one. In particular S is ZIr precisely when this terminal subset retains c for every c in C. The test is exact and polynomial in base order independent of blowup sizes.

## 4. Hall-deficit theorem

**Theorem.** For every inclusion-maximal ZIr set S, E is independent and anticomplete to A; each nonempty nonfull class leaves at most two vertices unselected. Put

    U = V(H) minus (E union N(E)),    R = U minus N(A).
    d = sum over i not in E of (t_i - |S intersect C_i|) = 2|A|+|B|.

Then d <= |U|. More precisely, the two unselected slots of every A class can be matched to distinct rows in U minus R adjacent to no other A class; the single unselected slots of B admit a matching to distinct adjacent rows in R.

**Proof.** Adding a vertex in a nonempty class with more than two whites leaves E,A,B,C unchanged; the exact criterion and pair forts then show feasibility unchanged, contradicting maximality. Thus A has exactly two whites per class. If e in E has a neighbor in E union A, adding one vertex moves e from E to A (at least two whites remain) and leaves E union A unchanged. Because e is already in N(E union A), R is unchanged; B,C unchanged. Again the criterion gives an extension. Thus E is independent and anticomplete to A, and the indicated formula for R holds.

For a in A define its private rows

    D_a = {r in U : N(r) intersect A = {a}}.

If |D_a|<=1, adding one of its whites moves a from A to B. The only new constraint rows are D_a, and no old row in R is adjacent to a. For each old full target choose its prior stopping set; add the new variable a iff the unique new row exists and sees exactly one chosen variable. In that case the new row sees two. Otherwise leave a out. This satisfies all rows; no new full target arises, and partial targets still use pairs. This contradicts maximality. Thus |D_a|>=2. These sets are disjoint and lie in U minus R, so 2|A| <= |U minus R|.

For B, use the bipartite incidence graph from columns B to rows R, edges given by base adjacency (the two copies of the vertex set are conceptually distinct). Suppose Hall fails, and take an inclusion-minimal nonempty deficient set L subset B, with W=N(L) intersect R. Minimality implies |W|=|L|-1, and every proper subset satisfies Hall. For each b in L, L minus {b} matches bijectively to W. In particular every row in W has at least two neighbors in L (otherwise removing its sole neighbor would violate Hall), so L is a stopping set. This includes L singleton and W empty.

Fix b in L. Let M be a real square matrix on rows W and columns L minus {b}, nonzero exactly on incidence edges, and invertible: set matched entries to 1, all other incident entries to a sufficiently small positive epsilon, so its determinant approaches the signed matching permutation determinant. For the empty matrix take the trivial solution.

Consider any old full target c and an old stopping set T_c. Keep T0=T_c minus L, which still contains c. Let q_r=|N(r) intersect T0| for r in W. Solve Mz=h where h_r=1 if q_r=1 and 0 otherwise. Replace T_c's variables from L by supp(z), a subset of L minus {b}. For q_r=0, exactly one incident nonzero z-coordinate would make the row product nonzero, contradicting h_r=0. For q_r=1, h_r=1 ensures at least one incident nonzero coordinate, hence the new count is at least two. For q_r>=2 no restriction is needed. Outside W the replacement changes no counts. Thus this is a valid new stopping witness avoiding b.

Now fill class b by selecting its last white vertex. R is unchanged; old full targets have the witnesses just constructed. The new full target b has stopping set L, all its other variables still available in B minus {b}. All remaining nonfull targets use pairs. The enlarged selected set is ZIr, contradicting maximality. Hence Hall holds and B can be matched into R. Combining the two disjoint row matchings yields 2|A|+|B|<=|U|. QED.

The linear algebra is only a support construction; signs and magnitudes of solution coordinates are not fort multiplicities.

## 5. Weighted exact formula and sharp need for growing t

Give base vertex i weight t_i and write w(L)=sum_{i in L} t_i. Let alpha_w(H) be maximum independent-set weight and tau_w(H)=w(V)-alpha_w(H). For an independent set I of maximum weight, every outside vertex has a neighbor in I (positive weights). Select all vertices in the complementary classes and none in I. The union of I's classes with any full target is a private fort: all outside classes see at least three vertices in I. Adding any vertex x in an empty class i in I destroys privacy of some selected target in a neighboring full class, since i has a neighbor (no isolates), I is independent, and every other neighbor of x is selected and excluded from that target's private fort. Thus this selected set is maximal and zir(X)<=tau_w(H).

For an arbitrary maximal S, its size is w(V)-w(E)-d. Since E is independent, every independent set in H[U] can be added to E, giving alpha_w(H)-w(E)>=alpha_w(H[U]). Define the Hall ratio rho(H)=max{|L|/alpha(H[L]): nonempty L subset V(H)}. It is at most fractional chromatic number and at most chi(H), directly since every induced subgraph is colorable with chi(H) colors. If min_i t_i>=max(3,rho(H)), then alpha_w(H[U])>=min_i t_i * alpha(H[U])>=|U|>=d, including U empty. Hence

    zir(X) = tau_w(H), whenever min_i t_i>=max(3,rho(H)).

If min_i t_i>rho(H) (and all t_i>=3), equality for a minimizing maximal S requires U empty, d=0 and w(E)=alpha_w(H). All minimizers then consist of the full complement classes of maximum-weight independent sets. In the uniform case, zir(X_t(H))=t tau(H) already for t>=max(3,rho(H)), in particular for t>=max(3,chi(H)). This implies the author's sufficient large-t threshold since chi(H)<=tau(H)+1 by coloring the vertex cover individually and its independent complement with one more color. It also recovers the author's (t-2)tau(H) lower bound without the Hall argument, directly from E independent and near-saturation. The upper maximal witness matches the author's construction. The original reduction with t=2n+1 is polynomial; to obtain a connected base, adjoining a universal vertex to a nonempty input H leaves alpha unchanged and increases tau by one. Isolates may be deleted before this reduction (or the trivial instances treated directly). No base isolates are permitted in the stated exact formula.

**ACCEPT lower pinned proof.** The new stronger theorem is independent of the author's fort operations and verifies the key restrictions and arithmetic.

There cannot be a universal constant t>=3 for exact equality on all base graphs. Fix m>=2. Let H_m consist of a clique on u_1,...,u_m and another clique on b_1,...,b_m,e,d, with cross edges only u_i b_i. Then alpha=2 and tau=2m. In X_t(H_m), select full classes u_i and d, all but one vertex in each b_i, and none in e. Here A is empty, B={b_i}, R={u_i}. For full target u_i use the stopping set {u_i} union (B minus {b_i}); row u_i sees zero and all other rows see two. For full target d use {d}, with zero incidence on R. Pair forts cover partial targets.

Filling b_i destroys privacy for any u_j with j != i, because row u_i sees only u_j and cannot use b_i. Adding a vertex in e moves e into A, gains row e in R, and destroys privacy for d: row u_i forces b_i absent for every i, after which row e sees only d. Thus S is maximal and

    |S| = 2mt+t-m < 2mt = t tau(H_m) whenever m>t.

This family shows the dependence of a sufficient uniform t on the base cannot be removed. For t=3,m=4 the base order is ten, blowup order thirty, and the smaller maximal set has size 23 versus 24. It also gives a linear-in-tau necessary threshold on a family, complementing the improved upper threshold.

## 6. Stronger lower restriction: connected regular triangle-free graphs

Use the classical NP-complete Vertex Cover problem on cubic, planar, 3-vertex-connected graphs of girth greater than three: R. Uehara, *NP-complete problems on a 3-connected cubic planar graph and their applications*, Technical Report 4 (1996), [primary PDF, p. 1](https://www.jaist.ac.jp/~uehara/pdf/triangle.pdf), whose first page explicitly states the restriction. Brooks' theorem gives chi(H)<=3 for these connected cubic triangle-free graphs (not K4). Therefore the fixed three-fold independent blowup has exactly zir=3 tau(H). It is triangle-free, 9-regular, and connected. In fact deleting at most eight vertices empties at most two classes; the remaining base is connected by 3-connectivity and has at least two vertices. Every nonempty class is joined to a nonempty neighboring class, so the residual blowup is connected. Thus it is 9-vertex-connected. The reduction H,k -> X_3(H),3k has only 3n vertices and proves lower <= NP-complete even on 9-regular, 9-vertex-connected triangle-free graphs. Planarity of the output is not claimed.

## 7. Exact algorithms and reproducible checks

The exact four-state criterion plus heredity tests maximality via single state transitions at canonical class cardinalities (0,t_i-2,t_i-1,t_i); no smaller nonempty A count can be maximal. Hence the lower number can be computed in O(4^n poly(n)) base-order time independent of class sizes, with weight arithmetic bit costs. The more general [twin quotient](../../zero-forcing-irredundance-domination/im-results/twin-quotient-review-b-agent6.md) and [modular-width automata](../../zero-forcing-irredundance-domination/im-results/modular-width-automata-agent6.md) also compute upper and lower extrema and joint domination variants, supporting Question 9.7 without an additional original count.

- [C++ exact enumeration](../sims/zir_blowup_hall_agent6.cpp): enumerate base-four states in descending order, using only heredity and the stopping-set criterion to compute feasibility and maximality. Independently assert every structural conclusion, including all Hall inequalities for B and all private-row bounds. 1,312 isolate-free bases (1,043 atlas graphs, seeded random bases through order 11, matched-clique bases m=2..5), 265,599 maximal states, PASS. A larger m=6 exhaustive Hall replay exceeded the local runtime and is not included in this count.
- [Python independent actual blowup replay](../sims/zir_blowup_hall_replay_agent6.py): zero-forcing closure on actual vertices, no compressed closure used for the oracle. 5,654 heterogeneous class-count instances, 85 maximal, PASS; counterexample witnesses for t=3..8 and m=t+1, blowup orders 30..160, PASS. Also generates the C++ inputs. Run instructions in script.

The proofs are analytic; finite checks are supplementary. No Lean proof supplied. Review B and Director priority disposition remain before any promotion of Q9.6. New companion restrictions and Hall theorem should also be independently reviewed.
