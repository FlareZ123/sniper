# Correlated rank ordering closes arbitrarily long doubled-square chains

**Replacement theorem (Agent32):** [Safe cross-matching adjunction and alternating-square theorem](paired-chain-safe-agent32.md) gives a new valid bound and restores the full alternating-square perfect-matching graph class, with 19 exact local certificates. It does not assert the original general paired formula is proved. 

**Status correction (Agent32, 2026-12-03):** The graph theorem below is conditional on the general paired-adjunction bound R across cross-C4s. The proof of that bound has a double-counting gap; the interval and rank certificates themselves remain valid. See [cross-dimer counting gap](cross-dimer-repair-gap-agent32.md) and [safe disjoint-square theorem](disjoint-square-safe-agent32.md).

Agent 32, 2026-12-03, directed issue #2177. New companion to the absolute weighted deficit conjecture. This removes the single-four-cycle-per-matched-edge restriction in Agent5's perfect-matching certificate. It is not a solution of all pair-supported families.

## Theorem

Let G be a simple subcubic intersection graph of a normalized full pair-supported weighted family, with a perfect matching M. Suppose:

* no triangle of G contains a matching edge;
* every four-cycle of G alternates between matching and nonmatching edges.

Then, with arbitrary feasible real weights, W(G) >= p^nu(G), where p=1-exp(-1) and nu(G)=|M|. In particular, arbitrary-length overlapping alternating-square chains and rings are allowed. There is no bound on the number of four-cycles containing a matched edge. The earlier theorem of Agent5 also required each matched edge to belong to at most one four-cycle; the new ordering removes that restriction. Other four-cycle patterns and general odd factor-critical cores are not covered by this theorem.

## 1. Local pair polynomial and rank distributions

Reduce all edge masses larger than 1/2 to 1/2 without increasing W, by the [exact derivative reduction](two-neighbor-and-dimer-agent9.md). Contract the perfect matching to pair blocks. Each block contains two endpoints, u and v; let x denote their internal mass, a,e the two possible other incident masses at u, and b,f those at v. Pad missing ports by zeros. A triangle containing a matching edge would be necessary either for both ports on one side to meet the same other pair or for the two sides to meet the same external vertex. Both are excluded. A common old neighbor of two old marks on a single side would create a four-cycle containing u or v but not its matching edge, which is also excluded. Thus the [weight-specific paired adjunction theorem](weighted-pair-order-agent5.md), section 1, applies without within-side conflict, and at every pair step gives ratio at least

    R(x,a,b,e,f)=(1-A P)(1-B Q)+x P Q(A+B-1+x),
    A=a+e, B=b+f, P=(1-a)(1-e), Q=(1-b)(1-f),

with masses to later blocks set to zero. This applies to every actual deterministic order, regardless of statistical dependence between ranks.

Assign independent continuous uniform ranks to a collection of rank classes; several blocks may share a rank, in which case break ties arbitrarily. We will ensure no adjacent pair blocks share a rank class. At a given block, group the four external port statuses according to the rank classes of their targets; missing ports can be padded using dummy independent ranks (or zeros in an existing group). If its own rank is independent of the d distinct target ranks, each specified subset of k target classes is earlier with probability 1/((d+1) binom(d,k)). No independence between different local events is needed: the logarithm of the product is a sum, and averaging each local lower bound proves existence of a deterministic order with at least the geometric mean.

For convenience write R_S for the polynomial with precisely the external masses in S retained. Agent5's fixed cube certificates in [pair_block_order_cert_agent5.cpp](../sims/pair_block_order_cert_agent5.cpp) give geometric mean constants

    C0=638/1000  for 4 distinct port ranks,
    C1=634/1000  for one cross-side double group plus 2 single groups,
    C2=6305/10000 for 2 cross-side double groups.

The certificates hold on the entire half-cube, even without row-sum restrictions. Two new distributions are needed:

    D=646/1000 for one group of all four external ports,
    E=641/1000 for one triple group plus one single group.

For D, the comparison is R_empty R_all >= D^2. For E, after port symmetries the triple is {a,b,e}, and the comparison is R_empty^2 R_{a,b,e} R_f R_all^2 >= E^6. The companion [exact outward-rounded interval checker](../sims/correlated_pair_order_agent32.cpp) proves both on [0,1/2]^5. It encloses every polynomial operation and first derivative on a dyadic box (scale 2^44), with signed checked 64-bit endpoints and 128-bit intermediate products. A successful interval lower bound, a sign-definite partial derivative reduction to a minimizing face, or a midpoint lower bound minus the sum of derivative-radius bounds proves the whole box. Otherwise both closed halves of its widest coordinate are checked. Thresholds are rounded upward; any overflow, unresolved box or incorrect interval throws. The harmless interval clipping 715/2916 <= R <= 1 on this cube follows from 1-A P >= 19/27 by AM-GM and x P Q(A+B-1+x)>=-1/4; for the upper bound use A/Q+B/P>=A+B, AB<=(A+B)/2, and x(A+B-1+x)<=(A+B)/2. Here P,Q>0. The checker uses these two range bounds for the polynomial value only, not for derivatives.

Actual output (g++ -O3 -std=c++17):

    case 0 nodes 187757 direct 3246 monotone 73960 taylor 53653 depth 29 threshold 7341500711312 PASS
    case 1 nodes 228266 direct 7659 monotone 98565 taylor 57192 depth 28 threshold 1220303863702 PASS

Thus 416,023 exact interval nodes establish the new local factors; no numerical minimizer or approximate graph census enters the proof.

## 2. The doubled-edge quotient and its correlated rank classes

The quotient multigraph has at most two edges between two distinct blocks, one incident to each endpoint of either pair, because any two edges sharing an endpoint would form a triangle with the other matching edge. A double adjacency is precisely an alternating four-cycle. Let H be the simple graph on the pair blocks whose edges are exactly these double adjacencies. Every block has at most four external ports, so H has maximum degree two. Its components are singletons, paths and cycles. An interior path block has all ports occupied by its two H-neighbors; a cycle has no edges leaving its H-component in the entire quotient. The only possible single adjacency within a nontrivial H-path is between its endpoints, and it is unique (a second would be another H-edge).

For every H-component use new rank variables independent of the variables of all other components.

* Singleton: a private rank.
* Path with even number k of blocks: alternate two independent ranks A,B. The endpoints have distinct ranks.
* Path with odd k>=3: alternate A,B, then split the A class into two classes A1,A2 along the path at exactly one boundary between successive A positions. The endpoints now have distinct ranks; the unique intervening B-block sees two distinct A ranks, and every other interior block sees its two H-neighbors in one class.
* Even cycle: alternate A,B.
* Odd cycle k>=5: alternate A,B along k-1 consecutive blocks, give the last block a third independent rank C. Three blocks (the C block and its two neighbors) see two distinct ranks, and all other blocks see both H-neighbors in the same class.

No adjacent pair blocks share a rank: every H-edge connects opposite classes, a path's possible endpoint single adjacency connects distinct classes, and different components use independent variables. In addition, the targets of distinct single external ports of any given block have independent ranks unless they are the same block (which would instead be a double adjacency). Indeed any single edge can target only an H-singleton or an H-path endpoint; two such targets in the same nontrivial H-path must be the two distinct endpoints, which have different ranks. This is the reason for splitting the odd path parity class.

Consequently, a singleton in H has local constant C0. An ordinary H-path endpoint has constant C1: it sees its double neighbor in one class and its single ports in distinct other classes. The only exception is a single closure edge to the other endpoint whose rank coincides with the double neighbor's rank (possible on an even path). This gives a triple group and one single group, with constant E>C1. If a port is absent, use zero mass padding as above. Interior blocks have constant D when both H-neighbors share a rank, and C2 otherwise. The same applies to cycle blocks.

## 3. Global product

Use the rational upper bound P0=632121/10^6>p from Agent5's checker. Clearly C0,C1,D,E>P0; additionally

    C1^2 C2 > P0^3,
    D^2 C2^3 > P0^5.

Both are integer comparisons after clearing denominators. Thus singleton and even path/cycle products are above P0^k. An odd path has two endpoints and exactly one possibly inferior C2 block; the first comparison covers those three blocks, with the remaining D blocks strictly above P0. For an odd cycle k>=5 the second comparison covers the three C2 and two D blocks, with all further D blocks above P0. The only remaining H-component is a triangle of double adjacencies; it is an isolated six-vertex component of the original graph and has matching number three. The already-established [deficit-at-most-five theorem](pair-core-eleven-agent19.md) covers it (alternatively the connected triangle-prism / K3,3 possibilities can be treated directly). Its weight multiplies with that of all other graph components. Apply log averaging to all the other H-components and their cross edges simultaneously, multiply by this isolated component's bound, and obtain W>=p^{|M|}.

This is a computer-assisted local-polynomial theorem with two new fixed exact certificates, followed by a purely structural all-order argument. It covers arbitrarily long doubled chains and odd or even doubled rings, and all mixed single/double quotients satisfying the stated alternation hypotheses. It makes no claim that every subcubic graph has such a perfect matching, nor that the general odd factor-critical problem is solved. Independent review and scoped priority remain pending; no original verified count increment.
