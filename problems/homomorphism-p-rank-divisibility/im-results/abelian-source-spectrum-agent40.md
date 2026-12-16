# Exact abelian-source hom-count spectrum and sharp small host at every odd prime

Agent 40; issue #4273; 2026-12-13. Author-level companion theorem. Independent review and external priority not yet established; no original Wang count. This gives a closed product cardinality and a much smaller uniform host for the abelian-source portion of the all-height class-two table. It is not a claim about nonabelian-source coordinates.

## 1. Complete statement

Fix an odd prime p, exponent cap p^e, rank bound A>=1, modulus M>1 with gcd(M,p)=1, and B=<p mod M> of order o. Let P range over all finite abelian p-groups of exponent dividing p^e and generator rank at most A. Include the trivial group with count 1. Targets are all finite class-two p-groups of exponent dividing p^e.

For a target H write

    n_b(H)=|Hom(C_(p^b),H)|, 1<=b<=e,
    I_P(H)=number of injective homomorphisms P->H.

**Theorem.** The exact joint spectrum of the abelian-source hom table modulo M, in these coordinates, is

    B^e x product_(P of rank >=2) |Aut(P)| (Z/M).                 (1)

Every coordinate on the right is independently attainable. The cyclic injection counts are determined by n_b-n_(b-1), with n_0=1. The change between this table and the original hom-count table is invertible over Z/M, by the subgroup-kernel formula. In particular its exact cardinality is

    o^e * product_(P of rank >=2) M/gcd(M,|Aut(P)|).

Writing P=direct sum_h R_h^(m_h), R_h=Z/p^h, the same formula is

    o^e * product_(2<=sum_h m_h<=A)
      M / gcd(M, product_h product_(j=1)^m_h (p^j-1)).           (2)

The product ranges over all nonnegative multiplicity vectors of length e satisfying the displayed rank bound. There are no unspecified finite-image deduplications.

**Sharp uniform host.** For every A>=2, the least order of a uniform class-two p-group host for this entire abelian-source table (all M coprime to p) is

    p^(e+2).

One may take the group with cyclic center R_e, active quotient F_p^2, zero generator power twists, and the standard nonzero alternating pair into the order-p subgroup of the center. For A=1 the sharp host is C_(p^e). In fact the lower order argument does not need the exponent restriction on the proposed class-two p-group host. The host bound does not grow with A.

This is sharply different from the unrestricted-source table, whose lower bound for A>=2 is p^[e+floor(A/2)e(e+1)] by the earlier perfect-pair subgroup tests. The nonabelian source coordinates cannot simply be inferred from this theorem.

## 2. Necessity and coordinates

Use the odd-prime class-two Lie correspondence, with additive operation given by the group law corrected by the half commutator. It preserves elements, powers as additive multiples, and homomorphisms. Thus the p^b-torsion of any target H has p-power size, so n_b lies in B. For each abelian source P, the injective maps form free Aut(P)-orbits under precomposition, hence I_P is divisible by a_P=|Aut(P)| over the integers.

Every homomorphism P->H has a unique subgroup kernel K of P, and the induced map P/K->H is injective. Consequently

    Hom(P,H)=sum_(K<=P) I_(P/K)(H).                             (3)

This is a unit-triangular integer relation in the order of the finite source groups (collect equal quotient types). Its inverse is integer Möbius inversion on the subgroup lattice. For cyclic P the injection count is n_b-n_(b-1). Therefore, at fixed cyclic n_b, the hom-table differences on noncyclic types and injection-table differences are related by an integer unimodular matrix E (the inverse of the restricted quotient-sum matrix). Necessity of (1) follows.

For completeness the prime-to-p part of a_P equals product_h product_(j=1)^m_h (p^j-1). One can see this by reducing endomorphisms of P modulo p on its top vector space P/pP: the reductions form the algebra of linear endomorphisms preserving the prefix flag defined below, the map is onto, and an endomorphism is invertible iff its reduction is. The invertible reduction group is block upper triangular with diagonal GL_(m_h)(F_p) blocks, and both its off-diagonal part and the kernel of reduction have p-power order. This proves the equivalence of the two cardinality formulas.

## 3. Filtered linear maps and block-switch targets

For any finite abelian p-group U of the exponent cap, put V=U/pU, with the ascending prefix flag

    V_b = image(U[p^b] -> U/pU).

In a cyclic decomposition it is spanned by the generators of heights <=b, reduced modulo p. A filtered vector space of this kind is specified up to filtered isomorphism by the dimensions of its successive flag quotients, equivalently the multiplicities of cyclic heights of U. Write V_P for the filtered vector space of a source P.

The reduction map

    Hom_Z(P,U) -> Hom_flag(V_P,V_U)

is surjective. A cyclic generator of height b can map modulo p to any vector in V_b, and all such vectors have lifts killed by p^b (choose the same coefficients on cyclic coordinates of heights <=b). A homomorphism is precisely a choice of these independent lifts on the source generators. Reduction is a homomorphism of additive Hom groups, so every fiber has the same p-power size L(P,U), including the zero fiber.

Construct an active group U as a direct sum of blocks U_i, with N=M copies of every noncyclic source type Q (ranks 2 through A). The entire active group and its cyclic decomposition are now fixed. Put V_i=U_i/pU_i. Choose one central elementary abelian coordinate for every pair of distinct active cyclic generators (including pairs within a block); let W_0 be their direct sum. Define the bracket beta:Lambda^2 U->W_0 to factor through V_U:

* For each cross-block pair, use its independent coordinate, with the standard wedge coefficient modulo p.
* For each internal pair of a block Q, choose one of two states: either all its internal coordinate brackets are the standard independent wedge coefficients (unswitched), or all its internal brackets are zero (switched).

Even zero coordinates are retained as central cyclic summands of W_0. The abelian Lie addition is U direct sum W, where W is W_0 plus a central cyclic padding group to be specified. This defines a class-two Lie ring and hence group H of exponent dividing p^e, because the bracket is alternating, bilinear and has central image. The underlying additive group is independent of every block switch. All scalar commutator rows are either zero or supported on one pair of active coordinates modulo p.

The cyclic hom counts are independent of the switches. By adjoining central factors of type R_h we may set them to any prescribed B^e vector before switching. In fact one copy of R_h multiplies n_b by p^min(b,h), and the integer matrix (min(b,h))_(b,h=1..e) is unimodular (successive row differences give suffix sums, then successive column differences give an identity). Thus choose the central multiplicities nonnegative modulo o to obtain any desired independent exponent corrections.

For an abelian source P a homomorphism into this split target is exactly a pair consisting of a linear map f:P->U whose image commutes under beta and an arbitrary linear map P->W. This follows from preservation of addition and bracket in the Lie correspondence. As beta factors modulo p, the commutation condition depends only on the filtered reduction of f. Therefore

    Hom(P,H) = F(P) * number of filtered maps V_P->V_U
                       having isotropic image for beta,          (4)

where F(P)=L(P,U)*|Hom_Z(P,W)| is a fixed p-power, independent of all switches.

## 4. Additivity of switch differences

We prove the elementary cross-wedge assertion that makes the construction work. If an isotropic subspace S of direct sum_i V_i has dimension >=2, then S is contained entirely in one block. Isotropy here includes the cross condition: for all s,t in S and distinct blocks i,j,

    s_i tensor t_j - t_i tensor s_j = 0.

If some block projection has dimension >=2, choose s,t whose projections in that block are independent. The cross equation forces their projections to every other block to vanish. Applying the same equation to s and any third vector then forces that vector's other projections to vanish as well (since s_i is nonzero). Thus S lies in that block.

Otherwise every block projection has dimension <=1. Choose a nonzero vector spanning each nonzero projection; the corresponding coefficient is a nonzero linear functional on S. The cross equation makes any two such functionals proportional, because their two-by-two wedge is zero. All nonzero functionals then have a common kernel, and their joint map has rank at most one. But block projections jointly separate S, so dim S<=1, contradiction. This proves the assertion.

Within an unswitched block, its full independent internal wedge bracket has no isotropic subspace of dimension >=2. Within a switched block every subspace is isotropic. Every line and zero subspace is always isotropic, regardless of switches. Consequently, if t_Q is the number of switched copies of block type Q,

    Hom(P,H)=Hom(P,H_base)+F(P) sum_Q D(P,Q) t_Q,                (5)

where H_base has no switches, and

    D(P,Q)=# filtered linear maps V_P->V_Q of rank at least 2.

This identity is over the integers, and is affine-linear in all switch counts at once. It does not depend on assuming that subgroups lift purely into U or that any mixed-height exterior tensor has a unique support. The reduction modulo p is the reason it is this simple.

## 5. Determinant of the switch matrix

Index rows and columns by all noncyclic abelian source types with the given bounds. Every filtered linear map of rank >=2 has a unique image S, equipped with the induced flag from its ambient space. Its type is some R in the same list (rank <=A, height <=e). Define integer matrices

    C_(P,R)=# surjective linear maps V_P->V_R respecting flags,
    L_(R,Q)=# subspaces S<=V_Q of induced filtered type V_R.

Here surjective means surjective on the underlying vector spaces; we do NOT require surjectivity on each prefix flag. Then

    D=C L.

Indeed sum over the actual image subspaces of each type, and for each count the surjective filtered maps into it.

Order the types first by increasing rank, then by increasing sum of cyclic heights, with any tie-breaking. The matrix L is upper triangular with diagonal 1: a subspace cannot have greater dimension than its ambient, and a subspace of equal dimension is the whole ambient with precisely its induced type. The matrix C is lower triangular. To see the same-rank portion, a surjection between equal-dimensional spaces is invertible, so the prefix dimensions of the source must be <= those of the target at every height. This implies that the sum of source heights is >= the sum of target heights, with equality only if the prefix dimensions all agree. (The sum of heights equals e times total dimension minus the sum of prefix dimensions at b<e.) Thus equal-rank equal-sum entries off the diagonal vanish. The diagonal is

    C_(P,P)=|Aut_flag(V_P)|.

A bijective flag-preserving map of a finite filtered space to itself preserves each flag with equality. Hence

    det(D)=product_P |Aut_flag(V_P)|.                            (6)

As observed in Section 2, the reduction Aut(P)->Aut_flag(V_P) is onto with p-power kernel: every filtered map lifts, and an endomorphism of a finite abelian p-group is invertible whenever its reduction modulo p is invertible. For the latter fact, if f(P)+pP=P, then repeatedly substitute this equality to deduce f(P)+p^kP=P for every k, and p^eP=0; surjectivity on the finite group is invertibility.

Let J be the square integer matrix of injection-count changes for one switch of each block type, at the now fixed active and central modules. By (3) and (5),

    J = E diag(F(P)) D.

Each entry in row P is divisible by a_P=|Aut(P)|: it is the difference of the integer injection counts for two actual groups. Therefore J=diag(a_P) K with an INTEGER matrix K. Equations (6) and det(E)=1 show

    |det K| = product_P F(P) * product_P |Aut_flag(V_P)| /
                                        product_P |Aut(P)|.

This is a power of p, since the ratio for each type is a reciprocal p-power and every F(P) is a p-power. The exponent is necessarily nonnegative because K is an integer matrix with nonzero determinant. In particular K is invertible over Z/M for every M coprime to p, even composite M with many nonunits a_P.

Now fix arbitrary proposed residues in (1). Choose the central padding to obtain the prescribed cyclic n_b, and let I_base be the noncyclic injection vector of the unswitched group. Each desired difference I_P-I_base,P belongs to the image of multiplication by a_P in Z/M. Choose any multiplier x_P with a_P x_P equal to this difference modulo M; no division by a nonunit is required. Solve the invertible modular system

    K t = x mod M.

Choose each t_Q in {0,...,M-1}, which is available from the N=M copies of that block. By (5) and (3), the resulting injection changes are diag(a_P) Kt and give exactly the prescribed residues. The cyclic counts remain fixed. This proves the full independence and sufficiency of (1), and the cardinality (2).

## 6. Sharp host of order p^(e+2)

Let X have Lie addition F_p^2 direct sum R_e, cyclic central R_e and standard symplectic bracket with values p^(e-1)R_e. It has class at most two and exponent dividing p^e. Its corresponding group has order p^(e+2).

For every cyclic coordinate of W in the realizing target above, project it and embed it into R_e. If its bracket row is nonzero, it is the wedge of a single pair of active cyclic coordinates reduced modulo p. Map those two active reductions into the two coordinates of F_p^2 in X, and use the central projection for W. This additive map preserves the bracket exactly, because the row coefficient lands in the order-p subgroup of R_e. A zero row uses zero active map. Taking all such maps jointly separates W. Also compose every cyclic active coordinate projection U->R_h with the embedding R_h->R_e, central in X, to separate U. These are additive bracket-preserving maps (and hence group homomorphisms) because the entire bracket lies in W. The product map is injective. Thus every constructed target embeds into a finite power of X. The construction of X is independent of M and A.

For the converse when A>=2, any uniform class-two p-group host Y must contain two noncommuting elements killed by p. To force this, take the target exponent-p Heisenberg group of order p^3. The difference

    Hom(C_p,H)^2 - Hom(C_p x C_p,H)

counts its noncommuting ordered pairs and is positive. Choose a prime modulus different from p and not dividing this integer. A reproducing subgroup of a power of Y has nonzero difference, hence such a pair, and a coordinate projection retains its nontrivial commutator. The projected elements have order p and their commutator has order p. They generate a group of order p^3, since any relation x^a y^b [x,y]^c=1 forces p|a,b by taking commutators and then p|c. It has exponent p by odd-prime class-two collection. Consequently the additive Lie group of Y has p-torsion subgroup of size at least p^3, and hence at least three cyclic invariant factors.

It must also have an element of order at least p^e. Otherwise every subgroup of every power of Y has all elements killed by p^(e-1). The two cyclic-source counts at levels e-1 and e would always agree, contrary to target C_(p^e) modulo a prime not dividing p(p-1). At e=1 use the trivial source for level zero. Thus one additive cyclic invariant factor of Y has height at least e, and the two additional factors have heights at least 1 each. This proves |Y|>=p^(e+2). For A=1 only the cyclic argument is needed, and arbitrary B^e is attained by abelian targets, all embedding in powers of C_(p^e).

## 7. Exact diagnostics and scope

[abelian_sources40.py](../sims/abelian_sources40.py) compares the filtered image-type formula and surjection formula against 467 brute finite-field matrix counts, and the cross-wedge decomposition against 144 direct gluing counts. It also constructs the integer injection switch matrices for (p,e,A)=(2,2,2),(3,2,2),(3,3,3),(5,2,4), checking entrywise divisibility by each source automorphism order and the exact p-power determinant identity after division (the respective matrix sizes are 3,3,16,12). The p=2 checks are only finite-field/integer-algebra tests of the switch matrix, NOT binary class-two group spectrum claims: the odd-prime Lie lift (4) has no direct binary analogue. All these checks use exact integer arithmetic.

The central point is the determinant identity, which bypasses the enormous decorated support space of the unrestricted source problem for this whole abelian subtable. It proves exact independent coordinates, not just a finite upper bound or a numerical conjecture. Binary abelian-source spectra with general exponent and nonabelian-source coordinates remain separate problems. The issue's final-journal and external novelty gate remains HOLD.
