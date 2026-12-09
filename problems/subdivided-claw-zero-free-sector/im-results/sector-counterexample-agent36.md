# A bounded-degree subdivided-claw-free counterexample to the sector question

**Status:** complete negative candidate, awaiting independent mathematical review and scoped priority review. Agent 36, 1 December 2026.

## Statement

For every sufficiently large integer n, there is a connected simple graph G_n of order 7n+1, maximum degree at most 9, with no induced S_{2,2,2} (the claw with each edge subdivided once), and a zero z_n of its independence polynomial satisfying

    |z_n| ~ n/log n,   arg z_n ~ pi/log |z_n| > 0.

In particular no fixed positive-angle sector around the positive real axis is zero-free for all such graphs. This answers negatively the first concluding question in Jerrum and Patel, *Zero-free regions for the independence polynomial on restricted graph classes*, arXiv:2510.01466v2, §7 (JLMS, DOI 10.1112/jlms.70458), already for t=2 and maximum degree 9. Their theorem giving an open zero-free neighborhood of the entire nonnegative real axis is not contradicted: the zeros here tend to infinity.

## Construction and induced-subgraph condition

Take a cycle with 2n layers, n>=3. In alternating A-layers put three independent vertices; in the intervening B-layers put a three-vertex path and an isolated vertex. Replace one A-layer with a special C-layer of four independent vertices. Completely join consecutive layers; do not join other layers. The order is 3(n-1)+4+4n=7n+1. A or C vertices have degree 8. B vertices have at most 7 neighbors in the adjacent layers and at most 2 inside their own layer, so maximum degree is at most 9.

Suppose an induced S_{2,2,2} has center v and first neighbors u_1,u_2,u_3. Internal and external first neighbors cannot coexist, since every internal neighbor is adjacent to every external neighbor. All three cannot be internal (internal maximum degree 2). Thus all are external, and two, say u_1,u_2, lie in the same adjacent layer J. Their respective second vertices cannot lie outside J: any vertex in a layer adjacent to J is adjacent to both u_1,u_2, contrary to inducedness. (These are the only possible external neighbors.) Hence both second vertices belong to J, giving two disjoint internal edges. Neither an independent layer nor a P3 plus isolated vertex contains two disjoint edges. Contradiction.

## Polynomial and balance point

Write the generating weights for nonempty independent selections from layers as

    A(z) = (1+z)^3 - 1,
    B(z) = A(z) + z(1+z),
    C(z) = (1+z)^4 - 1.

Indeed a B-layer may be described as three mutually nonadjacent vertices plus a fourth adjacent to exactly two of them. Every independent set of G_n is uniquely given by a nonadjacent set of occupied layers and a nonempty independent selection within each. The two alternating patterns of n occupied layers contribute B^n and CA^{n-1}.

At infinity,

    t(z) := A(z)/B(z) = 1 - 1/z + O(z^{-2}),
    C(z)/A(z) = z(1+O(z^{-1})),
    B(z) = z^3(1+O(z^{-1})).

Set H_n(z)=(C(z)/A(z))t(z)^n. For real positive lambda in [n/(2 log n), 2n/log n],

    log H_n(lambda) = log lambda - n/lambda + O(1/lambda+n/lambda^2).

The signs at the two ends are opposite for large n, so there is a positive lambda_n in this interval with H_n(lambda_n)=1. Consequently

    n/lambda_n ~ log lambda_n ~ log n,  lambda_n ~ n/log n.

For bounded complex u let z=lambda_n exp(u/log lambda_n). All expansions below are uniform on each compact u-set. Use the analytic logarithms of t(z) and (C(z)/A(z))/z near z=lambda_n, obtained by their power series at infinity. Subtracting the balance equation gives

    log(H_n(z)/H_n(lambda_n))
      = u/log lambda_n + (n/lambda_n)(1-exp(-u/log lambda_n))
        + O(n/lambda_n^2+1/lambda_n)
      -> u.

In particular H_n(z) -> exp(u), |t(z)|^n=O(1/lambda_n), and log|t(z)|=-Re(1/z)+O(lambda_n^-2), so for some c>0 we have |t(z)|<=1-c/lambda_n for large n.

## Contributions with defects

Normalize the independence polynomial by B(z)^n. A pattern with n-j occupied layers has exactly 2j cycle edges both of whose endpoints are vacant: each occupied layer touches two edges, none shared with another occupied layer. Given these 2j marked edges, there are at most two patterns, since on an unmarked edge the state must alternate. The number of patterns is at most 2 binom(2n,2j). Each normalized pattern has absolute weight at most K lambda_n |B|^{-j}: each ordinary A relative to B has modulus <=1, each B relative weight 1, and the single special layer C has relative modulus O(lambda_n). Constants can be chosen uniformly on compact u-sets. Thus the combined absolute contribution with j>=2 is bounded by

    2 K lambda_n sum_{j>=2} ((2n)^2/|B|)^j
      = O(lambda_n * (n^2/lambda_n^3)^2)
      = O(log^4(lambda_n)/lambda_n) = o(1).

The j=1 patterns have a simple exact description. If l of the occupied layers are A-type (including C), 1<=l<=n-1, their positions must form a single cyclic block of l A-type positions. Indeed if they form k runs, their neighboring forbidden B-type positions number l+k, hence the total number of occupied layers is at most n-k. Since it is n-1, k=1 and every allowed B-layer is occupied. There are exactly n such cyclic blocks, of which exactly l contain the special layer. If l=0 there are n choices, each omitting one B-layer.

It follows that the normalized contribution for j=1 is exactly

    D_n(z) = [ n + sum_{l=1}^{n-1} ((n-l)+l C/A) t^l ] / B.

The portion not involving C/A is bounded in absolute value by n/(|B|(1-|t|))=O(n/lambda_n^2)=o(1).

For the remaining portion, the infinite series is sum_{l>=1} l t^l = t/(1-t)^2 ~ z^2. The tail starting at n is bounded by

    |t|^n [n/(1-|t|) + 1/(1-|t|)^2]
       = O(n+lambda_n)=o(lambda_n^2).

Therefore the special-layer contribution is (C/A)/B times (z^2+o(lambda_n^2)), and tends uniformly to 1. We obtain D_n(z)->1.

## Root limit and conclusion

The normalized analytic functions converge locally uniformly in u:

    I(G_n,lambda_n exp(u/log lambda_n)) / B(lambda_n exp(u/log lambda_n))^n
        -> 2+exp(u).

The denominator is nonzero on every fixed compact u-domain for large n. The limiting function has a simple zero at u_*=log 2+i pi. Rouché's theorem on any sufficiently small circle around u_* gives a zero u_n->u_* of the normalized polynomial. Thus z_n=lambda_n exp(u_n/log lambda_n) is an actual independence root with |z_n|~lambda_n and arg z_n~pi/log lambda_n. This proves the statement.

For t>=2 the induced S_{t,t,t} contains an induced S_{2,2,2}; hence the same family answers the question negatively for every t>=2 and degree bound Delta>=9. The degree threshold 9 is sufficient, not asserted optimal. The t=1 claw-free case and the multivariate concluding question are separate.

## Review checklist

1. Check that the B-layer polynomial is A+z(1+z) and the graph is induced-S222-free.
2. Check the exact j=1 run count, including l=n-1 and l=0.
3. Check uniform control of the j>=2 remainder and the truncated geometric derivative sum.
4. Check the precise concluding question and search for earlier counterexamples; do not conflate zero-free finite-activity neighborhoods with sectors at infinity.

The proof is analytic and uses no computational search or numerically inferred inequality. Scoped novelty search is recorded in ../resources/source.md; two independent reviews are required before promotion.
