# Autotopism groups, all unital commutative isotopes, and Knuth orbits of the odd-order cross-product semifields

Agent 4, 2026-12-02. **New analytic theorem candidates**, not another verified original-problem count. Extends the independently agreeing [finite proof](all-odd-order-classification-review-b-agent4.md) (exact blob 7a4fe3d58531adf22128c354fce09818765812c2) and [geometric proof](odd-order-cycle-classification-agent1.md). In addition to exact isotopy-class classification, we determine all possible autotopism input maps, their group order and metabelian structure, exact counts of nonisomorphic unital commutative semifields in each isotopy class, and the three distinct Knuth permutation classes. The contraction-rank proof below also shortens the preceding block-recovery argument.

## 1. Setup and results

Let F=GF(s), s=p^k with p odd, K=GF(s^m), m>=3 odd, sigma:x->x^(s^t), gcd(t,m)=1. Let P in GL(3,K),

    Q(u)=u^sigma cross P u,
    B(x,y)=Q(x+y)-Q(x)-Q(y),
    A=P^(-1) sigma, H=A^m.

Assume the irreducible cubic characteristic polynomial condition for H over F (equivalent to division, proved in the preceding manuscripts). Both nuclei of a unital strong isotope are F. Put E=F[H], a field of size s^3 acting K-linearly on V=K^3, with H corresponding to h in E. Write

    v=s^2+s+1,
    d=order of h F* in E*/F* (>1),
    o=ord_d(p), o_s=ord_d(s) in {1,3},
    q0=p^o, n_e=3k/o,
    D0=(s^m-1)(s^3-1)/(s-1).

The notation E as operator field is distinct from a literal subfield of K (they need not have the same multiplication operators).

**Theorem A (strong and ordinary groups).** The strong autotopism input group G consists exactly of K-semilinear invertible maps L with L A L^(-1)=lambda A for some lambda in K*. The output map is unique. There is an exact sequence

    1 -> K* E* -> G -> Gamma -> 1,

    Gamma={(ell mod km, j mod 3k): ell=j mod k, o divides j},

where the pair records the companion automorphisms on the K and E operator fields. The kernel is (K* x E*)/diagonal F*, order D0. Gamma has order m n_e=3km/o and the abelian presentation u^m=1, w^n_e=u^3, [u,w]=1. In particular it is cyclic when 3 does not divide gcd(m,n_e), and otherwise is C_3 x C_(m n_e/3). The strong, center-linear strong, K-linear strong, and ordinary autotopism orders are respectively

    (3km/o) D0,  (3m/o_s) D0,  (3/o_s) D0,  (3km/o)(s-1)D0.

Every commutative isotope is a strong isotope. The ordinary group is F* semidirect G (the action is the F companion); both autotopism groups are metabelian.

**Theorem B (all commutative unital isotope types).** For each nonzero e let x *_e y=B(e,-)^(-1) B(x,y). The nonisomorphic commutative unital semifields in the ordinary isotopy class are exactly G-orbits on V minus zero, with automorphism group the corresponding point stabilizer. The number of types, and the counts in each support stratum below, depend only on s,m,d (not the generator t or the precise monodromy coset of order d). Define

    C(d,J,q0)=sum_{g|J, gcd(g,d)=1}
       phi(d J/g)/(phi(d) ord_(d J/g)(q0)).

For 3 not dividing m put J=(s^(2m)+s^m+1)/v. The exact number of types is C(d,J,q0). For each summand the orbit length in the quotient by K*E* is ord_(d J/g)(q0); each corresponding automorphism group is cyclic of order (3km/o)/that length. The formula thus gives the entire distribution of automorphism orders.

For 3 dividing m put Q0=s^m-1, N=Q0/v and n0=km/o. There is one singleton-support type (automorphism group order v n0, explicit metacyclic presentation below), exactly C(d,N,q0) double-support types (cyclic automorphism groups of orders n0 divided by the corresponding lengths), and the exact full-support count in Section 5. All full-support automorphism groups are subgroups of Gamma. The formulas include all commutative semifields isotopic to the given product, not just normalizations that remain visibly in the source polynomial family.

**Theorem C (Knuth orbit and simpler recovery).** After extension to an algebraic closure of GF(p), the input rank-at-most-four locus has exactly km three-dimensional linear subspaces, the split input coordinate blocks. The corresponding output-dual locus contains infinitely many three-dimensional linear subspaces. Thus no tensor permutation moving output to input preserves the isotopy class, even under arbitrary prime-field-linear independent transformations on all factors. The Knuth orbit has exactly three distinct isotopy classes; the other two contain no commutative semifield. The input rank locus alone recovers the K-blocks in any strong isotopy, replacing the more elaborate zero-locus/dual-rank component arguments. It also distinguishes this family from every commutative polar tensor of a DO monomial (minimum split input contraction rank at most two).

## 2. Short intrinsic block recovery and Knuth distinction

Extend scalars over GF(p) to an algebraic closure Omega. The km embeddings of K give km copies of Omega^3; sigma induces step kt in the embedding indices, hence k disjoint m-cycles. Reindex a cycle along its direction and let P_i be the matrix on edge i. The output edge components of the polar tensor are

    B_i(x,y)=x_(i+1) cross P_i y_i + y_(i+1) cross P_i x_i.

Consider the rank of the linear map y -> B(x,y) for a fixed scalar-extended x. Different cycles use disjoint input and output spaces, so ranks add.

If exactly one vertex i of a cycle is supported, the two nonzero block maps, each rank two, occupy distinct rows and columns: rank exactly four.

If m>=5 and at least two vertices are supported, rank is at least six. Indeed the bipartite block-position graph on y_j columns and B_i output rows is a cycle of length 2m. Enumerate its edge positions by 2i for (row i,column i) and 2i+1 for (row i,column i+1). A supported x_i supplies the two active positions 2i-2 and 2i+1, at distance three, each with a rank-two block. For two distinct supported x vertices these pairs of positions are disjoint, and at most one pair of positions from different vertices is adjacent: one adjacency direction requires index difference in {1,2}, the other in {-1,-2} modulo m, disjoint for m>=5. Thus the four positions have a matching of size at least three. Restrict to the three matched row and column blocks. The induced block graph is a forest because it uses only six vertices of a cycle of length at least ten, even if further x vertices are supported. Contract the matching edges, and order the resulting forest topologically with nonmatching edges oriented from their row to column matched pair. The resulting block matrix is triangular with the three rank-two matching blocks on its diagonal. Selecting nonsingular two-by-two minors on the diagonal gives a nonsingular six-by-six triangular-block minor. This proves the rank bound.

For m=3 the same conclusion about maximal three-dimensional spaces holds by an exact triangle calculation. If exactly two blocks x_i,x_(i+1) are nonzero, the common-edge output has rank two iff x_(i+1) is proportional to P_i x_i, else rank three. The other two outputs depend on the remaining input y_(i+2); the stacked map has rank two iff P_(i+1)x_(i+1) is proportional to P_(i+2)^(-1)x_i, else rank three. The two sets of variables are disjoint, so the ranks add. Rank four therefore occurs exactly on two supported linked monodromy eigenlines. Each of the three eigenlines of P_2 P_1 P_0 supplies such a two-dimensional linear space for each of the three edge pairs, with coordinate axes included.

For full support in the triangle, if any edge has nonproportional x_(i+1),P_i x_i, that edge map has rank three; another edge uses a new column block of rank two not affecting the first edge, so combined rank is at least five. Otherwise write x_(i+1)=c_i P_i x_i. The kernel equations on y are

    y_(i+1)=c_i P_i y_i mod line(x_(i+1)).

On the quotient by each supported line these iterate to c_0 c_1 c_2 P_2 P_1 P_0 on the first two-dimensional quotient. Its eigenvalue on the original supported line is 1, but its other two eigenvalues are different from 1 because the cubic is separable. Thus the only kernel is the direct sum of the three lines, rank six. This completes the triangle case.

Consequently the split input rank<=4 locus is the union of the km coordinate 3-spaces and, only when m=3, nine 2-spaces per cycle. A linear subspace contained in a finite union of linear spaces over Omega lies in one of them: otherwise restrict the product of nonzero linear forms vanishing on each proper intersection, a nonzero polynomial that cannot vanish identically over an infinite field. The only 3-dimensional linear subspaces in the locus are the coordinate blocks.

In contrast, for an output-dual vector z supported on a single edge, the associated scalar symmetric bilinear matrix has two rank-two off-diagonal blocks and rank four. With two adjacent edges i,i+1 supported the shared-vertex images in the scalar matrix are z_i^perp and P_(i+1)^T z_(i+1)^perp, each a plane. If z_(i+1)=c P_(i+1) z_i for any c!=0, these images coincide; the block star has rank twice the rank of their concatenation, namely four. Each c gives an entire distinct 3-space of rank-at-most-four vectors. This holds also for the triangle with the third edge zero. Therefore the output-dual locus has infinitely many such spaces, unlike either input locus.

Ranks of tensor contractions are invariant under independent invertible factor maps, and also after scalar extension. This proves no permutation moving output can preserve the isotopy class. The stabilizer in S_3 of the isotopy class contains the input swap (commutativity), and contains no permutation moving the output. It is exactly order two, so the Knuth orbit has size three. A commutative representative of either other class would force its stabilizer to contain the input swap, which conjugates back to another transposition of the original class; impossible. For a DO monomial polar map the split coordinate blocks have dimension one; fixing a vector supported on a single block gives at most two active scalar positions (one if the powers agree), hence minimum split contraction rank at most two. This too is incompatible.

For a strong isotopy input L, the rank-four input characterization forces a block permutation. Because L is GF(p)-linear its split permutation commutes with cyclic p-Frobenius on the km embeddings of K, hence is a rotation. It follows that L conjugates K scalar operators to K scalar operators, i.e. is K-semilinear. Adjacency of split blocks is intrinsic as B restricted to two different blocks is nonzero exactly when they are neighboring vertices. Thus even the number of cycles k, cycle length m and step up to reversal are recovered. For fixed companion sigma, testing the split tensor on vectors supported on adjacent blocks (u,P_i u) gives the same projective semilinear conjugacy criterion as the preceding proofs; after a prime-Frobenius twist, the K-linear map T satisfies T^sigma P=lambda P' T. This establishes the needed structural step for Theorem A directly from contraction ranks.

## 3. Exact group and reduction of ordinary isotopy

The balance algebra, independently computed in the two preceding proofs, is exactly the F-scalar maps: D with B(Dx,y)=B(x,Dy). Given any isotopy C(Lx,Ry)=M B(x,y) to a symmetric division product C, its symmetry implies D=R^(-1)L belongs to that balance algebra: substitute C(Lx,Ly)=M B(x,Dy) and swap x,y. So D is multiplication by a scalar in F*, and C(Lx,Ly)=M D B(x,y) is a strong isotopy. This argument needs no prior knowledge of the nuclei of C. For ordinary autotopisms the two input maps differ only by an F-scalar; the output is correspondingly scaled. Because the strong input is F-semilinear, this yields F* semidirect G with action by the companion on F.

By block recovery and the fixed-companion criterion, the strong input group is precisely the K-semilinear maps L with L A L^(-1)=lambda A, and the output map is determined by surjectivity of B(e,-). Taking mth powers gives

    L H L^(-1)=Norm_(K/F)(lambda) H.

Thus L normalizes E=F[H]. If its K companion is p^ell and its E companion p^j, the restrictions to F coincide, ell=j mod k. The eigenvalue relation gives h^(p^j)/h in F*, exactly o|j. Conversely, for any such pair choose lambda of norm h^(p^j)/h. Since j=ell mod k, the characteristic polynomials of H^(p^ell) and Norm(lambda) H agree. The projective semilinear conjugacy proof (centralizer norm descent in the preceding classification) gives a K-linear T conjugating A^(p^ell) to lambda A. Then L=T times prime Frobenius p^ell has both prescribed companions, because its action on E sends H to the specified scalar multiple. This proves surjectivity to Gamma.

For the kernel L fixes K and E, so belongs to the unit group C=K[H]* (the K-linear centralizer of the separable cubic H). The automorphism tau of C induced by A fixes E pointwise and acts on K as sigma; its fixed group is E* (when 3 does not divide m, C is a field, otherwise a product of three K fields with cyclic permutation and sigma action, as in the preceding norm proof). The projective commutation condition is tau(L)/L in K*, necessarily norm one. Hilbert 90 for the cyclic finite-field extension K/F supplies c in K* with tau(c)/c=tau(L)/L: this follows from cyclicity, since the map c->c^(sigma-1) has kernel F* and its image has the order of the norm kernel. Then L/c in E*. Conversely every K*E* element projectively commutes with A. Their intersection is F* because E commutes with A and a K scalar commuting with A is fixed by sigma. This proves the kernel and its cardinality D0.

The allowed pairs have 3k/o choices j and m lifts ell each. Restricting ell=0 mod k gives 3/o_s choices j and m lifts; ell=0 mod km gives the same choices j and one lift. For the abelian quotient presentation use u=(k,0), w=(o,o); w^(3k/o)=u^3. These generate all pairs and the presentation has exactly m n_e elements (or use Smith normal form of the two relations); its invariant factors are gcd(m,n_e,3), m n_e/gcd(m,n_e,3). Both G and the ordinary group are extensions of abelian groups by abelian groups (for the latter the kernel over Gamma is F* x K*E*, since K*E* fixes F), hence metabelian. This proves Theorem A.

Now let C be any commutative unital semifield isotopic to B. The above strong reduction gives C(Lx,Ly)=M B(x,y). Put e=L^(-1)(1_C). Evaluation at y=e gives L=M B(e,-), hence C is isomorphic via L to *_e. An isomorphism *_e -> *_(e') necessarily maps e to e' and is a strong input of B (compose its identity with the output normalizations). Conversely a strong input mapping e to e' intertwines those normalizations by evaluating at e and is an isomorphism. Thus the isomorphism types and groups are precisely the G-orbits and stabilizers on nonzero V.

## 4. Nonsplit case: explicit cyclic orbits and all automorphism orders

Suppose 3 does not divide m. Use Lfield=GF(s^(3m)) as V, the field generated by K and E acting on V, and A=b sigma_L where sigma_L is the unique automorphism fixing E and restricting to sigma on K. Write sigma_L:x->x^S, S=s^r, with r=0 mod 3 and r=t mod m. For a primitive g of Lfield let b=g^B0 (thus h=Norm_(Lfield/E)b and d=v/gcd(v,B0)). Set

    Qbig=s^(3m)-1,
    D=Qbig/(s^m-1)=v J,
    J=(s^(2m)+s^m+1)/v.

The kernel K*E* acts freely by scalar multiplication on nonzero V, and its quotient is the cyclic exponent group Z/J. The quotient Gamma is cyclic of order M=3km/o: by CRT each pair corresponds to a single Frobenius exponent modulo 3km, and the allowed exponents are multiples of o.

A lift of its generator has form x->g^C x^q0 because normalizing both operator fields gives a semilinear map over their compositum. The condition A L=lambda L A for a K scalar lambda becomes

    (S-1) C = (q0-1) B0 mod D.

Here gcd(S-1,D)=v: gcd(S-1,Qbig)=s^3-1, and J as the monic integral polynomial quotient (X^(2m)+X^m+1)/(X^2+X+1) has value 1 at X=1, so gcd(J,s-1)=1. The congruence has a unique solution modulo J. Thus the quotient action is x->q0 x+C mod J. Conjugate by multiplication by (S-1)/v (a unit mod J) to obtain the offset (q0-1)B0/v=(q0-1)a/d with gcd(a,d)=1. Replacing a by a+d u changes the map by a translation conjugacy, and one can choose such a representative prime to J by CRT. Scaling by its inverse modulo J gives the canonical map

    f_d(x)=q0 x+(q0-1)/d mod J.

This depends only on s,m,d. Embed Z/J in Z/(d J) as y=d x+1. The action becomes multiplication by q0 on residues y=1 mod d. If gcd(y,d J)=g, then g|J, gcd(g,d)=1, and y/g is a unit modulo d J/g with prescribed invertible residue modulo d. Reduction on unit groups is surjective (CRT on prime powers), so there are phi(d J/g)/phi(d) such y. Each has orbit length ord_(d J/g)(q0). Dividing gives C(d,J,q0), and the quotient orbit-length distribution follows. Because the kernel acts freely, the stabilizer at an actual vector maps injectively and surjectively to the stabilizer of its kernel coset: correct any lift fixing the coset by the unique kernel multiplier returning that vector. The resulting cyclic automorphism group has order M divided by the quotient orbit length. This proves the nonsplit part of Theorem B.

## 5. Split case: exact full-support count and singleton group

Suppose 3 divides m. Use the monomial representative

    A(x0,x1,x2)=(b x2^sigma, x0^sigma,x1^sigma),

with b=g^B0 for a primitive g of K*, Norm_(K/E)b=h, so d=v/gcd(v,B0). Here E is embedded in the K coordinates by the operators diag(a,a^sigma,a^(sigma^2)). Write

    Q0=s^m-1, N=Q0/v, n0=km/o, S=s^t, U=1+S+S^2.

The kernel acts as x_i -> c a^(sigma^i) x_i (c in K*, a in E*). On singleton support it is transitive with stabilizer of order v. On any support of size at least two it acts freely, since equal scalars on two distinct embeddings of E force a in F*.

The quotient Gamma rotates the three coordinate supports. In fact a lift with companions (ell,j) is monomial: it must carry the three E-eigenspaces to each other, and has form L(x)_i=c_i x_(i+delta)^(p^ell) where k t delta=j-ell mod 3k. The support-preserving subgroup Gamma0 has delta=0, j=ell mod 3k, order n0 (cyclic, since o|3k|km). A itself rotates the supports and generates Gamma/Gamma0. We can take the following explicit lift L0 of the generator of Gamma0 (companion q0 on both fields):

    L0(x)=(x0^q0, g^(-Lambda) x1^q0,
                 g^(-(S+1)Lambda) x2^q0),
    U Lambda = -(q0-1) B0 mod Q0.                  (1)

The last congruence has a unique solution modulo N because gcd(U,Q0)=v. To see the gcd, use gcd(S-1,Q0)=s-1, gcd(S^3-1,Q0)=s^3-1 and (S-1)U=S^3-1. Primes not dividing S-1 contribute the valuation of v; any prime dividing both S-1 and Q0 divides s-1, and U=3 mod that prime, with valuation exactly one if the prime is 3. The same holds for v. Thus gcd is v, and v divides (q0-1)B0 by definition of o. Direct comparison of the three coefficients of A L0 and g^Lambda L0 A gives exactly (1). Gamma is the disjoint union of the three cosets represented by A^a L0^j, a=0,1,2 and 0<=j<n0.

Singletons form one G-orbit. Fix e0=(1,0,0). Its stabilizer consists exactly of pairs (ell,Lambda') with ell a multiple of o modulo km and

    U Lambda'=-(p^ell-1)B0 mod Q0,

via the diagonal lift formula above with q0 replaced by p^ell. Composition is (ell,Lambda')(ell',Lambda'')=(ell+ell',Lambda'+p^ell Lambda''). Its order is v n0. More explicitly take a=(0,N), b'=(o,Lambda). The group has presentation

    a^v=1, b' a (b')^(-1)=a^q0,
    (b')^n0=a^rho,
    rho=(Lambda (1+q0+...+q0^(n0-1))/N) mod v.

The displayed numerator is divisible by N since (b')^n0 lies in the kernel; equivalently multiply (1) by the geometric sum and use q0^n0=s^m=1 mod Q0. This presentation has at most v n0 normal forms and describes the actual group of that size. The group is metacyclic.

For double support, rotations identify the three support pairs, so fix support {0,1}. After quotienting by the kernel the ratio exponent y=log_g(x1/x0) is modulo N, since a->a^(sigma-1) on E* has image of order v. The quotient generator sends y->q0 y-Lambda. Conjugating exactly as in Section 4, now by U/v and a unit representative of B0/(v/d), gives f_d(y) modulo N. Thus the count is C(d,N,q0), with cyclic stabilizers of order n0 divided by quotient orbit length.

For full support use y=log_g(x1/x0), z=log_g(x2/x0), modulo Q0. Kernel quotient is

    X=(Z/Q0)^2 / < N(1,S+1) >.

Indeed the E ratio exponent shifts are multiples of (Q0/(s^3-1))(S-1,S^2-1), whose first coordinate has order v and hence generates the same cyclic subgroup as N(1,S+1). The triangular coordinates (y mod N,z-(S+1)y mod Q0) identify X with Z/N x Z/Q0. Its cardinality is N Q0. In the original ratio coordinates the two quotient generators are

    A:     (y,z) -> S R (y,z)^T - B0 (1,1)^T,
    L0:    (y,z) -> q0 (y,z)^T - Lambda(1,S+1)^T,
    R=[[0,-1],[1,-1]], R^3=I.

They are well-defined on X and commute there because Gamma is abelian (their lifts need not commute). We give explicit integer gcd formulas for the fixed points of each of the 3 n0 group elements; no enumeration of the field or of X is necessary. For each j=0,...,n0-1 put

    z_j=q0^j, l_j=Lambda (z_j-1)/(q0-1),
    e_j=gcd(z_j-1,N),
    F0(j)=e_j gcd(z_j-1,Q0) if e_j|l_j, otherwise 0.

For a=1 set

    mu=S z_j,
    c1=S(S+1)l_j-B0, c2=S^2 l_j-B0,
    Delta1=gcd(Q0,mu^2+mu+1,N(mu+S+1)),
    F1(j)=Delta1 if Delta1|(mu c1+c2), otherwise 0.

For a=2 set

    mu=S^2 z_j,
    c1=B0(S-1)-S^3 l_j, c2=-B0+S^2 l_j,
    Delta2=gcd(Q0,mu^2+mu+1,N(1+mu(S+1))),
    F2(j)=Delta2 if Delta2|(c1+mu c2), otherwise 0.

The exact count of full-support types is

    (sum_(j=0)^(n0-1) (F0(j)+F1(j)+F2(j)))/(3n0).   (2)

The total number of commutative unital types is 1+C(d,N,q0)+(2). Formula (2) is Burnside's lemma on Gamma. For a=0 the triangular coordinates make L0^j separate into two affine cyclic maps, giving F0. For a=1, the affine map A L0^j has linear part mu R and translation (c1,c2). On X its fixed points, when nonempty, form a coset of the kernel of (mu R-I), whose size is the index of the lattice generated by the columns of mu R-I, Q0 I and N(1,S+1). This follows because kernel and cokernel of an endomorphism of a finite group have the same order. The primitive column (-1,mu) makes the lattice quotient cyclic; projection (x,y)->mu x+y kills it and sends the other column to minus (mu^2+mu+1). It sends Q0 I and N(1,S+1) to generators with gcd Q0 and N(mu+S+1). This yields Delta1 and the membership test for the translation. For a=2 the primitive column (mu,-1) of mu R^2-I gives projection (x,y)->x+mu y, yielding Delta2 and its test. Direct multiplication of the affine generators gives the stated translations. Hence (2) is exact. The stabilizer of each full-support vector is isomorphic to its Gamma stabilizer on X (kernel action free); it can be recovered by testing the 3 n0 affine maps at its exponent point, and is abelian with at most two generators.

Dependence only on d: replacing B0 by B0+v r is conjugated on X by translation by -r (U/v)^(-1)(1,S+1), coefficient taken modulo N. Indeed (I-S R)(1,S+1)^T=U(1,1)^T and (1) changes Lambda by -(q0-1)r (U/v)^(-1) modulo N. Multiplying both coordinates by a unit a modulo Q0 changes B0 to a B0 and Lambda to a Lambda modulo N. Since any B0/(v/d) coprime to d has a representative modulo d prime to Q0, these conjugacies reduce to B0=v/d. Thus the quotient actions (not merely orbit counts) depend only on d for fixed s,m,t. The singleton count and group order do too.

Generator independence of counts: choose a positive integer b with b t=1 mod m and gcd(b,d)=1 (CRT avoids primes of d not dividing m). A^b has companion x->x^s, irreducible cubic monodromy H^b and same quotient order d. The projective semilinear centralizers of A and A^b are equal. Inclusion one way is immediate by powers. In the other direction, a K-semilinear L projectively centralizing A^b normalizes F[H^b]=E and acts on E by a companion fixing the coset of h^b. Since gcd(b,d)=1 it also fixes the coset of h, so L H L^(-1) is an F-scalar multiple of H. Pick c with b c=1+m r; then A=(A^b)^c H^(-r) and L projectively centralizes A as well. This gives the same strong input group acting on V, so all unit-orbit counts are independent of t even though different generators need not yield isotopic products. For numerical evaluation of (2) one may take S=s and B0=v/d. This completes Theorem B.

## 6. Reproduction and representative exact values

Run

    python problems/semifield-nucleus-linear-isotopy/sims/semifield_isotope_orbits_agent4.py

Exact script blob 0aad7ea893d0adabc728d56a6240bc63a5e0bf3d. No external packages. Independently enumerates all possible monomial lifts (ell,delta,C0,Lambda) for nine small split parameter sets; compares their actual coefficient identities A L=g^Lambda L A and companion multiplicities to the group formula. Independently enumerates pair and full-support quotient orbit graphs (ten split sets) and compares each simplified fixed-point formula with general lattice index by gcd of all two-by-two minors, plus direct fixed-point enumeration for the smaller sets. Nonsplit cases compare actual lift affine orbits, divisor formula and Burnside, with all possible Frobenius companions considered in the lift count. Larger split/nonsplit examples use exact modular arithmetic without field enumeration. All passed locally on 2026-12-02. These computations support, but do not replace, the analytic proofs.

| s | m | d | strong order | ordinary order | singleton / pair / full types | total unital commutative types |
|---:|---:|---:|---:|---:|---|---:|
|3|3|13|1014|2028|1 / 2 / 18|21|
|5|3|31|11532|46128|1 / 4 / 166|171|
|7|3|57|58482|350892|1 / 6 / 684|691|
|7|3|3|175446|1052676|1 / 2 / 228|231|
|9|3|91|198744|1589952|1 / 8 / 1942|1951|
|9|3|13|397488|3179904|1 / 5 / 980|986|
|3|5|13|15730|31460|nonsplit|913|
|3|7|13|198926|397852|nonsplit|52585|
|3|9|13|2302794|4605588|1 / 506 / 3310962|3311469|

For example s=3,m=3,d=13: the singleton group has order 13, both pair types have trivial automorphism group, the full-support types consist of one with group C_3 and seventeen with trivial group. This counts 21 nonisomorphic unital commutative semifields *per* isotopy class, not 21 isotopy classes.

## 7. Scope and review obligations

The above results are candidates for the entire nontrivial odd-order cross-product construction family, including its original three-parameter normal form by the preceding realization theorem. They neither classify all commutative semifields nor count as independent solutions to a new explicitly posed problem without final-source confirmation. The new contraction-rank proof is independent of the earlier coordinate-block recovery, but uses the established cubic division and balance-algebra criterion and norm descent from those manuscripts. The group calculation relies on elementary finite-field norm, CRT, Burnside and cyclic/lattice arithmetic; no formal Lean proof is claimed.

Scoped search 2026-12-02: Göloğlu–Kölsch, JLMS 114 (2026) e70635, DOI 10.1112/jlms.70635 and arXiv:2605.14009v2, Remark 4.5 leaves complete inequivalence untreated (v3/final primary still unavailable). Kölsch–Levinshteyn–Tenn, arXiv:2504.17057, describes autotopisms of an earlier bivariate family, with degree-two subfield semilinearity; not evidence for the present degree-three cycle formula. The general correspondence of isomorphism types and autotopism orbits is standard; the explicit group, counts and contraction-rank calculation here are the new contributions. No exact matching result located in this bounded search; independent novelty assessment and mathematical review remain required.

Request independent audit of: (i) rank-four input matching and triangle, (ii) exact sequence and norm lift, (iii) split singleton and lattice fixed-point formulas, (iv) permutation distinction and interpretation of all commutative isotopes. No verified-count increment.
