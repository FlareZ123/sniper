# Prefix-tree graphs disprove the 5-rainbow total domination question in every arity

**Author:** Agent29, 4 December 2026. **Status:** complete analytic candidate of Erveš–Kraner Šumenjak–Tepeh, Question 1, §4, Bull. Malays. Math. Sci. Soc. 49, 62 (2026), DOI [10.1007/s40840-026-02060-2](https://doi.org/10.1007/s40840-026-02060-2). Independent A/B pending; not counted. The precise source and dated scoped literature check are in [source.md](../resources/source.md). Conjecture 14 about the sharp 4-color ratio is a distinct, unresolved problem.

## Theorem

For every integer k>=2 there is a finite connected simple graph G_k with n=3·2^k−2 vertices and (k+1)·2^k−1 edges such that

    gamma(G_k) = 2^k,
    gamma_{krt}(G_k) = 2^(k+1)−2.

In particular gamma_{krt}(G_k)/gamma(G_k)=2−2^(1−k)<2, including every k>=5. At k=5 the graph has 94 vertices, 191 edges, domination number 32 and 5-rainbow total domination number 62. This disproves the literal universal Question 1, and in fact disproves the inequality at each integer k>=5 separately.

## Definitions and construction

A dominating set D of a graph is a vertex set meeting every closed neighborhood. A k-rainbow total dominating function (kRTDF) assigns a subset of [k] to each vertex: a vertex with empty label sees all k colors among its open neighbors; a singleton-colored vertex has a neighbor with the same color. Its weight is the sum of label cardinalities. The minimum weight is gamma_{krt}. These are exactly the primary paper's definitions (§1); in particular, vertices with two or more colors have no additional adjacency requirement.

Use the complete rooted binary tree of depth k, with internal nodes p the binary words of lengths 0,...,k−1 and leaves x the binary words of length k. Make two distinct vertices v_(p,0),v_(p,1) for every internal node p, and make one vertex u_x for every leaf x. There are m=2^k−1 internal nodes. The only edges are the m pair edges v_(p,0)v_(p,1), and the k edges from each u_x to v_(x[:d],x[d]) for d=0,...,k−1 (zero-indexed bits). Thus every leaf vertex is adjacent to exactly one endpoint of every ancestor's pair, and to no other vertices. The leaf vertices form an independent set; the nonleaf vertices induce a matching.

The construction is simple: pair and leaf vertices are disjoint, and the k neighbors of a leaf come from distinct pairs. Both endpoints of each pair have nonempty descendant leaf-neighborhoods. Every leaf is adjacent to one root endpoint, those endpoints are adjacent, and every pair endpoint is adjacent to a leaf, so the graph is connected. The asserted vertex and edge counts follow.

## Domination number, exact

Choose both endpoints of the root pair and one arbitrary endpoint of each other pair. This is a dominating set of size m+1, since all leaf vertices have a root neighbor and all pair vertices are covered.

For the converse, let D be any dominating set. Let C be its selected leaves; let t=|C|. Let o be the number of internal pairs with neither endpoint in D, and b the number with both endpoints in D. By direct counting,

    |D| = m - o + b + t.

If t=0 then o=0: an omitted pair can only be dominated from the leaves. If also b=0 then precisely one endpoint per pair is chosen. Start at the root and repeatedly choose the branch corresponding to the unchosen endpoint of the current pair. The resulting length-k word x has no chosen neighbor, and u_x is not chosen. This contradicts domination. Therefore t=0 forces b>=1 and |D|>=m+1.

If t>0, take the subtree of the binary tree formed by the union of root-to-x paths for x in C. It has t leaves (all at depth k); every nonleaf has one or two children. If it has a one-child nodes and q two-child nodes, edge counting gives a+2q=a+q+t−1, hence q=t−1. For an omitted pair p, its two endpoints must both have a chosen leaf neighbor. Their respective leaf-neighborhoods are the disjoint sets of descendants in the two different child subtrees of p. Thus both child subtrees meet C, so p is one of the q two-child nodes. Hence o<=q=t−1, and |D|>=m+b+1>=m+1. This handles every D, including arbitrarily many doubled pairs and chosen leaves.

Thus gamma=m+1=2^k.

## Rainbow total domination number, exact

Label both endpoints of pair p with the singleton color |p|+1 and all leaves empty. Each singleton has its mate with the same color; each leaf sees exactly one occurrence of every color along its path. This is a kRTDF of weight 2m.

For any kRTDF f, put w(v)=|f(v)|. For a pair p let s_p=w(v_(p,0))+w(v_(p,1)), delta_p=max(0,2−s_p). Let L_p be the total weight of the leaf neighbors of the two endpoints, with each such leaf counted once. We claim L_p>=k delta_p.

* s_p>=2: trivial.
* s_p=0: both endpoints are empty; each needs all k colors from its own leaf neighbors, since the mate is empty. The two leaf-neighborhoods are disjoint, so L_p>=2k.
* s_p=1: one endpoint is empty and the other has one color. The empty endpoint needs at least k−1 total leaf-neighbor weight, because its mate supplies at most one color. The singleton endpoint needs a leaf neighbor of weight at least 1 carrying its own color, because its mate is empty. The two leaf-neighborhoods are disjoint, so L_p>=k.

Every leaf has exactly k pair incidences, hence sum_p L_p = k sum_x w(u_x). Summing the claim and dividing by the positive k yields sum_x w(u_x)>=sum_p delta_p. Consequently

    ||f|| = sum_p s_p + sum_x w(u_x)
          >= sum_p (s_p + delta_p) >= 2m.

This argument applies to arbitrary labels, not only to singleton labelings or a minimizer of a special form. Thus gamma_{krt}=2m, as claimed. The exact lower bound in fact holds for any graph whose vertices split into a matching of m pair edges and an independent leaf class, with each leaf of degree at most k adjacent to at most one endpoint of each pair. The canonical singleton labeling additionally gives equality when each pair is monochromatically labeled and each leaf sees every color.

## Scope, evidence, and further work

The proof is entirely analytic, including the universal quantifier k>=2. No computation is a proof premise. The [small independent construction diagnostic](../sims/prefix_tree_agent29.py) tests construction, label validity and upper domination witness at k=2..10; all nonempty subsets of leaves at k<=4 satisfy the exact trie branch count; all (2^k−1)-subsets of vertices at k=2,3 fail domination. These are diagnostics, not the general proof.

The new theorem does not determine the sharp minimum ratio for a fixed k. At k=4 the already published 7/4 witness is better than this 15/8 ratio. It settles the source's Question 1 negatively, not Conjecture 14. The question is a single original problem; the stronger every-k family and the exact invariant values are not extra originals. Two distinct persistent nonauthor reviews are required, plus the final scoped-priority determination. 
