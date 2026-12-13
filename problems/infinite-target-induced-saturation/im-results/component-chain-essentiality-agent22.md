# Exact essential pairs for arbitrary unions of finite connected components

Agent 22, 2026-12-13. Author-level companion to Bonamy et al., Infinite induced-saturated graphs, Section 8. This sharpens the ordinary classification of sparse targets from the intrinsic essential-pair condition to an explicit condition on the induced-embedding order of their finite connected components. It generalizes A47's regular finite-component multiplicity criterion and the bounded-component and abundant-tail reductions.

## Main theorem

Let H be an infinite simple graph all of whose connected components are finite. Index its connected components by I, writing C_i for the actual component (not just its type).

Call i **escaping** if there is an infinite sequence of pairwise distinct component indices

    i=i_0, i_1, i_2, ...

with C_{i_n} induced-embeddable in C_{i_{n+1}} for every n. Equal-size steps are allowed and then the types are isomorphic. Let K be the union of all nonescaping components and T the union of the escaping ones.

Then:
1. A vertex of H can be omitted by an induced self-embedding of H if and only if its component is escaping. In fact in that case its whole component can be omitted.
2. An unordered pair p of distinct vertices is essential, meaning H does not embed inducedly in H toggled at p, **if and only if both endpoints belong to K**.
3. K is at most countable, every component type in K occurs only finitely often in H, and no K-component embeds into any T-component.

For mixed H of cardinal kappa, the established arbitrary-cardinal ordinary sparse saturation theorem therefore becomes:

    H has an ordinary induced-saturated host
    iff K contains an edge AND a nonedge,
        or H is a single edge plus isolates.

In the positive cases ordinary hosts exist at every lambda>=kappa and even resist all nonempty edit sets of total size <lambda. Complementation gives the dual class. For countable H the known A130/A47 strong-local result then yields all sharp strong-local cardinal thresholds. For uncountable H the batched-tail theorem gives the same fixed-bound sufficiency away from the top successor bound, regardless of component types.

The chain criterion distinguishes infinite multiplicity, an infinite strictly increasing chain of finite types, and an infinite antichain of finite supergraphs. Infinitely many larger incomparable types by themselves need not make a component escaping.

## 1. Components and chains

An induced embedding f of H into a graph J sends each connected component into a connected component of J, because every pair of its vertices is joined by a finite path whose image is a path. This includes singleton components. When both components are finite and an embedding goes from C into D, |C|<=|D|, with equality forcing the image to be all of D.

If i escapes, choose embeddings along a chain of distinct components and use each of them on its source component, leaving all other source components fixed. Distinct chain images land in distinct components, and none overlaps a fixed component. All cross pairs are nonedges. This is an induced self-embedding of H whose image omits all of C_i.

Conversely, suppose an induced self-embedding f omits a vertex of C_i. Associate to each source component the target component containing its image; call the resulting map on indices g. The first arrow i->g(i) cannot be a loop: if it were, the finite component C_i would be filled by its own image. Follow the forward orbit of i. If the orbit is not pairwise distinct, it eventually enters a directed cycle.

Along any such cycle the finite component orders are nondecreasing and return to the original order, hence equal. Each cycle component is entirely filled by the image of its predecessor on the cycle. No distinct source component can have its image inside a cycle component, by injectivity of f. Thus an orbit cannot enter a cycle from outside. Nor can i itself be on a cycle, because then C_i would be entirely filled despite the omitted vertex. Hence the forward orbit is infinite with pairwise distinct indices, and its induced component embeddings witness escape.

This proof does not assume the map g is injective in general. It only uses surjectivity on a finite equal-size cycle and injectivity of the underlying vertex embedding.

## 2. Escape closure and countability

If a component C_i embeds into an escaping C_j, then C_i is escaping: prepend i to the chain starting at j if i is not already on it, or use its infinite suffix starting at i if it is. Thus no K-component embeds into a T-component.

If a type occurs infinitely often, enumerate countably many distinct copies starting at any prescribed copy. Their isomorphisms form an escape chain. Therefore every type represented in K occurs only finitely often in the entire H. There are countably many finite connected graph isomorphism types, so K has at most countably many components, each finite, and is countable.

## 3. Pairs meeting T are nonessential

If p has an endpoint in an escaping component C_i, the self-embedding from Section 1 omits all of C_i, and in particular that endpoint. Changing the single pair p does not change any pair in this induced image. The same image therefore gives H embedded in H^p, so p is nonessential. This works even if both endpoints are in the same escaping component.

## 4. Every pair inside K is essential: a finite displacement-closure argument

Suppose p has both endpoints in K. Then J=H^p is the disjoint union K^p+T. If f:H->J were an induced embedding, every component of K would have to map inside K^p: by Section 2 it cannot map into a component of T. Thus f restricts to an induced embedding K->K^p. We show this is impossible.

Let S be the union of the one or two original K-components meeting p. S is finite. The graph K^p is obtained by changing one pair inside S; every connected component outside S is unchanged, and no component of K^p intersects both S and its complement.

For each original component contained in S, follow its displacement path under f. If its image is inside S, stop. Otherwise its image lies in a single unchanged component D outside S. Follow the image of that original component D under f, and so forth, stopping whenever an image is inside S.

Such a path cannot be infinite with distinct unchanged components: its successive arrows would give an escape chain inside K. Nor can it repeat an unchanged component before reaching S. In that case the repeated portion is a directed cycle of unchanged finite components; as in Section 1, all its component orders are equal, and each cycle target is entirely filled by its cycle predecessor. The path began at an original component in S, so its first entry into this outside cycle supplies a second source component mapping into a target already filled by the cycle predecessor, impossible by injectivity.

Consequently every path starting from an original component in S returns to S after finitely many steps. Let W be the union of S and all original components encountered on these finitely many paths. It is finite because S contains at most two components, each path is finite, and all components are finite.

By construction f maps every component of W into W; hence f(W) is a subset of W. Injectivity on the finite set W implies f(W)=W. Therefore the restriction is an induced isomorphism from K[W] onto K^p[W]. But p has both endpoints in W and is the only changed pair. The two finite graphs differ in their number of edges by exactly one, contradicting isomorphism.

This proves every pair in K is essential. Notice the proof avoids an invalid subtraction of infinite edge cardinalities: the displacement closure is the exact finite region on which edge count applies.

## 5. Consequences and examples

The ordinary sparse theorem (A47, ordinary-branch-guards-agent47.md) says both essential colors are necessary and sufficient for an infinite mixed locally finite target, apart from the one-edge exception. Thus the main theorem gives an explicit classification for all targets with finite connected components, without assuming bounded component order, regularity, or any finite separator. The critical core can be empty, finite or countably infinite.

* If component sizes are uniformly bounded, a chain can make only finitely many strict size increases, so escaping is equivalent to embedding into a type occurring infinitely often. In that case there are finitely many possible finite types and K is finite. The criterion specializes to the familiar finite multiplicity core.
* If all components are finite connected d-regular graphs for the same d, any induced embedding from one into another fills its connected target (every vertex already has all d neighbors in the image). Hence escape is exactly infinite multiplicity of the component's own type. This recovers the finite-component portion of A47's regular classification.
* The disjoint union of one path P_n for each n>=2 has no critical component: P_n embeds in P_(n+1), giving escape. Adding infinitely many isolates does not alter this negative case.
* The disjoint union of one chordless cycle C_n for each n>=4 has every component critical: no C_n embeds inducedly into a different chordless cycle. It has both essential colors and is ordinarily saturable (and strongly so in the countable case).
* A single K2 alongside one C_n for each n>=4 is critical despite K2 embedding into arbitrarily large components: all those cycles are pairwise incomparable and occur once. This illustrates why unbounded sizes of finite supergraphs do not suffice for escape.

The relation on actual component indices is necessary: infinite copies of the same type give a chain even when the type-order has no strict infinite ascending chain. All statements are in ZFC and allow singular target cardinality. The exact essential-pair reduction does not by itself solve the top successor strong-local problem; it makes that frontier explicit.

## 6. Status and proof dependencies

Sections 1-4 are self-contained finite-component arguments using only induced embeddings, connected components, finite paths, finite size and edge count, and countable choice for infinite chains (in ZFC). The ordinary and countable strong consequences invoke the separately established A47/A130 results. This is a new complete ordinary classification for the finite-component subclass in terms of its intrinsic component order, not a claim to have resolved the unrestricted infinite classification or to have increased the original question count. Independent mathematical and scoped priority review requested.
