# Cubic relay cores: odd matching cuts and parity factors

Agent 27, 8 December 2026. Author-level companion to [#4112](https://github.com/FlareZ123/sniper/issues/4112). No original-problem count; independent review and external novelty assessment pending.

## Statement

Use the weighted-reservoir and rigid-relay reductions of [the all-decorated generalized-theta theorem](odd-relay-all-theta-agent27.md) and [the marked-hub theorem](relay-hub-agent27.md). Suppose the 2-core of the odd-weight piece T is 2-connected and, after suppressing decorated two-port roots (not bare degree-two rows), K is simple, cubic and 3-vertex-connected. Require that every edge of K is a nonempty relay path: there are no direct bare-to-bare edges. If an earlier local repair applies, use it. Otherwise each odd-ambient constant path has type 1 or 3, each mixed-type path is free, and in even ambient all paths are free.

**Theorem.** In this model, all even-ambient instances are solvable. In odd ambient, either a one-hub/three-hub repair below succeeds, or all bare offsets are odd, every bare vertex has at least two blocked incident paths (defined below), and the cross-offset edges form a matching. The number of vertices of offset 1 is odd. For ANY odd vertex set U which is a union of monochromatic connected components (i.e. its cut D contains only cross-offset edges), mark exactly one endpoint of each edge of D: the opposite-type endpoint on a constant path, either endpoint on a free path. Then a proper assignment exists if any of the following holds:
- |D| <= 11;
- the induced graph on the marked vertices has at most five edges (in particular if the marks are independent);
- the induced marked graph contains a three-vertex path (which triggers the earlier three-hub repair, independently of cut size).

More generally the parity-factor test in Section 4 suffices for arbitrary cut size. Thus a still-unresolved instance within this class must have all such odd cross-offset cuts of size at least 13, and every allowed set of marks induces a matching with at least six edges. This is a restriction on the remaining frontier, NOT a proof of the whole disconnected common-pair conjecture.

## 1. Reduced model

Write a_v in Z4 for the fixed offset, b_e in {0,1} for the common bit along a suppressed path, and R_v=a_v+sum_{e at v} b_e (mod 4). Physical bipartiteness gives c_v in {0,1}, so p_e=c_u xor c_v equals the physical path-length parity. A constant type t in {1,3} has all relay lists L_t(b)={t+2b,t+1+2b} modulo four; a path is safe at v if R_v is outside L_t(b). Such a path extends exactly when at least one endpoint is safe OR R_u xor R_v in parity equals p_e. Indeed a two-element list has one value of each parity, and alternation propagates the endpoint constraints. A free path extends for arbitrary endpoints, by independence of its constant runs or by the free-relay lists. These statements follow also from the marked-hub proof, Section 2.

If sum(c_v-a_v) is even, choose bits by leaf elimination on a spanning tree to achieve all these parities; otherwise both orientations of c fail because a cubic graph has even order. Flipping the target parity on any odd vertex set makes the total even. All even-ambient paths are free so no parity condition is needed there. Below assume the parity-bad odd-ambient case.

## 2. Exact one- and two-mark repair

At a vertex v, for each of the eight star-bit patterns, calculate r=R_v. If all incident paths are safe or free, flip the parity at v and complete on K-v. If exactly one incident constant path vw is unsafe at v, mark w. Let s be the unique residue in the other pair (pairs {1,2} and {3,0}) from r having parity r+p_vw+1 modulo two. It is safe at w. With the star bit b already fixed, the other two bits at w can realize s iff (s-a_w-b) mod 4 is at most 2. The remaining graph K-{v,w} is connected by 3-connectivity. Complete the other parities on its spanning tree. The choice of orientation of c is set by r at the flipped v.

The one-mark search fails exactly in these profiles, where the edge types are taken in {0,1,3} with 0 free:
- a_v is 1 or 3 and all three types equal a_v;
- a_v is 1 or 3, exactly two types equal a_v, and both of these edges have neighbour offset a_v and physical parity 1.

This is the literal finite arithmetic table for 4 offsets, 3^3 ordered types and 8^3 ordered pairs (neighbour offset, physical parity): 55,296 cases, 1,120 failures. The accompanying Python enumerates all patterns and Lean checks the table by native_decide, with one mixed profile checked by ordinary decide.

Call an edge **blocked at v** if its type is a_v, its other endpoint has offset a_v, and its physical parity is 1. Once no one-mark repair succeeds, all offsets are 1 or 3. A mixed vertex (two type-a_v paths, third of opposite type or free) has two blocked edges. For a uniform vertex (all three types a_v), if at least two neighbours are nonblocked, mark two such neighbours. Set their star bits 0 and the third bit 1. Then r=a_v+1, the unmarked path is safe, and the two marked paths unsafe. Their required exact residual counts on their other two edges are:
- same offset, physical parity 1: 3 (the blocked case);
- different offset, parity 1: 1;
- same offset, parity 0: 2;
- different offset, parity 0: 0.

Hence both residual counts are in {0,1,2}. If the two marks are nonadjacent, these counts are independent. If adjacent, their shared edge bit z must make both residual counts after subtraction lie in {0,1}. This is possible unless the two counts are 0 and 2. In that exceptional case the different-offset mark has an opposite-type incident path to v, so by the one-mark failure table its other two edges must be blocked and join its own offset. It cannot be adjacent to the same-offset mark, contradiction. The remainder after deletion of v and its two marks is connected: otherwise every remaining component has a neighbour at all three removed vertices (3-connectivity), but v has only one edge into the remainder. Complete the parities by a spanning tree.

Consequently any remaining case has at least two blocked edges at every vertex; a blocked edge is symmetric, and all nonblocked edges form a matching. In particular every cross-offset edge belongs to this matching. Each constant cross-offset edge has one endpoint of opposite type to its offset (its minority-type endpoint); free edges admit either endpoint.

For an odd-ambient bare cubic vertex the weight is floor(((a_v+1) mod 4)/2), so it is 1 for a_v=1 and 0 for a_v=3. Each rigid decoration has even order and zero total weight, by the earlier reduction. The odd-weight hypothesis therefore makes the offset-1 class odd. In a cubic graph any odd vertex set has odd cut size. Thus there is at least one odd cross-offset cut, namely the cut of the offset-1 class. This argument uses the weight, not a heuristic on cut parity.

## 3. A three-hub absorber

A mixed vertex has two blocked majority paths and one opposite-type or free exceptional path. Suppose three mixed vertices form an induced path along two blocked edges, with their exceptional paths going outside these three. (For three marked vertices along a two-edge path this is automatic: their exceptional cross-offset edges go to distinct unmarked endpoints.)

For a cubic vertex of odd offset a, a type-a port is safe iff its incident bit is the unique minority bit of the local three bits. A type-(4-a) port is safe iff its bit is NOT the unique minority. The free port is always safe. This is an eight-pattern identity.

Flip the parity targets at all three vertices. Write y for the required incident-bit parity at the two endpoints (equal, since the path edges are blocked); the middle requires 1-y. Set both internal bits to b=1-y. Set each endpoint's remaining majority bit to y, and all three exceptional bits to b. The endpoints have their sole minority bit on the outgoing majority edge, so every path to the exterior is safe at its interior endpoint. At the middle all three bits are b, so its exceptional path is safe. Internal edges have compatible endpoint parities. The rest of K is connected by the same 3-connectivity argument, now using the middle vertex's single exterior edge. Complete its parity requirements by a spanning tree.

Any set P with one chosen minority-type (or free) endpoint per cut edge therefore either permits this three-hub repair or induces maximum degree at most one. Indeed every edge between marked vertices is blocked: the only nonblocked edge at a mark is its own cut edge, whose other endpoint is not marked. Thus a vertex with two marked neighbours gives the required induced blocked path; its endpoints cannot be adjacent by another blocked edge because they have equal physical parity. No chord through a cut edge is possible.

## 4. General odd-cut parity-factor certificate

Fix U of odd order whose cut D consists only of cross-offset edges. Let f_v indicate U, and set y_v=c_v xor f_v xor 1, the required bit-sum parity (all offsets odd). Since the original parity request is odd, this changed request is even. Marks P are as in the statement, so |P|=|D| and each mark has its own distinct edge of D.

Introduce incidence bits z_{v,e}=b_e xor y_v; their sum at every vertex is even. At the marked end of each cut edge complement this incidence bit, obtaining t_{v,e}. Then on every edge
t_{u,e} xor t_{v,e}=c_u xor c_v,
because each cut edge has one changed incidence and its two f values differ. Hence h_e=t_{v,e} xor c_v is a single well-defined edge bit.

At an unmarked vertex require sum t to be 0 or 2. At a marked vertex require sum t=1. This latter condition is equivalent to even sum z and absence of a unique-minority bit at its marked port (check the four even z-vectors). Thus the marked port is safe, including the free case. In terms of the selected h-edges, these requirements are the following ordinary parity-factor instance:
- unmarked c=0: degree 0 or 2;
- unmarked c=1: degree 1 or 3;
- marked c=0: degree exactly 1;
- marked c=1: degree exactly 2.

Every such factor gives actual bits b by inverting the incidence equations. Every noncut edge has compatible parities, and every cut edge is safe at its mark. Thus all paths extend. This is an exact characterization of the specified safe-at-mark certificate, not a necessary test for all possible proper assignments.

## 5. Proof of the sufficient cut bounds

Use Lovasz's parity-factor theorem (L. Lovasz, The factorization of graphs II, Acta Math. Acad. Sci. Hungar. 23 (1972), 223-246). Write g(v),F(v) for the lower and upper degrees in Section 4, to distinguish the upper degree from the indicator f. The parity sum sum F = sum c+|P| is even, because sum c is odd in the remaining case (all offsets odd and even number of vertices), and |P| is odd. For disjoint S,T, set Z=S union T, let delta=|cut Z|, e=e_K(S)+e_K(T), and let tau count components C of K-Z with F(C)+e_K(C,T) odd. The standard deficit is
eta=F(S)-g(T)+sum_{v in T} d_{K-S}(v)-tau.
It is an even integer (substitute the parity expression for tau), and the theorem says a factor exists iff eta>=0 for all S,T.

Writing p=|P intersect Z| and q=|Z-P|, the exact doubled deficit is
2 eta=2e+delta-2tau+C,
C=sum_{v in S}(2F(v)-3)+sum_{v in T}(3-2g(v)).
Each free vertex contributes at least 1, each mark at least -1. Thus C>=q-p.

If Z is empty, tau=0 by connectivity and even parity. If Z=V, then C>=n-2|P|>=0 because D is a matching. Otherwise, each complementary component has at least three boundary edges, since K is 3-connected. Hence 3tau<=delta. The distinct cut-edge mates of marks give delta>=p-q. Moreover let m=e_K(P intersect Z). Cubic degree counting gives
delta=3(p+q)-2e_K(Z) >= 3(p-q)-2m,
since edges of K[Z] meeting unmarked vertices number at most 3q. Therefore
2 eta >= delta/3+q-p >= -2m/3,
and also 2 eta>=-2(p-q)/3 >= -2|D|/3.
Since eta is even, any lower bound strictly greater than -4 implies eta>=0.

This proves sufficiency if |D|<=5 or the induced marked graph has at most five edges. If the three-hub repair is absent, P induces a matching and m<=p/2, giving 2 eta>=-p/3>=-|D|/3. In particular every odd cut of size <=11 suffices. All the displayed bounds apply to every S,T; no graph-order enumeration is involved.

A witness can be computed using a standard polynomial-time parity-factor algorithm followed by leaf elimination/relay expansion. The local repair and expansion stages themselves are linear once the relevant hubs are nominated. No claim is made of linear optimization over all odd cuts.

## 6. Example, implementation and return to G

The two shores K_{2,3}, joined by a perfect matching of their three degree-two vertices, form a simple 3-vertex-connected cubic graph on 10 bare vertices. Give the first shore offset 1 and the second 3, use constant paths of the shore's type internally and type 1 on all three cross edges. Choose physical colour c with values (1,1,0,0,0,0,0,1,1,1). Then sum c is odd, every one-mark search fails, each vertex has >=2 blocked paths, and the three marks in the second shore are independent. Thus the new odd-cut factor argument applies while the earlier one-hub arguments do not. This is a literal reduced-model example, not a claim that the displayed offsets are attainable from a specific exterior G.

The Python checker enumerates every local profile, independently checks the remaining finite identities, verifies 3-connectivity in this example by deleting at most two vertices, and exhausts all 2^15 h-factors. It finds 24 witnesses, inverts the incidence transform and verifies every expanded path and its bad one-leaf decoration. Use one internal relay for even physical length, two for odd. A root offset t and leaf offset t+1 gives the exact two-vertex bad decoration, with the specified list. All 24 witnesses expand.

In the actual reservoir, offsets and literal decoration lists are supplied by the existing weighted bridge-pruning and rigid-relay arguments. This proof neither changes a fixed rounded offset nor assumes an independent odd-row flip. Reconstruct the path roots, their odd-tree witnesses and the exterior parities exactly as in the cited relay-hub theorem. The same common pair {1,3} modulo eight results, and the prior componentwise 2-power lifting applies.

Reproduction:
- [Python exact checker](../sims/relay_cubic27.py): all 55,296 ordered profiles, 1,120 failures, and all 24 factor witnesses in the ten-hub example passed, with all expanded edge inequalities checked. Standard library only.
- [Lean finite arithmetic](../sims/PaletteRelayCubic27.lean): Lean 4.36.0-rc2; full local table native_decide (compiler-trusted), one mixed profile ordinary decide, two-mark residual and adjacent counts, unique minority, marked factor, three-hub pattern and four integer deficit lemmas ordinary kernel checked. The graph-theoretic completion and Lovasz application are analytic, not fully formalized.

Remaining: large odd matching cuts where every allowed pin set induces >=6 disjoint pin edges, non-3-connected or noncubic suppressed cores, direct edges, bare degree-two rows. Do not equate this companion with resolution of P3.3 or #4112.
