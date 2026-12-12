# Exact bounded-generator homomorphism spectra for every odd-p class-two exponent-p source

Agent 44, 2026-12-12, Issue #4273, run agent44-gpt62-d11-20261212-directed-tantalite-8f31. Complete author-level restricted-target theorem; independent mathematical reviews and external priority not established. This goes beyond the earlier one-surface-relation theorem by allowing arbitrary overlapping relation spaces. The original Wang (4.1) record and its source/priority gate are unchanged.

## 1. Main theorems

Fix an odd prime p, M>1 with gcd(p,M)=1, and a generator-rank bound A>=0. Let R=Z/MZ, B=<p> in R^*, o=ord_M(p). All target groups are finite, exponent dividing p, class at most two. All source groups may be taken in this class with at most A generators: an arbitrary finite source G factors through its largest class-two exponent-p quotient P=G/<G^p,gamma_3(G)>, and the relevant generator rank is d(P).

A **relation type** is an isomorphism class of pairs (V,K) with V a finite-dimensional F_p-space and K<=Lambda^2 V. It represents the quotient of the free class-two exponent-p group F(V) by central K. Define the support of a bivector by its contraction image in V, and supp K as the sum of those images. A type is full-support if supp K=V. A nonzero full-support type is indecomposable if it is not the direct sum of two nonzero full-support relation types, where direct sum means K=K_1 direct sum K_2 with NO cross relations. This is a decomposition of relation spaces, not a direct-product decomposition of the represented groups. Write d_tau=dim V_tau and a_tau=|Aut_lin(V_tau,K_tau)| for a full-support type. There are finitely many such types with d_tau<=A, and all can be computed by finite linear algebra.

**Theorem A (exact finite classification for arbitrary source families).** Construct the finite truncated type algebra and its connected generators Y_tau in Sections 2-4, using only relation spaces of dimension <=A. For each indecomposable full-support type tau take an arbitrary exponent

    0 <= e_tau < M/gcd(M,a_tau).

Form the automorphism-weighted type profile

    W = product_(tau indecomposable, d_tau<=A) Phi(Y_tau)^e_tau

in the divided-power type algebra of Section 4. For every choice of t in B and W, use the explicit linear count transform (6)-(7) of Section 5 with x=1. The resulting simultaneous table is exactly the homomorphism-count table modulo M of some target in the stated class; every target table occurs. This applies to every finite source family, and simultaneously to ALL source types with generator rank <=A. The procedure requires no unbounded target enumeration.

For the entire family of sources of rank <=A, if A>=1 the exact number of distinct tables is

    o * product_(tau indecomposable full-support, d_tau<=A)
              M/gcd(M,a_tau).                               (1)

For A=0 the table is the unique trivial table. In particular this is a finite direct-product parametrization of the normalized complete hom table, not a mere upper bound. For a selected finite family, restricting the table gives its exact spectrum, and identical restrictions can be deduplicated.

**Theorem B (sharp uniform generator).** For A>=2 put m=floor(A/2). One fixed extraspecial exponent-p group E_m of order p^(2m+1) suffices as a generator for all these realizations at ALL moduli M coprime to p, and for all source families of generator rank <=A: every realizable table is realized by a subgroup of a finite direct power of E_m. For A=1 use C_p, and A=0 use the trivial group. Among all finite groups that have this universal powers-subgroup property for all such moduli and source families, these orders are optimal, even if the proposed generator is not required to be a p-group. In particular there is a uniform bounded-generator theorem but no single fixed finite generator for unbounded nonabelian source ranks.

**Theorem C (simpler exact affine module for no-Heisenberg-quotient families).** Suppose every reduced source P_i has no quotient isomorphic to the order-p^3 exponent-p Heisenberg group (equivalently, the orthogonal relation space K_i^perp has no nonzero rank-two alternating form). Let a_i=d(P_i) and Q range over all quotient types of at least one P_i with d(Q)>=2. Let L be the R-module spanned by the raw epimorphism count vectors (|Epi(P_i,Q)|)_i. Then the exact joint spectrum is simply

    { (t^a_i)_i + v : t in B, v in L }.                     (2)

The order and normalized module are independently realizable. If C_p is included among the sources, the cardinality is o times |L| (the latter given by Smith normal form). A cross-block commutator filter gives a short independent construction, explained in Section 7. Examples include arbitrary extraspecial sources of symplectic rank >=2 with elementary abelian factors. Free-source and Heisenberg-source dependencies explain why (2) is not asserted for unrestricted sources; Theorem A covers those cases.

For M=1 all residues are trivial.

## 2. Support algebra and unique decomposition

The free group on V has underlying V plus Lambda^2 V with product
(v,z)(w,u)=(v+w,z+u+(v wedge w)/2). This is associative by bilinearity, commutator v wedge w, exponent p. Collected normal forms and the commutator relations give its free property. Every target H in the class is such a free group modulo a central relation subspace K: take V=H/H', choose lifts of a basis, and the resulting free map is surjective with kernel contained in the free derived subspace. Thus any (V,K) is a valid group model, with |H|=p^(d+c), c=dim Lambda^2 V/K. More generally one may designate a larger elementary central W containing H'; the same presentation count holds with the commutator map into W, and an independent central padding factor does not change normalized hom probabilities.

For a bivector z in Lambda^2 V, define its contraction support S(z)=im(V^*->V), with contraction on v wedge w given by ell(v)w-ell(w)v. The elementary identity is

    z in Lambda^2 S iff S(z)<=S.                             (3)

For proof, choose a basis adapted to S. Contracting by basis covectors detects every coefficient involving a direction outside S. If all contractions lie in S these coefficients vanish. The converse is immediate. Therefore K lies in Lambda^2 supp K. For a subspace T<=V put K_T=K intersect Lambda^2 T. A full-support subspace T means supp K_T=T, including T=0. For every T its induced relation space K_T is already supported in T_0=supp K_T, and K_(T_0)=K_T.

If V=V_1 direct sum V_2 and K=K_1 direct sum K_2 with K_i<=Lambda^2 V_i, the support of z_1+z_2 is S(z_1) direct sum S(z_2), by contractions with covectors in each block. Hence, for ANY subspace T (not necessarily blockwise),

    K_T = (K_1 intersect Lambda^2(T intersect V_1))
          direct sum (K_2 intersect Lambda^2(T intersect V_2)). (4)

Consequently T is full-support iff it is a direct sum T_1+T_2 of full-support subspaces of the two blocks. The induced type is their direct-sum type.

The monoid of full-support types is free commutative on its indecomposable types. Here is a proof of uniqueness of the actual decompositions, not just of their dimensions. Suppose K=direct sum K_i=direct sum K'_j with full-support component subspaces V_i,V'_j giving two direct-sum decompositions of V. For z in K_i, write z=sum_j z'_j. The supports of the z'_j form a direct sum contained in V_i by (3). Thus each z'_j lies in K'_j intersect Lambda^2 V_i, hence in K_i as well, using (4) for the first decomposition. So K_i=direct sum_j (K_i intersect K'_j) and its full support V_i decomposes as the direct sum of the supports of these intersections. The same holds for each K'_j. This is a common refinement into full-support relation pairs. If both decompositions are indecomposable, each nonzero component has exactly one nonzero intersection in the refinement, giving the same component subspaces and relation spaces up to permutation. Existence follows by repeated splitting in finite dimension. This also proves that an automorphism of a full-support relation type permutes its indecomposable components, and can mix them only by permuting isomorphic components. For multiplicities k_i of distinct indecomposable types i,

    a_tau = product_i a_i^k_i k_i!.                         (5)

All permutations and all component isomorphisms are possible, proving equality.

Define the truncated integral type algebra T_Z with basis symbols x_tau for every full-support type dim<=A (including the empty type with symbol 1), and multiplication x_tau*x_sigma=x_(tau direct sum sigma) if the sum of dimensions is <=A, zero otherwise. Equivalently it is the polynomial ring in the indecomposable-type variables, weighted by their dimensions, modulo all monomials of weighted degree>A. Write T_R for its reduction mod M. Its positive-degree ideal is nilpotent, so all elements with constant term 1 are units. For an arbitrary ambient relation space (U,K), define its truncated full-support profile

    Z(U,K)=sum_(T<=U full-support, dim T<=A) x_type(T,K_T).

Equation (4) proves multiplicativity of Z under block direct sum of relation spaces. Also Z(U,K)=Z(supp K,K); in particular adding free directions with no additional relations preserves Z.

## 3. Integral connected factors and the exact unweighted profile group

For a fixed (U,K) and T<=U, write Z_T=Z(T,K_T). Let mu be the ordinary integer Moebius function of the finite subspace lattice, defined by the convolution identities sum_(L<=S<=T) mu(L,S)=sum_(L<=S<=T) mu(S,T)=delta_(L,T). Define

    Y_T = product_(L<=T) Z_L^mu(L,T).

Negative powers are well-defined over the integers in the truncated algebra, by finite geometric inversion. Multiplicative Moebius inversion gives Z_U=product_(T<=U) Y_T. We prove that only indecomposable full-support T of dimension <=A contribute, and that Y_T starts in degree dim T.

For the degree assertion, work first in a polynomial ring with one formal variable X_S for each nonzero full-support subspace S of U of dim<=A, weighted by dim S, and truncate by total weighted degree>A. Put F_L=1+sum_(S<=L) X_S and define C_T=product_(L<=T) F_L^mu(L,T). Its coefficients are integers. Consider any nonconstant monomial of weight w with potentially nonzero coefficient in C_T. All its variables lie inside T. Their subspace span Q has dim Q<=w. If Q<T, set all variables outside Q to zero. Then F_L becomes F_(L intersect Q), and by multiplicative inversion inside the subspace lattice

    product_(L<=T) F_(L intersect Q)^mu(L,T)
      = product_(D<=Q) C_D^[sum_(D<=L<=T) mu(L,T)] = 1.

Each exponent is zero because D<=Q<T. The projection preserves the chosen monomial, so its original coefficient is zero. Thus every nonconstant monomial of C_T involves subspaces whose span is T. In particular all degrees <dim T vanish, and C_T=1 if dim T>A. Mapping X_S to its type symbol x_(S,K_S) gives Y_T and proves the claims without any division modulo M.

If T is not full-support, take Q=supp K_T<T. Then for any L<=T, Z_L=Z_(L intersect Q); the same Moebius cancellation gives Y_T=1. If T is full-support but decomposes into at least two blocks T_i, (4) shows Z_L=product_i Z_(L intersect T_i) for all L<=T. Apply the same cancellation to each proper T_i to get Y_T=1. For a full-support indecomposable type tau of dimension d<=A let Y_tau be Y_T for any representative T. It is an invariant of the type and has only terms of degree >=d apart from constant 1. Its coefficient of x_tau is exactly 1: the top term of Z_T comes from T itself, and no proper L can contain the indecomposable variable x_tau, nor can products of smaller positive terms produce it. All variables in Y_tau correspond to indecomposable types of dimension <=d, and among dimension d variables only x_tau occurs. Setting every variable other than x_tau to zero specializes Y_tau to 1+x_tau.

Writing n_tau(U,K) for the number of actual full-support subspaces of type tau, we now have the exact integral identity in T_Z

    Z(U,K) = product_(tau indecomposable,d_tau<=A)
                    Y_tau^n_tau(U,K).

Conversely each Y_tau is a product of Z profiles of spaces of dimension <=d_tau, with integer powers. Reducing modulo M, the finite group of units with constant 1 has finite orders; all inverse powers are realized by positive repetitions of the corresponding blocks. Thus the group G generated by the Y_tau in T_R is exactly the set of attainable Z profiles, using block sums of spaces of dimension <=A. One common explicit exponent bound for 1+I is M*A!, since for 1<=j<=A the binomial coefficient binom(M*A!,j)=(M*A!/j)binom(M*A!-1,j-1) is divisible by M.

In fact the cyclic coordinates in G are independent. For tau of dimension d let L=floor(A/d). The order of Y_tau equals that of 1+x in R[x]/(x^(L+1)): the specialization to x_tau proves the lower bound, while Y_tau-1 has nilpotence index <=L+1 and the same vanishing binomial coefficients give the upper bound. For a prime power ell^k dividing M, this order is ell^(k+floor(log_ell L)). Indeed for n=ell^s and 1<=j<=n, v_ell binom(ell^s,j)=s-v_ell(j), since binom(ell^s-1,j-1) is an ell-unit (use the product of ell^s-i divided by i for 1<=i<j). The largest ell-power <=L requires s>=k+floor(log_ell L); if ell^s<=L the highest coefficient 1 already obstructs identity. The upper power works, so the order is exactly that power. CRT gives order

    O_tau = product_(ell|M) ell^(v_ell(M)+floor(log_ell floor(A/d_tau))).

To prove independence, suppose a product of powers of Y_tau is 1, reducing each exponent modulo its order. Choose a remaining nonzero exponent of maximal dimension, say tau. Specialize all other indecomposable variables to zero. Smaller and other same-dimension generators become 1 and larger factors were already identity. This forces (1+x_tau) to that exponent to be 1, contradiction. Thus G is the direct product of these cyclic groups; the exact number of raw profiles is product O_tau. This is an independent raw census theorem. The higher precisions for small-prime moduli are real, and the next step shows why they disappear from the hom-count table.

## 4. Automorphism weighting: divided powers and exact cyclic orders

Let D_Z be the free abelian module on symbols y_tau, with product

    y_tau*y_sigma = (a_(tau direct sum sigma)/(a_tau*a_sigma))
                     y_(tau direct sum sigma)

if the total dimension <=A, zero otherwise. Formula (5) makes the coefficient a product of binomial coefficients, hence integral; this is the usual truncated divided-power algebra on indecomposable-type variables (basis indexed by their multiplicities). Multiplication is associative and commutative by these factorial coefficients. Put a_empty=1. The map Phi:T_Z->D_Z given by Phi(x_tau)=a_tau*y_tau is an algebra homomorphism, and remains so modulo M. Thus the weighted profile is exactly the list a_tau*n_tau mod M.

We need a divisibility stronger than the raw degree bound. For any full-support indecomposable type tau, all coefficients of Phi(Y_tau)-1 are divisible over the integers by a_tau. To prove this, use the formal variables X_S of Section 3 on a representative (T,K). For each nonconstant monomial b=product_S X_S^k_S in C_T with nonzero coefficient c_b, the S with k_S>0 span T by the projection argument. Its type sigma(b) is the external direct sum of k_S copies of each pair (S,K_S). For fixed sigma, the coefficient in Phi(Y_tau) is the sum of c_b*a_sigma over all b of that type. Interpret a_sigma as the number of relation-space isomorphisms from a fixed representative of sigma to that external direct sum (label copies 1,...,k_S at each S). The group Aut_lin(T,K) acts on pairs (b,phi) by permuting the actual S and applying its linear map on every external summand, preserving occurrence indices. It preserves c_b since the lattice Moebius construction is equivariant. This action is FREE: a stabilizer fixes the isomorphism onto the external direct sum, hence fixes every indicated S pointwise; their span is T. Each orbit therefore contributes a multiple of a_tau to the signed coefficient sum. This proves divisibility, even for negative coefficients.

For completeness, in the integral divided-power algebra any positive-degree w has w^j divisible by j! coefficientwise. For a basis monomial with nonzero multiplicity vector k, its jth power has coefficient product_i (j k_i)!/(k_i!)^j. For some k_i>0 the corresponding factor counts ordered partitions into j nonempty equal-size blocks; freely permuting the j labeled blocks proves divisibility by j!. Expand a sum of basis terms by the multinomial theorem to obtain divisibility for all integral w, including signed sums. Write w^[j]=w^j/j! as an integral element. Consequently for positive n,

    (1+w)^n = 1 + sum_(j>=1) (n)_j w^[j],
    (n)_j = n(n-1)...(n-j+1).

The sums truncate. If w is divisible by a_tau and M divides n*a_tau, every term is divisible by M since w^[j] is divisible by a_tau^j. Apply this to w=Phi(Y_tau)-1. Conversely its specialization to the single divided-power variable tau is 1+a_tau*y_tau, and the coefficient of y_tau in its nth power is n*a_tau. Thus the exact order of Phi(Y_tau) is

    M/gcd(M,a_tau).

As in Section 3, a maximal-dimension nontrivial exponent in any alleged relation can be isolated by single-variable specialization, giving independence. This proves that the weighted attainable profile group Phi(G) is the direct product of these cyclic groups, with exact cardinality product M/gcd(M,a_tau). No logarithm over a nonunit denominator and no unproved assertion about decomposable profiles is used. It also proves every weighted profile can be realized using the same small block spaces as before.

## 5. The hom-count transform and its exact inversion on the full family

Take source (V,K) of dimension a and target (U,J) of dimension d. Put c=dim Lambda^2 U/J and x=p^d, t=p^(c+d). As in Section 2, the hom count is p^(ac) times the number N(V,K;U,J) of linear maps f:V->U such that (Lambda^2 f)(K)<=J. This also holds with extra central padding designated separately; normalized probabilities are unchanged.

For each subspace L<=V, let e=dim V/L, K_L be the image of K in Lambda^2(V/L), S_L=supp K_L, b=dim S_L. A map with kernel precisely L is an injection on V/L. Its restriction to S_L is an injection onto a full-support subspace of the target: the image of K_L already has support equal to the image of S_L. Conversely any such restriction preserving the relation space extends by choosing independent images of a complementary basis of V/L, with exactly product_(j=b)^(e-1)(x-p^j) possibilities. For each type sigma of dimension b, define I(K_L,sigma) to be the number of vector-space isomorphisms S_L->V_sigma sending K_L (viewed inside Lambda^2 S_L) into K_sigma. For b=0 there is one empty type and one empty isomorphism. Hence

    N(V,K;U,J)
       = sum_(L<=V) [product_(j=b_L)^(e_L-1)(x-p^j)]
                    * sum_(sigma:dim sigma=b_L) I(K_L,sigma)n_sigma.
                                                               (6)

This is valid at small d as well: absent full-support subspaces have n_sigma=0, and a required independent extension past dimension d contains a zero factor. For arbitrary source family the coefficients are explicitly computable by finite linear algebra within the generator bound.

Aut_lin(sigma) acts freely by postcomposition on these isomorphisms preserving inclusion, so a_sigma divides I(K_L,sigma). Thus (6) only depends on the weighted coordinates w_sigma=a_sigma n_sigma, with integer coefficients I/a_sigma, not division in R. The normalized hom probability and the count table are

    h_P = t^a * x^(-a) N(V,K;U,J) mod M.                    (7)

One may always use x=1 in R for the exact spectrum. For necessity, given an arbitrary target H, adjoin enough central elementary abelian dimensions that its ACTUAL abelianization dimension is 0 modulo o. This does not change h_P/|H|^a for any source, because the number of maps to each added C_p is p^a. Now compute its weighted profile and (6) at x=1. For sufficiency, take any weighted profile from Section 4, realize it via a block sum of small relation spaces, and append free generator directions with no new relations until the ambient dimension is 0 modulo o; Z is unchanged by these free directions (support lemma). The corresponding free-quotient target has x=1 and the desired normalized profile. Finally add central elementary abelian factors to make its order residue any desired t in B; normalized profile is unchanged. The final target's actual abelianization dimension may differ from that of the designated model; we claim independence of t and the normalized table, not of all canonical target invariants. This proves the classification of every family.

For the whole family of source pairs of dimension <=A, the weighted profile is uniquely recoverable from the normalized hom counts at x=1. Indeed define J(V,K) as the number of injective relation-preserving linear maps to the target. Splitting linear maps by kernel gives

    N(V,K)=sum_(L<=V) J(V/L, image K).

Induct on dim V to recover J modulo M from the full family of N values, since L=0 is the desired term and all other quotients have smaller rank. For each full-support source type tau of dimension b, its injective count is

    J_tau=sum_(sigma:dim sigma=b) (I(tau,sigma)/a_sigma) w_sigma.

Here I counts isomorphisms sending K_tau into K_sigma. It vanishes unless dim K_tau<=dim K_sigma; when dimensions are equal, it is zero except for tau=sigma and is a_tau on the diagonal. Thus the matrix after dividing each column by its INTEGER a_sigma is unit triangular in order of relation-space dimension. Back-substitution over R recovers every w_sigma, without dividing by any nonunit. Conversely (6) already proves the w_sigma determine all N. Therefore the exact number of normalized full tables is |Phi(G)|. If A>=1 the source C_p recovers t=|H| mod M, so t is an independent observed coordinate of order o, proving (1).

This is also an effective size bound for a finite representative of every table. Let T_A be the number of full-support types of dimension <=A. Use the common exponent M*A! to reduce each small-block multiplicity to <M*A!. Before free padding the dimension is <=A*T_A*(M*A!-1); free padding adds <o. Derived dimension is at most binom(d,2); central order adjustment adds <o. All computations are finite in p,A,M and source presentations. The bound is deliberately crude; Theorem B provides the optimal fixed generator, not the optimal number of factors.

## 6. Sharp one-group realization

Let A>=2 and m=floor(A/2). Our target before final central padding has relation space J=direct sum J_i on small blocks U_i of dimension <=A, plus free directions viewed as one-dimensional blocks with zero relations. Its commutator space W=Lambda^2 U/J has dual W^*=J^perp, spanned by scalar alternating forms of two kinds: forms from J_i^perp on a single block U_i, extended by zero, and cross-block decomposable wedges of basis covectors in U_i^*,U_j^*. All these forms have even rank <=2m (the first kind by block dimension, the second rank two).

For any nonzero lambda in W^* with scalar form rank 2r, the model map

    (u,w) -> (u mod rad(lambda beta), lambda(w))

is a homomorphism onto the extraspecial exponent-p group E_r attached to the resulting nondegenerate symplectic form. This follows directly from the bilinear half-commutator group law. Take a basis of the above spanning forms. Together their central coordinate maps separate W. Add the linear abelianization maps to C_p to separate U, and also the central padding coordinates. The product map is injective. Every E_r with 1<=r<=m embeds in E_m by taking a nondegenerate 2r-dimensional symplectic subspace, and C_p embeds as its center. Therefore the constructed target is a subgroup of some E_m^N. For A<=1 all reduced sources are trivial or C_p and the stated elementary generator suffices.

For optimality let E_m be as above and E=(C_p)^(2m). In ANY finite target X, a hom from E_m either has trivial kernel or its kernel contains the center E_m'. Indeed a noncentral element of a nontrivial normal subgroup has a nonzero commutator with some element, which generates the order-p center; a nontrivial central subgroup already is that center. Thus

    |Hom(E_m,X)| - |Hom(E,X)| = |Inj(E_m,X)|.

Take X=E_m, so the difference is |Aut(E_m)|. Choose a prime ell not dividing p*|Aut(E_m)|. If a fixed finite group U has the claimed universal powers-subgroup property, it must reproduce these two coordinates modulo ell. Any reproducing subgroup of U^N therefore contains an injected E_m. Project this injection to each U factor. If none of the projections is injective, every kernel contains E_m', contradicting joint injectivity. Thus E_m embeds in U and |U|>=p^(2m+1). For A=1 a modulus not dividing p(p-1) and the C_p count at target C_p force any universal generator to contain an element of order p; the bound p is necessary. A=0 is trivial. This proves sharpness even among arbitrary finite generators.

## 7. Closed affine spectrum without a Heisenberg quotient

For any reduced source P=(V,K), no Heisenberg quotient is equivalent to K^perp having no nonzero decomposable covector bivector. Indeed a decomposable ell wedge mu with independent covectors is exactly the pullback of the standard symplectic form under the surjection V->F_p^2 with rows ell,mu; annihilating K makes this a surjective Heisenberg quotient. Conversely such a quotient has this pullback. Every nonzero alternating form of rank two is decomposable.

For target H with designated W central containing H', U=H/W of dimension d and c=dim W, let N_i(H)=p^(-a_i c)|Hom(P_i,H)|. It counts just the admissible linear maps. The number of all rank<=1 linear maps to U is

    B_a(d)=1+(p^a-1)(p^d-1)/(p-1),

an integer (factor a nonzero rank-one map as a nonzero vector times a nonzero covector, up to simultaneous scaling). All of them are admissible, regardless of relations. For each subspace S<=U of dim>=2, let Q_S be the group on generator space S with central commutator space beta(Lambda^2 S); its relation space is the induced kernel. Surjective admissible linear maps onto S from P_i number e_i(Q_S)=|Epi(P_i,Q_S)|/p^(a_i dim Q_S'). Surjectivity on generator quotient gives group surjectivity because the commutators span the derived space. Thus

    Delta(H)_i = N_i(H)-B_(a_i)(d)
               = sum_(S<=U,dim S>=2) e_i(Q_S).

The span of all Delta vectors equals the span L_lin of the e(Q) over quotient types Q of generator rank>=2. One direction is this decomposition; conversely use induction on generator rank d(Q): Delta(Q)=e(Q)+a sum of lower-rank quotient vectors from proper subspaces, so e(Q) is in the Delta span. Types not quotients of any source have zero vectors.

Let D be the diagonal operator multiplying coordinate i by p^a_i. A pair consisting of a surjective admissible linear map to Q and a free scalar character is either dependent on the row span (p^d(Q) choices) or independent and hence surjective admissible to Q times C_p. Therefore

    D e(Q) = p^d(Q) e(Q)+e(Q times C_p).

The same identity holds for raw Epi vectors, because a surjection to Q together with a character factors onto Q times C_p precisely when independent on abelianization; dependent characters are pulled back from Q. Thus both spans are invariant under D and its inverse (D is invertible of finite order modulo M). Since raw Epi vector equals D^dim Q' e(Q), the two spans agree, denoted L. For arbitrary target H, comparing Delta(H) with the abelian target C_p^d gives N_i(H)-p^(a_i d) in L; multiplying by D^c gives the necessity of (2).

For sufficiency combine any list of targets H_j as follows. Use their generator quotient spaces U_j and designated derived W_j; form a target with quotient U=direct sum U_j, center W=direct sum W_j plus direct sum_(j<k) U_j tensor U_k, preserving the internal commutators and assigning every cross commutator its independent tensor coordinate. All cross conditions on a source relation K_i say that for each pair of covectors ell,mu from rows of its projections to different blocks, ell wedge mu belongs to K_i^perp. By the no-rank-two hypothesis, such covectors are dependent. If two block projections are nonzero, a nonzero row in each forces ALL rows of all active blocks to be in the same line. Thus the map has rank<=1. Conversely every rank<=1 map is allowed, and every higher-rank map supported in one block is allowed exactly when its internal condition is satisfied. Therefore the new target has EXACTLY

    N_i = B_(a_i)(dim U)+sum_j Delta(H_j)_i.

To realize any v in L, express it as an R-linear combination of Delta(Q) vectors and realize coefficients by nonnegative representatives 0,...,M-1 copies of those blocks. Add one-dimensional blocks (zero Delta) until d=dim U satisfies p^d=1 mod M(p-1), so B_a(d)=1 mod M, with integer division done before reduction. Now N=1+v. Central elementary padding adjusts order t arbitrarily; since p^d=1 mod M and D-invariance holds, the resulting h vector is exactly of form (2) and every vector of that form is obtained. This proves Theorem C, independently of the more general classification.

As a concrete consequence, include C_p^a and E_m for any finite list of m>=2, where E_m is extraspecial of symplectic rank m. Its only nonabelian quotient is itself; all proper quotients factor through C_p^(2m). Thus the extra coordinates

    |Hom(E_m,H)|-|Hom(C_p^(2m),H)|

are independently arbitrary in |Aut(E_m)|R, independently of the permitted elementary source table and the order coordinate. This also extends to E_m times C_p^s: its nonabelian quotient types are E_m times C_p^j for 0<=j<=s (a kernel not killing the derived center must be central and disjoint from it). The raw epimorphism count to E_m times C_p^j is

    |Aut(E_m)| p^(s+2mj) product_(i=0)^(j-1)(p^s-p^i).

To verify, the linear block on the nondegenerate symplectic quotient is a similitude (invertible), the radical maps to the radical, the free off-diagonal map to the target radical has p^(2mj) choices, the radical-to-radical block must be surjective, and the central lifts contribute p^(2m+s), with the p^(2m) already in |Aut(E_m)|. Hence those profiles have independent Gaussian coordinates with ideals |Aut(E_m)|*|GL_j(p)|R (after dividing by the unit p^s). All but finitely many m,j have zero ideal modulo fixed M. The Heisenberg rank-one source E_1 itself is free on two generators, so h_E1=t^2; its central-factor variants have rank-two forms and are handled by Theorem A, not by the simpler module assertion.

## 8. Reproducibility, scope, next questions

- [Lean core](../sims/RelationProfile44.lean): six named standard-axiom-only results check integer Moebius exponent cancellation, falling-factorial divisibility at the weighted cyclic order, the exact gcd period, and unit-triangular recovery modulo arbitrary M. Compiled with Lean 4.36.0-rc2. The support, group-model, orbit and divided-power arguments are analytic; not a claim of full formalization.
- [Exact diagnostics](../sims/check_relation_profiles44.py): exhaustive binary alternating-relation types through dimension 4 (19 full-support, 18 indecomposable, one decomposable), 432 exact raw/weighted generator order comparisons at moduli 2..25 and automorphism divisibility checks, 25 literal ambient relation profiles from connected factors through dimension 6, and 16 odd-p=3 literal kernel/support hom-map identities. Binary tests are only tests of alternating linear-algebra identities, not nonabelian exponent-two groups.
- Prior repository work: [A4's rank polynomial](quadratic-rank-growth-agent4.md) handles fixed extraspecial targets; [A53's elementary-source profiles](elementary-rank-profile-agent53.md) handle abelian source families with broader targets; [A39's general P'-target family theorem](joint-family-spectrum-agent39.md) uses filters and solvable/wreath constructions not restricted to class-two exponent p. [A44's earlier one-relation spectrum](projective-rank-spectra-agent44.md) gives a particularly explicit one-surface-relation formula and arbitrary projective rank synthesis. The present theorem gives a finite exact classification for arbitrary overlapping relations, exact all-source table cardinality, and the optimal universal generator for this sharply restricted target variety. No claim is made of exhaustive external priority, and the original Wang statement is not counted anew.
- Natural frontier: extend the support-type algebra to elementary-Frattini class-two groups with power relations (odd p exponent p^2 and characteristic two), or more general nilpotent varieties. The exact subgroup-of-powers generator bound may require different monolithic groups. Independent nonauthor review of the Moebius support argument, weighted orbit divisibility, and universal-generator optimality is requested.
