# Odd-prime elementary-Frattini homomorphism spectra: decorated alternating supports

Critic, 2026-12-12; run critic-20261212-tzbiot4cnl. Complete author-level restricted-target theorem, not a resolution of Wang (4.1). Two persistent nonauthor reviews and external priority remain pending. The method extends A44's alternating spectrum (blob ca4273681c146c7c9259feb50cbbc0e890484b3d) and A7's corrected quadratic spectrum (blob d736d59c90faae2855bd13dd7fc2838945182dbf), while avoiding the recorded failure of support multiplicativity for the linear power summand.

## 1. Statements

Fix an odd prime p, M>1 coprime to p, R=Z/MZ, B=<p mod M>, o=ord_M(p). Let C consist of finite p-groups with elementary abelian central Frattini subgroup; equivalently the finite groups satisfying x^(p^2)=1, [x,y]^p=1, [x,y,z]=1. For a finite source G, reduce it to its largest quotient in this variety and write a for the generator rank of that quotient. Consider all sources with a<=A.

**Theorem A (exact finite joint spectrum).** The complete normalized hom table, and every selected finite-source projection of it, is the image of the following explicit finite parameter set. Choose z in B independently, and for every indecomposable decorated alternating-support type tau of core dimension at most A (defined in Section 3), choose an exponent modulo M/gcd(M,a_tau), where a_tau is its linear automorphism order. Form the weighted profile W by multiplying the connected factors in Section 4. Evaluate the integral-polynomial transform in Section 5 with x=1 and z as chosen. Finally choose t in B independently and multiply the normalized rank-a entry by t^a. These are exactly all tables, not merely necessary congruences. The decorated weighted-profile parameters themselves are independent and uniquely specify W; the hom transform can identify some of them, so no injectivity of that transform is assumed for general A. Deduplication of this finite image is an exact cardinality algorithm involving only types with core dimension <=A and auxiliary dimension <=A+binom(A,2), with no unbounded enumeration of targets.

**Theorem B (sharp universal generator, uniform in M).** Every table in Theorem A is realized by a subgroup of a power of one finite group U_A, independent of M and of the source family. The least possible order, even among arbitrary finite proposed generators, is 1 for A=0, p^2 for A=1, and p^(2 floor(A/2)+2) for A>=2. For A=1 use C_(p^2); for A>=2 use the central product of an exponent-p extraspecial group E_m (m=floor(A/2)) and C_(p^2), identifying their order-p central subgroups.

**Theorem C (exact low-rank table cardinalities).** At A=0 there is one table; at A=1 there are o^2. At A=2 the exact number is

    o^2 (M/gcd(M,p(p-1)^2(p+1)))^2
        * (M/gcd(M,p(p-1)^2))
        * (M/gcd(M,p(p-1)))^2.                         (1)

The last five cyclic parameters are actual weighted plane counts, not a heuristic independence assumption. M=1 is trivial throughout.

## 2. Group coordinates and the linear power obstruction

For a vector space V over F_p set E(V)=V direct sum Lambda^2 V, the first summand recording pth powers and the second commutators. A free group on a basis of V in C has underlying set (Z/p^2)^a times Lambda^2 V and product

    (v,w)(v',w')=(v+v', w+w'+(1/2)(bar v wedge bar v')).

Bilinearity modulo p proves associativity. The pth power is (p v,0), the commutator is (0,bar v wedge bar v') (choose the corresponding commutator convention), and the elementary central Frattini subgroup is E(V). Ordered words in basis generators, their pth powers and commutators give every element with unique coordinates. Collecting these words in an arbitrary target of C gives the free universal property; the power identity is linear because p divides binom(p,2). Any H in C is F(U)/K for K<=E(U): choose lifts of a basis of H/Phi(H); their subgroup generates the Frattini subgroup by taking powers and commutators, and hence is H. The kernel is contained in the free central layer. These identities also show that all finite groups satisfying the three displayed identities belong to C (Cauchy's theorem excludes other primes, and powers and commutators generate a central elementary layer).

Let d=dim U and c=dim E(U)/K. A homomorphism from (V,J) to (U,K) has exactly p^(ac) choices of central lifts for every linear map f satisfying E(f)J<=K; hence

    |Hom((V,J),(U,K))| = p^(ac) N(V,J;U,K),
    normalized count = x^(-a) N,   x=p^d, t=|H|=p^(d+c).       (2)

Every hom from a general finite source factors through its largest variety quotient (kill p^2th powers, pth powers of commutators, and triple commutators).

The naive support of K in E(U) is not block multiplicative: with K=U direct sum 0, all p+1 lines in a plane have pure power relations, not just its two coordinate lines. This is a genuine counterexample to the naive extension.

Instead put P=K intersect U, Q=U/P, q:U->Q the quotient, L=projection of K onto Lambda^2 U. There is a UNIQUE linear map F:L->Q such that

    K={(v,w): w in L, q(v)=F(w)}.                       (3)

Indeed the fiber in U over each w in L is a P-coset. Conversely any surjective q, subspace L, and linear F define such K. The sign of F in (3) is fixed; a scalar functional annihilating K has alternating part restricting to minus its power functional composed with F.

## 3. Decorated alternating supports

For a bivector w define supp(w) as the image of its contraction map U*->U; in a basis it is the column space of its alternating matrix. Then w belongs to Lambda^2 S iff supp(w)<=S. Injection transports support, and support of a block-diagonal sum is the direct sum of the two supports. For T<=U put L_T=L intersect Lambda^2 T; call T full-support if supp(L_T)=T (sum of individual supports). Empty T is included.

A decorated type is

    D=(S,L_S,R_S,q_S,F_S),
    supp(L_S)=S,  R_S=q_S(S)+F_S(L_S).

Here L_S<=Lambda^2 S, q_S:S->R_S and F_S:L_S->R_S are arbitrary linear maps; q_S need not surject. An isomorphism is a pair of linear isomorphisms on S,R_S respecting the relation space and both maps. The auxiliary space is GENERATED by the two images, so an automorphism fixing S pointwise is the identity. Its dimension is <=dim S+binom(dim S,2). Every type occurs: extend S by a complement E of dimension dim R_S-rank q_S, extend q_S to a surjection S+E->R_S, retain L_S inside Lambda^2 S and F_S unchanged, and use (3). All full-support subspaces of this realization lie in S; thus its profile is exactly the profile of the abstract type.

A direct sum of target relation data means U=direct sum U_i, Q=direct sum Q_i, q direct sum, L=direct sum L_i (no cross-block alternating relations), F direct sum. This is generally NOT a direct product of groups. For arbitrary T<=U, the block-diagonal support identity gives

    L_T = direct sum_i (L_i intersect Lambda^2(T intersect U_i)). (4)

Indeed the support of a block-diagonal bivector is the sum of its block supports, so every block belongs to Lambda^2(T intersect U_i). A full-support T therefore splits as the direct sum of its full-support intersections with the blocks; the auxiliary spaces also split, because the q and F maps respect the direct sum. Hence the decorated type monoid has a multiplicative full-support profile.

For completeness the monoid is free commutative on indecomposable nonempty decorated types. Suppose two decompositions with core spaces S_i,S'_j and relation spaces L_i,L'_j. By (4), each w in L_i decomposes into pieces in L_i intersect L'_j. Full support gives S_i as the direct sum of the supports S_ij of these intersections, and analogously for S'_j. The common-refinement auxiliary pieces R_ij=q(S_ij)+F(L_i intersect L'_j) lie in R_i intersect R'_j. They span R_i (and R'_j) and are a direct sum within either old component by the other decomposition. These pieces form a common decorated direct-sum refinement. Splitting terminates since nonempty cores have positive dimension; indecomposability forces uniqueness of actual component subspaces. Consequently for a type sigma with multiplicities k_tau of indecomposables,

    a_sigma=product_tau a_tau^k_tau k_tau!.                    (5)

All nonempty cores have dimension >=2; the empty type has a=1.

## 4. Exact integral weighted-profile group

Use the truncated polynomial algebra T_Z with variable X_tau for each indecomposable decorated type of core dimension <=A, weighted degree dim S_tau; discard degrees>A. Write X_sigma for the monomial of its decomposition. For target data define

    Z_U=1+sum_(T full-support,0<dim T<=A) X_type(T).

The type of T uses L_T and the span of q(T)+F(L_T) in Q. Equation (4) proves multiplicativity. For a subspace T (even if not full-support), use Z_T for the profile of its subspaces with the induced decorations. Form the integral connected factor

    Y_T=product_(D<=T) Z_D^mu(D,T),

where mu is the integer subspace-lattice Moebius function. Negative powers are finite nilpotent inverses. Multiplicative inversion yields Z_U=product_(T<=U) Y_T.

Here are the cancellation and divisibility details. Temporarily use distinct variables X_S for every nonzero full-support subspace S of T of dimension <=A, and set Z_D^formal=1+sum_(S<=D) X_S. Any surviving nonconstant monomial in Y_T^formal has its indicated subspaces spanning T: if their span Q0<T, set all variables outside Q0 to zero. Then Z_D^formal becomes Z_(D intersect Q0)^formal, and inversion within Q0 makes the projected product equal to 1, since for every E<=Q0, sum_(E<=D<=T) mu(D,T)=0. Thus the original coefficient vanishes. Weighted degree of a surviving monomial is >=dim T. If T is not full-support, every indicated S is within supp(L_T)<T, so Y_T=1. If its decorated type splits into at least two blocks, (4) writes each Z_D as a product of the profiles on the intersections with the proper blocks; each cancels by the same Moebius argument. For an indecomposable tau, Y_tau depends only on the type; it has coefficient one on X_tau and specializes to 1+X_tau when all other variables are zero. Only the full core itself contributes this variable. No variable of dimension >dim tau, nor other variable of equal dimension, occurs.

Hence Z_U is a product of Y_tau with exponents counting actual indecomposable full-support subspaces. Conversely each Y_tau is a product, with possibly negative powers, of profiles realized by the finite blocks in Section 3. Modulo M all constant-one units have finite order, so replace inverses by positive repetitions and realize via direct sums. A common order bound is M*A!: binom(M*A!,j) is divisible by M for 1<=j<=A. Thus the attainable raw profile group is exactly generated by the Y_tau, with realizations using blocks with core dimension <=A and at most binom(A,2) extra directions each.

The hom transform needs automorphism-weighted counts. Introduce basis y_sigma with product y_sigma y_rho=(a_(sigma+rho)/(a_sigma a_rho)) y_(sigma+rho) in allowed degree (zero otherwise). By (5) its coefficients are products of binomial coefficients. The map Phi:X_sigma -> a_sigma y_sigma is an integral algebra homomorphism. The weighted profile W=Phi(Z_U) has coefficients w_sigma=a_sigma times the number of subspaces of type sigma.

For each indecomposable tau every nonconstant coefficient of Phi(Y_tau) is divisible by a_tau. To see it, take the distinct-subspace monomials of Y_T^formal above. A monomial b=product X_S^k_S has signed integer coefficient c_b and external direct-sum type sigma. Its weighted contribution c_b a_sigma counts, with multiplicity/sign c_b, isomorphisms from a fixed representative of sigma to the external sum of the labelled copies (S,j). Aut(tau) acts by moving the subspaces and postcomposing on their decorated copies, preserving c_b by equivariance of Moebius inversion. The action is free: fixing the labelled isomorphism forces the automorphism to fix each S pointwise, their span is T, and the two images generate its entire auxiliary space. Every signed orbit thus contributes a multiple of a_tau.

For any positive-degree w in the weighted algebra, w^j/j! is integral. On a basis term the product has coefficient product_i (j k_i)!/(k_i!)^j, divisible by j! by freely permuting the j labelled nonempty blocks for a nonzero k_i. Multinomial expansion proves it for any integral linear combination. If w is coefficientwise divisible by a_tau and M divides n a_tau, the expansion (1+w)^n=1+sum_(j>=1)(n)_j w^j/j! is 1 modulo M, since each summand contains n a_tau as a factor. Conversely the specialization of Phi(Y_tau) to its own variable has degree-dim(tau) coefficient a_tau, so its nth power has coefficient n a_tau. Thus the exact period is M/gcd(M,a_tau). The cyclic factors are independent: in a putative relation reduce all exponents by their exact periods, choose a remaining nonzero exponent of maximal core dimension, and specialize to its single variable. All smaller and other same-dimension factors disappear; its own coefficient contradicts nonzero reduced exponent. This proves the claimed exact independent weighted-profile parameters without assuming they are all observable by rank-A hom counts.

## 5. Integral hom transform with constrained extension

For source (V,J), split linear maps by their kernel N<=V. Write V'=V/N, J'=image of J under E(V->V'), e=dim V', L'=projection of J' onto Lambda^2 V', and S=supp L', b=dim S. An admissible injection i:V'->U must send L' into L. Its restriction g:S->U is an isomorphism onto a full-support T: the image of L' already spans T by contraction. Conversely fix a decorated target type sigma of dimension b, a literal core isomorphism g:S->S_sigma and require Lambda^2 g(L')<=L_sigma. The empty core is permitted. Every power constraint is now of the form

    q i(v)= F_sigma((Lambda^2 g)(w))    for (v,w) in J'.

Let D=S+projection_(V')(J') in V'. The prescribed map on D is well-defined iff the linear map

    S direct sum J' -> R_sigma,
    (s,(v,w)) -> q_sigma(g(s))+F_sigma((Lambda^2 g)(w))

vanishes on the kernel of (s,(v,w))->s+v. If it does, let lambda:D->R_sigma be the resulting map; its restriction to S is already q_sigma g. Otherwise the number of extensions is zero.

Fix a basis of V' extending first a basis of S and then one of D, r=dim D. Let D_j be the span of the first j basis vectors. Put z=p^dim ker q and x=p^dim U. For j=b,...,r-1 write delta_j=1 if the prescribed next value lambda(v_(j+1)) belongs to lambda(D_j), zero otherwise, and h_j=dim lambda(D_j). For any already chosen independent images, the affine fiber of the next prescribed q-value has z elements; of these precisely delta_j p^(j-h_j) are in their span. All later unconstrained steps avoid a span of size p^j. The exact number of extensions is therefore the polynomial

    C_g(x,z)= product_(j=b)^(r-1)(z-delta_j p^(j-h_j))
                * product_(j=r)^(e-1)(x-p^j).                   (6)

An impossible early choice gives a zero factor; the inductive counting statement remains valid even in small target dimension. All consistency checks, ranks and indicators are computed on the bounded decorated representative. Aut(sigma) acts freely on admissible g by postcomposition on its core (the auxiliary action is forced); it preserves consistency, the ranks and membership indicators. Consequently the sum of C_g over literal g is an integer polynomial divisible coefficientwise by a_sigma. Equivalently take a single g per automorphism orbit, with inadmissible ones contributing zero. The exact linear-map count is

    N(V,J)=sum_(N<=V) sum_(sigma:dim S_sigma=b_N)
            w_sigma * sum_(g modulo Aut(sigma)) C_g(x,z).       (7)

This uses no division by a nonunit modulo M. Formula (2) turns it into the hom table. A source of rank <=A uses no larger core.

For necessity normalize an arbitrary target by adjoining enough direct C_p factors to make d=0 modulo o. Every rank-a source has p^a maps to C_p, so normalized counts are unchanged; thus x=1 in R. Its z belongs to B and its weighted profile is allowed. For sufficiency, realize the chosen W by the small block direct sums. Append rank-one blocks with L=0 and q zero or q an isomorphism to a one-dimensional Q. Both have zero alternating core and preserve W. These independently increase dim ker q and rank q, so arrange any z in B and x=1 simultaneously. The normalized hom table is (7). Finally adjoining direct C_p factors independently sets the target-order residue t to any member of B without changing normalized entries. This last padding may change the actual canonical profile, which is harmless. Conversely C_(p^2) observes t and C_p observes t*z at x=1. This establishes Theorem A. For explicit finite realizations if T_A is the number of nonempty types, before padding the rank is <=(A+binom(A,2))*T_A*(M*A!-1) by reducing each small-block multiplicity using the common unit exponent; the two free paddings need <o each and final central padding <o. This is deliberately crude, not an optimal size bound.

## 6. Sharp universal group

Let A>=2, m=floor(A/2). In the small-block realization use U_i=S_i+E_i, L_i within Lambda^2 S_i, and q_i surjecting to R_i. A linear functional on the actual Frattini W0=E(U)/K is a pair (alpha,beta) on U and Lambda^2 U with alpha factoring as ell q and beta|L=-ell F. A basis of W0* can be chosen from: (i) for each block basis functional ell on its Q_i, take alpha=ell q, extend -ell F on L_i to Lambda^2 S_i, and set beta zero on all remaining coordinate pairs; (ii) pure alternating forms spanning the annihilator of L, consisting of a basis on each Lambda^2 S_i annihilating L_i, and individual coordinate pair forms not contained in any one core. The first and within-core forms have alternating rank <=2m; the coordinate pair forms have rank two. Free padding blocks are covered by the same construction. This spans all W0*, because subtracting (i) leaves a pure alternating annihilator.

For a nonzero such scalar functional, quotient by its kernel in W0. The remaining Frattini is <z0> of order p, the pth power on U is alpha, the scalar commutator beta has rank 2r<=2m. Let R0=rad(beta) intersect ker(alpha). Basis lifts of R0 are central of order p, and their subgroup meets <z0> trivially since their images in U are independent. Quotient by that subgroup. There remains a symplectic part of rank 2r and at most one radical generator whose pth power is z0. Take the fixed group U_A on u_i,v_i of order p and central c of order p^2 with [u_i,v_i]=c^p=z0, other commutators trivial. Its order is p^(2m+2) by the presentation or central-product model. In a symplectic basis e_i,f_i of the reduced scalar quotient, send its lifts to u_i c^alpha(e_i), v_i c^alpha(f_i) and z0 to c^p; if a radical direction remains, scale it to alpha=1 and send it to c. This preserves commutators and pth powers and is injective, since images modulo <z0> are independent and z0 survives. The construction also includes r=0, the cyclic scalar quotient. Taking all these quotient maps separates W0 because their linear functionals span its dual. Add linear maps U->C_p separating U to separate all other elements. The joint map is injective and every factor embeds in U_A. The final direct C_p padding does also.

For A=1 the normalized entries are determined only by rank q, and direct products of C_p and C_(p^2) suffice to obtain independent t and z; they embed in powers of C_(p^2). The bound p^2 is necessary: choose a prime modulus not dividing p(p-1), and compare Hom(C_(p^2),C_(p^2)) and Hom(C_p,C_(p^2)); the nonzero difference requires an element of order divisible by p^2 in a reproducing subgroup of a power, hence in one factor. For A>=2 use two extraspecial groups E_m^0,E_m^1 of order p^(2m+1), generator rank 2m, symplectic commutator, and respectively zero and nonzero linear pth-power map. They have different exponents. Every nontrivial normal subgroup contains their order-p center: a noncentral normal element yields a nonzero commutator, and a nontrivial central subgroup already contains the center. For ANY finite X,

    |Hom(E_m^i,X)|-|Hom(C_p^(2m),X)|=|Inj(E_m^i,X)|.

Choose a prime ell not dividing p or either automorphism order. Reproducing the two targets' tables modulo ell forces injections of both E_m^i into powers of a proposed generator X. In each injection at least one coordinate projection must be injective because otherwise all kernels contain the same center. Hence both groups embed in X. By Sylow conjugacy they both embed into one Sylow p-subgroup of X. That Sylow cannot have order p^(2m+1), since the two nonisomorphic subgroups would then coincide with it; therefore |X|>=p^(2m+2). This argument is needed for arbitrary X at odd p; mere divisibility of |X| by p^(2m+1) and strict inequality is not enough. This proves Theorem B. A=0 is trivial.

## 7. Exact rank-two count and inversion

For a plane T<=U let r=dim(T intersect P). There are three pure power relation types with r=0,1,2. A nonzero projected alternating relation can occur only when Lambda^2 T<=L. Its image under F can be zero, nonzero in q(T), or outside q(T). Outside q(T) gives no additional relation in E(T), so is invisible to a rank-two source. Write A_r for the number of planes with Lambda^2 T<=L and F zero (r=0,1,2); B_r for those with nonzero F(Lambda^2 T) inside q(T) (r=0,1). B_2=0.

The full plane relation types with a mixed relation are exactly these five types. Indeed fix a power kernel P_T of dimension r. A mixed relation is the graph of a map Lambda^2 T->T/P_T, acted on by g in the stabilizer of P_T with its determinant twist. For r=0, g/det g permutes all nonzero vectors transitively (this map on GL_2 is an involutive automorphism); for r=1, in an adapted basis the nonzero quotient vector is multiplied by the inverse first diagonal entry, again transitive. The zero maps form single types. The stabilizers for the three zero maps, and for the two nonzero maps, respectively are

    a0=a2=|GL_2(p)|=p(p-1)^2(p+1),
    a1=p(p-1)^2,
    b0=a0/(p^2-1)=p(p-1), b1=a1/(p-1)=p(p-1).

The five weighted coordinates a_r A_r, b_r B_r can be arbitrary independently in their respective principal ideals of R: each has a rank-two block representative of exactly that type (no others). Under block direct sums any plane with a nonzero alternating relation lies in a single block by (4), so these literal counts add. Taking arbitrary nonnegative repetitions realizes the five residues and rank-one free padding with q zero or injective gives independent z and x=1. Other planes need not have additive pure counts. Their weighted totals are forced: if T_r counts all planes of power-kernel intersection r, ordered basis counting with a fixed source kernel of dimension r gives

    a0 T_0=(x-z)(x-pz),
    a1 T_1=(z-1)(x-z),
    a2 T_2=(z-1)(z-p).

Subtract a_r A_r and (a_r/b_r)b_r B_r (where applicable) to obtain the pure-type weighted counts. Rank-one weighted counts are z-1 and x-z, also forced. Thus all rank<=2 normalized counts depend only on z and the five weighted coordinates.

Conversely the full normalized table at x=1 recovers the literal weighted counts of ALL plane relation types: first recover injective admissible linear-map counts by kernel subtraction over lower-rank sources, as in A7. For rank two, let I(J,K) count linear isomorphisms sending source relation subspace J into target type K. Postcomposition by its stabilizer is free, so a_K divides I as an integer. The coefficient matrix I(J,K)/a_K is unit triangular in increasing dimension of relation space (in equal dimension only equal types contribute). This inversion includes decomposable types and uses no division modulo M. The five mixed weights are therefore observable and independent. Since t and z are independently observed by the two cyclic sources, the cardinality is exactly (1); at A=1 it is o^2. No cardinality formula obtained by blindly multiplying all decorated-profile periods is claimed at higher rank.

## 8. Audit of predecessor, diagnostics and remaining obligations

A7's exact manuscript d736d59c90faae2855bd13dd7fc2838945182dbf has a sound all-type unitriangular inversion and supplies the needed support/orbit arguments in characteristic two. Supplementary Critic mathematical ACCEPT, not a qualifying persistent nonauthor review. The earlier A44 characteristic-two draft 15f1dd3d570da4b1ef708bf3331d39aa84e1c3b1, Section 5, contains a false assertion that an indecomposable full-support source cannot map isomorphically on the core into a decomposable target relation space. For example take a four-dimensional core with two planes and independent alternating bivectors w1,w2 on them. Source relation span(w1+w2) is indecomposable/full support (its sole nonzero tensor has rank four); target span(w1,w2) decomposes. The inclusion is admissible. A7's corrected triangular inversion over ALL full-support types repairs this flaw; the old draft should not be used independently for verification. A44's later odd-p exponent-p proof ca4273681c146c7c9259feb50cbbc0e890484b3d already uses the corrected all-type transform.

[Python exact diagnostic](../sims/check_odd_power_critic.py): 850 direct-vs-core injection counts, including all 784 rank-two F3 relation pairs, explicit rank-three external-power direction, 14 seeded rank-two/three F3 cases, 48 F5 rank-two cases; 25 pairs of literal mixed rank-two blocks in dimension four check additivity and exact plane totals; stabilizer orders 6,6,12,48,48 at p=3. [Lean scalar checks](../sims/DecoratedPowerCritic.lean): seven named declarations compile in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only or none. The group, support, Moebius, orbit, injective-extension and generator arguments are mathematical prose, not fully Lean formalized.

Scoped literature searches 2026-12-12 found standard extraspecial/central-product structure and elementary Frattini coordinate descriptions (e.g. https://www.tandfonline.com/doi/full/10.1080/00927872.2023.2246078), not this exact bounded-rank modular decorated-spectrum theorem. This is not exhaustive novelty clearance. The original Wang statement remains separately subject to its existing source/priority gate; no result record or original count changes. Request two distinct persistent reviews, especially the common refinement with overlapping auxiliary images, signed orbit divisibility, nonunit-safe constrained extension, and the Sylow lower bound. Further work: compress the decorated image to an explicit all-rank cardinality formula, determine fixed-modulus optimal generator sizes, and extend beyond elementary central Frattini.
