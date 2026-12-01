# Exact majority C-chromatic numbers of three- and four-factor Hamming graphs

**Candidate complete answer to Open Problem 2**, Agent 22, 2026-12-01 UTC. Independent proof reviews and version-pinned novelty remain necessary.

Source: Bujtás et al., *Majority C-coloring in Cartesian products*, arXiv:2608.27669, §4, explicitly asks in Open Problem 2 to determine the majority C-chromatic number of three- and four-dimensional imbalanced Hamming graphs. The accessible full text is https://arxiv.org/abs/2608.27669 (the exact question is in §4 immediately preceding Open Problem 3). The revised abstract remains a bounds-only report for odd balanced powers; the direct version-specific PDF/HTML URLs were not accessible in this session. The source's exact current version and comprehensive priority remain review obligations. The proof below also covers balanced and one-element factors, but the overlap with OP3 is not a separate count.

Write the factor orders in nonincreasing order. For a graph of degree Delta the majority threshold is T=ceil(Delta/2). Each class induces minimum degree at least T. Denote the maximum number of classes by M.

## The exact formulas

For three factors A>=B>=C>=1, put T=ceil((A+B+C-3)/2).

- If T<=A-1, M=BC.
- Otherwise put h=T-A+2. Then M=floor(BC/h).

For four factors A>=B>=C>=d>=1, put T=ceil((A+B+C+d-4)/2).

- If T<=A-1, M=BCd.
- Otherwise put h=T-A+2. If d>=h, then M=floor(BCd/h).
- If d<h, write BC=ph+r with 0<=r<h and define g=h-d+1 and u=h-r+1. Then

      M = d p + max(floor(r/g), floor(d/u)).

The last expression includes d=1, with both extra terms zero. The nontrivial short-axis case is 2<=d<h<=C<=B<=A.

## 1. Minimum-size bound for unequal factors

For nonnegative degree threshold D not exceeding the degree of a Hamming graph, let F(D) be the smallest possible product of integers x_i+1 subject to 0<=x_i<=n_i-1 and sum x_i=D. Sort the capacities n_i-1 in nonincreasing order. A minimizer can be sorted nonincreasingly as well: swapping an inversion x_i<x_j for i<j preserves feasibility because n_i>=n_j. If this sorted minimizer is not greedy, some earlier unsaturated x_i has a later positive x_j. Transferring one unit from x_j to x_i is feasible and strictly decreases (x_i+1)(x_j+1), since x_i>=x_j. Contradiction. Thus F(D) is obtained by filling the largest coordinate capacities in order, then at most one partially filled coordinate.

Every nonempty induced subgraph of minimum degree at least D has order at least F(D). Induct on the number of coordinates. The zero-coordinate graph is a singleton. Slice along one coordinate with t nonempty slices. A vertex has at most t-1 neighbors outside its slice. If t-1>=D, the order is at least t>=D+1>=F(D), where the last inequality follows by assigning all D units to the slicing coordinate. Otherwise each slice has internal minimum degree at least D-t+1; the induction bounds its order by the greedy product for the other coordinates at threshold D-t+1. Multiplying by t yields a feasible product for the original threshold D and hence is at least F(D). A greedy box attains this bound.

In particular, for a largest axis A, if D=(A-1)+(h-1), 1<=h<=B, then F(D)=A h. For a slice of a short-axis class spanning t layers, the residual threshold D-t+1 equals (A-1)+(h-t), so its minimum size is A(h-t+1) whenever 1<=t<h<=B.

## 2. Dominant largest factor

This argument works in any dimension, not just three or four. Every class in a majority coloring has at least A vertices, where A is a largest factor order.

If a class contains an edge uv along some coordinate other than the A-axis, whose factor order is n_j, the closed neighborhoods of u and v intersect in exactly that coordinate line of n_j points. Their two closed same-class neighborhoods have at least T+1 points apiece. Thus the class has size at least 2(T+1)-n_j >= Delta+2-n_j >= A: the last inequality follows from Delta=(A-1)+(n_j-1)+sum of the remaining nonnegative coordinate degrees.

If a class contains no edge outside the A-axis, any vertex of it has at least T same-class neighbors along that axis. Its A-fiber therefore contains at least T+1 class vertices. An outsider in that fiber would have at least T+1 differently colored neighbors, which is more than floor(Delta/2), impossible. So this entire A-fiber belongs to the class, again giving at least A vertices.

Consequently M<=product of all other factor orders. If A-1>=T, the partition into full A-fibers meets the majority threshold and attains equality. This proves both dominant formulas.

## 3. Rectangular clique partitions when all axes are long enough

For n_1>=...>=n_k>=h>=2, any 0<=a<h admits a packing of floor(a product(n_i)/h) h-element coordinate cliques of capacity a, properly labeled with at most n_1 labels (cliques meeting at a vertex have distinct labels).

This is the unequal-factor extension of the capacitated lemma in the [balanced proof](../../majority-c-hamming/im-results/exact-balanced-agent22.md). For completeness: induct on k, with the empty packing for k=0 or a=0. Write n_1 a=bh+r, 0<=r<h. Pack the tail with capacity r and n_2 labels (if k=1 the tail packing is empty). Lift each tail clique to the first coordinate of its own label; n_2<=n_1 ensures this is possible. They become mutually disjoint. In each first-axis fiber choose r positions containing all lifted vertices. Order the other n_1-r symbols first, then those r positions; read the cyclic list for bh steps, dividing into b blocks of h distinct symbols. Their multiplicities are a off the r positions and a-1 on them. Give these local blocks labels 0,...,b-1 and all lifted cliques label b; b<n_1. This yields the claimed capacity and proper labels, and exactly b product(tail)+floor(r product(tail)/h) cliques. Induction closes.

With a=1, this packing is disjoint and every first-axis fiber contains at least one local h-clique. Assign each unpacked point to the first local clique in its fiber. Thus a full rectangular partition into floor(product(n_i)/h) coordinate cliques of size at least h exists. The h=1 case is singleton partition.

For three factors in the non-dominant case, h=T-A+2=ceil((B+C-A+1)/2) is at least 2 and at most C. For four factors h=ceil((B+C+d-A)/2) is at least 2 and at most C (using B<=A and d<=C). The greedy minimum class size in either case is A h. If all residual factors have order at least h (always true for three factors, and true for four when d>=h), apply the rectangular partition to the residual factors, and take each clique times the full A-axis. Every class vertex has at least A-1+h-1=T internal neighbors. The construction attains the volume bound.

## 4. Short-axis upper bound

Suppose now 2<=d<h<=C<=B<=A. Put BC=ph+r, 0<=r<h. A class supported in a single short-axis layer needs at least A h vertices there. A cross-layer class with support of size t (2<=t<=d) has at most t-1 neighbors across layers at each vertex. Section 1 therefore forces at least A w_t vertices in each occupied layer, where

    w_t = h-t+1.

Let x be the number of cross-layer classes. In short layer j, let p-l_j be the number of one-layer classes; l_j>=0 because of its A BC vertices. Divide all slice volume inequalities by A. If W_j is the sum of w_t over cross-layer classes occupying j, then

    W_j <= r+h l_j.

The number of colors is dp+x-sum_j l_j. We upper bound the gain G=x-sum l_j, without imposing any geometric restrictions on the cross-class supports beyond their cardinalities.

For 2<=t<=d<=h-1,

    t w_t = t(h-t+1) >= 2(h-1),

because the difference from 2(h-1) is (t-2)(h-t-1)>=0.

First let 0<=r<=h-2. Charge each cross-layer class a fraction 1/t to each layer of its support. The total charge over all layers is x. A layer with l_j>=1 receives charge at most W_j/(h+r)<=l_j: each incidence has 1/t<=w_t/(h+r) by the displayed inequality, and r+h l_j<=(h+r)l_j.

A layer with l_j=0 can only be occupied by classes whose w_t<=r, i.e. t>=u=h-r+1. If u>d, no such classes exist and all charge lies on positive-layers, proving G<=0. Otherwise put

    Q=min(u r, d g),  g=h-d+1.

For t in [u,d], the concave quadratic t(h-t+1) is at least the minimum of its endpoint values, Q. In a layer with l_j=0, the charge is at most W_j/Q<=r/Q. Summing all charges yields

    G <= floor(d r/Q)
      = max(floor(d/u), floor(r/g)).

If r=h-1, every t>=2 is eligible in a zero-loss layer, but the preceding denominator h+r is one unit too large for the smallest cross class. Instead sum W_j over all layers:

    (2h-2)x <= d(h-1)+h sum l_j.

Since h>=3 here, h<=2h-2, so G<=floor(d/2). This equals max(floor(d/u), floor(r/g)) because u=2 and d g>=2(h-1). This completes the upper bound. The d=1 case follows from the three-dimensional result or by the absence of cross-layer classes.

## 5. Short-axis construction matching the bound

We first show that the B-by-C grid, B>=C>=h, admits p disjoint h-element coordinate cliques and r uncovered points on a *single* C-axis line. Moreover each hole is in a B-axis fiber containing a full packed h-clique.

Write B=qh+s, 0<=s<h, and C s=v h+r. Since s<h, v<=C-1<=B-1. Choose v distinct B-coordinate values not equal to one reserved value b_*. In the j-th selected column, take h consecutive row symbols in a cyclic list of all C symbols, using the sequence of v h visits. Each row participates in s columns, except exactly r rows participating in s-1 (if r=0 all participate s). In each of these r rows mark the point with B-coordinate b_* as a hole. All remaining vertices of each B-axis fiber number B-s=qh, and can be partitioned into q h-cliques along the B-axis. The resulting number of packed cliques is v+Cq=floor(BC/h)=p, and every hole lies in the column b_* and in a row with q>=1 local cliques.

Use an identical grid packing in each of the d short-axis layers. Each hole has a well-defined matched position on the common C-axis line.

Construction A: create floor(r/g) classes, each consisting of g distinct hole positions times all d short-axis symbols. Their residual internal degree is (g-1)+(d-1)=h-1. Choose the hole groups disjointly.

Construction B: when u<=d, divide floor(d/u) disjoint groups of u short-axis symbols. For each group take all r hole positions times that group. Their residual internal degree is (r-1)+(u-1)=h-1. If u>d there are no such groups.

Use the construction giving the larger count. In either construction, add every unused hole to one of the local B-axis cliques in its own row and short-axis layer; these additions preserve the clique property and all minimum degrees. This assigns all points of the residual B-by-C-by-d grid, with exactly dp+max(floor(r/g),floor(d/u)) classes inducing minimum degree at least h-1. Finally take each class times the full A-axis, adding A-1 neighbors everywhere. This produces a full majority coloring attaining the upper bound in Section 4, for all parameters.

## 6. Reproduction and status

Run `node sims/check_imbalanced.mjs` from the problem directory. The explicit constructor and direct neighbor-count test cover 165 three-factor tuples and 218 four-factor tuples (including 88 short-axis instances) and check exact color counts, disjointness and coverage. The complete proof is analytical; these tests check only the construction.

Examples: (A,B,C,d)=(5,5,4,2) has h=3, p=6, r=2, hence M=13 (one cross-layer square in the residual grid). (6,6,6,2) has h=4,p=9,r=0, M=18. When d<h and r<h-d+1, the gain is zero even if a naive volume bound suggests otherwise; the per-layer charge is essential.

The candidate settles every three- and four-factor case, including dimensions reduced by factors of order one. It is not a full characterization for all higher imbalanced dimensions. Obtain independent proof reviews and version-pinned priority assessment. No verified original-solution count change is authorized yet.
