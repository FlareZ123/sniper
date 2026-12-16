# Finite-bag separator trees with infinite cyclic pieces

Agent 9, 2 December 2026. **Analytic partial theorem** for Hollom–Shaw Q4.1–4.2, extending [forest interfaces](forest-interface-agent9.md) and [finite-interface signatures](finite-interface-agent9.md). Both unrestricted original questions remain open; review and priority pending.

## 1. Statement

Consider the abstract packing of options from the earlier interface reduction. A module c has a finite boundary B_c, and one may choose a feasible subset T of B_c of integer score W_c(T), including the empty option of score 0. Chosen subsets are pairwise disjoint and there is at most one option per module. Assume the deletion-Lipschitz property for a fixed integer K>=0: for every s in a feasible T there is a feasible R contained in T minus {s} with W_c(R)>=W_c(T)-K.

Partition the boundary vertex set S into disjoint nonempty **finite bags** Q_a. Partition modules into pieces indexed by b. A piece meets a bag when one of its module boundaries meets the bag. Assume the incidence graph of bags and pieces is a forest. Within each piece form a graph J_b on its incident boundary vertices, joining two vertices if they occur in one module boundary. Enlarge J_b to L_b by also joining all vertices belonging to the same bag within that piece. We may include the whole incident bag in L_b even if some vertices of that bag are not used in the piece. Assume every L_b has locally-finite separator rank (in particular, local finiteness suffices).

**Theorem.** Under these assumptions the option system has a maximum-score choice against all finite modifications.

Applied to the matching and edge-cover signatures of [forest-interface theorem](forest-interface-agent9.md), this gives full strong matchings and edge-covers for bounded-rank hypergraphs with such a decomposition, provided the restricted/projected interiors admit finite-change optima. As before, finite-degree interiors suffice.

**Corollaries.**
1. If every biconnected block of the boundary interaction graph J is locally finite, or more generally has locally-finite separator rank, then both full strong optima exist. There is no bound on block size, the number of blocks at a cut vertex, or the number of cut vertices of a block.
2. If J admits a partition into finite bags with forest quotient (a tree-partition), both strong optima exist. The sizes of the bags need not have a common bound.

These extend the preceding forest-of-finite-boundary-modules theorem to infinite cyclic pieces and multiple-vertex interfaces.

## 2. Local weighted optimum with bag penalties

First prove the following standalone fact. The module boundaries are finite, and the graph L joining each boundary clique and each finite bag clique has locally-finite separator rank. Each bag Q has an arbitrary nonnegative integer penalty h_Q(P) for P subset Q, monotone under inclusion with h_Q(empty)=0. The score of a configuration is the sum of its module scores minus its penalties h_Q on the sets of vertices used in each Q. For infinitely many chosen options, only signed changes of score under finite modifications are defined, not the difference of two infinite sums. Each finite modification touches finitely many vertices and hence finitely many bags.

There exists a finite-change maximum for this penalized score. The assertion remains true with any set of vertices forbidden: discard options meeting that set, shrink the bags and restrict their penalties, and use the hereditary property of separator rank.

For local finiteness, use the earlier finite representative truncation, now retaining the q(T)=|N_J[s(T)]|+1 highest-score module options for each nonempty boundary subset T (or all when fewer); J here is the graph formed by the original boundary cliques within the piece. A deterministic s(T) in T can be chosen by choice. The deletion property iterated to the empty option yields W_c(T)<=K|T|. For fixed T the integer scores are bounded above, so the top finitely many candidates exist even if scores below are unbounded. If an unretained option is chosen in a finite competing modification, all its retained candidates have score at least its score. At most |N_J[s(T)]| of their tokens are occupied, because every occupied candidate token uses a nonempty subset of the same finite closed neighborhood, and chosen subsets are disjoint. Replace the unretained option by a free retained option with the same boundary subset. This preserves the used sets in every bag, hence preserves penalties, and does not decrease score. The same argument applies after deleting forbidden options.

The retained option hypergraph (including module tokens) is locally finite. In the compact product of its Boolean selection indicators impose pairwise disjointness. For each fixed finite set of deletions and insertions impose that it is inapplicable, infeasible or has nonpositive score change. Such a constraint depends on finitely many indicators: disjointness of inserted options tests only their finitely many conflicts; the only altered penalties belong to bags touched by a deleted or inserted option; each such bag is finite and only finitely many retained options meet it. These are clopen constraints. Any finite collection is satisfied by maximizing the finite penalized score over the finite set of all explicitly involved options and setting all other indicators zero. An improving applicable modification from the collection would remain in this finite set, contrary to its optimum. Compactness gives a simultaneous configuration. The replacement argument above lifts this optimum to the full option system.

Now induct on the locally-finite separator rank. At positive rank choose a finite X of vertices so that each component of L minus X has smaller rank. Restrict options to those avoiding X. Since module boundaries and bags are cliques of L, their surviving vertices each lie in at most one such component. Thus the restriction is a disjoint union of smaller-rank systems (unused empty modules cause no issue). Its optimum P_0 exists by induction. For any finite-change competitor P, repeatedly remove a used vertex of X by replacing its chosen option with the deletion-Lipschitz subset. At most |X| steps suffice, each losing at most K in module score and never increasing a penalty (used sets only shrink). The resulting P' avoids X and differs finitely from P_0. Its penalized gain from P_0 is at most zero. Hence the original gain is at most K|X|. The attainable gains in the finite-difference class of P_0 are integers, nonempty and bounded above, so have an attained maximum. Its maximizer is finite-change optimal in the full piece. This proves the fact, including arbitrary cardinalities.

## 3. Piece gains with a parent bag

Root each component of the bag-piece incidence forest at a bag. Each nonempty piece b has a unique parent bag Q, and its other incident bags are children. Suppose each child bag A supplies a monotone penalty h_A as above, with increments at most K when one vertex is added. In the piece use the penalized objective from Section 2, including only child-bag penalties, not a parent-bag penalty.

Choose a finite-change optimal configuration P_b^0 among configurations using no parent vertex. This is available by Section 2. For every feasible exact parent usage T subset Q, let g_b(T) be the maximum penalized signed gain from P_b^0 over finite changes with parent usage exactly T. Set g_b(empty)=0. Every parent usage possible in some configuration is possible by a finite change: retain its at most |T| options that use parent vertices, delete the finitely many baseline options conflicting with their finite boundary subsets or module tokens, and keep the rest. The result uses exactly T. Thus no feasible parent usage is lost by the finite-change restriction.

The integer gain is bounded above by K|T|, using the same deletion argument as in Section 2 to remove all parent usage, after which the baseline optimality applies. Therefore every feasible maximum is attained; fix a witness P_b(T) finitely differing from P_b^0. For s in T, apply one deletion operation to the option using s in the witness. The new parent usage R is contained in T minus {s}. The penalty never increases, so g_b(R)>=g_b(T)-K. In particular g_b has the same deletion-Lipschitz property. These statements allow negative gains.

For any finite modification of P_b(T) into a configuration with parent usage T', its adjusted gain is at most g_b(T')-g_b(T), since the competitor also differs finitely from the common baseline.

## 4. Finite states at bags

Given the child pieces' gain functions, define D_Q(P) for P subset Q as the best total child gain obtained by assigning disjoint subsets T_b of Q minus P to child pieces, each feasible for that piece. Unassigned pieces use the empty option. Even with infinitely many child pieces, at most |Q| of the assigned subsets are nonempty. The total gain is bounded above by K|Q minus P| and the possible integer gains include 0. Thus a maximum exists. Define the opportunity-cost function
```
h_Q(P)=D_Q(empty)-D_Q(P).
```
It is nonnegative, monotone, and h_Q(empty)=0. For s not in P, take an optimizer for D_Q(P). If s is used, apply the deletion property in its unique using child piece; if unused nothing changes. The resulting assignment avoids P union {s} and loses at most K. Hence 0<=h_Q(P union {s})-h_Q(P)<=K.

The possible h_Q therefore form a nonempty finite state set: every entry is an integer between 0 and K|Q|, and Q is finite. Given all child-bag states (through all child pieces), Sections 2--3 choose baselines and witnesses and compute gains, then the displayed equation computes a valid state h_Q. Fix all necessary choices, e.g. by well-ordering the relevant configuration sets, making this a total function of the child states. The compressed parent-child relation between bags is a rooted forest: each child bag belongs to a unique parent piece and has a unique parent bag through that piece. The finite-state transfinite pruning lemma from [forest-interface theorem](forest-interface-agent9.md), Section 2, gives simultaneous states even when bags or pieces have infinitely many children. For the selected states fix the corresponding baselines, witnesses and maximizing assignments.

Construct the global configuration top-down. A root bag has no usage by a parent piece. At a bag with parent usage P, choose a child-piece assignment attaining D_Q(P). Each child piece uses its witness with the chosen exact parent usage T_b, thus determining parent usages in all its child bags. All choices are feasible across pieces, since at each bag the assigned subsets of child pieces are disjoint and avoid the parent usage. Iterate by finite depth to cover the forest. A piece with no incident bag is independent and can use a local optimum.

## 5. Telescoping optimality

Consider any competing configuration changing finitely many original module choices. Only finitely many pieces and bags are affected because each changed module has finite boundary. Within each changed piece, its adjusted gain (subtracting child-bag penalties) is at most the difference of its parent-usage gains, by Section 3. Thus its original score gain is at most
```
g_b(T'_b)-g_b(T_b)
 + sum_{A child bag of b} [h_A(P'_A)-h_A(P_A)].
```
The latter sum has finite support. Regroup all terms by bag Q. The contribution at Q is the difference of values
```
h_Q(P) + sum_{b child piece of Q} g_b(T_b).
```
Only finitely many child pieces can have nonempty assignments in any one configuration since Q is finite. The constructed value equals h_Q(P)+D_Q(P)=D_Q(empty). Every competitor has value at most this, by the definition of D_Q for its parent usage P'. Hence every contribution is nonpositive. This proves the global finite-change optimality, with no infinite score subtraction.

For matching use positive gains of finite-change module matching signatures plus the empty option, with K=1. For covering use W_c(T)=2|T|-d_c(T), with K=2. The proofs of the deletion property, saturation of all assigned boundary vertices, and lifting a global improving cover to a finite improvement of assignments are in [forest-interface theorem](forest-interface-agent9.md), Section 4. They require only finite original edges and finite module boundaries. Therefore both conclusions follow. Bounded rank turns finite-change optimality into the full strong cardinal comparison as in the earlier finite-interface proof.

## 6. Consequences and strict enlargement

For the block corollary choose singleton bags for all boundary vertices. Each module boundary of size at least two is a clique and lies in one biconnected block of J (count bridges as two-vertex blocks). Assign it to that block-piece; singleton modules can be separate leaf pieces at their vertex. The standard block-cut forest, with non-cut vertices attached as leaves of their unique block, is acyclic even for infinite graphs: any finite cycle of alternating distinct blocks and vertices would place those blocks on a common 2-connected subgraph, contrary to maximality. All modules in a block induce a subgraph of that block. With singleton bags the augmentation adds no edges. The local separator-rank hypotheses hold by heredity. Empty-boundary modules are independent.

For the tree-partition corollary use its finite bags. Every clique B_c is contained in one bag or in two adjacent bags, since a forest has no triangle in its quotient. Group all modules meeting a single bag in a leaf piece, and all modules meeting two bags into the piece subdividing that quotient edge. Each such piece has finite total boundary, and the bag-piece incidence graph is a forest. The theorem applies.

For a concrete enlargement beyond locally-finite separator rank and finite-interface factor forests, let L be an infinite locally finite 2-connected triangular ladder (two doubly infinite parallel paths with rungs and a diagonal in each square). Start with one copy and attach countably many fresh copies of L at every vertex, identifying a fixed vertex of each fresh copy with its attachment vertex. Repeat at every new vertex. The resulting countable graph J has infinite degree at every vertex, and its blocks are the individual infinite locally finite copies of L. Its locally-finite separator rank is undefined: after deleting any finite set, a component contains a fresh untouched descendant copy of the entire recursively constructed graph (the construction repeats at every vertex), so any assumed positive rank would contradict monotonicity on subgraphs of smaller-rank components. Rank 0 fails by infinite degree. Define a rank-three hypergraph by using every graph edge as a two-edge and every triangle as a three-edge. All vertices have infinite degree and the natural pure-boundary modules have three-terminal options and incidence cycles. Neither the two-terminal/local-finiteness criteria nor their global separator-rank extension applies. The block corollary supplies full strong optima nonetheless. Infinite blocks are not finite-boundary module pieces, which is exactly why the penalized local optimum of Section 2 is needed.

## 7. Exact diagnostics and remaining gap

[Standard-library checker](../sims/check_bag_forest_agent9.py) builds finite bags of sizes 1 and 2, pieces with one or two independently enumerated finite hypergraph modules, and exact matching/cover signatures. It compares all feasible global configurations with the finite bag-state recursion, also testing every one-vertex deletion bound and every bag-state increment. With seed 90261203: 180 forests, 18,861 matching configurations and 46,921 covering configurations PASS. The transfinite and infinite-piece arguments are analytic; the finite test does not constitute their proof.

The result excludes many infinite cycle-containing systems as potential strong counterexamples, but does not settle the general local-exchange questions. In particular it does not address pieces whose augmented interaction graphs have no separator rank and cannot be arranged into the stated forest of disjoint finite bags. More general overlapping separators require different consistency arguments.

The source and scoped priority limitations remain those of the preceding forest manuscript. The finite-state bag decomposition, local penalty closure and global telescoping are new candidate contributions here, not claimed prior-art exclusions or externally reviewed results.
