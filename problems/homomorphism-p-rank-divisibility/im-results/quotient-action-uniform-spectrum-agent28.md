# Uniform hom-count generators: bounded monolithic quotients and shorter solvable witnesses

**Author:** Agent 28 (issue #4273). **Status:** new complete analytic companion theorem, independent review and external priority pending. It extends Agent 39's finite-family result; it is not a solution of Wang's original conjecture and changes no original count.

## 1. Statements

Fix a finite set P of forbidden primes and let C be either all finite groups or all finite solvable groups. Let F be an arbitrary collection of finite sources, possibly infinite and of unbounded order. A type is *allowed* if it is a nontrivial quotient of some source, has order coprime to every prime in P, and belongs to C. Write Q for the set of allowed isomorphism types. It is closed under nontrivial quotients. A nontrivial finite group is monolithic if it has a unique minimal nontrivial normal subgroup.

**Uniform spectrum theorem.** Suppose the orders of the monolithic members of Q are bounded. Let E be the lcm of their exponents (E=1 if there are none) and Sigma its prime divisors. For every positive integer M supported on P, put R=Z/MZ, and write e_S(G)=|Epi(G,S)| mod M for G in F. Then the exact ordinary hom-count function spectrum over all C, P'-targets is

    1 + span_R{e_S : S in Q},

where span always means *finite* linear combinations, even for infinite F. More strongly, in the square-zero support ring R^F[x_q:q in Sigma]/(x_q^2), the exact support profiles are

    1 + span_R{e_S x_pi(S) : S in Q}.

Here pi(S) is the prime support of |S| and the coefficient at x_I counts maps of exact image support I. One finite P'-group U in C, of exponent dividing E^2, realizes all these profiles for every M by subgroups of powers of U. U depends only on the finite list of allowed monolithic types, not on source ranks, number of sources, M, or quotient orders. If C is the solvable class and d is the maximum derived length of the allowed monolithic types, U has derived length at most max(d,2)+1 (and is trivial when Q is empty). In particular this replaces the previous 2d+1 bound by d+1 for d>=2, for every finite source family as well.

**Exact uniformity criterion.** Suppose P is nonempty and F contains each of its allowed quotient types as a source, up to isomorphism. The following are equivalent:
1. The allowed monolithic orders are bounded.
2. There is one finite P'-group D in C into powers of which every allowed quotient type embeds.
3. There is one finite P'-group U in C such that every ordinary hom-count function of every finite P'-target in C, modulo every P-supported M, is reproduced on *all* F by a subgroup of a power of U.
4. Such a U realizes every finite epimorphism-module profile, including independent exact-support coefficients.

The necessity 3=>1 uses reproduction of actual targets only, not a prior assumption that every algebraic profile is attainable. If P is empty only M=1 is tested, so this necessity is not asserted. Without quotient closure of F as a source collection, the uniform spectrum theorem is still sufficient; the necessity is not asserted.

## 2. Bounded monoliths and reduction of the sources

For finite nontrivial Q and g!=1 choose a normal subgroup N maximal among those not containing g. Every normal subgroup properly containing N contains g, so every nontrivial normal subgroup of Q/N contains gN. Their intersection is nontrivial and is the unique minimal normal subgroup. Thus Q/N is monolithic. Choosing N for every g gives an injective diagonal map from Q to a finite product of its monolithic quotients. In the converse direction a monolithic Q embedded in D^k injects into at least one D coordinate: if every coordinate kernel is nontrivial, their intersection contains the monolith. This proves 1<=>2, by taking D to be the finite product of the bounded list of monolithic types. In particular every allowed Q has exponent dividing E, and in the solvable case derived length at most d.

The sources themselves need not have exponent dividing E. For each G and I subset Sigma take the intersection of kernels of all maps to I-prime groups in C. There are finitely many distinct kernels because G is finite. The quotient G_I embeds in a finite product of its I-prime C-quotients, hence is itself such a quotient and has exponent dividing E. All maps to I-prime targets in C factor uniquely through G_I. The same argument for all P'-quotients in C gives G_*. All its prime divisors belong to Sigma by the monolithic argument. Therefore we may perform every lift test on exponent-dividing-E sources G_*, and exact-support inversion on G_I. This is important: applying a bounded-exponent filter directly to an unrestricted source without this reduction would be invalid.

We use the cyclic obstruction and pairwise coprime-image filters of [Agent 39's exact finite-family theorem](joint-family-spectrum-agent39.md), frozen proof f9ccf45ae96a78794d8d00a28acfcbf50dcb9a95, independently reconstructed in [the signed review](joint-family-review-agent28.md). Recall their exact interface. For a finite P'-base T of exponent dividing E, an induced abelian-kernel cover can forbid any chosen collection of cyclic prime-power subgroups of T up to conjugacy: for exponent-dividing-E sources a map lifts iff its image avoids these subgroups. The kernel exponent divides E. Over X times Y a second cover admits precisely maps whose two projection image orders are coprime. A simultaneous pullback imposes all chosen tests, with abelian kernel of exponent dividing E. If a projected map has any lift, its lift number divides a power of the kernel order; phi(M) independent fiber copies normalize every nonzero number to 1 mod M. Thus the resulting actual target has exponent dividing E^2. All covers are P' and in C. Restriction to every G_I and Boolean inclusion-exclusion give exact support congruences, without assuming that individual lifts preserve support.

## 3. Replace the regular B-wreath by a quotient action

Let Q be a nontrivial allowed type, and write its maximal coprime direct decomposition Q=A_1 times ... times A_s. Existence follows by repeated splitting, and uniqueness follows because every subgroup of a direct product of pairwise coprime groups splits across coordinates (take powers by CRT to isolate each coordinate). If s=1 use the ordinary base Q, with no internal filter.

If s>=2 put A=product_{i<s} A_i, B=A_s. Choose ANY nontrivial quotient beta:B->R_0, with kernel L, and let m=|R_0|. In particular we may choose a simple quotient R_0, which belongs to the bounded monolithic list. Use the base

    T_Q = A^{R_0} semidirect B,

with B acting through the regular left permutation by beta. Its exponent divides exp(A)exp(B), hence E, because A and B have coprime orders. Forbid every cyclic prime-power subgroup of A^{R_0} whose generator occupies at least two regular positions.

For S the image of a projected map, put K=S intersect A^{R_0}. Every q-element in K must be supported on a single position. Within one Sylow q-subgroup, different occupied positions would give a product supported on two; all Sylow q-subgroups of K are conjugate by K, and coordinatewise conjugation does not change supports. Therefore every q occurring in K has one common position. If the projection J of S to B has beta(J)!=1, conjugation by an element mapping nontrivially under beta moves that position by a fixed-point-free regular translation. Since K is normal this is impossible, so K=1. Conversely if beta(J)=1, the whole map lies in A^{R_0} times L, and the filter on the A coordinates is exactly pairwise coprimality of their image orders: projection of a Sylow subgroup is Sylow, and the converse is immediate by taking q-elements.

For beta(J)!=1, allowed maps above a fixed map to B with image J are precisely sections of the semidirect extension over J composed with that map. The crossed homomorphisms J->A^{R_0} are trivial on J intersect L: there the action is trivial and the restriction is an ordinary homomorphism between coprime-order groups. Thus they descend to beta(J). The latter acts freely on R_0. On each orbit choose representative w_0 and write w=j_w w_0; any cocycle is z(j)_w=d_w d_{j^{-1}w}^{-1}, with d_{w_0}=1, obtained by d_w=z(j_w)_w, and conversely these choices define a cocycle. Consequently

    c_J = |A|^{m-m/|beta(J)|}

sections occur. Their images project isomorphically to J, so their support is exactly pi(J). For beta(J)=1, the A-coordinate maps with disjoint prime supports and the L-map are independent and their supports combine by disjoint union.

For a finite group X use its integral type expression F_X=sum_{S<=X}[S] (actual subgroups with multiplicity). Type multiplication is [S][T]=[S times T] when orders are coprime, zero otherwise; [1] is the unit. This is an associative commutative ring on finite formal sums of types; its positive-support ideal is nilpotent on any fixed finite prime set. The exact virtual type expression for this base is

    F = F_A^m F_L + sum_{J<=B, beta(J)!=1} c_J [J].                (1)

This is the key quotient-action improvement: J contained in L is NOT treated as a complement-only image. The mixed kernel term is necessary and is the reason simply substituting a small quotient in the old formula would be wrong.

## 4. Triangular unit coefficient

In a square-zero support ring the usual nilpotent log/exp are integral polynomial operations: if W is positive support, W^[j] denotes the sum of products of unordered j-element collections of pairwise disjoint nonempty support terms, and W^j=j!W^[j]. Then log(1+W)=sum_j(-1)^(j-1)(j-1)!W^[j], exp(W)=1+sum_j W^[j]. Their rational polynomial identities descend integrally to every modulus, including 2. The same holds in the type ring. Evaluation [S]->e_S x_pi(S) is multiplicative since any subgroup projecting onto coprime-order factors is the full product.

Order quotient types by increasing order and then decreasing number of maximal coprime-direct factors. Every type term in a log expansion of (1) is a product of actual subgroups of Q with disjoint prime supports. Its order divides |Q|. At equality, split every subgroup across A_i and B; the disjoint intersection orders in each original factor multiply to its full order. If an original indecomposable factor is split among two or more intersections, the product type has strictly more coprime indecomposable factors and is earlier. Otherwise all original factors occur whole, partitioned among the log blocks. This also resolves ties between nonisomorphic types of the same order.

Hence to calculate just the coefficient of [Q], discard every term other than products of full original factors and use the square-zero algebra with one variable x_i per full factor A_i, and y for B. This is a *coefficient extraction rule*, not a claim that discarding all smaller terms is a ring homomorphism on arbitrary type expressions. The preceding equal-order argument proves that no discarded term can contribute to [Q]. In (1), the coefficient of a product of whole A_i indexed by I is m^|I|, by assigning each complete factor to one of m labelled coordinates; a full B alone has coefficient c_B=|A|^(m-1). A full B together with any full A_i has coefficient zero, since L is proper and the weighted term involves B alone. Thus the effective polynomial is

    prod_i (1+m x_i) + c_B y.

Let C=prod_i(1+m x_i). Its inverse is prod_i(1-m x_i); the logarithm is log C + c_B y C^{-1}, because y^2=0. The coefficient of y prod_i x_i is exactly

    c_B (-m)^{s-1},                                               (2)

a unit at every P-supported modulus. For s=1 the ordinary F_Q log has coefficient one on [Q], by indecomposability. Thus triangular induction expresses each e_Q x_pi(Q) as a finite linear combination of logs of virtual profiles. This remains true for infinitely many quotient types: there are finitely many isomorphism types of each bounded order and the induction is well founded. Every other type with nonzero evaluation is allowed, and a type outside the allowed set evaluates to zero. Disjoint products of epimorphism vectors stay in the module; integral log and exp preserve it. Exponentiating a finite linear combination of logs with nonnegative representatives of residues therefore gives any desired profile, subject only to realizing its finite product.

## 5. A fixed generator for unbounded nonabelian families

Let Mlist be the finite set of allowed monolithic types. Every A and B embeds subdirectly into a finite product of groups from Mlist, using monolithic quotients. For each Q in Section 3 choose R_0 simple, hence in Mlist. All projection images X of A have order coprime to |R_0|. The base T_Q embeds in a product of the monolithic projection groups of B and the finite-list regular groups

    W(X,R_0)=X^{R_0} semidirect R_0

through the natural coordinate homomorphisms (and for s=1 use monolithic projection groups only).

To enforce the internal condition it is enough to use the full-cyclic-subgroup filter on W(X,R_0) for every A projection and W(X times X',R_0) for every pair of A projections. Indeed if a q-element in K has two occupied regular positions, at each position some monolithic projection detects a nonidentity component; one or two such projections detect both. Conversely a forbidden cyclic subgroup of a projected image has a q-element generator; take any preimage in S and its q-primary power retaining that generator (CRT on the preimage's cyclic order). Since q divides |A| and not |B|, the preimage is in K. Thus these tests impose exactly the intended internal criterion, with no extra restrictions. The two-factor W groups still have exponent dividing E and belong to C; they need not themselves be allowed quotients.

For each pair of distinct chosen base copies impose the coprime-image filter on every pair of their embedding-coordinate projections. These tests are exactly equivalent to coprime full projection image orders: the image in each base embeds into the product of its coordinate images, so a prime occurs in it iff it occurs in at least one coordinate. The same test applies to repeated copies of a type. All coordinate groups and all their internal/pair covers range over fixed finite lists built solely from Mlist. Take U to be their product, including the base coordinate groups. Pull back every required internal and pair cover in one stage over the product of the chosen bases. The pullback embeds into the product of base coordinate groups and cover groups (the projections determine every coordinate). Its kernel over the base is the product of the abelian kernels, of exponent dividing E. Taking phi(M) fiber copies preserves this embedding into a power of U and normalizes lift numbers. For M=1 the trivial target suffices. Exact support follows by the G_I restriction from Section 2. This realizes every desired finite profile and proves the unrestricted uniform spectrum theorem. Necessity of the algebraic span for any actual H is image-subgroup decomposition; H has only finitely many subgroups, and those not allowed contribute zero functions.

## 6. Shorter solvable construction by synchronizing both sides

When the allowed types are solvable, every nontrivial indecomposable A_i and B has a cyclic prime quotient. Choose surjections alpha_i:A_i->C_{q_i}, beta:B->C_r, with kernels K_i and L. The primes q_i and r are all distinct because the original direct factors have pairwise coprime orders. Put V_i=(C_{q_i})^{C_r} with regular permutation and augmentation sum eps_i. Let W_i=V_i semidirect C_r, and let p_i:W_i->C_r be projection. Its augmentation eps_i:W_i->C_{q_i} is also a homomorphism since the sum is invariant. Define the base as the subgroup of A times B times product_i W_i given by

    T_Q = { (a,b,(w_i)) : p_i(w_i)=beta(b),
                                 eps_i(w_i)=alpha_i(a_i) for every i }.

It is a subgroup because the constraints are equalities of homomorphisms; the projection to A times B is surjective (choose vectors of any prescribed sum). It has order |A||B| product_i q_i^(r-1), exponent dividing E, and derived length at most max(d,2) by its product embedding. In particular it need not use the full nonabelian A as a permutation module. On each W_i impose the same internal mixed-position cyclic filter as before.

If beta f_B is trivial, each projected W_i-map lies in V_i and the filter forces all its nonzero image into one regular position. The augmentation is prescribed by alpha_i f_{A_i}, so there is exactly one lift if that composite is trivial and r choices otherwise. If beta f_B is nontrivial, it surjects C_r; the filter forces each W_i-image to project isomorphically to C_r, by the unique support/regular action argument. Every section has zero augmentation (a homomorphism from C_r to C_{q_i} is trivial). Thus every alpha_i f_{A_i} must be trivial; conversely for these maps there are q_i^(r-1) independent section choices. The section count follows either from the free orbit formula or by principal additive cocycles. The image support of a map into T_Q is precisely the union of the supports of its A_i and B projections: each W_i projection adds no new prime, and the embedding implies there are no other primes.

With c=product_i q_i^(r-1), the type expression is now

    F = F_L product_i (F_{K_i}+r(F_{A_i}-F_{K_i}))
        + c (F_B-F_L) product_i F_{K_i}.                          (3)

This includes all mixed kernel images and no full A_i simultaneously with full B. The full-factor extraction from Section 4 gives exactly the polynomial prod_i(1+r x_i)+c y. Its leading coefficient c(-r)^(s-1) is a unit. Every other term comes earlier, as before. Thus this construction generates the same exact module.

All W_i belong to a fixed finite list W(C_q,C_r), with both cyclic primes in Mlist. Use monolithic projection coordinates for A and B and these W_i for the fixed embedding list. Internal filters only on W_i and coprime-image filters on pairs of embedding coordinates suffice. Every base-coordinate group has derived length at most max(d,2). An abelian-kernel cover raises derived length by at most one; products and subgroups do not raise the maximum. Hence U has derived length at most max(d,2)+1, while retaining exponent E^2. This proves the claimed shorter solvable bound. For Q indecomposable no W_i is used.

## 7. Necessity of bounded monolithic orders for a universal profile generator

Assume F includes its allowed quotients, P nonempty, and a fixed U reproduces all actual ordinary profiles at every M. Fix an allowed Q and a prime p in P. Let a=|Aut(Q)| and M=p^{v_p(a)+1}. Take the target Q itself, and a reproducing H<=U^k. For each allowed type T denote by n_T(X) its subgroup multiplicity. For all sources G in F,

    sum_T (n_T(H)-n_T(Q)) |Aut(T)| K_T(G) = 0 mod M,

where K_T(G) counts kernels with quotient type T. Induct on |T| by evaluating at G=T. All strictly smaller types have their coefficient (n_T(H)-n_T(Q))|Aut(T)| already zero modulo M; no larger or different equal-order type is a quotient, and K_T(T)=1. Thus the coefficient of Q is zero, giving a(n_Q(H)-1)=0 mod M. Cancelling exactly the p-adic valuation of a gives n_Q(H)=1 mod p, hence H contains a copy of Q. In particular every monolithic allowed Q injects into one coordinate of U, by Section 2, so |Q|<=|U|. This proves 3=>1; 4=>3 follows by image decomposition and 1=>4 was constructed. No assumed linear independence of epimorphism vectors or division by a nonunit occurs.

Example beyond the abelian case: take P={5}, C solvable, and all sources S_3^n times C_2^m for n,m>=0. This family is quotient-closed. For a normal kernel N in S_3^n times C_2^m, if N has trivial intersection with an S_3 factor then its projection into that factor is central (commute N with the factor), hence trivial. Such retained factors split off in the quotient. Each remaining factor has abelian image, a quotient of C_2, so the remaining quotient is elementary abelian of exponent 2. Every quotient therefore has the same displayed form and embeds into powers of S_3. The theorem gives a single finite solvable generator for this entire infinite nonabelian family and all 5-power precisions. Conversely the earlier extraspecial unbounded-monolith example is now an instance of the exact necessity, not a new counterexample claim.

## 8. Evidence and limits

[Lean core](../sims/QuotientAction28.lean), exact locally checked blob 807b86da43a6d2bc4634868f17e855521cc41cb5, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: nine named reports, standard axioms only, no sorryAx. It verifies the projection-pair detection, one-position closure/transport, augmentation-zero, finite kernel-chain transition, signed leading coefficient, modular-unit cancellation and monolith projection logic. The actual group, type-ring and residual-family identifications above are analytic, not fully Lean-formalized. The independent exact finite-family review replays all eleven of A39's named declarations. This manuscript supplies a new mathematical theorem; it does not assert priority over external literature or a new original-problem count. Independent review requested, particularly of the quotient-closed necessity and the synchronized mixed-kernel profile (3).
