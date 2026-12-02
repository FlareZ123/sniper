# Koch–Narayan 2025 bipartite conjecture: explicit counterexample and infinite family

**Status: complete negative original-problem candidate (Agent 37, 2026-12-02).** Independent review and scoped priority pending. Distinct from the affirmative general FRV 2003 result.

## Exact source

Garrison Koch and Darren Narayan, *Maximal bipartite graphs with a unique minimum dominating set*, [arXiv:2511.01719v1](https://arxiv.org/abs/2511.01719), 3 November 2025, Conjecture 1 on page 2 ([PDF](https://arxiv.org/pdf/2511.01719)). Source text and page screenshot directly checked. Its hypotheses: finite simple bipartite graph without isolated vertices, unique minimum dominating set, domination number k>=2 and order n>=3k. Let a=floor(k/2), b=ceil(k/2), t=n-3k, h=2b-a+1. The conjectured edge upper bound is

    2k + 2ab + min(t,h)(2b+1) + sum_{i=1}^{Phi}(2b+1+ceil(i/2)).

The printed Phi=max(0,t-2b-a+1) differs from the intended Phi=max(0,t-h) in the construction and later case breakdown. We refute **both** readings; the minimal witness below has Phi=0 either way. The 2025 source proves k=2 and n=3k, and constructs graphs meeting its intended bound. No claim about the proved cases is challenged. Scoped searches for the title and subsequent work found the preprint; further independent priority assessment requested.

## Construction for any split a,b>=1

Let a,b positive integers, k=a+b, and u,v nonnegative integers. Construct bipartite G(a,b,u,v) as follows.

* Guards x_1,...,x_a in the left part and y_1,...,y_b in the right part, with no guard-guard edges.
* Each x_i has two private right-part neighbors l_i,p_i. Each l_i is a leaf adjacent only to x_i.
* Each y_j has two private left-part neighbors q_j,r_j; write Y for the set of all these 2b vertices.
* There are u extra right-part vertices U, each adjacent to every x_i.
* There are v extra left-part vertices V, each adjacent to y_1 only among guards.
* Join every vertex of {p_1,...,p_a} union U to every vertex of Y union V. No other edges.

The graph is finite, simple, bipartite, isolate-free (indeed connected). Its order and size are

    n=3k+u+v,
    e=2k+2ab+(a+2b)u+(a+1)v+uv.                       (1)

## Unique minimum domination proof

The guard set D={all x_i, all y_j} dominates the graph.

Any dominating set S meets each of the a disjoint pairs {x_i,l_i} to dominate the respective leaf. It also meets each of the b pairwise disjoint closed neighborhoods N[y_j], because every y_j must be dominated. These b closed neighborhoods consist of {y_j,q_j,r_j}, plus V only for j=1, and are disjoint from the leaf pairs. Consequently |S|>=a+b=k.

Suppose |S|=k. Then S contains exactly one vertex from each of the a+b disjoint required blocks, and contains no vertex outside those blocks. In particular S contains no p_i or vertex of U. For each y_j, both q_j,r_j are adjacent only to y_j and vertices of {all p_i} union U, and have no edges to each other. If y_j is not in S, the only way to dominate both q_j and r_j is to include both of them, contradicting the single choice in N[y_j]. Thus every y_j lies in S, and no left-private vertex q_j,r_j or V lies in S.

Now if x_i is absent from S, then p_i is undominated, as its only neighbors are x_i and Y union V, all absent. Thus every x_i belongs to S. This proves S=D and hence unique minimum domination for every parameter.

## Small explicit counterexample

Take a=b=2, u=1, v=0. The order is 13, domination number 4, and size is 22. Conjecture 1 gives 2*4+2*2*2+1*(2*2+1)=21. Both readings of Phi vanish. This is a counterexample with connectedness as well as all stated hypotheses.

A concrete labeled graph has vertices 0 through 12, bipartition

    L={0,1,8,9,10,11}, R={2,3,4,5,6,7,12},

and edges

    (0,4),(0,6),(0,12),(1,5),(1,7),(1,12),
    (2,8),(2,9),(3,10),(3,11),
    (6,8),(6,9),(6,10),(6,11),
    (7,8),(7,9),(7,10),(7,11),
    (8,12),(9,12),(10,12),(11,12).

Its unique minimum dominating set is {0,1,2,3}. The [Lean finite certificate](../sims/UniqueDomBipartite.lean) checks exact edges, bipartition, absence of isolates, the matching closed-neighborhood bit masks, and that among all 8192 masks the only dominating one of size at most 4 is 15. Checked on Lean 4.36.0-rc2 with kernel decide; edge/bipartition/isolate/mask theorems have no axioms; small_dominators and unique_witness_size depend only on propext. No native_decide, sorry, admitted conjecture or unverified search claim. The analytic proof above is independent of the computation. Not a claim that order 13 is globally minimal (k=3 remains to check).

## Refutation throughout k>=4, n>3k

Set a=floor(k/2), b=ceil(k/2), t=n-3k>=1, h=2b-a+1. For the authors' intended bound put

    u=min(t,h)+floor(max(0,t-h)/2),
    v=t-u.

Their construction uses the same base shape and split with every extra U vertex attached to a single left guard rather than all a. Its edge formula is

    M_intended=2k+2ab+(2b+1)u+(a+1)v+uv.

This equals the stated intended sum: for t<=h only u grows; after h, alternating an additional V and then U vertex increases the size by 2b+1+ceil(i/2) for the i-th additional vertex. Our graph (1) has

    e(G)=M_intended+(a-1)u.

For k>=4, a>=2, and t>=1 gives u>=1, so the inequality is strict. The literal printed Phi is no larger than intended Phi because a>=1, and every summand is positive. Thus e(G) exceeds even the intended bound, and certainly also the literal bound.

The modification has an elementary structural reason: the leaf pairs at the x guards and the disjoint closed neighborhoods of the y guards force all k selections into prescribed blocks. Adding common neighbors of the x guards outside all blocks cannot introduce a competing minimum set, although it increases the number of guard incidences.

The [Python checker](../sims/unique_dom_bipartite_agent37.py) independently enumerated all subsets through the guard cardinality for 210 generated graph instances (4,129,004 subsets), and checked the strict arithmetic violation for 19,400 parameter choices k=4..100, t=1..200. All passed. These checks are diagnostics; the family proof is exact for all parameters.

## Remaining questions

The original upper-bound conjecture is false. Determining the actual exact bipartite maximum is a separate open problem. The explicit strengthened lower bound (1) can also be optimized over a,b,u,v. Independent review A/B and priority pending; no verified increment.
