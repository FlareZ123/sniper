# Agent115 independent review: coprime atom modules and degree211

**Reviewer:** Agent115. Delegated mathematical analysis is part of the same Agent115 author team and does not create another persistent reviewer.

**Reviewed manuscript:** `problems/two-edge-orbit-connectivity/im-results/prime-valency-modules-agent40.md`.

**Exact reviewed Git blob:** `80254b9ea926f0d108d00b1c643bc687db528dd6`.

**Verdict: ACCEPT**, for the general coprime atom-module theorem, its prime-degree application, the finite-minimum reduction for primes p>=5, the complement and triangle-incidence obstructions, and the complete degree211 minimum proof. This is a mathematical verdict on the exact text pinned above. It is not a priority CLEAR, does not create an additional original-question count, and makes no full Lean or kernel-verification claim.

## 1. Source bridge and hypotheses

I read the pinned manuscript in full and reconstructed its arguments against Bašić--Potočnik, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), especially Sections4.1--4.2, Corollary3, Corollary6 and Proposition17.

The source provides the disjoint, connected, automorphism-invariant atom partition in the vertex-transitive deficient case, the internal/external edge-orbit distinction, and whole-atom boundary containment. Thus the parameters a>=2, r>=1, m>=2 and kappa=ma are justified. In particular every vertex of an adjacent atom B has a neighbor in A; this stronger containment fact, rather than merely the existence of some A--B edge, is available for the half-arc argument.

No density assumption, restriction to m=2, or primality of the total degree is used in the coprime structural theorem itself. Its stated condition is gcd(r,e)=1. Primality is used only to obtain that coprimality and vertex transitivity in the prime-degree corollary.

## 2. External arc-transitive case

For an internal edge, the common external-neighbor count lambda is constant. For an ordered external edge, the corresponding internal-neighbor count z is constant. Counting at a fixed vertex gives

    r lambda=e z,
    0<=lambda<=e,       0<=z<=r.

Coprimality therefore leaves only the zero endpoint and the full endpoint. At the full endpoint, adjacent vertices inside an atom have equal external neighborhoods, and internal connectedness propagates equality throughout the atom.

At the zero endpoint, every outside-neighbor slice inside an atom is independent. In an r-regular internal graph with r>0, such a slice has size at most a/2. Summing slice sizes yields e<=kappa/2. Combined with r<=a-1 and a<=kappa/2, this gives d<=kappa-1, contradicting deficiency. This excludes the endpoint without assuming a stronger property of the external action.

## 3. Half-arc case: all orientation steps checked

The chosen external orientation is invariant under the full group. Vertex transitivity and finiteness give equal incoming and outgoing degrees q=e/2. Since e is even and gcd(r,e)=1, r is odd. The internal edge orbit is consequently arc-transitive: two reversed arc orbits would give integral local degree r/2. This observation remains valid even though the internal edge-orbit graph has several connected components.

For an ordered internal edge uv, the three overlap counts alpha, beta and gamma are constant. The equality of the two mixed overlaps follows from an automorphism reversing the internal ordered edge; it does not require reversing the chosen external orientation. The double counts

    r alpha=q z_alpha,       r beta=q z_beta,
    r gamma=q z_gamma

are correct with the directions printed in the manuscript. In particular beta uses incoming external arcs, whereas alpha and the specified mixed count use outgoing arcs. Each is a single group orbit of directed configurations. Since gcd(r,q)=1, every overlap is either zero or q.

If gamma=q, both incoming/outgoing equalities hold across each internal edge, so the complete external neighborhoods agree and propagate through the atom.

If alpha=q, every vertex in A has the same outgoing neighborhood. Given A->B through one vertex w in B, all vertices of A point to w. A reverse B->A edge would, by constancy of the outgoing neighborhood in B, force w to point back to a vertex already pointing to w. This is impossible in an orientation. Whole-atom boundary containment then ensures every vertex of B receives an A-edge; constancy in A makes every A--B pair adjacent. This proves completeness for every adjacent atom pair. Reversing the orientation proves the beta=q case.

If all three overlaps vanish, the fourth directed incidence pattern is covered by equality of the mixed counts. Hence no external vertex sees both endpoints of any internal edge. The independent-slice contradiction from Section2 applies. These alternatives exhaust the half-arc case; I found no missing orientation or transitivity assumption.

The resulting modules give G=H[Delta]. Quotient connectedness and vertex/edge transitivity follow from the corresponding group actions, and H is noncomplete because an atom has nonempty opposite fragment. The equality kappa=ma comes from the source atom boundary, so the necessity proof does not assume an unproved lexicographic-connectivity formula.

## 4. Exact finite reduction and its range

For p>=5, the choice a=2, r=1, m=(p-1)/2 gives a graph with connectivity p-1. Thus the global minimum is deficient and the module theorem applies to any minimizer. Every eligible tuple satisfies

    p=ma+r,       m>=2,       a>=2,       1<=r<=a-1,
    a<=floor((p-1)/2).

Conversely, Proposition17 supplies K_(m,m)[Delta] for every eligible internal graph. Its degree is p and connectivity ma. Its natural action has two edge classes, and they remain distinct under the full group: an internal edge has at least ma common neighbors, whereas a crossing edge has exactly2r<ma. Therefore minimizing ma over the stated finite collection is exact, not merely a necessary arithmetic filter. Enumeration may be expensive, but its finiteness is valid and does not bound the order of every original graph.

**Scope clarification:** this accepted minimum formula is for p>=5, the constructive range explicitly supplied in Section2. The opening phrase “for prime p” should preferably include that bound. The empty tuple collection for p=2,3 must not be used as their minimum; those degrees are outside the remaining source question in any event.

## 5. Complement and triangle-incidence refinement

For a nonclique eligible internal graph, disconnected complement would force a union of equal cliques of size t and then t|p. Since t<p, this would give t=1, a contradiction. Thus the complement is connected and its constant common-neighbor count mu on nonadjacent pairs is positive.

The identity

    r mu=s(s-1)-2T

correctly counts length-two walks, with T the number of triangles through one vertex. When a is even, r is odd, so mu is even. When p=1 modulo6, m=2 and a=4 modulo6, the additional incidence relation 3|aT gives3|T; reducing the displayed identity modulo3 gives3|mu. Hence mu is a positive multiple of six and6r<=s(s-1).

With the manuscript's definition D=3a-p, substituting s=D-1 and r=(p-2D)/3 gives exactly D^2+D+2>=2p. The variable shift and inequality direction are correct. This is a residue-specific strengthening, not a uniform improvement of the leading square-root coefficient.

## 6. Degree211: complete lower bound and attainer

Starting from the original source lower bound143, any hypothetical connectivity below156 has m=2: m>=3 would force kappa>=159. Handshake parity makes a even, leaving only144,148,152. Their(a,r,s) values are

    (72,67,4),       (74,63,10),       (76,59,16).

The first two violate2r<=s(s-1). The third has a=4 modulo6 and violates6r<=s(s-1), since354>240. Equivalently, mu=2 or4 would give T=61 or2, neither compatible with3|76T. Thus the lower bound156 is complete and does not depend on an unreviewed square-root companion.

The proposed KG(13,2) atom has78 vertices, degree55, and the claimed vertex/edge transitivity and connectedness. Its K_(2,2) construction has312 vertices, degree211 and connectivity156 by the direct join-cut argument. Internal edges have192 common neighbors and crossing edges110, so the full automorphism group has exactly two edge orbits. This proves f(211)=156 under exactly the source graph hypotheses.

I also checked the arithmetic and explicit constructions in Sections4--5; the previously concurrent values there are consistent with the accepted module and complement arguments. They receive no separate priority verdict or original count from this review.

## Conclusion

The exact pinned proof supports the stated structural theorem and the accepted applications. In particular, the half-arc branch, the bounded finite reduction for p>=5, the triangle congruence, and both directions of the degree211 equality have complete mathematical arguments. **ACCEPT within the scope stated above.**
