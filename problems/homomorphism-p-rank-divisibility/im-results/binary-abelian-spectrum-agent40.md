# Exact abelian-source spectra at every binary exponent and a rank-independent sharp host

Agent 40; issue #4273; 2026-12-13. Author-level companion theorem, independent review and external priority not yet established. Complements [the odd-prime abelian-source theorem](abelian-source-spectrum-agent40.md) and [the sharp cyclic binary theorem](sharp-class-two-hosts-agent40.md). No original Wang count.

## 1. Statement

Fix e>=2, A>=1, odd M>1, and B=<2 mod M> of order o. The sources are all finite abelian 2-groups P of exponent dividing 2^e and generator rank at most A. The targets are all finite class-two 2-groups of exponent dividing 2^e. Write n_b=|Hom(C_(2^b),H)| and I_P=|Inj(P,H)|.

**Theorem.** The exact joint spectrum in the coordinates n_1,...,n_e and I_P for noncyclic P is the independent product

    (Z/M)^(e-1) x B x product_(P noncyclic) |Aut(P)|(Z/M).       (1)

Its cardinality is

    M^(e-1) o *
    product_(2<=sum_h m_h<=A)
      M/gcd(M, product_h product_(j=1)^m_h (2^j-1)),             (2)

where P is the direct sum of m_h cyclic factors of order 2^h. There is no additional congruence between cyclic and noncyclic injection coordinates. The original hom table is in bijection with (1), by integer subgroup-kernel inversion.

The sharp uniform class-two 2-group host order for this whole abelian-source family, for every A>=1, is 2^(e^2-1). A single host T_e from the cyclic theorem works, independently of A and M: cyclic center R_(e-1)=Z/2^(e-1), with one standard commutator pair of each active height 1,...,e-1, all generator power twists zero. At e=1 the target class is elementary abelian, the spectrum is <2>, and the sharp host C_2. The odd-prime result instead has independent cyclic coordinates B^e and sharp host p^(e+2) when A>=2.

The new issue beyond exponent four is that a high-commutator cyclic-count gadget has a potentially nonabelian even-active subgroup. Its commuting-lift count need not be a 2-power. We give an exact finite-alphabet congruence ensuring this count is a unit modulo EVERY prime factor of M, while power twists independently adjust the desired cyclic count. This avoids an invalid assumption that even-active lifts always commute.

## 2. Necessity and finite block construction

For any group, I_P is divisible by a_P=|Aut(P)| by free precomposition. Every element of the target is killed by 2^e, hence n_e=|H| is a 2-power. All other n_b lie in Z/M with no stated necessity. The identity

    |Hom(P,H)|=sum_(K<=P) |Inj(P/K,H)|

holds exactly over the integers and is unit-triangular on the finite source list ordered by size. For cyclic sources I_(C_(2^b))=n_b-n_(b-1), n_0=1. The odd part of a_P equals product_h product_(j=1)^m_h (2^j-1), by reduction of automorphisms to the flag on P/2P, as proved in the odd-prime abelian manuscript. These observations give necessity and (2) if sufficiency is proved.

We use the ordered normal-form groups of the binary full-spectrum manuscript. An active cyclic direction of order 2^h in the central quotient U has lift x_i with central power relation x_i^(2^h)=t_i; its commutator with x_j is a prescribed central beta_ij killed by 2^min(h_i,h_j). Independent central rows are cyclic of specified order. All active heights <=e-1 and every twist killed by 2^(e-h_i). Ordered words and central elements give a class-two group of exponent dividing 2^e, with these exactly the power and commutator relations: use collection, or the product on U x W whose central coordinates add the cyclic carries of t_i and the bilinear commutator cocycle. This gives existence, normal-form uniqueness, and every assignment satisfying the presentation defines a homomorphism.

Construct the following fixed active blocks and fixed central group W, retaining central coordinates even when their specified bracket or twist is zero. Different central rows listed below are always independent cyclic summands of W.

1. For each noncyclic abelian type Q of rank <=A and exponent cap 2^e, use M copies of a main block with one active generator per cyclic factor of Q. A generator of effective height h<e has active height h and twist zero. A generator of effective height e has active height e-1 and its own fixed independent order-two twist in a central C_2. Thus the auxiliary abelian group (all commutators set zero) has corresponding cyclic factors of order 2^h for these generators. Inside each main block include one independent central C_2 bracket row per pair. In the unswitched state the row is the usual mod-2 pair bracket. In the switched state all internal brackets are zero.
2. Use M single-direction toggle blocks, of active height 1, each with its own central C_2 power-twist row. Their unswitched generator has square equal to that central generator; switched generator has square 1. This changes neither U nor W.
3. For each b=2,...,e-1 use one cyclic-count gadget G_b, with n_b^* active directions of height b (the star distinguishes this dimension from the hom count n_b). Include one independent central R_b bracket row per internal pair, with the full standard commutator of order 2^b, and one independent central R_b twist row per direction. Each twist is either zero or the involution of its own twist row, and exactly k_b of the n_b^* twists are zero. Choose n_b^*>=M-1, n_b^* positive, and
       n_b^* = 1 mod lcm_(q prime divisor M)(q-1).
   The integer k_b can be chosen freely from 0 to n_b^*. Gadget twists and internal brackets are held fixed while main and toggle blocks are switched.
4. Between every two distinct blocks and every pair of active directions from those blocks, include a fresh central C_2 row with independent mod-2 cross commutator. Add arbitrary central cyclic padding factors of heights 1,...,e, with zero brackets and twists.

Every listed row satisfies the order caps. In particular even the highest gadget twists have order two, and generator heights are at most e-1. Thus all choices define actual targets in the variety. The central size and active size do not depend on the switches or on which gadget twists are chosen zero.

## 3. Cyclic counts above level one are independently preset

For an element with active coordinate u killed by 2^a, the obstruction to a lift killed by 2^a, modulo 2^a W, is the sum of its auxiliary abelian power twists and the ordered commutator correction binom(2^a,2) times pairwise coordinate products. If soluble, the number of central lifts is |W[2^a]|, since the equation in the central coordinate is affine linear.

Consider a high gadget G_b. When a<b, its active coordinates are divisible by 2^(b-a), hence even. Pair products are divisible by 4, so the commutator correction belongs to 2^a W. Each twist lies in 2^(b-1)R_b, hence also in 2^a W; its contribution is soluble. When a>b, both the power twists and commutator correction vanish because the exponent of the gadget divides 2^(b+1). At a=b, reduction modulo 2^b W is the whole internal central R_b rows. The bracket correction vanishes precisely when at most one active direction is odd; and each odd direction must have zero twist. Consequently exactly k_b+1 parity vectors are permitted, each with 2^((b-1)n_b^*) lifts in the active gadget.

The cross-block and main-block commutator rows have order two, and thus their power correction vanishes at every level a>=2. Toggle twists are invisible at a>=2. Fixed main top twists are auxiliary abelian equations, with a 2-power number of choices. It follows that before central padding, at each 2<=a<e the cyclic count is a 2-power times k_a+1, and at a=e is a 2-power; all are independent of main/toggle switches. The power multipliers do not depend on the k_b: at lower levels every gadget twist contribution is soluble, at its own level the displayed k_b+1 is the only factor, and at higher levels every twist is invisible.

Given desired residues n_a for 2<=a<e, select k_a in [0,M-1] with k_a+1 congruent to n_a modulo M. This is feasible because n_a^*>=M-1. Multiplying by an abelian central C_(2^h) changes each count at level a by the factor 2^min(a,h). The matrix min(a,h) for 1<=a,h<=e has determinant one (successive row and column differences). Hence choose nonnegative padding multiplicities modulo o so that all preset powers of two at levels 2,...,e-1 are canceled modulo M, and the level e count is the prescribed member of B. The correction at level one can be arbitrary, since that coordinate will be solved by switches below. No division by a nonunit k_a+1 is used.

## 4. Constant unit lift factors for switch differences

Put V=U/2U, decomposed into the displayed blocks. For an abelian source P with cyclic generators of heights a_i, its field space V_P=P/2P has the ascending prefix flag spanned by generators of height <=a. On each main block use its effective height flag (not the active height flag for its height-e directions). A source generator's parity in a main block can be any vector in the effective prefix flag at its own height, provided the binary commutator power obstructions are satisfied. To see the auxiliary abelian part exactly, form the abelian normal-form group with the same main generator twists, but no commutators; all main top twists occupy independent C_2 rows, so its cyclic lift directions have their effective orders. Reduction of elements killed by 2^a onto the indicated parity flag is onto and has fibers of equal 2-power size. Equivalently, counting active coordinates first, the torsion and twist equations on main coordinates are linear, and all permitted parities have the same number of choices. For toggle blocks use their zero-twist auxiliary model, so parity one is possible at every source height. In the actual model, a nonzero toggle twist adds the single prohibition of parity one at source height one and nothing else.

Fix a field map V_P->V with its image contained in one main or toggle block. Thus all active coordinates in every high gadget are even. For each generator of height a_i and gadget of height b, its active value must lie in

    2^max(1,b-a_i) R_b.

The power corrections in every gadget internal commutator row are soluble: the product of two even active coordinates has a factor 4, and binom(2^a_i,2) has a factor 2^(a_i-1). If a_i<=b, the result belongs to 2^a_i R_b; if a_i>b it vanishes. The twist contribution is soluble for a_i<b because its value lies in 2^(b-1)R_b, for a_i=b because the active coordinate is even, and for a_i>b because the twist coefficient is even. This proves solubility for every such tuple, independent of which twists were selected zero.

However, images of distinct source generators in a high gadget must commute, and even active values need not automatically commute when b>=3. Count them as follows. In each active direction the tuple of values on the r source generators is a row in the finite alphabet

    D_(P,b) = product_(i=1)^r 2^max(1,b-a_i) R_b.

This alphabet has 2-power size. Two rows v,w are compatible if all their two-column determinants v_i w_j-v_j w_i vanish modulo 2^b. All rows are self-compatible. Since every internal pair has its own full-order bracket row, an assignment on the entire gadget satisfies all commutation requirements iff its n_b^* rows are pairwise compatible. Let C_(P,b)(n) be the number of length-n compatible words in this finite alphabet.

**Finite-alphabet lemma.** For any finite alphabet with a reflexive symmetric compatibility relation and any positive n, the number C(n) of compatible words is an integer linear combination of j^n for 0<=j<=|D|, with coefficients independent of n. Indeed partition words by their exact support S, which must be a compatible subset. The number using every letter of S is sum_(T<=S) (-1)^(|S|-|T|)|T|^n. Summing over the compatible subsets proves the assertion. If q is prime and n=1 mod(q-1), then j^n=j mod q for every integer j, including j divisible by q, because n>0. Hence C(n)=C(1)=|D| mod q. In our case |D| is a power of two, so C_(P,b)(n_b^*) is nonzero modulo every odd prime divisor q of M. It is therefore a unit in Z/M, although it need not be an integer power of two. This is why the gadget dimension was chosen independently of k_b, and why divisible order-two twists rather than deleting directions were essential.

For any fixed permitted field map supported in one main or toggle block, all cross commutators vanish, since at most one block has nonzero reduction and cross rows have order two. All main commutations and the order-one quadratic power tests depend only on the specified parity map. If those tests hold, the number of actual lifts is

    F(P)=2^lambda(P) * product_(b=2)^(e-1) C_(P,b)(n_b^*),        (3)

where the 2-power counts all permitted active main/toggle lifts and the independently soluble central power equations (each such equation has |W[2^a_i]| solutions). This factor is independent of the selected main/toggle block, of the field map into it, and of its switch state, because the auxiliary abelian fiber sizes on the fixed ambient modules are constant. All additional switch restrictions are purely parity conditions, not changes to the lift fibers. By the lemma, F(P) is a unit modulo M. The statement includes the cyclic source C_2. For e=2 the empty gadget product is one.

## 5. Exact switch difference matrix

The cross-wedge assertion of the odd-prime abelian manuscript works over F_2 unchanged: an isotropic field image of dimension at least two with all cross wedges zero is contained in exactly one block. Indeed if a projection has two independent vectors, the cross equations force their other projections, then all other projections of the image, to vanish. If all projections have rank <=1, their coefficient linear functionals are proportional by the cross equations, so the joint image has rank <=1. Consequently a map of rank>=2 whose admissibility changes under a main switch must have its whole field image in that block. In an unswitched main block the independent pair commutators forbid rank>=2. In a switched main block every filtered field map is permitted: its order-two source generators map into effective-height-one directions, internal pair power obstructions are now zero, and cross obstructions vanish. Every such map contributes exactly F(P) lifts by (3). A rank>=2 map in a high gadget cannot be changed by switches, and a rank>=2 map in a toggle block is impossible.

For a rank-one field map, the switch of an internal mod-2 commutator does not change commutation. It may change a power obstruction only for a generator of order two. If some order-two generator has nonzero reduction, the common field line must lie in the effective-height-one subspace (since all higher effective directions, and all high gadget directions, have parity zero at order two). Its support cannot meet two blocks: their independent cross row would give a nonzero square correction for that element, in a central C_2 where squares of central lifts vanish. Thus an affected rank-one map has its whole image line inside the switched block.

For a main block of type Q, let m_1(Q) be its number of effective-height-one directions. Before switching, the square correction on their parity vectors vanishes exactly for vectors of weight at most one (the independent internal C_2 pair rows); after switching it always vanishes. The number of newly allowed nonzero lines is

    ell_Q = 2^m_1(Q)-1-m_1(Q).

A line of effective height one accepts the parity of all source generators. The number of maps onto that line with some order-two source generator nonzero is

    d_0(P) = 2^r(P)-2^(r(P)-m_1(P)).

Every such newly allowed map has F(P) lifts, by (3). A single toggle switch admits exactly one such line, and no rank>=2 map. Rank-one maps with no order-two generator nonzero are unaffected by any switch, regardless of high gadget commutations. Maps of zero field rank are also unaffected. These observations cover all ways a switch can change a homomorphism, and show that the changes are additive over all chosen switches, even though the full target is not a direct product.

Let D(P,Q) be the number of filtered field maps V_P->V_Q of rank>=2, where the flags use the effective heights of Q. At fixed cyclic-count gadgets and padding, the hom-count changes for one toggle switch and one main Q switch respectively are

    Delta_0 Hom(P)=F(P) d_0(P),
    Delta_Q Hom(P)=F(P) [D(P,Q)+ell_Q d_0(P)].                   (4)

In particular for P=C_2, d_0=1 and D=0. For every other cyclic source both d_0 and D are zero. Formula (4) is an exact integer count with F(P) fixed; no assumption that the unrestricted field reduction of high gadget maps is linear is needed, since all changed maps have their reductions supported in one main or toggle block.

## 6. Integral determinant and independent residues

Index variable rows by C_2 and all noncyclic source types within bounds, and columns by the toggle type and the corresponding main types. Divide each hom-difference row by its common factor F(P) over the integers, and subtract ell_Q times the toggle column from each main column. The C_2 row becomes (1,0,...,0), and the main square submatrix is D(P,Q). As in the odd-prime abelian theorem, D factors as C L through the unique induced filtered image type of dimension>=2. L counts subspaces of each induced type and is upper triangular with diagonal one in increasing rank. C counts underlying surjective filtered maps and is lower triangular when equal ranks are ordered by increasing sum of cyclic heights; its diagonal is |Aut_flag(V_P)|. Therefore

    |det(Delta Hom)| = product_(variable P) F(P) *
                     product_(noncyclic P) |Aut_flag(V_P)|.     (5)

The other cyclic coordinates n_2,...,n_e are unchanged. Passing from hom differences to injection differences by the subgroup-kernel formula is a unit-triangular integer transformation on precisely these variable rows (the fixed cyclic rows have zero differences). Let J be the resulting integer switch matrix. Its C_2 automorphism divisor is one; each other row P is divisible by a_P=|Aut(P)|, as every column is the difference of two actual injection counts. Write J=diag(a_P) K with K integral. By (5) and the p-power automorphism-reduction kernels,

    |det K| = product_(variable P) F(P) *
                product_(noncyclic P) |Aut_flag(V_P)|/a_P.

The quotient in each factor has denominator a power of two only. Since every F(P) is a unit modulo odd M, the displayed determinant is nonzero modulo every prime divisor of M. More explicitly, multiply by that power-of-two denominator, which is invertible modulo M, to obtain an integer product of units. Thus K is invertible over Z/M. This is stronger than invertibility over each field separately, and does not divide by an even or odd nonunit automorphism order.

Start from the fully unswitched model with n_2,...,n_e set as in Section 3. For each variable row P, choose a residue x_P with a_P x_P equal to the difference between the prescribed and baseline injection count. Such x_P exists by necessity for P noncyclic; for P=C_2 its desired injection count is n_1-1 and a_P=1. Solve Kt=x modulo M, and choose each t coordinate in [0,M-1], available from M copies of its block type. By (4), switching exactly those numbers of copies realizes every desired variable residue simultaneously. All fixed cyclic residues stay unchanged. This proves the independent product (1).

## 7. Sharp host and all-height scope

The constructed groups embed into powers of the same host T_e as for cyclic sources. Each cyclic central row can be separated by a homomorphism into one of the following subgroups of T_e:

* A main or cross pair bracket row is a single order-two commutator, with every power twist zero in that row. Map the two active generators to the order-two generators of the standard B_1=D_8 subgroup, its central generator to their commutator, and all other active and central generators to 1. The order and power caps hold even for higher active heights.
* A high gadget internal pair row of height b is a single order-2^b commutator with zero twists in that row. Use the standard pair subgroup B_b, with its active generators of order 2^b. Map the other generators to 1.
* A gadget twist row R_b has at most one active generator involved and zero bracket. If its twist is the involution of R_b, use C_(2^(b+1)) with generator g, send its central generator to g^2 and the active generator to g. Then the required 2^b-th power relation is exactly g^(2^b). If its twist is zero, send the active generator to 1 and embed the cyclic center. The analogous main top twist row C_2 uses C_(2^e); a toggle row uses C_4 or C_2.
* Any central padding or other zero row is separated by the corresponding cyclic subgroup of T_e.

All these maps respect the full normal-form presentations, so they are genuine homomorphisms rather than merely linear maps on U. Every central coordinate is separated. Also compose every cyclic active projection H->U->R_h with the embedding of R_h in a cyclic subgroup of T_e. These quotient maps jointly separate U. The product of all maps is injective. The host contains B_b at every b<e and C_(2^e), as proved in the sharp cyclic manuscript. Hence |T_e|=2^(e^2-1) suffices for every A, M. Its lower bound among class-two 2-group hosts already follows from the cyclic subtable (forcing B_b at each height and using purity in the central quotient), so it is sharp here too. This argument includes e=2, where T_2=D_8.

The proof is analytic at all heights and all ranks; it is not an extrapolation from exponent-four tests. It establishes closed product cardinalities and sharp host orders for the complete abelian-source subtable at every prime, but not the nonabelian-source coordinates. The latter have the earlier finite-image classification and separate host bounds. Independent review, external priority, and the original Wang final-journal gate remain open.
