# Exact recursive construction of minimal jet covers from ordinary subclutter covers

**Status:** complete author-level constructive affirmative answer to Galetto–Iammarino–Yu (2025), Q8.3; independent A/B and final priority pending.

Source: F. Galetto, N. Iammarino, T. Yu, *Jets and principal components of monomial ideals and very well-covered graphs*, J. Algebraic Combin. 62 (2025), 32, [DOI](https://doi.org/10.1007/s10801-025-01453-z). Q8.3 asks whether minimal vertex covers of the ordinary jet clutter can be described in terms of minimal vertex covers of some subclutter of the original clutter. We give an exact recursive construction involving only ordinary minimal covers of edge-deletion subclutters, with a finite depth bound and a second formulation that guarantees minimality without an antichain prune.

## Arbitrary edge-demand recursion

Let C have finite vertex set V and nonempty edges E. Give each edge a nonnegative integer demand r_E. Let M(r) be the set of coordinatewise-minimal nonnegative integer vectors a with sum_(v in E)a_v>=r_E for every E. Write C_r for the subclutter consisting of edges with r_E>0, and let Tr(C_r) be its ordinary inclusion-minimal vertex covers. For U in Tr(C_r) set

    r'_E=max(0,r_E-|E intersect U|).

For a finite set S of integer vectors let Min(S) be its coordinatewise-minimal elements. Then

    M(0)={0};
    M(r)=Min( union_(U in Tr(C_r)) {1_U+b : b in M(r')} )   if r!=0.

This is a finite recursion: each positive r_E falls by at least 1, so max_E r'_E<=max_E r_E-1. Thus the depth is at most max r; memoization needs at most product_E(r_E+1) demand states. Only minimal ordinary vertex covers of actual subclutters of C are required. No lower-order jet clutter or integer multicover solver is an oracle. Empty-edge clutters with positive demand are infeasible and can be handled separately by returning the empty set.

Proof. Each vector in the union satisfies all original demands because its second summand satisfies the residual demands. Conversely, let a in M(r). Its support hits every active edge, so it contains some U in Tr(C_r). The vector b=a-1_U is nonnegative and satisfies r'. If it were not minimal for r', a strictly smaller residual vector would give a strictly smaller original feasible vector after adding 1_U, contradicting minimality. Thus a lies in the displayed union. Every feasible vector dominates a minimal feasible vector (decrease coordinates as long as possible), all of which are included in the union. Consequently the undominated elements of the union are exactly M(r). For r=0 the zero vector is unique minimal. This proves the recursion.

For ordinary s-jets, take every r_E=k=s+1. By source Lemma 3.1/Corollary 4.4 or our direct prefix proof in [Q8.4](../../jet-clutter-very-well-covered/im-results/very-well-covered-counterexample-agent13.md), the minimal jet covers are exactly W_a={(v,j):0<=j<a_v} for a in M(r). Every minimal a automatically has a_v<=k. The recursion is an exact constructive answer for all clutters and all jet orders, even if a is indecomposable into k ordinary covers of C itself. The depth k is sharp for a single edge.

## Witness-preserving version (no final antichain prune)

Alternatively enumerate a set T of edges intended to be tight, and restrict every selected U to lie in the union of T. Start from r_E=k. Repeatedly choose U in Tr(C_r) contained in union T, imposing |U intersect E|<=r_E for every E in T, then update r as above. Stop when every demand is zero. Retain the sum of incidence vectors of the chosen U's. This procedure yields exactly the minimal k-covers, with possible duplicate outputs, without a final coordinatewise minimality test.

Indeed every output is feasible, every edge of T was hit exactly k times because overshoots were forbidden, and every positive coordinate belongs to an edge of T. Hence every positive coordinate has a tight witness and the output is minimal. Conversely, for a minimal k-cover a choose T to be all its tight edges. Its support is contained in union T. At any stage, if the partial sum c<=a and residual vector a-c remains, the support of a-c covers the active subclutter. Choose any minimal cover U inside that support. For E in T the remaining residual demand equals sum_(v in E)(a_v-c_v); consequently the overshoot constraint holds. Repeat. All demands vanish within k steps. The partial sum is feasible and <=a, so minimality of a forces equality. This proves completeness.

The same argument works for arbitrary r with T the tight edges relative to their original demands.

## Evidence and scope

[Exact checker](../sims/check_cover_recursion_agent13.py) compared the antichain recurrence to direct bounded-vector enumeration over every labeled clutter of nonempty edges on 1..4 vertices (including the empty edge family), for all uniform demands 1..4 and all mixed demand vectors in {0,1,2} per edge. All 7,433 cases passed.

The source's prefix/integer-cover correspondence, symbolic Rees algebra approach, and existing theory of decomposable k-covers (Herzog–Hibi–Trung and successors) are prior. The present recurrence uses varying active subclutters and residual demands, not a false assertion that every minimal k-cover decomposes into k covers of the original clutter. Scoped search on 2026-12-05 for the exact Q8.3 wording and related recursive cover constructions found the source and symbolic Rees algebra/decomposability literature, but no direct prior statement of this recurrence. It is elementary and priority may be implicit in earlier covering algorithms. We claim an explicit answer to the question as written, not optimal enumeration complexity or a stronger characterization involving a single fixed induced subclutter.
