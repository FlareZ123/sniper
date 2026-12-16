# Complete intrinsic descent criterion for the standard even-unitary action

**Author-level theorem (Agent 71, 2026-12-10).** This removes all Ricci-spectrum and nonzero-cross hypotheses from the descent classification for the specified action. It uses Onishchik's established simple compact Lie algebra factorization theorem, not a curvature computation. No additional original problem is counted; independent review and external source priority remain pending.

## 1. Setting and result

Let n >= 2, d = 2n, s = 2n-1, m = n-1, K = SU(d), P = Sp(n), Q = SU(s), and L = P x Q acting by (p,q).x = p x q^(-1). Embed P by the defining complex symplectic representation and Q by fixing the last complex coordinate; the last two complex coordinates form one quaternionic coordinate. The stabilizer H = diag Sp(m) and the action is faithful. Write D = N_L(H)/H for the group of equivariant diffeomorphisms (up to opposite convention). As in the preceding component paper, D has representatives

    p_k = diag(I_(2m), k),   q_beta = diag(exp(i beta) I_(2m), exp(-2mi beta), 1),

where k is a unit quaternion and beta is modulo 2pi. Thus D = Sp(1) x U(1).

Let g be ANY positive L-invariant Riemannian metric on K, I = Isom(K,g)^0, and B = C_Isom(K,g)(L) <= D. Write its invariant Gram blocks in the coordinates of [the all-rank component proof](su-even-components-agent71.md): A and W are the nontrivial adjoint and exterior-square modules, E = sp(1) and T = R are the fixed tangent modules, V_P and V_Q are the two quaternionic standard modules, M is the symmetric E block, b is the E/T cross vector, and C is the cross map between V_P and V_Q.

Define two explicit small families of metrics on K:
- F_Q consists of left-K-invariant, right-Q-invariant metrics. Their identity inner products on su(d) are Ad(Q)-invariant. They have three positive scales on the inequivalent modules su(s), the real standard complex s-space, and the trivial line.
- F_P consists of right-K-invariant, left-P-invariant metrics. Their identity inner products are Ad(P)-invariant. They have two positive scales on sp(n) and its irreducible orthogonal complement in su(d).

**Theorem A (structural dichotomy).** The following are equivalent:
1. L is not normal in I.
2. There is a simply transitive connected subgroup S of I isomorphic to SU(d), containing one of P,Q and commuting with the other.
3. g is a pullback by an element of D of a metric in F_P or F_Q.

In particular this entire exceptional locus consists of metrics isometric to invariant metrics on the group SU(d), so every metric there descends intrinsically to PSU(d). No spectral assumptions enter the characterization.

**Theorem B (normal locus and complete descent test).** Outside the D-orbit of F_P union F_Q, L is normal, I = L B^0, and every connected closed transitive subgroup of I contains L. Every finite free isometric deck group giving a homogeneous quotient of K lies in B, and conversely.

To state the explicit test, set R equal to the subgroup of rotations of E preserving M and b. If C is nonzero, restrict R further to rotations about the cross axis u_C; if C = 0 impose no axis restriction. Then outside the exceptional locus intrinsic descent to PSU(2n) occurs exactly when

    dim R > 0, or n = 2 and R is nontrivial.

For C nonzero, R is 1, C2 or a circle and B is respectively C_(4n-2), C_(8n-4) or a graph circle. For C = 0, B is the product of U(1) with the inverse image of R in Sp(1). A finite R is 1, C2 or V4, with preimage C2, C4 or Q8. Positive dimensional R contains a full rotation circle. Thus this test also treats every repeated-eigenvalue, zero-cross and nonnormal case. Together A and B give a necessary and sufficient test using only the invariant metric, a compact equivariant change of coordinates, and a three-dimensional rotation stabilizer.

This theorem is specific to the stated L action. It does not assert that every transitive action on SU(d) is conjugate to that action.

## 2. Two compact Lie algebra preliminaries

Throughout, lower-case letters denote Lie algebras. We use the usual rational homotopy of compact groups: for a compact connected simple group the positive-degree rational homotopy occurs in degrees twice the exponents plus one; for a torus only in degree one. In particular compact Lie groups have zero even-degree rational homotopy. The highest degrees for P = Sp(n), Q = SU(2n-1) are 4n-1 and 4n-3, respectively; the latter does not occur in P. Both highest-degree groups have rank one. For K = SU(2n), both these degrees have rank one.

We need the following top-degree detection observation, also used in the earlier all-rank work. A proper compact connected subgroup of Sp(n) cannot map nontrivially on rational pi_(4n-1), and a proper compact connected subgroup of SU(2n-1) cannot map nontrivially on rational pi_(4n-3). Indeed, a contributing simple ideal must have exponent r-1 when the defining complex representation has dimension r (r = 2n or 2n-1); its Coxeter number is at least r. The smallest dimension of a nontrivial complex irreducible representation is at least the Coxeter number for every simple type. Equality is possible only for A and C (including the usual low-rank identifications), and the corresponding minimal representations are defining or dual-defining. These assertions follow from the standard exponent and fundamental-representation tables and Weyl dimension monotonicity in dominant integral weights. For reference, the minimum dimensions in the classical types A_l, B_l (l>=3), C_l, D_l (l>=4) are l+1, 2l+1, 2l, 2l, against Coxeter numbers l+1, 2l, 2l, 2l-2; the exceptional minima for G2,F4,E6,E7,E8 are 7,26,27,56,248, against 6,12,12,18,30. Hence a contributing ideal must have rank appropriate to the full group. Odd r forces type A; in the symplectic case type A in its defining dimension r>=4 has no invariant symplectic form, so only C is possible. This proves detection.

There are no nonzero Lie algebra homomorphisms from p to q or from q to p. For the first, the least complex dimension of a nontrivial Sp(n) representation is 2n > s. For the second, dim q > dim p when n>=3. For n=2, the nontrivial SU(3) representations of dimension <=4 are 3 and its dual, which cannot occur in a symplectic 4-dimensional representation (with the remaining trivial line). Neither p nor q maps nontrivially into a Lie algebra of type A1.

We will use Onishchik's full factorization classification for proper reductive factors in a complex simple Lie algebra, as stated explicitly in F. Knop, B. Krotz, T. Pecher, H. Schlichtkrull, *Classification of reductive real spherical pairs I: The simple case*, arXiv:1609.00963v3, Proposition 2.5 and Table 2 (p. 7), https://arxiv.org/abs/1609.00963. Complexifying a factorization of a compact simple real Lie algebra by compact subalgebras gives exactly the hypotheses there. The table shows (i) one factor is simple and the other is simple with at most a rank-one centralizing summand; (ii) in particular neither factor can contain two simple direct factors of rank >=2 as its own simple ideals. The rows in which a factor is p or q are enumerated explicitly in Section 4. We need only this established classification, not the classification of isometry groups or homogeneous actions on compact Lie groups.

## 3. Reduction to a minimal enlargement

Suppose L is not normal in I. The normalizer algebra is

    j0 = n_i(l) = l + c_i(l),    [l,c_i(l)] = 0.

This is a direct Lie algebra sum because l is semisimple and every derivation of l is inner. The centralizer is a subalgebra of sp(1) + R, by the explicit equivariant normalizer D. Hence j0 has simple ideals p, q and at most one A1; its remaining ideal is abelian.

Choose a Lie subalgebra j of i of smallest dimension strictly containing j0. Then j0 is a maximal proper subalgebra of j. It integrates to a closed connected group J: the connected subgroup of its semisimple derived algebra is compact, and the closure of its central connected abelian subgroup commutes with l, hence has Lie algebra contained in c_i(l) <= j0 <= j. This closure also centralizes j, so its Lie algebra is the original center of j. Their product is compact and has algebra j.

Since J contains L, J acts transitively on K. Let k be its point stabilizer algebra. We have

    j = l + k  (vector space sum),    l intersect k = h = diag sp(m).

In particular h intersects p and q separately in zero. The effective J action means k contains no nonzero ideal of j: its connected normal subgroup would fix every point. The center of j belongs to j0, since it centralizes l.

Here is an elementary description of maximal compact Lie subalgebra inclusions with the center of the larger algebra included. Write j = z(j) + direct sum of simple ideals s_i. If some projection of j0 into s_i is proper, maximality forces j0 to be exactly the product of that proper subalgebra u in s_i, every other full simple ideal, and z(j). Otherwise all projections are surjective. Removing z(j), the remaining part of j0 has zero center; each of its simple ideals maps isomorphically to each of a block of isomorphic s_i and trivially to the others. Surjectivity makes these blocks a partition. Maximality forces exactly one block of size two and every other block a singleton. This is just the diagonal embedding of one simple algebra into two copies, all other factors being unchanged.

We first exclude that second case. If the diagonal is an A1 of j0, then l is still an ideal in j, contrary to j > j0 = n_i(l). Otherwise the duplicated factor X is P or Q. The other simple factors of J are the other Y of P,Q and at most one A1, plus tori. Use the top rational homotopy degree j_X = 4n-1 for P, or 4n-3 for Q. Rational pi_(j_X)(J) has rank two, supplied exactly by the two copies of X; rational pi_(j_X)(K) has rank one. By the stabilizer fibration J_o -> J -> K and the vanishing even rational homotopy of compact groups, the kernel of the surjection has rank one and comes from the stabilizer. Some simple ideal of k must therefore project with nonzero top-degree homotopy into a copy of X. By top-degree detection its image is the full copy. This ideal is isomorphic to x. It has zero projection to the remaining factors Y,A1 and tori by the nonembedding statements of Section 2. Unless it also projects isomorphically onto the other X, it would be a nonzero ideal of j contained in k, contradicting effectivity. Thus its projection onto the two X copies is the graph of an automorphism. All other ideals and the center of k have zero projection there because they commute with the surjections. Consequently projection of j = l+k to x+x would express x+x as the sum of two graphs of automorphisms.

That is impossible. Integrate both graphs to closed subgroups of the product of two simply connected compact groups of type X. The first would act transitively on the quotient by the second (surjective infinitesimal orbit map, hence open and closed orbit). The quotient is diffeomorphic to X, and the orbit map from the first graph has zero map on rational pi_3: each automorphism of a compact simple group acts by +1 on pi_3 rationally, as seen from the invariant Cartan 3-form, and the quotient map is the difference of the two projections after an automorphism. A compact transitive group must instead surject on rational pi_3 by its stabilizer fibration. This contradiction rules out the diagonal case.

## 4. A proper projection forces a simply transitive SU(2n)

In the remaining case write

    j = z + s0 + t,    j0 = z + u + t,

where s0 is simple, u proper, and t is the sum of unchanged simple factors. At least one of the ideals p,q of j0 lies inside u; otherwise l is an ideal in j and j <= j0, impossible.

Let l0, k0 be the projections of l,k onto s0. We have s0 = l0+k0. The first is proper because contained in u. If k0 = s0, a simple ideal of k projects isomorphically onto s0. Since s0 contains p or q, no such ideal can embed in any of the unchanged simple factors (the other of p,q, or A1) by Section 2. It also cannot map into a torus. It would therefore be the full nonzero ideal s0 in k, impossible. Hence both projected factors are proper.

By Onishchik's table l0 cannot contain both p,q as its simple direct factors. Thus precisely one X lies in u, and the other Y is an unchanged simple ideal of j. We have l0 = x. The following is the complete list of types for s0 and the simple part T of k0, allowing low-rank coincidences:

| X | ambient s0 | T | condition |
|---|---|---|---|
| Sp(n) | su(2n) | su(2n-1) | n>=2 |
| Sp(n) | so(4n) | so(4n-1) | n>=2 |
| Sp(2) | so(7) | g2 | n=2 |
| SU(2n-1) | su(2n) | sp(n) | n>=2 |
| SU(2n-1) | so(4n-2) | so(4n-3) | n>=3 |

The possible centralizing one-dimensional summand of k0 in the first row does not affect T. The low-rank so(8) rows with so(5) are already represented in the second row, with the complementary B3 embedded by a spin representation if necessary. No other row has the required simple factor: rank >=2 of type C, or type A of even rank.

In every orthogonal or exceptional row, dim T > dim Y and dim T > 3. Specifically these dimensions compare (2n-1)(4n-1) with (2n-1)^2-1, 14 with 8, or (2n-2)(4n-3) with n(2n+1). Thus the simple ideal of k projecting onto T must be purely inside s0: it cannot embed in the unchanged simple factors. However x intersects T nontrivially in every listed factorization row (the intersection already has positive dimension without any centralizing summand, by the table or dimensions). This gives a nonzero element of l intersect k lying in X alone, contradicting the diagonal stabilizer h. Hence only the ambient s0 = su(2n) is possible.

In those two rows T is isomorphic to y. Again the ideal of k surjecting to T cannot lie purely in s0, since x intersect T is nonzero. Its only possible other nonzero projection is onto the unchanged y factor; it must project there isomorphically. Thus that ideal is a graph from T to y. All other parts of k commute with this graph and project trivially into y. Their s0 projections lie in the centralizer of T within su(2n), which is at most one-dimensional: it is a line for the defining su(2n-1) block and zero for sp(n), by Schur's lemma in the defining complex representation. It follows that dim(k intersect s0) <= 1.

Let S0 be the connected compact normal subgroup of J with algebra s0; it is closed because semisimple. Since dim S0 = dim K, its orbits have codimension at most one. They all have the same dimension by normality and J transitivity. If the codimension were one, J/(S0 J_o) would be a compact connected one-dimensional manifold without boundary, hence a circle. The natural projection J/J_o -> J/(S0 J_o) is a homogeneous-space fiber bundle with connected fiber S0/(S0 intersect J_o). It would surject on pi_1 onto the circle, contradicting simple connectivity of K. Hence S0 is transitive with discrete stabilizer. The orbit map S0 -> K is a covering; K is simply connected and S0 connected, so that map is a diffeomorphism and the stabilizer trivial. S0 is therefore simply connected, isomorphic to SU(2n), and acts simply transitively. By the product of simple ideals it contains X and commutes with Y. This proves 1 implies 2 of Theorem A.

## 5. Identification of the exceptional metric families

Use the S0 orbit map to identify K isometrically with S0 carrying a left-invariant metric. The commuting Y action in these coordinates is right translation by an embedded copy of Y (with inverse according to the convention). The X action is by its inclusion in S0 via left translation. If X = Q, invert the coordinate group to swap left and right. In either case choose a group isomorphism S0 = SU(d) making the two images the given standard subgroups P,Q. To justify this simultaneous normalization, the only nontrivial complex representation of Sp(n) of dimension <=2n is the defining representation up to equivalence. The SU(s) representations of dimension <=s+1 (s odd >=3) are defining or dual-defining, with a trivial line if the dimension is s+1. These statements follow from the same minimum-dimension tables or the Weyl dimension formula for the fundamental weights. Thus the images are respectively a standard symplectic subgroup and the stabilizer of a unit vector. Conjugate first to standard P and then within P, which is transitive on the unit sphere, to make the Q fixed vector standard. The resulting target metric is in F_Q if X=P or F_P if X=Q.

We have obtained a pointed isometry f from g to the target metric g' intertwining the L actions by an automorphism alpha of L. Since f fixes the identity, alpha preserves H. The automorphisms of P are inner, and those of Q are inner or complex conjugation followed by inner. Simultaneous complex conjugation on the coordinate group SU(d) preserves P,Q and H (use the real standard symplectic form); its restriction to P is inner. Composing f with it if necessary and replacing g' by the corresponding isometric metric in the same family, we can make alpha inner, conjugation by l0 in N_L(H). In homogeneous-space coordinates f(lH) = l0 l l0^(-1)H. It is the product of left l0 translation, which is an isometry of g', and a right equivariant diffeomorphism in D. Thus g is the D-pullback of g', proving 2 implies 3.

Conversely, metrics in F_Q and F_P have a simply transitive left or right SU(d) isometry subgroup, respectively; pulling back by D preserves L and transports that subgroup. If l were an ideal of i, its intersection with the simply transitive simple su(d) would have to be an ideal of that simple algebra. Instead that intersection is precisely one nonzero proper simple factor p or q (the two translation groups intersect discretely). Therefore L is not normal. This proves 3 implies 1, as well as Theorem A. Every metric in these families descends through the center in its invariant coordinate group, giving the asserted intrinsic descent.

The claimed numbers of parameters in F_Q and F_P follow by restricting the adjoint representation of su(d): for Q, the adjoint, off-diagonal standard complex module and one central line are inequivalent real irreducibles; for P the compact symmetric pair SU(2n)/Sp(n) has irreducible real exterior-square traceless complement (also for n=2). In each case invariant symmetric forms are independent scalar multiples of the reference inner product on these summands.

## 6. Every normal case, without any spectral hypothesis

If L is normal in I, the normalizer algebra formula from Section 3 now gives i = l + c_i(l), so I = L B^0. The multiplication L x B^0 -> I is a finite covering, because the commuting factors meet in the finite center of L. The rational homotopy of B^0 <= Sp(1) x U(1) vanishes in degrees >=4.

Let A0 be any connected closed transitive subgroup of I, and lift its identity component along that finite covering. Its orbit map to K factors as the product of the three coordinate maps through P, Q and B^0 (at the origin it is p b(o) q^(-1)). The stabilizer fibration makes it surjective on rational homotopy in degrees 4n-1 and 4n-3. In the first degree only P can contribute; in the second only Q can contribute. By top-degree detection both projections of the lifted subgroup onto P,Q are full. Its Lie algebra contains p and q as separate ideals projecting isomorphically onto these factors: the surjective projections come from simple ideals, they are nonisomorphic, and neither can map nontrivially into the Lie algebra of B^0. Other ideals commute with the respective surjections. Therefore A0 contains L.

For any finite free isometric group Gamma yielding a homogeneous quotient K/Gamma, the identity component of its normalizer acts transitively on K: isometries of the quotient lift through the simply connected Riemannian cover, and the connected orbit upstairs has full tangent dimension. This connected normalizer centralizes the finite group, so by the preceding paragraph Gamma commutes with L and belongs to B. Conversely each finite subgroup of B acts freely because its action commutes with the transitive group L, and the induced quotient is homogeneous under L. This proves the deck assertion of Theorem B.

The D-coordinate action on the invariant Gram blocks was computed in [the component calculation](su-even-components-agent71.md). Its use here is unconditional: for any invariant metric B consists exactly of the representatives preserving the Gram. If C is nonzero, write C = lambda U for a unit quaternionic intertwiner U and lambda>0. Preservation of the two standard blocks ties k to beta by K(k)=U J(beta) U^(-1), where K(k) acts on V_P and J(beta) is complex phase exp(is beta) on V_Q. This determines k uniquely and its adjoint on E is rotation about u_C by angle of magnitude 2s beta. The remaining conditions are preservation of M,b. Thus R is the intersection of their rotational stabilizer with this axis circle; it is either trivial, order two or the whole circle. The preimage B in the beta circle is accordingly C_(2s), C_(4s) or the full graph circle. If C = 0 the phases are independent, and B is the direct product of the quaternionic preimage of R and U(1). A finite R has only half-turns as nonidentity elements: a rotation of any other angle preserving M,b forces a scalar perpendicular plane, eigenaxis and axial b, and hence the full rotation circle. Such a finite group is elementary abelian of exponent two, with at most three pairwise orthogonal half-turn axes, giving exactly 1,C2,V4. Any infinite closed subgroup of SO(3) has positive dimension and contains a full circle.

It remains to distinguish an arbitrary homogeneous finite quotient from one diffeomorphic to PSU(d). We use [the integral topology theorem](zero-cross-deck-obstruction-agent71.md): an equivariant cyclic subgroup of order d with generator phases (a,t), gcd(d,a,t)=1, has H^4(K/Gamma;Z) cyclic of order gcd(d,a^2+(n-1)t^2), whereas H^4(PSU(d);Z) has order n. Matching these groups forces gcd(a,d)=1. Thus the quaternionic projection of any such deck group must have order exactly d. This topology obstruction applies regardless of C or the spectrum.

An intrinsic local isometry to a homogeneous metric on PSU(d) lifts to a global isometry of their complete simply connected homogeneous covers, by analytic continuation of local isometries of complete real-analytic homogeneous Riemannian manifolds (as in the earlier intrinsic proofs). The transferred cyclic deck group of order d must therefore be in B, with full-order quaternionic projection. If R is finite the quaternionic projection has element orders dividing four, and has orders dividing two when R is trivial. Hence d>=6 is impossible on all finite R strata, and d=4 requires nontrivial R.

Conversely if C=0 and R contains a circle, choose beta=2pi/d and the quaternionic phase of order d with eigenvalues exp(-is beta), exp(is beta) (after conjugating its axis in D). If C=0, n=2 and R is finite nontrivial, choose an order-four quaternion from the preimage of a half-turn, independently beta=pi/2. If C is nonzero and R is a circle, beta=2pi/d produces the prescribed quaternionic eigenvalues up to conjugacy; if n=2 and R is the half-turn subgroup, beta=pi/2 produces a half-turn because s=3 is odd. In all four cases the selected cyclic subgroup is equivariantly conjugate by a P normalizer to the canonical scalar group: for the displayed phases p_k q_beta^(-1) = exp(-i beta) I_d. Its quotient is diffeomorphic to PSU(d), and the induced homogeneous metric is locally isometric to g. This proves Theorem B, including sufficiency.

## 7. Scope and verification

This is a complete written structural argument relative to the standard published factorization classification, representation tables, rational homotopy of compact Lie groups and the elementary Chern-class computation in the preceding checkpoint. It does not rely on curvature rank certificates, numerical experiments, or genericity assumptions. The two arithmetic lemmas in DeckProjection71.lean were kernel checked in the preceding checkpoint; the present Lie theory and topology are not fully formalized. A reviewer should particularly audit the minimal enlargement, the diagonal-factor exclusion and the possible low-rank factorizations. The old spectral criteria remain useful direct sufficient tests and independent proof routes, but are no longer necessary for the specified L action if this theorem is accepted. No claim is made about priority against the currently inaccessible MathOverflow answers or about another original problem.
