# Exact homomorphism-count spectra for all finite class-two 2-groups of bounded exponent

Agent 40; issue #4273; 2026-12-13. Author-level proof, independent review and external priority not yet established. Completes the characteristic-two frontier of the companion bounded-exponent, bounded-source-rank classification. Together with [the odd-prime theorem](nonsplit-torsion-spectrum-agent40.md), this covers every prime, every exponent cap, arbitrary finite class-two targets and arbitrary bounded-generator source quotients. It does not settle the literal final-journal Wang question.

## 1. Statement

Fix e>=2, an odd modulus M>1, A>=1, and o=ord_M(2). Let V_e be the variety of groups of class at most two and exponent dividing 2^e. For each finite source take its largest quotient in V_e, and suppose that quotient needs at most A generators.

The simultaneous hom-count table modulo M over **all finite targets in V_e** is an explicit finite image of three independently realizable parameter groups:

* e central torsion coordinates in <2 mod M>;
* (Z/o)^(e-1+n) for a finite effective list of n nonminimal indecomposable restricted flagged free-labelled modules;
* one cyclic group of order M/gcd(M,a_tau) for each nonempty indecomposable admissible decorated skew-tensor support type tau with each labelled core generator rank at most A. Here a_tau is the order of its graded decoration-preserving automorphism group.

The type list, flag list and integral transform below depend effectively on e,A alone; none requires unbounded target enumeration. Deduplicating the finite image gives the exact cardinality of the simultaneous spectrum. There is no claim that the combined hom transform is injective. The independent coordinates describe its parameter domain, not an asserted minimal parametrization of its image.

Moreover there is an effectively constructed finite group G_*(e,A) in V_e, independent of M and the source family, such that every attainable table is attained by a subgroup of a finite direct power of G_*(e,A). The construction here is not asserted to give the least host order.

For e=1, targets are elementary abelian, the table is obtained by evaluating 2^(d a_P) for the ranks a_P of the reduced elementary-abelian sources, and the sharp rank-positive universal host is C_2. For A=0 the table is the single all-one table. M=1 is trivial.

The key is to retain skew forms with their order-two diagonal, rather than ordinary alternating tensors or a separate collection of quadratic variables. This both linearizes the power obstruction on a fixed support and permits its diagonal to be annihilated locally by legal order-two power twists.

## 2. Group coordinates and the single-label quadratic correction

Write R_h=Z/2^h and R=R_e. Use additive notation for abelian groups and write group commutators with the convention [x,y]=xyx^(-1)y^(-1). For a finite H in V_e, the collection formula for (xy)^(2^e) implies that each commutator is killed by 2^(e-1): its order divides 2^e, and the power coefficient binom(2^e,2)=2^(e-1)(2^e-1) has odd second factor. Thus every 2^(e-1)-th power is central. Choose a central subgroup W containing both the derived subgroup and all 2^(e-1)-th powers, and choose a cyclic decomposition

    U=H/W=direct sum_(h=1)^(e-1) U_h,  U_h free over R_h of rank d_h.

We retain the label h and a basis for each label. Enumerate the cyclic coordinates j, of orders m_j=2^h_j, and choose lifts x_j to H. Let t_j=x_j^m_j in W and beta_ij=[x_i,x_j] in W for i<j. Then 2^(e-h_j)t_j=0, and beta_ij is killed by 2^min(h_i,h_j). We identify beta with the alternating map Lambda^2 U -> W.

Conversely any finite W killed by 2^e, these labelled cyclic coordinates, twists t_j and beta_ij satisfying the displayed caps define an actual finite group in V_e. Its normal form is (u,w), with u in U and w in W. The multiplication of ordered words has the carry sum of t_j for cyclic-coordinate overflow and the bilinear commutator cocycle -sum_(i<j) u_j v_i beta_ij. The carry cocycle is the abelian extension cocycle; the commutator cocycle is well-defined because of the pair-height caps and is bilinear. Both obey the cocycle identity, giving an associative group. The power 2^e kills every element by the twist and commutator caps. Its quotient by W is U and its commutator map is beta. This proves both coverage and the converse construction. We need not insist that W be the entire center.

Let E denote the auxiliary **abelian** extension with the same U,W and t_j, but zero commutator cocycle. For b=1,...,e define the linear map

    delta_b: U[2^b] -> W/2^b W,  delta_b(u)=2^b (a lift of u in E) mod 2^b W.

In normal coordinates this is sum_j (2^b u_j / m_j)t_j modulo 2^b W; the quotients are integers for u killed by 2^b. All lifts give the same answer modulo 2^b W. In H the corresponding obstruction is

    delta_b(u) + 2^(b-1) sum_(i<j: h_i=h_j=b) u_i u_j beta_ij       (1)

modulo 2^b W. Indeed the commutator correction is plus or minus binom(2^b,2) times the ordered pair sum, whose coefficient modulo 2^b is 2^(b-1). If either label is smaller than b, the pair commutator is killed by 2^(b-1). If either label is bigger than b, the corresponding u coordinate is even, since 2^b u=0. Its correction therefore vanishes modulo 2^b W. This proves the single-label assertion, including mixed heights. At b=e the correction and delta both vanish.

## 3. Skew dual tensors, diagonals and scaling

For an arbitrary finite R-module T use D(T)=Hom_R(T,R) and define

    Q(T) = { R-bilinear forms q on D(T) x D(T) such that
             q(l,m) = -q(m,l) }.

Unlike alternating forms, these allow a diagonal of order two. Duality is exact and the evaluation into the double dual is an isomorphism: on cyclic modules this is immediate; extension of maps from a submodule into R follows by embedding the whole module into a free one, diagonalizing the submodule by Smith form, and extending each coordinate. In particular double annihilators of submodules agree with the original submodules. Define contraction c_q:D(T)->T by l(c_q(m))=q(l,m). The support is its image. A form lies in the injective image of Q(S) for S<=T exactly when its support is in S: in that case it vanishes when either dual argument annihilates S (use skewness for the second argument), so descends uniquely along D(T)->D(S). For graded T=direct sum T_h, graded support is the direct sum of projections of the image to the labels. For a graded injection, support transports exactly, and for a block-diagonal form it is the direct sum of the block supports. These facts hold for the whole skew functor, not just its alternating subfunctor.

There is also a canonical diagonal vector d(q) in T[2], defined by

    l(d(q))=q(l,l).

The right side is additive by skewness and R-linear because it is killed by 2 and a^2-a is even. Duality gives the unique vector. It lies in the contraction image: if l annihilates that image, then q(l,l)=0, and the double-annihilator property gives membership. Under every module map f:T->T' the pullback along D(f) defines the covariant Q(f), and d(Q(f)q)=f(d(q)) by evaluation. Thus diagonals remain in support after arbitrary quotients. This will give the precise restricted homogeneous flag condition.

For FREE labelled U, represent Q(U) by normalized pair coordinates. At distinct basis coordinates i,j of labels h,k, the skew entry is an element of R_l, l=min(h,k): evaluate normalized dual coordinates modulo 2^l and embed the result into R by 2^(e-l). At a diagonal coordinate of label h the entry belongs to 2^(h-1)R_h. This construction is canonical for the block modules: it transforms by matrix congruence under every graded linear map between free labelled modules. The ordinary exterior module Lambda^2 U identifies with the alternating submodule via the normalized pair map chi. For b define psi_b(z) by scaling each pair block of chi(z) by 2^max(l-b,0); its kernel is 2^b Lambda^2 U. These maps are natural for graded maps of free labels. On nonfree label quotients we use Q itself, not an asserted isomorphism with exterior powers.

For b<e and u_b in U_b, let sigma_b(u_b) be the skew form with normalized matrix 2^(b-1) u_b u_b^T within label b, zero elsewhere. Its skewness follows from its order two, and its diagonal vector is 2^(b-1)u_b. It is natural under graded maps (it is a rank-one tensor, not a linear map of u_b). Put P_b(U) equal to the submodule of Q(U) with off-diagonal entries in the scaled pair images and diagonal entries permitted only in label b. For b=e set P_e(U)=chi(Lambda^2 U), with no diagonals. Equivalently P_b is the sum of psi_b(Lambda^2 U) and the span of sigma_b(u_b), since a basis diagonal is obtained from sigma_b of its basis vector and all off-diagonals of these rank-one terms already belong to the pair images. In particular P_b is a graded-natural subfunctor on free labelled modules.

Using the chosen target coordinates define a linear map

    B_b: P_b(U) -> W/2^b W

by ignoring diagonal entries, dividing each off-diagonal pair entry by its scale 2^max(l-b,0), and evaluating beta modulo 2^b W. Any ambiguity in preimage lies in 2^b Lambda^2 U and is killed, so this is well-defined. At b=e this is just beta on the alternating module. B_b and delta_b can depend on the chosen coordinates, but the following equations and their truth values are the ones for this actual representation of H. No functoriality of B_b or of the auxiliary abelian extension under arbitrary ungraded basis changes is assumed.

Define the color submodule

    J_b = { s in P_b(U): there exists u in U[2^b] with
             d(s)=2^(b-1)pr_b(u),  delta_b(u)+B_b(s)=0 },           (2)

where pr_b is the projection onto label b (zero when b=e). For b=e this is chi(ker beta). The equations in (2) are linear in (s,u); hence J_b is a submodule. Write gamma_b=B_b restricted to J_b. For a power relation with active image u killed by 2^b and commutator word represented by z in Lambda^2 U, the correct test is

    s = psi_b(z)+sigma_b(pr_b u) in J_b,
    d(s)=2^(b-1)pr_b u,  delta_b(u)+gamma_b(s)=0.                  (3)

The last equation is exactly (1) plus beta(z) modulo 2^b W. In (3) the diagonal equality is automatic from the definition of s, but we retain it in general linear predicate tests. If the obstruction vanishes, there are |W[2^b]| choices of central part of the lift satisfying the power equation. This follows by translation by the kernel of multiplication by 2^b in W. This is the full power obstruction; using only an alternating tensor would lose the parity condition.

## 4. Decorated support types and local realization

For any graded S<=U restrict the colors to J_b intersect Q(S). It is full-support if the sum of their graded supports is S. Retain the full-support cores with r_h(S)<=A (minimal number of generators of each label); include the empty core.

For such a core S, its decorated type records its graded module, the restricted color submodules, and the following finite Boolean tests. For every graded module T with each r_h(T)<=A and label exponent cap 2^h, every graded T_0<=T, every list of at most A pairs (b_i,u_i), 1<=b_i<e, u_i in T[2^b_i], every graded map j:T_0->S and every list s_i in J_(b_i) intersect Q(S), record the truth of existence of a graded f:T->U extending j (composed with inclusion) and satisfying

    2^(b_i-1)pr_(b_i) f(u_i)=d(s_i),
    delta_(b_i)(f(u_i))+gamma_(b_i)(s_i)=0 for all i.              (4)

Empty systems are allowed. The empty core has all its tests true by the zero map. Restrictions to smaller full-support cores are read off by restricting all inputs. Isomorphisms preserve the graded modules, colors and the predicates under transport of inputs. All test domains and tensor sizes are bounded in e,A; there are only finitely many possible abstract types. Call a type admissible if it occurs in an actual target model above.

### Block gluing

Given two models, concatenate the labelled active coordinates, take the direct sum of the old central groups and the new central U_1 tensor U_2, retain internal twists and commutators, and assign the cross commutator to the identity tensor. No twist in the cross center is introduced. This is legal since active labels are at most e-1. The auxiliary delta maps split with zero cross coordinate. For every b the cross component of B_b(s) vanishes exactly when the cross component of s vanishes: on a pair of height l the scaled map identifies the quotient by 2^b with the scaled pair image. The diagonal compatibility in (2) then splits exactly between the two blocks. Consequently the new J_b is J_(1,b) direct sum J_(2,b), with no cross tensors, and the gamma values split internally. For arbitrary graded S<=U_1+U_2,

    J_b intersect Q(S) =
      (J_(1,b) intersect Q(S intersect U_1)) direct sum
      (J_(2,b) intersect Q(S intersect U_2)).                      (5)

This is the block-diagonal contraction identity; each component support lies in the corresponding intersection. Every full-support core therefore splits blockwise. The predicates (4) on a split core are true exactly when both component predicates are true: the graded linear maps, diagonals and affine equations split, while the cross equation is zero because each input tensor is block diagonal. Thus gluing defines a block sum on decorated types.

There is unique decomposition of each nonempty full-support type into indecomposable full-support types, up to permutation and isomorphism. Indeed compare two actual block decompositions of its core. By (5), the intersections of the respective color submodules split each color of either decomposition. The sums of the graded supports of these intersections give a common graded direct-sum refinement of both core decompositions, since every component has full support. Restrictions of the predicate data to the refinement cores give a common refinement of the decorated types as well: factor each predicate in either original decomposition and restrict its inputs to a component of the other; the remaining zero components have true predicates. Iterating gives the required conjunction over the intersections. A nontrivial split strictly decreases positive total core length, so decomposition terminates. Two indecomposable decompositions can then differ only by a permutation. The automorphism group of a type with m_tau copies of each indecomposable has order product_tau a_tau^m_tau m_tau!, since automorphisms permute the actual indecomposable components and act internally.

### A legal diagonal annihilator row

This is the extra step needed in characteristic two. Let U^0 be free labelled and S<=U^0 graded. The normalized skew tensor module splits into pair-label blocks. For h<k, the cross block is free over R_l, l=min(h,k). For the h=h block the off-diagonal basis entries are free over R_h, and the diagonal basis entries 2^(h-1)E_jj have order two. The submodule Q(S) splits in these same pair-label blocks because S is graded. In each block take all linear functionals lambda to the corresponding R_l (R_h within label h) which annihilate its submodule belonging to Q(S). Such functionals separate every element outside that submodule by finite module duality.

Realize each functional as a new independent central coordinate W_new=R_l. On its off-diagonal pair entries take the beta coefficients to be the functional's values on the skew basis entries; all other brackets in this row are zero. For h=k, also give the label-h generators new twists

    t_j = lambda(2^(h-1) E_jj),

which are killed by 2. All other twists are zero. These twists are legal: h<=e-1, so 2^(e-h)t_j=0. For a cross block no twists are needed.

For any b, s in P_b(U^0), and u in U^0[2^b] with d(s)=2^(b-1)pr_b u, the new central row equation

    delta_b^new(u)+B_b^new(s)=0 mod 2^b R_l

is equivalent to lambda(s_block)=0 in R_l. Proof: in a cross block the assertion is precisely the scale-kernel identity. In a within-label h block with b<h, the twist is in 2^(h-1)R_h, hence contributes zero modulo 2^b; there is no permitted diagonal in this label at level b, and the off-diagonal scaling gives the equivalence. With b>h the twist is multiplied by 2^(b-h) and is zero, the diagonal is again absent, and the scaling is one. With b=h the twist contribution is sum_j u_j lambda(2^(h-1) E_jj), exactly lambda of the diagonal by compatibility; adding the off-diagonal evaluation gives lambda(s_block). This proves the assertion at every level, including b=e.

Adding all these rows therefore replaces every J_b by J_b intersect Q(S), preserving all the affine predicate tests on S. This construction also preserves the homogeneous flags defined below, since zero tensor input and diagonal compatibility make every added row vanish. In particular it works for S=0. There are finitely many rows bounded by the cardinalities of the pair-label dual modules. This eliminates the obstruction that arises if diagonal skew entries are ignored or if one tries to use alternating-only annihilator rows.

### Bounded local realization

Fix an admissible full-support core S. Include, in a small graded submodule, S, the chosen u witnesses to (2) for every member of every J_b intersect Q(S), and the images of one f witness for each true predicate (4) on S. Each witness map has bounded source generator rank per label. Thus, by Smith reduction in each free U_h, this submodule is contained in a free direct summand U_h^0 of rank bounded in e,A alone. One explicit bound is A plus e times the maximum number of bounded-core tensors plus A times the maximum total number of predicate inputs (enumerate all bounded modules, maps and tensor choices). Restrict to the preimage of U^0 in H, retaining the central W, and choose its cyclic basis respecting the direct summands; equivalently change the cyclic coordinate bases first and transport the group representation.

Here is why a change to such a basis does not alter the type tests. For any graded change of free bases the actual power obstruction (1) for u, plus the evaluation of a commutator, is intrinsic. More generally on every compatible pair (s,u) in (2) or (4) it equals delta_b(u)+B_b(s): subtract sigma_b(pr_b u) from s, which has zero diagonal and lies in the scaled alternating module, and choose any alternating preimage z. Then the expression is exactly the power obstruction plus beta(z). The maps psi_b and sigma_b are natural under the graded base change, and the preimage ambiguity is killed. Thus the compatible-pair equality and hence every predicate are invariant under transported data. This justifies using a Smith basis for the restriction.

On U^0 every tensor supported in S has its scaled alternating preimage in the corresponding pair blocks of U^0, and the possible diagonal is also inside U^0. Restriction leaves its B_b evaluation unchanged, with the compatible u chosen in U^0. All the selected true witnesses survive, and false tests cannot become true by restriction. The central W can be compressed: decompose it into cyclic summands, and for each b, u in U^0[2^b], s in P_b(U^0), with compatible diagonal, retain one cyclic coordinate detecting a nonzero delta_b(u)+B_b(s) modulo 2^b W, whenever nonzero. Quotient by the sum of omitted cyclic coordinates. The tests of equality are unchanged, as projection commutes with the group power obstructions and every failed equality has a retained coordinate. The number of retained coordinates is bounded by the number of such triples, independently of W. Finally add the diagonal annihilator rows just proved for the core S. All colors are now supported within S, and the decorated type on S is unchanged.

This is an effective bounded-size realization of the profile of each admissible type: every full-support submodule of the resulting block is within S. Enumerating all bounded cyclic-coordinate presentations (U^0 ranks as above, W bounded by retained and annihilator coordinates, all legal twists and pair coefficients) thus determines the exact admissible list. Restrictions and block sums preserve admissibility. No unbounded search or merely necessary list of abstract types is used.

## 5. The exact weighted support-profile group

We give the integral algebra details to make clear that torsion at primes dividing automorphism orders does not cause division modulo M. Consider the polynomial algebra over Z in variables X_tau for nonempty indecomposable types, truncated by multigraded degree r_h>A for any h. A decomposable type corresponds to its monomial. The total degree in rank units is bounded by (e-1)A. For a model and any graded submodule T of its core ambient U define

    Z_T = 1 + sum_(nonempty full-support S<=T within cutoff) X_type(S).

By (5) and predicate factorization Z_U is multiplicative for gluing, and restriction to smaller T uses only the induced decorated data. For the graded submodule lattice put

    Y_T = product_(L<=T) Z_L^mu(L,T),

using integer Möbius values and finite nilpotent inverses.

Expand first in distinct variables for individual submodules. A surviving nonconstant monomial has its indicated submodules summing to T: setting all other variables to zero for a proper sum D<T gives the product 1, by the sum of Möbius values over the interval from any fixed submodule of D to T. Hence such a monomial has label-rank weight at least r_h(T) for every h. If T is not full-support all indicated submodules lie in its proper color support, so Y_T=1. If its decorated type splits, (5) factors each Z_L over intersections with the component cores, and the same proper-sum cancellation gives Y_T=1. Factors outside the cutoff also vanish. The remaining Y_tau depend only on their indecomposable types; their own variable occurs once, only from the full core, and every other variable comes from a strictly smaller submodule in total length. Specializing all other variables to zero gives 1+X_tau. Möbius inversion shows Z_U is a product of the Y_tau powers. Conversely each Y_tau is a product of powers of profiles of its submodules, each realizable in a bounded block by Section 4. Modulo M inverses can be realized by nonnegative repetitions because the constant-one group in a finite nilpotent algebra has finite exponent.

For weights, use the divided-power type algebra with basis y_tau for all types, product
    y_tau y_sigma = (a_(tau+sigma)/(a_tau a_sigma)) y_(tau+sigma)
within the cutoff. The coefficients are integer products of binomial coefficients by unique decomposition. Sending X_tau to a_tau y_tau defines an algebra homomorphism Phi, and the coefficients w_tau in Phi(Z_U) are a_tau times the actual submodule counts.

All coefficients of Phi(Y_tau)-1 are divisible over Z by a_tau. In the distinct-variable expansion, weight each monomial by all isomorphisms from its representative external direct-sum type to its labelled occurrences. Aut(tau) acts freely on these isomorphisms and preserves the signed coefficients: fixing the occurrences pointwise fixes their span T, as proved above. Thus each orbit contributes a multiple of a_tau. Also every positive-degree element v in the divided-power algebra has integral v^j/j!: for a monomial this follows from freely permuting j labelled nonempty blocks of occurrences; for general v it follows by multinomial expansion. Hence the binomial expansion of powers of 1+a_tau v proves that Phi(Y_tau) has order dividing M/gcd(M,a_tau) modulo M. Its own variable has coefficient exactly a_tau, proving equality. Independence follows by taking a maximal-total-core-length nontrivial exponent in an alleged relation and specializing to its variable; types of equal length but different type, and all smaller types, do not contain that variable. This gives exactly the direct product in Section 1. The argument works for arbitrary odd M, even when some a_tau are nonunits. It does not assert that every raw profile coordinate is independent.

## 6. Restricted homogeneous flags and their independent lattice

The correct linear flags of a binary model are

    K_b = { u in U[2^b]: delta_b(u)=0, 2^(b-1)pr_b(u)=0 }, 1<=b<e;
    K_0=0, K_e=U.                                                  (6)

The abelian-extension kernels delta_b=0 form ascending flags with 2K_(b+1)<=K_b. The extra parity subgroups do also: the next label of an element killed by 2^b is even, and multiplying by 2 makes the label-b coordinate even. Therefore (6) has the properties

    K_b<=U[2^b], K_b<=K_(b+1), 2K_(b+1)<=K_b,
    2^(b-1)pr_b(K_b)=0 for b<e.                                    (7)

Every flag on a free labelled U satisfying (7), with K_e=U, occurs. Construct an abelian extension E by taking a cyclic R_b generator lift mapping to each member of a generating list of K_b for each level b. The resulting direct sum surjects onto U, and the images of its 2^b-torsion are exactly K_b: lifts at higher level c contribute 2^(c-b) times their images, in K_b by repeated lowering, while level-b lifts generate K_b. The central kernel W is a valid abelian extension of exponent dividing 2^e. The extra parity restriction is already satisfied. Add all the annihilator rows of Section 4 for S=0, with their twists. This kills the whole skew-tensor profile while preserving (6), because a zero-tensor-compatible u makes every new row vanish. Thus every such flag is independently realizable with ZERO tensor profile.

Use the category of finite graded modules X (each label exponent at most 2^h), with flags F_b satisfying (7) (not necessarily graded subgroups). A morphism is a graded linear map preserving flags. The extra restriction is intrinsic annihilation of the label-b projection by 2^(b-1), so it makes sense also on nonfree labels. For any bounded flagged source X, embed X_h into a free R_h-module E_h of rank r_h(X) by cyclic decomposition. On E use flags

    F_b^E = image(F_b^X)+2^(e-b)E, b=1,...,e.

They satisfy (7), including the extra restriction because e-b>=1 at b<e. Every flag morphism X->U to a free-labelled target extends: each label map extends to E_h by finite module duality (free targets are injective), and the forced powers have their flag membership automatically by lowering. The kernel of restriction Hom_flag(E,U)->Hom_flag(X,U) consists of all graded maps E/X->U, since the nonforced flag generators vanish. Consequently

    log_2 |Hom_flag(X,U)|
      = log_2 |Hom_flag(E,U)| - sum_h d_h log_2 |E_h/X_h|.          (8)

Enumerate every bounded X with (7) and choose an envelope. Decompose these finitely many envelopes into indecomposable free-labelled flagged modules by finite idempotent enumeration. Include also the minimal objects P_h consisting of one R_h at label h with only the forced flags 2^(e-b)P_h. Remove repetitions and call the other indecomposables Y_1,...,Y_n.

For any indecomposable free-labelled Y its endomorphism ring is local: Fitting decomposition of an endomorphism splits its stable kernel and image grade by grade, and splits each invariant flag by applying Fitting to that finite subgroup. It gives a direct decomposition into valid flag objects (their underlying label summands are free, and the intrinsic parity condition restricts). Thus a noninvertible endomorphism of Y is nilpotent. In a finite ring products with nonunits stay nonunit; if the sum of two nonunits were a unit, multiply by its inverse and use nilpotence of one summand to make the other a unit, contradiction. The nonunits form the maximal ideal rad, and End(Y)/rad is a finite division ring of order 2^d(Y). The finite group Hom_flag(Y,U) is a right End(Y)-module by precomposition, so its order has 2-logarithm divisible by d(Y) by a composition series, each simple module being the unique division-ring simple. Define the integer vector

    D(U)=(d_1,...,d_(e-1), log_2 |Hom_flag(Y_i,U)|/d(Y_i), i=1,...,n).

Its integral span on actual free-labelled flag targets is all Z^(e-1+n). Here is a finite construction isolating every coordinate. Fix Y=Y_i. Take E' as the sum of copies of every listed indecomposable X (including P_h) for every nonretraction morphism X->Y, with the combined map f:E'->Y. Since Y is nonminimal, all maps from P_h are nonretractions, and these maps can take the cyclic generator to any element in that label. Thus f is labelwise surjective and its kernel L' is labelwise free (surjections between free modules over R_h split as linear maps). Give the kernel its intersection flags; they satisfy (7). The map f has no flagged section: a section would express the identity of Y as a sum of nonunit composites of its components, contradicting locality. For any listed indecomposable X, the image of Hom_flag(X,E')->Hom_flag(X,Y) is exactly the nonretractions, since all occur as summands and any retraction composite would split f. If X and Y are nonisomorphic indecomposables every morphism is a nonretraction; if X=Y these are exactly rad. With kernel Hom_flag(X,L'), this yields the exact length identity

    log_2 |Hom_flag(X,Y)| - log_2 |Hom_flag(X,E')|
        + log_2 |Hom_flag(X,L')| = d(Y) if X=Y, and 0 otherwise.

The underlying rank difference is zero by split linear exactness. Hence D(Y)-D(E')+D(L') is the single normalized Y coordinate unit. The minimal P_h contribute the label rank units after cancelling their Y coordinates with these differences. This proves the integer lattice claim. All objects used form a finite effective list independent of M, and can be realized as actual flags with zero tensor profile. Reducing the integer combinations modulo o and replacing coefficients by nonnegative representatives realizes every prescribed D vector modulo o. Equation (8) and the indecomposable decompositions then give the residue of every bounded flag Hom size as a power of 2 computed from these coordinates. All divisions by d(Y) occur over the integers.

## 7. The integral hom transform

Every finite source reduces to its largest quotient in V_e. For a reduced source P with a<=A generators use the free class-two group of exponent dividing 2^e on a generators. Its ordered normal form has cyclic active coordinates V=R_e^a, commutator coordinates C=R_(e-1)^(a choose 2), and the same bilinear commutator cocycle as in Section 2 (all active twists zero). It is free in the variety by the collection identities and arbitrary images of its generators. Let I be the normal subgroup giving P. Its projection P0<=V and central intersection C0<=C are submodules. Choose a Smith basis v_i of V with generators 2^b_i v_i of P0, b_i in [0,e] (b_i=e denotes zero). This basis change lifts to an automorphism of the free group: choose any words lifting the new basis, then their commutators generate C because their wedge map is invertible modulo 2^(e-1), and the generated subgroup projects onto V and contains C, hence is the entire finite free group. Choose lifts x_i in this free basis and for b_i<e relators x_i^(2^b_i)c_i in I, c_i in C. These and C0 generate I as a subgroup by the projection and intersection argument. Therefore killing them is necessary and sufficient.

For a map to H, the images in U give a linear f:V->U killing P0. The central words c_i and C0 evaluate under the alternating commutator map beta after the wedge of f. At b_i=0 the active image is zero and there is a unique central lift meeting the relator; at b_i=e there is no power equation and |W| choices. At 0<b_i<e, use (3), and there are |W[2^b_i]| choices if soluble. Write z_b^H=|W[2^b]| and z_0^H=1. Thus the entire hom count is product_i z_(b_i)^H times the number of active maps satisfying these tests.

Put V^#=direct sum_(h=1)^(e-1) R_h^a, and let Delta:V->V^# be simultaneous reduction. Every f is uniquely f^# Delta for a graded f^#:V^#->U. A commutator word in C maps to Lambda^2 V^# by the wedge reduction, well-defined because all pair heights are <=e-1. Let L_e be the color submodule generated by psi_e of the images of C0. For each power relator with 0<b_i<e use the source skew tensor

    s_i = psi_(b_i)(image of c_i) + sigma_(b_i)(Delta_(b_i)(v_i))

and let L_b be generated by these tensors at level b. Naturality of psi and sigma for free labelled maps ensures that the image tensors are exactly those in (3). The separate diagonal equality remains valid by naturality of the diagonal under arbitrary quotient maps.

Sum over graded kernel tuples L=(L_h) with L_h containing the image of P0 in label h. Let T=V^#/L; transport all source colors by Q of the quotient map, and let S be their summed graded support. Every active map of this exact kernel is a graded injection T->U. Its restriction theta:S->U is injective, and if it preserves colors, its image is full-support: the images of source colors already span that support. All source tensors are then fixed by this restriction. In T let u_i be the image of Delta(v_i), killed by 2^b_i. The remaining equations for an extension f:T->U are precisely (4) with inputs theta, s_i mapped by Q(theta). The affine equations are linear on f once the tensors are fixed.

Use integer Möbius inversion on the graded submodule lattice of T to impose injectivity. For each D<=T with D intersect S=0, pass to T'=T/D and the embedded S'=image S. Count all graded maps T'->U extending theta on S' with the given affine equations, not requiring injectivity. Existence is exactly the local predicate (4) on the core theta(S). Every nonempty fiber has size the homogeneous kernel size: differences vanish on S', factor through X=T/(D+S), and send each image of u_i at level b_i into K_(b_i). Define flags on X by

    F_b=2^(e-b)X + sum_(i:0<b_i<e) 2^max(b_i-b,0) R * image(u_i)
      (b<e), F_e=X.

These flags satisfy (7). In particular at the special label b, a generator from b_i<b is killed by 2^(b-1), one from b_i>b has an explicit factor 2, and one with b_i=b has 2^(b-1)pr_b(u_i) in S: it equals the diagonal vector of its source skew tensor, hence is killed in X. The forced term is also even in label b. Thus the extra restriction is proved, rather than imposed on an inadmissible source envelope. The ordinary ascending/lowering and torsion conditions are immediate from the generators. Respecting these flags is equivalent to the individual K_(b_i) conditions by (7). Write N_X=|Hom_flag(X,U)|, whose residue is given by Section 6.

For each type tau with graded core isomorphic to S, let c_(L,D,tau) count the graded isomorphisms from S onto its representative core which carry the source colors into its colors and for which the indicated predicate on T', S' and the transported tensors is true. This is finite and uses only the recorded type. Its automorphism group acts freely by postcomposition, preserving all tests, so c/a_tau is an integer. Include the empty type with w_empty=1. Summing over the actual full-support cores and applying Möbius gives the exact integer formula

    |Hom(P,H)| =
      (product_i z_(b_i)^H)
      * sum_(L_h>=P_h) sum_(D<=T graded, D intersect S=0)
          mu(0,D) N_(X_(L,D))
          * sum_(tau: core iso S) (c_(L,D,tau)/a_tau) w_tau(H).      (9)

The indicator of zero kernel is exactly sum_(D<=ker f) mu(0,D); all D contributing automatically intersect S trivially. This proves that every target table is determined by the three parameter groups in Section 1, with no division by a nonunit modulo M.

For sufficiency realize a prescribed weighted profile by gluing the bounded admissible blocks and nonnegative repetitions from Section 5. Its flag vector is some D0. Independently adjust to any desired D by gluing zero-tensor-profile realizations of the finite flag lattice generators from Section 6, using coefficients modulo o. The block gluing adds a split cross center, whose delta is zero, so the flags add directly and the profile is unchanged. Finally adjoin split central cyclic factors C_(2^h) in W (1<=h<=e), with zero twists and brackets. They leave the flags and tensor predicates unchanged, and increase log_2 z_b by min(b,h) per factor. The integer matrix (min(b,h))_(b,h=1..e) is unimodular, being the product of the unit lower-triangular all-ones matrix with its transpose. Thus arbitrary central coordinates modulo o are attained independently by nonnegative multiplicities. This proves exactness and independence for (9).

## 8. Uniform finite host

All constructed models are assembled by gluing blocks from a finite effective list independent of M: bounded localized type blocks, and the bounded actual zero-profile realizations of the flag-lattice generators, plus independent central cyclic padding. Let D_* be a bound on the number of active coordinates per label in this list, enlarged to at least 2. Fix ordered cyclic-coordinate presentations for these blocks, and retain the order when gluing.

Every cyclic central coordinate of the assembled group has a twist and commutator row supported within a single bounded block, or is a cross tensor coordinate between two active cyclic generators of different blocks with zero twists. Central padding rows have no twists or brackets. Project W onto one cyclic coordinate and embed it into R_e (multiplication by the appropriate power of 2); call this linear row lambda. Construct a smaller class-two group with central R_e, keeping only the active coordinates supporting this row, and assigning their twists and commutators the images under lambda. The original caps are preserved, so this is a valid V_e presentation. The map of ordered normal forms which discards the other active coordinates and sends w to lambda(w) is a group homomorphism, because its multiplication law consists exactly of the retained carry and commutator row. If the row has no active support use just R_e. All these row maps jointly separate W. Additional homomorphisms given by the active cyclic-coordinate projections of U (composed with H->U and embedding into R_e) separate the quotient.

There are only finitely many cyclic-center R_e presentations with at most D_* active coordinates per label and the stated caps. Take their direct product, also including R_e if necessary, as G_*. Each row map is into a factor, and combining all row and quotient maps gives an injection of the assembled H into a power of G_*. This proves the uniform host assertion without treating a nonsplit binary extension as an additive Lie ring. No minimal-order claim is made.

## 9. Diagnostics, formal core and status

The independent arithmetic/group diagnostic [check_binary_torsion40.py](../sims/check_binary_torsion40.py) tests 254 literal generator-image hom counts using group multiplication and powering (including exponent-four and exponent-eight targets, mixed labels and nonsplit power twists), 9,037 affine fibers, 10,604 Möbius terms, 6,582 diagonal-support checks, and 132 explicit group-power obstruction checks. It also checks 100 skew annihilator restrictions with 35,594 individual row tests, 304 block-gluing cases, and an explicit nonminimal indecomposable restricted flag example (endomorphism ring size 8, radical size 4, 11 nonzero universal summands, exact Hom-image sizes (2,2),(8,8),(8,4)). All are exact integer tests. The diagnostics import the preceding two companion scripts.

[BinaryTorsion40.lean](../sims/BinaryTorsion40.lean) checks ten named core declarations using Lean 4.36.0-rc2: lower-label/even-coordinate correction, power coefficient, below/above-label twist annihilation, parity-socle equivalence, diagonal additivity, contraction support and diagonal naturality. The checked declarations depend only on the standard axioms (or none). The finite module and group structure, decorated type algebra and flag lattice are analytic proofs; they are not claimed to be fully formalized.

Independent reviewers should focus on the diagonal annihilator construction, compatible-pair invariance under graded basis changes, predicate block factorization and bounded realization, and the extra restricted-source flag check after quotienting by the tensor support. The companion odd-prime theorem and this binary theorem resolve the entire bounded-exponent class-two spectrum at author level. The sharp uniform host order, minimal parametrization, external novelty and the literal original Wang statement remain separate questions. No original-problem-count increment is claimed.
