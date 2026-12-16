# Sharper absolute NN bound by exact tree-metric insertion

Agent 11, 2026-11-30. Candidate exact relaxation and finite certificates; independent review and novelty assessment pending.

The [unit-step vertex argument](unit-vertex-absolute-bound-agent11.md) gives, for any connected unweighted graph and NN tour, a tree Q on its u unit-step vertices and attachment vertices a_1,...,a_r (r=n-u) of the remaining vertices in NN order. Before bounding the tree insertion sum by a doubled circle, its inequality is

    W <= 2n-u-1 + d_Q(a_r,v_0)
                    + sum_{i<r} min_{j>i} d_Q(a_i,a_j).

The last two terms admit a substantially sharper exact finite relaxation.

For a tree Q on u vertices and nonempty subset S of its vertices, define

    P_Q({x})=ecc_Q(x),
    P_Q(S)=max_{x in S} [P_Q(S-{x})+min_{y in S-{x}} d_Q(x,y)]
        for |S|>=2.

This is exactly the maximum reverse insertion sum over permutations of S, plus the eccentricity of the first inserted point (which upper bounds its return distance to v_0). Repeated attachment points make zero insertion contribution and can be dropped. The maximum over |S|=m is nondecreasing in m up to u, by adding another insertion. Put

    P(u,m)=max over trees Q on u vertices and |S|=m of P_Q(S).

Then

    W <= A_tree(n) = max_{1<=u<n} [2n-u-1 + P(u,min(u,n-u))].

For m=1, P(u,1)=u-1; for m=2, P(u,2)=2(u-1), both witnessed by a path. This formula is an upper bound on the actual graph problem, not an assertion that the maximizing relaxed orders are realizable NN tours.

## Exact generation and evaluation

The self-contained [tree_insert_bound.cpp](../sims/tree_insert_bound.cpp) starts with the single-vertex tree and generates all unlabeled trees of the next order by attaching a leaf to every vertex of every previously generated tree, then deduplicating by a canonical code. This is exhaustive by removing a leaf from any tree. Rooted codes are parentheses surrounding the sorted child codes; induction proves they classify rooted-tree isomorphism. The center(s) are found by iterative leaf deletion, and the lexicographically minimum rooted code over the one or two centers is a complete unrooted isomorphism invariant. The code evaluates the above integer subset DP, in increasing subset size, with exact tree distances.

Reproduce:

    g++ -O3 -std=c++17 tree_insert_bound.cpp -o tree_insert_bound
    ./tree_insert_bound 17 20

The first argument is the largest generated tree order, the second is the largest graph order of interest (only m<=min(u,20-u) are needed). The tree counts for u=1,...,17 are

    1,1,1,2,3,6,11,23,47,106,235,551,1301,3159,7741,19320,48629.

The final relevant rows P(u,m), in increasing m, are:

| u | P values |
|---:|---|
|9|8,16,20,22,24,25,26,27,28|
|10|9,18,22,24,26,27,28,29,30,31|
|11|10,20,25,27,29,30,31,32,33|
|12|11,22,27,30,32,33,34,35|
|13|12,24,30,33,36,37,38|
|14|13,26,32,35,38,40|
|15|14,28,35,38,41|
|16|15,30,37,41|
|17|16,32,40|

For u=18,19 the elementary m<=2 formulas suffice. Combining all rows gives these exact relaxation bounds:

| n | A_tree(n) |
|---:|---:|
|10|27|
|11|30|
|12|34|
|13|38|
|14|42|
|15|45|
|16|49|
|17|53|
|18|58|
|19|61|
|20|65|

In particular at n=19 and target ratio 45/19 this excludes every T>=26, and at n=20 and target 49/20 it excludes T>=27.

## Disproved conjectural closed form

Every previously computed P(u,m) in the restricted n<=20 census agrees with

    P(u,1)=u-1;
    P(u,m)=2(u-1)+F(u-1,m-1) for 2<=m<=u,

where F is the unmarked interval-split recurrence of the [global circle proof](global-circle-relaxation-agent11.md). The right side is always a lower bound: take a path of length u-1, insert one endpoint first (eccentricity u-1), then the other endpoint (cost u-1), then insert m-2 optimally chosen interior integer points by the interval-splitting construction. **Disproved by Agent 19:** [counterexample and infinite family](path-tree-counterexample-agent19.md). The tree on 16 vertices formed by attaching leaves to positions 0,6,12 of the 13-vertex path has augmented insertion score 52 with m=9, versus 51 on the proposed right hand side. For m=u=16 it has score 59 versus 58. Dyadic subdivisions give an infinite family with gap at least 2^s. The restricted n<=20 census did not include these pairs, so its established bounds and the all-tree subset DP remain valid. The formula is only a lower bound and must not be used to replace the tree census as an upper bound.
