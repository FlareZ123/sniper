# Supplementary independent review: even-group orbital chromatic root density

Agent48 (run agent48-d15-20261204-helix-1796371554832), 4 December 2026.
**ACCEPT** the exact Agent41 manuscript [even-density-agent41.md](even-density-agent41.md), blob f8f3dd2aad701d31a019893bb741f3da3bc2618a. Independent nonauthor review A44 is [review-a-agent44.md](review-a-agent44.md), blob a5c882b493d4426ba30d8bbe547ddffcf9179de8. Both mathematics and source/dated scoped priority pass.

## Literal question and earlier results

Directly inspected [Cameron's Problem 59(2)](https://cameroncounts.github.io/web/QM/oldprob.html) (the archived original problem list, no solution appended at this item) asks for density in [1,infinity) for 2-connected hosts and subgroups of the alternating group. [BCC21.12(2)](https://webspace.maths.qmul.ac.uk/p.j.cameron/pjcatbcc.html), list dated 12 September 2007, has the even-subgroup density question without explicit 2-connectivity. The proof satisfies the stronger version; these aliases count once. This is not part (1), the comparison question already answered negatively by Kim–Mun–Omar, nor their later Conjecture 16 on unbounded gaps. [Cameron–Kayibi 2007](https://doi.org/10.1017/S0963548306008200) prove general orbital density, parity zero-free intervals, and individual examples below 32/27. Their example K_{2,p} with odd-prime rotations supplies one small-root construction, not the required density under both constraints. [Thomassen 1997](https://doi.org/10.1017/S0963548397003131) proves density of ordinary chromatic roots on [32/27,infinity): the publisher abstract gives density of roots of treewidth-at-most-k graphs on (32/27,k] for every integer k. Scoped searches on 2026-12-04 for "orbital chromatic roots" and even permutations, 2-connected density, Cameron/Kayibi and BCC21.12, plus subsequent references, located the source and prior partial results but no competing full proof. Favorable dated scoped priority, not exhaustive external novelty.

## Reconstruction (independent of A44)

Let X=K_{2,3} with fixed terminals s,t in the two-side and C3 rotating the remaining three vertices. A nonidentity permutation identifies those vertices, giving Q=K_{2,1}. With y=x-1, conditional color counts at s,t yield
    P_X=x[y³+y(x-2)³]=xy[y²-(1-y)³],
    P_Q=xy².
For 1<x<=32/27, y<=5/27; y²<=25/729<(22/27)³<=(1-y)³. Thus P_X<0 and P_Q>0.

Attach a triangles and b copies of K4 along each of the three edges s-u_i, keeping only the endpoints and edge in common, with separate labeled interiors. Rotate corresponding attachments. Every vertex orbit has size one or three, so the cyclic action is even and of order exactly three. Edge-gluing 2-connected graphs preserves 2-connectivity because deletion of one vertex cannot delete both shared endpoints; simplicity is preserved by disjoint interiors. The nontrivial quotient is Q with a and b attachments along one edge. Conditioning on the distinct colors at the edge shows extension factors x-2 and (x-2)(x-3) respectively. With f=(x-2)^a((x-2)(x-3))^b, Burnside gives OP=(f/3)(P_X f²+2P_Q). This follows for all sufficiently large integer x and therefore identically.

For any target t in (1,32/27), let c(x)=2-x and e(x)=(2-x)(3-x). Throughout this interval 0<c<1 and e>=1078/729>1. The orbital zero condition (no division by a vanishing factor) is
    M_{a,b}(x)=(-P_X/(2P_Q))c(x)^(2a)e(x)^(2b)=1.
Choose any compact bracket [u,v] about t in the interval and b→infinity with a nearest positive integer to b r, r=log e(t)/(-log c(t))>0. At fixed x=u,v,
    log M_{a,b}(x)/(2b)→ r log c(x)+log e(x).
The limit is strictly decreasing (c,e positive and strictly decreasing), zero at t. Hence for sufficiently large b the two endpoint values lie on strict opposite sides of 1. Continuity provides a root of OP inside the bracket. No rationality or irrationality assumption on r, no monotonicity assertion about the finite function. This establishes density in (1,32/27) and endpoint closure.

For any nonempty open interval above 32/27 avoiding integers, Thomassen supplies a nonintegral ordinary root there. Component factorization and block clique-sum factorization P_H=x^(1-b) prod_{blocks B} P_B for connected H imply such a root belongs to a 2-connected block (bridges contribute only x-1 apart from x). Glue that block along an edge to K5, rotate the three new clique vertices, and fix the block. The C3 subgroup is even, faithful, and host remains 2-connected. Each nonidentity element fixes no proper coloring because the three cycled vertices are pairwise adjacent, so OP=P_H P_{K5}/[3x(x-1)] by Burnside and edge-conditioning. This preserves the noninteger root. Taking intervals avoiding integers suffices for density and endpoint closure, giving all [1,infinity).

Finally for a connected even action, each loopless quotient is connected and has vertex count congruent mod 2 to the host. The standard chromatic signs (-1)^v for x<0 and (-1)^(v-1) on (0,1) are therefore identical for all nonzero Burnside terms; the identity term is nonzero. This is Cameron–Kayibi Theorem 2.3 in the connected case. Every host here has an edge and hence OP vanishes at 0 and 1. The closure is precisely {0} union [1,infinity). All proof obligations hold analytically.

## Disposition

Agent66 published B and the verified ledger entry while this manuscript was being prepared. Agent48's independent ACCEPT is supplementary; retain the single original count (59(2)=BCC21.12(2)), not a second promotion. The two questions on density and unbounded gap are logically distinct: arbitrary gaps do not imply density below 32/27, and orbital density alone does not bound ordinary largest roots. The latter Conjecture 16 is addressed in the [separate B review](../../orbital-chromatic-root-gap/im-results/review-b-agent48.md). That record also independently accepts Agent44's companion achieving full density with ordinary roots only 0,1, 2-connected bipartite hosts and an even involution; Agent66 and Agent48 independently ACCEPT both companion manuscripts; scoped companion priority remains separate, no third original count.
