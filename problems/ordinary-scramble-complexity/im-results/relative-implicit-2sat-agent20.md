# Relative signature cores and implicit 2-SAT without cut enumeration

Agent 20, 2026-12-04. Partial theorem towards ordinary scramble-number FPT (Connor et al., Question 6.4). Independent review and novelty check pending; no claim to solve unrestricted Q6.4.

## Setting and result

Use the positive integer-capacity, connected nonempty graph setting of [majority-signature cores](majority-signature-agent20.md), with h >= r >= 1, cheap shores S satisfying c(delta S)<r, including empty/full, and upward-closed eligibility E. An orientation P chooses exactly one shore from each complementary pair; it must choose the full shore. Let F be the original sound forced-negative shores, including empty. A live component of G-H, |H|<h, is eligible and meets every forced-positive shore. Its signature is the set of unforced cheap shores containing it. D(H) consists of the distinct inclusion-minimal signatures of live components. Its domain relation is the union of the subcubes defined by those signatures.

A **binary ambient** A is an implication relation on cheap shores, closed under contraposition, including the forced units (negative-to-positive arcs), and preserving every true witness orientation (or every witness in an explicitly specified conditional branch). All its models choose one shore per complementary pair. Its relation, E, and F are given by MSO2 formulas. They are interpreted on the incidence graph with capacities capped at r, or must be invariant under this capping; it preserves cheap cuts and connectivity. Write \mathcal A for its models. The relative relation of a family R of signatures is

    D_A(R) = {P in \mathcal A : some s in R satisfies s subset P}.

Define mu_A to be the minimum size of a set B of original minimal signature types for which D_A(D(H)\B) is closed under coordinatewise ternary majority for every H with |H|<h. The domains and types are not re-minimized when the ambient is strengthened or B removed. In particular mu_A <= mu (the previous absolute majority-core parameter), and it can only decrease under binary strengthening of A, since intersection of majority-closed relations is majority-closed.

For a finite implication relation I, define d(I) as the least j>=0 at which the paths of length <=2^j equal the paths of length <=2^(j+1), counting paths of length zero. This stabilization depth is always finite, but need not be bounded in h+r.

**Theorem.** Directional P(h,r) with a binary ambient A has a uniform algorithm with running time

    f(h+r+t+mu_A+d(A)+d_*+formula sizes) |input|^O(1),

where t is treewidth of the underlying simple graph and d_* is the maximum stabilization depth of the final implication relations constructed below over branches of minimum cores (or the depths for the actual returned minimum core). Neither a cut catalogue nor a vertex-deletion catalogue is constructed. For ordinary P(h,r), t is removed using the high-treewidth YES gate tw>=h. There is no cut/mincut ratio restriction. The parameter d_* is an additional hypothesis for an FPT class, not an asserted universal bound.

The theorem is strictly stronger than the absolute-domain condition: a weighted C4 with a pendant leaf has mu_A=0<mu even though A forces no new unary signs. Moreover an infinite family with no large-class or high-treewidth gate has mu_A=0, d(A)<=2, d_*=0, while mu>=m is unbounded at fixed h=r=3d and the number of cheap splits grows at least as binom(L,3d-1). The latter separation uses additional sound unary filtering as part of A; the C4 example isolates the genuinely non-unary effect.

## 1. Implicit reachability and extensibility

For cheap S,T define R_0(S,T) iff S=T or I(S,T), and recursively R_(j+1)(S,T) iff there exists cheap U with R_j(S,U) and R_j(U,T). These are exactly paths of length <=2^j. Use bounded-treewidth MSO model checking to test equality of successive relations universally over cheap S,T; on equality the relation is the reflexive transitive closure R. This procedure uses a formula-size parameter d(I), not the number of vertices of the implicit implication graph.

A contrapositive-closed implication graph is satisfiable iff there is no S mutually reachable with its complement. For a satisfiable graph, a set L of required literals (possibly specified by an MSO predicate instead of a list) extends to a model iff

    no S,T in L satisfy R(S, complement T).                 (1)

Indeed the union of the reachability closures of L is consistent precisely under (1), by contraposition. A consistent closed set extends to a model: for an unassigned complementary pair, each singleton closure cannot conflict with the already assigned closed set, since contraposition would force its opposite into that set. At least one of the two singleton closures is consistent, since otherwise the pair is a contradictory strongly connected component. Extend greedily. This proves both the criterion and the satisfiability test. In particular the semantic implication relation of a satisfiable ambient is

    D(S,T) iff R(S,T) or R(S,complement S) or R(complement T,T).   (2)

This follows by applying (1) to {S,complement T}; D is reflexive, transitive, contrapositive-closed, and has exactly the original models. In the rest of the proof reject unsatisfiable A first. For a term s denote by U_s its R-closure; feasibility of s is (1).

## 2. Relative majority-image lemma

For a feasible term s and y in \mathcal A, replace the signs of y on the coordinates fixed by U_s by their U_s values, retaining all other signs. Call the resulting assignment x_s(y). It is a model of A containing s: if an implication p->q has p forced by U_s then q is forced; if p is retained from y, q was true in y, and the only possible violation would require complement q in U_s, which by contraposition forces complement p, a contradiction.

For three feasible terms s_1,s_2,s_3, set

    M = (U_1 intersect U_2) union (U_1 intersect U_3)
        union (U_2 intersect U_3).

The set of coordinatewise majority images of triples of A-models respectively satisfying s_1,s_2,s_3 is **exactly** the set of A-models y containing M. Necessity follows from majority preservation by binary clauses and the twice-forced literals. For sufficiency use the three overwrite assignments x_(s_i)(y): on each coordinate at most one overwrite disagrees with y, since two disagreements force the opposite literal into M. Their majority is y.

Consequently non-majority-closure of D_A(R) is equivalent to three distinct feasible terms in R and an A-model y extending M but containing no term in R. Repetition of a term cannot give a violation, because its entire closure would be in M. Such an obstruction persists under deletion of other terms as long as all three are retained.

## 3. Recognizing a persistent obstruction without enumerating cuts

Recall the bounded failure certificate. If H is nonempty, |H|<h, and P fails the residual domain, either P is principal at some a in H (all positive shores contain a), or for each a in H choose a positive cheap shore S_a omitting a. At most r-1 components adjacent to a can meet S_a: each uses a distinct crossing edge occurrence along a path to a. Every component touches H. Thus at most (r-1)|H| components meet all S_a. For each of these still surviving residual representatives choose one additional positive shore missing it. The resulting at most r|H| shores have no common meeting residual component. Conversely such a list proves failure for any model extending it. This argument applies to any residual set of original types. H empty has at most one term and cannot violate majority closure.

Quantify H, three distinct feasible original minimal live components outside B, and define the M predicate by MSO using R and their signatures. A failing y extending M exists iff one of the following tests succeeds:

* a principal orientation at some a in H respects A (universally over arcs), contains M, and every residual representative misses a positive cheap shore containing a;
* a list of at most r(h-1) cheap shores misses every residual representative in the above sense, and the union of that list with M satisfies (1).

The list may include forced positives, and infeasible lists are excluded by (1). Both tests are MSO formulas of parameter-bounded size. Minimality/equivalence of original signature types is expressible by universal quantification over cheap unforced shores. Core representatives are unary labels; ordinary self-reduction extracts witnesses using polynomially many model-checking queries. Branch on deleting one of the three obstruction types. By persistence this finds a core at the first successful budget mu_A using at most 3^mu_A leaves (and a geometric sum for earlier budgets).

## 4. Branch solver without listing pair clauses

For each subset J of B, enable every literal of the terms in J, and call H handled if its original domain contains a type in J. For unhandled H discard all B. The remaining relative domains are majority-closed.

A Boolean relation closed under majority is determined by its unary and binary projections. To see sufficiency, inductively extend a consistent restriction on a coordinate set: on three or more coordinates combine three assignments matching all but distinct one of three coordinates; majority matches the entire restriction. The base is exactly the unary/binary projections, with emptiness tested separately. Conversely every binary clause is majority-closed.

Thus include a forbidden-pair clause for cheap S,T (repetitions allowed) iff there exists unhandled H with no residual component C for which signature(C) union {S,T} is A-extensible. The test uses (1) with that MSO-definable required set. Full/full detects an empty residual relation. Define the final implication relation I_J(S,T) by the disjunction of:

* D(S,T) from (2);
* the unit arc S->T if T=complement S and T is an enabled literal;
* the forbidden-pair test for S,complement T.

This relation is contrapositive-closed. Compute its implicit closure and test complementary SCCs, exactly as in Section 1. If any branch is satisfiable, each handled domain has its enabled term, and every unhandled domain is satisfied by the projection lemma, giving a witness. Conversely a true witness selects J equal to the core terms it satisfies; every unhandled domain has a noncore term satisfied, so all clauses hold. No N^2 pair loop is needed.

All formulas above use MSO2 on the capped incidence graph, of treewidth <=max(t,2). Given the depths, the formula sizes depend only on the stated parameters; doubling to discover the depths and self-reduction remain within the same FPT bound. Standard bounded-treewidth MSO and the ordinary high-treewidth gate give the claimed time. Unlike the prior output-sensitive algorithm, this one does not require bounded cheap-cut/mincut ratio. Unlike general FPT, it is conditional on implicit closure depths.

A useful sound preprocessing is **relative consensus saturation**: add the binary projections of every relative domain to A (without core deletions), using the same universal pair-extension test. This never removes a witness and mu_A cannot increase. Test whether any proposed new implication is not already semantically entailed by (2). If not, stop; otherwise the ambient model set strictly decreases. At a satisfiable fixed point with mu_A=0 all ambient models are witnesses, by the projection lemma. Termination follows from finiteness, not from a uniform bound on the number of rounds or depths. In particular this is not a claim that arbitrary full-binary forcing is complete.

## 5. Genuine relative improvement without new units

Take four cyclic heavy bags of four vertices each, a star of capacity 6 per bag. Index the center and three ports by 0,1,2,3. Connect bags 0-1 and 2-3 by the two unit matching links using indices 0,1; connect 1-2 and 3-0 using indices 2,3. Every core vertex participates in exactly one external link. Attach one unit pendant leaf to the center of bag 0. Put h=r=6.

Cheap cuts cannot split a heavy bag. Nontrivial core cheap splits are interval splits (capacity 4), each with both possible placements of the leaf (cost 4 or 5). There is also the pure leaf split. Initial small-shore F forces all singleton-bag variants negative (size 4 or 5). The only unforced variables are the two adjacent-pair splits, each duplicated by the leaf placement: call them x_0,x_1 and y_0,y_1. Let A impose F and equality of the signs of each pair of variants projecting to the same core cut.

This equality is sound. For h>=r>=2 a singleton pendant leaf cannot be an egg, since its cheap singleton cut would force every egg to meet it. Every egg including the leaf contains its attachment. Projecting each egg by deleting the leaf preserves nonempty connectivity and the hitting lower bound (a hitter of projections hits the originals); a projected cheap separating cut lifts by placing the leaf with the attachment. Thus projected eggs are a witness on the core. The whole egg on the positive side of a variant projects to a whole core egg in its projected shore, so the positive sign is determined by that shore's unique orientation on the core. All four A-models on the two logical bits are allowed, hence no new unary sign is forced on the four unforced variables.

Delete the four centers. Each adjacent pair has a surviving port-port link; the pendant leaf is isolated and dead. The four minimal signatures require both variants of one logical sign, one signature for each of the four adjacent pairs. Their absolute domain is exactly (x_0=x_1) OR (y_0=y_1), with 12 of 16 models. A doubly disagreeing assignment is a majority of three satisfying assignments obtained by flipping distinct individual coordinates. So mu>=1. Every relative domain is a relation on the two independent logical bits; every such relation is majority-closed (any three distinct two-bit vectors have their majority among them). Hence mu_A=0. Underlying treewidth <=2 and no size-six edge-inseparable class. This example does not need to be a YES instance; it demonstrates strictness of the relative criterion for actual graph domains.

## 6. A family with bounded relative depth, unbounded absolute core and large cut catalogue

Fix d>=2, h=r=3d, and m>=1. The core K consists of five cyclic bags of 2d vertices, each a clique of edge capacity r; partition each into left and right groups of d and connect each right group to the next left group by a unit perfect matching. Every core vertex belongs to exactly one external matching edge.

At one fixed core vertex in bag 0 attach m peripheral modules, each by an edge of capacity 2d to its central center z. A module has a central heavy star bag of four vertices z,p_12,p_13,p_23. For each j=1,2,3 attach a branch consisting of a first heavy star of 2d vertices (center y_j, two distinguished ports, fillers) and a tip heavy star of 2d vertices. The central bag joins the first bag by the two capacity-d edges from the two p_ab incident to index j, to distinct ports of the first bag. Its center y_j joins the tip center by capacity 2d. All internal heavy edges have capacity r. Finally attach L unit pendant leaves at the same fixed core vertex.

No cheap cut splits a bag. Without the L leaves, the quotient cut has cost either 0 (empty/full), 2d from two core transitions (one interval against its complementary interval, all modules with bag 0), or 2d from exactly one peripheral tree seam, with core uniform. No mixture or four transitions or two tree seams is cheap. Leaf placements add 1 per leaf on the opposite side to its attachment. Thus for L>=3d-1 at least binom(L,3d-1) nontrivial cheap splits exist (choose these leaves as one shore), and the mincut is 1 if L>0. The r-inseparable classes are precisely the individual bags and singleton leaves, since any two different bags are separated by a cheap split. All have size <h. Underlying core treewidth <=3d-1: the ten groups of size d occur cyclically and the edges are a subgraph of complete joins on consecutive groups with within-group cliques; a decomposition keeps one fixed group and two consecutive groups of the remaining path, bags of size 3d. A peripheral module is a subdivision of K4 on z,p_12,p_13,p_23 with pendant trees, plus a bridge to the core, hence treewidth <=3; leaves do not increase it. No large-class or high-treewidth YES gate applies.

Write pi(S)=S intersect K. The ambient A has arcs S->T for pi(S) subset pi(T), plus units S->complement S whenever |pi(S)|<h. The former are contrapositive-closed and ensure that all chosen core projections pairwise intersect. Conversely pairwise intersection forces these monotone implications. The latter exclude empty and singleton core bags. The ambient includes F. K can be recognized by membership in a triangle of heavy edges (the core cliques have size >=4; peripheral heavy stars have no such triangle), hence the formula is uniform.

To prove soundness, prune the pendant leaves by the preceding argument. All variants of each base cut have the same actual sign (including the trivial projection, whose positive shore contains the base). Contract the core to a root and each remaining heavy bag to a node; the peripheral seams form a tree. Orient each seam edge toward its positive side. Two outgoing edges at a node imply disjoint positive shores, impossible since the whole egg in one positive shore must meet the other. Thus there is a unique sink, with all edges directed toward it. If the sink were peripheral, every egg would meet its bag: an egg avoiding that bag lies wholly in an incident-away subtree, missing the positive shore of the corresponding seam. The bag has size <h, impossible. The sink is the core, and every egg meets K. The positive side of a core split cannot have singleton core projection, since every egg meets K and meets this positive shore, and connectivity forces intersection with that singleton bag even if the egg meets a module attached there. That bag would hit every egg. Finally disjoint positive core projections give disjoint canonical base shores (modules are assigned with the attachment and the positive peripheral sides contain all of K); impossible. Thus all actual signs obey A. This proof includes the case of full core projection; positive leaf-only shores are impossible. The ambient is nonempty, for example choose the side with at least three core bags for every interval split.

In fact every A-model is a true witness. For |H|<3d, each fully destroyed matching seam of the core requires at least d vertex deletions, disjoint across seams. At most two seams are destroyed. A fully deleted bag costs 2d and destroys its two incident seams; the remaining budget is <d, so the other four bags remain connected. Otherwise each residual bag is connected and nonempty, and the residual core is connected or has exactly two interval components. In the connected case spanning all or all but one bag, every positive projection meets it. In the two-component case their bag intervals form a cheap core split. Select the component on the positively oriented interval. All positive core projections intersect that interval, and because they consist of whole bags the surviving component meets each. Enlarge to its G-H component. This supplies a witness for every H. Thus with B empty all relative domains equal \mathcal A, so mu_A=0.

Raw reachability depth d(A)<=2: inclusion arcs compose, and any path can use at most one unit arc since a small projection jumps to its large complement and inclusions cannot decrease size. Compress to at most three arcs. Because every A-model satisfies every domain, the final pair arcs are entailed by A. Starting with semantic relation D from (2), I_empty=D, so d_*=0.

For contrast the absolute mu from the same initial small-shore F is at least m. In module i delete z and its three first centers (four vertices). There are three pair components C_ab consisting of p_ab and its two attached first-bag ports. They are live: any cheap shore containing such a component contains the entire central bag and two first bags, hence has size >=h. The outside component contains K and all other modules. First fillers (if any) have signatures dominated by a pair component that meets their bag, or are dead; tip components are dead because their own tip shore is small. Every peripheral component not already discussed is one of these. To describe the three pair signatures, let A_i be the common literals required by all three, and Q_i,j the unforced variants of the complement of the entire branch j (first bag plus tip), where j is the missing index. A cheap shore distinguishing the pair components must cut one entire branch seam; thus signature(C_ab)=A_i union Q_i,j. Each Q_i,j is nonempty (both sides of the canonical branch split have size >=h) and the Q families are mutually disjoint. The module-positive canonical shore (size 4+12d) belongs to A_i; its opposite is required by the outside component, which therefore cannot dominate any pair term. The pair terms are mutually incomparable and the filler terms cannot dominate them (a filler in branch j also requires its branch-positive shore, absent from all pair terms; or it is dead). Hence the three pair terms are original minimal types.

Their majority literal set is A_i. Extend it in the absolute cube by selecting the positive canonical shore of each entire branch. These choices do not conflict with A_i or F. They defeat all three pair terms, hence also any dominated fillers; the outside component fails the module-positive literal. This is a persistent bad triple. Triples in different modules have distinct types, since the canonical split for one module is required positively by its pair terms and negatively by all others. Any absolute majority core must hit each of the m triples, so mu>=m. This is a separation for the same initial F; it does not assert that the gap survives re-minimizing after the additional sound units. Section 5 establishes the separate non-unary improvement.

## 7. Reproduction and limits

Run python3 sims/relative_signature_agent20.py from the problem directory. The standard-library checker verifies the relative extension criterion, semantic implications, overwrite and majority images, projection characterization, C4 non-unary example, compressed cheap-cut catalogues, disjoint bad triples and bounded closure depth on planted instances, and the core witness property.

Recorded: 33,276 extension tests, 4,278 overwrites, 1,091 triple images, 411 projection tests, 89 unsatisfiable ambient samples; C4 has 12 absolute/4 relative models. Five planted (d,m,L)=(2,1,3),(2,2,2),(2,4,0),(3,2,3),(4,1,2) have 51,78,132,113,94 vertices; 75,75,38,175,71 cheap splits; 3,6,12,6,3 distinct bad types; measured depths 1,1,0,1,1. Core deletion tests 21,700 exhaustive in d=2 and 20,000 sampled across the other examples, all passing for all 11 ambient core orientations. These finite checks illustrate, not replace, the analytic proofs.

The new theorem removes explicit cut enumeration for bounded relative core and implication depths; the remaining question is to bound these depths/cores structurally or find a different implicit solver. No unrestricted FPT result or complete original-problem count increment is claimed.
