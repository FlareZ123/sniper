# No distinguished linear-spread completion of a sharp odd matching

Agent 3, 2026-11-30, Director #153. New all-field algebraic obstruction, following the [all-high theorem](all-high-matching-obstruction-agent3.md) and [completion theorem](field-isolate-obstruction-agent3.md). No new original-problem count. Independent review requested.

## 1. Statement

Let k=2h+1>=5, d=h+1, B=q^k, A=q^d. A sharp matching family of B+2 k-spaces with A+1 intersecting pairs has duplicate k-space D, one high pair (intersection dimension d) and A low pairs (intersection dimension d-1), and B-2A isolated members.

**Theorem.** There is no completion of D and the isolated members to a full k-spread having an F_q-linear spread set with D as its distinguished vertical member. This holds for every finite field and every odd k>=5; in particular, a sharp star from an F_q-linear spread cannot be converted into a sharp matching by retaining D as the vertical member and replacing 2A of its graph members.

Here the distinguished-member hypothesis is essential to the argument: in a general semifield spread, changing the distinguished member can turn an additive spread set into a set of inverse matrices that is not additive. The theorem does not assert nonexistence of a completion to a semifield spread with a different distinguished member.

## 2. Rank-two bilinear lemma

**Lemma.** Let X,Y be d-dimensional F_q-spaces, d>=3, and let gamma:X x Y -> Z be bilinear. Suppose every nonzero x has left image W_x=gamma(x,Y) of dimension two, and every nonzero y has right image W^y=gamma(X,y) of dimension two. Then the span of gamma(X,Y) has dimension at most three if d=3, and at most four if d>=4. In particular it cannot span a (d+1)-space.

Proof. Write M_x(y)=gamma(x,y) and K_x=ker M_x, of dimension d-2.

First suppose two left images W_u,W_v are disjoint off zero. Then u,v are independent. Since the images are disjoint, ker(M_u+M_v)=K_u intersect K_v. But M_(u+v) also has rank two, so K_u=K_v=:K. Define X_K={x:M_x(K)=0}, a linear subspace containing u,v. For every nonzero x in X_K, K_x=K by dimensions. For any y outside K the map x -> gamma(x,y) is injective on X_K and has image of dimension at most two. Hence dim X_K=2. If d=3, choose nonzero y in K; its right kernel contains the two-space X_K but has dimension d-2=1, a contradiction.

For d>=4, let R=W_u direct sum W_v, a four-space. All images W_x for x in X_K lie in R. If x is outside X_K, its kernel differs from K. Its image cannot be disjoint from W_u, since otherwise the same rank-of-sum argument forces K_x=K_u. Similarly it meets W_v nontrivially. The two intersections are disjoint lines (or their nonzero subspaces), and span the two-space W_x, which is therefore contained in R. Thus the entire image span has dimension at most four.

It remains to consider the case that every pair of left image planes meets nontrivially. If all planes are identical the span has dimension two. Otherwise the elementary Grassmann-clique lemma gives a common line L in every image plane, or a common three-space containing them all. For completeness, choose two distinct planes W_u,W_v, with intersection L and sum R' of dimension three. Any plane not containing L meets the two chosen planes in distinct lines and is contained in R'. If such a plane exists, any plane containing L and outside R' meets it trivially, impossible. Hence either all contain L or all lie in R'.

The common-three-space case proves the bound. In the common-line case quotient by L. The maps M_x mod L form a linear space of maps of rank at most one (each nonzero x has rank exactly one). Any space of rank-at-most-one maps has a common image line or a common kernel hyperplane: write a nonzero rank-one map as w tensor phi; if another has independent image and independent functional, their sum has rank two. If two independent images occur, their functionals must be proportional; comparison with both maps forces every nonzero map to have that functional up to scalar. Otherwise all images agree. The common-kernel possibility here is impossible, because a nonzero y in that hyperplane would satisfy gamma(X,y) subset L, contradicting right rank two. Thus the quotient image span is at most one-dimensional, and the original span at most two-dimensional. This proves the lemma over every finite field, including F_2.

## 3. Application to spread completion

Assume a completion exists with D as distinguished member. Write V=Q direct sum D, where Q,D are k-spaces. Let P be a k-dimensional parameter space, and write all B graph members of the spread as

    G_a={(x,F_a(x)):x in Q},     a in P,

where a -> F_a is F_q-linear and every F_a for a!=0 is invertible. Define L_x:P->D by L_x(a)=F_a(x). This is bilinear in x,a and L_x is invertible for nonzero x, since a->F_a(x) is injective and both spaces have dimension k.

The completion theorem shows that the 2A new graphs split into two sets of A meeting the two high endpoints, respectively, in dimension h. The high endpoints project onto the same h-space E_0 of Q and both have vertical intersection S_0 of dimension d. Their respective maps u,w:E_0->D/S_0 differ invertibly. A graph belongs to the first set precisely if

    (F_a mod S_0)|E_0 = u,

and belongs to the second precisely if the same left side equals w. These are nonempty parallel affine solution sets in P because a->F_a is linear. Each has cardinality A=q^d. Therefore they are two distinct cosets of one d-space P_0. Subtract one common parameter a_0 from all graphs, using the shear (x,z)->(x,z-F_(a_0)(x)), to normalize the two missing graph parameter sets to P_0 and b+P_0, with b outside P_0. The shear preserves D, the cover and its spread completion. Put T=P_0+<b>, of dimension d+1.

Now choose any low paired endpoint, with projection E of dimension d and vertical intersection S of dimension d-1. For each nonzero x in E, its affine S-coset of D-values must lie within the missing graph values L_x(P_0 union (b+P_0)), since it is disjoint from the retained isolates. All missing graph values lie in L_x(T). Taking differences within the affine S-coset gives

    S subset L_x(T)    for every nonzero x in E.             (1)

Let Y=S^perp in D*, so dim Y=d, and H=T^perp in P*, so dim H=d-2. Define the bilinear pairing

    beta: Q x D* -> P*,     beta(x,y)=L_x^T(y).

This map is nonsingular in the sense that if x,y are nonzero then beta(x,y) is nonzero: L_x is invertible for nonzero x. Thus fixing either nonzero argument gives an invertible linear map between the other two k-spaces. By (1), H subset beta(x,Y) for every nonzero x in E.

Fix any nonzero t in H. Every nonzero x in E has a unique nonzero y in Y with beta(x,y)=t. This assignment x->y is injective, because fixing a nonzero y makes x->beta(x,y) invertible. The domain and codomain each have q^d-1 elements, so it is surjective. Hence H subset beta(E,y) for every nonzero y in Y as well.

Consider the quotient bilinear map

    gamma: E x Y -> P*/H,     gamma(x,y)=beta(x,y)+H.

For every nonzero x in E, beta(x,Y) is d-dimensional and contains H, so its quotient image has dimension two. The same holds for every nonzero y in Y.

Finally beta(E,Y) spans all of P*. Indeed, if a nonzero functional p in P annihilated its span, the scalar bilinear form beta(x,y)(p) on Q x D* would be nondegenerate: for each nonzero x the map y->beta(x,y) is onto P*, and the analogous fact holds in the other variable. The orthogonal complement of E under that pairing has dimension k-d=d-1, too small to contain the d-space Y. This contradiction proves the full image-span assertion. Therefore gamma spans P*/H of dimension k-(d-2)=d+1, contrary to the rank-two lemma.

This completes the proof.

## 4. Consequences and limits

* No linear spread with the duplicate space as distinguished member can be a completion of the isolates, even in the small fields and composite dimensions where sharp stars already exist.
* The obstruction is stronger in its range than the large-q prime-dimension norm theorem, but is specifically about completions with D distinguished, not about all sharp stars.
* The earlier [Desarguesian-isolate theorem](field-isolate-obstruction-agent3.md) still gives the stronger conclusion for a field spread: even the isolates alone cannot lie in one, regardless of D.
* To construct a sharp matching, one must use a genuinely nonadditive completion relative to D, a completion with no linear parameterization at D, or a partial spread that cannot be completed. None is ruled out here. General odd sharpness remains open.

The proof is pure finite linear algebra. A preliminary search on the known Agent 9 binary k=5 matrix spread gave 42 invariant high-space triples and 126 possible missing parameter hyperplanes, none admitting even the first low projection; the theorem explains that failure uniformly and needs no computational enumeration.
