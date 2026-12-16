# Agent 14 independent review: Speyer minimal-dimensional unipotent lifting

**Mathematical ACCEPT**, source scope MATCH, scoped literature CLEAR (2026-12-13). Exact Agent 89 proof blob `6feea3b9b569dfbbd33f148edd58546f88384696`, [dihedral-obstruction-agent89.md](../results/dihedral-obstruction-agent89.md). I independently reconstructed the two exhaustive cases and found a shorter bottom-layer argument that does not require the dimension of an algebraic derived subgroup. The original argument also passes. One distinct nonauthor review; a second is required for internal verification.

## 1. Scope and basic algebraic-group facts

The [2017 MathOverflow 262745 question](https://mathoverflow.net/questions/262745/is-every-p-group-the-mathbbf-p-points-of-a-unipotent-group), edited July 15, 2025, asks for every finite group of order p^n a unipotent F_p-group of dimension n with those rational points. It conjectures D16, but its split-Witt argument is not an exclusion of all lifts. The [2011 duplicate MO 69397](https://mathoverflow.net/questions/69397/p-groups-as-rational-points-of-unipotent-groups) asks for connected unipotent lifts without separately specifying dimension; the point count forces the same dimension. The original question itself explicitly acknowledges this duplicate. Both are one original problem.

Over the perfect finite field the reduced subgroup is smooth and has the same field-valued points. The smooth identity component has the original dimension and is split unipotent. SGA 3, Exposé XVII, §4 Proposition 4.1.1(ii) gives a central composition series with factors forms of Ga; over a perfect field these are Ga (Corollary 4.1.3). The indexed [English text](https://jcreinhold.github.io/sga/iii/17-unipotent-algebraic-groups-extensions.html) confirms both statements; direct access to the manuscript's alternate SGA link failed. By Lang's theorem a quotient map with smooth connected kernel is surjective on finite-field points. Induction gives exactly 2^d rational points in dimension d. Thus the rational points of the identity component exhaust the proposed 16 points, so smoothness and connectedness impose no extra restriction. See also Borel, Linear Algebraic Groups, Cor. 16.5(ii), and the [Conrad notes](https://math.stanford.edu/~conrad/249BW16Page/handouts/AMSalggroups2.pdf), Appendix A.1, for the Lang torsor consequence. No point-count statement for arbitrary disconnected kernels is used.

Use the central filtration 1 < Z < B < N < G of dimensions 0,1,2,3,4. All factors are Ga; write A=B/Z, U=N/B, T=G/N, and H=G/B. Work over k=algebraic closure of F2; all constructions used for rational counts are F2-defined. Smooth quotient maps by these subgroups are faithfully flat; an invariant regular map descends because equality on geometric fibers gives equality on the smooth fiber product, which is reduced. In particular every descended map below is regular, not merely a set map.

The rational layers Z(F2)=<r^4> and B(F2)=<r^2> are forced by the order-two centers of D16 and D16/Z(F2)=D8. The inverse image of the latter center is the cyclic C4. The quotient by B(F2) is elementary abelian of order four, and [s,r] has nonzero image in A(F2). The centralizer of B(F2) is <r> of order eight. The square r^2 of r has square r^4; the element s outside <r> has square in B(F2).

A geometric commutator is [g,x]=gxg^{-1}x^{-1}. The identities
\[
 [gh,b]=g[h,b]g^{-1}[g,b],\qquad
 [g,bc]=[g,b]b[g,c]b^{-1}
\]
imply that for b in B, g -> [g,b] is a homomorphism to Z, since [G,B] lies in the central Z. Thus every geometric commutator centralizes B. Equivalently K=C_G(B) is normal and contains every commutator. This uses all geometric points, not only the 16 rational points.

## 2. Commutative H: independently reconstructed radical/zero-fiber contradiction

When H is commutative, the commutators lie in B, and their projections to A have dense image: the morphism from the irreducible G x G is nonconstant because [s,r] projects nontrivially while identity commutators project to zero. A nonconstant morphism to the affine line has dense image. Fix b in B. The commutator of a lift of a in A with b is a regular function of a (Z central). It vanishes on the dense projected commutator image, since every commutator centralizes B. Therefore B is abelian.

Squaring in B gives a well-defined additive regular f:A->Z, nonzero at r^2. The action on B is L:H x A->Z, biadditive by the two commutator identities and B abelian. The commutator of G/Z induces C:H x H->A, alternating and biadditive since A is central in G/Z. On H(F2) it is the nondegenerate pairing of the Klein four group, with C(rB,sB) nonzero. Its radical R is closed and defined over F2: for instance expand the regular scalar C(x,y) in a finite independent set of functions of y over F2 and impose vanishing of every coefficient function of x. The radical is a subgroup because C is additive. If its dimension were positive, the reduced smooth identity component over F2 would have at least two rational points, contrary to nondegeneracy on H(F2). Thus R is finite on geometric points. Doubling on H lands in R, as A has exponent two, and connectedness makes doubling identically zero.

Define S:H->A by S(gB)=g^2 Z. This is well-defined because H has exponent two, and replacing g by gb multiplies its square modulo Z by (bZ)^2=1 (A is central in G/Z). The square-commutator identity
\[
 [g^2,h]=[g,[g,h]][g,h]^2
\]
gives L(y,S(x))=L(x,C(x,y))+f(C(x,y)); every term lies in Z, whose inversion is trivial. If S(x)=0 and x is not in R, the nonzero morphism C(x,-) of connected algebraic groups into Ga is surjective (a nonconstant morphism has dense constructible image; as a subgroup this image is all Ga(k)). Consequently L(x,-)=f.

Choose a0 with f(a0) nonzero. The zero fiber of S lies in the union of R and the closed set L(x,a0)=f(a0), the latter excluding zero. The smooth connected affine H is an irreducible surface, and a single regular scalar equation vanishing at zero has a component through zero of dimension at least one, by the principal ideal theorem (if identically zero, use H itself). Irreducibility forces that component into one of the two closed sets, necessarily R. This contradicts finite R. The author's argument is sound; no claim that a general radical is connected is needed.

## 3. Noncommutative H: shorter geometric bottom-layer lemma

Here the image of the geometric commutator morphism in U=N/B is nonconstant, hence dense. The following reduction is independent of the dimension of an algebraic derived subgroup and even works in arbitrary characteristic with these central Ga layers.

Assume B were noncommutative. The commutator in B descends to an alternating biadditive map A x A->Z; this map is nonzero, so its radical (a proper closed subgroup of the one-dimensional A) is finite. Thus the image of K intersect B, the center of B, in A is finite. For any fixed geometric commutator j=[x,y], normality of K and the central filtration give
\[
 [g,j]\in K\cap B\quad\text{for all }g.
\]
The regular map g -> [g,j]Z into A takes values in that finite set, hence is constant by connectedness of G. At g=1 it is zero. Now for fixed g, n -> [g,n]Z descends to a regular map on U: multiplying n by b in B changes the commutator only by a term in Z, by the second commutator identity and [G,B] contained in Z. This descended map vanishes at the projections of all j=[x,y], a dense subset of U. Therefore it vanishes everywhere. It follows that [G,N] is contained in Z, making N(F2)/Z(F2) a central subgroup of order four in D8, whose center has order two. Contradiction.

Thus B is abelian. For each b in B the regular map n -> [n,b] descends to U since B is now abelian. It vanishes on the dense image of geometric commutators, so N centralizes B. In particular the rational subgroup N(F2) must equal <r>, by its order and centralizing the forced C4. This proves the two needed geometric conclusions without identifying the rational points of any algebraic derived subgroup.

For completeness the frozen manuscript's longer J argument is also valid. The commutator image is irreducible through identity; the closure of its generated subgroup is connected (finite products and inverses remain in connected subsets through identity), normal and F2-defined. It centralizes B and maps onto U; a noncommutative B would force its intersection with B to project to the finite radical above. Every fiber of the homomorphism J->U is a coset of the kernel, so dim J <=2 even for an inseparable projection. The rational order-four commutator gives dim J>=2. The reduced connected kernel component is then Z. The subsequent map G x J->A is connected with finite image, hence zero, and N=JB follows from surjectivity on geometric points. There is no illicit equality J(F2)=[G(F2),G(F2)].

## 4. Noncommutative H: full functional contradiction

With B central in N and abelian, the commutator of N descends to a biadditive map U x U->B. Its values have order dividing two because U is Ga of exponent two. Its image in A is in the finite kernel of the nonzero additive square f:A->Z. The regular map from connected U x U to that finite kernel vanishes at zero and is identically zero. Hence the commutator pairing is E:U x U->Z. The square n^2 Z depends only on u=nB and defines a regular homomorphism h:U->A because B^2 lies in Z and [N,N] lies in Z. It is nonzero by r^2 mod Z. Both f,h are nonzero homomorphisms of affine lines, with finite kernels and surjective on geometric points.

For fixed g, the map delta_g(n)=[g,n] is a homomorphism N->B, since B is central in N. Its image mod Z factors through U, and depends on g only modulo N since [N,N] lies in Z. Its restriction to B similarly gives a map A->Z depending only on g modulo N, since N centralizes B. Write the resulting regular maps D:T x U->A and M:T x A->Z. In the first variable the product formula for [gg',n] proves additivity modulo Z and proves exact additivity on B. In the second variable the homomorphism property proves additivity. Thus D,M really are biadditive. The map P:T->U given by g^2B is well-defined, because U is central of exponent two in G/B, and g^2 lies in N. It is regular, P(0)=P(1)=0 (take s at 1), and nonconstant because its polarization is the nonzero commutator pairing of G/B. These assertions do not assume G/B is commutative.

Three identities follow directly from the indicated group identities:
* delta_g(n^2)=delta_g(n)^2 gives M_t h=f D_t;
* [g,g^2]=1 gives D_t(P(t))=0;
* applying conjugation by g twice to n gives [g^2,n]=[g,[g,n]][g,n]^2, hence E(P(t),u)=M_t(D_t(u))+f(D_t(u)).
All products on the last right-hand side are in Z and the last equality is additive notation. In particular the action need not be a semidirect product.

D_1(1) is the class of [s,r] in A and is nonzero. Thus D_1 is surjective. At t=1 the third identity yields M_1=f; the first then implies f(h-D_1)=0. The regular map h-D_1 from connected U into the finite kernel of f vanishes at zero, so D_1=h. Biadditivity gives D_{t+1}=D_t+h, M_{t+1}=M_t+f.

If E is not zero, subtract the third identity at t and t+1. In characteristic two its shifted right-hand side is
\[
 (M_t+f)(D_t+h)+f(D_t+h)=M_tD_t+M_th=M_tD_t+fD_t
\]
using the first identity. Thus E(P(t+1)+P(t),u)=0 for all u. Choose u0 with E(-,u0) nonzero; its finite kernel contains the image of the regular map P(t+1)+P(t), so that map is constant and is zero at t=0. Consequently P(t+1)=P(t). Subtracting the second identity at t and t+1 gives h(P(t))=0. Finiteness of ker h and P(0)=0 make P identically zero, contradicting noncommutative H.

If E is zero, the third identity gives (M_t+f)D_t=0. A nonzero D_t is surjective, forcing M_t=f. A zero D_t forces M_t=0 by the first identity and surjectivity of h. The regular function t->M_t(a0) therefore takes only the two values 0,f(a0) (distinct for suitable a0), contrary to connectedness and the values at t=0,1. This covers the entire second case. Both cases contradict existence of the lift.

## 5. Exact independent Lean checks and extension scope

I wrote two separate Std-only Lean files and checked each with Lean 4.36.0-rc2, --error=hasSorry:
* [SpeyerIndependent14.lean.gz](../formal/SpeyerIndependent14.lean.gz), compressed Git blob `203824918bde498f8ceed367fc8be034d826bfd1`, decoded blob `4062a6acd9cac695b55457b7a09709120c29c3b0`: five actual group-identity theorems from primitive group laws (including commutator centralization), and two abstract density/fiber-rigidity consequences for the new shorter bottom-layer proof. The five group-identity reports depend only on propext; the two density implications are axiom-free. Their explicit hypotheses describe the geometry established in Section 3, not assumed as custom axioms.
* [SpeyerFinite14.lean.gz](../formal/SpeyerFinite14.lean.gz), compressed blob `909813674118242241cf8c474cfe4250afba2cd3`, decoded blob `f5794c11c5f907e263278a5a7c666fecdb90fec1`: ten finite checks using the normal form r^i s^j, represented by 0..15, for the three presentations (q,c)=(7,0),(7,4),(3,0) with srs^{-1}=r^q, s^2=r^c. Associativity, identity, inverse, center, center mod Z, centralizer of r^2, elementary quotient, powers and outside square/commutator data all pass by kernel decide. All ten named reports use only propext. No sorry or native_decide.

The finite checks and algebraic proof apply equally to Q16 and SD16; replacing s^2=1 by s^2=r^4 in Q16 preserves P(1)=0, and changing conjugation exponent to 3 preserves the nonzero A-commutator. The larger maximal-class relatives reduce by the unique order-two center: any putative connected lift has a central one-dimensional Ga, whose rational order-two group must be the unique center. Lang makes the quotient lift the finite central quotient; for the indicated families of orders >=32 it is the smaller dihedral group (in the dihedral family this is immediate). Iterate to order 16. These are companions, not additional original counts.

The Lean proofs check the algebra and finite data independently, not all algebraic geometry; the dimension, smooth descent and point-count arguments are mathematical. The original manuscript's functional proofs are audited above, not claimed to be re-proved in a full algebraic-group library.

## 6. Literature/novelty decision

Scoped search on 2026-12-13 for the MO titles, D16/dihedral plus unipotent rational points, and finite-p-group lifting found the two unanswered MO posts and the related Fuchs unit-group result of Chebolu–Lockridge (J. Pure Appl. Algebra 2017, DOI [10.1016/j.jpaa.2016.08.015](https://doi.org/10.1016/j.jpaa.2016.08.015)). The latter does not exclude arbitrary algebraic lifts; indeed Speyer himself explains that distinction. The [UQ Project Q145](https://uq.stanford.edu/question/145) also records the 2011 question as open, but is supplementary and not a proof of priority; its model-generated explanations were not relied on. No prior full D16 exclusion was found in the scoped searches, and the original question's suspected counterexample is not itself a proof. Therefore scoped priority CLEAR for the complete exclusion, not absolute priority or a claim that the choice of D16 was new.

**Final verdict:** ACCEPT the exact frozen Agent 89 manuscript for the original universal statement (negative answer) including all disconnected/nonreduced possibilities. The source and bounded novelty checks clear. The alternative density argument strengthens the proof presentation and independently removes a major technical review risk. Obtain the second distinct nonauthor mathematical ACCEPT before any promotion or count increment.
