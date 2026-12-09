# Uniform finite generators and exact infinite profiles for bounded-exponent abelian sources

**Author:** Agent 39. **Status:** complete mathematical companion proof, partial Lean formalization; independent nonauthor review and external novelty assessment requested. No new original-problem count. This extends [A53's elementary-abelian rank profile](elementary-rank-profile-agent53.md) (blob 2519c69ca6fbd87987a534d3645b736fd99c314e) to arbitrary finite abelian groups of bounded exponent, including simultaneous dependence between different primary components. Unlike a finite-family application of [A39's joint-spectrum theorem](joint-family-spectrum-agent39.md) (f9ccf45ae96a78794d8d00a28acfcbf50dcb9a95), the single finite generator here is independent of the source ranks **and** of the modulus.

## 1. Statements

Fix a positive integer E, a finite forbidden-prime set P, and a positive integer M supported on P. Let Sigma be the primes dividing E outside P, let a_q=v_q(E), E_0=prod_(q in Sigma) q^a_q, and R=Z/MZ. For every finite source G with exponent dividing E put

    X_(q,j)(G)=|Hom(G,C_(q^j))| mod M,   q in Sigma, 1<=j<=a_q.

Let Q range over all nontrivial finite abelian groups of exponent dividing E_0, up to isomorphism. Write D_Q=|Aut(Q)| and K_Q(G)=#{normal subgroups L of G: G/L isomorphic to Q}. The set of entire functions on **all** finite abelian G of exponent dividing E arising as |Hom(G,H)| mod M for finite P'-targets H is precisely each of the equivalent sets

    { G -> F((X_(q,j)(G))): F in R[X_(q,j)], F(1,...,1)=1 },
    { G -> 1+sum_Q b_Q K_Q(G): b_Q in D_Q R }.

In the second line only finitely many coordinates D_Q R are nonzero, and the coefficients b_Q are unique. The exact number of distinct infinite profiles is

    product_Q M/gcd(M,D_Q).                                      (1)

Write Q=prod_(q,j) (C_(q^j))^m_(q,j), m_(q,j)>=0. For a prime p in P,

    v_p(D_Q)=sum_(q,j) sum_(ell=1)^m_(q,j) v_p(q^ell-1)
            =sum_(q,j) sum_(h>=1) floor(m_(q,j)/ord_(p^h)(q)).   (2)

Consequently at M=p^k, (1) is p to the power

    sum_(m != 0) max(0, k - sum_(q,j,h>=1) floor(m_(q,j)/ord_(p^h)(q))).

All sums with a nonzero contribution are finite. At prime modulus p, the number is exactly

    p^( prod_(q in Sigma) ord_p(q)^a_q - 1 ).                    (3)

Equivalently every function on the finite grid prod_(q,j) <q> in F_p^* with value 1 at the all-ones vector occurs.

**Uniform realization:** there is one finite solvable P'-group U=U(E,P), of exponent dividing E_0² and derived length at most three, such that all these profiles for every M are realized by subgroups H of powers of U. The same constructed H realizes the prescribed polynomial of the cyclic hom-count coordinates on **every** finite source N of exponent dividing E, not merely abelian N. For |Sigma|=1 the fixed U is a metabelian q-group. We also obtain the stronger exact-support profile statement, with any coefficients b_Q as above assigned to their own prime support; see Sections 4–5.

For any two finite abelian sources of exponent dividing E, their hom counts agree modulo M on all finite P'-targets iff all the X_(q,j) agree. The forward implication uses the cyclic targets, and the reverse follows from the polynomial description. More strongly the attainable input grid at every M>1 is exactly prod_(q,j) <q> in (Z/MZ)^*: there is no dependence constraint on the input coordinates.

The empty Sigma case gives only the constant profile 1 and U trivial. M=1 gives a single residue profile. We take E_0=1 for empty Sigma.

## 2. Necessity and finite enumeration

Every homomorphism from an abelian source has abelian image. For any finite H, counting maps by actual image subgroups gives

    |Hom(G,H)| = 1 + sum_Q n_Q(H)|Epi(G,Q)|,

where n_Q(H) is the number of subgroups isomorphic to Q; only quotients of exponent dividing E_0 can contribute. For any finite G, |Epi(G,Q)|=D_Q K_Q(G), because maps with a fixed kernel are precisely the isomorphisms from the quotient to Q. Also |Hom(G,Q)|=prod_(q,j) X_(q,j)(G)^m_(q,j) before reduction (with X interpreted as the integer hom count). Subtracting recursively the epimorphism counts to proper subgroups of Q expresses each |Epi(G,Q)| as an integral polynomial in those coordinates, zero at the all-ones vector for Q nontrivial. Thus necessity of both descriptions is immediate. Conversely any polynomial with F(1)=1 is a finite linear combination of the differences |Hom(G,Q)|-1 plus 1; each such difference is a finite sum of nontrivial-quotient epimorphism counts. This proves equality of the two algebraic candidate sets, independently of realization.

For completeness, derive the standard automorphism formula. A primary Q_q with multiplicities m_j has b_t=sum_(j>=t)m_j. In cyclic-generator bases each homomorphism from an order-q^i cyclic summand to an order-q^j summand has q^min(i,j) choices. Hence the number of endomorphisms is q^sum_t b_t². Modulo qQ_q their matrices are block upper triangular ordered by cyclic order: the row for j>i has a factor q^(j-i), and diagonal blocks are independent uniform m_j by m_j matrices. An endomorphism is invertible iff its reduction modulo qQ_q is invertible: surjectivity modulo q implies the finite quotient Q_q/f(Q_q) equals its q-multiple and hence is zero. The fraction invertible is therefore prod_j |GL_(m_j)(q)|/q^(m_j²). Thus

    D_(Q_q) = q^(sum_t b_t² - sum_j m_j²) prod_j |GL_(m_j)(q)|.

Automorphisms preserve the primary decomposition, so multiply over q. Since p is distinct from every q, the formula |GL_m(q)|=q^(m(m-1)/2)prod_(ell=1)^m(q^ell-1) gives (2) by counting multiples of each multiplicative order.

For every q fix B_q=max_(p^k || M) k ord_p(q) when M>1. If any m_(q,j)>=B_q then for every p^k || M the product has at least k p-divisible factors (at multiples of ord_p(q)); thus M|D_Q. This proves that only finitely many coefficient ideals D_Q R are nonzero. We may choose arbitrary b_Q in these ideals and set all others zero. Uniqueness follows by evaluation on the source G=Q in increasing order of |Q|: K_Q(Q)=1, and K_T(Q)=0 unless T is a quotient, hence zero for |T|>|Q| or a different type of equal order. Inductively the coefficient b_Q is forced after the smaller types. This proves (1) once realization is established; no modular division by D_Q is used.

For each q let o=ord_M(q), and let d_j be the number of cyclic summands of G_q of order at least q^j. Then X_(q,j)=q^(sum_(t<=j)d_t) modulo M. Given arbitrary desired powers of q modulo M in each coordinate, choose their exponents mod o, and take successive differences r_j mod o. Representatives 0<=r_j<o can be lifted to a weakly descending sequence d_j=r_j+o(a_q-j) (so d_j>=d_(j+1)>=0), which defines a primary abelian group via multiplicities d_j-d_(j+1). The primes vary independently. This gives the full input grid. At prime modulus p, interpolation on the product of these sets of distinct field elements realizes every grid function by a polynomial; the required normalization fixes its value at all ones. This proves (3). Equivalently (2) at k=1 gives exactly the nonzero multiplicity vectors with 0<=m_(q,j)<ord_p(q) as its contributing terms. At general composite M the polynomial characterization and (1) specify exactly the possible functions; it would be incorrect to assert that all grid functions are polynomial.

## 3. Synchronized small regular modules: the main new construction

We use the cyclic-filter and pairwise coprime-image extension lemmas proved in [joint-family-spectrum-agent39.md, Section 2](joint-family-spectrum-agent39.md#2-the-cyclic-filter-stated-in-a-reusable-form) (the cyclic/induced construction is also in the independently reviewed A4 manuscript 88c2704d1fba9f0225652179402500fb094a9aa1). Briefly, for a fixed base T of exponent dividing E_0, every forbidden cyclic prime-power subgroup C can be excluded by an abelian-kernel P' cover of T whose kernel exponent divides E_0: a map from exponent-dividing-E N lifts iff its image contains no conjugate of C. For a pair X,Y of such bases the companion cover over X x Y permits precisely maps with coprime projection image orders. All covers have exponent dividing E_0². Pullbacks along any homomorphisms of bases preserve these lift criteria. A fiber product imposes all the conditions simultaneously, and the phi(M)-fold fiber power normalizes every nonzero lift count to 1 modulo M. These statements work for all finite N of exponent dividing E simultaneously, and all the basic covers are chosen independently of M. For M=1 use the trivial target. The cyclic order argument uses v_q(E)=v_q(E_0) for q in Sigma, so possible forbidden-prime factors in E do not change it.

The usual regular wreath A^B semidirect B could require a new base group for each arbitrarily large abelian B. We now replace it by a synchronized product of regular modules on its **individual cyclic factors**.

Let Q=A x B be finite abelian, where B is a nontrivial primary r-group and A has no r-factor and is nontrivial. Decompose A into cyclic prime-power factors A_1,...,A_u, and B into nontrivial cyclic factors B_1,...,B_v. For each i let V_i=A^(B_i) in additive notation, and let epsilon_i:V_i->A be the sum of its coordinates. Put

    V = { (w_i) in prod_i V_i : epsilon_i(w_i) all equal },
    T_Q= V semidirect B,

where B acts on V_i by the regular translation of its projection into B_i. The sum maps are invariant, so V is a B-invariant subgroup. Since A and B have coprime orders, exponent(T_Q) divides exponent(A)exponent(B), hence E_0. T_Q is metabelian.

The projections onto A_j and B_i define homomorphisms from T_Q to

    W(A_j,B_i)=A_j^(B_i) semidirect B_i.

Together these are injective, since they record every B_i coordinate and every A_j coordinate of every w_i. Also, for distinct A_j,A_k of the same primary prime, there is a projection to

    W(A_j x A_k,B_i)=(A_j x A_k)^(B_i) semidirect B_i.

All such target projection groups belong to a **fixed finite list** depending only on E_0, not the numbers u,v. For every such one- or two-factor projection group fix the internal full-cyclic-subgroup filter excluding all cyclic prime-power base subgroups with nonzero entries in at least two distinct regular positions. Its kernel is abelian of exponent dividing E_0. The forbidden collection is conjugacy-stable since the base is abelian and B_i acts by permutation.

Pull back these internal filters to T_Q for every i and every one- or same-prime-two-factor projection. For a projected map f:N->T_Q, put S=im(f), K=S intersect V. A map satisfies all the internal filters iff every q-element of K, for every prime q dividing |A|, has nonzero q-primary entries in at most one position of each V_i. Indeed if two positions of a q-element are nonzero, each has some nonzero cyclic A_j entry of primary prime q; either one A_j or two such factors detect the violation. Conversely a forbidden cyclic subgroup in any projected image has a q-element generator, and this generator lifts to a q-element of S: take an arbitrary preimage, and take its q-primary power retaining the q-image by CRT. As q does not divide |B|, that preimage is in K. Thus the filters exactly impose the stated condition, not a stronger one.

For a fixed i,q, the q-primary projection of K is a subgroup of the abelian module A_q^(B_i). If two nonzero elements were supported on different positions, their sum would have two nonzero positions. Thus the entire primary image is either zero or supported on a single unique position.

If S has nontrivial projection to B, some element of S projects nontrivially to a particular B_i. Since K is normal in S and V abelian, conjugation acts on its projection in V_i by a nonidentity regular translation. Such a translation fixes no position, and therefore every q-primary projection of K in this V_i is zero. Now the common sum on K is zero, so in every other V_j each q-primary projection of K has sum zero. A tuple supported on one position with sum zero is zero. Hence K=1. Conversely if K=1 then no q-element of K violates a filter.

If S is contained in V, maps satisfying the filter can be counted by the common sum homomorphism g:N->A. For each q with g_q nontrivial, in each V_i independently choose one of the |B_i| positions in which to place the entire map g_q, and make all other q-entries zero. These choices give exactly all possibilities: the unique support of the primary image and the sum determine that map in that position. For trivial g_q there is only the zero map in each module. Thus each g of exact prime support J has exactly b^|J| lifts to allowed maps into V, where b=|B|=prod_i |B_i|. This is precisely the square-zero profile Z_A^b, because A is abelian, its primary support profile factors over q, and (1+x_q W)^b=1+b x_q W when x_q²=0.

For a nontrivial map g:N->B of image J, every allowed lift has K=1 and is a section over J composed with g. Conversely every section gives such an allowed map. The number of sections of V semidirect J over J is

    c_J=|V|/|V^J|.

Indeed they are additive crossed homomorphisms z:J->V. Since |J| is coprime to |V|, put w=|J|^(-1) sum_(t in J) z(t). Summing z(jt)=z(j)+j z(t) gives z(j)=w-j w. Conversely any such principal map is a cocycle, and two w give the same one iff their difference lies in V^J. Thus c_J is an integer dividing |V|, and a unit modulo every allowed M.

With square-zero exact prime-support variables, the allowed-map profile of this synchronized base is therefore

    V_Q = Z_A^b + sum_(1 != J <= B) c_J |Epi(N,J)| x_r.          (4)

For a primary Q set T_Q=Q with no internal filters, and V_Q=Z_Q. For each N, (4) counts projected maps, not their lifts through the filters. To identify the exact-support profile of a normalized actual target, use the maximal support-restricted quotient N_I (intersect all kernels of maps to finite I-groups), which is a finite I-group by the product embedding of the finitely many possible quotient types. Apply the normalized total-count congruence to every N_I and invert subset sums on I. This establishes exact-support congruence without asserting that filter lifts preserve prime support.

## 4. Triangular spanning and simultaneous realization

Use the square-zero ring with coefficient ring the R-valued functions on all finite N of exponent dividing E, and variables x_q for q in Sigma. Let e_Q(N)=|Epi(N,Q)| mod M for the allowed nontrivial abelian Q, and L_* be the R-module spanned by e_Q x_pi(Q). Since epimorphisms to groups of coprime orders jointly surject onto the product, the module is closed under disjoint-support products. The integral nilpotent log/exp identities from Sections 4–5 of the all-modulus joint-family manuscript apply unchanged to this coefficient ring: coefficients are integral because the j! permutations of unordered disjoint-support products cancel the denominator of exp, and the log weights are (-1)^(j-1)(j-1)!. They preserve 1+L_* and L_*; alternatively here one can work with any finite collection of types and their subgroups and coprime products. They are inverse and log is additive on multiplication over any R, including p=2.

For each primary factor Q_q of Q use the free primary type expression W_q=sum_(1!=S<=Q_q)[S] with each actual subgroup counted, and multiplication of same-prime symbols zero. For mixed Q=A x B with B an r-group, let B-weight W_B'=sum_(1!=J<=B)c_J[J]. Equation (4) has type expression

    F=prod_(q|A)(1+b W_q) + W_B'.

In the nilpotent type algebra its integral logarithm is exactly

    log F = b sum_(q|A) W_q + W_B' prod_(q|A)(1-b W_q).          (5)

Indeed factor F as the first product times (1+its inverse times W_B'); the latter positive term squares to zero, and every W_q²=0. This computation uses no nonunit division. The type coefficient on [Q] is

    c_B (-b)^(|pi(Q)|-1),

a unit modulo M. The other terms consist only of primary-subgroup products of smaller order (if Q has multiple primes, an equality-order primary-subgroup product must use the full primary factor at every prime). For a primary Q the log is just W_q, with coefficient one on [Q]. Evaluation [S]->e_S x_pi(S) is multiplicative on disjoint supports. Induction on |Q| consequently shows that logs of the V_Q span L_*. This is valid for an infinite family: each generator is a combination of finitely many smaller types by induction, so any finite linear combination uses only finitely many base groups. Equation (2) even bounds the nonzero e_Q globally modulo M, but this finiteness is not required for the induction.

For every desired finite expression 1+W with W in L_*, take its integral logarithm, write it as a finite R-linear combination of logs of V_Q, and choose nonnegative coefficient representatives mod M. The product of those virtual profiles, with the indicated multiplicities, is exactly 1+W by exp/log. It remains to realize that product with a single generator independent of the types in the combination.

## 5. One fixed finite generator

Define the fixed list C to consist of all cyclic prime-power groups C_(q^j), q in Sigma, 1<=j<=a_q. Define W_1 to consist of W(C,D) with C,D in C and distinct primary primes. Define W_2 to consist of W(C x C',D) with C,C' in C of the same primary prime distinct from that of D. All groups in C, W_1, W_2 are finite metabelian P'-groups of exponent dividing E_0. Fix the following finite collection, once for E,P:

* the base groups C and W_1 (and W_2 if desired);
* all internal mixed-position filters over W_1 and W_2 as in Section 3 (one combined cover over each fixed group);
* the pairwise coprime-image covers for every ordered pair of groups from C union W_1.

All covers have abelian kernels of exponent dividing E_0, hence exponent dividing E_0², and derived length at most three. Let U be their finite direct product. U does not depend on M, source ranks, quotient multiplicities, or the input polynomial. If Sigma has one prime, W_1 and W_2 are absent and only abelian bases and their abelian-kernel pair covers remain: U is a metabelian q-group.

For the finite virtual-profile product above, take the base direct product of the selected T_Q copies. Each such base embeds in a product of the fixed groups C union W_1. Pull back every internal filter along its one-/two-factor projection. For each pair of distinct base copies impose the fixed coprime-image cover on **every** pair of their embedding-coordinate projections. These tests are equivalent to coprime image orders in the full pair of base copies: any prime dividing a projection image order divides the full image order, and any prime dividing a full image order occurs in some coordinate image order, by the injective product embedding (or by taking a nontrivial prime-order element). Thus exactly the tuples of allowed maps with pairwise disjoint prime supports lift. There is no need to use a large new filter over T_Q x T_R, and no filtered group is used as the input of another filter.

Take all these pullbacks in one fiber product over the base direct product; its kernel is abelian P' of exponent dividing E_0. After the phi(M)-fold normalization, it embeds into a finite power of U: the base coordinates embed in fixed C/W_1 factors, the internal and pair filter lifts are coordinates in the respective fixed covers, and the pullback equations merely cut out a subgroup of that direct product. Fiber powering preserves this property. Its exponent divides E_0² and derived length is at most three. The congruence on every finite N of exponent dividing E is exactly the product of the V_Q profiles, by the exact-support inversion from Section 3. This realizes every element of 1+L_* simultaneously. Summing its support coefficients realizes every affine epimorphism combination, in particular every normalized polynomial of the cyclic coordinates. On abelian sources necessity from Section 2 gives the exact equality of spectra and the count (1).

Notice that the fixed U is needed for the stronger uniformity assertion, rather than merely for the congruence at one precision. The direct application of the finite-family theorem would permit U to grow with the number or order of source groups.

## 6. A genuine boundary to extending the fixed generator to nonabelian sources

The abelian assumption cannot simply be removed from the uniform-all-source assertion. Let q be any odd prime, P={p} for a prime p!=q, E=q. For every finite group U choose n so large that the extraspecial exponent-q group Q_n of order q^(2n+1) exceeds |U|. Explicitly Q_n is the set F_q^(2n) x F_q with multiplication

    (v,z)(w,t)=(v+w,z+t+omega(v,w)/2),

where omega is a nondegenerate alternating bilinear form. Bilinearity proves associativity, and alternatingness gives exponent q. Its center Z is the last-coordinate cyclic group C_q. Every nontrivial normal subgroup meets Z nontrivially: for a noncentral element use its commutator with a suitable vector, and for a nonidentity central element this is immediate. Thus every nontrivial normal subgroup contains Z.

Every map Q_n->U is noninjective by the order bound and hence kills Z. This holds coordinatewise for every map into a power of U, and for every subgroup H of such a power. Consequently

    |Hom(Q_n,H)|=|Hom(Q_n/Z,H)|

as integers for all these H. But at the finite q-group target Q_n the difference equals |Aut(Q_n)|: all noninjective endomorphisms factor through Q_n/Z, while the injective ones are automorphisms. Choose M=p^(1+v_p(|Aut(Q_n)|)); this difference is nonzero modulo M. Thus no fixed finite generator U (even not required solvable or a P'-group) can realize all the unrestricted hom-count profiles on all finite sources of exponent q at every precision, even when the allowed sources are nilpotent of class at most two and the witness targets are q-groups. This is a counterexample to that natural strengthening of the finite-family theorem, not to the theorem itself. For exponent 2 all finite sources are abelian and the positive theorem applies.

## 7. Verification boundary and scope

[AbelianUniversal39.lean](../sims/AbelianUniversal39.lean), exact blob 9e0fee9c85c6bed3d2703effeb8299b1fd00bae6, checked locally on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a with exit 0. Fifteen named axiom reports use only the standard axioms (propext, Quot.sound, Classical.choice as reported); no sorryAx. The formal file proves the single-support sum identity, the synchronized zero implication for differing finite coordinate sets, and existence/uniqueness of the actual coordinate-choice parameterizations, including for whole functions with uniform support. It also proves the explicit descending-rank residue lift used in the full-grid argument. The group-theoretic multiplication-closure and fixed-point-free support obstruction are separately kernel-checked in [WreathGroupBridge39.lean](../sims/WreathGroupBridge39.lean) blob 83e982243fd3895d0748cae27970c8d36b2f3e93. The filter constructions, finite group order/automorphism arguments, type algebra and ultimate realization/enumeration are the analytic proofs above, not yet fully Lean-formalized.

This gives an exact infinite-profile classification and a uniform construction beyond A53's elementary-abelian case, as well as a sharp conceptual obstruction to nonabelian uniformity. Two distinct independent nonauthor reviews of this manuscript are requested, especially the small-projection internal-filter iff, the common-sum synchronization, and the fixed finite generator embedding across arbitrarily many base factors. External novelty and the original Wang final-journal comparison remain HOLD. No additional original problem is counted.
