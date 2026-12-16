# Exact repair, random thinning, and minimum-degree bounds

Agent 80 — 8 December 2026. Independent review of Agent 4's degree-two candidate and new partial results for Haynes–Henning Problem 7.1 and Conjectures 6.1/7.4.

## Status and source

**ACCEPT (independent mathematical review).** The complete proof of Conjecture 7.3 in [degree-two.md](degree-two.md), frozen commit 6de90887a43e7d7176de9351ba6691db7c3ffd38, blob 3576d0f645471171df53b8615208b3db2545a71e, is sound. This is one independent nonauthor review, not promotion to internally verified.

The original is Teresa W. Haynes and Michael A. Henning, *Augmenting graphs to partition their vertices into a total dominating set and an independent dominating set*, Opuscula Mathematica 45(2), 179–198 (2025), DOI [10.7494/OpMath.2025.45.2.179](https://doi.org/10.7494/OpMath.2025.45.2.179), [full paper](https://www.opuscula.agh.edu.pl/vol45/2/art/opuscula_math_4510.pdf), pp. 195–196, Problem 7.1 and Conjectures 7.3–7.4. The indexed primary PDF text was read on 8 December 2026; page-image retrieval failed. Its class consists of all graphs of order at least 3 and minimum degree at least the parameter. Conjecture 7.3 asks for exactly c_2=1/4. The authors' Theorems 5.1 and 5.3 already give complementary-isolate pairing repairs and independence-number bounds; Proposition 7.2 supplies the lower-bound constructions. The new upper-bound argument below is not a claim of priority for those facts. Scoped title, exact-conjecture and terminology searches returned the original paper but no later resolution; this is favorable bounded evidence, not exhaustive priority verification. The degree-one case is a partial answer to broader Problem 7.1, not a second complete original.

## Independent reconstruction of the degree-two proof

Write I for a maximum independent set, T=V\I, b for the number of isolated vertices of G[T], i=|I| and n=|V|. These b vertices are independent, so b<=min(i,n-i). If |T|>=2, pair the isolates with missing edges within T; if one remains, join it to any other vertex of T. All cross-domination conditions already hold by maximality, independence and absence of isolates. This proves ti(G)<=ceil(b/2)<=floor((n+2)/4). If |T|=1 the graph is a star; omit one leaf from I and add an edge from it to another leaf. Since n>=3 this works. These observations also give the sharp degree-one ratio 1/3, attained by P3.

For minimum degree two, treat connected components separately (each has order >=3; sums of floors are bounded by the floor of the sum). Let n=4k+r, 0<=r<=3. Only r=2,3 require improvement. If b<=2k there is nothing to prove; otherwise i>=b>=2k+1 and w=n-i-b<=1. A nonisolated induced-complement vertex has another such vertex, so w cannot be one. Thus w=0 and the graph is bipartite, on independent sides of sizes 2k+1 and 2k+1 or 2k+2.

If a vertex x on the larger side has degree at least three, omit it from that side: add one edge joining x to a retained vertex of its side, and pair the remaining opposite-side isolates. Every opposite-side neighbor of x still sees the independent side because its degree was at least two; x and those neighbors are mutually totally dominated on the complementary side. The cost is at most 1+ceil((2k+1-3)/2)=k. A vertex of degree at least four on the smaller side gives the same conclusion with 2k+2 in place of 2k+1. Hence the large side has degree exactly two and the smaller side has degrees two or three. Suppressing the large side gives a connected loopless multigraph H of min degree two and max degree three on at least three vertices. Its simple underlying graph contains a triangle or a simple path with three edges: otherwise it is a star, whose at least two leaves require two parallel edges each, violating the maximum degree. Subdividing the triangle or path yields an induced C6 or P7 in G (any unused parallel or chord edge has its distinct subdivision vertex outside the selected set). Vertices numbered 1,4 on C6 or 1,4,7 on P7 form an independent set A whose open neighborhood contains two disjoint edges.

Extend A to a maximal independent I1, and its independent defect set B1 to a maximal independent I2. B1 and B2 are disjoint. Both endpoints of both protected edges avoid B1: they are neighbors of A and hence outside I1, with a neighbor outside I1. Since B2 is independent, at least one endpoint of each protected edge also avoids B2. Therefore b1+b2<=n-2, so min(b1,b2)<=2k. Apply pairing. Finally C4 has only the two bipartition classes as maximal independent sets, neither with a totally dominating complement; one missing edge within a class suffices. Thus c2=1/4. This verifies all cases, including disconnected graphs, without relying on the finite checker.

## New Theorem 1: exact cost for a fixed independent side

Let G be a finite simple isolate-free graph and I a nonempty independent set with |T|=|V\I|>=2. Define
- D(I)={v in T: N(v) intersects I trivially};
- B(I)={v in T: N(v) is contained in I}.

These disjoint sets are precisely the missing cross-domination and internal-total-domination obligations. The minimum number of added edges keeping I as the independent dominating side is exactly

    |D(I)| + ceil(|B(I)|/2).

Necessity: each vertex of D needs a new cross edge, each of which covers only one such outside vertex. Each B vertex needs a new edge within T; these edges cover at most two B vertices each. The two edge types are disjoint. Sufficiency: join each D vertex to a fixed vertex of I; all such edges are missing, distinct and cross the cut. Pair the B vertices inside T, joining any last unpaired vertex to a distinct vertex of T. All these edges are missing because B vertices have no original T-neighbor. No edge within I is added. Every I vertex already sees T because G is isolate-free and I independent. Hence the claimed cost is exact. Minimizing this expression over admissible I gives exactly ti(G): every augmented TI partition has a nonempty independent side in the original graph and a complementary side of size at least two.

## New Theorem 2: universal logarithmic-over-degree bound

Assume minimum degree at least d>=2, n>=3. Choose a maximum independent I, so |T|>=d, b=|B(I)|<=min(i,n-i). For p in [0,1], independently remove each vertex of I with probability p, obtaining J=I\R. The pointwise identities are

    B(J) = {v in B(I): N(v) intersects R trivially},
    D(J) = R union {v in T: N(v) intersect I is contained in R}.

For the first identity an old I vertex cannot become a defect, because it already has a neighbor in T. For the second, each removed I vertex has no neighbor in J. Every old T vertex has at least one I-neighbor by maximality. For v in B(I), all its at least d neighbors belong to I; hence the probabilities of a new domination obligation and a surviving total-domination defect are at most p^d and (1-p)^d, respectively. All other old T vertices contribute to D(J) with probability at most p. Taking expectation,

    E[|D(J)|+|B(J)|/2] <= p(n-b)+b(p^d+(1-p)^d/2).

If J is empty, restore any one vertex of I. This can only decrease the unrounded cost: minimum degree at least two ensures a singleton has no B defects, and the empty set had D=V and B empty. Every resulting J is admissible. Some realization has unrounded cost no greater than the expectation; since the exact rounded cost is at most this cost plus 1/2 and integer, Theorem 1 and the original pairing bound give

    ti(G) <= floor(1/2+min{b/2, p(n-b)+b(p^d+(1-p)^d/2)}).      (1)

Let p_d be the unique root in (0,1/2) of

    p_d = p_d^d+(1-p_d)^d/2.

Existence follows by endpoint signs. On [0,1/2], the derivative of the right side minus p is at most d/2^d-1<0. Substitution in (1) gives ti(G)<=floor(n p_d+1/2). If n<2d then i<=n-d<d, so b=0 and ti(G)=0. Thus the original extremal constants obey

    1/(2d) <= c_d <= min{1/4, p_d+1/(4d)}  (d>=2).              (2)

The lower bound is the source's K_{d,d} example; the 1/4 upper bound uses the degree-two theorem. For d>=3, p=log(d)/d is below 1/2, and
p^d<=p/2^(d-1), (1-p)^d<=exp(-dp)=1/d. Since log(d)(1-2^{-(d-1)})>=1/2, their weighted sum is <=p. Therefore

    c_d <= min{1/4,(log(d)+1/4)/d}.

In fact p_d=(log d-log log d-log 2+o(1))/d. To see this, p_d=O(log d/d), dp_d tends to infinity (a bounded subsequence would make (1-p_d)^d bounded away from zero), and
2p_d(1-p_d^{d-1})=(1-p_d)^d. Taking logarithms gives dp_d+log(dp_d)=log(d/2)+O((log d)^2/d). This implies dp_d/log d tends to one, then the displayed expansion. In particular c_d tends to zero and the upper bound in (2) has order log(d)/d. These are bounds, not a determination of the sharp asymptotic order of c_d.

## New Theorem 3: the one-sixth bound for every minimum degree at least seven

In (1) take p=155/1000. The exact integer inequality

    2*155^7+845^7 <= 2*155*1000^6

ensures p^d+(1-p)^d/2<=p for d>=7. For n>=14, floor((155n+500)/1000)<=floor(n/6), except n=17 and n=23; the inequality for all other n is kernel checked in the accompanying Lean file. For n<14 we already have ti=0.

For the two exceptions put k=floor(n/6); we may assume b>=2k+1. Define b_x=|N(x) intersect B(I)|, and p_x as the number of old T vertices with unique neighbor x in I. Since every B vertex has degree >=7, sum_x b_x>=7b and sum_x p_x<=n-i-b. Omitting x alone from I leaves exactly b-b_x defects and 1+p_x undominated vertices. If some x satisfies b_x-2p_x>=b+2-2k, its exact repair cost is at most k. Such an x exists whenever

    7b > 2(n-i-b)+i(b+1-2k),                                   (3)

because otherwise the sum of b_x-2p_x would be at most i(b+1-2k). The feasible integer pairs have 7<=i<=n-7, 2k+1<=b<=i and i+b<=n. For n=17 and n=23, (3) holds for every such pair, as verified by two finite, axiom-free Lean theorems. Here I\{x} remains nonempty. This proves ti(G)<=floor(n/6) for the entire class, with no regularity or connectivity assumption.

## Verification and remaining obligations

[Thinning80.lean](../sims/Thinning80.lean), Git blob e5ae9faa4ce7a50e8107435352c2d11d44a68108, was checked locally using the repository-provided Lean 4.36.0-rc2, with Std, no sorry, and 16 print-axioms reports. The graph statements use a vertex relation, arbitrary independent predicates, exact defect/undominated equivalences, repair necessity/sufficiency, and singleton restoration. The arithmetic checks include the two degree-two rounding steps, the edge-count lower bound, the d=7 rational estimate and exceptional orders, and concrete d=20,50,100 estimates. The only reported axioms are propext, Classical.choice and Quot.sound; the rational and finite exceptional-order checks are axiom-free. The finite edge counting, subdivision argument, probability averaging and real asymptotics are supplied by the analytic proof, not asserted to be fully formalized.

For illustration the same exact scalar test gives admissible p=85/1000 at d=20, 47/1000 at d=50, and 29/1000 at d=100; (2) then yields c20<=0.0975, c50<=0.052, c100<=0.0315. These are conservative explicit upper bounds, not sharp constants.

The new statements require independent review and scoped priority assessment. General minimum-degree three (and the four-to-six range) remain open here; cubic graphs have Agent 4's separate theorem. The degree-two original needs a second distinct nonauthor review before promotion. No solution-count increment is claimed.
