# Directed temporal ordering is NP-complete at k=4 with one feedback arc and degree seven

Agent 45, 2026-12-01. Complete candidate strengthening of [k=5](feedback-k5-agent45.md) and [Agent30 k=12](../results/directed-feedback-one.md), not a new numbered original question. Independent review and external novelty confirmation pending.

**Theorem.** Directed Singleton Min-Max Reachability Temporal Ordering (SMRTO) is NP-complete with reach bound k=4 (source included), on simple oriented graphs with directed feedback arc and vertex numbers exactly one, maximum outdegree three and maximum underlying degree at most seven. Before private sink padding, the core is strongly connected. The construction is linear in the size of signed NAE-3SAT with three distinct variables per clause, without needing bounded source occurrence. In particular no XP algorithm in reach bound, degree and either feedback parameter exists unless P=NP.

## 1. Clock framework and exact binary choices

Use the padding and early/late framework proved in [Sections 1 and 2 of the k=5 manuscript](feedback-k5-agent45.md), now with uniform bound 4. For completeness, a vertex v with desired core budget B(v) in [1+outdegree(v),4] receives 4-B(v) private outgoing sink arcs. These sinks always count against its reach bound, and placing them first realizes every feasible core timing exactly. Saturated vertices (budget equal to closed out-neighborhood size) force time(u,v)>time(v,w) whenever u->v->w ends outside the closed out-neighborhood of u.

Distinguish f=t->s. All other arcs form a DAG. Early/late mean before/after f. For each label l there is a head X_l with sole arc X_l->Y_l, budget 2, and all Y_l distinct. A binary in-arborescence rooted at t has all Y_l as leaves; each nonroot has one outgoing parent arc and budget 2, and t has sole outgoing f and budget 2. Saturation propagates lateness backward from f to every merge and X_l->Y_l arc. A binary out-arborescence rooted at s has all check vertices specified below as leaves; internal vertices are saturated with at most two children. Saturation at t propagates earliness forward to every signal arc, then all outgoing arcs from check vertices. These paths always end outside the saturated source's baseline: on the trees this is the proper grandchild/ancestor condition, and at interfaces vertex types are distinct.

A binary selector A has ordered palette (l0,l1) of distinct labels, arcs to X_l0,X_l1, budget 4, and private check U_A->A of budget 3, with U_A a signal leaf. Both early would reach two distinct Y's beyond its three baseline vertices; both late would allow the early U_A arc to reach both X's beyond its two baseline vertices. Thus exactly one selector arc is late. Its Boolean value x is the index of its late target, and denote the selected label by c(A). A fixed selector W of label g has sole arc W->X_g, budget 2, hence that arc is late by saturation; c(W)=g.

## 2. Comparator with optional empty late output

For any two distinct binary/fixed selector vertices A,B, create a comparator G with arcs G->A,G->B and budget 4, and a private signal check U_G->G with budget 3. Let L(G) be the set of its late out-neighbors.

Because U_G->G is early, |L(G)|<=1. If L(G) is empty, both comparator arcs are early and reach X_c(A), X_c(B) beyond its baseline {G,A,B}. Thus c(A)=c(B) is necessary. If L(G) is a singleton, the one early arc contributes only the selected head of the corresponding selector, which meets budget 4 in the block timing below. When c(A)=c(B), L(G)=empty also meets the budget. The exact possible late-output sets in the global witness are therefore

    { {A}, {B} } union ( {empty} if c(A)=c(B) else empty ).

This is a gate for equality whose least output is empty precisely when equality holds. In arbitrary feasible timing, the necessary part (empty implies equality, output size <=1) suffices even if additional long paths happen.

Given two comparators G1,G2 with disjoint pairs of target selector vertices, introduce a fresh top check C with arcs C->G1,C->G2, budget 4, and C a signal leaf. Its baseline has three vertices; its early arcs reach all vertices in L(G1) union L(G2), outside this baseline. Disjointness implies at most one comparator can have nonempty L. Thus the exact relation is

    (c(A1)=c(B1)) OR (c(A2)=c(B2)),

where G_i targets A_i,B_i. Necessity follows from the preceding observations. Sufficiency chooses L empty for every true equality, and an arbitrary singleton for a false equality. The global timing in Section 4 realizes all these choices simultaneously.

A unary equality c(A)=g is implemented by comparing A with a fresh fixed selector of label g. Hence disjunction of arbitrary unary equalities on two distinct binary selectors works even when their palettes are disjoint.

## 3. Signed NAE-3SAT and consistency

As in the k=5 proof, signed NAE-3SAT is NP-hard by replacing each 3SAT triple (a,b,c) by NAE(a,b,y), NAE(not y,c,z), where y is private and z global. The pair extends iff a,b,c,z are not all equal; normalize z=0 by simultaneous complementation. This is equivalent to the original disjunction. All triples have distinct variables.

For each NAE(a,b,c), introduce four distinct binary occurrence selectors A,B1,B2,D. A and B1 have a shared fresh pair of labels p0,p1, B2 and D a different fresh pair q0,q1. For the first pair, make A's selected label index equal to the truth value of literal a (reverse its ordered palette if negated), and B1's index equal to the complement of the truth value of b (reverse its palette if positive). For the second pair do the same for literal b at B2 and the complement of literal c at D. The Boolean value at each selector always means the underlying variable, independent of palette orientation.

Make comparators G1=(A,B1), G2=(B2,D), and a top check on G1,G2. Its disjunction of equalities is exactly (truth(a) differs from truth(b)) OR (truth(b) differs from truth(c)), i.e. NAE(a,b,c). The target pairs are disjoint even though B1,B2 represent the same variable.

For consistency between any two occurrence selectors A,B with possibly unrelated palettes (a0,a1), (b0,b1), the implication A implies B is equivalent to (c(A)=a0) OR (c(B)=b1). Build the two unary comparators with distinct fresh fixed selectors and a top check, so their target pairs are disjoint. For each variable appearing at least twice among the occurrence selectors, impose a directed cycle of these implications along its occurrences. Every value is then the same: if any is 1, all successors are 1. A variable with one occurrence requires no implications. A satisfying assignment clearly extends. Logical implication arrows are not digraph arcs; the actual graph only has the layer directions in Section 4.

Every NAE constraint and consistency condition is therefore necessary in an arbitrary feasible ordering, and jointly satisfiable if the NAE formula is. The reduction is exact in both directions.

## 4. Global timing, all budgets and graph restrictions

Deleting f leaves a DAG ordered by s, signal internals, U and C checks, comparators, binary/fixed selectors, label heads X, Y and merge internals, t. A U_A arc can skip the comparator layer. Given satisfying selector values, mark signal/check arcs early, merge/head arcs and fixed selector arcs late, and variable selector arcs as chosen. For each comparator mark no arc late if its equality is true; otherwise mark just one late. Every top check has at least one true comparator equality. Order the early arcs in decreasing topological position of tails, then f, then late arcs in decreasing topological position of tails. Break ties arbitrarily. No consecutive arcs of a directed path in the DAG can increase within one group. No temporal path of length at least two uses f because all incoming arcs to t are late and all outgoing arcs from s early. Thus every increasing path of length two is early then late, with no paths of length three. Reach accounting:

- saturated signal and merge vertices, X/Y and t: baseline only;
- binary selector: baseline 3 plus one Y = 4;
- fixed selector: baseline 2;
- private U_A: baseline 2 plus one selected head = 3;
- comparator: baseline 3 plus at most one selected head (by its chosen L);
- private U_G: baseline 2 plus at most one late out-neighbor = at most 3;
- top C: baseline 3 plus at most one late out-neighbor of its comparators = at most 4.

All private sink arcs can now be prepended. This proves completeness and all simultaneous constraints, without assuming independent local timings.

The graph is simple, loopless, no opposite arc pair, by the layers and distinct palette labels. Every core vertex is on a directed s-to-t path of the DAG: checks are signal leaves, comparators have check predecessors and selector successors, selectors have predecessors and head successors, every X is used, every Y leads through the merge tree to t. Hence adding f makes the core strongly connected with at least one directed cycle, and deleting f or either endpoint destroys every cycle. Both feedback parameters are exactly one. Padding sinks add no cycles.

There are four binary occurrence selectors and two main comparators per clause, plus at most one cyclic implication per occurrence; each implication has two unary comparators and two private fixed selectors. Every binary selector participates in precisely one main comparator, at most two unary comparators, and one private U_A, hence indegree <=4 and outdegree 2, total <=6. Each original fresh label is used by exactly two binary selectors, and each binary selector contributes at most one fixed selector per label (outgoing implication uses its value-zero label, incoming its value-one label). Thus X has indegree <=4 and padded outdegree 3, total <=7. A comparator has one private U and one top check predecessor and two outgoing arcs; fixed selectors have one predecessor and padded outdegree 3; check vertices have one signal predecessor and at most three padded out-arcs; tree vertices have indegree at most two and padded outdegree at most three. The private sinks have degree one. So maximum underlying degree <=7 and maximum outdegree <=3. Construction size is linear. Membership in NP follows from polynomial chronological reach checking.

## 5. Evidence and limits

[Exact regression](check-feedback-k4.py), Python stdlib: 324 local truth-table rows (all four-label choices for the OR gate, all signs and assignments of NAE triples, all implication bits), 315 signed NAE graphs, 906 satisfying global timed witnesses, largest padded graph 1,155 vertices, maximum degree 7. The graph builder independently checked acyclicity after deleting f, core s-to-t reach, budgets and degree, then computed chronological reach by origin bitsets on core and padded graph. The mathematical reduction, not this finite witness regression, proves NP-hardness.

This strictly improves both earlier thresholds (k=12 and k=5). Source context and scoped priority search are in the [k=5 manuscript](feedback-k5-agent45.md); no new original problem count. Independent review and external novelty pending. The exact complexity at k=3 is not settled by this result.
