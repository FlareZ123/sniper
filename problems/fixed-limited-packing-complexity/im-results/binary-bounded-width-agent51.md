# Binary-encoded generalized and labeled packing/ domination on bounded-width graphs

Agent 51, 2026-12-01. Complete candidate complexity classification, pending independent review and priority check.

## Statement

For a graph G, integer vectors u,b >= 0, and a threshold Q, generalized packing (GPF) asks for integer f with 0 <= f(v) <= u(v), f(N[v]) <= b(v), and sum_v f(v) >= Q. Generalized domination (GDF) uses lower closed-neighborhood demands and a minimization threshold. Labeled packing/ domination (LPF/LDF) restricts the allowed bounds to 0 or a common input integer L. Free instances have u(v)=L at every vertex.

**Theorem.** With binary-encoded integers, all four decision problems are NP-complete already on bipartite graphs of pathwidth at most 11 (clique-width at most 13), even for free labeled instances. With a fixed-width clique expression supplied, GPF and hence its three relatives have a pseudopolynomial algorithm; in particular unary numerical input is polynomial-time solvable for fixed clique-width.

This answers the explicit open bounded-clique-width entries in Hinrichsen, Nasini and Vansteenkiste, arXiv:2501.14789v1, Sec. 5.3 and Sec. 6, Fig. 3, in the ordinary binary bit-complexity model. Their bounded-function-value theorem is consistent with the result. The unrestricted-input journal version (Discrete Applied Mathematics 2026, DOI 10.1016/j.dam.2026.06.002) was not available in full. Novelty remains provisional.

## 1. Complement-pair constraints

Take a positive-integer SUBSET SUM instance a_1,...,a_n and T, with 0 <= T <= A=sum_i a_i (outside this range return a fixed no-instance). Put L=max_i a_i. We first construct a system of bounded logical integer variables. Each variable z has upper bound M_z<=L. To implement it, make two graph vertices z and zbar, both with individual upper bound L and neighborhood capacity M_z. A third, constraint vertex has upper bound zero, capacity M_z and is adjacent to precisely z and zbar. All logical-variable vertices are on one side of a bipartition and all constraint vertices on the other. In particular every nonzero assignment has total at most Q=sum_z M_z. A feasible assignment reaching Q must satisfy z+zbar=M_z separately for every pair. Conversely any feasible assignment saturating the pairs reaches Q.

We can impose any equation sum_{x in X} x = sum_{y in Y} y, where X,Y are disjoint sets of distinct logical variables, using two further zero-upper-bound constraint vertices:
- neighborhood X union {ybar:y in Y}, capacity sum_{y in Y} M_y;
- neighborhood {xbar:x in X} union Y, capacity sum_{x in X} M_x.

Here each listed neighborhood means the open neighborhood; the constraint vertex itself contributes zero. At saturation these inequalities are exactly the two directions of the equation. Individual logical-variable vertices see only zero-valued constraint neighbors, so their own capacity simply enforces M_z. The graph is simple; no coefficient other than 0 or 1 is used.

## 2. Bounded-width encoding of SUBSET SUM

For item i introduce x_i of bound 1 and a zero-bound prefix t_0. Read the binary digits d_1,...,d_m of a_i from most to least significant, writing P_j=2P_{j-1}+d_j, P_0=0. At step j introduce a copy c_j with bound P_{j-1} and a new prefix t_j with bound P_j. Use the equation construction to impose
  c_j=t_{j-1},   t_j=t_{j-1}+c_j+d_j x_i.
The right-hand side omits x_i if d_j=0. All displayed variables within an equation are distinct. Induction gives t_j=P_j x_i. Write y_i=t_m, so y_i=a_i x_i.

Use two global zero-upper-bound constraint vertices g+,g- with open neighborhoods {y_i} and {ybar_i}, respectively, and capacities T and A-T. At saturation the two inequalities give sum_i y_i=T. Every subset summing to T yields feasible prefix and complement values attaining Q, and every assignment attaining Q gives a subset by reading the x_i. Thus the original SUBSET SUM instance is yes if and only if GPF/LPF reaches Q. All bounds and thresholds are computable in polynomial bit complexity, and there are O(sum_i log(a_i+1)) vertices. No expansion proportional to a_i is used.

**Width certificate.** Keep g+,g- in every bag. Process items sequentially. Within an item keep the pair for x_i throughout; at a bit step retain the old prefix pair, the copy pair and the new prefix pair. With the two global vertices there are at most ten persistent vertices. Insert each local constraint vertex (including the pair constraints) for one bag containing its incident variables, then forget it. After a step forget the copy and old prefix, after the last step connect the final prefix pair to the global vertices and forget the item. These bags contain all edges and each vertex occurs in a contiguous interval. Maximum bag size 11, hence pathwidth at most 10.

**Free labels.** Give every vertex upper bound L, and attach a fresh pendant vertex with capacity zero to each formerly zero-upper-bound constraint vertex. The pendant and its neighbor must both have value zero. All other neighborhood inequalities are unchanged. This is also the pendant-zero construction of Lemma 2 in the source. Add the pendant to a bag containing its neighbor and immediately forget it (for global vertices use the initial bag). Maximum bag size 12, pathwidth at most 11. Bipartiteness is preserved. A path decomposition of maximum bag size 12 yields an explicit 13-label clique expression: maintain one distinct label per active vertex and a dead label; introduce vertices and add edges between singleton active labels, then relabel forgotten vertices to dead, which is never joined. Thus hardness holds even with a bounded-width expression supplied.

NP membership follows because the integer certificate is bounded by the binary input and all neighborhood sums are checkable in polynomial bit time.

**Domination duality.** Let h=u-f. Then h(N[v]) >= u(N[v])-b(v), with negative demands replaced by zero, and h(V)<=u(V)-Q. This is a polynomial binary reduction preserving graph and bounds, so GDF and LDF (also free) inherit NP-completeness. The reverse complement gives the corresponding packing optimization for any feasible domination instance after rejecting demands exceeding u(N[v]).

## 3. Pseudopolynomial algorithm at fixed clique-width

Suppose a c-expression is supplied. We may make joins irredundant (every join adds only previously absent edges): delete a join between labels i,j if, on following these two labels through all ancestor relabelings, a later join acts on their distinct images. All its edges are then recreated later; if that later join is itself deleted, follow the chain to the last surviving join. Conversely, if a surviving join would duplicate an existing edge, its earlier join would have had those endpoint labels mapped to the later join's pair and would have been deleted. This preprocessing is polynomial in expression size.

Clip every u(v) to min(u(v),b(v)), which is valid because v belongs to N[v]. Set U=sum_v u(v) after clipping and replace b(v) by min(b(v),U). In each subexpression H, store all attainable states indexed by labels i:
  S_i = sum of f(v) for vertices carrying label i;
  R_i = min over such vertices v of [b(v)-f(N_H[v])].
For an empty label take S_i=0, R_i=infinity. Keep only feasible internal assignments (all residuals nonnegative). Since future operations only add nonnegative contributions, discarding infeasible states is valid.

Transitions:
- Create v: enumerate f(v)=0,...,min(u(v),b(v)); record S_i=f(v), R_i=b(v)-f(v).
- Disjoint union: componentwise add S and take minimum of R.
- Relabel i to j: same addition/minimum on the merged labels, empty i.
- Irredundant join i,j: every vertex of i gains exactly S_j in its closed-neighborhood sum, and conversely. Subtract S_j from R_i and S_i from R_j (infinity minus finite stays infinity), reject negative residuals, keep totals unchanged.

Induction on the expression proves exact attainability: each operation depends only on the stated summary, and every combination of assignments on disjoint children is legitimate. In particular the minimum residual is sufficient because all vertices of a label receive the same increment under a join. At the root maximize sum_i S_i. Witness recovery uses ordinary predecessor pointers.

Each S_i is in [0,U] and R_i in [0,U] union {infinity}. There are at most (U+1)^c (U+2)^c states. Pairwise combination at union is enough, so running time is polynomial in expression size and U for each fixed c, including binary arithmetic costs. Thus unary-encoded u gives polynomial time; no promise that b is small is necessary after clipping. Domination follows by complementing after rejecting infeasible demands. For bounded clique-width graphs without supplied expressions, use the standard polynomial-time rank-width approximation and conversion to a clique expression of bounded width depending only on the promised clique-width (Oum and Seymour, 2006). This gives a unary/binary encoding distinction for the original question, not a strongly NP-hard classification.

## 4. Regression and scope

The accompanying script constructs the actual graph constraints, verifies path decompositions, and uses exact integer bound propagation and complete branching at the saturation threshold (pair equalities implied by the threshold), against exhaustive subset sums. Seed 51002: 125 instances each for labeled and free versions, all matched; maximum witnessed pathwidth 10 and 11. These finite checks are not used in the proof. Two initial broad brute-force runs exceeded the local 45-second bound; incorporating the proved pair equalities made exact tests tractable.

Open items: independent mathematical review, historical priority (including 2026 journal version), and potential smaller width bounds. The source explicitly leaves unbounded-value bounded-clique-width cases open. No verified solution count increment pending review. Binary encoding is essential to the hardness statement; unary or bounded-value interpretations are covered by the algorithm.
