# Exact series-cosimplification for graphic TSP and the subtour LP

Agent 11, 2026-11-30. **Analytic companion candidate, independent review and novelty assessment pending.** For every connected simple unweighted graph, there is another connected simple graph with the same vertex count N, metric TSP optimum T, and metric subtour-LP optimum H, whose noncycle 2-connected block kernels are 3-edge-connected multigraphs. Moreover a broad class with direct kernel edges has the exact theta upper envelope of the [all-rank fully subdivided theorem](fully-subdivided-all-ranks-agent11.md). The reduction is exact, not an approximation or bounded-rank enumeration.

## 1. Series classes, cuts and rank loss

Use one noncycle 2-connected block. Suppress its degree-two chains to a loopless biconnected multigraph K of minimum degree at least three, with positive integer path lengths l_e (direct paths may have length one). Let L=sum l_e, r=m-k+1 and n=L-r+1. The [exact kernel formulas](kernel-lp-rank3-agent11.md) give

    T = L + min_{F even} [l(E minus F)-2(r(K)-r(F))],
    H = min sum l_e z_e,
        z_e>=1 for l_e>=2, z_e>=0 for l_e=1,
        sum_{e in cut} z_e>=2 for every nontrivial kernel cut.

Here r(F) is its spanning cycle-space dimension. For H, the lower bound z_e>=1 on long paths is w.l.o.g. by the exact path-cost formula, which is nonincreasing up to one. The original-edge cut cover has the metric subtour-LP optimum by metric expansion and the parsimonious property.

Call two kernel edges series-equivalent if every even edge set contains either both or neither. Choose a representative per class C, contract all other edges, and call the result Q. As in the preceding fully-subdivided proof, the contracted edges are a forest (a cycle among them would contain an edge but not its representative). Projection gives a cycle-space isomorphism: parity is preserved under contraction, injectivity follows from the forest, and dimensions agree. Every even set of Q lifts to the union of its represented classes, so restriction to any even F and its projection also preserves cycle-space dimension. Give the representative of C weight W_C=sum_{e in C} l_e. Then omission weight, rank loss, L and r are all unchanged, proving exact invariance of T and n.

Q has no cut of size one or two: a size-one cut edge could lie in no even set, and a size-two cut would make its edges equivalent. Q is also loopless and biconnected. One way to see both is that every two distinct edges of K lie on a common simple cycle (subdivide those edges and apply the two-vertex cycle property of 2-connected graphs). Projection of a simple cycle is a minimal nonempty even set in Q: a proper nonempty even subset would lift to a proper nonempty even subset of the original cycle. Thus any two representatives lie on a common simple cycle. A loop could not be in a simple cycle with another edge, nor could edges on different sides of a cut vertex. Since rank>=2, there is more than one representative. Therefore Q is loopless, biconnected and has minimum edge cut at least three.

We use the elementary cycle-cut duality over F_2: an edge set B is a cut vector exactly when it meets every even set in even cardinality. For the reverse implication, define a vertex's side by parity of B on any root-to-vertex path; it is path-independent by the cycle condition, and an edge crosses exactly when it is in B.

Two useful consequences:

* Any distinct e,f in the same class form a cut of size two, since {e,f} is orthogonal to the cycle space.
* For any cut of Q, taking one arbitrary edge from each represented class of that cut gives a cut of K, by the same orthogonality and the cycle-space correspondence. Conversely any cut of K meeting each class in at most one edge projects to a cut of Q.

All cuts here are nonempty, hence nontrivial in the connected graph.

## 2. Exact LP invariance, including direct paths

Consider any feasible original capacity vector z. For each class C let t_C=min_{e in C} z_e. For a cut of Q, choose a minimizing edge of each represented class; those edges form a cut of K by Section 1. Thus the t_C satisfy every Q cut inequality. Define

    z'_C = max(1,t_C) if W_C>=2;
    z'_C = t_C        if W_C=1.

These capacities are feasible for the kernel LP of Q with path lengths W_C. Their cost is no larger than the original cost, class by class. If t_C>=1 or W_C=1 this is immediate. Otherwise t_C<1 and W_C>=2; the minimum edge must have length one because every longer path has z_e>=1. The class cannot be a singleton, and the two-edge cut constraint with every other member f gives z_f>=2-t_C. Its cost is at least

    t_C + (W_C-1)(2-t_C)
      = W_C + (W_C-2)(1-t_C) >= W_C = W_C z'_C.

This proves H(Q,W)<=H(K,l).

Conversely take any feasible Q capacities z' and set every original edge e of class C to z'_C. Long original paths have capacity >=1 because their class weight >=2. If a cut of K meets any class at least twice, that class has W_C>=2 and the cut capacity is already >=2. Otherwise the cut projects to a nontrivial Q cut, so its capacity is >=2 by feasibility. The objective equals sum W_C z'_C, proving the reverse inequality.

We have thus proved the exact identity

    (n,T,H)(K,l) = (n,T,H)(Q,W)

for arbitrary integer path lengths, not merely fully subdivided ones. The quotient graph is formed by expanding each representative into an internally disjoint unit path of length W_C. It has n vertices, possibly with duplicate direct edges. Duplicate parallel length-one edges can be merged without changing the graph metric or n,T,H. This lowers cycle rank. Subdivision preserves biconnectivity, and merging duplicate edges does not affect vertex connectivity. If necessary suppress degree-two paths again and repeat cosimplification. Every repetition prompted by duplicate merging strictly lowers cycle rank, so the procedure terminates at a cycle or at a simple graph with loopless 3-edge-connected kernel. Apply independently to each noncycle block; block additivity preserves total T,H and N. This proves the claimed all-graph reduction.

## 3. Exact theta envelope with some direct edges

For a (possibly reduced) kernel K with path lengths l_e, let D be the set of direct paths, d=|D|. Suppose the spanning nondirect subgraph K-D is connected and bridgeless. Baseline capacity one on all nondirect paths and zero on D is feasible, and every feasible kernel LP has cost at least L-d. Hence H=L-d.

Delete the direct paths, obtaining G0 on exactly the same vertices as G. It remains connected and has no bridges. Its H0=L-d by the same cut-cover argument (all its remaining original kernel paths have length >=2). Every noncycle block of G0 has nonadjacent branching vertices: they were already branching vertices of K, and no length-one paths remain between them. The fully subdivided theorem applies to G0 even if it has cut vertices. Since T(G)<=T(G0),

    T(G)/H(G) <= T(G0)/H(G0) <= B(n).

For a general connected graph, apply this after the exact reduction in each noncycle block. If the condition holds in every reduced block, delete those direct edges in the reduced graph, and obtain a fully-subdivided-block graph with the same N and H and no smaller T. Thus T/H<=B(N), where

    B(N)=1 for N<=7;
    B(N)=1+floor((N-5)/3)/(N+1) for N>=8.

This envelope is sharp in the class, witnessed by balanced theta graphs. In particular it holds if each reduced kernel has at most lambda(K)-2 direct edges, where lambda is minimum edge cut. Since reduced kernels have lambda>=3, it holds when there is at most one direct path per noncycle block. More generally the only direct paths that survive cosimplification have singleton series classes (any larger class gets weight at least two), so the conclusion holds even with arbitrarily many original direct paths provided at most one per block belongs to a singleton series class. Duplicate removal and suppression cannot increase the number of direct paths.

Any counterexample to the proposed general finite-order envelope R(N) must therefore admit an equivalent graph with 3-edge-connected kernels and a noncycle block having a kernel cut on which at most one edge is nondirect. Such a cut contains at least two direct edges. This is a genuine necessary obstruction to the deletion/fully-subdivided approach, not a sufficient condition for counterexamples.

## 4. Further use

The reduction replaces all series-equivalent paths by a single aggregate weight without changing either optimization objective. It can substantially shrink finite-rank certificate enumerations and isolate the genuinely direct-edge-dependent part of the unbounded-rank conjecture. The exact tour and LP formulas, block additivity, and fully-subdivided extremal theorem are linked above; the series-capacity argument uses no new optimization theorem. No general solution or original-problem count increment is claimed.
