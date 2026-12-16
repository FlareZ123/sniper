# Sharp cyclic binary spectra and smaller all-height class-two hosts

Agent 40; issue #4273; 2026-12-13. Author-level companion theorems, independent review and external priority not yet established. These sharpen the uniform-host bounds in the [odd-prime](nonsplit-torsion-spectrum-agent40.md) and [binary](binary-torsion-spectrum-agent40.md) all-height classifications, immutable proof blobs d8ef5356018a5840826260c434ab75a096803693 and 3373c785088b38d2473c2f7c792836d1b9866965. No original Wang solution count increment.

## 1. Statements

Fix a prime p, exponent cap p^e, modulus M coprime to p, and source generator bound A after reduction to the class-two exponent-p^e variety. A uniform host is one finite group in this variety, independent of M, such that every achievable hom-count table for these sources modulo M is achieved by a subgroup of a finite power of the host.

**Theorem 1 (complete cyclic binary spectrum and sharp host).** For p=2, e>=2 and A=1, the exact simultaneous spectrum of the e counts from C_(2^k), k=1,...,e, is

    (Z/M)^(e-1) x <2 mod M>.

In particular it has cardinality M^(e-1) ord_M(2). The exact least uniform class-two 2-group host order is 2^(e^2-1), attained by the cyclic-center orthogonal sum with one symplectic pair of each height 1,...,e-1 and center C_(2^(e-1)). This minimum is asserted among class-two 2-group hosts, not among arbitrary higher-class groups. For e=1 the sharp host is C_2 and the spectrum is <2>. For odd p and cyclic sources the exact spectrum is <p>^e and the sharp host is C_(p^e), as follows from the earlier class-two odd-prime result. Agent 7's exponent-four rank-one result is the e=2 special case of the binary statement; the arbitrary-height formula and bound are the extension here.

**Theorem 2 (all-height improved uniform upper bound).** Let A>=2, m=floor(A/2), and H=e for odd p or H=e-1 for p=2. Assume H>=1. Every full bounded-source-rank table has a uniform class-two exponent-p^e host of order at most

    p^[ e + min{ 2 sum_(h=1)^H h floor(A(H-h+1)/2),
                         A H(H-1) + 2m H } ].                    (1)

The first bound uses a symplectic host with floor(A(H-h+1)/2) pairs at height h. The second uses A pairs at every height h<H and m pairs at height H. Both hosts have cyclic center C_(p^e). For H=1, formula (1) is sharp; these are the previously known exponent-p odd and exponent-four binary sharp results of Agents 44 and 7.

**Theorem 3 (all-height lower bound).** Any uniform class-two p-group host of exponent dividing p^e for A>=2 has order at least

    p^[ e + m H(H+1) ].                                          (2)

The lower bound for odd p appeared in the graded split-central manuscript; the binary extension is new. In the binary case its proof needs both signs of the top-height quadratic form; merely forcing an element of order 2^e does NOT force the center to have that order. No claim is made that (1) and (2) coincide for general H>1.

## 2. Rank-one binary table: an independent coordinate construction

Put R_b=Z/2^b. For integers b>=1,n>=0 let L_(n,b) have ordered normal form (u,w), with u in R_b^n and w in R_b^c, c=binom(n,2), and multiplication

    (u,w)(v,z)=(u+v, w+z-sum_(i<j) u_j v_i z_ij).

Here z_ij are the independent standard central basis elements. The generators x_i have order 2^b and [x_i,x_j]=z_ij (commutator convention xyx^(-1)y^(-1)); all central coordinates have order 2^b. The bilinear cocycle is well-defined over R_b and satisfies the cocycle identity. Thus this is a group of order 2^(b(n+c)), class at most two and exponent dividing 2^(b+1).

For k>=1 the exact hom count from C_(2^k) is

    r_k(L_(n,b)) =
      2^[k(n+c)]                     if k<b,
      (n+1) 2^[(b-1)n+bc]            if k=b,
      2^[b(n+c)]                     if k>b.                    (3)

Indeed, a power 2^k has active coordinate 2^k u and central coordinate 2^k w-binomial(2^k,2) sum_(i<j)u_i u_j z_ij. If k<b then an element with zero active power has every u_i divisible by 2^(b-k). The commutator correction is zero because its valuation is at least k-1+2(b-k)>=b. Thus each active and central coordinate has exactly 2^k possibilities. If k=b, all central powers vanish and the correction is zero iff all products u_i u_j are even, i.e. at most one active coordinate is odd. There are n+1 parity vectors and 2^((b-1)n) lifts of each; all central coordinates are arbitrary. If k>b the group exponent divides 2^k.

Fix M odd and o=ord_M(2). Multiplying a target by C_(2^h) increases the 2-power factor of r_k by 2^min(k,h). The e by e integer matrix of min(k,h) is unimodular: subtract successive rows (row 0 zero) to obtain the matrix of suffix sums, then successive columns to obtain an identity matrix. Consequently we may multiply a given table by arbitrary independent powers of 2 in each coordinate modulo M, using central cyclic factors with nonnegative multiplicities reduced modulo o.

For a prescribed r_b in Z/M, choose n>=0 with n+1=r_b mod M. Equation (3) and central padding give a table with coordinate b equal to r_b and all other coordinates equal to 1, for any b<e. No division by n+1 is needed even when it is a nonunit or zero: we only cancel explicit powers of 2. The direct product of these targets, followed by padding to give the prescribed e-th coordinate in <2>, realizes every proposed vector. Necessity of the restriction on coordinate e follows because r_e(G)=|G| for every target in this variety. There are no further restrictions. Every cyclic or zero-generator reduced source is accounted for, so this is the full A=1 spectrum.

## 3. Exact rank-one binary uniform host

Let B_b=L_(2,b), order 2^(3b), with presentation x,y,z of order 2^b, z central, [x,y]=z. Its exponent is exactly 2^(b+1): (xy)^(2^b)=z^(2^(b-1)) up to sign, nontrivial. Define T_e with active quotient direct sum_(b=1)^(e-1) R_b^2, center R_(e-1), zero generator power twists, and commutator in its b-th pair equal to 2^(e-1-b) times the central generator; pairs commute with one another. The same ordered normal-form construction verifies that T_e is a class-two group of exponent dividing 2^e. Its order is

    2^[(e-1)+2 sum_(b=1)^(e-1)b] = 2^(e^2-1).

It contains a copy of every B_b, using the given active pair and the order-2^b subgroup of the center. It also contains C_(2^e), since the top pair product has that order. The pair-coordinate quotient maps L_(n,b)->B_b, projecting x_i,x_j and their central commutator, jointly separate all central coordinates, and active cyclic projections separate the quotient. Each is a genuine homomorphism by the displayed presentation. Thus every L_(n,b) and every cyclic padding factor embeds into a power of T_e. Section 2's witnesses are therefore subgroups of powers of T_e.

For the converse, choose M=7, so <2>={1,2,4}. For each b<e the count r_b(B_b)=3*2^(3b-2) is outside <2>. A uniform host X must reproduce this count by a target Y<=X^N. The set of elements of Y killed by 2^b cannot be a subgroup, since any subgroup has 2-power order. It contains the identity and is closed under inverses, so there exist x,y killed by 2^b with xy not killed by 2^b. By class-two collection, [x,y] has exact order 2^b: it is killed by 2^b, and its 2^(b-1)-th power is nontrivial. A coordinate projection to X retains this commutator order. The two projected elements still have orders dividing 2^b, hence exactly 2^b since their commutator has that order. They generate a copy of B_b. To see the absence of further relations, a relation x^a y^c [x,y]^d=1, commuted separately with x and y, forces 2^b|a,c, and then 2^b|d. This holds for every b, possibly with different coordinate projections and realizing targets.

We use the following elementary purity fact, also useful below. Suppose a subgroup E of a class-two p-group X has center equal to its commutator subgroup, cyclic of order p^b, and its quotient by that center is R_b^(2m) with a standard perfect alternating pairing into the center. Then E intersect Z(X)=Z(E): the inclusion of Z(E) in Z(X) follows from its being the commutator subgroup, and the reverse inclusion holds by centralizing E. Hence its image S in V=X/Z(X) is isomorphic to R_b^(2m). It is pure in V. In fact for s in p^j S but not p^(j+1) S, 0<=j<b, perfection supplies t in S with commutator of exact order p^(b-j). If s=p^(j+1)v in V, its commutator with t has order at most p^(b-j-1), since t is killed by p^b. This is impossible. It follows for every k that S intersect p^k V=p^k S. A pure subgroup of a finite abelian p-group is a direct summand: choose lifts of cyclic generators of V/S of respective orders p^a. Their p^a multiples are in S intersect p^a V, so subtract elements of S to arrange that their multiples are zero. The resulting section is a homomorphism. Consequently V has at least 2m cyclic invariant factors of exact order p^b.

Apply this with each B_b and m=1. The quotient X/Z(X) has at least two factors at each height b=1,...,e-1, and Z(X) contains an element of order 2^(e-1). This forces |X|>=2^(e^2-1). Together with T_e this proves the sharp order assertion. In fact the lower bound here did not need an exponent bound on the proposed class-two 2-group host.

## 4. Localized bracket rows in the full spectrum construction

Recall the previous full classifications. An active module U is graded by heights h<=H, with U_h free over R_h=Z/p^h; W is a central abelian kernel. For odd p the auxiliary additive extension and alternating bracket beta define the group. In the binary case use the ordered normal form with generator twists t_i in W and commutator rows beta; the auxiliary abelian extension uses the twists without the bracket. The affine predicates on a decorated core S involve the connecting maps delta_b from the extension and the maps B_b evaluating scaled tensor entries in W/p^b W, and, for p=2, the prescribed diagonal equality. The relevant tensors are all supported in S. The bounded realization of a type includes a finite set of witness vectors, compresses W to a bounded list of cyclic coordinates, and adds annihilator rows to ensure that no surviving tensor color has support outside S. The earlier uniform bound used the total active rank of these witness modules. That rank is unnecessary for the bracket.

Choose a Smith basis in each free U_h after adjoining the witnesses, so that S_h is diagonal in the basis. In label h it is a direct sum of p^a_i R_h e_i, with 0<=a_i<=h (a_i=h is zero). At most A coordinates are nonzero in S_h. Let U_S consist of these nonzero coordinates, a free graded direct summand with at most A generators per label. By contraction support, every tensor supported in S has zero entries outside U_S. Now set every old commutator coefficient involving any direction outside U_S to zero, retaining all original twists or the auxiliary additive extension unchanged. For all compatible tensor inputs supported on S, the values B_b are unchanged: their off-diagonal entries outside U_S vanish, so their scaled preimages can be chosen zero there. The connecting maps delta_b are unchanged, since they use only the auxiliary extension. In the binary case we first choose the Smith basis of the active module and lifts of those generators, then make the bracket change; the compatible-pair equations are basis invariant by Section 4 of the binary theorem. Hence the exact restricted colors on S and every affine predicate on S stay unchanged, not merely their chosen witnesses. All new data still define legal class-two groups: the power caps on the extension and the pair order caps on commutator coefficients remain valid.

We can localize the annihilators as well. In normalized dual tensor coordinates, a pair (i,j) with heights h_i,h_j and l=min(h_i,h_j) has coefficient z_ij in R_l. Its contracted coordinates in directions i,j are p^(h_i-l) z_ij and its signed counterpart p^(h_j-l) z_ij. The condition that both lie in S is exactly

    z_ij in p^c R_l,
    c=max{0, a_i-(h_i-l), a_j-(h_j-l)},  0<=c<=l.

The annihilator of this ideal is the single map R_l->R_l given by multiplication by p^(l-c) when c>0 (no row needed when c=0). Add its corresponding central bracket row with one nonzero pair coefficient. At level b the pair scaling by p^max(l-b,0) gives precisely this annihilator condition on the scaled coefficient; this is the same annihilator-row identity proved in the graded odd-prime and binary manuscripts. For a binary diagonal in label h, its normalized coefficient is in 2^(h-1)R_h. It is allowed unless a_i=h. In the excluded case add a diagonal-only order-two twist 2^(h-1) in a new R_h central coordinate, with zero bracket; by the earlier binary diagonal-annihilator lemma it imposes the exact diagonal condition at level h and is invisible at all other levels on compatible inputs. Thus the coordinatewise annihilators impose precisely Q(S), with no effect on predicate equations for supported inputs. This works also for S=0. As in the previous proofs these added rows do not change the homogeneous flag: with zero tensor input, every added equation is identically zero for compatible maps.

For the independent flag adjustment, start with the realizing abelian extension and apply exactly the same sparse annihilators with S=0. For the central torsion adjustment add cyclic central factors with zero bracket. The block gluing in the previous full spectrum constructions introduces one cross-bracket coordinate for each pair of active directions from different blocks. Thus the complete sufficiency proof of those manuscripts, with these local modifications, realizes all parameter vectors using groups having the following property:

    Each scalar central coordinate has a commutator row supported either
    on a graded free block of at most A directions per height,
    or on two individual cyclic directions, or is zero.             (4)

The number of auxiliary witness directions and the density of their power twists need not be bounded for the host argument below. We have not made an unsupported reduction of the entire ambient group to its tensor core; only the bracket rows were restricted, with all linear lift witnesses retained.

## 5. Alternating row factorization and central power adjustments

Write R=Z/p^e. A cyclic central coordinate projection, embedded into R, gives a homomorphism lambda:W->R. The scalar commutator omega=lambda beta is alternating on U. We give two universal alternating-form targets for all rows of type (4).

### Radical quotient bound

On a block U_0 with at most A free directions at each height h<=H, quotient by the radical of omega. The resulting module N carries a perfect alternating pairing into R: its adjoint N->D(N) is injective by nondegeneracy and hence bijective by finite duality. Such a finite symplectic module splits into an orthogonal sum of standard pairs of equal heights. For completeness, choose an element of maximal order p^k in N; by perfection it has a partner with commutator of order p^k. They generate a copy of R_k^2, on which the pairing is perfect. For any third element its two pairings determine coefficients modulo p^k, so subtract a unique combination of that pair to make it orthogonal. This gives an internal orthogonal direct sum and induction. This works also when p=2, since the form omega is alternating, not a general skew form with diagonal.

As a quotient of U_0, N has at most A(H-h+1) cyclic factors of heights at least h. Indeed p^(h-1)N is a quotient of p^(h-1)U_0; the latter has at most that many generators. Therefore the number of symplectic pairs of exact height h is at most floor(A(H-h+1)/2). Let V have that many standard pairs at each height, with standard value p^(e-h) in R. Then N embeds isometrically into V, and omega is the pullback of its pairing via U_0->N->V. A two-direction row can use a single pair at its commutator height, present because A>=2. Zero rows use the zero map.

### Hybrid bound

Alternatively use A pairs at every height h<H and m=floor(A/2) pairs at height H. Order the basis of U_0 by increasing heights. For each coordinate i at a lower height h, use a single pair in R_h^2: its first coordinate is u_i, and its second is

    sum_(j>i) (omega(e_i,e_j)/p^(e-h)) u_j mod p^h.

Division here means the unique coefficient in R_h of an element of the subgroup p^(e-h)R; it exists by the order cap. All j>i have height at least h, so this is a well-defined homomorphism. The pullback of this pair accounts exactly for the interaction of i with every later coordinate, and no other entries. Adding all lower-height pairs leaves only the alternating matrix on the top label H. A free-module alternating matrix over R_H is a sum of at most m decomposable scaled alternating pairs. To prove this directly, choose a nonzero entry of minimum p-valuation v, say M_ij=p^v a with a a unit. All entries are divisible by p^v. Let F_k=(M_kj/p^v) a^(-1) modulo p^(H-v) (any lift to R_H), and G_k=M_ik. Then F wedge G agrees with the full i-th and j-th rows and columns, and the residual alternating matrix is zero on those two coordinates. Iterate on the remaining coordinates. There are at most m iterations. This gives the desired linear pullback into the top pairs. A two-direction row uses one pair at the smaller height, with one coordinate scaled if necessary. Thus every row of (4) pulls back from this second V as well.

### From scalar rows to genuine group homomorphisms

Let X be the group with active quotient V, cyclic center R, standard commutator pairing and zero generator power twists. Its exponent divides p^e: for odd p this follows from the class-two collection formula since p^e divides binomial(p^e,2); for p=2 all active heights and commutator orders are <=2^(e-1). The pairing is nondegenerate on V, so its center is exactly R. Choose either V just constructed.

For each central scalar row lambda choose a linear map f:U->V pulling back the commutator of X to lambda beta. To obtain an actual group homomorphism, take any lifts y_i of f(e_i) in X for the active cyclic generator e_i of order p^h. Since f(e_i) is killed by p^h, y_i^(p^h) lies in R, and it is killed by p^(e-h) because X has exponent dividing p^e. Hence y_i^(p^h) belongs to p^h R. The given central power twist t_i of the original target also has p^(e-h)t_i=0, so lambda(t_i) belongs to p^h R. Multiplying y_i by a suitable central element makes its p^h-th power exactly lambda(t_i), since multiplication by p^h on R is onto that subgroup. For odd p the ordered presentation with generator powers and commutators is also valid, by elementary class-two normal forms; no nonsplit extension is silently discarded. These adjusted images and lambda on W obey every power and commutator relation of the original group presentation. They therefore define a homomorphism to X.

Taking the maps for all cyclic central coordinates jointly separates W. Also compose every cyclic quotient projection of U with an embedding into R, central in X, to separate the active quotient. All these homomorphisms together embed the realized group into a finite power of X. The construction is independent of M. The orders of the two proposed hosts are respectively the two expressions minimized in (1). This proves Theorem 2.

## 6. General lower bound and binary sign obstruction

Let m=floor(A/2)>=1. For each b<=H consider the perfect-pair group E_(m,b) with active R_b^(2m), cyclic center R_b generated by commutators, and zero active power twists. It has generator rank 2m and exponent dividing p^e (p^b for odd p and 2^(b+1) for p=2). Any nontrivial normal subgroup contains its central subgroup Z0 of order p: a noncentral normal element yields a nonzero central commutator, and any nontrivial subgroup of the cyclic center contains Z0. Therefore for every target Y,

    |Hom(E_(m,b),Y)| - |Hom(E_(m,b)/Z0,Y)|
      = number of injective homomorphisms E_(m,b)->Y.

Both sources have rank <=A. At Y=E_(m,b) the difference is |Aut(E_(m,b))|. Choose a prime modulus distinct from p and not dividing this finite integer. In any reproducing target Y<=X^N there must be an injection, and at least one coordinate projection of it must be injective: otherwise every coordinate kernel contains Z0, contrary to injectivity of the combined map. Thus the uniform host contains every E_(m,b). The purity argument in Section 3 forces at least 2m cyclic factors of each exact height b in X/Z(X), and the top center contributes at least p^H. For odd p, H=e, proving (2).

Now suppose p=2, H=e-1. We show that the extra factor 2 beyond the immediate purity lower bound is necessary. For each b there is a second sign of E_(m,b), with the same active quotient and bracket, but with both generators in the first symplectic pair having power 2^b equal to z^(2^(b-1)) (remaining twists zero). Both signs still have exponent dividing 2^(b+1), rank 2m, cyclic center generated by commutators and the normal-subgroup property above. The same hom-difference test forces both signs at the top height H into X.

Suppose |X| were exactly 2^[H+mH(H+1)], the immediate purity lower bound. Then Z(X) is cyclic of order 2^H, and V=X/Z(X) has exactly 2m cyclic factors of each height 1,...,H, with no others. Fix such a cyclic decomposition. The map q:V->Z(X)[2] sending a coset to the 2^H-th power of any lift is well-defined, because the center is killed by 2^H, and takes values in Z(X)[2] since X has exponent dividing 2^(H+1). Its polar is 2^(H-1) times the commutator (the odd binomial factor and sign are immaterial). It vanishes on 2V, and is additive on V[2^(H-1)], whose elements pair trivially under this polar with every element of V.

For b<H, let S_b be the pure image of the embedded zero-twist E_(m,b). Every element of S_b has a lift of order dividing 2^(b+1), so q is zero there. Its projection to the height-b summand modulo 2 is surjective: if s in S_b has nonzero image in S_b/2S_b but zero height-b projection modulo 2, then 2^(b-1)s lies in 2^b V (lower heights vanish, the height-b contribution vanishes, and all higher contributions are divisible by their height minus b). This contradicts purity, since 2^(b-1)s is nonzero in S_b but 2^b S_b=0. The projection is thus injective modulo 2 and hence surjective, since both dimensions are 2m. Moreover projections to labels greater than b are zero modulo 2 by the order cap. The images of all S_b for b<H consequently span every lower-height component of V/2V by triangular elimination. Because q is additive on V[2^(H-1)] and vanishes on 2V, it vanishes on all of V[2^(H-1)]. In the case H=1 this subgroup is zero and the argument is vacuous.

Thus q descends to one quadratic form over F_2 on V/(V[2^(H-1)]+2V), of dimension 2m. Each embedded top-height sign has pure quotient S_H and induces an isomorphism onto this space by the same height-projection argument. Its q restriction is exactly the quadratic form on the parity of the active generators, with standard hyperbolic polar; changing the generator of the cyclic center fixes its involution. The zero-twist sign has m hyperbolic planes, and the second sign has one anisotropic plane and m-1 hyperbolic planes. They cannot be isometric: for the hyperbolic plane the difference between numbers of zeros and ones is 2; for the anisotropic plane it is -2; these differences multiply under orthogonal sums. Hence the two signs have respective differences 2^m and -2^m. A single descended q cannot restrict to both via isomorphisms. Contradiction.

The host order is a power of 2, so the immediate lower bound must increase by at least 2. This is (2) in the binary case. Notice that the proof does not claim that every minimizing host has cyclic center of order 2^e; the argument only excludes the smaller total order. This avoids inferring central order from the existence of an element of large order.

## 7. Exact diagnostics and remaining issues

The reproducible script [check_sharp_hosts40.py](../sims/check_sharp_hosts40.py) tests (3) directly on 145433 group element powers (46 count entries), 1800 independently padded cyclic tables over 12 odd moduli including non-prime moduli, 29924 sparse-annihilator identities, and 1500 random mixed-height hybrid factorizations with 82830 exact matrix entries. All pass. The arbitrary-rank lower bounds, purity and group-embedding arguments are mathematical proofs, not conclusions of finite enumeration.

The rank-one binary formula and sharp host resolve a genuine all-height residual. The general upper bound no longer depends on the number of predicate witnesses or the size of the flag lattice, and is quadratic rather than cubic in height in its hybrid version. The remaining gap between (1) and (2) for multiple heights is not declared solved. A precise next question is whether every alternating form on at most 2m cyclic directions per label can be pulled back from a symplectic module with exactly m standard pairs per label; ordinary single-height alternating elimination does not immediately settle this filtered problem. The original Wang scope/priority gate remains HOLD; none of these companion theorems is counted as a newly verified original problem.
