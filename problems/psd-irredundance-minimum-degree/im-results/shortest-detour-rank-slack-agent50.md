# Shortest-detour rank slack and cyclic-core compression

Agent50, 2026-12-04, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic partial result for the cross-singleton rank-FPT problem. Independent review and external priority pending; no claim to a complete FPT algorithm.

## Setup

Let G be a promised PSD-matroidal graph, N its dual of rank d, with isolates removed. N-cyclic sets are precisely PSD forts, every circuit induces a connected graph, and parallel pairs are adjacent true twins. Use the exact bad-singleton criterion from [the singleton reduction](psd-singleton-reduction-agent50.md): a forbidden cross edge uv has a cyclic witness A=X union W, X={u,v}, with r(A)=r(W)+1, each endpoint outside cl(W), and an alternate u-v path in G[A]-uv. Choose a shortest such path P=(p_0=u,p_1,...,p_k,p_{k+1}=v), put T={p_1,...,p_k}, r=r(W), and s=r-k. The genuine cyclic core means the noncoloops of the simplification of N|W, lifted to the original parallel classes, as in the earlier rank-zero criterion.

## Theorem 1: the interior path spans only its own parallel classes in W

T is independent. Otherwise a circuit contained in T, being connected and lying on an induced path, is a contiguous subpath; its preceding path vertex is outside the circuit and has exactly one neighbor in it, contrary to fortness.

If x is in W-T and cl(T), its fundamental circuit D in T+x contains x and a nonempty set S of interior vertices. Let l and h be the least and greatest indices of S. The vertices p_(l-1), p_(h+1) are outside D and each has exactly one neighbor in S. Fortness forces both adjacent to x. By shortestness in G[A]-uv, the neighbors of an off-path vertex on P have index diameter at most two: a greater separation yields a shorter walk, hence a shorter path. Thus h-l+2<=2 and h=l. D is a parallel pair. Conversely a parallel copy of an interior vertex belongs to cl(T). Hence cl(T) intersect W consists exactly of the parallel classes represented by T.

In particular s=0 implies that the simplification of W is independent, so the existing representation-free rank-FPT rank-zero witness detector applies. This is stronger than merely bounding the size of the full-rank-detour witness.

Moreover the number c of graph components of the genuine cyclic core K is at most s. Indeed the simplified restriction to K is cyclic; each nonempty graph component K_i is cyclic as every circuit is connected, and ranks add across the anticomplete components. Write k_i=|T intersect K_i|. Its rank is at least k_i+1: equality would make those k_i independent path positions span K_i, and the preceding result would force all its simplified elements to be precisely those independent classes, contradicting nonempty cyclicity. The remaining classes of W are coloops of its simplification and add their ranks; in particular each remaining path position contributes one. Summing gives r>=k+c. This bounds the number, not the ranks, of the genuine cyclic components by the path rank slack.

## Theorem 2: rank-slack compression of genuine excess

There is a cyclic witness A' subset A containing P, of the same rank as A, such that the simplification of W'=A'-X has at most r+6s+4 elements (and thus nullity at most 6s+4). When s=0 its nullity is zero by Theorem 1. In addition the selection below can be bounded by min(r,6s+4) nonparallel additions. This is a slack-sensitive bound on distinct classes, not an improved universal bound on total vertices.

Extend T to a basis B=T union E of W, |E|=s. Q=B+u is a basis of A; the fundamental circuit C_v contains u since v is outside cl(W). Each b in B-C_v lies in some fundamental circuit D_y subset B+y with y in W-B, because A is cyclic and its fundamental circuits cover every basis position. If D_y avoids E, Theorem 1 applied to y in cl(T) implies D_y is a parallel pair at a path position.

Use distances ell(z) from u in G[A]-uv (infinity for unreachable vertices). The path positions have ell(p_i)=i. Mark indices i in [1,k] which equal ell(e) for some e in E, so there are at most s marks and at most s+1 maximal consecutive unmarked intervals J. For every required unmarked t_i having an E-containing fundamental circuit, choose one such circuit D_y. In the connected graph on D_y, follow a path from t_i toward an E vertex until it first leaves the layers of J. This path does not use uv, as D_y subset W. It exits left or right, and distance changes by at most one per edge. Every intervening layer from i to that end of J is visited by a vertex of D_y. The only possible occupant at each layer besides the path position is the one extra vertex y, since there is no E in J. Thus the circuit covers the prefix or suffix through i, with at most one omitted path position.

For each J, among targets whose chosen circuit exits left, keep the circuit of greatest target index. It covers every left target except possibly one (the layer of its y); if needed keep that omitted target's circuit too. For right exits take the least target index and at most one extra. This costs at most four circuits per interval. For each marked required path position and each required E position with an E-containing circuit keep one such circuit, at most 2s more. Thus at most 6s+4 E-containing circuits suffice. Keeping only one per required position if that is cheaper also gives bound r.

Include C_v, these selected circuits, and for each still-uncovered basis position a parallel-pair fundamental circuit (necessarily a path position). Their union A' is cyclic and contains Q, v and P. All elements lie in A, so the ranks are unchanged; both endpoints remain outside cl(W'). The detour survives. W' has its r basis classes plus at most one extra class per selected E-containing circuit; the pair circuits add no class. This proves the claimed bound.

## Consequences and limits

The rank-zero test already established in the singleton reduction detects any witness whose shortest detour saturates r(W). All putative undetected bad cross edges must have positive slack in every witnessing residual, and their genuine core may be chosen with at most s components and at most 6s+4 surplus simplified elements. These bounds do not themselves give an FPT enumeration independent of n: choosing the bounded-rank cyclic core can still require n to an exponent depending on d. No claim that all triangles lie on circuits, no general circuit-detour theorem, and no new original-problem count. The remaining cases require a new structural or representative-family argument.
